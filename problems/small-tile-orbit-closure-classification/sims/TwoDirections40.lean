import Std

namespace TwoDirections40

/-- Constancy on all integers follows from constancy on adjacent integers. -/
theorem int_step_constant {α : Type} (f : Int → α)
    (h : ∀ i, f (i+1) = f i) (i : Int) : f i = f 0 := by
  have hp : ∀ n : Nat, f (Int.ofNat n) = f 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have hn : (Int.ofNat (n+1)) = Int.ofNat n + 1 := by rfl
      rw [hn, h, ih]
  have hm : ∀ n : Nat, f (-(Int.ofNat n)) = f 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have hn : -(Int.ofNat (n+1)) + 1 = -(Int.ofNat n) := by
        rw [show Int.ofNat (n+1) = Int.ofNat n + 1 by rfl]
        omega
      have hs := h (-(Int.ofNat (n+1)))
      rw [hn, ih] at hs
      exact hs.symm
  cases i with
  | ofNat n => exact hp n
  | negSucc n =>
    have he : Int.negSucc n = -(Int.ofNat (n+1)) := by rfl
    rw [he]
    exact hm (n+1)

/-- A vanishing mixed unit difference gives the full rectangle identity,
    including arbitrary negative coordinates. -/
theorem mixed_rectangle (f : Int → Int → Int)
    (h : ∀ i j, f (i+1) (j+1) + f i j = f (i+1) j + f i (j+1)) :
    ∀ i j, f i j + f 0 0 = f i 0 + f 0 j := by
  have hd : ∀ i j, f i (j+1) - f i j = f 0 (j+1) - f 0 j := by
    intro i j
    apply int_step_constant (fun t => f t (j+1) - f t j) _ i
    intro t
    have he := h t j
    omega
  intro i j
  have he : f i j - f 0 j = f i 0 - f 0 0 := by
    apply int_step_constant (fun t => f i t - f 0 t) _ j
    intro t
    have ht := hd i t
    omega
  omega

/-- Binary-valued rank-one additive separation is necessarily in one axis. -/
theorem binary_rectangle_axis (f : Int → Int → Int)
    (hb : ∀ i j, 0 ≤ f i j ∧ f i j ≤ 1)
    (hr : ∀ i j, f i j + f 0 0 = f i 0 + f 0 j) :
    (∀ i j, f i j = f i 0) ∨ (∀ i j, f i j = f 0 j) := by
  classical
  by_cases h : ∀ j, f 0 j = f 0 0
  · left
    intro i j
    have ht := hr i j
    have hj := h j
    omega
  · right
    obtain ⟨j, hj⟩ := Classical.not_forall.mp h
    have hi : ∀ i, f i 0 = f 0 0 := by
      intro i
      have h1 := hb i j
      have h2 := hb i 0
      have h3 := hb 0 j
      have h4 := hb 0 0
      have he := hr i j
      omega
    intro i t
    have he := hr i t
    have hi' := hi i
    omega

/-- The actual mixed-difference premise suffices for binary axis separation. -/
theorem binary_mixed_axis (f : Int → Int → Int)
    (hb : ∀ i j, 0 ≤ f i j ∧ f i j ≤ 1)
    (hm : ∀ i j, f (i+1) (j+1) + f i j = f (i+1) j + f i (j+1)) :
    (∀ i j, f i j = f i 0) ∨ (∀ i j, f i j = f 0 j) :=
  binary_rectangle_axis f hb (mixed_rectangle f hm)

/-- Integer bounded sequences have no nonzero constant first difference. -/
def Bounded (f : Int → Int) : Prop :=
  ∃ B : Int, 0 ≤ B ∧ ∀ i, -B ≤ f i ∧ f i ≤ B

def delta (f : Int → Int) (i : Int) : Int := f (i+1) - f i

def powDelta : Nat → (Int → Int) → Int → Int
  | 0, f => f
  | n+1, f => powDelta n (delta f)

theorem bounded_delta {f : Int → Int} (hb : Bounded f) : Bounded (delta f) := by
  obtain ⟨B,hB,hr⟩ := hb
  refine ⟨2*B, by omega, ?_⟩
  intro i
  have h1 := hr i
  have h2 := hr (i+1)
  unfold delta
  omega

theorem bounded_const_delta {f : Int → Int} (hb : Bounded f)
    (hd : ∀ i, delta f i = delta f 0) : ∀ i, delta f i = 0 := by
  obtain ⟨B,hB,hr⟩ := hb
  have hc : delta f 0 = 0 := by
    apply Classical.byContradiction
    intro hn
    have hpos : 1 ≤ delta f 0 ∨ delta f 0 ≤ -1 := by omega
    rcases hpos with hpos | hneg
    · have hinc : ∀ n : Nat, f 0 + (n : Int) ≤ f (n : Int) := by
        intro n
        induction n with
        | zero => simp
        | succ n ih =>
          have he := hd (n : Int)
          change f ((n : Int)+1)-f (n : Int) = delta f 0 at he
          rw [Int.natCast_succ]
          omega
      have h1 := hinc (2*B+1).toNat
      have h2 := hr ((2*B+1).toNat : Int)
      have h0 := hr 0
      have hN : ((2*B+1).toNat : Int) = 2*B+1 := Int.toNat_of_nonneg (by omega)
      omega
    · have hdec : ∀ n : Nat, f (n : Int) ≤ f 0 - (n : Int) := by
        intro n
        induction n with
        | zero => simp
        | succ n ih =>
          have he := hd (n : Int)
          change f ((n : Int)+1)-f (n : Int) = delta f 0 at he
          rw [Int.natCast_succ]
          omega
      have h1 := hdec (2*B+1).toNat
      have h2 := hr ((2*B+1).toNat : Int)
      have h0 := hr 0
      have hN : ((2*B+1).toNat : Int) = 2*B+1 := Int.toNat_of_nonneg (by omega)
      omega
  intro i
  rw [hd, hc]

/-- Any positive vanishing difference power of a bounded integer sequence
    reduces to its first difference. -/
theorem bounded_remove_powers (n : Nat) (f : Int → Int) (hb : Bounded f)
    (h : ∀ i, powDelta (n+1) f i = 0) : ∀ i, delta f i = 0 := by
  induction n generalizing f with
  | zero => exact h
  | succ n ih =>
    have hz : ∀ i, powDelta (n+1) (delta f) i = 0 := h
    have h2 := ih (delta f) (bounded_delta hb) hz
    apply bounded_const_delta hb
    intro i
    apply int_step_constant (delta f) _ i
    intro j
    have hj := h2 j
    change delta f (j+1) - delta f j = 0 at hj
    omega

def DX (f : Int → Int → Int) (i j : Int) : Int := delta (fun x => f x j) i

def DY (f : Int → Int → Int) (i j : Int) : Int := delta (f i) j

def PX (n : Nat) (f : Int → Int → Int) (i j : Int) : Int :=
  powDelta n (fun x => f x j) i

def PY (n : Nat) (f : Int → Int → Int) (i j : Int) : Int :=
  powDelta n (f i) j

/-- Difference powers distribute over pointwise subtraction. -/
theorem powDelta_sub (n : Nat) (f g : Int → Int) (i : Int) :
    powDelta n (fun t => f t - g t) i = powDelta n f i - powDelta n g i := by
  induction n generalizing f g i with
  | zero => rfl
  | succ n ih =>
    change powDelta n (delta (fun t => f t - g t)) i = _
    have he : delta (fun t => f t-g t) = fun t => delta f t-delta g t := by
      funext t
      change (f (t+1) - g (t+1)) - (f t - g t) = (f (t+1)-f t) - (g (t+1)-g t)
      omega
    rw [he, ih]
    rfl

theorem DX_PY_comm (n : Nat) (f : Int → Int → Int) (i j : Int) :
    DX (PY n f) i j = PY n (DX f) i j := by
  change powDelta n (f (i+1)) j - powDelta n (f i) j =
    powDelta n (fun t => f (i+1) t - f i t) j
  rw [powDelta_sub]

/-- A common boundedness bound propagates through all vertical differences. -/
theorem PY_bounded (n : Nat) (f : Int → Int → Int) (B : Int)
    (hB : 0 ≤ B) (hf : ∀ i j, -B ≤ f i j ∧ f i j ≤ B) :
    ∃ C : Int, 0 ≤ C ∧ ∀ i j, -C ≤ PY n f i j ∧ PY n f i j ≤ C := by
  induction n generalizing f B with
  | zero => exact ⟨B,hB,hf⟩
  | succ n ih =>
    have hd : ∀ i j, -(2*B) ≤ DY f i j ∧ DY f i j ≤ 2*B := by
      intro i j
      have h1 := hf i j
      have h2 := hf i (j+1)
      unfold DY delta
      omega
    obtain ⟨C,hC,h⟩ := ih (DY f) (2*B) (by omega) hd
    exact ⟨C,hC,h⟩

/-- Both positive difference powers reduce to first differences, uniformly
    for a bounded function on the literal integer grid. -/
theorem bounded_mixed_powers (a b : Nat) (f : Int → Int → Int)
    (hb : ∀ i j, 0 ≤ f i j ∧ f i j ≤ 1)
    (hz : ∀ i j, PX (a+1) (PY (b+1) f) i j = 0) :
    ∀ i j, f (i+1) (j+1) + f i j = f (i+1) j + f i (j+1) := by
  obtain ⟨C,hC,hPY⟩ := PY_bounded (b+1) f 1 (by omega) (by
    intro i j; have h := hb i j; omega)
  have hx : ∀ i j, DX (PY (b+1) f) i j = 0 := by
    intro i j
    exact bounded_remove_powers a (fun x => PY (b+1) f x j)
      ⟨C,hC,fun x => hPY x j⟩ (fun x => hz x j) i
  have hy : ∀ i j, PY (b+1) (DX f) i j = 0 := by
    intro i j
    rw [← DX_PY_comm]
    exact hx i j
  intro i j
  have hD : Bounded (DX f i) := by
    refine ⟨1,by omega,?_⟩
    intro t
    have h1 := hb (i+1) t
    have h2 := hb i t
    change -(1 : Int) ≤ f (i+1) t - f i t ∧ f (i+1) t - f i t ≤ 1
    omega
  have he := bounded_remove_powers b (DX f i) hD (hy i) j
  change (f (i+1) (j+1) - f i (j+1)) - (f (i+1) j - f i j) = 0 at he
  omega

/-- Binary mixed-power annihilation gives one-axis constancy. -/
theorem binary_mixed_powers_axis (a b : Nat) (f : Int → Int → Int)
    (hb : ∀ i j, 0 ≤ f i j ∧ f i j ≤ 1)
    (hz : ∀ i j, PX (a+1) (PY (b+1) f) i j = 0) :
    (∀ i j, f i j = f i 0) ∨ (∀ i j, f i j = f 0 j) :=
  binary_mixed_axis f hb (bounded_mixed_powers a b f hb hz)

/-- A separated exact-cover constraint is equivalent to independent binary
    constants for its two one-dimensional contributions. -/
theorem split_exact_sum (A B : Int → Nat) :
    (∀ i j, A i + B j = 1) ↔
    ∃ e : Nat, e ≤ 1 ∧ (∀ i, A i = e) ∧ (∀ j, B j = 1-e) := by
  constructor
  · intro h
    refine ⟨A 0, ?_, ?_, ?_⟩
    · have h0 := h 0 0; omega
    · intro i; have h0 := h 0 0; have hi := h i 0; omega
    · intro j; have hj := h 0 j; omega
  · rintro ⟨e,he,hA,hB⟩ i j
    rw [hA, hB]
    omega

/-- The two-family encoding. -/
def separated {H V : Type} (x : H → Int → Int) (y : V → Int → Int)
    (c : H ⊕ V) (i j : Int) : Int :=
  match c with
  | .inl h => x h i
  | .inr v => y v j

/-- Literal period equivalence, including empty families. -/
theorem separated_period {H V : Type} (x : H → Int → Int) (y : V → Int → Int)
    (p q : Int) :
    (∀ c i j, separated x y c (i+p) (j+q) = separated x y c i j) ↔
    ((∀ h i, x h (i+p) = x h i) ∧ (∀ v j, y v (j+q) = y v j)) := by
  constructor
  · intro h
    exact ⟨fun a i => h (.inl a) i 0, fun a j => h (.inr a) 0 j⟩
  · rintro ⟨hx,hy⟩ c i j
    cases c with
    | inl a => exact hx a i
    | inr a => exact hy a j

/-- The literal horizontal two-point partialCover cover. -/
def partialCover (a : Int) (f : Int → Int → Int) (x y : Int) : Int :=
  f x y + f (x-a) y

/-- The remaining four points have two odd vertical gaps and one horizontal
    offset. This equation is the actual eight-point tiling equation after
    substituting `partialCover`. -/
def gapExact (h : Int → Int → Int) (b d e : Int) : Prop :=
  ∀ x y, h x y + h x (y-d) + h (x-b) y + h (x-b) (y-e) = 1

def diffV (f : Int → Int → Int) (V x y : Int) : Int := f x (y+V)-f x y

def diffH (f : Int → Int → Int) (U x y : Int) : Int := f (x+U) y-f x y

/-- If a two-step difference alternates in sign, its nonzero set is a union
    of full parity classes. -/
theorem nonzero_parity (d : Int → Int) (h : ∀ x, d x + d (x-2) = 0)
    (x₀ : Int) (hn : d x₀ ≠ 0) : ∀ x, x%2=x₀%2 → d x ≠ 0 := by
  have he : ∀ i : Int, (d (x₀+2*i) ≠ 0) = (d x₀ ≠ 0) := by
    intro i
    have hs : ∀ t : Int, (d (x₀+2*(t+1)) ≠ 0) = (d (x₀+2*t) ≠ 0) := by
      intro t
      apply propext
      have hs := h (x₀+2*(t+1))
      have ht : x₀+2*(t+1)-2 = x₀+2*t := by omega
      rw [ht] at hs
      constructor <;> intro hh hz <;> omega
    simpa using int_step_constant (fun t => d (x₀+2*t) ≠ 0) hs i
  intro x hx
  have ht : x₀+2*((x-x₀)/2)=x := by omega
  have hh := he ((x-x₀)/2)
  rw [ht] at hh
  exact hh.symm ▸ hn

/-- A nonzero alternating horizontal difference forces a literal full parity
    column. This is the output of the active-root Fourier reduction. -/
theorem alternating_column (f : Int → Int → Int) (U x y₀ : Int)
    (hb : ∀ x y, 0 ≤ f x y ∧ f x y ≤ 1)
    (ha : ∀ y, diffH f U x y = if y%2=0 then diffH f U x 0 else -(diffH f U x 0))
    (hn : diffH f U x y₀ ≠ 0) :
    ∃ c : Int, (c=0 ∨ c=1) ∧ ∀ y, f x y = if y%2=c then 1 else 0 := by
  have hd : diffH f U x 0 ≠ 0 := by
    intro he
    apply hn
    rw [ha, he]
    split <;> omega
  have h0 := hb x 0
  have h1 := hb (x+U) 0
  have hv : diffH f U x 0 = 1 ∨ diffH f U x 0 = -1 := by
    unfold diffH at hd ⊢
    omega
  rcases hv with hp | hm
  · refine ⟨1, Or.inr rfl, ?_⟩
    intro y
    have hy := hb x y
    have hy' := hb (x+U) y
    have hd' := ha y
    rw [hp] at hd'
    unfold diffH at hd'
    by_cases h : y%2=0
    · have hnot : y%2 ≠ 1 := by omega
      simp [h] at hd' ⊢
      omega
    · have he : y%2=1 := by omega
      simp [he] at hd' ⊢
      omega
  · refine ⟨0, Or.inl rfl, ?_⟩
    intro y
    have hy := hb x y
    have hy' := hb (x+U) y
    have hd' := ha y
    rw [hm] at hd'
    unfold diffH at hd'
    by_cases h : y%2=0 <;> simp [h] at hd' ⊢ <;> omega

/-- At horizontal gap two, an alternating horizontal difference and a
    vertically periodic partialCover cover cannot coexist with a nonzero vertical
    difference. The theorem covers arbitrary odd vertical and horizontal gaps. -/
theorem gap_two_axis (f : Int → Int → Int) (U V b d e : Int)
    (hb : ∀ x y, 0 ≤ f x y ∧ f x y ≤ 1)
    (hB : b%2=1) (hD : d%2=1) (hV : V%2=0)
    (ht : gapExact (partialCover 2 f) b d e)
    (hp : ∀ x y, partialCover 2 f x (y+V) = partialCover 2 f x y)
    (ha : ∀ x y, diffH f U x y = if y%2=0 then diffH f U x 0 else -(diffH f U x 0)) :
    (∀ x y, f (x+U) y=f x y) ∨ (∀ x y, f x (y+V)=f x y) := by
  classical
  by_cases hh : ∀ x y, f (x+U) y=f x y
  · exact Or.inl hh
  right
  obtain ⟨x, hx⟩ := Classical.not_forall.mp hh
  obtain ⟨y, hy⟩ := Classical.not_forall.mp hx
  have hn : diffH f U x y ≠ 0 := by unfold diffH; omega
  obtain ⟨c,hc,hcol⟩ := alternating_column f U x y hb (ha x) hn
  have hpair : ∀ z, f x z + f x (z-d)=1 := by
    intro z
    rw [hcol, hcol]
    rcases hc with h0 | h1
    · subst c
      by_cases h : z%2=0
      · have h' : (z-d)%2 ≠ 0 := by omega
        simp [h,h']
      · have h' : (z-d)%2=0 := by omega
        simp [h,h']
    · subst c
      by_cases h : z%2=1
      · have h' : (z-d)%2 ≠ 1 := by omega
        simp [h,h']
      · have h' : (z-d)%2=1 := by omega
        simp [h,h']
  have hempty : ∀ z, f (x-b) z=0 := by
    intro z
    have he := ht x z
    have hq := hpair z
    have h1 := hb (x-2) z
    have h2 := hb (x-2) (z-d)
    have h3 := hb (x-b) z
    have h4 := hb (x-b-2) z
    have h5 := hb (x-b) (z-e)
    have h6 := hb (x-b-2) (z-e)
    unfold partialCover at he
    omega
  intro x₀ z₀
  apply Classical.byContradiction
  intro hnV
  have hd0 : diffV f V x₀ z₀ ≠ 0 := by unfold diffV; omega
  have hal : ∀ t, diffV f V t z₀ + diffV f V (t-2) z₀=0 := by
    intro t
    have he := hp t z₀
    unfold partialCover at he
    unfold diffV
    omega
  have hall := nonzero_parity (fun t => diffV f V t z₀) hal x₀ hd0
  by_cases hp0 : x%2=x₀%2
  · have hbad := hall x hp0
    have hmod : (z₀+V)%2=z₀%2 := by omega
    apply hbad
    unfold diffV
    rw [hcol,hcol,hmod]
    omega
  · have hp1 : (x-b)%2=x₀%2 := by omega
    have hbad := hall (x-b) hp1
    apply hbad
    unfold diffV
    rw [hempty,hempty]
    omega

/-- A literal 8-cell nonproduct witness at horizontal gap four,
    with two independent binary sequences. -/
def eightWitness (alpha beta : Int → Int) (x y : Int) : Int :=
  if x%8=0 then (if y%2=alpha (x/8) then 1 else 0)
  else if x%8=2 then (if y%2=0 ∧ beta (y/2)=0 then 1 else 0)
  else if x%8=6 then (if y%2=0 ∧ beta (y/2)=1 then 1 else 0)
  else 0

theorem eightWitness_binary (alpha beta : Int → Int) :
    ∀ x y, 0 ≤ eightWitness alpha beta x y ∧ eightWitness alpha beta x y ≤ 1 := by
  intro x y
  unfold eightWitness
  repeat' split <;> omega

/-- The four-step partialCover cover has only one parity on every occupied
    vertical line. The proof uses all integers and arbitrary phases. -/
theorem eightWitness_partial (alpha beta : Int → Int)
    (hb : ∀ j, beta j=0 ∨ beta j=1) (x y : Int) :
    partialCover 4 (eightWitness alpha beta) x y =
      if x%2=1 then 0 else if x%4=0 then (if y%2=alpha (x/8) then 1 else 0)
      else (if y%2=0 then 1 else 0) := by
  have hcases : x%8=0 ∨ x%8=1 ∨ x%8=2 ∨ x%8=3 ∨ x%8=4 ∨ x%8=5 ∨ x%8=6 ∨ x%8=7 := by omega
  rcases hcases with h0|h1|h2|h3|h4|h5|h6|h7
  · have h4' : (x-4)%8=4 := by omega
    have h2' : x%2=0 := by omega
    have h4'' : x%4=0 := by omega
    simp [partialCover,eightWitness,h0,h4',h2',h4'']
  · have h5' : (x-4)%8=5 := by omega
    have h2' : x%2=1 := by omega
    simp [partialCover,eightWitness,h1,h5',h2']
  · have h6' : (x-4)%8=6 := by omega
    have h2' : x%2=0 := by omega
    have h4' : x%4=2 := by omega
    rcases hb (y/2) with hβ|hβ <;> simp [partialCover,eightWitness,h2,h6',h2',h4',hβ]
  · have h7' : (x-4)%8=7 := by omega
    have h2' : x%2=1 := by omega
    simp [partialCover,eightWitness,h3,h7',h2']
  · have h0' : (x-4)%8=0 := by omega
    have h2' : x%2=0 := by omega
    have h4' : x%4=0 := by omega
    have hd : (x-4)/8=x/8 := by omega
    simp [partialCover,eightWitness,h4,h0',h2',h4',hd]
  · have h1' : (x-4)%8=1 := by omega
    have h2' : x%2=1 := by omega
    simp [partialCover,eightWitness,h5,h1',h2']
  · have h2'' : (x-4)%8=2 := by omega
    have h2' : x%2=0 := by omega
    have h4' : x%4=2 := by omega
    rcases hb (y/2) with hβ|hβ <;> simp [partialCover,eightWitness,h6,h2'',h2',h4',hβ]
  · have h3' : (x-4)%8=3 := by omega
    have h2' : x%2=1 := by omega
    simp [partialCover,eightWitness,h7,h3',h2']

/-- At even x the partialCover cover tiles vertically with any odd gap. -/
theorem eightWitness_pair (alpha beta : Int → Int)
    (ha : ∀ i, alpha i=0 ∨ alpha i=1) (hb : ∀ j, beta j=0 ∨ beta j=1)
    (x y d : Int) (hx : x%2=0) (hd : d%2=1) :
    partialCover 4 (eightWitness alpha beta) x y + partialCover 4 (eightWitness alpha beta) x (y-d)=1 := by
  rw [eightWitness_partial alpha beta hb, eightWitness_partial alpha beta hb]
  have hn : x%2 ≠ 1 := by omega
  have hpar : (y-d)%2=1-y%2 := by omega
  by_cases h4 : x%4=0
  · rcases ha (x/8) with hα|hα
    · by_cases hy : y%2=0
      · have hz : (y-d)%2 ≠ 0 := by omega
        simp [hn,h4,hα,hy,hz]
      · have hz : (y-d)%2=0 := by omega
        simp [hn,h4,hα,hy,hz]
    · by_cases hy : y%2=1
      · have hz : (y-d)%2 ≠ 1 := by omega
        simp [hn,h4,hα,hy,hz]
      · have hz : (y-d)%2=1 := by omega
        simp [hn,h4,hα,hy,hz]
  · by_cases hy : y%2=0
    · have hz : (y-d)%2 ≠ 0 := by omega
      simp [hn,h4,hy,hz]
    · have hz : (y-d)%2=0 := by omega
      simp [hn,h4,hy,hz]

/-- Exact literal eight-point tiling for offsets (0,0),(4,0),(0,1),(4,1),
    (1,0),(5,0),(1,3),(5,3), and indeed every odd offset and odd gaps. -/
theorem eightWitness_exact (alpha beta : Int → Int)
    (ha : ∀ i, alpha i=0 ∨ alpha i=1) (hb : ∀ j, beta j=0 ∨ beta j=1)
    (b d e : Int) (hB : b%2=1) (hD : d%2=1) (hE : e%2=1) :
    gapExact (partialCover 4 (eightWitness alpha beta)) b d e := by
  intro x y
  by_cases hx : x%2=0
  · have hz : (x-b)%2=1 := by omega
    have hp := eightWitness_pair alpha beta ha hb x y d hx hD
    rw [eightWitness_partial alpha beta hb (x-b) y, eightWitness_partial alpha beta hb (x-b) (y-e)]
    simp [hz,hp]
  · have hx' : x%2=1 := by omega
    have hz : (x-b)%2=0 := by omega
    have hp := eightWitness_pair alpha beta ha hb (x-b) y e hz hE
    rw [eightWitness_partial alpha beta hb x y, eightWitness_partial alpha beta hb x (y-d)]
    simp [hx',hp]

/-- Two literal samples recover the independent phase sequences. -/
theorem witness_alpha (alpha beta : Int → Int) (i j : Int) :
    eightWitness alpha beta (8*i) (2*j) = if alpha i=0 then 1 else 0 := by
  have hx : (8*i)%8=0 := by omega
  have hy : (2*j)%2=0 := by omega
  have hi : (8*i)/8=i := by omega
  simp [eightWitness,hx,hy,hi,eq_comm]

theorem witness_beta (alpha beta : Int → Int) (i j : Int) :
    eightWitness alpha beta (8*i+2) (2*j) = if beta j=0 then 1 else 0 := by
  have hx : (8*i+2)%8=2 := by omega
  have hy : (2*j)%2=0 := by omega
  have hj : (2*j)/2=j := by omega
  simp [eightWitness,hx,hy,hj]

/-- Any period preserving the sampling residues induces periods of both
    independent phases. -/
theorem witness_period (alpha beta : Int → Int)
    (ha : ∀ i, alpha i=0 ∨ alpha i=1) (hb : ∀ j, beta j=0 ∨ beta j=1)
    (p q : Int) (h : ∀ x y, eightWitness alpha beta (x+8*p) (y+2*q)=eightWitness alpha beta x y) :
    (∀ i, alpha (i+p)=alpha i) ∧ (∀ j, beta (j+q)=beta j) := by
  constructor
  · intro i
    have he := h (8*i) 0
    have hx : 8*i+8*p=8*(i+p) := by omega
    have hy : (0:Int)+2*q=2*q := by omega
    have hr := witness_alpha alpha beta i 0
    change eightWitness alpha beta (8*i) 0 = _ at hr
    rw [hx,hy,witness_alpha,hr] at he
    rcases ha i with h0|h1 <;> rcases ha (i+p) with hp0|hp1 <;> simp_all
  · intro j
    have he := h 2 (2*j)
    have hx : (2:Int)+8*p=8*p+2 := by omega
    have hy : 2*j+2*q=2*(j+q) := by omega
    have hr := witness_beta alpha beta 0 j
    change eightWitness alpha beta 2 (2*j) = _ at hr
    rw [hx,hy,witness_beta,hr] at he
    rcases hb j with h0|h1 <;> rcases hb (j+q) with hp0|hp1 <;> simp_all

#print axioms int_step_constant
#print axioms mixed_rectangle
#print axioms binary_rectangle_axis
#print axioms binary_mixed_axis
#print axioms bounded_remove_powers
#print axioms powDelta_sub
#print axioms DX_PY_comm
#print axioms PY_bounded
#print axioms bounded_mixed_powers
#print axioms binary_mixed_powers_axis
#print axioms split_exact_sum
#print axioms separated_period
#print axioms nonzero_parity
#print axioms alternating_column
#print axioms gap_two_axis
#print axioms eightWitness_binary
#print axioms eightWitness_partial
#print axioms eightWitness_pair
#print axioms eightWitness_exact
#print axioms witness_alpha
#print axioms witness_beta
#print axioms witness_period
end TwoDirections40
