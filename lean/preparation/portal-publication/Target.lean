import Mathlib

open scoped Function

/-- The residue of a natural number, represented in `[0, 2^k)`. -/
def VasilyevQuestion79a.residue (k x : ℕ) : Fin (2 ^ k) :=
  ⟨x % (2 ^ k), Nat.mod_lt _ (Nat.two_pow_pos k)⟩

/-- The representative in `[1, 2^k]` used in Definition 5.3. -/
def VasilyevQuestion79a.positiveRepresentative {k : ℕ} (r : Fin (2 ^ k)) : ℕ :=
  if r.val = 0 then 2 ^ k else r.val

/-- The periodic up-down map, where `S` is its set of up residues. -/
def VasilyevQuestion79a.step {k : ℕ} (S : Finset (Fin (2 ^ k))) (x : ℕ) : ℕ :=
  if VasilyevQuestion79a.residue k x ∈ S then (3 * x + 1) / 2 else (x + 1) / 2

/-- The two directed successors of each residue in Definition 5.3. -/
def VasilyevQuestion79a.Edge {k : ℕ} (S : Finset (Fin (2 ^ k))) (r s : Fin (2 ^ k)) : Prop :=
  let g := VasilyevQuestion79a.residue k
    (VasilyevQuestion79a.step S (VasilyevQuestion79a.positiveRepresentative r))
  s = g ∨ s = VasilyevQuestion79a.residue k (g.val + (2 ^ k) / 2)

/-- A nonempty, strongly connected set of residues with no outgoing edge. -/
def VasilyevQuestion79a.IsClosedClass {k : ℕ} (S C : Finset (Fin (2 ^ k))) : Prop :=
  C.Nonempty ∧
    (∀ r ∈ C, ∀ s, VasilyevQuestion79a.Edge S r s → s ∈ C) ∧
    (∀ r ∈ C, ∀ s ∈ C, Relation.ReflTransGen (VasilyevQuestion79a.Edge S) r s)

/-- For `k ≥ 1` each of the two distinct successors receives probability one half. -/
noncomputable def VasilyevQuestion79a.transition {k : ℕ}
    (S : Finset (Fin (2 ^ k))) (r s : Fin (2 ^ k)) : ℝ := by
  classical
  exact if VasilyevQuestion79a.Edge S r s then 1 / 2 else 0

/-- Stationary probability weights on a closed class, extended by zero outside it. -/
def VasilyevQuestion79a.IsStationaryOn {k : ℕ} (S C : Finset (Fin (2 ^ k)))
    (μ : Fin (2 ^ k) → ℝ) : Prop :=
  (∀ r, 0 ≤ μ r) ∧
    (∀ r, r ∉ C → μ r = 0) ∧
    Finset.sum C μ = 1 ∧
    (∀ s ∈ C, μ s = Finset.sum C (fun r => μ r * VasilyevQuestion79a.transition S r s))

/-- The stationary mass of the up residues in the class (Definition 5.8). -/
noncomputable def VasilyevQuestion79a.effectiveUpFrequency {k : ℕ}
    (S C : Finset (Fin (2 ^ k))) (μ : Fin (2 ^ k) → ℝ) : ℝ :=
  Finset.sum (C ∩ S) μ

/-- Vasilyev's Question 7.9(a). Each closed class has a unique stationary distribution. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (S : Finset (Fin (2 ^ k))),
    (∀ C, VasilyevQuestion79a.IsClosedClass S C →
      ∃ μ, VasilyevQuestion79a.IsStationaryOn S C μ ∧
        VasilyevQuestion79a.effectiveUpFrequency S C μ < Real.log 2 / Real.log 3) →
    ∀ x : ℕ, 0 < x → ∃ B : ℕ, ∀ n : ℕ, (VasilyevQuestion79a.step S)^[n] x ≤ B
