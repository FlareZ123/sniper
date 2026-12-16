import SplitBudget19

namespace RescueBudget19
open SplitBudget19

def posBit (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) : Int :=
  if 0 < mixedDegree ab x z then 1 else 0

def rescueBit (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) : Int :=
  posBit ab x z - heavyBit ab x z

def rescueCount (ab : Fin 11 → Fin 8 → Fin 8) (z : Fin 8) : Int :=
  sm rows (fun x => rescueBit ab x z)

def rescueTotal (ab : Fin 11 → Fin 8 → Fin 8) : Int := sm colors (rescueCount ab)

theorem pos_bool (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) :
    posBit ab x z = 0 ∨ posBit ab x z = 1 := by
  unfold posBit; split <;> simp

theorem mixed_nonneg (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) :
    0 ≤ mixedDegree ab x z := by
  unfold mixedDegree
  apply sm_nonneg
  intro b _; unfold bit; split <;> simp

theorem rescue_boolean (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) :
    rescueBit ab x z = (if heavyBit ab x z = 0 ∧ 0 < mixedDegree ab x z then 1 else 0) := by
  have h := heavy_le_degree ab x z
  have hb : heavyBit ab x z = 0 ∨ heavyBit ab x z = 1 := by unfold heavyBit bit; split <;> simp
  unfold rescueBit posBit
  rcases hb with hh | hh <;> rw [hh] <;> split <;> simp_all <;> omega

theorem rescue_nonneg (ab : Fin 11 → Fin 8 → Fin 8) (z : Fin 8) : 0 ≤ rescueCount ab z := by
  unfold rescueCount
  apply sm_nonneg
  intro x _; rw [rescue_boolean]; split <;> simp

theorem pos_sum (ab : Fin 11 → Fin 8 → Fin 8) (z : Fin 8) :
    sm rows (fun x => posBit ab x z) = heavyCount ab z + rescueCount ab z := by
  unfold heavyCount rescueCount
  rw [← sm_add]
  apply sm_congr
  intro x _; unfold rescueBit; omega

theorem pos_le_mix (ab : Fin 11 → Fin 8 → Fin 8) (x : Fin 11) (z : Fin 8) :
    posBit ab x z ≤ mixedDegree ab x z := by
  have h := mixed_nonneg ab x z
  unfold posBit; split <;> omega

theorem int_expand (h e : Int) : (h+e)*(h+e-1)-h*(h-1) = 2*h*e+e*(e-1) := by
  simp only [Int.mul_sub, Int.mul_add, Int.add_mul, Int.mul_one]
  have he : e*h = h*e := Int.mul_comm _ _
  rw [he, Int.mul_assoc 2 h e]
  omega

theorem rescue_charge (ab : Fin 11 → Fin 8 → Fin 8) (z : Fin 8)
    (hh : 7 ≤ heavyCount ab z) :
    7*rescueCount ab z ≤
      pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z)) -
      pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z)) := by
  let h := heavyCount ab z
  let e := rescueCount ab z
  have hpos := doubled_heavy_pairs rows (fun x => posBit ab x z) (fun x => pos_bool ab x z)
  rw [pos_sum] at hpos
  have hheavy := doubled_heavy_pairs rows (fun x => heavyBit ab x z)
    (fun x => by unfold heavyBit bit; split <;> simp)
  change _ = h*(h-1) at hheavy
  have hm := pairs_le rows (fun x y => min (posBit ab x z) (posBit ab y z))
    (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z))
    (fun x y => by have hx := pos_le_mix ab x z; have hy := pos_le_mix ab y z; omega)
  have he : 0 ≤ e := rescue_nonneg ab z
  have ht : 0 ≤ (h-7)*e := Int.mul_nonneg (by dsimp [h]; omega) he
  have ht' : 0 ≤ e*(e-1) := by
    by_cases hz : e=0
    · simp [hz]
    · exact Int.mul_nonneg he (by omega)
  rw [Int.sub_mul] at ht
  have h2 := int_expand h e
  change _ = (h+e)*(h+e-1) at hpos
  have hh2 : 2*h*e = 2*(h*e) := Int.mul_assoc _ _ _
  rw [hh2] at h2
  omega

theorem total_charge (ab : Fin 11 → Fin 8 → Fin 8)
    (hh : ∀ z, 7 ≤ heavyCount ab z) : 7*rescueTotal ab ≤ mixOverlap ab-heavyMass ab := by
  unfold rescueTotal mixOverlap heavyMass
  rw [pairs_swap, pairs_swap, ← sm_mul]
  have h := sm_le colors (fun z => 7*rescueCount ab z)
    (fun z => pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z)) -
      pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z)))
    (fun z _ => rescue_charge ab z (hh z))
  have he : sm colors (fun z => pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z)) -
      pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z))) =
      sm colors (fun z => pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z))) -
      sm colors (fun z => pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z))) := by
    have h := sm_add colors (fun z => pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z)) -
      pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z)))
      (fun z => pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z)))
    have he := sm_congr colors (fun z => (pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z)) - pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z))) + pairs rows (fun x y => min (heavyBit ab x z) (heavyBit ab y z))) (fun z => pairs rows (fun x y => min (mixedDegree ab x z) (mixedDegree ab y z)))
      (fun z _ => by omega)
    rw [he] at h
    omega
  rw [he] at h
  exact h

-- A literal necessary condition for every cost-309 block; no singleton or
-- distinct-support assumption is needed beyond the heavy-column counts.
theorem at_most_one_rescue (aa : Fin 11 → Fin 11 → Fin 8) (ab : Fin 11 → Fin 8 → Fin 8)
    (sym : ∀ x y, aa x y = aa y x)
    (hcap : ∀ x y, x ≠ y → fullPair aa ab x y ≤ 9)
    (hh : ∀ z, 7 ≤ heavyCount ab z) (hm : 309 ≤ heavyMass ab) : rescueTotal ab ≤ 1 := by
  have h := literal_split_budget aa ab sym hcap
  dsimp at h
  have hc := total_charge ab hh
  omega

end RescueBudget19

#print axioms RescueBudget19.rescue_boolean
#print axioms RescueBudget19.rescue_charge
#print axioms RescueBudget19.total_charge
#print axioms RescueBudget19.at_most_one_rescue
