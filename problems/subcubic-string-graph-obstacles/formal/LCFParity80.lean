import Std
set_option autoImplicit false
namespace LCF80

def hit (m j k : Int) : Bool := decide (j % m = k % m)

theorem hit_shift (m j k s : Int) : hit m (j+s) k = hit m j (k-s) := by
  have he : (j+s) % m = k % m ↔ j % m = (k-s) % m := by
    simpa only [show k-s+s=k by omega] using (Int.emod_add_cancel_right (m:=j) (n:=m) (k:=k-s) s)
  by_cases h : j % m = (k-s) % m
  · have h' := he.mpr h
    simp [hit,h,h']
  · have h' : (j+s) % m ≠ k % m := fun a => h (he.mp a)
    simp [hit,h,h']

theorem distinct_small (m a b : Int) (hm : 7 ≤ m) (ha : -3 ≤ a) (ha' : a ≤ 3) (hb : -3 ≤ b) (hb' : b ≤ 3) (hab : a ≠ b) : a % m ≠ b % m := by
  intro h
  have hd : m ∣ a-b := Int.dvd_iff_emod_eq_zero.mpr (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h)
  by_cases hp : 0 < a-b
  · have := Int.le_of_dvd hp hd
    omega
  · have hd' : m ∣ -(a-b) := Int.dvd_neg.mpr hd
    have hn : 0 < -(a-b) := by omega
    have := Int.le_of_dvd hn hd'
    omega

theorem hit_excl (m j a b : Int) (hm : 7 ≤ m) (ha : -3 ≤ a) (ha' : a ≤ 3) (hb : -3 ≤ b) (hb' : b ≤ 3) (hab : a ≠ b) :
    (hit m j a && hit m j b) = false := by
  cases h1 : hit m j a <;> cases h2 : hit m j b <;> simp only [Bool.and_false, Bool.false_and, Bool.true_and]
  have h1' : j % m = a % m := of_decide_eq_true h1
  have h2' : j % m = b % m := of_decide_eq_true h2
  exact False.elim (distinct_small m a b hm ha ha' hb hb' hab (h1'.symm.trans h2'))

inductive Kind where | A | B | C
  deriving DecidableEq, Repr
open Kind

def es : Kind → Int | A => 0 | B => 1 | C => 0
def os : Kind → Int | A => 0 | B => 0 | C => 2

def near (m : Int) (x y : Kind) (j : Int) : Bool :=
  hit m (j+es y) (es x) || hit m (j+os y) (os x) ||
  hit m (j+os y) (es x) || hit m (j+os y) (es x-1) ||
  hit m (j+os y) (es x+2) || hit m (j+es y) (os x) ||
  hit m (j+es y) (os x+1) || hit m (j+es y) (os x-2)

def sel (m : Int) (x y : Kind) (j : Int) : Bool :=
  match x,y with
  | A,A => hit m j (-3) || hit m j 3
  | B,B => hit m j (-2) || hit m j 2
  | C,C => hit m j (-1) || hit m j 1
  | A,B => !(hit m j 0 || hit m j (-1) || hit m j 2 || hit m j (-3))
  | A,C => !(hit m j 0 || hit m j 1 || hit m j (-2) || hit m j (-3))
  | B,C => !(hit m j 0 || hit m j 1 || hit m j (-1) || hit m j (-2))
  | B,A => !(hit m j 0 || hit m j 1 || hit m j (-2) || hit m j 3)
  | C,A => !(hit m j 0 || hit m j (-1) || hit m j 2 || hit m j 3)
  | C,B => !(hit m j 0 || hit m j (-1) || hit m j 1 || hit m j 2)

theorem hit_reverse (m j k : Int) : hit m (-j) k = hit m j (-k) := by
  have he : (-j) % m = k % m ↔ j % m = (-k) % m := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.emod_eq_emod_iff_emod_sub_eq_zero]
    rw [← Int.dvd_iff_emod_eq_zero, ← Int.dvd_iff_emod_eq_zero]
    rw [show -j-k = -(j-(-k)) by omega, Int.dvd_neg]
  by_cases h : j % m = (-k) % m
  · have h' := he.mpr h
    simp [hit,h,h']
  · have h' : (-j) % m ≠ k % m := fun a => h (he.mp a)
    simp [hit,h,h']

theorem selected_symmetric (m j : Int) (x y : Kind) :
  sel m x y j = sel m y x (-j) := by
  cases x <;> cases y <;> simp only [sel, hit_reverse] 
  all_goals (cases hc0 : hit m j (-3) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-2) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j 2 <;> try simp_all)
  all_goals (cases hc6 : hit m j 3 <;> try simp_all)

theorem selected_remote (m j : Int) (hm : 7 ≤ m) (x y : Kind) :
  (sel m x y j && near m x y j) = false := by
  have h01 := hit_excl m j (-3) (-2) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h02 := hit_excl m j (-3) (-1) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h03 := hit_excl m j (-3) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h04 := hit_excl m j (-3) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h05 := hit_excl m j (-3) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h06 := hit_excl m j (-3) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h12 := hit_excl m j (-2) (-1) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h13 := hit_excl m j (-2) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h14 := hit_excl m j (-2) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h15 := hit_excl m j (-2) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h16 := hit_excl m j (-2) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h23 := hit_excl m j (-1) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h24 := hit_excl m j (-1) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h25 := hit_excl m j (-1) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h26 := hit_excl m j (-1) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h34 := hit_excl m j 0 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h35 := hit_excl m j 0 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h36 := hit_excl m j 0 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h45 := hit_excl m j 1 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h46 := hit_excl m j 1 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h56 := hit_excl m j 2 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  cases x <;> cases y <;> simp [sel,near,es,os,hit_shift] 
  all_goals (cases hc0 : hit m j (-3) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-2) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j 2 <;> try simp_all)
  all_goals (cases hc6 : hit m j 3 <;> try simp_all)

def eParity (m : Int) (x : Kind) (j : Int) : Bool :=
  Bool.xor (Bool.xor (sel m x A j) (sel m x B (j+(-1)))) (sel m x C j)
def oParity (m : Int) (x : Kind) (j : Int) : Bool :=
  Bool.xor (Bool.xor (sel m x A j) (sel m x B j)) (sel m x C (j+(-2)))

theorem partner_even_e (m j : Int) (hm : 7 ≤ m) (x : Kind) : eParity m x j = false := by
  have h01 := hit_excl m j (-3) (-2) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h02 := hit_excl m j (-3) (-1) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h03 := hit_excl m j (-3) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h04 := hit_excl m j (-3) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h05 := hit_excl m j (-3) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h06 := hit_excl m j (-3) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h12 := hit_excl m j (-2) (-1) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h13 := hit_excl m j (-2) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h14 := hit_excl m j (-2) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h15 := hit_excl m j (-2) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h16 := hit_excl m j (-2) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h23 := hit_excl m j (-1) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h24 := hit_excl m j (-1) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h25 := hit_excl m j (-1) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h26 := hit_excl m j (-1) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h34 := hit_excl m j 0 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h35 := hit_excl m j 0 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h36 := hit_excl m j 0 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h45 := hit_excl m j 1 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h46 := hit_excl m j 1 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h56 := hit_excl m j 2 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  cases x <;> simp [eParity,sel,hit_shift] 
  all_goals (cases hc0 : hit m j (-3) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-2) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j 2 <;> try simp_all)
  all_goals (cases hc6 : hit m j 3 <;> try simp_all)

theorem partner_even_o (m j : Int) (hm : 7 ≤ m) (x : Kind) : oParity m x j = false := by
  have h01 := hit_excl m j (-3) (-2) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h02 := hit_excl m j (-3) (-1) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h03 := hit_excl m j (-3) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h04 := hit_excl m j (-3) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h05 := hit_excl m j (-3) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h06 := hit_excl m j (-3) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h12 := hit_excl m j (-2) (-1) hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h13 := hit_excl m j (-2) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h14 := hit_excl m j (-2) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h15 := hit_excl m j (-2) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h16 := hit_excl m j (-2) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h23 := hit_excl m j (-1) 0 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h24 := hit_excl m j (-1) 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h25 := hit_excl m j (-1) 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h26 := hit_excl m j (-1) 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h34 := hit_excl m j 0 1 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h35 := hit_excl m j 0 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h36 := hit_excl m j 0 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h45 := hit_excl m j 1 2 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h46 := hit_excl m j 1 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  have h56 := hit_excl m j 2 3 hm (by decide) (by decide) (by decide) (by decide) (by decide)
  cases x <;> simp [oParity,sel,hit_shift] 
  all_goals (cases hc0 : hit m j (-3) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-2) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j 2 <;> try simp_all)
  all_goals (cases hc6 : hit m j 3 <;> try simp_all)

-- In the literal 2m-vertex cyclic order, C_0 has endpoints 0 and 5.
def inside (m v : Int) : Prop := 0 < v % (2*m) ∧ v % (2*m) < 5
def crossesC0 (m j : Int) : Prop :=
  (inside m (2*j) ∧ ¬ inside m (2*j+5)) ∨
  (¬ inside m (2*j) ∧ inside m (2*j+5))

theorem emod_sub_modulus (x n : Int) : (x-n) % n = x % n := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  rw [show x-n-x = -n by omega]
  simp

theorem crossing_offsets (m j : Int) (hm : 7 ≤ m) (hj : 0 ≤ j) (hj' : j < m) :
  crossesC0 m j ↔ j=1 ∨ j=2 ∨ j=m-1 ∨ j=m-2 := by
  have he : (2*j)%(2*m) = 2*j := Int.emod_eq_of_lt (by omega) (by omega)
  by_cases ho : 2*j+5 < 2*m
  · have hh : (2*j+5)%(2*m) = 2*j+5 := Int.emod_eq_of_lt (by omega) ho
    unfold crossesC0 inside
    rw [he,hh]
    omega
  · have hh : (2*j+5)%(2*m) = 2*j+5-2*m := by
      rw [← emod_sub_modulus (2*j+5) (2*m)]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    unfold crossesC0 inside
    rw [he,hh]
    omega

theorem negOne_mod (m : Int) (hm : 7 ≤ m) : (-1 : Int)%m = m-1 := by
  have h : (-1:Int)%m = (m-1)%m := by
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    rw [show -1-(m-1) = -m by omega]
    simp
  rw [h,Int.emod_eq_of_lt (by omega : 0 ≤ m-1) (by omega : m-1 < m)]

theorem selected_CC_crosses (m j : Int) (hm : 7 ≤ m) (hj : 0 ≤ j) (hj' : j < m) :
  (sel m C C j = true) ↔ (j=1 ∨ j=m-1) := by
  simp [sel,hit,Int.emod_eq_of_lt hj hj', negOne_mod m hm,
    Int.emod_eq_of_lt (by decide : (0:Int)≤1) (by omega : (1:Int)<m), or_comm]

def next (m i : Int) : Int := (i+1)%m
theorem next_eq (m i : Int) (hm : 7 ≤ m) (hi : 0≤i) (hi' : i<m) :
  next m i = if i+1=m then 0 else i+1 := by
  by_cases h : i+1=m
  · simp [next,h]
  · simp [next,h,Int.emod_eq_of_lt (by omega : 0 ≤ i+1) (by omega : i+1<m)]

theorem selected_pair_unique (m i j : Int) (hm : 7 ≤ m)
    (hi : 0≤i) (hi' : i<m) (hj : 0≤j) (hj' : j<m)
    (h : (i=j ∧ next m i=next m j) ∨ (i=next m j ∧ next m i=j)) :
    i=j := by
  rw [next_eq m i hm hi hi',next_eq m j hm hj hj'] at h
  split at h <;> split at h <;> omega

-- Vertex deletion: translate the missing chord to 0 and color 1..m-1.
def alternating (m i j : Int) : Prop :=
  j-i=1 ∨ j-i=2 ∨ j-i=m-1 ∨ j-i=m-2

theorem delete_color (m i j : Int) (hm : 7≤m) (ho : m%2=1)
    (hi : 1≤i) (hij : i<j) (hj : j<m) (hc : i%2=j%2)
    (ha : alternating m i j) :
  j=i+2 := by
  unfold alternating at ha
  omega

def tripleColor (i : Int) : Int := if i=0 then 1 else i%2

theorem cycle_contract_color (m i j : Int) (hm : 7≤m) (ho : m%2=1)
    (hi : 0≤i) (hij : i<j) (hj : j<m)
    (hc : tripleColor i=tripleColor j) (ha : alternating m i j) :
  (i=0 ∧ (j=1 ∨ j=m-2)) ∨ (1≤i ∧ j=i+2) := by
  unfold alternating at ha
  unfold tripleColor at hc
  split at hc <;> split at hc <;> omega

theorem even_page (m i j : Int) (hm : 7≤m) (he : m%2=0)
    (hi : 0≤i) (hij : i<j) (hj : j<m)
    (hc : i%2=j%2) : ¬ (j-i=1 ∨ j-i=m-1) := by omega

end LCF80
namespace LCFGeneral80
open LCF80
open LCF80.Kind

theorem distinct_general (s m a b : Int) (hm : 2*s+3 ≤ m)
    (ha : -s-1 ≤ a) (ha' : a ≤ s+1) (hb : -s-1 ≤ b) (hb' : b ≤ s+1) (hab : a ≠ b) :
    a % m ≠ b % m := by
  intro h
  have hd : m ∣ a-b := Int.dvd_iff_emod_eq_zero.mpr (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h)
  by_cases hp : 0 < a-b
  · have := Int.le_of_dvd hp hd
    omega
  · have hd' : m ∣ -(a-b) := Int.dvd_neg.mpr hd
    have hn : 0 < -(a-b) := by omega
    have := Int.le_of_dvd hn hd'
    omega

theorem hit_excl_general (s m j a b : Int) (hm : 2*s+3 ≤ m)
    (ha : -s-1 ≤ a) (ha' : a ≤ s+1) (hb : -s-1 ≤ b) (hb' : b ≤ s+1) (hab : a ≠ b) :
    (hit m j a && hit m j b) = false := by
  cases h1 : hit m j a <;> cases h2 : hit m j b <;> simp only [Bool.and_false, Bool.false_and, Bool.true_and]
  have h1' : j % m = a % m := of_decide_eq_true h1
  have h2' : j % m = b % m := of_decide_eq_true h2
  exact False.elim (distinct_general s m a b hm ha ha' hb hb' hab (h1'.symm.trans h2'))

def osG (s : Int) : Kind → Int | A => 0 | B => 0 | C => s

def nearG (s m : Int) (x y : Kind) (j : Int) : Bool :=
  hit m (j+es y) (es x) || hit m (j+osG s y) (osG s x) ||
  hit m (j+osG s y) (es x) || hit m (j+osG s y) (es x-1) ||
  hit m (j+osG s y) (es x+s) || hit m (j+es y) (osG s x) ||
  hit m (j+es y) (osG s x+1) || hit m (j+es y) (osG s x-s)

def selG (s m : Int) (x y : Kind) (j : Int) : Bool :=
  match x,y with
  | A,A => hit m j (-s-1) || hit m j (s+1)
  | B,B => hit m j (-s) || hit m j s
  | C,C => hit m j (-1) || hit m j 1
  | A,B => !(hit m j 0 || hit m j (-1) || hit m j s || hit m j (-s-1))
  | A,C => !(hit m j 0 || hit m j 1 || hit m j (-s) || hit m j (-s-1))
  | B,C => !(hit m j 0 || hit m j 1 || hit m j (1-s) || hit m j (-s))
  | B,A => !(hit m j 0 || hit m j 1 || hit m j (-s) || hit m j (s+1))
  | C,A => !(hit m j 0 || hit m j (-1) || hit m j s || hit m j (s+1))
  | C,B => !(hit m j 0 || hit m j (-1) || hit m j (s-1) || hit m j s)

def eParityG (s m : Int) (x : Kind) (j : Int) : Bool :=
  Bool.xor (Bool.xor (selG s m x A j) (selG s m x B (j+(-1)))) (selG s m x C j)
def oParityG (s m : Int) (x : Kind) (j : Int) : Bool :=
  Bool.xor (Bool.xor (selG s m x A j) (selG s m x B j)) (selG s m x C (j+(-s)))

theorem selected_symmetric_G (s m j : Int) (x y : Kind) :
  selG s m x y j = selG s m y x (-j) := by
  cases x <;> cases y <;> simp [selG, hit_reverse, show -(s+1) = -s-1 by omega,
    show -(-s-1) = s+1 by omega, show -(s-1)=1-s by omega, show -(1-s)=s-1 by omega]
  all_goals rw [Bool.or_comm]

theorem selected_remote_G (s m j : Int) (hs : 2≤s) (hm : 2*s+3≤m) (x y : Kind) :
  (selG s m x y j && nearG s m x y j) = false := by
  have h01 := hit_excl_general s m j (-s-1) (-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h02 := hit_excl_general s m j (-s-1) (-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h03 := hit_excl_general s m j (-s-1) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h04 := hit_excl_general s m j (-s-1) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h05 := hit_excl_general s m j (-s-1) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h06 := hit_excl_general s m j (-s-1) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h12 := hit_excl_general s m j (-s) (-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h13 := hit_excl_general s m j (-s) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h14 := hit_excl_general s m j (-s) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h15 := hit_excl_general s m j (-s) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h16 := hit_excl_general s m j (-s) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h23 := hit_excl_general s m j (-1) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h24 := hit_excl_general s m j (-1) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h25 := hit_excl_general s m j (-1) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h26 := hit_excl_general s m j (-1) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h34 := hit_excl_general s m j 0 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h35 := hit_excl_general s m j 0 s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h36 := hit_excl_general s m j 0 (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h45 := hit_excl_general s m j 1 s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h46 := hit_excl_general s m j 1 (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h56 := hit_excl_general s m j s (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  cases x <;> cases y <;> simp [selG,nearG,es,osG,hit_shift,
    show -1-s = -s-1 by omega, show 1+s = s+1 by omega, show s+1-s=1 by omega]
  all_goals (cases hc0 : hit m j (-s-1) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-s) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j s <;> try simp_all)
  all_goals (cases hc6 : hit m j (s+1) <;> try simp_all)
  all_goals (cases hc7 : hit m j (1-s) <;> try simp_all)
  all_goals (cases hc8 : hit m j (s-1) <;> try simp_all)

theorem partner_even_e_G (s m j : Int) (hs : 2≤s) (hm : 2*s+3≤m) (x : Kind) :
  eParityG s m x j = false := by
  have h01 := hit_excl_general s m j (-s-1) (-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h02 := hit_excl_general s m j (-s-1) (-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h03 := hit_excl_general s m j (-s-1) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h04 := hit_excl_general s m j (-s-1) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h05 := hit_excl_general s m j (-s-1) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h06 := hit_excl_general s m j (-s-1) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h12 := hit_excl_general s m j (-s) (-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h13 := hit_excl_general s m j (-s) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h14 := hit_excl_general s m j (-s) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h15 := hit_excl_general s m j (-s) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h16 := hit_excl_general s m j (-s) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h23 := hit_excl_general s m j (-1) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h24 := hit_excl_general s m j (-1) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h25 := hit_excl_general s m j (-1) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h26 := hit_excl_general s m j (-1) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h34 := hit_excl_general s m j 0 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h35 := hit_excl_general s m j 0 s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h36 := hit_excl_general s m j 0 (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h45 := hit_excl_general s m j 1 s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h46 := hit_excl_general s m j 1 (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h56 := hit_excl_general s m j s (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h07 := hit_excl_general s m j (-s-1) (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h08 := hit_excl_general s m j (-s-1) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h17 := hit_excl_general s m j (-s) (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h18 := hit_excl_general s m j (-s) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h28 := hit_excl_general s m j (-1) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h37 := hit_excl_general s m j 0 (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h38 := hit_excl_general s m j 0 (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h47 := hit_excl_general s m j 1 (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h57 := hit_excl_general s m j s (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h58 := hit_excl_general s m j s (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h67 := hit_excl_general s m j (s+1) (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h68 := hit_excl_general s m j (s+1) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h78 := hit_excl_general s m j (1-s) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  cases x <;> simp [eParityG,selG,hit_shift,
    show -s+1 = 1-s by omega, show 1+s=s+1 by omega,
    show -s-1+s=(-1) by omega, show -1+s=s-1 by omega]
  all_goals (cases hc0 : hit m j (-s-1) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-s) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j s <;> try simp_all)
  all_goals (cases hc6 : hit m j (s+1) <;> try simp_all)
  all_goals (cases hc7 : hit m j (1-s) <;> try simp_all)
  all_goals (cases hc8 : hit m j (s-1) <;> try simp_all)

theorem partner_even_o_G (s m j : Int) (hs : 2≤s) (hm : 2*s+3≤m) (x : Kind) :
  oParityG s m x j = false := by
  have h01 := hit_excl_general s m j (-s-1) (-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h02 := hit_excl_general s m j (-s-1) (-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h03 := hit_excl_general s m j (-s-1) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h04 := hit_excl_general s m j (-s-1) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h05 := hit_excl_general s m j (-s-1) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h06 := hit_excl_general s m j (-s-1) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h12 := hit_excl_general s m j (-s) (-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h13 := hit_excl_general s m j (-s) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h14 := hit_excl_general s m j (-s) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h15 := hit_excl_general s m j (-s) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h16 := hit_excl_general s m j (-s) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h23 := hit_excl_general s m j (-1) 0 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h24 := hit_excl_general s m j (-1) 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h25 := hit_excl_general s m j (-1) s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h26 := hit_excl_general s m j (-1) (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h34 := hit_excl_general s m j 0 1 hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h35 := hit_excl_general s m j 0 s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h36 := hit_excl_general s m j 0 (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h45 := hit_excl_general s m j 1 s hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h46 := hit_excl_general s m j 1 (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h56 := hit_excl_general s m j s (s+1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h07 := hit_excl_general s m j (-s-1) (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h08 := hit_excl_general s m j (-s-1) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h17 := hit_excl_general s m j (-s) (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h18 := hit_excl_general s m j (-s) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h28 := hit_excl_general s m j (-1) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h37 := hit_excl_general s m j 0 (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h38 := hit_excl_general s m j 0 (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h47 := hit_excl_general s m j 1 (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h57 := hit_excl_general s m j s (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h58 := hit_excl_general s m j s (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h67 := hit_excl_general s m j (s+1) (1-s) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h68 := hit_excl_general s m j (s+1) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  have h78 := hit_excl_general s m j (1-s) (s-1) hm (by omega) (by omega) (by omega) (by omega) (by omega)
  cases x <;> simp [oParityG,selG,hit_shift,
    show -s+1 = 1-s by omega, show 1+s=s+1 by omega,
    show -s-1+s=(-1) by omega, show -1+s=s-1 by omega]
  all_goals (cases hc0 : hit m j (-s-1) <;> try simp_all)
  all_goals (cases hc1 : hit m j (-s) <;> try simp_all)
  all_goals (cases hc2 : hit m j (-1) <;> try simp_all)
  all_goals (cases hc3 : hit m j 0 <;> try simp_all)
  all_goals (cases hc4 : hit m j 1 <;> try simp_all)
  all_goals (cases hc5 : hit m j s <;> try simp_all)
  all_goals (cases hc6 : hit m j (s+1) <;> try simp_all)
  all_goals (cases hc7 : hit m j (1-s) <;> try simp_all)
  all_goals (cases hc8 : hit m j (s-1) <;> try simp_all)

def insideG (s m v : Int) : Prop := 0 < v % (2*m) ∧ v % (2*m) < 2*s+1
def crossesC0G (s m j : Int) : Prop :=
  (insideG s m (2*j) ∧ ¬ insideG s m (2*j+2*s+1)) ∨
  (¬ insideG s m (2*j) ∧ insideG s m (2*j+2*s+1))

theorem crossing_offsets_G (s m j : Int) (hs : 2≤s) (hm : 2*s+3≤m)
    (hj : 0≤j) (hj' : j<m) :
  crossesC0G s m j ↔ (1≤j ∧ j≤s) ∨ (m-s≤j ∧ j<m) := by
  have he : (2*j)%(2*m) = 2*j := Int.emod_eq_of_lt (by omega) (by omega)
  by_cases ho : 2*j+2*s+1 < 2*m
  · have hh : (2*j+2*s+1)%(2*m) = 2*j+2*s+1 := Int.emod_eq_of_lt (by omega) ho
    unfold crossesC0G insideG
    rw [he,hh]
    omega
  · have hh : (2*j+2*s+1)%(2*m) = 2*j+2*s+1-2*m := by
      rw [← emod_sub_modulus (2*j+2*s+1) (2*m)]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    unfold crossesC0G insideG
    rw [he,hh]
    omega

theorem selected_G_CC_exact (s m j : Int) (hs : 2≤s) (hm : 2*s+3≤m)
    (hj : 0≤j) (hj' : j<m) :
  selG s m C C j = true ↔ j=1 ∨ j=m-1 := by
  exact selected_CC_crosses m j (by omega) hj hj'

theorem selected_G_CC_crosses (s m j : Int) (hs : 2≤s) (hm : 2*s+3≤m)
    (hj : 0≤j) (hj' : j<m) (hsel : selG s m C C j = true) :
  crossesC0G s m j := by
  have hh := (selected_G_CC_exact s m j hs hm hj hj').mp hsel
  apply (crossing_offsets_G s m j hs hm hj hj').mpr
  omega

theorem specializes_at_two (m j : Int) (x y : Kind) :
  selG 2 m x y j = sel m x y j := by
  cases x <;> cases y <;> rfl

def delta (s : Int) : Kind → Int | A => 0 | B => -1 | C => s

theorem difference_bounds (s : Int) (hs : 2≤s) (x y : Kind) :
    -s-1 ≤ delta s x - delta s y ∧ delta s x - delta s y ≤ s+1 := by
  cases x <;> cases y <;> simp [delta] <;> omega

theorem ordered_difference_unique (s m : Int) (hs : 2≤s) (hm : 2*s+3≤m)
    (x y u v : Kind) (hxy : x ≠ y) (huv : u ≠ v)
    (h : (delta s x - delta s y)%m = (delta s u - delta s v)%m) :
    x=u ∧ y=v := by
  have b1 := difference_bounds s hs x y
  have b2 := difference_bounds s hs u v
  have hh : delta s x - delta s y = delta s u - delta s v := by
    by_cases h' : delta s x - delta s y = delta s u - delta s v
    · exact h'
    · exact False.elim (distinct_general s m _ _ hm b1.1 b1.2 b2.1 b2.2 h' h)
  cases x <;> cases y <;> cases u <;> cases v <;> simp [delta] at hxy huv hh ⊢ <;> omega

end LCFGeneral80

#print axioms LCF80.hit_shift
#print axioms LCF80.distinct_small
#print axioms LCF80.hit_excl
#print axioms LCF80.hit_reverse
#print axioms LCF80.selected_symmetric
#print axioms LCF80.selected_remote
#print axioms LCF80.partner_even_e
#print axioms LCF80.partner_even_o
#print axioms LCF80.crossing_offsets
#print axioms LCF80.selected_CC_crosses
#print axioms LCF80.selected_pair_unique
#print axioms LCF80.delete_color
#print axioms LCF80.cycle_contract_color
#print axioms LCF80.even_page
#print axioms LCFGeneral80.distinct_general
#print axioms LCFGeneral80.hit_excl_general
#print axioms LCFGeneral80.selected_symmetric_G
#print axioms LCFGeneral80.selected_remote_G
#print axioms LCFGeneral80.partner_even_e_G
#print axioms LCFGeneral80.partner_even_o_G
#print axioms LCFGeneral80.crossing_offsets_G
#print axioms LCFGeneral80.selected_G_CC_exact
#print axioms LCFGeneral80.selected_G_CC_crosses
#print axioms LCFGeneral80.specializes_at_two
#print axioms LCFGeneral80.difference_bounds
#print axioms LCFGeneral80.ordered_difference_unique
