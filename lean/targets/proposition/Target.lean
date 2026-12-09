import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Order.Irreducible
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

variable {L : Type} [Lattice L] [BoundedOrder L] [Fintype L] [DecidableEq L] [DecidableLE L]

/-- The join-irreducible elements of the finite lattice. -/
noncomputable def ShalaQuestion74.J (L : Type) [Lattice L] [BoundedOrder L] [Fintype L] :
    Finset L := by
  classical exact Finset.univ.filter SupIrred

/-- The join-irreducible elements below x. -/
noncomputable def ShalaQuestion74.Jx (x : L) : Finset L := by
  classical exact (ShalaQuestion74.J L).filter (· ≤ x)

/-- The ratio of the total count to the count below x. -/
noncomputable def ShalaQuestion74.index (x : L) : ℚ :=
  ((ShalaQuestion74.J L).card : ℚ) / ((ShalaQuestion74.Jx x).card : ℚ)

/-- The probabilistic zeta function in equation (3.1). -/
noncomputable def ShalaQuestion74.P [LocallyFiniteOrder L] (s : ℂ) : ℂ :=
  ∑ x ∈ Finset.univ.erase (⊥ : L),
    (IncidenceAlgebra.mu ℤ x (⊤ : L) : ℂ) * ((ShalaQuestion74.index x : ℚ) : ℂ) ^ (-s)

/-- Strong coset-likeness as in Definition 5.1. -/
def ShalaQuestion74.StronglyCosetLike : Prop :=
  ∀ x : L, x ≠ ⊥ → (ShalaQuestion74.Jx x).card ∣ (ShalaQuestion74.J L).card

/-- Weak coset-likeness as in Definition 5.2. -/
def ShalaQuestion74.WeaklyCosetLike [LocallyFiniteOrder L] : Prop :=
  ∃ (N : ℕ) (a : ℕ → ℂ), ∀ s : ℂ,
    ShalaQuestion74.P (L := L) s = ∑ n ∈ Finset.Icc 1 N, a n * (n : ℂ) ^ (-s)

/-- The universal statement whose negation answers the first sentence of Question 7.4. -/
def wishpool_target_prop : Prop :=
  ∀ (L : Type) [Lattice L] [BoundedOrder L] [Fintype L] [DecidableEq L]
    [DecidableLE L] [LocallyFiniteOrder L],
    (⊥ : L) ≠ ⊤ → IsAtomistic L →
      ShalaQuestion74.WeaklyCosetLike (L := L) → ShalaQuestion74.StronglyCosetLike (L := L)
