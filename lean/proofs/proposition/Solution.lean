-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Lattices.ShalaCosetLikeAtomisticLattice

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Combinatorics.Lattices.ShalaCosetLikeAtomisticLattice.result ?_
  intro L _ _ _ _ _ _ hAtom hWeak
  by_cases hBounds : (⊥ : L) = ⊤
  · intro x hx
    have hxBot : x = ⊥ := by
      refine le_antisymm ?_ bot_le
      rw [hBounds]
      exact le_top
    exact (hx hxBot).elim
  · rcases hWeak with ⟨N, a, ha⟩
    have hWeak' : ShalaQuestion74.WeaklyCosetLike (L := L) :=
      ⟨N, fun n => (a n : ℂ), ha⟩
    exact h L hBounds hAtom hWeak'
