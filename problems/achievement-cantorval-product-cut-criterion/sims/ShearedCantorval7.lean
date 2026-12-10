import Std

namespace ShearedCantorval7

def shiftedIntersection (M : Rat → Prop) (t x : Rat) : Prop := M x ∧ M (x-t)

theorem isolated_gap_endpoint (M : Rat → Prop) (a b : Rat) (_hab : a < b)
    (ha : M a) (hb : M b)
    (hgap : ∀ x : Rat, a < x → x < b → ¬ M x) :
    shiftedIntersection M (b-a) b ∧
      ∀ x : Rat, a < x → x < b+(b-a) →
        shiftedIntersection M (b-a) x → x = b := by
  constructor
  · constructor
    · exact hb
    · have h : b-(b-a)=a := by grind
      simpa only [h] using ha
  · intro x hax hxb hx
    by_cases h : x < b
    · exact False.elim (hgap x hax h hx.1)
    · by_cases h' : b < x
      · have h1 : a < x-(b-a) := by grind
        have h2 : x-(b-a) < b := by grind
        exact False.elim (hgap _ h1 h2 hx.2)
      · grind

theorem overlapping_interval (M : Rat → Prop) (t c d : Rat)
    (ht : 0 < t) (hcd : c+t < d)
    (hM : ∀ x : Rat, c ≤ x → x ≤ d → M x) :
    c+t < d ∧ ∀ x : Rat, c+t ≤ x → x ≤ d → shiftedIntersection M t x := by
  refine ⟨hcd, ?_⟩
  intro x hx1 hx2
  exact ⟨hM x (by grind) hx2, hM (x-t) (by grind) (by grind)⟩

def shear (x y : Rat) : Rat × Rat := (x, x-y)

theorem exact_shear_slice (M : Rat → Prop) (t x : Rat) :
    (∃ u v : Rat, M u ∧ M v ∧ shear u v = (x,t)) ↔ shiftedIntersection M t x := by
  constructor
  · rintro ⟨u,v,hu,hv,heq⟩
    have h1 : u=x := congrArg Prod.fst heq
    have h2 : u-v=t := congrArg Prod.snd heq
    subst u
    have h3 : x-t=v := by grind
    exact ⟨hu, by simpa only [h3] using hv⟩
  · intro h
    exact ⟨x,x-t,h.1,h.2,by simp [shear]; grind⟩

theorem explicit_coordinates : (5:Rat)/48 < 1/8 ∧ 1/8-5/48=1/48 ∧
    (1:Rat)/6 + 1/48 = 3/16 ∧ (3:Rat)/16 < 1/4 := by grind

#print axioms isolated_gap_endpoint
#print axioms overlapping_interval
#print axioms exact_shear_slice
#print axioms explicit_coordinates
end ShearedCantorval7
