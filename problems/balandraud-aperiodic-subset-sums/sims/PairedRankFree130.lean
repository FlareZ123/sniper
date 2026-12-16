import Std

/-! Arithmetic for the rank-free paired minimal-counterexample reduction.
    Only Lean core/Std. The group-theoretic hypotheses in the manuscript
    are not asserted by these scalar theorems. -/
namespace PairedRankFree130

def F (n : Int) : Int := 1 + (n+1)*(n+1)/4

theorem F_bounds (n : Int) :
    n*n+2*n+4 ≤ 4*F n ∧ 4*F n ≤ n*n+2*n+5 := by
  unfold F
  let q := n / 2
  have he : n = 2*q ∨ n = 2*q+1 := by dsimp [q]; omega
  rcases he with he | ho
  · have h : (n+1)*(n+1) = 4*(q*q+q)+1 := by grind
    have h' : n*n+2*n = 4*(q*q+q) := by grind
    omega
  · have h : (n+1)*(n+1) = 4*((q+1)*(q+1)) := by grind
    have h' : n*n+2*n = 4*((q+1)*(q+1))-1 := by grind
    omega

theorem origin_two (m a : Int) (hm : 14 ≤ m) (ha : 0 ≤ a)
    (h : 2*F a < F m) : 7*a < 5*m := by
  have hfa := F_bounds a
  have hfm := F_bounds m
  by_cases hn : 7*a < 5*m
  · exact hn
  have hc : 0 ≤ 7*a-5*m := by omega
  have hcp : 0 ≤ (7*a-5*m)*(7*a+5*m) :=
    Int.mul_nonneg hc (by omega)
  have hs : (7*a-5*m)*(7*a+5*m) = 49*(a*a)-25*(m*m) := by grind
  have hml : 0 ≤ m*m := Int.mul_nonneg (by omega) (by omega)
  omega

theorem origin_five (m a : Int) (hm : 14 ≤ m) (ha : 0 ≤ a)
    (h : 5*F a < F m) : 20*a < 9*m := by
  have hfa := F_bounds a
  have hfm := F_bounds m
  by_cases hn : 20*a < 9*m
  · exact hn
  have hc : 0 ≤ 20*a-9*m := by omega
  have hcp : 0 ≤ (20*a-9*m)*(20*a+9*m) :=
    Int.mul_nonneg hc (by omega)
  have hs : (20*a-9*m)*(20*a+9*m) = 400*(a*a)-81*(m*m) := by grind
  have hml : 0 ≤ m*m := Int.mul_nonneg (by omega) (by omega)
  omega

theorem origin_eight (m a : Int) (hm : 14 ≤ m) (ha : 0 ≤ a)
    (h : 8*F a < F m) : 8*a < 3*m := by
  have hfa := F_bounds a
  have hfm := F_bounds m
  by_cases hn : 8*a < 3*m
  · exact hn
  have hc : 0 ≤ 8*a-3*m := by omega
  have hcp : 0 ≤ (8*a-3*m)*(8*a+3*m) :=
    Int.mul_nonneg hc (by omega)
  have hs : (8*a-3*m)*(8*a+3*m) = 64*(a*a)-9*(m*m) := by grind
  have hml : 0 ≤ m*m := Int.mul_nonneg (by omega) (by omega)
  omega

def liftD (h m d : Int) : Int :=
  4*h+(m-d)*(m-d)+2*(h*(m-d))-m*m-2*m-4

theorem half_bound (h a : Int) (hh : 20 ≤ h) (ha : 0 ≤ a)
    (hf : F a < h) : 2*(a+2) ≤ h := by
  have hfa := F_bounds a
  by_cases hn : 2*(a+2) ≤ h
  · exact hn
  have ha9 : 9 ≤ a := by omega
  have hs := Int.mul_nonneg (show 0 ≤ a-9 by omega) (show 0 ≤ a+3 by omega)
  have he : (a-9)*(a+3) = a*a-6*a-27 := by grind
  omega

theorem large_lift (h m d : Int) (hh : 20 ≤ h) (hm : 14 ≤ m)
    (hd : 0 ≤ d) (hdm : 5*d ≤ 3*m) (hdh : 2*d ≤ h) : 0 < liftD h m d := by
  have p := Int.mul_nonneg (show 0 ≤ 3*m-5*d by omega) (show 0 ≤ h-d by omega)
  have q := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ h-2*d by omega)
  have r := Int.mul_nonneg (show 0 ≤ 3*m-5*d by omega) (show 0 ≤ h by omega)
  have s := Int.mul_nonneg hd (show 0 ≤ h-2*d by omega)
  have t := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ h-20 by omega)
  have eq : 10*liftD h m d =
      4*((3*m-5*d)*(h-d))+4*(m*(h-2*d))+
      (3*m-5*d)*h+5*(d*(h-2*d))+m*(h-20)+40*h-40 := by
    unfold liftD
    grind
  omega

-- This finite table is the only small-lift calculation needed for m >= 14.
def smallLiftOK (h a : Nat) : Prop :=
    2 ≤ h → h % 2 = 0 → a+2 ≤ h → F (a : Int) < (h : Int) →
    (h=2 ∧ a=0) ∨ (h=4 ∧ a=2) ∨
    (a+3 ≤ h ∧ 0 ≤ liftD (h : Int) 14 ((a : Int)+2)+4*F (a : Int))
instance (h a : Nat) : Decidable (smallLiftOK h a) := by unfold smallLiftOK; infer_instance
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem small_lift_table : (List.range 20).all (fun h =>
    (List.range 20).all (fun a => decide (smallLiftOK h a))) = true := by decide

theorem small_lift_cases (h a : Nat) (hh : h < 20) (ha : a < 20) : smallLiftOK h a := by
  have p := List.all_eq_true.mp small_lift_table h (List.mem_range.mpr hh)
  exact of_decide_eq_true (List.all_eq_true.mp p a (List.mem_range.mpr ha))

theorem lift_slope (h m d : Int) (hm : 14 ≤ m) (hd : d+1 ≤ h) :
    liftD h 14 d ≤ liftD h m d := by
  have p := Int.mul_nonneg (show 0 ≤ m-14 by omega) (show 0 ≤ h-d-1 by omega)
  have eq : liftD h m d = liftD h 14 d + 2*((m-14)*(h-d-1)) := by
    unfold liftD
    grind
  omega

theorem unique_margin (m : Int) (hm : 14 ≤ m) : 9*(2*m-7) < m*m := by
  have p := Int.mul_nonneg (show 0 ≤ m-14 by omega) (show 0 ≤ m-4 by omega)
  have eq : (m-14)*(m-4)+7 = m*m-9*(2*m-7) := by grind
  omega

theorem four_pairs_margin (m : Int) (hm : 14 ≤ m) : 2*m-7 < (m-8)*(m-8) := by
  have p := Int.mul_nonneg (show 0 ≤ m-14 by omega) (show 0 ≤ m-4 by omega)
  have eq : (m-14)*(m-4)+15 = (m-8)*(m-8)-(2*m-7) := by grind
  omega

theorem large_v (m v : Int) (hm : 512 ≤ m) (_hv : 0 ≤ v) (hv2 : v*v ≤ 2*m-7) :
    16*v ≤ m := by
  by_cases hn : 16*v ≤ m
  · exact hn
  have p := Int.mul_nonneg (show 0 ≤ 16*v-m by omega) (show 0 ≤ 16*v+m by omega)
  have pe : (16*v-m)*(16*v+m)=256*(v*v)-m*m := by grind
  have q := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-512 by omega)
  have qe : m*(m-512)=m*m-512*m := by grind
  omega

theorem large_budget (m v u : Int) (hm : 512 ≤ m) (hv : 16*v ≤ m)
    (hu : 4*u ≤ m+v) : 40*(u+2) ≤ 11*m := by omega

theorem small_origin_large_m (m h a : Int) (hm : 512 ≤ m) (hh : h ≤ m)
    (_ha : 0 ≤ a) (ha2 : a*a ≤ 4*h) : 5*a ≤ m := by
  by_cases h : 5*a ≤ m
  · exact h
  have p := Int.mul_nonneg (show 0 ≤ 5*a-m by omega) (show 0 ≤ 5*a+m by omega)
  have pe : (5*a-m)*(5*a+m)=25*(a*a)-m*m := by grind
  have q := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-512 by omega)
  have qe : m*(m-512)=m*m-512*m := by grind
  omega

theorem cost_credit (m h a x c : Int)
    (hm : 0 ≤ m) (hh : 0 ≤ h) (ha : 0 ≤ a) (ha2 : a*a ≤ 4*h)
    (hx : x ≤ m) (hxa : a ≤ x) (hc : x-a ≤ c) (hc2 : m ≤ 2*c) :
    x*x-8*m ≤ c*c+h*c := by
  have p := Int.mul_nonneg (show 0 ≤ c-(x-a) by omega) (show 0 ≤ c+(x-a) by omega)
  have pe : (c-(x-a))*(c+(x-a)) = c*c-(x-a)*(x-a) := by grind
  have q := Int.mul_nonneg ha (show 0 ≤ m-x by omega)
  have qe : a*(m-x)=a*m-a*x := by grind
  have s := Int.mul_nonneg hh (show 0 ≤ 2*c-m by omega)
  have se : h*(2*c-m)=2*(h*c)-h*m := by grind
  have t : 0 ≤ (a-8)*(a-8) := by
    have p := Int.sq_nonneg (a-8)
    simpa [Int.pow_succ] using p
  have te : (a-8)*(a-8)=a*a-16*a+64 := by grind
  have ha4 : 0 ≤ h+16-4*a := by omega
  have r := Int.mul_nonneg hm ha4
  have re : m*(h+16-4*a)=m*h+16*m-4*(a*m) := by grind
  have hcomm : h*m=m*h := by grind
  have e : (x-a)*(x-a)=x*x-2*(a*x)+a*a := by grind
  have aa : 0 ≤ a*a := Int.mul_nonneg ha ha
  omega

-- End-to-end large-order scalar exclusion, with the combinatorial
-- full-fiber and balanced-layer hypotheses stated explicitly.
theorem cost_two_large (m h q a c z N : Int)
    (hm : 14 ≤ m) (hh : 2 ≤ h) (he : h%2=0) (hq : 2 ≤ q)
    (ha : 0 ≤ a) (hac : a+2 ≤ h) (hfa : F a < h)
    (ho : q*F a < F m) (hc : m-a-2 ≤ c) (_hcn : 0 ≤ c)
    (hz : c+1 ≤ z) (hzq : z < q)
    (hl : 4*(h*z) ≥ 4*h+c*c+2*(h*c))
    (hN : h*z+F a ≤ N) (hbad : N < F m) :
    (h=2 ∧ a=0) ∨ (h=4 ∧ a=2) := by
  have fa := F_bounds a
  have fm := F_bounds m
  have aa : 0 ≤ a*a := Int.mul_nonneg ha ha
  have fapos : 0 ≤ F a := by omega
  have p := Int.mul_nonneg (show 0 ≤ q-2 by omega) fapos
  have pe : (q-2)*F a=q*F a-2*F a := by grind
  have o2 := origin_two m a hm ha (by omega)
  have q5 : 5 ≤ q := by omega
  have p5 := Int.mul_nonneg (show 0 ≤ q-5 by omega) fapos
  have p5e : (q-5)*F a=q*F a-5*F a := by grind
  have o5 := origin_five m a hm ha (by omega)
  let d := a+2
  have hd : 0 ≤ d := by dsimp [d]; omega
  have hdm : 5*d ≤ 3*m := by dsimp [d]; omega
  have hcm : m-d ≤ c := by dsimp [d]; omega
  have p1 := Int.mul_nonneg (show 0 ≤ c-(m-d) by omega) (show 0 ≤ c+(m-d) by omega)
  have e1 : (c-(m-d))*(c+(m-d))=c*c-(m-d)*(m-d) := by grind
  have p2 := Int.mul_nonneg (show 0 ≤ h by omega) (show 0 ≤ c-(m-d) by omega)
  have e2 : h*(c-(m-d))=h*c-h*(m-d) := by grind
  have lb : 4*(h*z) ≥ m*m+2*m+4+liftD h m d := by
    unfold liftD
    omega
  by_cases h20 : 20 ≤ h
  · have half : 2*d ≤ h := half_bound h a h20 ha hfa
    have big := large_lift h m d h20 hm hd hdm half
    omega
  · have ht : h.toNat < 20 := by omega
    have at20 : a.toNat < 20 := by omega
    have small := small_lift_cases h.toNat a.toNat ht at20
    unfold smallLiftOK at small
    have a_cast : (a.toNat : Int)=a := Int.toNat_of_nonneg ha
    have h_cast : (h.toNat : Int)=h := Int.toNat_of_nonneg (by omega)
    have res := small (by omega) (by omega) (by omega) (by simpa [a_cast,h_cast] using hfa)
    rcases res with h2 | h4 | hs
    · left; omega
    · right; omega
    · have hsmall : 0 ≤ liftD h 14 d+4*F a := by
        simpa [a_cast,h_cast,d] using hs.2
      have slope := lift_slope h m d hm (by dsimp [d]; omega)
      omega

-- Balanced-layer bound for an order-two reserve.
theorem defect_payment (m d v z N delta : Int)
    (_hd : 1 ≤ d) (_hv : 0 ≤ v) (hm : m=2*d+v)
    (hz : F (d-1)+F (m-d-1)-1 ≤ z)
    (hN : 2*z+delta ≤ N) (hbad : N < F m) : v*v+4*delta ≤ 2*m-3 := by
  have a := F_bounds (d-1)
  have b := F_bounds (m-d-1)
  have f := F_bounds m
  have eq : 2*((d-1)*(d-1)+2*(d-1)+4+((m-d-1)*(m-d-1)+2*(m-d-1)+4)-4) =
      m*m+v*v+4 := by grind
  omega

-- Main final floor payment, independent of the structure of the layers.
theorem final_payment (u k : Int) (_hu : 1 ≤ u) (_hk : 0 ≤ k) :
    F (2*u+k) ≤ 4*(u*u/2)+2*F k+1 := by
  have fm := F_bounds (2*u+k)
  have fk := F_bounds k
  have square : 0 ≤ (k+1-2*u)*(k+1-2*u) := by
    have p := Int.sq_nonneg (k+1-2*u)
    simpa [Int.pow_succ] using p
  have e : (k+1-2*u)*(k+1-2*u)=
      4*(u*u)+k*k+2*k+1-4*(u*k)-4*u := by grind
  have exp : (2*u+k)*(2*u+k)+2*(2*u+k)+5 =
      4*(u*u)+4*(u*k)+k*k+4*u+2*k+5 := by grind
  -- The square supplies enough integer slack for the floor.
  let a := u*u/2
  have lo : 2*a ≥ u*u-1 := by dsimp [a]; omega
  omega

-- Endpoints used to make the large-m sieve unnecessary.
theorem cheap_half_margin (m : Int) (hm : 512 ≤ m) :
    0 < 82*(m*m)-28800*m-8000 := by
  have p := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-512 by omega)
  have e : m*(m-512)=m*m-512*m := by grind
  omega

theorem cheap_three_quarters_margin (m : Int) (hm : 512 ≤ m) :
    0 < 772*(m*m)-38912*m-15360 := by
  have p := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-512 by omega)
  have e : m*(m-512)=m*m-512*m := by grind
  omega

-- The special order-four origin pair is paid for by four layers.
theorem special_payment (m u k1 k2 : Int) (hm : 11 ≤ m)
    (he : m-2=4*u+k1+k2) :
    F m ≤ 8*(u*u)+k1*k1+k2*k2+2*(m-2)-1 := by
  have s1 : 0 ≤ (4*u-k1-k2)*(4*u-k1-k2) := by
    have p := Int.sq_nonneg (4*u-k1-k2)
    simpa [Int.pow_succ] using p
  have s2 : 0 ≤ (k1-k2)*(k1-k2) := by
    have p := Int.sq_nonneg (k1-k2)
    simpa [Int.pow_succ] using p
  have eq : (4*u-k1-k2)*(4*u-k1-k2)+2*((k1-k2)*(k1-k2)) =
      4*(8*(u*u)+k1*k1+k2*k2)-(m-2)*(m-2) := by grind
  have me : (m-2)*(m-2)=m*m-4*m+4 := by grind
  have fm := F_bounds m
  omega

-- Exact scalar residual counts from the weighted antipodal-orbit extraction.
theorem residual_counts (r j s b e v : Int)
    (hr : 0 ≤ r) (hj : 0 ≤ j) (hs : 0 ≤ s) (hb : 0 ≤ b)
    (he : 0 ≤ e) (he1 : e ≤ 1) (her : e ≤ r) (hv : j ≤ v)
    (hx : 0 < 4*r+3*j+2*s+b) :
    let x := 4*r+3*j+2*s+b
    let c := 3*r+2*j+2*s+b-2*e
    let c1 := 2*r+2*j+s+b-e
    1 ≤ c ∧ 3*x-v ≤ 4*(c+2) ∧ 2*x ≤ 3*(c+2) ∧ x ≤ 2*(c1+1) := by
  dsimp
  omega

-- The word-ball double-counting margins, including both parities.
theorem triangle_even_margin (r : Int) (hr : 2 ≤ r) :
    let n := 2*r
    let b := 2*r*r+r
    let t := 4*r*r+2*r-2
    let w := (n+1)*r*(r+1)-2
    0 < b*(t-b+1)-(n-1)*w := by
  dsimp
  have e : (2*r*r+r)*(4*r*r+2*r-2-(2*r*r+r)+1)-
      (2*r-1)*((2*r+1)*r*(r+1)-2) = 2*(2*r-1) := by grind
  omega

theorem triangle_odd_margin (r : Int) (hr : 2 ≤ r) :
    let n := 2*r+1
    let b := (2*r+1)*(r+1)
    let t := 4*r*r+7*r-1
    let w := (n+1)*r*(r+1)-2+(3*r+1)*(r+1)
    0 < b*(t-b+1)-(n-1)*w := by
  dsimp
  have e : ((2*r+1)*(r+1))*(4*r*r+7*r-1-((2*r+1)*(r+1))+1)-
      (2*r+1-1)*((2*r+1+1)*r*(r+1)-2+(3*r+1)*(r+1)) = 3*r-1 := by grind
  omega

-- This finite check repeats the exact cost-two scalar table, not a floating-point test.
def qLayer (c L : Nat) : Nat :=
  1+(L-c%L)*((1+(c/L+1)*(c/L+1)/4)-1)+(c%L)*((1+(c/L+2)*(c/L+2)/4)-1)
def Fn (n : Nat) : Nat := 1+(n+1)*(n+1)/4
def smallRowOK (M m h a : Nat) : Bool :=
  if h<2 || M%h != 0 || h%2 != 0 || a>m || a+2>h then true else
  let q := M/h
  let f := Fn m
  if Fn a >= h || q*Fn a >= f then true else
  let c := m-a-2
  let z := max (c+1) (qLayer c h)
  let B := max (Fn a) (h/2)
  if z>=q || h*z+(q-z)*B>=f then true else
  (h==2 && a==0) || (h==4 && a==2 && m>=11)

def smallOrderCheck (M : Nat) : Bool :=
  (List.range' 2 19).all fun m =>
    if Fn m <= M/2+1 || Fn (m-1) >= M then true else
    (List.range' 2 (M-2)).all fun h =>
      if M%h != 0 || h%2 != 0 then true else
      (List.range (min m (h-2)+1)).all fun a => smallRowOK M m h a

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_cost_two_all : (List.range' 1 49).all (fun i => smallOrderCheck (2*i)) = true := by decide

-- Bridge the executable bounded check to its precise scalar proposition.
theorem small_cost_two_cases (M m h a : Nat)
    (hM2 : 2 ≤ M) (hM100 : M < 100) (hMe : M%2=0)
    (hm2 : 2 ≤ m) (hm20 : m ≤ 20)
    (hdensity : M/2+1 < Fn m) (hminimal : Fn (m-1) < M)
    (hh2 : 2 ≤ h) (hhM : h < M) (hdiv : M%h=0) (hhe : h%2=0)
    (ham : a ≤ m) (hah : a+2 ≤ h)
    (hfa : Fn a < h) (hqo : (M/h)*Fn a < Fn m)
    (hbad : let q := M/h; let c := m-a-2; let z := max (c+1) (qLayer c h)
      let B := max (Fn a) (h/2); z<q ∧ h*z+(q-z)*B<Fn m) :
    (h=2 ∧ a=0) ∨ (h=4 ∧ a=2 ∧ 11 ≤ m) := by
  have i_mem : M/2 ∈ List.range' 1 49 := List.mem_range'_1.mpr (by omega)
  have all_m := List.all_eq_true.mp small_cost_two_all (M/2) i_mem
  have Meq : 2*(M/2)=M := by omega
  rw [Meq] at all_m
  unfold smallOrderCheck at all_m
  have m_mem : m ∈ List.range' 2 19 := List.mem_range'_1.mpr (by omega)
  have all_h := List.all_eq_true.mp all_m m m_mem
  simp [Nat.not_le.mpr hdensity, Nat.not_le.mpr hminimal] at all_h
  have all_a := all_h h hh2 (by omega)
  simp [hdiv,hhe] at all_a
  have good := all_a a (by omega)
  unfold smallRowOK at good
  have hnot2 : ¬ h<2 := by omega
  have hnotm : ¬ a>m := by omega
  have hnoth : ¬ a+2>h := by omega
  simp [hnot2,hdiv,hhe,hnotm,hnoth,Nat.not_le.mpr hfa,Nat.not_le.mpr hqo,
    Nat.not_le.mpr hbad.1,Nat.not_le.mpr hbad.2] at good
  simpa [and_assoc] using good

end PairedRankFree130

#print axioms PairedRankFree130.cost_two_large
#print axioms PairedRankFree130.small_cost_two_cases
#print axioms PairedRankFree130.defect_payment
#print axioms PairedRankFree130.cost_credit
#print axioms PairedRankFree130.special_payment
#print axioms PairedRankFree130.residual_counts
#print axioms PairedRankFree130.triangle_even_margin
#print axioms PairedRankFree130.triangle_odd_margin
#print axioms PairedRankFree130.final_payment
