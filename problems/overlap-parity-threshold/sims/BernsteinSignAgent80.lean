import Std

/-! Kernel-checked finite weighted signed functional over Rat, with an
explicit Bernstein mixture. The Jacobi-root theorem is separate analytic
work; the formal sequence is exactly the source weight at integer overlap. -/
namespace BernsteinSignAgent80

def delta (r : Nat) (f : Nat → Rat) (m : Nat) : Rat :=
  match r with
  | 0 => f m
  | r+1 => delta r f m - delta r f (m+1)

theorem delta_add (r : Nat) (f g : Nat → Rat) (m : Nat) :
    delta r (fun j => f j + g j) m = delta r f m + delta r g m := by
  induction r generalizing m with
  | zero => rfl
  | succ r ih => simp only [delta, ih]; grind

theorem delta_sub (r : Nat) (f g : Nat → Rat) (m : Nat) :
    delta r (fun j => f j - g j) m = delta r f m - delta r g m := by
  induction r generalizing m with
  | zero => rfl
  | succ r ih => simp only [delta, ih]; grind

theorem delta_smul (r : Nat) (f : Nat → Rat) (a : Rat) (m : Nat) :
    delta r (fun j => a * f j) m = a * delta r f m := by
  induction r generalizing m with
  | zero => rfl
  | succ r ih => simp only [delta, ih]; grind

theorem delta_const (r : Nat) (a : Rat) (m : Nat) : delta (r+1) (fun _ => a) m = 0 := by
  induction r generalizing m with
  | zero => simp [delta]; grind
  | succ r ih => rw [delta,ih,ih]; grind

def dRecip (r : Nat) (x : Rat) : Rat :=
  match r with
  | 0 => 1/x
  | r+1 => dRecip r x * (r+1) / (x+r+1)

theorem dRecip_shift (r : Nat) (x : Rat) (hx : 0 < x) :
    dRecip r (x+1)*(x+r+1)=x*dRecip r x := by
  induction r with
  | zero =>
    simp only [dRecip]
    have h1 := Rat.div_mul_cancel (a:=(1:Rat)) (show x ≠ 0 by grind)
    have h2 := Rat.div_mul_cancel (a:=(1:Rat)) (show x+1 ≠ 0 by grind)
    grind
  | succ r ih =>
    have hr : 0 ≤ (r:Rat) := Rat.natCast_nonneg
    simp only [dRecip]
    have h1 := Rat.div_mul_cancel (a:=dRecip r x * ((r:Rat)+1)) (show x+r+1 ≠ 0 by grind)
    have h2 := Rat.div_mul_cancel (a:=dRecip r (x+1) * ((r:Rat)+1)) (show x+1+r+1 ≠ 0 by grind)
    grind

theorem dRecip_diff (r : Nat) (x : Rat) (hx : 0 < x) :
    dRecip r x - dRecip r (x+1) = dRecip (r+1) x := by
  have hr : 0 ≤ (r:Rat) := Rat.natCast_nonneg
  have hs := dRecip_shift r x hx
  simp only [dRecip]
  have h1 := Rat.div_mul_cancel (a:=dRecip r x * ((r:Rat)+1)) (show x+r+1 ≠ 0 by grind)
  grind

theorem delta_recip (r : Nat) (x : Rat) (hx : 0 < x) (m : Nat) :
    delta r (fun j => 1/(x+j)) m = dRecip r (x+m) := by
  induction r generalizing m with
  | zero => rfl
  | succ r ih =>
    rw [delta,ih,ih]
    have hm : 0 ≤ (m:Rat) := Rat.natCast_nonneg
    have he : x+((m+1:Nat):Rat)=x+m+1 := by grind
    rw [he]
    exact dRecip_diff r (x+m) (by grind)

theorem dRecip_one (r : Nat) : dRecip r 1 = 1/((r:Rat)+1) := by
  induction r with
  | zero => decide +kernel
  | succ r ih =>
    have hr : 0 ≤ (r:Rat) := Rat.natCast_nonneg
    simp only [dRecip,ih]
    have h1 := Rat.div_mul_cancel (a:=(1:Rat)) (show (r:Rat)+1 ≠ 0 by grind)
    grind

theorem dRecip_two (r : Nat) : dRecip r 2 = 1/(((r:Rat)+1)*(r+2)) := by
  have hr : 0 ≤ (r:Rat) := Rat.natCast_nonneg
  have hs := dRecip_shift r 1 (by decide +kernel)
  rw [dRecip_one] at hs
  have h1 := Rat.div_mul_cancel (a:=(1:Rat)) (show ((r:Rat)+1)*(r+2) ≠ 0 from by
    have hh := Rat.mul_pos (show (r:Rat)+1 > 0 by grind) (show (r:Rat)+2 > 0 by grind)
    grind)
  grind

def inv0 (m : Nat) : Rat := if m=0 then 0 else 1/(m:Rat)
def atom0 (m : Nat) : Rat := if m=0 then 1 else 0
def atom1 (m : Nat) : Rat := if m=1 then 1 else 0

def harmonic (r : Nat) : Rat :=
  match r with
  | 0 => 0
  | r+1 => harmonic r + 1/((r:Rat)+1)

theorem delta_inv0_pos (r m : Nat) : delta r inv0 (m+1) = dRecip r ((m:Rat)+1) := by
  induction r generalizing m with
  | zero =>
    unfold delta inv0 dRecip
    have h : m+1 ≠ 0 := by omega
    simp only [h, ite_false]
    grind
  | succ r ih =>
    rw [delta, ih, ih]
    have he : (((m+1:Nat):Rat)+1) = ((m:Rat)+1)+1 := by grind
    rw [he]
    have hm : 0 ≤ (m:Rat) := Rat.natCast_nonneg
    exact dRecip_diff r ((m:Rat)+1) (by grind)

theorem delta_inv0_zero (r : Nat) : delta r inv0 0 = -harmonic r := by
  induction r with
  | zero => decide +kernel
  | succ r ih =>
    rw [delta,ih]
    have hh := delta_inv0_pos r 0
    have hz : ((0:Nat):Rat)+1=1 := by decide +kernel
    rw [hz] at hh
    rw [hh,dRecip_one,harmonic]
    grind

theorem delta_atom0_pos (r m : Nat) : delta r atom0 (m+1)=0 := by
  induction r generalizing m with
  | zero => simp [delta,atom0]
  | succ r ih => rw [delta,ih,ih]; grind

theorem delta_atom0_zero (r : Nat) : delta r atom0 0=1 := by
  induction r with
  | zero => rfl
  | succ r ih => rw [delta,ih,show delta r atom0 1=0 from delta_atom0_pos r 0]; grind

theorem delta_atom1_large (r m : Nat) : delta r atom1 (m+2)=0 := by
  induction r generalizing m with
  | zero =>
    simp [delta,atom1]
  | succ r ih =>
    rw [delta,ih,show delta r atom1 ((m+2)+1)=0 from ih (m+1)]
    grind

theorem delta_atom1_one (r : Nat) : delta r atom1 1=1 := by
  induction r with
  | zero => rfl
  | succ r ih => rw [delta,ih,show delta r atom1 2=0 from delta_atom1_large r 0]; grind

theorem delta_atom1_zero (r : Nat) : delta r atom1 0= -(r:Rat) := by
  induction r with
  | zero => decide +kernel
  | succ r ih => rw [delta,ih,delta_atom1_one]; grind

/-- The actual weight at overlaps zero and one is zero. At m>=2 this
    is the exact partial-fraction form derived in the A75 source proof. -/
def weight (k : Rat) (m : Nat) : Rat :=
  (1 + k*k*inv0 m + 2*k*(k+1)/(m+1:Rat) - (3*k*k+6*k+2)/(m+2:Rat))
  - (k*k/2-k)*atom0 m - (k*k-k+1/3)*atom1 m

theorem weight_zero (k : Rat) : weight k 0=0 := by
  unfold weight inv0 atom0 atom1
  simp
  grind

theorem weight_one (k : Rat) : weight k 1=0 := by
  unfold weight inv0 atom0 atom1
  simp
  grind

theorem weight_literal (k : Rat) (m : Nat) (hm : 2 ≤ m) :
    weight k m = (m:Rat)/(m+2) + k*(k-m)*(4*m+2)/((m:Rat)*(m+1)*(m+2)) := by
  unfold weight inv0 atom0 atom1
  have h0 : m ≠ 0 := by omega
  have h1 : m ≠ 1 := by omega
  simp only [h0,h1,ite_false]
  have hm0 : 0 < (m:Rat) := Rat.natCast_pos.mpr (by omega)
  have hmp1 : 0 < (m:Rat)+1 := by grind
  have hmp2 : 0 < (m:Rat)+2 := by grind
  have hmp : 0 < (m:Rat)*(m+1)*(m+2) := Rat.mul_pos (Rat.mul_pos hm0 hmp1) hmp2
  have hi := Rat.mul_inv_cancel (m:Rat) (by grind)
  have hj := Rat.mul_inv_cancel ((m:Rat)+1) (by grind)
  have hl := Rat.mul_inv_cancel ((m:Rat)+2) (by grind)
  have hp := Rat.mul_inv_cancel ((m:Rat)*(m+1)*(m+2)) (by grind)
  grind

theorem weight_delta_zero (k : Rat) : delta 0 (weight k) 0=0 := weight_zero k

theorem weight_delta_one (k : Rat) : delta 1 (weight k) 0=0 := by
  change weight k 0 - weight k 1 = 0
  rw [weight_zero, weight_one]
  decide +kernel

/-- Closed finite-difference formula for r>=1. -/
theorem weight_delta_formula (k : Rat) (r : Nat) :
    delta (r+1) (weight k) 0 =
      -k*k*harmonic (r+1) + 2*k*(k+1)/((r:Rat)+2)
      - (3*k*k+6*k+2)/(((r:Rat)+2)*(r+3))
      - (k*k/2-k) + ((r:Rat)+1)*(k*k-k+1/3) := by
  unfold weight
  have h1 : ∀ m : Nat, 2*k*(k+1)/(m+1:Rat)=2*k*(k+1)*(1/(1+(m:Rat))) := by
    intro m; grind
  have h2 : ∀ m : Nat, (3*k*k+6*k+2)/(m+2:Rat)=(3*k*k+6*k+2)*(1/(2+(m:Rat))) := by
    intro m; grind
  simp only [h1,h2,delta_sub,delta_add,delta_smul,delta_const,delta_inv0_zero,delta_atom0_zero,delta_atom1_zero]
  rw [delta_recip (r+1) 1 (by decide +kernel),delta_recip (r+1) 2 (by decide +kernel)]
  have h1' : dRecip (r+1) (1+(0:Nat):Rat)=1/((r:Rat)+2) := by rw [show (1+(0:Nat):Rat)=1 by decide +kernel,dRecip_one]; grind
  have h2' : dRecip (r+1) (2+(0:Nat):Rat)=1/(((r:Rat)+2)*(r+3)) := by rw [show (2+(0:Nat):Rat)=2 by decide +kernel,dRecip_two]; grind
  rw [h1',h2']
  grind

def G (r : Nat) : Rat := (r:Rat)-2*harmonic r+6*(r:Rat)/(((r:Rat)+1)*(r+2))
def B (r : Nat) : Rat := -((r:Rat)-1)*(1-2/(((r:Rat)+1)*(r+2)))
def C (r : Nat) : Rat := (r:Rat)/3-2/(((r:Rat)+1)*(r+2))

theorem G_step (r : Nat) : G (r+1)-G r =
    ((r:Rat)-1)/((r:Rat)+1)*(1-6/(((r:Rat)+2)*(r+3))) := by
  unfold G
  rw [harmonic]
  have hr : 0 ≤ (r:Rat) := Rat.natCast_nonneg
  have h1 := Rat.mul_inv_cancel ((r:Rat)+1) (by grind)
  have h12 := Rat.mul_inv_cancel (((r:Rat)+1)*(r+2)) (by
    have hh := Rat.mul_pos (show (r:Rat)+1>0 by grind) (show (r:Rat)+2>0 by grind)
    grind)
  have h23 := Rat.mul_inv_cancel (((r:Rat)+2)*(r+3)) (by
    have hh := Rat.mul_pos (show (r:Rat)+2>0 by grind) (show (r:Rat)+3>0 by grind)
    grind)
  have hsucc : ((r+1:Nat):Rat)=(r:Rat)+1 := by grind
  rw [hsucc]
  grind

theorem G_step_nonneg (r : Nat) (hr : 2 ≤ r) : 0 ≤ G (r+1)-G r := by
  rw [G_step]
  have hr' : (2:Rat) ≤ (r:Rat) := Rat.natCast_le_natCast.mpr hr
  have h1 : 0 ≤ ((r:Rat)-1)/((r:Rat)+1) := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg (by grind) (show 0 ≤ ((r:Rat)+1)⁻¹ from by
      have hh := Rat.inv_pos.mpr (show (r:Rat)+1>0 by grind)
      grind)
  have hd : 0 < ((r:Rat)+2)*(r+3) := Rat.mul_pos (by grind) (by grind)
  have hd20 : (20:Rat) ≤ ((r:Rat)+2)*(r+3) := by
    have h := Rat.mul_le_mul_of_nonneg_right (show (4:Rat) ≤ (r:Rat)+2 by grind) (show 0 ≤ (r:Rat)+3 by grind)
    grind
  have h2 : (6:Rat)/(((r:Rat)+2)*(r+3)) < 1 := (Rat.div_lt_iff hd).mpr (by grind)
  exact Rat.mul_nonneg h1 (by grind)

theorem G_nonneg_aux (r : Nat) : 0 ≤ G (r+2) := by
  induction r with
  | zero => decide +kernel
  | succ r ih =>
    have h := G_step_nonneg (r+2) (by omega)
    have he : r+1+2=r+2+1 := by omega
    rw [he]
    grind

theorem G_nonneg (r : Nat) (hr : 2 ≤ r) : 0 ≤ G r := by
  have he : r-2+2=r := by omega
  rw [← he]
  exact G_nonneg_aux (r-2)

theorem B_nonpos (r : Nat) (hr : 2 ≤ r) : B r ≤ 0 := by
  unfold B
  have hr' : (2:Rat) ≤ (r:Rat) := Rat.natCast_le_natCast.mpr hr
  have hd : 0 < ((r:Rat)+1)*(r+2) := Rat.mul_pos (by grind) (by grind)
  have hd12 : (12:Rat) ≤ ((r:Rat)+1)*(r+2) := by
    have h := Rat.mul_le_mul_of_nonneg_right (show (3:Rat) ≤ (r:Rat)+1 by grind) (show 0 ≤ (r:Rat)+2 by grind)
    grind
  have hh : (2:Rat)/(((r:Rat)+1)*(r+2)) < 1 := (Rat.div_lt_iff hd).mpr (by grind)
  have hp := Rat.mul_nonneg (show 0 ≤ (r:Rat)-1 by grind) (show 0 ≤ 1-2/(((r:Rat)+1)*(r+2)) by grind)
  grind

theorem C_pos (r : Nat) (hr : 2 ≤ r) : 0 < C r := by
  unfold C
  have hr' : (2:Rat) ≤ (r:Rat) := Rat.natCast_le_natCast.mpr hr
  have hd : 0 < ((r:Rat)+1)*(r+2) := Rat.mul_pos (by grind) (by grind)
  have hd12 : (12:Rat) ≤ ((r:Rat)+1)*(r+2) := by
    have h := Rat.mul_le_mul_of_nonneg_right (show (3:Rat) ≤ (r:Rat)+1 by grind) (show 0 ≤ (r:Rat)+2 by grind)
    grind
  have hmul := Rat.mul_le_mul_of_nonneg_right (show (2:Rat)/3 ≤ (r:Rat)/3 by grind) (show 0 ≤ ((r:Rat)+1)*(r+2) by grind)
  have hh : (2:Rat)/(((r:Rat)+1)*(r+2)) < (r:Rat)/3 := (Rat.div_lt_iff hd).mpr (by grind)
  grind

theorem weight_delta_decomp (k : Rat) (r : Nat) :
    delta (r+1) (weight k) 0 =
      (k*(k-2)/2)*(G (r+1)-B (r+1))+k*G (r+1)+C (r+1) := by
  rw [weight_delta_formula]
  unfold G B C
  have hr : 0 ≤ (r:Rat) := Rat.natCast_nonneg
  have h12 := Rat.mul_inv_cancel (((r:Rat)+2)*(r+3)) (by
    have hh := Rat.mul_pos (show (r:Rat)+2>0 by grind) (show (r:Rat)+3>0 by grind)
    grind)
  have h1 := Rat.mul_inv_cancel ((r:Rat)+2) (by grind)
  have hsucc : ((r+1:Nat):Rat)=(r:Rat)+1 := by grind
  rw [hsucc]
  grind

theorem weight_delta_positive (k : Rat) (hk : 2 ≤ k) (r : Nat) (hr : 2 ≤ r) :
    0 < delta r (weight k) 0 := by
  have he : r-1+1=r := by omega
  have h := weight_delta_decomp k (r-1)
  rw [he] at h
  rw [h]
  have hg := G_nonneg r hr
  have hb := B_nonpos r hr
  have hc := C_pos r hr
  have hp := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ k by grind) (show 0 ≤ k-2 by grind)) (show (0:Rat) ≤ 1/2 by decide +kernel)
  have hp' := Rat.mul_nonneg (show 0 ≤ k*(k-2)/2 by grind) (show 0 ≤ G r-B r by grind)
  have hq := Rat.mul_nonneg (show 0 ≤ k by grind) hg
  grind

theorem weight_delta_nonnegative (k : Rat) (hk : 2 ≤ k) (r : Nat) :
    0 ≤ delta r (weight k) 0 := by
  by_cases h : 2 ≤ r
  · have hh := weight_delta_positive k hk r h
    grind
  · have hh : r=0 ∨ r=1 := by omega
    cases hh with
    | inl h => rw [h,weight_delta_zero]; decide +kernel
    | inr h => rw [h,weight_delta_one]; decide +kernel

/-- The coefficient functional of product_i (1-q_i*s), with a degree offset m.
    Recursing on q chooses the constant and signed-linear term of that factor. -/
def signedSum (qs : List Rat) (w : Nat → Rat) (m : Nat) : Rat :=
  match qs with
  | [] => w m
  | q::qs => signedSum qs w m - q*signedSum qs w (m+1)

/-- The nonnegative mixture in powers of (1-s): each factor is
    (1-q_i)+q_i*(1-s). -/
def bernSum (qs : List Rat) (v : Nat → Rat) (r : Nat) : Rat :=
  match qs with
  | [] => v r
  | q::qs => (1-q)*bernSum qs v r + q*bernSum qs v (r+1)

theorem bern_shift (qs : List Rat) (v : Nat → Rat) (r : Nat) :
    bernSum qs (fun j => v (j+1)) r = bernSum qs v (r+1) := by
  induction qs generalizing r with
  | nil => rfl
  | cons q qs ih => simp only [bernSum,ih]

theorem bern_sub (qs : List Rat) (v w : Nat → Rat) (r : Nat) :
    bernSum qs (fun j => v j-w j) r=bernSum qs v r-bernSum qs w r := by
  induction qs generalizing r with
  | nil => rfl
  | cons q qs ih => simp only [bernSum,ih]; grind

/-- Exact change of basis, without any real-root or integral assumptions. -/
theorem signed_bern_aux (qs : List Rat) (w : Nat → Rat) (r m : Nat) :
    signedSum qs (fun j => delta r w j) m = bernSum qs (fun j => delta j w m) r := by
  induction qs generalizing r m with
  | nil => rfl
  | cons q qs ih =>
    simp only [signedSum,bernSum,ih]
    rw [← bern_shift qs (fun j => delta j w m) r]
    simp only [delta,bern_sub]
    grind

theorem signed_bern (qs : List Rat) (w : Nat → Rat) (m : Nat) :
    signedSum qs w m = bernSum qs (fun j => delta j w m) 0 :=
  signed_bern_aux qs w 0 m

theorem bern_nonneg (qs : List Rat) (v : Nat → Rat) (r : Nat)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) (hv : ∀ j, 0 ≤ v j) : 0 ≤ bernSum qs v r := by
  induction qs generalizing r with
  | nil => exact hv r
  | cons q qs ih =>
    have h := hq q (by simp)
    have ht : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1 := fun q h => hq q (by simp [h])
    have h1 := Rat.mul_nonneg (show 0 ≤ 1-q by grind) (ih r ht)
    have h2 := Rat.mul_nonneg h.1 (ih (r+1) ht)
    simp only [bernSum]
    grind

theorem bern_lower (qs : List Rat) (v : Nat → Rat) (r : Nat)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) (hv : ∀ j, 0 ≤ v j) :
    qs.prod*v (r+qs.length) ≤ bernSum qs v r := by
  induction qs generalizing r with
  | nil => simp [bernSum]
  | cons q qs ih =>
    have h := hq q (by simp)
    have ht : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1 := fun q h => hq q (by simp [h])
    have h1 := Rat.mul_nonneg (show 0 ≤ 1-q by grind) (bern_nonneg qs v r ht hv)
    have h2 := Rat.mul_le_mul_of_nonneg_left (ih (r+1) ht) h.1
    have he : r+1+qs.length=r+qs.length+1 := by omega
    rw [he] at h2
    simp only [List.prod_cons,List.length_cons,bernSum]
    grind

theorem prod_positive (qs : List Rat) (hq : ∀ q ∈ qs, 0 < q) : 0 < qs.prod := by
  induction qs with
  | nil => decide +kernel
  | cons q qs ih =>
    simp only [List.prod_cons]
    exact Rat.mul_pos (hq q (by simp)) (ih (fun q h => hq q (by simp [h])))

/-- All source-weighted finite sums have the correct sign whenever the
    Bernoulli odds are in [0,1]. This does not rely on numerical roots. -/
theorem weighted_nonneg (k : Rat) (hk : 2 ≤ k) (qs : List Rat)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) : 0 ≤ signedSum qs (weight k) 0 := by
  rw [signed_bern]
  exact bern_nonneg qs _ 0 hq (weight_delta_nonnegative k hk)

/-- Quantitative lower bound, including the complete highest-degree
    positive-mixture contribution. Extends by continuity to real odds. -/
theorem weighted_lower (k : Rat) (hk : 2 ≤ k) (qs : List Rat)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) :
    qs.prod*delta qs.length (weight k) 0 ≤ signedSum qs (weight k) 0 := by
  rw [signed_bern]
  have h := bern_lower qs (fun j => delta j (weight k) 0) 0 hq (weight_delta_nonnegative k hk)
  simpa only [Nat.zero_add] using h

theorem weighted_positive (k : Rat) (hk : 2 ≤ k) (qs : List Rat)
    (hq : ∀ q ∈ qs, 0 < q ∧ q ≤ 1) (hlen : 2 ≤ qs.length) :
    0 < signedSum qs (weight k) 0 := by
  have hq' : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1 := fun q h => ⟨by have hh := (hq q h).1; grind,(hq q h).2⟩
  have hp := prod_positive qs (fun q h => (hq q h).1)
  have hd := weight_delta_positive k hk qs.length hlen
  have hmul := Rat.mul_pos hp hd
  have hlo := weighted_lower k hk qs hq'
  grind

#print axioms weight_literal
#print axioms weight_delta_formula
#print axioms G_nonneg
#print axioms weight_delta_positive
#print axioms signed_bern
#print axioms weighted_nonneg
#print axioms weighted_lower
#print axioms weighted_positive
end BernsteinSignAgent80
