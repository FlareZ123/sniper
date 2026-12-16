import Lean

/-! Exact rational algebra of the one-step resonance filter. No real-analysis
claim is formalized here. The ratio r represents exp(epsilon), a and b
represent fast decaying step factors, and u,v,c represent the respective
values at the two endpoints of a sample step. -/
namespace ResonanceFilter23

theorem slow_cancel (r c : Rat) : r*c-r*c=0 := by grind

theorem two_sided_filter (a b r u v c : Rat) :
    (a*u + v + r*c) - r*(u + b*v + c) = (a-r)*u + (1-r*b)*v := by
  grind

theorem two_sided_filter_sum (r : Rat) (u v : List (Rat × Rat)) (c : Rat) :
    ((u.map (fun x => x.1*x.2)).sum + (v.map Prod.snd).sum + r*c) -
      r*((u.map Prod.snd).sum + (v.map (fun x => x.1*x.2)).sum+c) =
    (u.map (fun x => (x.1-r)*x.2)).sum + (v.map (fun x => (1-r*x.1)*x.2)).sum := by
  have hu : ∀ l : List (Rat × Rat), (l.map (fun x => (x.1-r)*x.2)).sum =
    (l.map (fun x => x.1*x.2)).sum - r*(l.map Prod.snd).sum := by
    intro l
    induction l with
    | nil => simp only [List.map_nil, List.sum_nil]; grind
    | cons h t ih => simp only [List.map_cons, List.sum_cons, ih]; grind
  have hv : ∀ l : List (Rat × Rat), (l.map (fun x => (1-r*x.1)*x.2)).sum =
    (l.map Prod.snd).sum - r*(l.map (fun x => x.1*x.2)).sum := by
    intro l
    induction l with
    | nil => simp only [List.map_nil, List.sum_nil]; grind
    | cons h t ih => simp only [List.map_cons, List.sum_cons, ih]; grind
  rw [hu, hv]
  grind

theorem uniform_left_gap (a r g : Rat) (h : a+g ≤ r) : a-r ≤ -g := by grind

theorem uniform_right_gap (b r g : Rat) (h : r*b ≤ 1-g) : g ≤ 1-r*b := by grind

#print axioms slow_cancel
#print axioms two_sided_filter
#print axioms two_sided_filter_sum
#print axioms uniform_left_gap
#print axioms uniform_right_gap
end ResonanceFilter23
