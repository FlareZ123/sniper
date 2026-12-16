import IndependentJoin98Part00
import IndependentJoin98Part01
import IndependentJoin98Part02
import IndependentJoin98Part10
import IndependentJoin98Part11
import IndependentJoin98Part12
import IndependentJoin98Part20
import IndependentJoin98Part21
import IndependentJoin98Part22

namespace IndependentJoin98

theorem choice_mem (a : Fin 3) : a.val ∈ choices := by
  have ha := a.isLt
  simp [choices]
  omega

theorem chunk_all (a b : Fin 3) : (chunk a.val b.val).all excluded = true := by
  have ha : a.val = 0 ∨ a.val = 1 ∨ a.val = 2 := by omega
  have hb : b.val = 0 ∨ b.val = 1 ∨ b.val = 2 := by omega
  rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb <;>
    rw [ha,hb]
  · exact chunk00
  · exact chunk01
  · exact chunk02
  · exact chunk10
  · exact chunk11
  · exact chunk12
  · exact chunk20
  · exact chunk21
  · exact chunk22

theorem all_excluded (a b c d e f : Fin 3) :
    excluded [a.val,b.val,c.val,d.val,e.val,f.val] = true := by
  apply List.all_eq_true.mp (chunk_all a b)
  unfold chunk
  exact List.mem_flatMap.mpr ⟨c.val, choice_mem c,
    List.mem_flatMap.mpr ⟨d.val, choice_mem d,
      List.mem_flatMap.mpr ⟨e.val, choice_mem e,
        List.mem_map.mpr ⟨f.val, choice_mem f, rfl⟩⟩⟩⟩

theorem all_no_family (a b c d e f : Fin 3) (W : State → Prop)
    (h : Closed [a.val,b.val,c.val,d.val,e.val,f.val] W)
    (inc : ∀ s, W s → s ∈ initial [a.val,b.val,c.val,d.val,e.val,f.val])
    (hc : relevant [a.val,b.val,c.val,d.val,e.val,f.val] = true) : ∀ s, ¬ W s :=
  excluded_no_family _ W h inc hc (all_excluded a b c d e f)

#print axioms prune_contains
#print axioms excluded_no_family
#print axioms all_excluded
#print axioms all_no_family

end IndependentJoin98
