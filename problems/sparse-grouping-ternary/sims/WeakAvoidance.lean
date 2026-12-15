import Std

namespace WeakAvoidance

/-- Sum over the half-open interval [h,h+n). -/
def mass (f : Nat -> Nat) (h : Nat) : Nat -> Nat
  | 0 => 0
  | n+1 => mass f h n + f (h+n)

@[simp] theorem mass_zero (f : Nat -> Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat -> Nat) (h n : Nat) :
    mass f h (n+1) = mass f h n + f (h+n) := rfl
@[simp] theorem mass_one (f : Nat -> Nat) (h : Nat) : mass f h 1 = f h := by simp [mass]

theorem mass_append (f : Nat -> Nat) (h a b : Nat) :
    mass f h (a+b) = mass f h a + mass f (h+a) b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.add_succ, mass_succ, ih, mass_succ]
    rw [Nat.add_assoc h a b, Nat.add_assoc]

theorem mass_blocks (f : Nat -> Nat) (h m k : Nat) :
    mass f h (m*k) = mass (fun i => mass f (h+i*k) k) 0 m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.succ_mul, mass_append, ih, mass_succ]
    simp

theorem mass_mono (f g : Nat -> Nat) (h n : Nat)
    (H : forall i : Nat, h <= i -> i < h+n -> f i <= g i) :
    mass f h n <= mass g h n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [mass_succ, mass_succ]
    exact Nat.add_le_add (ih (fun i hi hj => H i hi (by omega))) (H (h+n) (by omega) (by omega))

theorem mass_scale (f : Nat -> Nat) (h n c : Nat) :
    mass (fun i => c * f i) h n = c * mass f h n := by
  induction n with
  | zero => simp
  | succ n ih => rw [mass_succ, mass_succ, ih, Nat.mul_add]

theorem mass_const (h n c : Nat) : mass (fun _ => c) h n = c*n := by
  induction n with
  | zero => simp
  | succ n ih => rw [mass_succ, ih, Nat.mul_succ]

/-- Count the entries reaching p/q of the interval mean, with exact cross multiplication. -/
def heavy (f : Nat -> Nat) (h n p q : Nat) : Nat :=
  mass (fun i => if p * mass f h n <= q*n*f i then 1 else 0) h n

/-- At least p/q of entries reach p/q of the interval mean. -/
def Spread (f : Nat -> Nat) (h n p q : Nat) : Prop :=
  p*n <= q*heavy f h n p q

/-- Number of heavy equal-width blocks of an admissible grouping. -/
def heavyBlocks (f : Nat -> Nat) (h m k p q : Nat) : Nat :=
  mass (fun i => if p * mass f h (m*k) <= q*m*mass f (h+i*k) k then 1 else 0) 0 m

/-- Literal negation of existence of a p/q-sparse m-grouping inside [h,h+n). -/
def Avoid (f : Nat -> Nat) (h n m p q : Nat) : Prop :=
  forall g k : Nat, h <= g -> g+m*k <= h+n -> 0 < k -> p*m < q*heavyBlocks f g m k p q

theorem avoid_sub (f : Nat -> Nat) (h n m p q g l : Nat)
    (H : Avoid f h n m p q) (hl : h <= g) (hr : g+l <= h+n) :
    Avoid f g l m p q := by
  intro a k ha hb hk
  exact H a k (by omega) (by omega) hk

/-- Heavy child and heavy grandchild imply the multiplied threshold in the parent. -/
theorem threshold_mul {p q P Q m k S T a : Nat}
    (h1 : p*S <= q*m*T) (h2 : P*T <= Q*k*a) :
    (p*P)*S <= (q*Q)*(m*k)*a := by
  have t1 := Nat.mul_le_mul_left P h1
  have t2 := Nat.mul_le_mul_left (q*m) h2
  calc
    (p*P)*S = P*(p*S) := by ac_rfl
    _ <= P*(q*m*T) := t1
    _ = (q*m)*(P*T) := by ac_rfl
    _ <= (q*m)*(Q*k*a) := t2
    _ = (q*Q)*(m*k)*a := by ac_rfl

/-- Exact recursive spreading on a length m^d interval. -/
theorem spread_power (f : Nat -> Nat) (m p q : Nat) (hm : 0 < m) (d : Nat) :
    forall h : Nat, Avoid f h (m^d) m p q -> Spread f h (m^d) (p^d) (q^d) := by
  induction d with
  | zero =>
    intro h H
    simp [Spread, heavy]
  | succ d ih =>
    intro h H
    let k := m^d
    let P := p^d
    let Q := q^d
    have hk : 0 < k := Nat.pow_pos hm
    have hn : m^(d+1) = m*k := by simp [k, Nat.pow_succ, Nat.mul_comm]
    have hp : p^(d+1) = p*P := by simp [P, Nat.pow_succ, Nat.mul_comm]
    have hq : q^(d+1) = q*Q := by simp [Q, Nat.pow_succ, Nat.mul_comm]
    rw [hn] at H
    rw [hn, hp, hq]
    unfold Spread heavy
    let g : Nat -> Nat := fun i => if (p*P)*mass f h (m*k) <= (q*Q)*(m*k)*f i then 1 else 0
    change (p*P)*(m*k) <= (q*Q)*mass g h (m*k)
    let b : Nat -> Nat := fun i => if p*mass f h (m*k) <= q*m*mass f (h+i*k) k then 1 else 0
    have hb : p*m <= q*mass b 0 m := Nat.le_of_lt (H h k (by omega) (by omega) hk)
    have cell : forall i : Nat, i < m -> P*k*b i <= Q*mass g (h+i*k) k := by
      intro i hi
      by_cases good : p*mass f h (m*k) <= q*m*mass f (h+i*k) k
      · have hend : h+i*k+k <= h+m*k := by
          have := Nat.mul_le_mul_right k (show i+1 <= m by omega)
          rw [Nat.succ_mul] at this
          omega
        have hs := ih (h+i*k) (avoid_sub f h (m*k) m p q (h+i*k) k H (by omega) hend)
        change P*k <= Q*heavy f (h+i*k) k P Q at hs
        have hmono : heavy f (h+i*k) k P Q <= mass g (h+i*k) k := by
          unfold heavy
          apply mass_mono
          intro j hj hj'
          by_cases hjgood : P*mass f (h+i*k) k <= Q*k*f j
          · have hg := threshold_mul good hjgood
            simp [g, hjgood, hg]
          · simp [hjgood]
        simpa [b, good] using Nat.le_trans hs (Nat.mul_le_mul_left Q hmono)
      · simp [b, good]
    have sumcell := mass_mono (fun i => (P*k)*b i) (fun i => Q*mass g (h+i*k) k) 0 m
      (fun i _ hi => cell i (by omega))
    rw [mass_scale, mass_scale, <- mass_blocks] at sumcell
    have hb' := Nat.mul_le_mul_left (P*k) hb
    have hc' := Nat.mul_le_mul_left q sumcell
    calc
      (p*P)*(m*k) = (P*k)*(p*m) := by ac_rfl
      _ <= (P*k)*(q*mass b 0 m) := hb'
      _ = q*((P*k)*mass b 0 m) := by ac_rfl
      _ <= q*(Q*mass g h (m*k)) := hc'
      _ = (q*Q)*mass g h (m*k) := by ac_rfl

#print axioms spread_power


theorem mass_contained (f : Nat -> Nat) {h n g l : Nat}
    (hl : h <= g) (hr : g+l <= h+n) : mass f g l <= mass f h n := by
  have he : n = (g-h)+l+(h+n-(g+l)) := by omega
  rw [he, mass_append, mass_append]
  have he' : h+(g-h) = g := by omega
  rw [he']
  omega

theorem mass_congr (f g : Nat -> Nat) (h n : Nat)
    (H : forall i : Nat, h <= i -> i < h+n -> f i = g i) :
    mass f h n = mass g h n :=
  Nat.le_antisymm (mass_mono f g h n (fun i hl hr => Nat.le_of_eq (H i hl hr)))
    (mass_mono g f h n (fun i hl hr => Nat.le_of_eq (H i hl hr).symm))

theorem mass_add (f g : Nat -> Nat) (h n : Nat) :
    mass (fun i => f i + g i) h n = mass f h n + mass g h n := by
  induction n with
  | zero => simp
  | succ n ih => rw [mass_succ, ih, mass_succ, mass_succ]; omega

theorem mass_swap (F : Nat -> Nat -> Nat) (h m g n : Nat) :
    mass (fun i => mass (F i) g n) h m = mass (fun j => mass (fun i => F i j) h m) g n := by
  induction m with
  | zero => simp [mass_const]
  | succ m ih =>
    rw [mass_succ, ih]
    have he := mass_add (fun j => mass (fun i => F i j) h m) (F (h+m)) g n
    rw [<- he]
    rfl

def mask (f : Nat -> Nat) (g l i : Nat) : Nat :=
  if g <= i && i < g+l then f i else 0

theorem mask_inside (f : Nat -> Nat) {h n g l : Nat} (hl : g <= h) (hr : h+n <= g+l) :
    mass (mask f g l) h n = mass f h n := by
  apply mass_congr
  intro i hi hj
  have a : g <= i := by omega
  have b : i < g+l := by omega
  simp [mask, a, b]

theorem mask_disjoint (f : Nat -> Nat) {h n g l : Nat} (H : h+n <= g \/ g+l <= h) :
    mass (mask f g l) h n = 0 := by
  calc
    _ = mass (fun _ => 0) h n := by
      apply mass_congr
      intro i hi hj
      by_cases a : g <= i
      · have b : ¬ i < g+l := by omega
        simp [mask, a, b]
      · simp [mask, a]
    _ = 0 := by simp [mass_const]

theorem mass_mask_full (f : Nat -> Nat) {h n g l : Nat} (hl : h <= g) (hr : g+l <= h+n) :
    mass (mask f g l) h n = mass f g l := by
  have he : n = (g-h)+l+(h+n-(g+l)) := by omega
  rw [he, mass_append, mass_append]
  have he' : h+(g-h) = g := by omega
  rw [he']
  rw [mask_disjoint f (Or.inl (by omega)), mask_inside f (by omega) (by omega), mask_disjoint f (Or.inr (by omega))]
  simp

theorem mass_mask_le (f : Nat -> Nat) (h n g l : Nat) :
    mass (mask f g l) h n <= mass f g l := by
  let N := h+n+g+l
  have a : mass (mask f g l) h n <= mass (mask f g l) 0 N := mass_contained _ (by omega) (by dsimp [N]; omega)
  rw [mass_mask_full f (h:=0) (n:=N) (g:=g) (l:=l) (by omega) (by dsimp [N]; omega)] at a
  exact a

theorem mass_indicator_eq (g n i : Nat) (hi : g <= i) (hj : i < g+n) :
    mass (fun j => if j = i then 1 else 0) g n = 1 := by
  have h := mass_mask_full (fun _ => 1) (h:=g) (n:=n) (g:=i) (l:=1) hi (by omega)
  rw [mass_const] at h
  have eq : mass (fun j => if j = i then 1 else 0) g n = mass (mask (fun _ => 1) i 1) g n := by
    apply mass_congr
    intro j _ _
    by_cases c : j = i
    · subst j; simp [mask]
    · by_cases d : i <= j
      · have e : ¬ j < i+1 := by omega
        simp [mask, c, d, e]
      · simp [mask, c, d]
  omega



/-- Windows of length P containing consecutive batches of t blocks of size k.
    Last windows are shifted left, if needed, to stay inside the group. -/
def start (g M P s j : Nat) : Nat := g + min (j*s) (M-P)

theorem window_contained (g M P s j : Nat) (hPM : P <= M) :
    g <= start g M P s j ∧ start g M P s j + P <= g+M := by
  have := Nat.min_le_right (j*s) (M-P)
  unfold start
  omega

theorem batch_contained (g m k P t i : Nat) (_hk : 0 < k) (ht : 0 < t)
    (hPM : P <= m*k) (hs : t*k <= P) (hi : i < m) :
    start g (m*k) P (t*k) (i/t) <= g+i*k ∧
    g+i*k+k <= start g (m*k) P (t*k) (i/t)+P := by
  have a := Nat.div_mul_le_self i t
  have b := Nat.mul_le_mul_right k a
  rw [Nat.mul_assoc] at b
  have c := Nat.lt_mul_div_succ i ht
  rw [Nat.mul_comm t (i/t+1)] at c
  have d := Nat.mul_le_mul_right k (show i+1 <= (i/t+1)*t by omega)
  have de : (i+1)*k = i*k+k := Nat.succ_mul i k
  have df : ((i/t+1)*t)*k = (i/t)*(t*k)+t*k := by rw [Nat.succ_mul, Nat.add_mul, Nat.mul_assoc]
  rw [de, df] at d
  have e := Nat.mul_le_mul_right k (show i+1 <= m by omega)
  rw [de] at e
  unfold start
  rw [Nat.min_def]
  split <;> omega

/-- A batch count, including the possibly shorter last batch. -/
def batches (m t : Nat) : Nat := (m-1)/t+1

theorem batches_bounds (m t : Nat) (hm : 0 < m) (ht : 0 < t) (htm : t <= m) :
    0 < batches m t ∧ m <= batches m t*t ∧ batches m t*t <= 2*m ∧
    (batches m t-1)*t < m := by
  let z := (m-1)/t
  have a : z*t <= m-1 := Nat.div_mul_le_self (m-1) t
  have b : m-1 < (z+1)*t := by
    have hb := Nat.lt_mul_div_succ (m-1) ht
    simpa [z,Nat.mul_comm] using hb
  change 0 < z+1 ∧ m <= (z+1)*t ∧ (z+1)*t <= 2*m ∧ (z+1-1)*t < m
  refine ⟨Nat.succ_pos z, ?_, ?_, ?_⟩
  · omega
  · rw [Nat.succ_mul]; omega
  · simp only [Nat.add_sub_cancel]; omega

theorem batch_index (m t i : Nat) (_ht : 0 < t) (hi : i < m) : i/t < batches m t := by
  have a := Nat.div_le_div_right (c:=t) (show i <= m-1 by omega)
  unfold batches
  omega

/-- A point in a window can be in at most four of these batch windows. -/
theorem window_overlap (M P s L x : Nat) (hs : 0 < s) (hPM : P <= M)
    (hPs : P < 2*s) (hL : (L-1)*s < M) (hLp : 0 < L) (_hx : x < M) :
    mass (fun j => if min (j*s) (M-P) <= x ∧ x < min (j*s) (M-P)+P then 1 else 0) 0 L <= 4 := by
  let b := (M-P)/s
  let R := fun j => if j*s <= M-P ∧ j*s <= x ∧ x < j*s+P then 1 else 0
  let C := fun j => if M-P < j*s then 1 else 0
  have hpoint : forall j : Nat, j < L ->
      (if min (j*s) (M-P) <= x ∧ x < min (j*s) (M-P)+P then 1 else 0) <= R j+C j := by
    intro j hj
    by_cases h : j*s <= M-P
    · simp [R,C,Nat.min_eq_left h,h, Nat.not_lt_of_ge h]
    · have h' : M-P < j*s := by omega
      simp [C,h']
      split <;> omega
  have hR : mass R 0 L <= 2 := by
    -- start indices lie among the last two grid points not above x.
    let z := x/s
    have hbound : forall j : Nat, j < L -> R j <= mask (fun _ => 1) (z-1) (min 2 (z+1)) j := by
      intro j hj
      unfold R
      split
      next h =>
        have hle : j <= z := (Nat.le_div_iff_mul_le hs).2 h.2.1
        have hz : z*s <= x := Nat.div_mul_le_self x s
        have hlow : z-1 <= j := by
          apply Nat.le_of_not_gt
          intro hn
          have hh : j+2 <= z := by omega
          have hmul := Nat.mul_le_mul_right s hh
          rw [Nat.add_mul] at hmul
          omega
        have hb : j < z-1+min 2 (z+1) := by omega
        simp [mask,hlow,hb]
      next h => exact Nat.zero_le _
    have hr := mass_mono R (mask (fun _ => 1) (z-1) (min 2 (z+1))) 0 L (fun j _ hj => hbound j (by omega))
    have hb := mass_mask_le (fun _ => 1) 0 L (z-1) (min 2 (z+1))
    rw [mass_const] at hb
    omega
  have hC : mass C 0 L <= 2 := by
    have hbound : forall j : Nat, j < L -> C j <= mask (fun _ => 1) (b+1) 2 j := by
      intro j hj
      unfold C
      split
      next h =>
        have hb : b+1 <= j := by
          apply Nat.le_of_not_gt
          intro hn
          have hh : j <= b := by omega
          have hmul := Nat.mul_le_mul_right s hh
          have hb' : b*s <= M-P := Nat.div_mul_le_self (M-P) s
          omega
        have hjM : j*s < M := Nat.lt_of_le_of_lt (Nat.mul_le_mul_right s (show j <= L-1 by omega)) hL
        have hb' : M-P < (b+1)*s := by
          have := Nat.lt_mul_div_succ (M-P) hs
          simpa [b,Nat.mul_comm] using this
        have hjb : j < b+1+2 := by
          apply Nat.lt_of_not_ge
          intro hn
          have hmul := Nat.mul_le_mul_right s (show b+1+2 <= j by omega)
          rw [Nat.add_mul] at hmul
          omega
        simp [mask,hb,hjb]
      next h => exact Nat.zero_le _
    have hc := mass_mono C (mask (fun _ => 1) (b+1) 2) 0 L (fun j _ hj => hbound j (by omega))
    have hb := mass_mask_le (fun _ => 1) 0 L (b+1) 2
    rw [mass_const] at hb
    omega
  have h := mass_mono _ _ 0 L (fun j _ hj => hpoint j (by omega))
  rw [mass_add] at h
  omega


/-- Sum of the masses of all batch windows is at most four times the group mass. -/
theorem window_mass_bound (f : Nat -> Nat) (g M P s L : Nat) (hs : 0 < s) (hPM : P <= M)
    (hPs : P < 2*s) (hL : (L-1)*s < M) (hLp : 0 < L) :
    mass (fun j => mass f (start g M P s j) P) 0 L <= 4*mass f g M := by
  let w := start g M P s
  let F := fun j x => mask f (w j) P x
  have h1 : mass (fun j => mass f (w j) P) 0 L = mass (fun j => mass (F j) g M) 0 L := by
    apply mass_congr
    intro j _ _
    have h := window_contained g M P s j hPM
    exact (mass_mask_full f h.1 h.2).symm
  rw [h1, mass_swap]
  have h2 : forall x : Nat, g <= x -> x < g+M -> mass (fun j => F j x) 0 L <= 4*f x := by
    intro x hxl hxr
    let b := fun j => if min (j*s) (M-P) <= x-g ∧ x-g < min (j*s) (M-P)+P then 1 else 0
    have hb := window_overlap M P s L (x-g) hs hPM hPs hL hLp (by omega)
    have he : mass (fun j => F j x) 0 L = f x*mass b 0 L := by
      rw [<- mass_scale]
      apply mass_congr
      intro j _ _
      have hA : w j <= x ↔ min (j*s) (M-P) <= x-g := by dsimp [w,start]; omega
      have hB : x < w j+P ↔ x-g < min (j*s) (M-P)+P := by dsimp [w,start]; omega
      by_cases h : w j <= x ∧ x < w j+P
      · have hb' : min (j*s) (M-P) <= x-g ∧ x-g < min (j*s) (M-P)+P := ⟨hA.1 h.1,hB.1 h.2⟩
        simp [F,mask,h.1,h.2,b,hb']
      · have hb' : ¬(min (j*s) (M-P) <= x-g ∧ x-g < min (j*s) (M-P)+P) := by
          intro hh; exact h ⟨hA.2 hh.1,hB.2 hh.2⟩
        by_cases h' : w j <= x
        · have h'' : ¬ x < w j+P := fun hh => h ⟨h',hh⟩
          simp [F,mask,h',h'',b,hb']
        · simp [F,mask,h',b,hb']
    rw [he, Nat.mul_comm 4]
    exact Nat.mul_le_mul_left _ hb
  have h := mass_mono _ (fun x => 4*f x) g M h2
  rw [mass_scale] at h
  exact h

/-- Counting heavy blocks by batch. -/
def batchCount (B : Nat -> Nat) (m t j : Nat) : Nat :=
    mass (fun i => if i/t = j then B i else 0) 0 m

theorem batch_count_sum (B : Nat -> Nat) (m t : Nat) (ht : 0 < t) :
    mass (batchCount B m t) 0 (batches m t) = mass B 0 m := by
  unfold batchCount
  rw [mass_swap]
  apply mass_congr
  intro i _ hi
  have h := batch_index m t i ht (by omega)
  have e : mass (fun j => if i/t = j then B i else 0) 0 (batches m t) = B i * mass (fun j => if j = i/t then 1 else 0) 0 (batches m t) := by
    rw [<- mass_scale]
    apply mass_congr
    intro j _ _
    by_cases hj : j = i/t
    · simp [hj]
    · have h' : ¬ i/t = j := Ne.symm hj
      simp [hj,h']
  rw [e,mass_indicator_eq 0 (batches m t) (i/t) (Nat.zero_le _) (by simpa using h)]
  simp

theorem batch_count_bound (B : Nat -> Nat) (m t j : Nat) (ht : 0 < t)
    (hB : forall i : Nat, i < m -> B i <= 1) : batchCount B m t j <= t := by
  unfold batchCount
  have h : mass (fun i => if i/t = j then B i else 0) 0 m <= mass (mask (fun _ => 1) (j*t) t) 0 m := by
    apply mass_mono
    intro i _ hi
    by_cases he : i/t = j
    · have he' := (Nat.div_eq_iff ht).1 he
      have hl : j*t <= i := he'.1
      have hr : i < j*t+t := by omega
      simpa [he,mask,hl,hr] using hB i (by omega)
    · simp [he]
  have h' := mass_mask_le (fun _ => 1) 0 m (j*t) t
  rw [mass_const] at h'
  omega

/-- A heavy block contributes its entire mass to its containing batch window. -/
theorem batch_weight (f : Nat -> Nat) (g m k P t p q j : Nat) (hk : 0 < k) (ht : 0 < t)
    (hPM : P <= m*k) (hs : t*k <= P) :
    p*mass f g (m*k)*batchCount (fun i => if p*mass f g (m*k) <= q*m*mass f (g+i*k) k then 1 else 0) m t j
    <= q*m*mass f (start g (m*k) P (t*k) j) P := by
  let w := start g (m*k) P (t*k) j
  let B := fun i => if p*mass f g (m*k) <= q*m*mass f (g+i*k) k then 1 else 0
  let c := fun i => if i/t = j then B i else 0
  change (p*mass f g (m*k))*mass c 0 m <= (q*m)*mass f w P
  have h : forall i : Nat, i < m -> (p*mass f g (m*k))*c i <= (q*m)*mass (mask f w P) (g+i*k) k := by
    intro i hi
    by_cases he : i/t = j
    · by_cases hb : p*mass f g (m*k) <= q*m*mass f (g+i*k) k
      · have hc := batch_contained g m k P t i hk ht hPM hs hi
        rw [he] at hc
        have he' := mask_inside f (h:=g+i*k) (n:=k) (g:=w) (l:=P) hc.1 hc.2
        simp [c,B,he,hb,he']
      · simp [c,B,he,hb]
    · simp [c,he]
  have H := mass_mono _ _ 0 m (fun i _ hi => h i (by omega))
  rw [mass_scale, mass_scale, <-mass_blocks] at H
  have hw := window_contained g (m*k) P (t*k) j hPM
  rw [mass_mask_full f hw.1 hw.2] at H
  exact H



/-- At least half the total mass lies in one of the first/last M entries. -/
theorem large_group (f : Nat -> Nat) (h n M : Nat) (hM : M <= n) (hn : n <= 2*M) :
    ∃ g, h <= g ∧ g+M <= h+n ∧ mass f h n <= 2*mass f g M := by
  have he : n = M+(n-M) := by omega
  have hsplit : mass f h n = mass f h M+mass f (h+M) (n-M) := by
    calc
      mass f h n = mass f h (M+(n-M)) := congrArg (mass f h) he
      _ = _ := mass_append _ _ _ _
  have hsuf : mass f (h+M) (n-M) <= mass f (h+(n-M)) M := mass_contained f (by omega) (by omega)
  by_cases hc : mass f (h+(n-M)) M <= mass f h M
  · exact ⟨h,by omega,by omega,by omega⟩
  · exact ⟨h+(n-M),by omega,by omega,by omega⟩

def rich (C : Nat -> Nat) (m L p q j : Nat) : Nat :=
    if p*m <= 2*q*L*C j then 1 else 0

/-- Batches with at least half the required average heavy-block count. -/
theorem rich_count (C : Nat -> Nat) (m L p q t : Nat) (hL : 0 < L)
    (hc : p*m < q*mass C 0 L) (hcap : forall j : Nat, j < L -> C j <= t) :
    p*m < 2*q*t*mass (rich C m L p q) 0 L := by
  let R := rich C m L p q
  let A := fun j => if p*m <= 2*q*L*C j then C j else 0
  let B := fun j => if p*m <= 2*q*L*C j then 0 else C j
  have hsplit : mass C 0 L = mass A 0 L + mass B 0 L := by
    rw [<-mass_add]
    apply mass_congr
    intro j _ _
    by_cases h : p*m <= 2*q*L*C j <;> simp [A,B,h]
  have hbad : 2*q*mass B 0 L <= p*m := by
    have hb : (2*q*L)*mass B 0 L <= p*m*L := by
      rw [<-mass_scale, <-mass_const 0 L (p*m)]
      apply mass_mono
      intro j _ _
      by_cases h : p*m <= 2*q*L*C j
      · simp [B,h]
      · simpa [B,h] using Nat.le_of_lt (Nat.lt_of_not_ge h)
    have hb' : (2*q*mass B 0 L)*L <= (p*m)*L := by
      calc
        _ = (2*q*L)*mass B 0 L := by ac_rfl
        _ <= _ := hb
    exact Nat.le_of_mul_le_mul_right hb' hL
  have hgood : mass A 0 L <= t*mass R 0 L := by
    rw [<-mass_scale]
    apply mass_mono
    intro j _ hj
    by_cases h : p*m <= 2*q*L*C j
    · simpa [A,R,rich,h] using hcap j (by omega)
    · simp [A,R,rich,h]
  have h1 := Nat.mul_le_mul_left (2*q) hgood
  have h2 : p*m < 2*q*mass A 0 L := by
    rw [hsplit,Nat.mul_add] at hc
    have H : 2*(p*m) < 2*(q*mass A 0 L+q*mass B 0 L) := Nat.mul_lt_mul_of_pos_left hc (by decide)
    rw [Nat.mul_add] at H
    have hb : 2*(q*mass B 0 L) <= p*m := by simpa only [Nat.mul_assoc] using hbad
    have ha : p*m < 2*(q*mass A 0 L) := by omega
    simpa only [Nat.mul_assoc] using ha
  rw [<-Nat.mul_assoc] at h1
  exact Nat.lt_of_lt_of_le h2 h1

/-- The arithmetic of a rich window: the global threshold transfers to it. -/
theorem rich_density {p q m L C S G W P n : Nat} (hm : 0 < m)
    (hr : p*m <= 2*q*L*C) (hw : p*G*C <= q*m*W)
    (hS : S <= 2*G) (hL : L*P <= 4*n) :
    p^2*P*S <= 16*q^2*n*W := by
  have a : (p^2*m)*G <= (2*q^2*L*m)*W := by
    calc
      _ = (p*G)*(p*m) := by rw [Nat.pow_succ, Nat.pow_one]; ac_rfl
      _ <= (p*G)*(2*q*L*C) := Nat.mul_le_mul_left _ hr
      _ = (2*q*L)*(p*G*C) := by ac_rfl
      _ <= (2*q*L)*(q*m*W) := Nat.mul_le_mul_left _ hw
      _ = _ := by rw [Nat.pow_succ,Nat.pow_one]; ac_rfl
  have a' : (p^2*G)*m <= ((2*q^2*L)*W)*m := by
    calc
      _ = (p^2*m)*G := by ac_rfl
      _ <= _ := a
      _ = _ := by ac_rfl
  have b := Nat.le_of_mul_le_mul_right a' hm
  calc
    p^2*P*S <= p^2*P*(2*G) := Nat.mul_le_mul_left _ hS
    _ = (2*P)*(p^2*G) := by ac_rfl
    _ <= (2*P)*((2*q^2*L)*W) := Nat.mul_le_mul_left _ b
    _ = (4*q^2*W)*(L*P) := by
      rw [show (4:Nat)=2*2 by decide]; ac_rfl
    _ <= (4*q^2*W)*(4*n) := Nat.mul_le_mul_left _ hL
    _ = _ := by rw [show (16:Nat)=4*4 by decide]; ac_rfl

/-- Transfer a local heavy threshold using the density lower bound. -/
theorem density_transfer {p q P S W n a U V : Nat} (hP : 0 < P)
    (hd : p^2*P*S <= 16*q^2*n*W) (ha : U*W <= V*P*a) :
    (p^2*U)*S <= (16*q^2*V)*n*a := by
  have h : ((p^2*U)*S)*P <= ((16*q^2*V)*n*a)*P := by
    calc
      _ = U*(p^2*P*S) := by ac_rfl
      _ <= U*(16*q^2*n*W) := Nat.mul_le_mul_left _ hd
      _ = (16*q^2*n)*(U*W) := by ac_rfl
      _ <= (16*q^2*n)*(V*P*a) := Nat.mul_le_mul_left _ ha
      _ = _ := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h hP



/-- Main theorem: arbitrary-length no-sparse-grouping spreading.
    Here d is the unique integer with m^d <= n < m^(d+1), for n >= m >= 2.
    The bound holds even for nonnegative integer weights. -/
theorem spread_general (f : Nat -> Nat) (h n m p q d : Nat)
    (hm : 2 <= m) (hpq : p <= q) (hd : 0 < d)
    (hlo : m^d <= n) (hhi : n < m*m^d)
    (H : Avoid f h n m p q) : Spread f h n (p^(d+2)) (16*q^(d+2)) := by
  let P := m^d
  let k := n/m
  let M := m*k
  have hP : 0 < P := Nat.pow_pos (by omega)
  have he : P = m*m^(d-1) := by
    have e : d = d-1+1 := by omega
    calc
      P = m^(d-1+1) := by dsimp [P]; rw [<-e]
      _ = _ := by rw [Nat.pow_succ,Nat.mul_comm]
  have hPm : m <= P := by
    rw [he]
    have hp : 0 < m^(d-1) := Nat.pow_pos (by omega)
    have := Nat.mul_le_mul_left m (show 1 <= m^(d-1) by omega)
    simpa using this
  have hn : m <= n := Nat.le_trans hPm hlo
  have hk : 0 < k := by
    have := (Nat.le_div_iff_mul_le (show 0<m by omega)).2 (show 1*m <= n by omega)
    change 1 <= k at this
    omega
  have hPM : P <= M := by
    have a : m^(d-1) <= k := (Nat.le_div_iff_mul_le (show 0<m by omega)).2 (by rw [Nat.mul_comm,<-he]; exact hlo)
    rw [he]
    exact Nat.mul_le_mul_left m a
  have hkP : k <= P := by
    have a : k < P := (Nat.div_lt_iff_lt_mul (show 0<m by omega)).2 (by rw [Nat.mul_comm]; exact hhi)
    omega
  have hMn : M <= n := by
    have := Nat.div_mul_le_self n m
    simpa [M,k,Nat.mul_comm] using this
  have h2M : n <= 2*M := by
    have a : n < M+m := by
      have := Nat.lt_mul_div_succ n (show 0<m by omega)
      simpa [M,k,Nat.mul_add] using this
    omega
  obtain ⟨g,hg,hgend,hG⟩ := large_group f h n M hMn h2M
  let t := P/k
  let s := t*k
  let L := batches m t
  have ht : 0 < t := by
    have := (Nat.le_div_iff_mul_le hk).2 (show 1*k <= P by omega)
    change 1 <= t at this
    omega
  have htm : t <= m := by
    have a := Nat.div_le_div_right (c:=k) hPM
    simpa [t,M,Nat.mul_div_cancel _ hk] using a
  have hs : 0 < s := Nat.mul_pos ht hk
  have hsP : s <= P := Nat.div_mul_le_self P k
  have hPs : P < 2*s := by
    have a : P < s+k := by
      have := Nat.lt_mul_div_succ P hk
      simpa [s,t,Nat.mul_add,Nat.mul_comm,Nat.add_mul] using this
    have b : k <= s := by
      have := Nat.mul_le_mul_right k (show 1<=t by omega)
      simpa [s] using this
    omega
  have hB := batches_bounds m t (by omega) ht htm
  change 0<L ∧ m<=L*t ∧ L*t<=2*m ∧ (L-1)*t<m at hB
  have hL : (L-1)*s < M := by
    have := Nat.mul_lt_mul_of_pos_right hB.2.2.2 hk
    simpa [s,M,Nat.mul_assoc] using this
  have hLP : L*P <= 4*n := by
    calc
      L*P <= L*(2*s) := Nat.mul_le_mul_left _ (Nat.le_of_lt hPs)
      _ = 2*((L*t)*k) := by dsimp [s]; ac_rfl
      _ <= 2*((2*m)*k) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hB.2.2.1)
      _ = 4*M := by dsimp [M]; rw [show (4:Nat)=2*2 by decide]; ac_rfl
      _ <= 4*n := Nat.mul_le_mul_left _ hMn
  let B := fun i => if p*mass f g M <= q*m*mass f (g+i*k) k then 1 else 0
  let C := batchCount B m t
  let R := rich C m L p q
  let w := start g M P s
  let U := p^d
  let V := q^d
  have hC : p*m < q*mass C 0 L := by
    rw [show mass C 0 L = mass B 0 m from batch_count_sum B m t ht]
    exact H g k hg hgend hk
  have hcap : forall j : Nat, j<L -> C j<=t := by
    intro j _
    apply batch_count_bound B m t j ht
    intro i _; unfold B; split <;> omega
  have hR := rich_count C m L p q t hB.1 hC hcap
  have hRN : p*n < 4*q*P*mass R 0 L := by
    have h1 := Nat.mul_lt_mul_of_pos_right hR hk
    have h2 : p*M < 2*q*s*mass R 0 L := by
      calc
        _ = (p*m)*k := by dsimp [M]; ac_rfl
        _ < (2*q*t*mass R 0 L)*k := h1
        _ = _ := by dsimp [s]; ac_rfl
    have h3 : p*M < 2*q*P*mass R 0 L :=
      Nat.lt_of_lt_of_le h2 (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hsP))
    calc
      p*n <= p*(2*M) := Nat.mul_le_mul_left _ h2M
      _ = 2*(p*M) := by ac_rfl
      _ < 2*(2*q*P*mass R 0 L) := Nat.mul_lt_mul_of_pos_left h3 (by decide)
      _ = _ := by rw [show (4:Nat)=2*2 by decide]; ac_rfl
  let F := fun x => if (p^2*U)*mass f h n <= (16*q^2*V)*n*f x then 1 else 0
  have local_bound : forall j : Nat, j<L -> U*P*R j <= V*mass F (w j) P := by
    intro j hj
    by_cases hgood : p*m <= 2*q*L*C j
    · have hW := window_contained g M P s j hPM
      have hWl : h<=w j := by dsimp [w]; omega
      have hWr : w j+P<=h+n := by dsimp [w]; omega
      have hweight : p*mass f g M*C j <= q*m*mass f (w j) P :=
        batch_weight f g m k P t p q j hk ht hPM hsP
      have dens : p^2*P*mass f h n <= 16*q^2*n*mass f (w j) P := rich_density (by omega) hgood hweight hG hLP
      have hlocal := spread_power f m p q (by omega) d (w j) (avoid_sub f h n m p q (w j) P H hWl hWr)
      change U*P <= V*heavy f (w j) P U V at hlocal
      have hmono : heavy f (w j) P U V <= mass F (w j) P := by
        unfold heavy
        apply mass_mono
        intro x _ _
        by_cases hx : U*mass f (w j) P <= V*P*f x
        · have hd := density_transfer hP dens hx
          simp [F,hx,hd]
        · simp [hx]
      simpa [R,rich,hgood] using Nat.le_trans hlocal (Nat.mul_le_mul_left V hmono)
    · simp [R,rich,hgood]
  have hsum := mass_mono (fun j => (U*P)*R j) (fun j => V*mass F (w j) P) 0 L (fun j _ hj => local_bound j (by omega))
  rw [mass_scale,mass_scale] at hsum
  have hwm : mass (fun j => mass F (w j) P) 0 L <= 4*mass F g M :=
    window_mass_bound F g M P s L hs hPM hPs hL hB.1
  have hgF : mass F g M <= mass F h n := mass_contained F hg hgend
  have hc : U*P*mass R 0 L <= 4*V*mass F h n := by
    calc
      _ <= V*mass (fun j => mass F (w j) P) 0 L := hsum
      _ <= V*(4*mass F g M) := Nat.mul_le_mul_left _ hwm
      _ <= V*(4*mass F h n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left 4 hgF)
      _ = _ := by ac_rfl
  have hfin : (p^2*U)*n <= (16*q^2*V)*mass F h n := by
    calc
      _ = p*U*(p*n) := by rw [Nat.pow_succ,Nat.pow_one]; ac_rfl
      _ <= p*U*(4*q*P*mass R 0 L) := Nat.mul_le_mul_left _ (Nat.le_of_lt hRN)
      _ = (4*p*q)*(U*P*mass R 0 L) := by ac_rfl
      _ <= (4*p*q)*(4*V*mass F h n) := Nat.mul_le_mul_left _ hc
      _ = (16*p*q*V)*mass F h n := by rw [show (16:Nat)=4*4 by decide]; ac_rfl
      _ <= _ := by
        rw [Nat.pow_succ,Nat.pow_one]
        rw [<-Nat.mul_assoc 16 q q]
        exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right q (Nat.mul_le_mul_left 16 hpq)))
  have heU : p^(d+2) = p^2*U := by rw [Nat.pow_add,Nat.mul_comm]
  have heV : 16*q^(d+2) = 16*q^2*V := by rw [Nat.pow_add,Nat.mul_comm (q^d),Nat.mul_assoc]
  rw [heU,heV]
  exact hfin

#print axioms spread_general



/-- Literal sparse condition, with weak inequalities as in MO 506593. -/
def Sparse (f : Nat -> Nat) (h n p q : Nat) : Prop := q*heavy f h n p q <= p*n

theorem heavy_monotone (f : Nat -> Nat) (h n a b p q : Nat)
    (_hb : 0 < b) (hq : 0 < q) (H : a*q <= p*b) :
    heavy f h n p q <= heavy f h n a b := by
  unfold heavy
  apply mass_mono
  intro i _ _
  by_cases hi : p*mass f h n <= q*n*f i
  · have hc : (a*mass f h n)*q <= (b*n*f i)*q := by
      calc
        _ = (a*q)*mass f h n := by ac_rfl
        _ <= (p*b)*mass f h n := Nat.mul_le_mul_right _ H
        _ = b*(p*mass f h n) := by ac_rfl
        _ <= b*(q*n*f i) := Nat.mul_le_mul_left _ hi
        _ = _ := by ac_rfl
    have hj := Nat.le_of_mul_le_mul_right hc hq
    simp [hi,hj]
  · simp [hi]

/-- If a/b is strictly below a spreading threshold p/q, then the sequence is
    not a/b-sparse. This uses the same heavy-entry convention on both sides. -/
theorem spread_excludes_sparse (f : Nat -> Nat) (h n a b p q : Nat)
    (hn : 0 < n) (hb : 0 < b) (hq : 0 < q) (H : a*q < p*b)
    (hs : Spread f h n p q) : ¬ Sparse f h n a b := by
  intro hc
  have hm := heavy_monotone f h n a b p q hb hq (Nat.le_of_lt H)
  unfold Spread at hs
  unfold Sparse at hc
  have h1 : (p*b)*n <= (a*q)*n := by
    calc
      _ = b*(p*n) := by ac_rfl
      _ <= b*(q*heavy f h n p q) := Nat.mul_le_mul_left _ hs
      _ <= b*(q*heavy f h n a b) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hm)
      _ = q*(b*heavy f h n a b) := by ac_rfl
      _ <= q*(a*n) := Nat.mul_le_mul_left _ hc
      _ = _ := by ac_rfl
  have h2 := Nat.mul_lt_mul_of_pos_right H hn
  omega

/-- Exact rational-threshold formulation of the quantitative lower bound. -/
theorem lower_bound (f : Nat -> Nat) (h n m p q d a b : Nat)
    (hm : 2 <= m) (hp : 0 < p) (hpq : p <= q) (hd : 0 < d)
    (hlo : m^d <= n) (hhi : n < m*m^d) (hb : 0 < b)
    (ha : a*(16*q^(d+2)) < b*p^(d+2))
    (H : Sparse f h n a b) : ¬ Avoid f h n m p q := by
  intro av
  have S := spread_general f h n m p q d hm hpq hd hlo hhi av
  have hn : 0 < n := Nat.lt_of_lt_of_le (Nat.pow_pos (by omega)) hlo
  have hq : 0 < 16*q^(d+2) := Nat.mul_pos (by decide) (Nat.pow_pos (by omega))
  have he : a*(16*q^(d+2)) < p^(d+2)*b := by simpa [Nat.mul_comm] using ha
  exact spread_excludes_sparse f h n a b (p^(d+2)) (16*q^(d+2)) hn hb hq he S H

#print axioms lower_bound

end WeakAvoidance
