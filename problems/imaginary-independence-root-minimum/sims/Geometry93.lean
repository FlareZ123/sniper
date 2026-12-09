import Std

namespace Geometry93

theorem inside_floor (m inside outside outsideCap floor : Nat)
    (hpart : m = inside + outside) (hfloor : floor ≤ m)
    (hout : outside ≤ outsideCap) : floor - outsideCap ≤ inside := by
  omega

theorem inside_upper (m inside outside upper diagOutside : Nat)
    (hpart : m = inside + outside) (hupper : m ≤ upper)
    (hdiag : diagOutside ≤ outside) : inside ≤ upper - diagOutside := by
  omega

theorem piece_floor (a b da db ma mb budgetA budgetB : Nat)
    (ha : a = da + ma) (hb : b = db + mb)
    (hda : da ≤ budgetA) (hdb : db ≤ budgetB) :
    (a - budgetA) + (b - budgetB) ≤ ma + mb := by
  omega

theorem row_degree (f m diag d budget pieceBudget : Nat)
    (_hdiag : diag ≤ m) (hm : d ≤ m - diag)
    (hg : d ≤ budget) (hp : d ≤ pieceBudget) :
    f + d ≤ f + min (min (m-diag) budget) pieceBudget := by
  omega

theorem cheapest_pair (n₁ n₂ b x y : Nat)
    (hx : x ≤ n₁) (hy : y ≤ n₂) (hb : x + 2*y ≤ b) :
    x+y ≤ min n₁ b + min n₂ ((b-min n₁ b)/2) := by
  omega

theorem global_matching_need (u v c cover : Nat)
    (h : u+v-cover ≤ c) (hcov : cover ≤ u+v) : u+v-c ≤ cover := by
  omega

theorem prefix_hinge (d g k h : Nat)
    (hprefix : d ≤ g) : d-k*h ≤ g-k*h := by
  omega

theorem lift_term (H h D w : Nat) (hle : h ≤ H) (hd : H-h ≤ D) :
    H*w ≤ h*w + D*w := by
  have h' : H ≤ h+D := by omega
  calc
    H*w ≤ (h+D)*w := Nat.mul_le_mul_right w h'
    _ = h*w + D*w := Nat.add_mul ..

def totalGlobal : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | (H,_,w)::xs => H*w + totalGlobal xs

def totalLocal : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | (_,h,w)::xs => h*w + totalLocal xs

def totalCount : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | (_,_,w)::xs => w + totalCount xs

theorem lift_list (xs : List (Nat × Nat × Nat)) (D : Nat)
    (h : ∀ x ∈ xs, x.2.1 ≤ x.1 ∧ x.1-x.2.1 ≤ D) :
    totalGlobal xs ≤ totalLocal xs + D*totalCount xs := by
  induction xs with
  | nil => simp [totalGlobal,totalLocal,totalCount]
  | cons x xs ih =>
    obtain ⟨H,j,w⟩ := x
    have hhead := h (H,j,w) (by simp)
    have htail : ∀ x ∈ xs, x.2.1 ≤ x.1 ∧ x.1-x.2.1 ≤ D := by
      intro y hy
      exact h y (by simp [hy])
    have e := lift_term H j D w hhead.1 hhead.2
    have e' := ih htail
    simp only [totalGlobal,totalLocal,totalCount,Nat.mul_add]
    omega

theorem lift_selected (xs : List (Nat × Nat × Nat)) (D F sel : Nat)
    (h : ∀ x ∈ xs, x.2.1 ≤ x.1 ∧ x.1-x.2.1 ≤ D)
    (hsel : sel ≤ 1) (hg : F ≤ totalGlobal xs)
    (hlocal : sel = 1 → F ≤ totalLocal xs) :
    F ≤ totalLocal xs + D*totalCount xs*(1-sel) := by
  have hcases : sel=0 ∨ sel=1 := by omega
  rcases hcases with h0 | h1
  · simp [h0]
    exact Nat.le_trans hg (lift_list xs D h)
  · simpa [h1] using hlocal h1

/-- Capped greedy allocation. -/
def greedy : Nat → List Nat → List Nat
  | _, [] => []
  | e, c::cs => min e c :: greedy (e-c) cs

theorem greedy_prefix (cs : List Nat) (e k : Nat) :
    ((greedy e cs).take k).sum = min e ((cs.take k).sum) := by
  induction cs generalizing e k with
  | nil => simp [greedy]
  | cons c cs ih =>
    cases k with
    | zero => simp [greedy]
    | succ k =>
      simp only [greedy,List.take_succ_cons,List.sum_cons,ih]
      omega

def hinges (h : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => (x-h)+hinges h xs

theorem prefix_le_hinges (xs : List Nat) (h k : Nat) :
    (xs.take k).sum - k*h ≤ hinges h xs := by
  induction xs generalizing k with
  | nil => simp [hinges]
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k =>
      have e := ih k
      simp only [List.take_succ_cons,List.sum_cons,hinges,Nat.succ_mul]
      omega

def descending : List Nat → Prop
  | [] => True
  | x::xs => (∀ y ∈ xs, y ≤ x) ∧ descending xs

theorem hinges_zero (xs : List Nat) (h : Nat)
    (hh : ∀ x ∈ xs, x ≤ h) : hinges h xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := hh x (by simp)
    have ht : ∀ y ∈ xs, y ≤ h := by
      intro y hy
      exact hh y (by simp [hy])
    simp [hinges,Nat.sub_eq_zero_of_le hx,ih ht]

theorem hinge_prefix_attains (xs : List Nat) (h : Nat) (hs : descending xs) :
    ∃ k, k ≤ xs.length ∧ hinges h xs = (xs.take k).sum - k*h := by
  induction xs with
  | nil => exact ⟨0,by simp [hinges]⟩
  | cons x xs ih =>
    have hd : (∀ y ∈ xs, y ≤ x) ∧ descending xs := hs
    by_cases hx : x ≤ h
    · have hzero : hinges h (x::xs) = 0 := by
        apply hinges_zero
        intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with rfl | hy
        · exact hx
        · exact Nat.le_trans (hd.1 y hy) hx
      exact ⟨0,by simp [hzero]⟩
    · obtain ⟨k,hk,he⟩ := ih hd.2
      by_cases hz : hinges h xs = 0
      · refine ⟨1,by simp,?_⟩
        simp [hinges,hz]
      · refine ⟨k+1,by simp; omega,?_⟩
        simp only [hinges,List.take_succ_cons,List.sum_cons,Nat.succ_mul]
        rw [he]
        omega

theorem hinge_majorization (d g : List Nat) (h : Nat)
    (hs : descending d) (hp : ∀ k, (d.take k).sum ≤ (g.take k).sum) :
    hinges h d ≤ hinges h g := by
  obtain ⟨k,_,he⟩ := hinge_prefix_attains d h hs
  rw [he]
  exact Nat.le_trans (Nat.sub_le_sub_right (hp k) _) (prefix_le_hinges g h k)

theorem greedy_hinge (d cs : List Nat) (e h : Nat)
    (hs : descending d)
    (hp : ∀ k, (d.take k).sum ≤ (cs.take k).sum)
    (he : ∀ k, (d.take k).sum ≤ e) :
    hinges h d ≤ hinges h (greedy e cs) := by
  apply hinge_majorization d (greedy e cs) h hs
  intro k
  rw [greedy_prefix]
  exact Nat.le_min.mpr ⟨he k, hp k⟩

def convexScore (xs : List Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (h,w)::ws => w*hinges h xs + convexScore xs ws

theorem convex_majorization (d g : List Nat) (ws : List (Nat × Nat))
    (hs : descending d) (hp : ∀ k, (d.take k).sum ≤ (g.take k).sum) :
    convexScore d ws ≤ convexScore g ws := by
  induction ws with
  | nil => simp [convexScore]
  | cons x ws ih =>
    obtain ⟨h,w⟩ := x
    have H := Nat.mul_le_mul_left w (hinge_majorization d g h hs hp)
    simp only [convexScore]
    omega

#print axioms convex_majorization
#print axioms greedy_prefix
#print axioms prefix_le_hinges
#print axioms hinges_zero
#print axioms hinge_prefix_attains
#print axioms hinge_majorization
#print axioms greedy_hinge
#print axioms inside_floor
#print axioms inside_upper
#print axioms piece_floor
#print axioms row_degree
#print axioms cheapest_pair
#print axioms global_matching_need
#print axioms prefix_hinge
#print axioms lift_term
#print axioms lift_list
#print axioms lift_selected
end Geometry93
