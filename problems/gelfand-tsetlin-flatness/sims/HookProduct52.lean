import Std

namespace HookProduct52

-- The integer coefficient identity underlying the local hook span.
-- In a set C of r+1 vertices, replace each vertex in turn by d.
-- The sum of the r+1 replacement sums minus r times the original
-- sum is (r+1) times the coordinate at d.
theorem sumAffine (xs : List Int) (A z : Int) :
    (xs.map (fun x => A-x+z)).sum = (xs.length:Int)*(A+z)-xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ, ih]
    grind

theorem replacementIdentity (xs : List Int) (z : Int) :
    (xs.map (fun x => xs.sum-x+z)).sum - ((xs.length:Int)-1)*xs.sum =
      (xs.length:Int)*z := by
  rw [sumAffine]
  grind

theorem sumDivisible (p : Int) (xs : List Int)
    (h : ∀ x ∈ xs, p ∣ x) : p ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨a,ha⟩ := h x (by simp)
    obtain ⟨b,hb⟩ := ih (fun y hy => h y (by simp [hy]))
    refine ⟨a+b, ?_⟩
    simp only [List.sum_cons]
    grind

theorem spanningPivot (p : Int) (xs : List Int) (z u v : Int)
    (h0 : p ∣ xs.sum)
    (h1 : ∀ x ∈ xs, p ∣ xs.sum-x+z)
    (hunit : u*p+v*(xs.length:Int)=1) : p ∣ z := by
  have hd : p ∣ (xs.map (fun x => xs.sum-x+z)).sum := by
    apply sumDivisible
    intro a ha
    obtain ⟨x,hx,he⟩ := List.mem_map.mp ha
    rw [← he]
    exact h1 x hx
  obtain ⟨a,ha⟩ := hd
  obtain ⟨b,hb⟩ := h0
  have he := replacementIdentity xs z
  have hprod : (xs.length:Int)*z = p*(a-((xs.length:Int)-1)*b) := by grind
  refine ⟨u*z+v*(a-((xs.length:Int)-1)*b), ?_⟩
  grind

#print axioms sumAffine
#print axioms replacementIdentity
#print axioms sumDivisible
#print axioms spanningPivot
end HookProduct52
