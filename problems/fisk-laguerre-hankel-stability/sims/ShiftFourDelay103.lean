import ShiftFourConvolution103
namespace FiskShiftFour103

def Drift (b : Int) (i j : Nat) : Int :=
  let I := Int.ofNat i
  let J := Int.ofNat j
  (2*I+1)*J*(b-I*(I+1))*(J-I-1) +
  (2*J+1)*I*(b-J*(J+1))*(I-J-1)

theorem drift_identity (b i j : Int) :
    (2*i+1)*j*(b-i*(i+1))*(j-i-1) +
    (2*j+1)*i*(b-j*(j+1))*(i-j-1) =
    b*(i+j)*(i+j-1)+(2*(i+j)^3+5*(i+j)^2+3*(i+j)+2-8*b)*(i*j)-
      (8*(i+j)+16)*(i*j)^2 := by grind

theorem drift_sum_zero (p : Nat → Int) (b : Int) (hp : Recurrence p b) (k : Nat) :
    S (fun i j => Drift b i j*p i*p j) (k+1)=0 := by
  apply Int.eq_of_mul_eq_mul_left (a := 2) (by decide)
  rw [← S_scale]
  have he : S (fun i j => 2*(Drift b i j*p i*p j)) (k+1) =
      S (fun i j =>
        (Int.ofNat i+1)*p (i+1)*Int.ofNat j*p j*(Int.ofNat j-Int.ofNat i-1) +
        (Int.ofNat j+1)*p (j+1)*Int.ofNat i*p i*(Int.ofNat i-Int.ofNat j-1)) (k+1) := by
    apply S_congr
    intro i j hij
    have hi := hp i
    have hj := hp j
    unfold Drift
    grind
  rw [he,S_add]
  rw [S_right_zero k _ (by simp)]
  rw [S_left_zero k _ (by simp)]
  rw [← S_add]
  have h : S (fun i j =>
        (Int.ofNat i+1)*p (i+1)*Int.ofNat (j+1)*p (j+1)*(Int.ofNat (j+1)-Int.ofNat i-1) +
        (Int.ofNat j+1)*p (j+1)*Int.ofNat (i+1)*p (i+1)*(Int.ofNat (i+1)-Int.ofNat j-1)) k =
      S (fun _ _ => 0) k := by
    apply S_congr
    intro i j hij
    simp only [Int.ofNat_eq_natCast,Int.natCast_add,Int.ofNat_one]
    grind
  rw [h]
  have zeroS : ∀ n : Nat, S (fun _ _ => 0) n=0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      change 0+S (fun _ _ => 0) n=0
      rw [ih]
      decide
  rw [zeroS]
  decide

theorem stationary_moment (p : Nat → Int) (b : Int) (hp : Recurrence p b) (k : Nat) :
    (8*Int.ofNat k+16)*Us p k =
      b*Int.ofNat k*(Int.ofNat k-1)*Zs p k+
      (2*(Int.ofNat k)^3+5*(Int.ofNat k)^2+3*Int.ofNat k+2-8*b)*Ts p k := by
  cases k with
  | zero => simp [Us,Ts,Zs,S]
  | succ k =>
    have h := drift_sum_zero p b hp k
    have he : S (fun i j => Drift b i j*p i*p j) (k+1) =
        b*Int.ofNat (k+1)*(Int.ofNat (k+1)-1)*Zs p (k+1)+
        (2*(Int.ofNat (k+1))^3+5*(Int.ofNat (k+1))^2+3*Int.ofNat (k+1)+2-8*b)*Ts p (k+1)-
        (8*Int.ofNat (k+1)+16)*Us p (k+1) := by
      calc
        _ = S (fun i j =>
           b*Int.ofNat (k+1)*(Int.ofNat (k+1)-1)*(p i*p j)+
           (2*(Int.ofNat (k+1))^3+5*(Int.ofNat (k+1))^2+3*Int.ofNat (k+1)+2-8*b)*
             (Int.ofNat i*Int.ofNat j*p i*p j)+
           (-(8*Int.ofNat (k+1)+16))*((Int.ofNat i*Int.ofNat j)^2*p i*p j)) (k+1) := by
             apply S_congr
             intro i j hij
             have hc : Int.ofNat i+Int.ofNat j=Int.ofNat (k+1) := by
               have hh := congrArg Int.ofNat hij
               simpa only [Int.ofNat_eq_natCast,Int.natCast_add] using hh
             have hd := drift_identity b (Int.ofNat i) (Int.ofNat j)
             unfold Drift
             grind
        _ = _ := by
          unfold Zs Ts Us
          rw [S_add,S_add,S_scale,S_scale,S_scale]
          grind
    rw [he] at h
    omega

#print axioms drift_identity
#print axioms drift_sum_zero
#print axioms stationary_moment

theorem pair_base_strict (p : Nat → Int) (b : Int) (hp : Recurrence p b)
    (h0 : 0<p 0) (h1 : 0<p 1) :
    0<8*Ts p 2-2*Zs p 2 := by
  have hrec0 := hp 0
  have hrec1 := hp 1
  change 1*p 1=2*1*(b-0)*p 0 at hrec0
  change 2*p 2=2*3*(b-1*2)*p 1 at hrec1
  have hpos := Int.mul_pos h0 h1
  have hpos24 := Int.mul_pos (show (0:Int)<24 by decide) hpos
  have he : p 1=2*b*p 0 := by grind
  have he1 : p 2=3*(b-2)*p 1 := by grind
  have hd : p 1-2*(b-2)*p 0=4*p 0 := by grind
  have eq : 8*Ts p 2-2*Zs p 2=24*(p 0*p 1) := by
    calc
      _ = 6*p 1*p 1-4*p 0*p 2 := by
        unfold Ts Zs
        simp only [S]
        grind
      _ = 6*p 1*(p 1-2*(b-2)*p 0) := by
        rw [he1]
        grind
      _ = _ := by rw [hd]; grind
  rw [eq]
  exact hpos24

theorem pair_excess_positive (p : Nat → Int) (N k : Nat)
    (hN : 1≤N) (hp : Recurrence p (Int.ofNat N*(Int.ofNat N+1)))
    (h0 : 0<p 0) (hk : 2≤k) (hs : k≤2*N) :
    0<8*Ts p k-Int.ofNat k*(Int.ofNat k-1)*Zs p k := by
  have hpos := recurrence_positive p N hp h0
  have hzero := recurrence_zero p N hp
  have hn : ∀ i, 0≤p i := by
    intro i
    by_cases h : i≤N
    · exact Int.le_of_lt (hpos i h)
    · rw [hzero i (by omega)]
      decide
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hb : k=1
    · subst k
      exact pair_base_strict p _ hp h0 (hpos 1 hN)
    · have hkk : 2≤k := by omega
      have hh := ih hkk (by omega)
      have hz := Z_positive p N k (by omega) hn hpos
      have hz1 := Z_positive p N (k+1) hs hn hpos
      have hm := pair_monotonicity p _ hp hn k
      have hk1 : 0<Int.ofNat k+1 := by rw [Int.ofNat_eq_natCast]; omega
      have hkm : 0<Int.ofNat k-1 := by rw [Int.ofNat_eq_natCast]; omega
      have hm8 := Int.mul_le_mul_of_nonneg_left hm (show (0:Int)≤8 by decide)
      have hh1 := Int.mul_pos (Int.mul_pos hk1 hz1) hh
      have hgoal : 0<(Int.ofNat k-1)*Zs p k*
          (8*Ts p (k+1)-(Int.ofNat k+1)*Int.ofNat k*Zs p (k+1)) := by
        have eq : (Int.ofNat k-1)*Zs p k*
          (8*Ts p (k+1)-(Int.ofNat k+1)*Int.ofNat k*Zs p (k+1)) =
          8*((Int.ofNat k-1)*Ts p (k+1)*Zs p k -
             (Int.ofNat k+1)*Ts p k*Zs p (k+1))+
          ((Int.ofNat k+1)*Zs p (k+1))*
            (8*Ts p k-Int.ofNat k*(Int.ofNat k-1)*Zs p k) := by grind
        rw [eq]
        have hh2 : 0≤(Int.ofNat k-1)*Ts p (k+1)*Zs p k -
             (Int.ofNat k+1)*Ts p k*Zs p (k+1) := by omega
        have hh3 := Int.mul_nonneg (show (0:Int)≤8 by decide) hh2
        omega
      have h := Int.pos_of_mul_pos_right hgoal (Int.mul_pos hkm hz)
      simpa only [Int.ofNat_eq_natCast,Int.natCast_add,Int.ofNat_one,Int.add_sub_cancel] using h

#print axioms pair_base_strict
#print axioms pair_excess_positive

-- Cleared coefficient identity for the group-delay deficit (see manuscript).
-- c1, c2 are consecutive coefficients of C^2, and D the coefficient of U/P.
theorem deficit_elimination (k b z t u z1 t1 c1 c2 d : Int)
    (hk : 2≤k)
    (hz : z1=(4*b-4*k^2-2*k)*z+12*t)
    (ht : (k-1)*t1=(k+1)*((4*b-4*k^2-2*k)*t+12*u))
    (hm : (8*k+16)*u=b*k*(k-1)*z+(2*k^3+5*k^2+3*k+2-8*b)*t)
    (hc1 : k*c1=2*k^2*z-8*t)
    (hc2 : (k+1)*c2=2*(k+1)^2*z1-8*t1)
    (hd : d=c2+4*(k^2-b)*c1-3*z1+(8*b-2*k)*z) :
    k*(k+2)*d=8*b*(8*t-k*(k-1)*z) := by
  have hn : (k-1)*(k+1)≠0 := by
    exact Int.ne_of_gt (Int.mul_pos (by omega) (by omega))
  apply Int.eq_of_mul_eq_mul_left (a := (k-1)*(k+1)) hn
  have ed : d-(c2+4*(k^2-b)*c1-3*z1+(8*b-2*k)*z)=0 := by omega
  have ec2 : (k+1)*c2-(2*(k+1)^2*z1-8*t1)=0 := by omega
  have ec1 : k*c1-(2*k^2*z-8*t)=0 := by omega
  have et : (k-1)*t1-(k+1)*((4*b-4*k^2-2*k)*t+12*u)=0 := by omega
  have ez : z1-((4*b-4*k^2-2*k)*z+12*t)=0 := by omega
  have em : (8*k+16)*u-(b*k*(k-1)*z+(2*k^3+5*k^2+3*k+2-8*b)*t)=0 := by omega
  have cert :
      (k-1)*(k+1)*(k*(k+2)*d) -
      (k-1)*(k+1)*(8*b*(8*t-k*(k-1)*z)) =
      k*(k-1)*(k+1)*(k+2)*(d-(c2+4*(k^2-b)*c1-3*z1+(8*b-2*k)*z)) +
      k*(k-1)*(k+2)*((k+1)*c2-(2*(k+1)^2*z1-8*t1)) -
      4*(b-k^2)*(k-1)*(k+1)*(k+2)*(k*c1-(2*k^2*z-8*t)) -
      8*k*(k+2)*((k-1)*t1-(k+1)*((4*b-4*k^2-2*k)*t+12*u)) +
      k*(k-1)*(k+1)*(k+2)*(2*k-1)*(z1-((4*b-4*k^2-2*k)*z+12*t)) -
      12*k*(k+1)*((8*k+16)*u-(b*k*(k-1)*z+(2*k^3+5*k^2+3*k+2-8*b)*t)) := by
    clear ed ec2 ec1 et ez em hz ht hm hc1 hc2 hd hk hn
    grind
  rw [ed,ec2,ec1,et,ez,em] at cert
  omega

#print axioms deficit_elimination
end FiskShiftFour103
