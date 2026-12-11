import Std

/-! Independent integer certificate for the exact four-piece defect-two
problem. The geometric model supplies the cap norm and the three Y-piece
area deviations. No orbit enumeration, native_decide, or extra axioms. -/
namespace Roldan115

-- All doubled deviations in a four-piece partition, in triangle units.
def Close (e a b c : Int) : Prop :=
  e+a+b+c=0 ∧ e-a≤4 ∧ a-e≤4 ∧ e-b≤4 ∧ b-e≤4 ∧ e-c≤4 ∧ c-e≤4 ∧
  a-b≤4 ∧ b-a≤4 ∧ a-c≤4 ∧ c-a≤4 ∧ b-c≤4 ∧ c-b≤4

theorem close_bound (e a b c : Int) (h : Close e a b c) :
    -3≤e ∧ e≤3 ∧ -3≤a ∧ a≤3 ∧ -3≤b ∧ b≤3 ∧ -3≤c ∧ c≤3 := by
  unfold Close at h
  omega

theorem square_mod8 (x : Int) : x*x%8=0 ∨ x*x%8=1 ∨ x*x%8=4 := by
  rw [Int.mul_emod]
  have h : x%8=0 ∨ x%8=1 ∨ x%8=2 ∨ x%8=3 ∨ x%8=4 ∨ x%8=5 ∨ x%8=6 ∨ x%8=7 := by omega
  rcases h with h|h|h|h|h|h|h|h <;> simp [h]

theorem odd_square_mod8 (x : Int) (hodd : x%2=1) : x*x%8=1 := by
  rw [Int.mul_emod]
  have h : x%8=1 ∨ x%8=3 ∨ x%8=5 ∨ x%8=7 := by omega
  rcases h with h|h|h|h <;> simp [h]

theorem square_mod3 (x : Int) : x*x%3=0 ∨ x*x%3=1 := by
  rw [Int.mul_emod]
  have h : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
  rcases h with h|h|h <;> simp [h]

theorem square_zero_mod3 (x : Int) (h : x*x%3=0) : x%3=0 := by
  rw [Int.mul_emod] at h
  have hr : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
  rcases hr with h'|h'|h' <;> simp_all

-- The exact literal Pell cap branches; zero norm and positive Pell family
-- are excluded by the supplied geometry/elementary Pell argument.
theorem cap_branches (n x e : Int) (h : 2*x*x-5*n*n=e)
    (hlo : -3≤e) (hhi : e≤3) (hne : e≠0) (hpos : e≠2) :
    (n%2=0 ∧ e= -2) ∨ (n%2=1 ∧ (e= -3 ∨ e=3)) := by
  have hpar : e%2=n%2 := by
    have hP' : 2*(x*x)-5*(n*n)=e := by grind
    have hmod := congrArg (fun z : Int => z%2) hP'
    change (2*(x*x)-5*(n*n))%2=e%2 at hmod
    rw [Int.sub_emod,Int.mul_emod 2 (x*x) 2,Int.mul_emod 5 (n*n) 2,Int.mul_emod n n 2] at hmod
    have hn : n%2=0 ∨ n%2=1 := by omega
    rcases hn with hn|hn <;> simp [hn] at hmod <;> omega
  by_cases hn : n%2=0
  · left; omega
  · right
    have hno : n%2=1 := by omega
    have hns := odd_square_mod8 n hno
    have hxs := square_mod8 x
    have hh : (2*(x*x)-5*(n*n))%8=e%8 := by rw [← h]; congr 1 <;> grind
    rw [Int.sub_emod,Int.mul_emod 2 (x*x) 8,Int.mul_emod 5 (n*n) 8,hns] at hh
    rcases hxs with hxs|hxs|hxs <;> simp [hxs] at hh <;> omega

-- The integer Runge identity with arbitrary deviations, rather than only
-- the final e=-3, b=c=1 specialization in the candidate manuscript.
def poly (n x t k : Int) : Int :=
  52*k*k+4*k*n-16*k*x-39*n*n+(9*n+3*x)*t

theorem general_invariant (n x t k e b c : Int)
    (hP : 2*x*x-5*n*n=e) (hB : 4*t*k=3*n*n+b)
    (hC : 2*(3*n-x)*(k+n-t)+t*t=4*n*n+c) :
    t*poly n x t k = (13*b+3*e)*k+(b+9*c+3*e)*n+(-4*b+3*c)*x-3*e*t := by
  have hp : 2*(3*n-x)*(3*n+x)=13*n*n-e := by grind
  have hb : (4*t*k)*(13*k+n-4*x)=(3*n*n+b)*(13*k+n-4*x) := by rw [hB]
  have hc : 3*(3*n+x)*(2*(3*n-x)*(k+n-t)+t*t)=3*(3*n+x)*(4*n*n+c) := by rw [hC]
  have hd : (2*(3*n-x)*(3*n+x))*(3*(k+n-t))=(13*n*n-e)*(3*(k+n-t)) := by rw [hp]
  unfold poly
  grind

-- Independent inequalities from the defining equations, using exact
-- integer products. The remainder d is strictly between 4t and 5t.
theorem odd_negative (n x t k : Int) (hn : 2≤n) (hx : 0<x)
    (ht : 0<t) (htk : t<k) (hk : k<n)
    (hP : 2*x*x-5*n*n= -3) (hB : 4*t*k=3*n*n+1)
    (hC : 2*(3*n-x)*(k+n-t)+t*t=4*n*n+1) : False := by
  have hn0 : 0<n := by omega
  have hn2 : 4≤n*n := Int.le_trans (by decide : (4:Int)≤2*2) (Int.mul_self_le_mul_self (by decide) hn)
  have hxlo : 5*n≤4*x := by
    by_cases h : 5*n≤4*x
    · exact h
    · have hh := Int.mul_lt_mul_of_pos_left (show 4*x<5*n by omega) (show 0<4*x+5*n by omega)
      grind
  have hxhi : x<3*n := by
    by_cases h : x<3*n
    · exact h
    · have hh := Int.mul_le_mul_of_nonneg_left (show 3*n≤x by omega) (show 0≤x+3*n by omega)
      grind
  have hlow : 4*t<n-x+4*k := by
    by_cases h : 4*t<n-x+4*k
    · exact h
    · have hh := Int.mul_le_mul_of_nonneg_left (show 4*(k+n-t)≤3*n+x by omega) (show 0≤2*(3*n-x) by omega)
      have htlt := Int.mul_lt_mul_of_pos_left htk ht
      have hnorm : 2*(3*n-x)*(3*n+x)=13*n*n+3 := by grind
      grind
  have h4t : 3*n<4*t := by
    have hh := Int.mul_lt_mul_of_pos_left hk (show 0<4*t by omega)
    by_cases h : 3*n<4*t
    · exact h
    · have h' := Int.mul_le_mul_of_nonneg_right (show 4*t≤3*n by omega) (show 0≤n by omega)
      grind
  have hhigh : n-x+4*k<5*t := by omega
  have hp := general_invariant n x t k (-3) 1 1 hP hB hC
  have hp' : t*(poly n x t k-9)=n-x+4*k := by grind
  -- A divisible integer between consecutive multiples of t is impossible.
  by_cases h : poly n x t k-9≤4
  · have hh := Int.mul_le_mul_of_nonneg_left h (show 0≤t by omega)
    grind
  · have hh := Int.mul_le_mul_of_nonneg_left (show 5≤poly n x t k-9 by omega) (show 0≤t by omega)
    grind

-- Even negative norm: x^2-10*m^2=-1 forces m odd, x=0 mod3,
-- and then the second Y equation forces an impossible square mod3.
theorem even_negative_mod3 (m x t k : Int)
    (hP : x*x-10*m*m= -1)
    (hC : 2*(6*m-x)*(k+2*m-t)+t*t=16*m*m+1) : False := by
  have hm := square_mod3 m
  have hx := square_mod3 x
  have hh : ((x*x)-10*(m*m))%3=(-1:Int)%3 := by rw [← hP]; congr 1 <;> grind
  rw [Int.sub_emod,Int.mul_emod 10 (m*m) 3] at hh
  have hm' : m*m%3=1 := by omega
  have hx' : x*x%3=0 := by omega
  have hx0 := square_zero_mod3 x hx'
  have hg : (6*m-x)%3=0 := by omega
  have hC' : 2*(6*m-x)*(k+2*m-t)+t*t=16*(m*m)+1 := by grind
  have hh2 := congrArg (fun z : Int => z%3) hC'
  change (2*(6*m-x)*(k+2*m-t)+t*t)%3=(16*(m*m)+1)%3 at hh2
  have hleft : (2*(6*m-x)*(k+2*m-t))%3=0 := by
    rw [Int.mul_emod,Int.mul_emod 2 (6*m-x) 3,hg]
    simp
  have hright : (16*(m*m)+1)%3=2 := by
    rw [Int.add_emod,Int.mul_emod 16 (m*m) 3,hm']
    decide
  rw [Int.add_emod,hleft,hright] at hh2
  simp at hh2
  have hs := square_mod3 t
  omega

-- The entire localized Y arithmetic, from literal four doubled deviations
-- with pairwise range <=4 and the exact area identities. No restriction to
-- the odd-negative branch is silently built into the formal statement.
theorem y_excluded (n x t k e a b c : Int)
    (hn : 2≤n) (hx : 0<x) (ht : 0<t) (htk : t<k) (hk : k<n)
    (hclose : Close e a b c)
    (hP : 2*x*x-5*n*n=e)
    (hB : 4*t*k=3*n*n+b)
    (hA : 4*(3*n-x)*(k+n-t)+2*t*t=8*n*n+a+b)
    (hne : e≠0) (hpos : e≠2)
    (hpa : a%2=n%2) (hpb : b%2=n%2) (hpc : c%2=n%2) : False := by
  have hbnds := close_bound e a b c hclose
  obtain ⟨he0,he1,ha0,ha1,hb0,hb1,hc0,hc1⟩ := hbnds
  have hcl := hclose
  unfold Close at hcl
  rcases cap_branches n x e hP he0 he1 hne hpos with hE|hO
  · obtain ⟨hnEven,he⟩ := hE
    let m := n/2
    have hnm : n=2*m := by dsimp [m]; omega
    have hpm : x*x-10*m*m= -1 := by grind
    have hmOdd : m%2=1 := by
      by_cases h : m%2=1
      · exact h
      · have hmEven : m%2=0 := by omega
        have hmm : m*m%4=0 := by
          rw [Int.mul_emod]
          have hr : m%4=0 ∨ m%4=2 := by omega
          rcases hr with hr|hr <;> simp [hr]
        have hh : x*x%8=7 := by
          have hp' : x*x-10*(m*m)= -1 := by grind
          have hh' := congrArg (fun z : Int => z%8) hp'
          change (x*x-10*(m*m))%8=(-1:Int)%8 at hh'
          have hr : m*m%8=0 ∨ m*m%8=4 := by omega
          rw [Int.sub_emod,Int.mul_emod 10 (m*m) 8] at hh'
          rcases hr with hr|hr <;> simp [hr] at hh' <;> omega
        have hs := square_mod8 x
        omega
    have hb : b=0 := by
      have hbb : 4*t*k=12*m*m+b := by grind
      have hh : b%4=0 := by
        have h1 : (4*t*k)%4=0 := by grind
        have h2 : (12*m*m)%4=0 := by grind
        have h3 := congrArg (fun z : Int => z%4) hbb
        rw [Int.add_emod,h2,h1] at h3
        omega
      omega
    have htkm : t*k=3*m*m := by grind
    have hmm := odd_square_mod8 m hmOdd
    have htodd : t%2=1 := by
      have hh' : t*k=3*(m*m) := by grind
      have hh := congrArg (fun z : Int => z%2) hh'
      change (t*k)%2=(3*(m*m))%2 at hh
      rw [Int.mul_emod t k 2, Int.mul_emod 3 (m*m) 2] at hh
      have hmmm : m*m%2=1 := by omega
      have ht' : t%2=0 ∨ t%2=1 := by omega
      rcases ht' with h|h <;> simp [h,hmmm] at hh <;> omega
    have htt := odd_square_mod8 t htodd
    have haMod : a%4=2 := by
      have hh' : 4*(3*n-x)*(k+n-t)+2*(t*t)=8*n*n+a := by grind
      have hh := congrArg (fun z : Int => z%4) hh'
      change (4*(3*n-x)*(k+n-t)+2*(t*t))%4=(8*n*n+a)%4 at hh
      have h1 : (4*(3*n-x)*(k+n-t))%4=0 := by grind
      have h2 : (8*n*n)%4=0 := by grind
      have h3 : (2*(t*t))%4=2 := by
        have htt4 : t*t%4=1 := by omega
        rw [Int.mul_emod 2 (t*t) 4,htt4]
        decide
      rw [Int.add_emod (4*(3*n-x)*(k+n-t)) (2*(t*t)) 4,h1,h3,Int.add_emod (8*n*n) a 4,h2] at hh
      omega
    have ha : a=2 := by omega
    have hAs : 4*(3*n-x)*(k+n-t)+2*t*t=8*n*n+2 := by omega
    have hA2 : 2*(3*n-x)*(k+n-t)+t*t=4*n*n+1 := by grind only
    have hc' : 2*(6*m-x)*(k+2*m-t)+t*t=16*m*m+1 := by
      rw [hnm] at hA2
      grind only
    exact even_negative_mod3 m x t k hpm hc'
  · obtain ⟨hnOdd,he⟩ := hO
    rcases he with he|he
    · have ha : a=1 := by omega
      have hb : b=1 := by omega
      have hAs : 4*(3*n-x)*(k+n-t)+2*t*t=8*n*n+2 := by omega
      have hA2 : 2*(3*n-x)*(k+n-t)+t*t=4*n*n+1 := by grind only
      exact odd_negative n x t k hn hx ht htk hk (by omega) (by omega) hA2
    · have hb : b= -1 := by omega
      have hn2 := odd_square_mod8 n hnOdd
      have hB' : 4*t*k=3*(n*n)-1 := by grind only
      have hh := congrArg (fun z : Int => z%4) hB'
      change (4*t*k)%4=(3*(n*n)-1)%4 at hh
      have h1 : (4*t*k)%4=0 := by grind
      have hnn : n*n%4=1 := by omega
      rw [Int.sub_emod,Int.mul_emod 3 (n*n) 4,h1,hnn] at hh
      simp at hh

#print axioms close_bound
#print axioms cap_branches
#print axioms general_invariant
#print axioms odd_negative
#print axioms even_negative_mod3
#print axioms y_excluded
end Roldan115
