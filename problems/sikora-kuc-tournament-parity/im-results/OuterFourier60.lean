import Std

namespace OuterFourier60

/-- Actual selected sublists with their cardinality and product of selected signs,
    and one factor c for every omitted entry. Repetitions are retained. -/
def selections (c : Int) : List Int → List (Nat × Int)
  | [] => [(0, 1)]
  | s :: ss => (selections c ss).map (fun (j,v) => (j, c*v)) ++
               (selections c ss).map (fun (j,v) => (j+1, s*v))

def q (j : Nat) : Int := if j % 4 < 2 then 1 else -1

def signedSum (c : Int) (ss : List Int) (shift : Nat) : Int :=
  ((selections c ss).map (fun (j,v) => q (j+shift) * v)).sum

def cs (c : Int) : List Int → Int × Int
  | [] => (1,0)
  | s :: ss => let (x,y) := cs c ss; (c*x-s*y, c*y+s*x)

def normSq (p : Int × Int) : Int := p.1^2+p.2^2

theorem q_next_next (j : Nat) : q (j+2) = -q j := by
  unfold q
  split <;> split <;> omega

theorem q_choose_two (j : Nat) : q j = (if (j*(j-1)/2)%2 = 0 then 1 else -1) := by
  by_cases hj : j = 0
  · subst j; decide
  have hr : j % 4 < 4 := Nat.mod_lt _ (by decide)
  have h0 : j%4=0 ∨ j%4=1 ∨ j%4=2 ∨ j%4=3 := by omega
  have hm := Nat.mul_mod j (j-1) 4
  rcases h0 with h|h|h|h
  · have h' : (j-1)%4=3 := by omega
    simp [h,h'] at hm
    have h'' : (j*(j-1)/2)%2=0 := by omega
    simp [q,h,h'']
  · have h' : (j-1)%4=0 := by omega
    simp [h,h'] at hm
    have h'' : (j*(j-1)/2)%2=0 := by omega
    simp [q,h,h'']
  · have h' : (j-1)%4=1 := by omega
    simp [h,h'] at hm
    have h'' : (j*(j-1)/2)%2=1 := by omega
    simp [q,h,h'']
  · have h' : (j-1)%4=2 := by omega
    simp [h,h'] at hm
    have h'' : (j*(j-1)/2)%2=1 := by omega
    simp [q,h,h'']

private theorem selection_sum_step (c s : Int) (vs : List (Nat × Int)) (k : Nat) :
  ((vs.map (fun p : Nat × Int => (p.1,c*p.2)) ++ vs.map (fun p : Nat × Int => (p.1+1,s*p.2))).map
    (fun p : Nat × Int => q (p.1+k)*p.2)).sum =
  c*(vs.map (fun p : Nat × Int => q (p.1+k)*p.2)).sum +
  s*(vs.map (fun p : Nat × Int => q (p.1+(k+1))*p.2)).sum := by
  simp only [List.map_append, List.map_map, List.sum_append]
  induction vs with
  | nil => simp
  | cons p ps ih =>
    rcases p with ⟨j,v⟩
    simp only [List.map_cons, List.sum_cons, Function.comp_apply]
    rw [show j+1+k = j+(k+1) by omega]
    grind

theorem signedSum_cons (c s : Int) (ss : List Int) (k : Nat) :
  signedSum c (s::ss) k = c * signedSum c ss k + s * signedSum c ss (k+1) := by
  simp only [signedSum, selections]
  exact selection_sum_step c s (selections c ss) k

private theorem selection_sum_shift (vs : List (Nat × Int)) :
  (vs.map (fun p : Nat × Int => q (p.1+2)*p.2)).sum = -(vs.map (fun p : Nat × Int => q p.1*p.2)).sum := by
  induction vs with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [q_next_next,ih]
    grind

theorem signedSum_pair (c : Int) (ss : List Int) :
  signedSum c ss 0 = (cs c ss).1+(cs c ss).2 ∧
  signedSum c ss 1 = (cs c ss).1-(cs c ss).2 := by
  induction ss with
  | nil => simp [signedSum,selections,cs,q]
  | cons s ss ih =>
    have h2 : signedSum c ss 2 = -signedSum c ss 0 := by
      simp only [signedSum, Nat.add_zero]
      exact selection_sum_shift (selections c ss)
    rw [signedSum_cons, signedSum_cons]
    rw [show 0+1=1 by decide, show 1+1=2 by decide, h2, ih.1, ih.2]
    simp [cs]
    grind

theorem normSq_step (c s x y : Int) :
  normSq (c*x-s*y,c*y+s*x) = (c^2+s^2)*normSq (x,y) := by
  simp only [normSq]
  grind

theorem normSq_product (c b : Int) (ss : List Int) (h : ∀ s ∈ ss, s^2=b^2) :
  normSq (cs c ss) = (c^2+b^2)^ss.length := by
  induction ss with
  | nil => simp [cs,normSq]
  | cons s ss ih =>
    have hs := h s (by simp)
    have ht : ∀ x ∈ ss, x^2=b^2 := fun x hx => h x (by simp [hx])
    simp only [cs, List.length_cons]
    rw [normSq_step, hs, ih ht, Int.pow_succ]
    grind

theorem double_norm_bound (x y : Int) : (x+y)^2 ≤ 2*(x^2+y^2) := by
  have h : 0 ≤ (x-y)*(x-y) := by
    by_cases h : 0 ≤ x-y
    · exact Int.mul_nonneg h h
    · have h' : x-y ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  grind

theorem literal_signed_sum_bound (c b : Int) (ss : List Int) (h : ∀ s ∈ ss, s^2=b^2) :
  (signedSum c ss 0)^2 ≤ 2*(c^2+b^2)^ss.length := by
  rw [(signedSum_pair c ss).1, ← normSq_product c b ss h]
  exact double_norm_bound _ _

/-- Exact rational sufficient inequalities for w >= 8/15 and c0=10/13.
    The analytic step uses the alternating Taylor upper bound on log(13/10).
    This declaration verifies the rational arithmetic and squared radical comparison. -/
theorem threshold_log : (262461 : Nat)*91 < 1000000*24 := by decide

theorem threshold_radical : (269 : Nat) * 7^2 < 115^2 := by decide

#print axioms q_choose_two
#print axioms signedSum_cons
#print axioms signedSum_pair
#print axioms normSq_step
#print axioms normSq_product
#print axioms double_norm_bound
#print axioms literal_signed_sum_bound
#print axioms threshold_log
#print axioms threshold_radical

end OuterFourier60
