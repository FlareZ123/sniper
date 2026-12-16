import GeodesicPrefix91
namespace GeodesicStability91
open GeodesicPrefix91
set_option warningAsError true

def H (a : List Nat) : Nat := 9*(2*F a+1)

theorem H_le (a : List Nat) : H a <= cap a.sum := prefix_budget a

theorem H_three (a : List Nat) : H (3::a) = 3*H a := by
  simp [H,F]
  omega

theorem cap1_gap_base (t : Nat) : 72*(cap t+6) <= 71*cap (t+1) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap1_gap_base t
    rw [show t+3+1=(t+1)+3 by omega, cap3, cap3]
    omega

theorem cap1_gap (t : Nat) (ht : 3 <= t) : 72*(cap t+18) <= 71*cap (t+1) := by
  let u := t-3
  have e : t=u+3 := by omega
  rw [e, show u+3+1=(u+1)+3 by omega, cap3, cap3]
  have h := cap1_gap_base u
  omega

theorem cap2_gap_base (t : Nat) : 72*(2*cap t+1) <= 71*cap (t+2) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap2_gap_base t
    rw [show t+3+2=(t+2)+3 by omega, cap3, cap3]
    omega

theorem cap2_gap (t : Nat) (ht : 6 <= t) : 72*(2*cap t+9) <= 71*cap (t+2) := by
  let u := t-6
  have e : t=(u+3)+3 := by omega
  rw [e, show u+3+3+2=((u+2)+3)+3 by omega, cap3, cap3, cap3, cap3]
  have h := cap2_gap_base u
  omega

theorem cap4_gap (t : Nat) : 72*(4*cap t) <= 71*cap (t+4) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap4_gap t
    rw [show t+3+4=(t+4)+3 by omega, cap3, cap3]
    omega

theorem cap5_gap (t : Nat) : 72*(5*cap t) <= 71*cap (t+5) := by
  match t with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | t+3 =>
    have h := cap5_gap t
    rw [show t+3+5=(t+5)+3 by omega, cap3, cap3]
    omega

theorem cap6_gap (t : Nat) : 72*(6*cap t) <= 71*cap (t+6) := by
  rw [show t+6=(t+3)+3 by omega, cap3, cap3]
  omega

theorem cap_big_gap (t x : Nat) (hx : 4 <= x) : 72*(x*cap t) <= 71*cap (t+x) := by
  match x with
  | 0 => omega
  | 1 => omega
  | 2 => omega
  | 3 => omega
  | 4 => exact cap4_gap t
  | 5 => exact cap5_gap t
  | 6 => exact cap6_gap t
  | x+7 =>
    have h := cap_big_gap t (x+4) (by omega)
    have h1 := Nat.mul_le_mul_right (cap t) (show x+7 <= 3*(x+4) by omega)
    have h2 := Nat.mul_le_mul_left 72 h1
    have h3 := Nat.mul_le_mul_left 3 h
    rw [show t+(x+7)=(t+(x+4))+3 by omega, cap3]
    exact Nat.le_trans h2 (by simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h3)

theorem cap_small (n : Nat) (hn : n <= 7) : cap n <= 423 := by
  have h : n=0 \/ n=1 \/ n=2 \/ n=3 \/ n=4 \/ n=5 \/ n=6 \/ n=7 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem small_gap (a : List Nat) (ha : a.sum <= 7) : H a = cap a.sum ∨ 72*H a <= 71*cap a.sum := by
  have h := H_le a
  have hn : a.sum=0 \/ a.sum=1 \/ a.sum=2 \/ a.sum=3 \/ a.sum=4 \/ a.sum=5 \/ a.sum=6 \/ a.sum=7 := by omega
  rcases hn with e|e|e|e|e|e|e|e <;> simp [H,e,cap] at h ⊢ <;> omega

theorem H_big (x : Nat) (a : List Nat) (hx : 3 <= x) : H (x::a) <= x*H a := by
  simp only [H,F,Nat.mul_add]
  rw [show x*(9*(2*F a)) = 9*(2*(x*F a)) by ac_rfl]
  omega

theorem prefix_gap (a : List Nat) : H a = cap a.sum \/ 72*H a <= 71*cap a.sum := by
  induction a with
  | nil => decide
  | cons x a ih =>
    by_cases h0 : x=0
    · subst x
      simp [H,F]
      have hc := cap_min a.sum
      omega
    by_cases h1 : x=1
    · subst x
      by_cases ht : 3 <= a.sum
      · right
        have hb := H_le a
        have hg := cap1_gap a.sum ht
        simp only [List.sum_cons, Nat.add_comm 1 a.sum, H,F] at *
        omega
      · exact small_gap (1::a) (by simp; omega)
    by_cases h2 : x=2
    · subst x
      by_cases ht : 6 <= a.sum
      · right
        have hb := H_le a
        have hg := cap2_gap a.sum ht
        simp only [List.sum_cons, Nat.add_comm 2 a.sum, H,F] at *
        omega
      · exact small_gap (2::a) (by simp; omega)
    by_cases h3 : x=3
    · subst x
      rw [H_three, List.sum_cons, Nat.add_comm 3 a.sum, cap3]
      omega
    · right
      have hx : 4 <= x := by omega
      have ha := H_big x a (by omega)
      have hb := Nat.mul_le_mul_left x (H_le a)
      have hc := Nat.mul_le_mul_left 72 (Nat.le_trans ha hb)
      have hg := cap_big_gap a.sum x hx
      rw [List.sum_cons, Nat.add_comm x a.sum]
      exact Nat.le_trans hc hg

theorem pos_sum_zero (a : List Nat) (hp : ∀ x ∈ a, 0 < x)
    (hs : a.sum=0) : a=[] := by
  cases a with
  | nil => rfl
  | cons x a =>
    have hx := hp x (by simp)
    simp at hs
    omega

theorem pos_sum_one (a : List Nat) (hp : ∀ x ∈ a, 0 < x)
    (hs : a.sum=1) : a=[1] := by
  cases a with
  | nil => simp at hs
  | cons x a =>
    have hx := hp x (by simp)
    simp only [List.sum_cons] at hs
    have ex : x=1 := by omega
    have ha : a.sum=0 := by omega
    have ht : ∀ y ∈ a, 0 < y := by intro y hy; exact hp y (by simp [hy])
    rw [pos_sum_zero a ht ha, ex]

def shape (k h : Nat) : List Nat := List.replicate k 3 ++ List.replicate h 2 ++ [1]

theorem shape_sum (k h : Nat) : (shape k h).sum = 3*k+2*h+1 := by
  simp [shape, List.sum_append]
  omega

theorem shape_prepend3 (k h : Nat) : 3::shape k h = shape (k+1) h := by
  simp [shape,List.replicate_succ]

theorem shape_prepend2 (h : Nat) : 2::shape 0 h = shape 0 (h+1) := by
  simp [shape,List.replicate_succ]

theorem equality_shape (a : List Nat) (hp : ∀ x ∈ a, 0 < x)
    (he : H a=cap a.sum) : ∃ k h, 1<=h ∧ h<=3 ∧ a=shape k h := by
  induction a with
  | nil => simp [H,F,cap] at he
  | cons x a ih =>
    have hx := hp x (by simp)
    have ht : ∀ y ∈ a, 0 < y := by intro y hy; exact hp y (by simp [hy])
    have hb := H_le a
    by_cases h1 : x=1
    · subst x
      by_cases h : 3<=a.sum
      · have hg := cap1_gap a.sum h
        have hc := cap_min (a.sum+1)
        simp only [List.sum_cons,Nat.add_comm 1 a.sum,H,F] at *
        omega
      · have hf := smallF a (by omega)
        have e : a.sum=0 \/ a.sum=1 \/ a.sum=2 := by omega
        rcases e with e|e|e <;> simp [H,F,e,cap] at he <;> omega
    by_cases h2 : x=2
    · subst x
      by_cases h : 6<=a.sum
      · have hg := cap2_gap a.sum h
        have hc := cap_min (a.sum+2)
        simp only [List.sum_cons,Nat.add_comm 2 a.sum,H,F] at *
        omega
      · have e : a.sum=0 \/ a.sum=1 \/ a.sum=2 \/ a.sum=3 \/ a.sum=4 \/ a.sum=5 := by omega
        rcases e with e|e|e|e|e|e
        · have hf := smallF a (by omega)
          simp [H,F,e,cap] at he
          omega
        · have eq := pos_sum_one a ht e
          refine ⟨0,1,by decide,by decide,?_⟩
          simp [eq,shape]
        · have hf := smallF a (by omega)
          simp [H,F,e,cap] at he
          omega
        · have he' : H a=cap a.sum := by
            simp [H,F,e,cap] at he ⊢
            omega
          obtain ⟨k,j,hj,hj',ha⟩ := ih ht he'
          have hs := shape_sum k j
          rw [← ha,e] at hs
          have hk : k=0 := by omega
          have hj1 : j=1 := by omega
          refine ⟨0,2,by decide,by decide,?_⟩
          rw [ha,hk,hj1]
          rfl
        · simp [H,F,e,cap] at he hb
          omega
        · have he' : H a=cap a.sum := by
            simp [H,F,e,cap] at he ⊢
            omega
          obtain ⟨k,j,hj,hj',ha⟩ := ih ht he'
          have hs := shape_sum k j
          rw [← ha,e] at hs
          have hk : k=0 := by omega
          have hj2 : j=2 := by omega
          refine ⟨0,3,by decide,by decide,?_⟩
          rw [ha,hk,hj2]
          rfl
    by_cases h3 : x=3
    · subst x
      rw [H_three,List.sum_cons,Nat.add_comm 3 a.sum,cap3] at he
      have he' : H a=cap a.sum := by omega
      obtain ⟨k,j,hj,hj',ha⟩ := ih ht he'
      refine ⟨k+1,j,hj,hj',?_⟩
      rw [ha,shape_prepend3]
    · have h4 : 4<=x := by omega
      have ha := H_big x a (by omega)
      have hb' := Nat.mul_le_mul_left x hb
      have hc := Nat.mul_le_mul_left 72 (Nat.le_trans ha hb')
      have hg := cap_big_gap a.sum x h4
      have hcap := cap_min (a.sum+x)
      rw [List.sum_cons,Nat.add_comm x a.sum] at he
      omega

#print axioms prefix_gap
#print axioms equality_shape
end GeodesicStability91
