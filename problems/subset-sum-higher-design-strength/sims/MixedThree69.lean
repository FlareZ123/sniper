import Std

theorem residue_one_nonzero (h s : Int) (hh : h % 2 = 1) : h-2-6*s ≠ 0 := by omega
theorem residue_two_nonzero (h s : Int) (hh : h % 2 = 1) : h-2-2*s ≠ 0 := by omega

theorem eisenstein_norm (a b : Int) : 4*(a*a+b*b-a*b)=3*(a-b)*(a-b)+(a+b)*(a+b) := by grind
theorem eisenstein_min (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ a*a+b*b-a*b := by
  have h : 0 ≤ b*(b-a) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem k6_imaginary (h R0 R1 : Int) (hh : h ≥ 5) (h0 : R0 ≥ -1) (h1 : R1 ≥ -1) :
    h-2+R0+R1 > 0 := by omega

theorem k6_fifteen_rewrite (h R0 R1 : Int) :
    R0-(h-2)=R0-h+2 ∧ R1-(h-2)=R1-h+2 := by omega

theorem k6_proper_five_bound (h f g : Int) (hh : h ≥ 2048) (hf : 3*f ≤ h) (hg : 5*g ≤ h) :
    h-f-1 > 3*g+42 := by omega
theorem k6_equal_phase_bound (h f g : Int) (hh : h ≥ 2048) (hf : 3*f ≤ h) (hg : 5*g ≤ h) :
    4*(h-3) > 5*g+2*f+42 := by omega
theorem k6_no_ninth_bound (h f : Int) (hh : h ≥ 2048) (hf : f ≤ h) : 4*(h-3)>2*f+42 := by omega
theorem k6_fifth_signal (m : Int) (hm : m ≥ 72) : m-19>10+42 := by omega

theorem large_s_threshold : (192:Nat)^2 > 9*16*120 := by decide
theorem small_s_threshold : (2048:Nat) > 16*79 := by decide
theorem s3_threshold : (2048:Nat) > 16*34 := by decide
theorem s2_threshold : (2048:Nat) > 16*25 := by decide

def C (n k : Nat) : Nat := if k>n then 0 else (List.range k).foldl (fun c j => c*(n-j)/(j+1)) 1

def order3_pair (h s r : Nat) : Int × Int :=
  let A : Int := Int.ofNat (C (h-3) s)
  let B : Int := Int.ofNat (C (h-3) (s-1))
  let D : Int := Int.ofNat (C (h-3) (s-2))
  if r==0 then (3*B,2*B-D)
  else if r==1 then (A-2*B,-3*B)
  else (2*A-B,A-2*B)

def coeff (h k : Nat) : Int :=
  (([1,-2,3,-2,1] : List Int).zipIdx).foldl (fun u (a,j) =>
    if j≤k && (k-j)%3==0 then u+a*Int.ofNat (C (h-3) ((k-j)/3)) else u) 0

def check_pair (h k : Nat) : Bool :=
  let (a,b) := order3_pair h (k/3) (k%3)
  let x := coeff h (k-1)
  let y := -(coeff h (k-2))
  (a==x && b==y) || (a== -x && b== -y)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem order_three_coefficients : ((List.range 44).flatMap (fun j =>
  let h:=j+5
  (List.range ((3*h-3)/2-5)).map (fun i => (h,i+6)))).all
    (fun (h,k) => check_pair h k) = true := by decide
