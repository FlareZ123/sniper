import GameAll
import GameLiteral
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace C4Game

theorem initial_value : LiteralGrundy empty 1 := by
  have h := table_sound cert all_rows (fuelAt cert 0) 0 (by decide) rfl
  have hh : graphAt cert 0 = empty := by
    funext a b
    change (maskAt cert 0).testBit (8*a.val+b.val) = false
    have h0 : maskAt cert 0 = 0 := by decide
    simp [h0]
  have hv : nimAt cert 0 = 1 := by decide
  rw [hh,hv] at h
  exact ⟨_,(value_exact _ _ _ empty_simple empty_free).mp h⟩

theorem exact_initial_nimber : LiteralGrundy empty 1 ∧ (∀ n, LiteralGrundy empty n → n = 1) :=
  ⟨initial_value,fun n hn=>literal_unique n 1 hn initial_value⟩

#print axioms exact_initial_nimber
end C4Game
