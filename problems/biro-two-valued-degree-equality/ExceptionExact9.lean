import Std

namespace ExceptionExact9

-- Degree and characteristic arithmetic for the final simultaneous obstruction.
theorem s_lt_m_sum (e k d qA : Int)
    (hd : 2*d=5*k-4*e-3) (hq : 2*qA=4*e-3*k-1) :
    qA+d+1=k-1 := by omega

theorem low_degree_product (e k d qA : Int) (hk : k≤e-1)
    (hd : 0≤d) (hq : 0≤qA) (hs : qA+d+1=k-1) :
    qA<e ∧ d+1<e ∧ qA+d+1<e := by omega

theorem late_min_product (e k qA : Int) (he : 6≤e)
    (hk : k≤e-1) (hl : e≤k+1) (hq : 2*qA=4*e-3*k-1) :
    k=e-1 ∧ qA+1<e := by omega

theorem exact_degree_forces_constant (d q a : Nat)
    (ha : a=q) (hp : a=d+q) : d=0 := by omega

theorem final_positive_degree (e k p : Int)
    (he : 0<e) (hk : 0<k) (hb : k≤e-1) (hp : p=9*e+5) :
    0<k ∧ k<p := by omega

theorem first_small_case (k : Int) (hk : 0≤k) (ho : k%2=1)
    (hb : 3*k≤4*2-1) : k=1 := by omega

theorem second_small_case (k : Int) (hk : 0≤k) (ho : k%2=1)
    (hb : 3*k≤4*4-1) : k=1 ∨ k=3 ∨ k=5 := by omega

theorem p23_scalar_obstruction : (265 : Int) % 23 ≠ 0 ∧ (192 : Int) % 23 ≠ 0 := by decide

-- Coefficient n of 16 w w' + 35 w + 18(Y-1) over F_41.
def w (i : Nat) : Int := ([35,13,30,8,29,8,7] : List Int)[i]?.getD 0

def residual (n : Nat) : Int :=
    16 * ((List.range (n+1)).foldl (fun acc i =>
      acc + (Int.ofNat (n+1-i)) * w i * w (n+1-i)) 0)
    + 35*w n + (if n=1 then 18 else 0) - (if n=0 then 18 else 0)

theorem p41_abel_initial : (7*w 0+1)%41=0 := by decide

theorem p41_abel_residuals : (List.range 6).all (fun n => residual n % 41 == 0) = true := by decide

theorem p41_abel_pivots : (List.range 6).all (fun n =>
    (16*Int.ofNat (n+1)*w 0)%41 != 0) = true := by decide

theorem p41_abel_nonzero : w 6 % 41 ≠ 0 := by decide

theorem witness_squares : (List.all ([1,9,17,11] : List Nat) (fun x =>
    (List.range 19).any (fun y => (y*y)%19 == x))) = true := by decide

theorem witness_moments : (1+9+17+11 : Nat)%19=0 ∧
    (1+9*9+17*17+11*11 : Nat)%19=17 := by decide

theorem witness_ratio : 4*14>3*18 ∧ (9*14 : Nat)=7*18 := by decide

#print axioms s_lt_m_sum
#print axioms low_degree_product
#print axioms late_min_product
#print axioms exact_degree_forces_constant
#print axioms final_positive_degree
#print axioms first_small_case
#print axioms second_small_case
#print axioms p23_scalar_obstruction
#print axioms p41_abel_initial
#print axioms p41_abel_residuals
#print axioms p41_abel_pivots
#print axioms p41_abel_nonzero
#print axioms witness_squares
#print axioms witness_moments
#print axioms witness_ratio
end ExceptionExact9
