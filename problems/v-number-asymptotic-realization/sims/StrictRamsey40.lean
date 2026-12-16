import Std

namespace StrictRamsey40

-- Degree and outside-size bounds supplied by the Ramsey census.
theorem order_bounds (n d : Nat) (hd : 7 ≤ d) (hL : d ≤ 8)
    (hX : n ≤ 1 + d + 8) (htri : 21 ≤ 2*n) : 11 ≤ n ∧ n ≤ 17 := by omega

theorem all_eight_impossible (n m t : Nat) (hn : 11 ≤ n)
    (hm : m = 4*n) (ht : 10*n ≤ 3*t) (he : t+n ≤ m+1) : False := by omega

theorem degree_seven_order (n : Nat) (hX : n ≤ 1+7+8) (htri : 21 ≤ 2*n) :
    11 ≤ n ∧ n ≤ 16 := by omega

-- Every vertex adjacent to at most two vertices of a fixed triangle.
theorem triangle_degree_bound (n d₁ d₂ d₃ : Nat)
    (h₁ : 7 ≤ d₁) (h₂ : 7 ≤ d₂) (h₃ : 7 ≤ d₃)
    (h : d₁+d₂+d₃ ≤ 2*n) : 11 ≤ n := by omega

-- The degree of each link vertex is one plus its internal degree plus
-- its outside incidence count. Domain pruning uses precisely these bounds.
theorem incidence_bounds (a b : Nat) (h : 7 ≤ 1+a+b ∧ 1+a+b ≤ 8) :
    6 ≤ a+b ∧ a+b ≤ 7 := by omega

-- Generic soundness of optimistic candidate-set pruning.
theorem optimistic_pair {V : Type} (actual possible : V → Prop)
    (nonadj : V → V → Prop) (h : ∀ x, actual x → possible x)
    (w : ∃ x y, actual x ∧ actual y ∧ nonadj x y) :
    ∃ x y, possible x ∧ possible y ∧ nonadj x y := by
  obtain ⟨x,y,hx,hy,hxy⟩ := w
  exact ⟨x,y,h x hx,h y hy,hxy⟩

#print axioms order_bounds
#print axioms all_eight_impossible
#print axioms degree_seven_order
#print axioms triangle_degree_bound
#print axioms incidence_bounds
#print axioms optimistic_pair
end StrictRamsey40
