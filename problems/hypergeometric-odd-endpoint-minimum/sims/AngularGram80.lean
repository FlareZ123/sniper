import Std

/-! Independent coefficient-recurrence formalization of the weighted Gram identity
for Dencil Conjecture 24.1. Exact rational arithmetic, no external libraries.
The analytic beta-integral and real positivity are proved separately. -/
namespace Angular80
set_option maxHeartbeats 1000000
set_option linter.unusedSimpArgs false
abbrev Seq := Nat → Rat

def chebPair (x : Rat) : Nat → Rat × Rat
  | 0 => (1, 0)
  | n+1 => let t := chebPair x n; (2*x*t.1-t.2,t.1)

def U (x : Rat) (n : Nat) : Rat := (chebPair x n).1
def V (x : Rat) (n : Nat) : Rat := (chebPair x n).2

theorem U_zero (x : Rat) : U x 0 = 1 := rfl
theorem V_zero (x : Rat) : V x 0 = 0 := rfl
theorem U_succ (x : Rat) (n : Nat) : U x (n+1) = 2*x*U x n - V x n := rfl
theorem V_succ (x : Rat) (n : Nat) : V x (n+1) = U x n := rfl

theorem U_rec (x : Rat) (n : Nat) : U x (n+2) = 2*x*U x (n+1) - U x n := by
  rw [U_succ x (n+1), V_succ]

-- Cassini invariant, valid at every rational x.
theorem cassini (x : Rat) (n : Nat) : U x n*U x n + V x n*V x n - 2*x*U x n*V x n = 1 := by
  induction n with
  | zero => rw [U_zero,V_zero]; grind
  | succ n ih => rw [U_succ,V_succ]; grind

-- Doubling identities reconstructed directly from the recurrence.
theorem doubling (x : Rat) (m : Nat) :
    U x (2*m) = U x m*U x m - V x m*V x m ∧
    U x (2*m+1) = U x m*(2*x*U x m-2*V x m) := by
  induction m with
  | zero => simp [U_zero,V_zero,U_succ]; grind
  | succ m ih =>
    obtain ⟨he,ho⟩ := ih
    have h0 : 2*(m+1) = 2*m+2 := by omega
    have h1 : 2*(m+1)+1 = (2*m+1)+2 := by omega
    constructor
    · rw [h0,U_rec,ho,he,U_succ,V_succ]; grind
    · rw [h1,U_rec]
      have h2 : 2*m+1+1 = 2*m+2 := by omega
      rw [h2,U_rec,ho,he,U_succ,V_succ]; grind

-- Endpoint values encoded without a power or parity division.
theorem endpointPair (m : Nat) :
    U (-1) (2*m) = 2*(m:Rat)+1 ∧
    U (-1) (2*m+1) = -(2*(m:Rat)+2) := by
  induction m with
  | zero => decide +kernel
  | succ m ih =>
    obtain ⟨he,ho⟩ := ih
    have h0 : 2*(m+1) = 2*m+2 := by omega
    have h1 : 2*(m+1)+1 = (2*m+1)+2 := by omega
    constructor
    · rw [h0,U_rec,ho,he]; push_cast; grind
    · rw [h1,U_rec]
      have h2 : 2*m+1+1 = 2*m+2 := by omega
      rw [h2,U_rec,ho,he]; push_cast; grind

-- Gram monomials, including their zero index, without division.
def B (x : Rat) : Nat → Rat
  | 0 => 0
  | 1 => 1
  | n+2 => if n % 2 = 0 then U x (n/2) * U x (n/2+1)
            else U x (n/2+1) * U x (n/2+1)

theorem B_odd (x : Rat) (m : Nat) : B x (2*m+1) = U x m*U x m := by
  cases m with
  | zero => simp [B,U_zero]
  | succ m =>
    have h : 2*(m+1)+1 = (2*m+1)+2 := by omega
    rw [h]
    have hm : (2*m+1)%2 ≠ 0 := by omega
    have hd : (2*m+1)/2 = m := by omega
    simp [B,hm,hd]

theorem B_even (x : Rat) (m : Nat) : B x (2*m+2) = U x m*U x (m+1) := by
  have hm : (2*m)%2 = 0 := by omega
  have hd : (2*m)/2 = m := by omega
  simp [B,hm,hd]

def prev (f : Seq) : Seq
  | 0 => 0
  | n+1 => f n

def D (x : Rat) : Seq := fun n => U x n - U (-1) n

-- Local telescoping equality; no division by x+1 is used.
theorem B_step (x : Rat) (n : Nat) :
    D x n + prev (D x) n = 2*(x+1)*(B x n - prev (B x) n) := by
  cases n with
  | zero => simp [D,prev,B,U_zero]; grind
  | succ n =>
    by_cases hn : n % 2 = 0
    · let m := n/2
      have he : n = 2*m := by dsimp [m]; omega
      rw [he]
      simp only [prev,D]
      rw [B_odd]
      obtain ⟨hUe,hUo⟩ := doubling x m
      obtain ⟨hEe,hEo⟩ := endpointPair m
      rw [hUo,hUe,hEo,hEe]
      cases m with
      | zero => simp [B,U_zero,V_zero]; grind
      | succ m =>
        have h : 2*(m+1)=2*m+2 := by omega
        rw [h,B_even,← V_succ x m]
        have hC := cassini x (m+1)
        grind
    · let m := n/2
      have he : n = 2*m+1 := by dsimp [m]; omega
      rw [he]
      simp only [prev,D]
      have h0 : 2*m+1+1 = 2*m+2 := by omega
      rw [h0,B_even,B_odd]
      obtain ⟨_,hUo⟩ := doubling x m
      obtain ⟨hUe,_⟩ := doubling x (m+1)
      obtain ⟨_,hEo⟩ := endpointPair m
      obtain ⟨hEe,_⟩ := endpointPair (m+1)
      have h1 : 2*(m+1)=2*m+2 := by omega
      rw [← h1,hUe,hUo,hEe,hEo,U_succ,V_succ]
      push_cast
      have hC := cassini x m
      grind

-- Convolution with the first index increasing, second decreasing.
def tail (f : Seq) : Seq := fun n => f (n+1)

def conv (f g : Seq) : Nat → Rat
  | 0 => f 0 * g 0
  | n+1 => f 0*g (n+1) + conv (tail f) g n

theorem conv_addL (f h g : Seq) (n : Nat) :
    conv (fun i => f i+h i) g n = conv f g n + conv h g n := by
  induction n generalizing f h with
  | zero => simp [conv]; grind
  | succ n ih =>
    simp only [conv]
    have he : tail (fun i => f i+h i) = (fun i => tail f i+tail h i) := rfl
    rw [he,ih (tail f) (tail h)]; grind

theorem conv_addR (f g h : Seq) (n : Nat) :
    conv f (fun i => g i+h i) n = conv f g n + conv f h n := by
  induction n generalizing f with
  | zero => simp [conv]; grind
  | succ n ih => simp only [conv]; rw [ih (tail f)]; grind

theorem conv_subL (f h g : Seq) (n : Nat) :
    conv (fun i => f i-h i) g n = conv f g n - conv h g n := by
  induction n generalizing f h with
  | zero => simp [conv]; grind
  | succ n ih =>
    simp only [conv]
    have he : tail (fun i => f i-h i) = (fun i => tail f i-tail h i) := rfl
    rw [he,ih (tail f) (tail h)]; grind

theorem conv_subR (f g h : Seq) (n : Nat) :
    conv f (fun i => g i-h i) n = conv f g n - conv f h n := by
  induction n generalizing f with
  | zero => simp [conv]; grind
  | succ n ih => simp only [conv]; rw [ih (tail f)]; grind

theorem conv_scaleR (c : Rat) (f g : Seq) (n : Nat) :
    conv f (fun i => c*g i) n = c * conv f g n := by
  induction n generalizing f with
  | zero => simp [conv]; grind
  | succ n ih => simp only [conv]; rw [ih (tail f)]; grind

theorem conv_prevL (f g : Seq) (n : Nat) : conv (prev f) g (n+1) = conv f g n := by
  rw [conv]; have he : tail (prev f) = f := rfl; rw [he]; simp [prev,Rat.zero_mul,Rat.zero_add]

theorem conv_prevR (f g : Seq) (n : Nat) : conv f (prev g) (n+1) = conv f g n := by
  induction n generalizing f with
  | zero => simp [conv,prev]; grind
  | succ n ih =>
    change f 0 * g (n+1) + conv (tail f) (prev g) (n+1) = f 0 * g (n+1) + conv (tail f) g n
    rw [ih (tail f)]

-- Transfer recurrence: (1-z)q=(1+z)h, (1+z)d=c(1-z)b.
-- The statement holds at all finite degrees, independently of positivity.
theorem transfer (q h d b : Seq) (c : Rat)
    (hq : ∀ i, q i - prev q i = h i + prev h i)
    (hd : ∀ i, d i + prev d i = c*(b i - prev b i)) (n : Nat) :
    conv q d n = c*conv h b n := by
  have hqf : (fun i => q i-prev q i) = (fun i => h i+prev h i) := funext hq
  have hdf : (fun i => d i+prev d i) = (fun i => c*(b i-prev b i)) := funext hd
  induction n with
  | zero =>
    have h0 := hq 0
    have h1 := hd 0
    simp [prev] at h0 h1
    simp [conv]; grind
  | succ n ih =>
    have h1 := congrArg (fun f => conv f d (n+1)) hqf
    have h2 := congrArg (fun f => conv h f (n+1)) hdf
    simp only [conv_subL,conv_addL,conv_prevL] at h1
    simp only [conv_addR,conv_scaleR,conv_subR,conv_prevR] at h2
    grind

def H (q : Seq) : Seq
  | 0 => q 0
  | n+1 => q (n+1)-q n-H q n

theorem H_relation (q : Seq) (n : Nat) : q n-prev q n=H q n+prev (H q) n := by
  cases n <;> simp [H,prev] <;> grind

theorem literal_gram_convolution (x : Rat) (q : Seq) (n : Nat) :
    conv q (D x) n = 2*(x+1)*conv (H q) (B x) n :=
  transfer q (H q) (D x) (B x) (2*(x+1)) (H_relation q) (B_step x) n

-- Exact Gram sum with two coefficient entries consumed at every step.
def gram (x : Rat) (h : Seq) : Nat → Rat
  | 0 => 0
  | 1 => h 0
  | m+2 => h 0*U x (m+1)*U x (m+1) + h 1*U x m*U x (m+1) + gram x (tail (tail h)) (m+1)

theorem conv_B_odd (x : Rat) (h : Seq) (m : Nat) :
    conv h (B x) (2*m+1) = gram x h (m+1) := by
  induction m generalizing h with
  | zero => simp [conv,B,gram,tail]; grind
  | succ m ih =>
    have h0 : 2*(m+1)+1 = (2*m+1)+2 := by omega
    have h1 : 2*m+1+1 = 2*m+2 := by omega
    rw [h0,conv,conv,h1]
    have h2 : 2*m+2+1=2*(m+1)+1 := by omega
    rw [h2,B_odd,B_even,ih (tail (tail h))]
    simp [gram,tail]; grind

theorem literal_gram (x : Rat) (q : Seq) (m : Nat) :
    conv q (D x) (2*m+1) = 2*(x+1)*gram x (H q) (m+1) := by
  rw [literal_gram_convolution,conv_B_odd]

-- Literal terminating hypergeometric coefficients. The exact source uses
-- rising Pochhammer factors (-a)_j (-n)_j / ((1-a-n)_j j!).
def poch (a : Rat) : Nat → Rat
  | 0 => 1
  | j+1 => poch a j * (a+(j:Rat))

def factorialR : Nat → Rat
  | 0 => 1
  | j+1 => factorialR j * ((j:Rat)+1)

def binomCoeff (a : Rat) (j : Nat) : Rat := poch a j / factorialR j

def hyperCoeff (a : Rat) (n j : Nat) : Rat :=
  poch (-a) j * poch (-(n:Rat)) j / (poch (1-a-(n:Rat)) j * factorialR j)

theorem factorialR_pos (j : Nat) : 0 < factorialR j := by
  induction j with
  | zero => decide +kernel
  | succ j ih =>
    rw [factorialR]
    apply Rat.mul_pos ih
    have hj : (0:Rat) ≤ (j:Rat) := Rat.natCast_nonneg
    grind

theorem poch_pos (a : Rat) (ha : 0 < a) (j : Nat) : 0 < poch a j := by
  induction j with
  | zero => change (0:Rat)<1; decide +kernel
  | succ j ih =>
    rw [poch]
    apply Rat.mul_pos ih
    have hj : (0:Rat) ≤ (j:Rat) := Rat.natCast_nonneg
    grind

theorem binomCoeff_pos (a : Rat) (ha : 0 < a) (j : Nat) : 0 < binomCoeff a j := by
  unfold binomCoeff
  exact Rat.mul_pos (poch_pos a ha j) (Rat.inv_pos.mpr (factorialR_pos j))

theorem binomCoeff_step (a : Rat) (j : Nat) :
    binomCoeff a (j+1) = binomCoeff a j*(a+(j:Rat))/((j:Rat)+1) := by
  unfold binomCoeff
  rw [poch,factorialR]
  have hf := factorialR_pos j
  have hj : (0:Rat) ≤ (j:Rat) := Rat.natCast_nonneg
  have hk : (j:Rat)+1 ≠ 0 := by grind
  have hfne : factorialR j ≠ 0 := by grind
  grind

-- The denominator of the terminating hypergeometric series is nonzero
-- through and including j=n when a>1.
theorem hyperDenom_ne (a : Rat) (ha : 1 < a) (n j : Nat) (hj : j≤n) :
    poch (1-a-(n:Rat)) j ≠ 0 := by
  induction j with
  | zero => change (1:Rat)≠0; decide +kernel
  | succ j ih =>
    rw [poch]
    have hp := ih (by omega)
    have hjn : (j:Rat) ≤ (n:Rat) := by exact_mod_cast (show j≤n by omega)
    have hn : 1-a-(n:Rat)+(j:Rat) ≠ 0 := by grind
    grind

def revRatio (a : Rat) (n j : Nat) : Rat :=
  poch (-(n:Rat)) j / poch (1-a-(n:Rat)) j

theorem revRatio_step (a : Rat) (ha : 1 < a) (n j : Nat) (hj : j<n) :
    revRatio a n (j+1) = revRatio a n j * (((n:Rat)-(j:Rat))/(a+(n:Rat)-(j:Rat)-1)) := by
  unfold revRatio
  rw [poch,poch]
  have hD := hyperDenom_ne a ha n j (by omega)
  have hjn : (j:Rat) ≤ (n:Rat) := by exact_mod_cast (show j≤n by omega)
  have hf : 1-a-(n:Rat)+(j:Rat) ≠ 0 := by grind
  have hg : a+(n:Rat)-(j:Rat)-1 ≠ 0 := by grind
  grind

theorem reverse_normalization (a : Rat) (ha : 1 < a) (n j : Nat) (hj : j≤n) :
    revRatio a n j * binomCoeff a n = binomCoeff a (n-j) := by
  induction j with
  | zero => simp [revRatio,poch]; grind
  | succ j ih =>
    have hj' : j<n := by omega
    have h := ih (by omega)
    rw [revRatio_step a ha n j hj']
    let m := n-(j+1)
    have hnm : n-j = m+1 := by dsimp [m]; omega
    rw [hnm,binomCoeff_step] at h
    have hmc : (n:Rat)-(j:Rat) = (m:Rat)+1 := by
      have hh : n=j+(m+1) := by dsimp [m]; omega
      have hh' : (n:Rat) = (j:Rat)+(m:Rat)+1 := by exact_mod_cast hh
      grind
    have hm : (0:Rat) ≤ (m:Rat) := Rat.natCast_nonneg
    have hpos : a+(m:Rat) ≠ 0 := by grind
    have hpos' : (m:Rat)+1 ≠ 0 := by grind
    have hden : a+(n:Rat)-(j:Rat)-1 = a+(m:Rat) := by grind
    rw [hmc,hden]
    change revRatio a n j * (((m:Rat)+1)/(a+(m:Rat))) * binomCoeff a n = binomCoeff a m
    grind

theorem literal_normalization (a : Rat) (ha : 1 < a) (n j : Nat) (hj : j≤n) :
    hyperCoeff a n j = binomCoeff (-a) j * binomCoeff a (n-j) / binomCoeff a n := by
  have hr := reverse_normalization a ha n j hj
  have hB := binomCoeff_pos a (by grind) n
  have hD := hyperDenom_ne a ha n j hj
  have hf := factorialR_pos j
  unfold revRatio at hr
  unfold hyperCoeff
  unfold binomCoeff at hr ⊢
  have hpn := poch_pos a (by grind) n
  have hfn := factorialR_pos n
  have hBn : poch a n / factorialR n ≠ 0 := by change binomCoeff a n ≠ 0; grind
  grind

-- Finite literal autocorrelations and Chebyshev polynomial, using precisely
-- j=1..n-k and k=1..n-1 as in the source (the constant term cancels).
def sumNat : Nat → Seq → Rat
  | 0, _ => 0
  | n+1, f => sumNat n f + f n

theorem sumNat_congr (n : Nat) (f g : Seq) (h : ∀ i, i<n → f i=g i) :
    sumNat n f = sumNat n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumNat,sumNat,ih (fun i hi => h i (by omega)),h n (by omega)]

theorem conv_sum_reverse (f g : Seq) (n : Nat) :
    conv f g n = sumNat (n+1) (fun i => f (n-i)*g i) := by
  induction n generalizing f with
  | zero => simp [conv,sumNat]; grind
  | succ n ih =>
    rw [conv,ih (tail f)]
    have he : sumNat (n+1) (fun i => tail f (n-i)*g i) =
        sumNat (n+1) (fun i => f (n+1-i)*g i) := by
      apply sumNat_congr
      intro i hi
      have hh : n-i+1=n+1-i := by omega
      simp [tail,hh]
    rw [he]
    change f 0*g (n+1) + sumNat (n+1) (fun i => f (n+1-i)*g i) =
      sumNat (n+1) (fun i => f (n+1-i)*g i) + f (n+1-(n+1))*g (n+1)
    simp [Nat.sub_self]; grind

def beta (a : Rat) (n k : Nat) : Rat :=
  -sumNat (n-k) (fun i => hyperCoeff a n (i+1)*hyperCoeff a n (i+1+k))

def Q (a : Rat) (n : Nat) (x : Rat) : Rat :=
  sumNat (n-1) (fun i => ((i:Rat)+1)*beta a n (i+1)*U x i)

def revWeights (a : Rat) (n : Nat) : Seq := fun i =>
  let k := n-1-i
  (k:Rat)*beta a n k

theorem literal_Q_conv (a x : Rat) (n : Nat) (hn : 2≤n) :
    Q a n x = conv (revWeights a n) (U x) (n-2) := by
  rw [conv_sum_reverse]
  unfold Q
  have he : n-2+1=n-1 := by omega
  rw [he]
  apply sumNat_congr
  intro i hi
  have hh : n-1-(n-2-i)=i+1 := by omega
  simp [revWeights,hh] <;> push_cast <;> grind

theorem source_gram (a x : Rat) (m : Nat) :
    Q a (2*m+3) x-Q a (2*m+3) (-1) =
      2*(x+1)*gram x (H (revWeights a (2*m+3))) (m+1) := by
  rw [literal_Q_conv a x _ (by omega),literal_Q_conv a (-1) _ (by omega)]
  have he : 2*m+3-2=2*m+1 := by omega
  rw [he,← conv_subR]
  exact literal_gram x (revWeights a (2*m+3)) m

-- Exact tridiagonal LDL^T criterion. This does not assume diagonal
-- dominance of the unscaled/integrated matrix (which may fail).
def reduce (h : Seq) : Seq := fun i =>
  if i=0 then h 2-h 1*h 1/(4*h 0) else h (i+2)

theorem gram_adjust (x : Rat) (h : Seq) (c : Rat) (m : Nat) :
    gram x (fun i => if i=0 then h 0-c else h i) (m+1) =
      gram x h (m+1)-c*U x m*U x m := by
  cases m with
  | zero => simp [gram,U_zero] <;> grind
  | succ m =>
    have hh : tail (tail (fun i => if i=0 then h 0-c else h i)) = tail (tail h) := by
      funext i; simp [tail]
    simp [gram,hh]; grind

theorem gram_eliminate (x : Rat) (h : Seq) (h0 : h 0 ≠ 0) (m : Nat) :
    gram x h (m+2) = h 0*(U x (m+1)+h 1/(2*h 0)*U x m)*
      (U x (m+1)+h 1/(2*h 0)*U x m)+gram x (reduce h) (m+1) := by
  have he : reduce h = (fun i => if i=0 then (tail (tail h)) 0-h 1*h 1/(4*h 0) else (tail (tail h)) i) := by
    funext i; simp [reduce,tail,Nat.add_assoc]
  rw [he,gram_adjust]
  rw [gram]
  have h2 : (2:Rat)*h 0 ≠ 0 := by grind
  have h4 : (4:Rat)*h 0 ≠ 0 := by grind
  grind

def goodPivots (h : Seq) : Nat → Bool
  | 0 => true
  | m+1 => decide (0<h 0) && goodPivots (reduce h) m

theorem goodPivots_step (h : Seq) (m : Nat) (hg : goodPivots h (m+1)=true) :
    0<h 0 ∧ goodPivots (reduce h) m=true := by
  simpa [goodPivots] using hg

theorem gram_pos (x : Rat) (h : Seq) (m : Nat) (hg : goodPivots h (m+1)=true) :
    0<gram x h (m+1) := by
  induction m generalizing h with
  | zero => rw [gram]; exact (goodPivots_step h 0 hg).1
  | succ m ih =>
    obtain ⟨hp,hq⟩ := goodPivots_step h (m+1) hg
    have hr := ih (reduce h) hq
    have hn : h 0 ≠ 0 := by grind
    rw [gram_eliminate x h hn m]
    let t := U x (m+1)+h 1/(2*h 0)*U x m
    have ht : 0≤t*t := by
      by_cases hh : 0≤t
      · exact Rat.mul_nonneg hh hh
      · have ht' : 0≤-t := by grind
        have hs := Rat.mul_nonneg ht' ht'
        grind
    have hh := Rat.mul_nonneg (Rat.le_of_lt hp) ht
    change 0<h 0*t*t+gram x (reduce h) (m+1)
    grind

-- A kernel-checkable certificate for the *literal* source polynomial,
-- at any rational a and any given odd n. The analytic review proves
-- goodPivots for all 1<a<2; the Lean theorem proves certificate soundness.
theorem literal_endpoint_certificate (a x : Rat) (m : Nat)
    (hg : goodPivots (H (revWeights a (2*m+3))) (m+1)=true)
    (hx : -1<x) : Q a (2*m+3) (-1)<Q a (2*m+3) x := by
  have hp := gram_pos x (H (revWeights a (2*m+3))) m hg
  have he := source_gram a x m
  have hs : 0<2*(x+1) := by grind
  have ht := Rat.mul_pos hs hp
  grind

theorem sample_7_half : ∀ x : Rat, -1<x → Q (3/2) 7 (-1)<Q (3/2) 7 x := by
  intro x hx
  exact literal_endpoint_certificate (3/2) x 2 (by decide +kernel) hx

theorem sample_9_near2 : ∀ x : Rat, -1<x → Q (19/10) 9 (-1)<Q (19/10) 9 x := by
  intro x hx
  exact literal_endpoint_certificate (19/10) x 3 (by decide +kernel) hx

-- A concrete counterexample to diagonal dominance after integration.
theorem integrated_not_DD :
    let h := H (revWeights (19/10) 9)
    2*h 4 < h 3+h 5 := by decide +kernel

#print axioms integrated_not_DD
#print axioms source_gram
#print axioms gram_eliminate
#print axioms literal_endpoint_certificate
#print axioms sample_7_half
#print axioms sample_9_near2
#print axioms literal_normalization
#print axioms cassini
#print axioms doubling
#print axioms endpointPair
#print axioms B_step
#print axioms transfer
#print axioms literal_gram
end Angular80
