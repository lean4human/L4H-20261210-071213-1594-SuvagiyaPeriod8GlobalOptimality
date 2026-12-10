import Mathlib

/-- Independent signs on the two types of forward edge. -/
private abbrev suvagiyaSigning (n : Nat) := (Fin n → Bool) × (Fin n → Bool)

private def suvagiyaEdgeSign (b : Bool) : ℚ := if b then 1 else -1

private def suvagiyaForward {n : Nat} (σ : suvagiyaSigning n) :
    Matrix (Fin n) (Fin n) ℚ := fun i j =>
  if j.val = (i.val + 1) % n then suvagiyaEdgeSign (σ.1 i)
  else if j.val = (i.val + 2) % n then suvagiyaEdgeSign (σ.2 i)
  else 0

/-- Add the transpose to put each undirected edge sign in both matrix entries. -/
private def suvagiyaAdjacencyRat {n : Nat} (σ : suvagiyaSigning n) :
    Matrix (Fin n) (Fin n) ℚ :=
  suvagiyaForward σ + (suvagiyaForward σ).transpose

private noncomputable def suvagiyaAdjacency {n : Nat} (σ : suvagiyaSigning n) :
    Matrix (Fin n) (Fin n) ℝ :=
  (suvagiyaAdjacencyRat σ).map (Rat.castHom ℝ)

private def suvagiyaQuartic (x : ℝ) : ℝ :=
  x ^ 4 - 2 * x ^ 3 - 6 * x ^ 2 + 12 * x - 4

private def suvagiyaQuarticRoots : Set ℝ := {x | suvagiyaQuartic x = 0}

/-- The set of attained spectral radii over all independent edge signings. -/
private def suvagiyaRadiusValues (n : Nat) : Set ℝ :=
  {s | ∃ σ : suvagiyaSigning n, IsGreatest (abs '' spectrum ℝ (suvagiyaAdjacency σ)) s}

/-- Suvagiya's Conjecture 28 on the unrestricted minimum for the square of a cycle. -/
def wishpool_target_prop : Prop :=
  ∀ m : Int, 4 ≤ m →
    ∃ r : ℝ, IsGreatest suvagiyaQuarticRoots r ∧
      IsLeast (suvagiyaRadiusValues (8 * m.toNat)) r
