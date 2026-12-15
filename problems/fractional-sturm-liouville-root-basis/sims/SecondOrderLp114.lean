import Std
set_option warningAsError true
namespace SecondOrderLp114

def wsum (l : List Nat) (w : Nat → Rat) : Rat := (l.map w).sum

theorem sumAdd (l : List Nat) (f g : Nat → Rat) :
    wsum l (fun n => f n+g n) = wsum l f+wsum l g := by
  induction l with
  | nil => simp [wsum] <;> grind
  | cons a l ih => simp only [wsum,List.map_cons,List.sum_cons] at *; grind

theorem sumSub (l : List Nat) (f g : Nat → Rat) :
    wsum l (fun n => f n-g n) = wsum l f-wsum l g := by
  induction l with
  | nil => simp [wsum] <;> grind
  | cons a l ih => simp only [wsum,List.map_cons,List.sum_cons] at *; grind

theorem sumScale (l : List Nat) (f : Nat → Rat) (c : Rat) :
    wsum l (fun n => f n*c) = wsum l f*c := by
  induction l with
  | nil => simp [wsum] <;> grind
  | cons a l ih =>
    simp only [wsum,List.map_cons,List.sum_cons] at *
    rw [ih,Rat.add_mul]

theorem sumNonneg (l : List Nat) (w : Nat → Rat)
    (h : ∀ n, n ∈ l → 0 ≤ w n) : 0 ≤ wsum l w := by
  induction l with
  | nil => simp [wsum] <;> grind
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun n hn => h n (by simp [hn]))
    simp only [wsum,List.map_cons,List.sum_cons] at *
    grind

theorem sumPositive (a : Nat) (l : List Nat) (w : Nat → Rat)
    (h : ∀ n, n ∈ a::l → 0 < w n) : 0 < wsum (a::l) w := by
  have ha := h a (by simp)
  have hl := sumNonneg l w (fun n hn => Rat.le_of_lt (h n (by simp [hn])))
  simp only [wsum,List.map_cons,List.sum_cons] at *
  grind

theorem weightedPartition (l : List Nat) (w : Nat → Rat) (m : Nat → Bool) :
    wsum (l.filter m) w + wsum (l.filter (fun n => !(m n))) w = wsum l w := by
  induction l with
  | nil => simp [wsum] <;> grind
  | cons a l ih =>
    cases h : m a <;> simp [h,wsum] at * <;> grind

/-- Choosing the weighted mean of the coefficient vector cancels its full tail. -/
theorem meanCancel (l : List Nat) (w z : Nat → Rat) (hw : wsum l w ≠ 0) :
    wsum l (fun n => w n*(z n-wsum l (fun i => w i*z i)/wsum l w)) = 0 := by
  let c := wsum l (fun i => w i*z i)/wsum l w
  change wsum l (fun n => w n*(z n-c)) = 0
  have he : (fun n => w n*(z n-c)) = (fun n => w n*z n-w n*c) := by
    funext n
    grind
  rw [he,sumSub,sumScale]
  have h : wsum l w*c = wsum l (fun i => w i*z i) := by
    dsimp [c]
    rw [Rat.mul_comm (wsum l w),Rat.div_mul_cancel hw]
  rw [h]
  grind

/-- Selected tail after weighted-mean subtraction equals the centered mask
    Fourier coefficient; z is a scalar test vector (real/imag parts separately). -/
theorem centeredMask (l A : List Nat) (w z : Nat → Rat) :
    wsum A (fun n => w n*(z n-wsum l (fun i => w i*z i)/wsum l w)) =
      wsum A (fun n => w n*z n)-(wsum A w/wsum l w)*wsum l (fun n => w n*z n) := by
  let c := wsum l (fun i => w i*z i)/wsum l w
  change wsum A (fun n => w n*(z n-c)) = _
  have he : (fun n => w n*(z n-c)) = (fun n => w n*z n-w n*c) := by
    funext n
    grind
  rw [he,sumSub,sumScale]
  dsimp [c]
  grind

/-- Two-band constant coefficients cancel the full algebraic tail, but the
    selected part equals the first band's mass times the density difference. -/
theorem twoBandTail (W0 W1 S0 S1 d0 d1 : Rat)
    (hW1 : W1 ≠ 0) (h0 : S0=W0*d0) (h1 : S1=W1*d1) :
    W0-(W0/W1)*W1=0 ∧ S0-(W0/W1)*S1=W0*(d0-d1) := by
  have hc := Rat.div_mul_cancel (a:=W0) hW1
  constructor
  · rw [hc]; grind
  · rw [h0,h1,← Rat.mul_assoc,hc]
    grind

/-- Abstract density transition: if a finite selection has density in one
    of two extreme ranges on every late band and starts dense, then a late
    adjacent pair differs by more than one half. -/
theorem extremeTransition (d : Nat → Rat) (k0 : Nat)
    (h0 : 3/4 < d k0)
    (he : ∀ k, k0 ≤ k → d k < 1/4 ∨ 3/4 < d k)
    (hf : ∃ B, ∀ k, B ≤ k → d k=0) :
    ∃ k, k0 ≤ k ∧ 3/4 < d k ∧ d (k+1)<1/4 ∧ 1/2<d k-d (k+1) := by
  by_cases hx : ∃ k, k0 ≤ k ∧ 3/4 < d k ∧ d (k+1)<1/4
  · obtain ⟨k,hk,hhi,hlo⟩ := hx
    exact ⟨k,hk,hhi,hlo,by grind⟩
  · exfalso
    have hs : ∀ k, k0≤k → 3/4<d k → 3/4<d (k+1) := by
      intro k hk hh
      rcases he (k+1) (by omega) with hlo | hhi
      · exact False.elim (hx ⟨k,hk,hh,hlo⟩)
      · exact hhi
    have hall : ∀ j, 3/4<d (k0+j) := by
      intro j
      induction j with
      | zero => simpa using h0
      | succ j ih => exact hs (k0+j) (by omega) ih
    obtain ⟨B,hB⟩ := hf
    have hh := hall B
    rw [hB (k0+B) (by omega)] at hh
    grind

/-- A positive first-band mass and the extreme adjacent densities force a
    selected tail larger than half the first-band mass. -/
theorem extremeTail (W d0 d1 : Rat) (hW : 0<W)
    (h0 : 3/4<d0) (h1 : d1<1/4) : W/2<W*(d0-d1) := by
  have h : (1:Rat)/2 < d0-d1 := by grind
  have hm := Rat.mul_lt_mul_of_pos_left h hW
  have he : W*(1/2)=W/2 := by grind
  rw [he] at hm
  exact hm

/-- The arithmetic inequalities behind the positive Mellin bounds.  u=1/p;
    delta=a-beta and here a=2. -/
theorem mellinThresholds (u beta gamma delta zeta : Rat)
    (hu : 0<u) (_hu' : u<1) (hb : 0≤beta)
    (hd : delta=2-beta) (hd' : u<delta)
    (hg : 1-u<gamma) (hgb : beta<gamma) (hg' : gamma<3-u)
    (hz : zeta=gamma-beta) :
    0<zeta ∧ zeta<3 ∧ gamma-1+u>0 ∧ gamma-3+u<0 ∧
      delta-1+(1-u)>0 ∧ delta-3+(1-u)<0 := by
  grind

/-- At the critical p<2 endpoint u=1/p>1/2, the frequency perturbation
    O(n^(zeta-3)) is at most O(n^(-u)), and the interpolation log exponent
    (2-p)/p=2u-1 is strictly positive. -/
theorem criticalExponents (u beta gamma zeta : Rat)
    (hu : 1/2<u) (hu' : u<1) (hb : 0≤beta)
    (hg : gamma=3-u) (hz : zeta=gamma-beta) :
    2<gamma ∧ gamma<5/2 ∧ zeta-3≤ -u ∧ gamma-5= -2-u ∧ 0<2*u-1 := by
  grind

/-- Abstract contradiction after the analytic interpolation: a positive
    lower coefficient times N cannot be bounded by a coefficient smaller
    than it times N.  This verifies the final cancellation without dividing
    by a possibly zero band size. -/
theorem interpolationContradiction (N lower upper : Rat)
    (hN : 0<N) (hgap : upper<lower) (hbound : lower*N≤upper*N) : False := by
  have h := Rat.le_of_mul_le_mul_right hbound hN
  exact (Rat.not_lt.mpr h) hgap

#print axioms sumAdd
#print axioms sumSub
#print axioms sumScale
#print axioms sumNonneg
#print axioms sumPositive
#print axioms weightedPartition
#print axioms meanCancel
#print axioms centeredMask
#print axioms twoBandTail
#print axioms extremeTransition
#print axioms extremeTail
#print axioms mellinThresholds
#print axioms criticalExponents
#print axioms interpolationContradiction
end SecondOrderLp114
