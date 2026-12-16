import Std

/-! Agent 14: quadrilateral snakes, unbounded arithmetic closure.
    Codes -1, 0, 1 refer to left neighbour, cut, right neighbour in a group.
    The analytic graph-to-coordinate detour lemma is proved in the accompanying note. -/
namespace Snake14

def step (x y : Int) : Int := (if y = 1 then 1 else 0) - (if x = -1 then 1 else 0)
def Trit (x : Int) : Prop := x = -1 ∨ x = 0 ∨ x = 1
def Mid (n : Nat) (s : Nat → Int) : Prop :=
  ∀ i j k : Nat, i < j → j < k → k < n → i + k = 2*j → s j = step (s i) (s k)

def UC (n : Nat) (s : Nat → Int) : Prop :=
  (s 0 = 0 ∨ s 0 = 1) ∧ (s (n-1) = -1 ∨ s (n-1) = 0) ∧
  ∀ j, 0 < j → j+1 < n → s j = 0

def UL (n : Nat) (s : Nat → Int) : Prop :=
  (∀ j, j+1 < n → s j = -1) ∧ (s (n-1) = -1 ∨ s (n-1) = 0)

def UR (n : Nat) (s : Nat → Int) : Prop :=
  (s 0 = 0 ∨ s 0 = 1) ∧ ∀ j, 0 < j → j < n → s j = 1

def Mixed (n : Nat) (s : Nat → Int) : Prop :=
  ∃ a b : Nat, 1 ≤ a ∧ a ≤ 2 ∧ 1 ≤ b ∧ b ≤ 2 ∧ n = a+b+1 ∧
    ∀ j, j < n → s j = if j < a then -1 else if j = a then 0 else 1

def Shape (n : Nat) (s : Nat → Int) : Prop := UC n s ∨ UL n s ∨ UR n s ∨ Mixed n s

theorem step_left (x y : Int) : step x y = -1 ↔ x = -1 ∧ y ≠ 1 := by
  unfold step
  by_cases hx : x = -1 <;> by_cases hy : y = 1 <;> simp [hx, hy]

theorem step_right (x y : Int) : step x y = 1 ↔ x ≠ -1 ∧ y = 1 := by
  unfold step
  by_cases hx : x = -1 <;> by_cases hy : y = 1 <;> simp [hx, hy]

theorem adj (h : Mid n s) (j : Nat) (hj : 0 < j) (hn : j+1 < n) :
    s j = step (s (j-1)) (s (j+1)) := by
  apply h (j-1) j (j+1) <;> omega

theorem Lback (h : Mid n s) (j : Nat) (hj : 0 < j) (hn : j+1 < n)
    (hl : s j = -1) : s (j-1) = -1 ∧ s (j+1) ≠ 1 := by
  exact (step_left _ _).mp ((adj h j hj hn).symm.trans hl)

theorem Rforw (h : Mid n s) (j : Nat) (hj : 0 < j) (hn : j+1 < n)
    (hr : s j = 1) : s (j-1) ≠ -1 ∧ s (j+1) = 1 := by
  exact (step_right _ _).mp ((adj h j hj hn).symm.trans hr)

theorem noL (h : Mid n s) (h0 : s 0 ≠ -1) : ∀ j, j+1 < n → s j ≠ -1 := by
  intro j
  induction j with
  | zero => intro _; exact h0
  | succ j ih =>
    intro hj hl
    have hb := (Lback h (j+1) (by omega) (by omega) hl).1
    have e : j+1-1=j := by omega
    rw [e] at hb
    exact ih (by omega) hb

theorem noR (h : Mid n s) (he : s (n-1) ≠ 1) : ∀ j, 0 < j → j < n → s j ≠ 1 := by
  suffices hh : ∀ d : Nat, d < n-1 → s (n-1-d) ≠ 1 by
    intro j hj hn
    have hhj := hh (n-1-j) (by omega)
    have e : n-1-(n-1-j)=j := by omega
    rwa [e] at hhj
  intro d
  induction d with
  | zero => simpa using fun (_ : 0 < n-1) => he
  | succ d ih =>
    intro hd hr
    have hj : 0 < n-1-(d+1) := by omega
    have hn : n-1-(d+1)+1 < n := by omega
    have hf := (Rforw h _ hj hn hr).2
    have e : n-1-(d+1)+1=n-1-d := by omega
    rw [e] at hf
    exact ih (by omega) hf

theorem allL (h : Mid n s) (h0 : s 0 = -1) (he : s (n-1) ≠ 1) :
    ∀ j, j+1 < n → s j = -1 := by
  intro j
  induction j with
  | zero => intro _; exact h0
  | succ j ih =>
    intro hj
    have hl := ih (by omega)
    have hn := noR h he (j+2) (by omega) (by omega)
    have ha := adj h (j+1) (by omega) (by omega)
    have e : j+1-1=j := by omega
    rw [e] at ha
    exact ha.trans ((step_left _ _).mpr ⟨hl,hn⟩)

theorem allR (h : Mid n s) (h0 : s 0 ≠ -1) (he : s (n-1) = 1) :
    ∀ j, 0 < j → j < n → s j = 1 := by
  suffices hh : ∀ d : Nat, d < n-1 → s (n-1-d) = 1 by
    intro j hj hn
    have hhj := hh (n-1-j) (by omega)
    have e : n-1-(n-1-j)=j := by omega
    rwa [e] at hhj
  intro d
  induction d with
  | zero => simpa using fun (_ : 0 < n-1) => he
  | succ d ih =>
    intro hd
    have hj : 0 < n-1-(d+1) := by omega
    have hn : n-1-(d+1)+1 < n := by omega
    have hf := ih (by omega)
    have e : n-1-(d+1)+1=n-1-d := by omega
    rw [← e] at hf
    have hl := noL h h0 (n-1-(d+1)-1) (by omega)
    exact (adj h _ hj hn).trans ((step_right _ _).mpr ⟨hl,hf⟩)

-- Least witness on a finite initial segment; no Mathlib needed.
theorem first_witness (P : Nat → Prop) (b : Nat) (hb : P b) :
    ∃ a, a ≤ b ∧ P a ∧ ∀ j, j < a → ¬P j := by
  classical
  induction b using Nat.strongRecOn with
  | ind b ih =>
    by_cases h : ∃ j, j < b ∧ P j
    · obtain ⟨j,hj,hP⟩ := h
      obtain ⟨a,ha,hPa,hmin⟩ := ih j hj hP
      exact ⟨a,by omega,hPa,hmin⟩
    · exact ⟨b,by omega,hb,fun j hj hP => h ⟨j,hj,hP⟩⟩

theorem Rprop (h : Mid n s) (a : Nat) (ha : 0 < a) (hr : s a = 1) :
    ∀ j, a ≤ j → j < n → s j = 1 := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro haj hjn
    by_cases e : j=a
    · rwa [e]
    · have hprev := ih (j-1) (by omega) (by omega) (by omega)
      have hn : j-1+1 < n := by omega
      have hp := (Rforw h (j-1) (by omega) hn hprev).2
      have ej : j-1+1=j := by omega
      rwa [ej] at hp

theorem mixed_of_ends (hn : 3 ≤ n) (h : Mid n s) (h0 : s 0 = -1)
    (he : s (n-1) = 1) : Mixed n s := by
  obtain ⟨a,hab,ha,hmin⟩ := first_witness (fun j => s j ≠ -1) (n-1) (by omega)
  have hap : 0 < a := by
    apply Classical.byContradiction
    intro hc
    have e : a=0 := by omega
    rw [e] at ha
    exact ha h0
  have haL : ∀ j, j<a → s j = -1 := by
    intro j hj
    apply Classical.byContradiction
    intro hc
    exact hmin j hj hc
  have hai : a+1 < n := by
    apply Classical.byContradiction
    intro hc
    have e : a=n-1 := by omega
    have hl := haL (a-1) (by omega)
    have hp := (Lback h (a-1) (by omega) (by omega) hl).2
    have ee : a-1+1=n-1 := by omega
    rw [ee] at hp
    exact hp he
  have hp := adj h a hap hai
  rw [haL (a-1) (by omega)] at hp
  have har : s (a+1) = 1 := by
    apply Classical.byContradiction
    intro hc
    exact ha (hp.trans ((step_left _ _).mpr ⟨rfl,hc⟩))
  have hac : s a = 0 := by simpa [step,har] using hp
  have haR := Rprop h (a+1) (by omega) har
  have ha2 : a ≤ 2 := by
    apply Classical.byContradiction
    intro hc
    have e := h (a-3) (a-1) (a+1) (by omega) (by omega) hai (by omega)
    rw [haL (a-3) (by omega), haL (a-1) (by omega), har] at e
    simp [step] at e
  let b := n-a-1
  have hb : 1 ≤ b := by dsimp [b]; omega
  have hb2 : b ≤ 2 := by
    apply Classical.byContradiction
    intro hc
    have h3 : a+3<n := by dsimp [b] at hc; omega
    have e := h (a-1) (a+1) (a+3) (by omega) (by omega) h3 (by omega)
    rw [haL (a-1) (by omega), har, haR (a+3) (by omega) h3] at e
    simp [step] at e
  refine ⟨a,b,by omega,ha2,hb,hb2,by dsimp [b]; omega,?_⟩
  intro j hj
  by_cases hja : j<a
  · simp [hja,haL j hja]
  · by_cases eq : j=a
    · simp [eq,hac]
    · simp [hja,eq,haR j (by omega) hj]

theorem necessary (hn : 3 ≤ n) (ht : ∀ j, j<n → Trit (s j)) (h : Mid n s) : Shape n s := by
  have h0 := ht 0 (by omega)
  have he := ht (n-1) (by omega)
  unfold Trit at h0 he
  by_cases l : s 0 = -1 <;> by_cases r : s (n-1) = 1
  · exact Or.inr (Or.inr (Or.inr (mixed_of_ends hn h l r)))
  · exact Or.inr (Or.inl ⟨allL h l r,by omega⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by omega,allR h l r⟩))
  · refine Or.inl ⟨by omega,by omega,?_⟩
    intro j hj hjn
    have hl := noL h l j hjn
    have hr := noR h r j hj (by omega)
    have hjt := ht j (by omega)
    unfold Trit at hjt
    omega

theorem sufficient (hn : 3 ≤ n) (h : Shape n s) : Mid n s := by
  intro i j k hij hjk hkn heq
  rcases h with hc | hl | hr | hm
  · obtain ⟨h0,he,hmid⟩ := hc
    have hj := hmid j (by omega) (by omega)
    have hi : s i ≠ -1 := by
      by_cases e : i=0
      · rw [e]; omega
      · rw [hmid i (by omega) (by omega)]; decide
    have hk : s k ≠ 1 := by
      by_cases e : k=n-1
      · rw [e]; omega
      · rw [hmid k (by omega) (by omega)]; decide
    simp [step,hi,hk,hj]
  · obtain ⟨hall,he⟩ := hl
    have hi := hall i (by omega)
    have hj := hall j (by omega)
    have hk : s k ≠ 1 := by
      by_cases e : k=n-1
      · rw [e]; omega
      · rw [hall k (by omega)]; decide
    simp [step,hi,hk,hj]
  · obtain ⟨h0,hall⟩ := hr
    have hk := hall k (by omega) hkn
    have hj := hall j (by omega) (by omega)
    have hi : s i ≠ -1 := by
      by_cases e : i=0
      · rw [e]; omega
      · rw [hall i (by omega) (by omega)]; decide
    simp [step,hi,hk,hj]
  · obtain ⟨a,b,ha,ha2,hb,hb2,hnab,hall⟩ := hm
    rw [hall i (by omega),hall j (by omega),hall k hkn]
    by_cases hka : k ≤ a
    · have hi : i<a := by omega
      have hj : j<a := by omega
      by_cases hk : k<a <;> simp [hi,hj,hk,step] <;> omega
    · by_cases hia : a ≤ i
      · have hk : ¬k<a := by omega
        have hke : k≠a := by omega
        have hj : ¬j<a := by omega
        have hje : j≠a := by omega
        have hi : ¬i<a := by omega
        by_cases hie : i=a <;> simp [hi,hie,hj,hje,hk,hke,step]
      · have hi : i<a := by omega
        have hk : ¬k<a := by omega
        have hke : k≠a := by omega
        have hja : j=a := by omega
        simp [hi,hk,hke,hja,step]

theorem word_classification (hn : 3 ≤ n) (ht : ∀ j, j<n → Trit (s j)) :
    Mid n s ↔ Shape n s := ⟨necessary hn ht,sufficient hn⟩

#print axioms word_classification

-- Integral midpoints force odd, equal consecutive gaps.
def StrictGroups (n : Nat) (g : Nat → Int) : Prop :=
  ∀ i j, i<j → j<n → g i < g j
def GroupClosed (n : Nat) (g : Nat → Int) : Prop :=
  ∀ i k, i<k → k<n → (g i+g k)%2=0 → ∃ j, j<n ∧ 2*g j=g i+g k

theorem index_lt (h : StrictGroups n g) (hi : i<n) (_hj : j<n) (hlt : g i < g j) : i<j := by
  by_cases e : i=j
  · rw [e] at hlt; omega
  · by_cases hlt' : i<j
    · exact hlt'
    · have hrev := h j i (by omega) hi
      omega

theorem odd_gap (h : StrictGroups n g) (hc : GroupClosed n g) (i : Nat) (hi : i+1<n) :
    (g (i+1)-g i)%2=1 := by
  have hinc := h i (i+1) (by omega) hi
  by_cases he : (g i+g (i+1))%2=0
  · obtain ⟨j,hj,hmid⟩ := hc i (i+1) (by omega) hi he
    have hjl := index_lt h (by omega : i<n) hj (by omega : g i < g j)
    have hjr := index_lt h hj hi (by omega : g j < g (i+1))
    omega
  · omega

theorem equal_gap (h : StrictGroups n g) (hc : GroupClosed n g) (i : Nat) (hi : i+2<n) :
    g (i+2)-g (i+1)=g (i+1)-g i := by
  have h1 := odd_gap h hc i (by omega)
  have h2 := odd_gap h hc (i+1) (by omega)
  have e : i+1+1=i+2 := by omega
  rw [e] at h2
  obtain ⟨j,hj,hmid⟩ := hc i (i+2) (by omega) hi (by omega)
  have hinc := h i (i+2) (by omega) hi
  have hjl := index_lt h (by omega : i<n) hj (by omega : g i < g j)
  have hjr := index_lt h hj hi (by omega : g j < g (i+2))
  have ej : j=i+1 := by omega
  rw [ej] at hmid
  omega

theorem gap_constant (_hn : 2 ≤ n) (h : StrictGroups n g) (hc : GroupClosed n g) :
    ∀ i, i+1<n → g (i+1)-g i = g 1-g 0 := by
  intro i
  induction i with
  | zero => intro _; rfl
  | succ i ih =>
    intro hi
    have he := equal_gap h hc i (by omega)
    have hh := ih (by omega)
    have e : i+1+1=i+2 := by omega
    rw [e]
    omega

theorem groups_are_AP (hn : 2≤n) (h : StrictGroups n g) (hc : GroupClosed n g) :
    ∃ d : Int, 0<d ∧ d%2=1 ∧ ∀ i, i<n → g i=g 0+(i:Int)*d := by
  let d := g 1-g 0
  have h01 := h 0 1 (by omega) (by omega)
  refine ⟨d,by dsimp [d]; omega,odd_gap h hc 0 (by omega),?_⟩
  intro i
  induction i with
  | zero => intro _; simp
  | succ i ih =>
    intro hi
    have hh := gap_constant hn h hc i (by omega)
    have hh' : g (i+1)-g i=d := hh
    have hform := ih (by omega)
    rw [Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

-- Vertex coordinates and exact pair-tie relation. All arithmetic is unbounded.
def height (x : Int) : Int := if x%3=0 then 0 else 1
def dist (x y : Int) : Int := if x=y then 0 else max (x-y) (y-x) + height x + height y

def coord (i s : Int) : Int := 3*i+s
def leftOff (s : Int) : Int := if s = -1 then -2 else 0
def rightOff (s : Int) : Int := if s = 1 then 2 else 0

theorem left_intercept (hs : Trit s) : coord i s - height (coord i s) = 3*i+leftOff s := by
  rcases hs with e | e | e <;> subst s <;> unfold coord height leftOff <;>
    split <;> simp_all <;> omega

theorem right_intercept (hs : Trit s) : coord i s + height (coord i s) = 3*i+rightOff s := by
  rcases hs with e | e | e <;> subst s <;> unfold coord height rightOff <;>
    split <;> simp_all <;> omega

theorem dist_symm (x y : Int) : dist x y = dist y x := by
  unfold dist
  by_cases e : x=y
  · simp [e]
  · have e' : y≠x := Ne.symm e
    simp [e,e',Int.max_def]
    split <;> split <;> omega

theorem dist_ordered (h : x<y) : dist x y = y-x+height x+height y := by
  unfold dist
  have e : x≠y := by omega
  have le : x-y ≤ y-x := by omega
  simp [e,Int.max_def,le]

theorem distinct_group_order (hij : i<j) (hs : Trit s) (hr : Trit r) : coord i s < coord j r := by
  unfold coord
  unfold Trit at hs hr
  omega

theorem left_strict (hij : i<j) (hs : Trit s) (hr : Trit r) :
    coord i s-height (coord i s) < coord j r-height (coord j r) := by
  rw [left_intercept hs,left_intercept hr]
  unfold leftOff
  split <;> split <;> omega

theorem right_strict (hij : i<j) (hs : Trit s) (hr : Trit r) :
    coord i s+height (coord i s) < coord j r+height (coord j r) := by
  rw [right_intercept hs,right_intercept hr]
  unfold rightOff
  split <;> split <;> omega

theorem tie_equation (hij : i<j) (hs : Trit s) (hr : Trit r)
    (hu : w≠coord i s) (hv : w≠coord j r) :
    dist w (coord i s)=dist w (coord j r) ↔
    coord i s < w ∧ w < coord j r ∧ 2*w=3*(i+j)+2*step s r := by
  have hxy := distinct_group_order hij hs hr
  have hl := left_strict hij hs hr
  have hh := right_strict hij hs hr
  have l := left_intercept (i:=i) hs
  have r' := right_intercept (i:=j) hr
  have l' : leftOff s = -2*(if s = -1 then 1 else 0) := by unfold leftOff; split <;> omega
  have r'' : rightOff r = 2*(if r = 1 then 1 else 0) := by unfold rightOff; split <;> omega
  unfold step
  by_cases h1 : w<coord i s
  · rw [dist_ordered h1,dist_ordered (by omega : w<coord j r)]
    constructor <;> intro H <;> omega
  · by_cases h2 : coord j r<w
    · rw [dist_symm w (coord i s),dist_symm w (coord j r),
          dist_ordered (by omega : coord i s<w),dist_ordered h2]
      constructor <;> intro H <;> omega
    · have h1' : coord i s<w := by omega
      have h2' : w<coord j r := by omega
      rw [dist_symm w (coord i s),dist_ordered h1',dist_ordered h2']
      constructor
      · intro H; refine ⟨h1',h2',?_⟩; omega
      · intro H; omega

theorem tie_parity (hij : i<j) (hs : Trit s) (hr : Trit r)
    (hu : w≠coord i s) (hv : w≠coord j r) (ht : dist w (coord i s)=dist w (coord j r)) :
    (i+j)%2=0 := by
  have eq := ((tie_equation hij hs hr hu hv).mp ht).2.2
  omega

theorem step_trit (s r : Int) : Trit (step s r) := by
  unfold step Trit
  split <;> split <;> omega

theorem exact_midpoint (hij : i<j) (hs : Trit s) (hr : Trit r) (hp : (i+j)%2=0) :
    let w := coord ((i+j)/2) (step s r)
    coord i s < w ∧ w < coord j r ∧ dist w (coord i s)=dist w (coord j r) := by
  dsimp
  have hm : i<(i+j)/2 ∧ (i+j)/2<j := by omega
  have hleft := distinct_group_order hm.1 hs (step_trit s r)
  have hright := distinct_group_order hm.2 (step_trit s r) hr
  refine ⟨hleft,hright,?_⟩
  apply (tie_equation hij hs hr (by omega) (by omega)).mpr
  refine ⟨hleft,hright,?_⟩
  unfold coord
  omega

theorem unique_midpoint (hij : i<j) (hs : Trit s) (hr : Trit r)
    (hu : w≠coord i s) (hv : w≠coord j r) (ht : dist w (coord i s)=dist w (coord j r)) :
    w=coord ((i+j)/2) (step s r) := by
  have hp := tie_parity hij hs hr hu hv ht
  have eq := ((tie_equation hij hs hr hu hv).mp ht).2.2
  unfold coord
  omega

#print axioms groups_are_AP
#print axioms tie_equation
#print axioms exact_midpoint
#print axioms unique_midpoint

-- A proper closed set has at most one vertex in every group.
def Valid (t : Int) (x : Int) : Prop := 0≤x ∧ x≤3*t
def Closed (t : Int) (S : Int → Prop) : Prop :=
  ∀ u v w, Valid t u → Valid t v → Valid t w → S u → S v → u≠v →
    w≠u → w≠v → dist w u=dist w v → S w

theorem pair_CR_full (hc : Closed t S) (hv0 : Valid t (3*i)) (hv1 : Valid t (3*i+1))
    (hC : S (3*i)) (hR : S (3*i+1)) : ∀ x, Valid t x → S x := by
  have h0 : height (3*i)=0 := by unfold height; split <;> omega
  have h1 : height (3*i+1)=1 := by unfold height; split <;> omega
  have h2 : height (3*i+2)=1 := by unfold height; split <;> omega
  have h3 : height (3*i+3)=0 := by unfold height; split <;> omega
  have hright : ∀ w, Valid t w → 3*i+1<w → S w := by
    intro w hw hlt
    apply hc (3*i) (3*i+1) w hv0 hv1 hw hC hR (by omega) (by omega) (by omega)
    rw [dist_symm w (3*i),dist_symm w (3*i+1),dist_ordered (by omega : 3*i<w),
      dist_ordered hlt,h0,h1]
    omega
  have hv2 : Valid t (3*i+2) := by unfold Valid at *; omega
  have hv3 : Valid t (3*i+3) := by unfold Valid at *; omega
  have hS2 := hright _ hv2 (by omega)
  have hS3 := hright _ hv3 (by omega)
  intro x hx
  by_cases hlt : 3*i+1<x
  · exact hright x hx hlt
  · apply hc (3*i+2) (3*i+3) x hv2 hv3 hx hS2 hS3 (by omega) (by omega) (by omega)
    rw [dist_ordered (by omega : x<3*i+2),dist_ordered (by omega : x<3*i+3),h2,h3]
    omega

theorem pair_LC_full (hc : Closed t S) (hv1 : Valid t (3*i-1)) (hv0 : Valid t (3*i))
    (hL : S (3*i-1)) (hC : S (3*i)) : ∀ x, Valid t x → S x := by
  have h1 : height (3*i-1)=1 := by unfold height; split <;> omega
  have h0 : height (3*i)=0 := by unfold height; split <;> omega
  have hleft : ∀ w, Valid t w → w<3*i-1 → S w := by
    intro w hw hlt
    apply hc (3*i-1) (3*i) w hv1 hv0 hw hL hC (by omega) (by omega) (by omega)
    rw [dist_ordered hlt,dist_ordered (by omega : w<3*i),h1,h0]
    omega
  have hv2 : Valid t (3*i-3) := by unfold Valid at *; omega
  have hv3 : Valid t (3*i-2) := by unfold Valid at *; omega
  have hS2 := hleft _ hv2 (by omega)
  have hS3 := hleft _ hv3 (by omega)
  have e1 : 3*(i-1)=3*i-3 := by omega
  have e2 : 3*(i-1)+1=3*i-2 := by omega
  exact pair_CR_full (i:=i-1) hc (e1.symm ▸ hv2) (e2.symm ▸ hv3)
    (e1.symm ▸ hS2) (e2.symm ▸ hS3)

theorem pair_LR_full (hc : Closed t S) (hv1 : Valid t (3*i-1)) (hv2 : Valid t (3*i+1))
    (hL : S (3*i-1)) (hR : S (3*i+1)) : ∀ x, Valid t x → S x := by
  have h1 : height (3*i-1)=1 := by unfold height; split <;> omega
  have h2 : height (3*i+1)=1 := by unfold height; split <;> omega
  have hv0 : Valid t (3*i) := by unfold Valid at *; omega
  have hC : S (3*i) := by
    apply hc (3*i-1) (3*i+1) (3*i) hv1 hv2 hv0 hL hR (by omega) (by omega) (by omega)
    rw [dist_symm (3*i) (3*i-1),dist_ordered (by omega : 3*i-1<3*i),
      dist_ordered (by omega : 3*i<3*i+1),h1,h2]
    omega
  exact pair_CR_full hc hv0 hv2 hC hR

theorem at_most_one_per_group (hc : Closed t S) (hp : ∃ w, Valid t w ∧ ¬S w)
    (hs : Trit s) (hr : Trit r) (hv1 : Valid t (coord i s)) (hv2 : Valid t (coord i r))
    (hS1 : S (coord i s)) (hS2 : S (coord i r)) : s=r := by
  obtain ⟨w,hw,hnot⟩ := hp
  rcases hs with e | e | e <;> subst s <;> rcases hr with e | e | e <;> subst r <;> try rfl
  all_goals unfold coord at hv1 hv2 hS1 hS2
  all_goals try simp only [Int.add_zero] at hv1 hv2 hS1 hS2
  · exact False.elim (hnot (pair_LC_full hc hv1 hv2 hS1 hS2 w hw))
  · exact False.elim (hnot (pair_LR_full hc hv1 hv2 hS1 hS2 w hw))
  · exact False.elim (hnot (pair_LC_full hc hv2 hv1 hS2 hS1 w hw))
  · exact False.elim (hnot (pair_CR_full hc hv1 hv2 hS1 hS2 w hw))
  · exact False.elim (hnot (pair_LR_full hc hv2 hv1 hS2 hS1 w hw))
  · exact False.elim (hnot (pair_CR_full hc hv2 hv1 hS2 hS1 w hw))

theorem coordinate_unique (hs : Trit s) (hr : Trit r) (e : coord i s=coord j r) : i=j ∧ s=r := by
  unfold coord at e
  unfold Trit at hs hr
  omega

theorem coordinate_exists (hv : Valid t x) : ∃ i s : Int, 0≤i ∧ i≤t ∧ Trit s ∧ coord i s=x := by
  let i := (x+1)/3
  let s := x-3*i
  unfold Valid at hv
  refine ⟨i,s,?_,?_,?_,?_⟩ <;> dsimp [i,s]
  · omega
  · omega
  · unfold Trit; omega
  · unfold coord; omega

-- A finite sequence of distinct selected groups encodes exactly its coordinate set.
def Selected (n : Nat) (g : Nat → Int) (s : Nat → Int) (x : Int) : Prop :=
  ∃ j, j<n ∧ x=coord (g j) (s j)
def MidGroup (n : Nat) (g s : Nat → Int) : Prop :=
  ∀ i k, i<k → k<n → (g i+g k)%2=0 →
    ∃ j, j<n ∧ 2*g j=g i+g k ∧ s j=step (s i) (s k)

theorem closed_iff_midgroup (hs : StrictGroups n g) (ht : ∀ j, j<n → Trit (s j))
    (hv : ∀ j, j<n → Valid t (coord (g j) (s j))) :
    Closed t (Selected n g s) ↔ MidGroup n g s := by
  constructor
  · intro hc i k hik hkn hp
    have hin : i<n := by omega
    have hlt := hs i k hik hkn
    have hi := ht i hin
    have hk := ht k hkn
    let w := coord ((g i+g k)/2) (step (s i) (s k))
    have he := exact_midpoint hlt hi hk hp
    change coord (g i) (s i)<w ∧ w<coord (g k) (s k) ∧
      dist w (coord (g i) (s i))=dist w (coord (g k) (s k)) at he
    have hwi : Valid t w := by
      have hvi := hv i hin
      have hvk := hv k hkn
      unfold Valid at *; omega
    obtain ⟨j,hjn,hwj⟩ := hc _ _ w (hv i hin) (hv k hkn) hwi
      ⟨i,hin,rfl⟩ ⟨k,hkn,rfl⟩ (by omega) (by omega) (by omega) he.2.2
    have huniq := coordinate_unique (step_trit (s i) (s k)) (ht j hjn) hwj
    exact ⟨j,hjn,by omega,huniq.2.symm⟩
  · intro hm u v w hu hv' hw hSu hSv huv hwu hwv htie
    obtain ⟨i,hin,ei⟩ := hSu
    obtain ⟨k,hkn,ek⟩ := hSv
    subst u; subst v
    have hik : i≠k := by
      intro e; subst k; exact huv rfl
    have general : ∀ a b, a<b → b<n → w≠coord (g a) (s a) → w≠coord (g b) (s b) →
        dist w (coord (g a) (s a))=dist w (coord (g b) (s b)) → Selected n g s w := by
      intro a b hab hbn ha hb htab
      have hlt := hs a b hab hbn
      have hta := ht a (by omega)
      have htb := ht b hbn
      have hp := tie_parity hlt hta htb ha hb htab
      have huni := unique_midpoint hlt hta htb ha hb htab
      obtain ⟨j,hjn,hjg,hjs⟩ := hm a b hab hbn hp
      have ee : (g a+g b)/2=g j := by omega
      rw [ee,←hjs] at huni
      exact ⟨j,hjn,huni⟩
    by_cases hlt : i<k
    · exact general i k hlt hkn hwu hwv htie
    · exact general k i (by omega) hin hwv hwu htie.symm

theorem midgroup_implies_AP (hn : 2≤n) (hs : StrictGroups n g) (hm : MidGroup n g s) :
    ∃ d : Int, 0<d ∧ d%2=1 ∧ ∀ i, i<n → g i=g 0+(i:Int)*d := by
  apply groups_are_AP hn hs
  intro i k hi hk hp
  obtain ⟨j,hj,hgj,_⟩ := hm i k hi hk hp
  exact ⟨j,hj,hgj⟩

theorem ap_midpoint_eq {g : Nat → Int} (hg : ∀ i, i<n → g i=a+(i:Int)*d) (hd : d≠0)
    (hi : i<n) (hj : j<n) (hk : k<n) : 2*g j=g i+g k ↔ i+k=2*j := by
  rw [hg i hi,hg j hj,hg k hk,Int.mul_add,←Int.mul_assoc]
  constructor
  · intro e
    have e' : (2*(j:Int))*d=((i:Int)+(k:Int))*d := by rw [Int.add_mul]; omega
    have e'' := (Int.mul_eq_mul_right_iff hd).mp e'
    omega
  · intro e
    have ee : 2*(j:Int)=(i:Int)+(k:Int) := by omega
    rw [ee,Int.add_mul]; omega

theorem ap_parity {g : Nat → Int} (hg : ∀ i, i<n → g i=a+(i:Int)*d) (hd : d%2=1)
    (hi : i<n) (hk : k<n) : (g i+g k)%2=0 ↔ (i+k)%2=0 := by
  rw [hg i hi,hg k hk]
  have e : a+(i:Int)*d+(a+(k:Int)*d) = 2*a+((i:Int)+(k:Int))*d := by
    rw [Int.add_mul]; omega
  rw [e,Int.add_emod,Int.mul_emod 2 a 2,Int.mul_emod ((i:Int)+(k:Int)) d 2,hd]
  simp
  omega

theorem midgroup_iff_mid_on_AP (_hs : StrictGroups n g) (hg : ∀ i, i<n → g i=a+(i:Int)*d)
    (_hd : 0<d) (hodd : d%2=1) : MidGroup n g s ↔ Mid n s := by
  constructor
  · intro hm i j k hij hjk hkn he
    have hp : (g i+g k)%2=0 := (ap_parity (i:=i) (k:=k) hg hodd (by omega) hkn).mpr (by omega)
    obtain ⟨j',hj',hgj',hjs⟩ := hm i k (by omega) hkn hp
    have eq := (ap_midpoint_eq (i:=i) (j:=j') (k:=k) hg (by omega) (by omega) hj' hkn).mp hgj'
    have e : j'=j := by omega
    rwa [e] at hjs
  · intro hm i k hik hkn hp
    have he := (ap_parity (i:=i) (k:=k) hg hodd (by omega) hkn).mp hp
    let j := (i+k)/2
    have hij : i<j := by dsimp [j]; omega
    have hjk : j<k := by dsimp [j]; omega
    have e : i+k=2*j := by dsimp [j]; omega
    refine ⟨j,by omega,?_,hm i j k hij hjk hkn e⟩
    exact (ap_midpoint_eq (i:=i) (j:=j) (k:=k) hg (by omega) (by omega) (by omega) hkn).mpr e

theorem complete_coordinate_classification (hn : 3≤n) (hs : StrictGroups n g)
    (ht : ∀ j, j<n → Trit (s j)) (hv : ∀ j, j<n → Valid t (coord (g j) (s j))) :
    Closed t (Selected n g s) ↔
    (∃ d : Int, 0<d ∧ d%2=1 ∧ ∀ i, i<n → g i=g 0+(i:Int)*d) ∧ Shape n s := by
  rw [closed_iff_midgroup hs ht hv]
  constructor
  · intro hm
    obtain ⟨d,hd,hodd,hAP⟩ := midgroup_implies_AP (by omega) hs hm
    refine ⟨⟨d,hd,hodd,hAP⟩,?_⟩
    exact (word_classification hn ht).mp ((midgroup_iff_mid_on_AP hs hAP hd hodd).mp hm)
  · rintro ⟨⟨d,hd,hodd,hAP⟩,hshape⟩
    exact (midgroup_iff_mid_on_AP hs hAP hd hodd).mpr ((word_classification hn ht).mpr hshape)

#print axioms at_most_one_per_group
#print axioms coordinate_exists
#print axioms complete_coordinate_classification
end Snake14
