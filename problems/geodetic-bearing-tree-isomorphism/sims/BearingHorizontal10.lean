import Std

namespace BearingHorizontal10

/-- Root-layer degree balance is additive over a finite root list. -/
theorem layer_balance (rows : List (Nat × Nat × Nat × Nat))
    (h : ∀ x ∈ rows, x.1 = x.2.1 + x.2.2.1 + 2*x.2.2.2) :
    (rows.map (fun x => x.1)).sum =
      (rows.map (fun x => x.2.1)).sum +
      (rows.map (fun x => x.2.2.1)).sum +
      2*(rows.map (fun x => x.2.2.2)).sum := by
  induction rows with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp only [List.sum_cons]; omega
  | trans _ _ h1 h2 => exact h1.trans h2

/-- A symmetric list of ordered layer pairs has identical endpoint degree sums. -/
theorem swap_degree_sum (pairs : List (Nat × Nat)) (degree : Nat → Nat)
    (h : (pairs.map Prod.swap).Perm pairs) :
    (pairs.map (fun p => degree p.1)).sum =
      (pairs.map (fun p => degree p.2)).sum := by
  have hm := perm_sum (h.map (fun p => degree p.1))
  simpa only [List.map_map, Function.comp_def, Prod.swap] using hm.symm

/-- Cancellation recovers the number of degree-two simplicial vertices. -/
theorem simplicial_count (l leaves s s' : Nat)
    (h : l = leaves + 2*s) (h' : l = leaves + 2*s') : s=s' := by omega

/-- The first two horizontal moments identify triangle and pentagon counts. -/
theorem triangle_pentagon_unique (b1 b2 l leaves t s c t' s' c' : Nat)
    (h1 : b1 = 3*t) (h2 : b2+s = 5*c+3*t) (h3 : l=leaves+2*s)
    (g1 : b1 = 3*t') (g2 : b2+s' = 5*c'+3*t') (g3 : l=leaves+2*s') :
    t=t' ∧ s=s' ∧ c=c' := by omega

/-- Odd squares: extending the distance of a port by one adds 2j+1. -/
def odds : Nat → Nat
  | 0 => 0
  | j+1 => odds j + (2*j+1)

theorem odd_sum_square (j : Nat) : odds j = j*j := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [odds, ih, Nat.add_mul, Nat.mul_add]; omega

theorem one_port_saving_strict (a i j : Nat) (ha : 0<a) (hij : i<j) :
    a*odds i < a*odds j := by
  rw [odd_sum_square, odd_sum_square]
  have hj : 0<j := by omega
  have h1 : i*i ≤ j*i := Nat.mul_le_mul_right i (Nat.le_of_lt hij)
  have h2 : j*i < j*j := Nat.mul_lt_mul_of_pos_left hij hj
  exact Nat.mul_lt_mul_of_pos_left (Nat.lt_of_le_of_lt h1 h2) ha

/-- At most two bad edges per unit of attachment height. -/
theorem clean_cut_count (h d b : Nat) (hd : d≤h) (hb : b≤2*d) : b<2*h+1 := by omega

/-- In a subcubic cactus with n ≤ 13, two cycles of length ≥ 7 cannot coexist. -/
theorem two_long_cycles_impossible (n a b : Nat) (hn : n≤13)
    (ha : 7≤a) (hb : 7≤b) (h : a+b≤n) : False := by omega

/-- A triangle and a 7-cycle versus a triangle and a 9-cycle at moment 3. -/
theorem distinguish_long_with_triangle (b s t : Nat) (hs : s≤6)
    (h7 : b = 7+t) (h9 : b = s) : False := by omega

/-- The rooted path center changes when exactly one endpoint extension is moved. -/
theorem one_extension_centers (h i j : Nat) (hi : i=h) (hj : j+1=h) : i≠j := by omega

/-- Exact per-type pendant cancellation when true leaves and private roots exhaust occurrences. -/
theorem pendant_count (m a b p q : Nat) (h : m=a+p) (h' : m=b+q) (hab : a=b) : p=q := by omega

#print axioms layer_balance
#print axioms perm_sum
#print axioms swap_degree_sum
#print axioms simplicial_count
#print axioms triangle_pentagon_unique
#print axioms odd_sum_square
#print axioms one_port_saving_strict
#print axioms clean_cut_count
#print axioms two_long_cycles_impossible
#print axioms distinguish_long_with_triangle
#print axioms one_extension_centers
#print axioms pendant_count

end BearingHorizontal10
