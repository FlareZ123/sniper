import Std

namespace EightFactors99

-- All numbers are exact; a row lists R, r, sum Rq, square flag,
-- a, K, t, C, tau. Cross multiplication checks the analytic cutoffs.
def rows : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat) := [
 (60,5,20,0,6,208,6,7,40), (50,5,230,1,8,293,8,7,45),
 (120,6,171,0,8,304,8,7,48), (160,5,2,0,6,208,6,7,48),
 (488,7,62,0,8,307,10,7,60), (728,8,41,0,8,317,10,8,64),
 (1488,9,1193,0,10,443,12,7,72), (2000,10,8167,1,12,606,12,7,81),
 (3984,9,2,0,9,393,12,8,80), (18384,12,337,0,11,574,16,8,96),
 (57568,14,4671,0,12,687,16,8,108)]

def checkTail (v : Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
 let (R,r,Q,sq,a,K,t,_,_) := v
 let A := R*(1+sq)+10*(Q-R*sq)
 let d1 := (t-2)*361*K
 let n1 := 400*t*(a*a+2*a+2)
 let d2 := 2*(K+1-r)
 let n2 := r*(r-1)
 decide (27^a ≥ A*10^a ∧ K≥101 ∧ 2<t ∧ t≤32 ∧ K+1>r ∧
   1000*(n1*d2+n2*d1)+d1*d2 < 450*d1*d2 ∧
   1000*K*A ≤ 2^(19*(K-1)/(20*t)))

theorem tail_rows : rows.all checkTail = true := by decide

-- 1/(.99 C K*2)+2T/(.99^2 C K)+1/(.99 C K^2*2)<.1
-- and (3/.99)/(.9^3*.99^2 C)+T^2/(.9^4*.99^4 C^2 K)<1.
def checkEarly (v : Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
 let (_,_,_,_,_,K,_,C,T) := v
 let a := 100*(99*K+99)+40000*T*K
 let b := 2*99^2*C*K*K
 let d1 := 9^3*99^3*C
 let n1 := 3*10^3*100^3
 let d2 := 9^4*99^4*C*C*K
 let n2 := T*T*10^4*100^4
 decide (10*a < b ∧ n1*d2+n2*d1 < d1*d2)

theorem early_rows : rows.all checkEarly = true := by decide

theorem normalized_margin_scalar : 2*9*20*3 + 9*9 < 20*20*3 := by decide

theorem early_ratio_step (k h : Nat) (hk : 6 ≤ k) (hh : 6 ≤ h) :
  3*(k+h) ≤ k*h := by
  obtain ⟨a,rfl⟩ := Nat.exists_eq_add_of_le hk
  obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le hh
  simp only [Nat.add_mul,Nat.mul_add]
  omega

#print axioms tail_rows
#print axioms early_rows
#print axioms normalized_margin_scalar
#print axioms early_ratio_step
end EightFactors99
