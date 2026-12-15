import Std

namespace Roots210Matrix59

abbrev Z2 := Int × Int

def add (a b : Z2) : Z2 := (a.1+b.1, a.2+b.2)
def sub (a b : Z2) : Z2 := (a.1-b.1, a.2-b.2)
def dot (a b : Z2) : Int := a.1*b.1+a.2*b.2
def mulEta (a : Z2) : Z2 := (-a.2,a.1+a.2)
def etaPow (j : Nat) : Z2 :=
  match j % 6 with
  | 0 => (1,0) | 1 => (0,1) | 2 => (-1,1)
  | 3 => (-1,0) | 4 => (0,-1) | _ => (1,-1)
def rot (a : Z2) (j : Nat) : Z2 :=
  (List.range (j % 6)).foldl (fun x _ => mulEta x) a

def sumN (n : Nat) (f : Nat → Int) : Int :=
  match n with | 0 => 0 | n+1 => sumN n f + f n

theorem sumN_congr (n : Nat) (f g : Nat → Int)
    (h : ∀ i < n, f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, sumN, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => rw [sumN, sumN, sumN, ih]; omega

theorem sumN_mul_left (n : Nat) (c : Int) (f : Nat → Int) :
    sumN n (fun i => c * f i) = c * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => rw [sumN, sumN, ih, Int.mul_add]

theorem sumN_mul_right (n : Nat) (c : Int) (f : Nat → Int) :
    sumN n (fun i => f i * c) = sumN n f * c := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => rw [sumN, sumN, ih, Int.add_mul]

theorem sumN_swap (n m : Nat) (f : Nat → Nat → Int) :
    sumN n (fun i => sumN m (f i)) = sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp only [sumN, sumN_zero]
  | succ n ih =>
    rw [sumN, ih]
    symm
    exact sumN_add m (fun j => sumN n (fun i => f i j)) (f n)

theorem sumN_le (n : Nat) (f g : Nat → Int) (h : ∀ i < n, f i ≤ g i) :
    sumN n f ≤ sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    rw [sumN, sumN]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    omega

theorem sumN_split (n m : Nat) (f : Nat → Int) :
    sumN (n+m) f = sumN n f + sumN m (fun i => f (n+i)) := by
  induction m with
  | zero => simp [sumN]
  | succ m ih => rw [Nat.add_succ, sumN, sumN, ih]; omega

theorem sumN_blocks (n m : Nat) (f : Nat → Int) :
    sumN (n*m) f = sumN n (fun i => sumN m (fun j => f (i*m+j))) := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => rw [Nat.succ_mul, sumN_split, sumN, ih]

def iOf (a b : Nat) : Nat := (21*a+15*b)%35

theorem crt_reorder (f : Nat → Int) :
    sumN 35 f = sumN 5 (fun a => sumN 7 (fun b => f (iOf a b))) := by
  simp [sumN, iOf]
  omega

theorem iOf_mods (a : Fin 5) (b : Fin 7) :
    iOf a.val b.val % 5 = a.val ∧ iOf a.val b.val % 7 = b.val := by
  have h : ∀ (a : Fin 5) (b : Fin 7), iOf a.val b.val % 5 = a.val ∧ iOf a.val b.val % 7 = b.val := by decide
  exact h a b

-- The literal matrix of phased six-root sums, for the 210 indicator bits.
def phase (i j : Nat) : Z2 := rot (etaPow j) (5*i)
def residual (x : Nat → Int) (a b : Nat) : Z2 :=
  let i := iOf a b
  (sumN 6 (fun j => (phase i j).1*x (i+35*j)),
   sumN 6 (fun j => (phase i j).2*x (i+35*j)))

def additive (x : Nat → Int) : Prop :=
  ∃ u v : Nat → Z2, ∀ a < 5, ∀ b < 7, residual x a b = add (u a) (v b)

-- A multiplier matrix is orthogonal to every additive residual matrix
-- when every coordinate sum of each row and column is zero.
def balanced (T : Nat → Nat → Z2) : Prop :=
  (∀ a < 5, sumN 7 (fun b => (T a b).1) = 0 ∧ sumN 7 (fun b => (T a b).2) = 0) ∧
  (∀ b < 7, sumN 5 (fun a => (T a b).1) = 0 ∧ sumN 5 (fun a => (T a b).2) = 0)

theorem dot_add (t x y : Z2) : dot t (add x y) = dot t x + dot t y := by
  simp [dot,add,Int.mul_add]; omega

theorem balanced_cancels (T u v : Nat → Nat → Z2) (h : balanced T) :
    sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (add (u a 0) (v 0 b)))) = 0 := by
  have he : sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (add (u a 0) (v 0 b)))) =
      sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (u a 0))) +
      sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (v 0 b))) := by
    rw [← sumN_add]
    apply sumN_congr
    intro a ha
    rw [← sumN_add]
    apply sumN_congr
    intro b hb
    exact dot_add _ _ _
  rw [he]
  have hrow : sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (u a 0))) = 0 := by
    rw [← sumN_zero 5]
    apply sumN_congr
    intro a ha
    unfold dot
    rw [sumN_add, sumN_mul_right, sumN_mul_right, (h.1 a ha).1, (h.1 a ha).2]
    simp
  have hcol : sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (v 0 b))) = 0 := by
    rw [sumN_swap, ← sumN_zero 7]
    apply sumN_congr
    intro b hb
    unfold dot
    rw [sumN_add, sumN_mul_right, sumN_mul_right, (h.2 b hb).1, (h.2 b hb).2]
    simp
  rw [hrow,hcol]; rfl

def linCoeff (T : Nat → Nat → Z2) (w : Int) (k : Nat) : Int :=
  let i := k%35
  w + dot (T (i%5) (i%7)) (phase i (k/35))

theorem residual_dot (x : Nat → Int) (T : Nat → Nat → Z2) (a b : Nat) :
    sumN 6 (fun j => dot (T a b) (phase (iOf a b) j) * x (iOf a b + 35*j)) =
    dot (T a b) (residual x a b) := by
  unfold dot residual
  simp only [Int.add_mul,Int.mul_assoc]
  rw [sumN_add, sumN_mul_left, sumN_mul_left]

theorem lin_identity (T : Nat → Nat → Z2) (w : Int) (m : Nat) (x : Nat → Int)
    (hT : balanced T) (hX : additive x) (hM : sumN 210 x = (m : Int)) :
    sumN 210 (fun k => linCoeff T w k * x k) = w * (m : Int) := by
  unfold linCoeff
  simp only [Int.add_mul]
  rw [sumN_add, sumN_mul_left,hM]
  have hz : sumN 210 (fun k => dot (T (k%35%5) (k%35%7)) (phase (k%35) (k/35)) * x k) = 0 := by
    change sumN (6*35) _ = 0
    rw [sumN_blocks, sumN_swap]
    have hr : sumN 35 (fun i => sumN 6 (fun j => dot (T ((j*35+i)%35%5) ((j*35+i)%35%7)) (phase ((j*35+i)%35) ((j*35+i)/35)) * x (j*35+i))) =
        sumN 35 (fun i => sumN 6 (fun j => dot (T (i%5) (i%7)) (phase i j)*x (i+35*j))) := by
      apply sumN_congr
      intro i hi
      apply sumN_congr
      intro j hj
      have hm : (j*35+i)%35 = i := by omega
      have hd : (j*35+i)/35 = j := by omega
      rw [hm,hd, show j*35+i=i+35*j by omega]
    rw [hr,crt_reorder]
    obtain ⟨u,v,huv⟩ := hX
    have he : sumN 5 (fun a => sumN 7 (fun b => sumN 6 (fun j => dot (T (iOf a b%5) (iOf a b%7)) (phase (iOf a b) j)*x (iOf a b+35*j)))) =
        sumN 5 (fun a => sumN 7 (fun b => dot (T a b) (add (u a) (v b)))) := by
      apply sumN_congr
      intro a ha
      apply sumN_congr
      intro b hb
      have hm := iOf_mods ⟨a,ha⟩ ⟨b,hb⟩
      change iOf a b%5=a ∧ iOf a b%7=b at hm
      rw [hm.1,hm.2,residual_dot,huv a ha b hb]
    rw [he]
    exact balanced_cancels T (fun a _ => u a) (fun _ b => v b) hT
  rw [hz]; simp

-- Rank of an eligible lower endpoint after the three forbidden pairs.
def cbit (m i : Nat) : Int :=
  let a := min ((m-1)/2) 69 - 35
  let r := i%105
  let forbidden := r = a || r = a+35 || r = a+70
  let removed : Nat := (if a<r then 1 else 0) + (if a+35<r then 1 else 0) + (if a+70<r then 1 else 0)
  if i=a || i=a+70 || i=a+140 then 1 else
    if !forbidden && r-removed < (m-3)/2 then 1 else 0

def boxBound (m j : Nat) (d : Nat → Int) : Int :=
  sumN 210 (fun i => if i<j then d i * cbit m i else if i=j then d i else max 0 (d i))

theorem first_difference_bound (m j : Nat) (x d : Nat → Int)
    (bits : ∀ i < 210, 0 ≤ x i ∧ x i ≤ 1)
    (pref : ∀ i < j, x i = cbit m i) (here : x j = 1) :
    sumN 210 (fun i => d i*x i) ≤ boxBound m j d := by
  unfold boxBound
  apply sumN_le
  intro i hi
  by_cases h : i<j
  · simp [h, pref i h]
  · simp only [h, ite_false]
    by_cases h' : i=j
    · subst i; simp [here]
    · simp only [h', ite_false]
      have hx := bits i hi
      by_cases hsign : 0 ≤ d i
      · rw [Int.max_eq_right hsign]
        have hprod := Int.mul_le_mul_of_nonneg_left hx.2 hsign
        simpa using hprod
      · have hneg : d i ≤ 0 := by omega
        rw [Int.max_eq_left hneg]
        exact Int.mul_nonpos_of_nonpos_of_nonneg hneg hx.1

theorem exact_certificate_excludes (m j : Nat) (x d : Nat → Int) (T : Nat → Nat → Z2) (w : Int)
    (hT : balanced T) (hX : additive x) (hM : sumN 210 x = (m : Int))
    (hd : ∀ i < 210, d i = linCoeff T w i)
    (bits : ∀ i < 210, 0 ≤ x i ∧ x i ≤ 1)
    (pref : ∀ i < j, x i = cbit m i) (here : x j = 1)
    (gap : boxBound m j d < w * (m : Int)) : False := by
  have h1 := lin_identity T w m x hT hX hM
  have h2 := first_difference_bound m j x d bits pref here
  have he : sumN 210 (fun i => d i*x i) = sumN 210 (fun i => linCoeff T w i * x i) := by
    apply sumN_congr
    intro i hi
    rw [hd i hi]
  omega

-- Fast exact prefix scan, with a proof relating its running sums to boxBound.
def prefixSum (m j : Nat) (d : Nat → Int) : Int := sumN j (fun i => d i*cbit m i)
def suffixSum (j r : Nat) (d : Nat → Int) : Int := sumN r (fun i => max 0 (d (j+i)))

theorem box_split (m j : Nat) (d : Nat → Int) (hj : j<210) :
    boxBound m j d = prefixSum m j d + d j + suffixSum (j+1) (209-j) d := by
  unfold boxBound
  have hn : 210 = (j+1)+(209-j) := by omega
  rw [hn, sumN_split]
  rw [sumN]
  have h1 : sumN j (fun i => if i<j then d i*cbit m i else if i=j then d i else max 0 (d i)) = prefixSum m j d := by
    apply sumN_congr
    intro i hi
    simp [hi]
  have h2 : (if j<j then d j*cbit m j else if j=j then d j else max 0 (d j)) = d j := by simp
  have h3 : sumN (209-j) (fun i => if j+1+i<j then d (j+1+i)*cbit m (j+1+i) else if j+1+i=j then d (j+1+i) else max 0 (d (j+1+i))) = suffixSum (j+1) (209-j) d := by
    apply sumN_congr
    intro i hi
    simp [show ¬ j+1+i<j by omega, show j+1+i≠j by omega]
  rw [h1,h2,h3]

theorem suffix_step (j r : Nat) (d : Nat → Int) :
    suffixSum j (r+1) d - max 0 (d j) = suffixSum (j+1) r d := by
  unfold suffixSum
  rw [Nat.add_comm r 1, sumN_split, sumN]
  have h : sumN r (fun i => max 0 (d (j+(1+i)))) = sumN r (fun i => max 0 (d (j+1+i))) := by
    apply sumN_congr
    intro i hi
    rw [Nat.add_assoc]
  rw [h]
  simp only [sumN, Int.zero_add, Nat.add_zero]
  omega

def scan (m : Nat) (w : Int) (d : Nat → Int) (mask : Nat)
    (j : Nat) (pref suffix : Int) : Nat → Bool
  | 0 => true
  | r+1 =>
    let later := suffix-max 0 (d j)
    (!mask.testBit j || pref+d j+later < w*(m : Int)) &&
      scan m w d mask (j+1) (pref+d j*cbit m j) later r

theorem scan_sound (m : Nat) (w : Int) (d : Nat → Int) (mask j r : Nat) (pref suffix : Int)
    (hr : j+r=210) (hp : pref=prefixSum m j d) (hs : suffix=suffixSum j r d)
    (h : scan m w d mask j pref suffix r = true)
    (i : Nat) (hi : j≤i ∧ i<210) (hb : mask.testBit i=true) :
    boxBound m i d < w*(m : Int) := by
  induction r generalizing j pref suffix with
  | zero => omega
  | succ r ih =>
    simp only [scan, Bool.and_eq_true] at h
    by_cases he : i=j
    · subst i
      simp [hb] at h
      have hlen : 209-j=r := by omega
      rw [box_split m j d hi.2,hlen,← suffix_step j r d,← hp,← hs]
      exact h.1
    · have hnext : j+1+r=210 := by omega
      have hpref : pref+d j*cbit m j = prefixSum m (j+1) d := by
        rw [hp]; rfl
      have hsuf : suffix-max 0 (d j) = suffixSum (j+1) r d := by
        rw [hs,suffix_step]
      exact ih (j+1) _ _ hnext hpref hsuf h.2 ⟨by omega,hi.2⟩

def checkMask (m : Nat) (w : Int) (d : Nat → Int) (mask : Nat) : Bool :=
  scan m w d mask 0 0 (suffixSum 0 210 d) 210

theorem checkMask_sound (m : Nat) (w : Int) (d : Nat → Int) (mask : Nat)
    (h : checkMask m w d mask=true) (i : Nat) (hi : i<210) (hb : mask.testBit i=true) :
    boxBound m i d < w*(m : Int) :=
  scan_sound m w d mask 0 210 0 (suffixSum 0 210 d) rfl rfl rfl h i ⟨Nat.zero_le _,hi⟩ hb

structure Cert where
  t : Nat → Nat → Z2
  w : Int
  d : Nat → Int
  jobs : List (Nat × Nat) -- (weight, mask of first-difference positions)

def checkBalance (T : Nat → Nat → Z2) : Bool :=
  (List.range 5).all (fun a => sumN 7 (fun b => (T a b).1)==0 && sumN 7 (fun b => (T a b).2)==0) &&
  (List.range 7).all (fun b => sumN 5 (fun a => (T a b).1)==0 && sumN 5 (fun a => (T a b).2)==0)

theorem checkBalance_sound (T : Nat → Nat → Z2) (h : checkBalance T=true) : balanced T := by
  simp only [checkBalance, Bool.and_eq_true, List.all_eq_true, List.mem_range, beq_iff_eq] at h
  exact h

def checkCoeff (c : Cert) : Bool := (List.range 210).all (fun i => c.d i == linCoeff c.t c.w i)
def checkJobs (c : Cert) : Bool := c.jobs.all (fun job => checkMask job.1 c.w c.d job.2)
def checkCert (c : Cert) : Bool := checkBalance c.t && checkCoeff c && checkJobs c

theorem checkCert_sound (c : Cert) (h : checkCert c=true) (job : Nat × Nat) (hj : job∈c.jobs)
    (j : Nat) (hJ : j<210) (hbit : job.2.testBit j=true)
    (x : Nat → Int) (hX : additive x) (hM : sumN 210 x = (job.1 : Int))
    (bits : ∀ i < 210, 0 ≤ x i ∧ x i ≤ 1)
    (pref : ∀ i < j, x i = cbit job.1 i) (here : x j=1) : False := by
  simp only [checkCert, Bool.and_eq_true] at h
  have hb := checkBalance_sound _ h.1.1
  have hc : ∀ i<210, c.d i = linCoeff c.t c.w i := by
    simpa only [checkCoeff, List.all_eq_true, List.mem_range, beq_iff_eq] using h.1.2
  have hh : checkMask job.1 c.w c.d job.2=true := List.all_eq_true.mp h.2 job hj
  exact exact_certificate_excludes job.1 j x c.d c.t c.w hb hX hM hc bits pref here (checkMask_sound _ _ _ _ hh j hJ hbit)

-- The actual excluded positions are encoded as a union of integer bitsets.
def coverage (certs : List Cert) (m : Nat) : List Nat :=
  certs.flatMap (fun c => (c.jobs.filter (fun job => job.1==m)).map Prod.snd)
def orMasks : List Nat → Nat
  | [] => 0
  | a::as => a ||| orMasks as

theorem orMasks_sound (ls : List Nat) (i : Nat) (h : (orMasks ls).testBit i=true) :
    ∃ a∈ls, a.testBit i=true := by
  induction ls with
  | nil => simp [orMasks] at h
  | cons a as ih =>
    simp only [orMasks,Nat.testBit_or,Bool.or_eq_true] at h
    cases h with
    | inl ha => exact ⟨a,by simp,ha⟩
    | inr hs =>
      obtain ⟨b,hb,hbit⟩ := ih hs
      exact ⟨b,List.mem_cons_of_mem _ hb,hbit⟩

def required (m j : Nat) : Bool := cbit m j == 0 && !(m≥141 && j==69)
def checkCoverage (certs : List Cert) (m : Nat) : Bool :=
  let mask := orMasks (coverage certs m)
  (List.range 210).all (fun j => !required m j || mask.testBit j)

theorem covered_exclusion (certs : List Cert) (hC : certs.all checkCert=true)
    (m j : Nat) (hcov : checkCoverage certs m=true) (hj : j<210) (hr : required m j=true)
    (x : Nat → Int) (hX : additive x) (hM : sumN 210 x = (m : Int))
    (bits : ∀ i<210, 0≤x i ∧ x i≤1) (pref : ∀ i<j, x i=cbit m i) (here : x j=1) : False := by
  have hh := List.all_eq_true.mp hcov j (List.mem_range.mpr hj)
  simp [hr] at hh
  obtain ⟨mask,hmask,hbit⟩ := orMasks_sound _ _ hh
  obtain ⟨c,hc,hm⟩ := List.mem_flatMap.mp hmask
  obtain ⟨job,hjob,hval⟩ := List.mem_map.mp hm
  have hf := List.mem_filter.mp hjob
  have hm' : job.1=m := beq_iff_eq.mp hf.2
  have hcheck := List.all_eq_true.mp hC c hc
  rw [← hval] at hbit
  exact checkCert_sound c hcheck job hf.1 j hj hbit x hX (hm' ▸ hM) bits (hm' ▸ pref) here

end Roots210Matrix59
