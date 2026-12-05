import Std

/-! Independent kernel-checked lemmas for the state-gradient proof of the
binomial-edge symbolic-square theorem and the sharper triangle-defect formula.
No Mathlib, no field characteristic restriction: value identities use a custom
abstract commutative additive group. The graph-theoretic and ideal-theoretic
reductions remain in the mathematical manuscript. -/
namespace NetSquareAgent23

-- Use integers for state totals, avoiding truncated subtraction.
def PairFeasible (b k C a z : Int) : Prop :=
  k - (b - 1) - C ≤ a + z ∧ a + z ≤ k - 1

theorem commonExtension (b k C s t : Int)
    (hC : 0 ≤ C) (hlo : k - (b - 1) - C ≤ s)
    (hhi : t ≤ k - 1) (_hst : s ≤ t) (hspan : t - s ≤ b - 2) :
    ∃ w : Int, 0 ≤ w ∧ w ≤ C ∧
      k - (b - 1) ≤ s + w ∧ t + w ≤ k - 1 := by
  by_cases h : k - (b - 1) - s ≤ 0
  · exact ⟨0, by omega, by omega, by omega, by omega⟩
  · exact ⟨k - (b - 1) - s, by omega, by omega, by omega, by omega⟩

-- All four tuples are simultaneously extendible in a block of size at least 4.
theorem adjacentRectangleExtension (b k C a z z' : Int)
    (hb : 4 ≤ b) (hC : 0 ≤ C) (hz : z ≤ z') (hzz : z' ≤ z + 1)
    (hlo : PairFeasible b k C a z)
    (hhi : PairFeasible b k C (a + 1) z') :
    ∃ w : Int, 0 ≤ w ∧ w ≤ C ∧
      (∀ a' z'' : Int, a ≤ a' → a' ≤ a+1 → z ≤ z'' → z'' ≤ z' →
        1 ≤ k-a'-z''-w ∧ k-a'-z''-w ≤ b-1) := by
  unfold PairFeasible at hlo hhi
  obtain ⟨w, hw0, hwC, hwl, hwu⟩ :=
    commonExtension b k C (a+z) (a+1+z') hC hlo.1 hhi.2 (by omega) (by omega)
  exact ⟨w, hw0, hwC, fun a' z'' ha' ha'' hz'' hz''' => ⟨by omega, by omega⟩⟩

-- The same-total multi-coordinate comparison in a triangle, or the adjacent
-- single-vertex comparison in any block of order at least 3.
theorem adjacentStateExtension (b k C s t : Int)
    (hb : 3 ≤ b) (hC : 0 ≤ C) (hst : s ≤ t) (hts : t ≤ s+1)
    (hlo : k-(b-1)-C ≤ s) (hhi : t ≤ k-1) :
    ∃ w : Int, 0 ≤ w ∧ w ≤ C ∧
      (1 ≤ k-s-w ∧ k-s-w ≤ b-1) ∧
      (1 ≤ k-t-w ∧ k-t-w ≤ b-1) := by
  obtain ⟨w, hw0, hwC, hwl, hwu⟩ :=
    commonExtension b k C s t hC hlo hhi hst (by omega)
  exact ⟨w, hw0, hwC, ⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩

-- For a triangle an actual consecutive 2x2 rectangle exists exactly at a
-- triple of lower endpoints whose sum is k-3 and whose coordinates have one
-- unused unit of capacity each. This is the defect index set in the paper.
def TriPair (k ci cj cl a b : Int) : Prop :=
  0 ≤ a ∧ a ≤ ci ∧ 0 ≤ b ∧ b ≤ cj ∧ PairFeasible 3 k cl a b

def TriRect (k ci cj cl a b : Int) : Prop :=
  TriPair k ci cj cl a b ∧ TriPair k ci cj cl (a+1) b ∧
  TriPair k ci cj cl a (b+1) ∧ TriPair k ci cj cl (a+1) (b+1)

theorem triRect_iff (k ci cj cl a b : Int) :
    TriRect k ci cj cl a b ↔
    0 ≤ a ∧ a < ci ∧ 0 ≤ b ∧ b < cj ∧
      0 ≤ k-3-a-b ∧ k-3-a-b < cl := by
  unfold TriRect TriPair PairFeasible
  omega

-- All six vertices of the cube except its bottom and top are feasible states.
theorem triangleMiddleCube (k a b c i j l : Int)
    (hbase : a+b+c=k-3) (_hi : 0≤i ∧ i≤1) (_hj : 0≤j ∧ j≤1)
    (_hl : 0≤l ∧ l≤1) (hs : 1≤i+j+l ∧ i+j+l≤2) :
    1 ≤ k-(a+i)-(b+j)-(c+l) ∧ k-(a+i)-(b+j)-(c+l) ≤ 2 := by
  omega

-- A product of integer intervals realizes every total between zero and total
-- capacity. Use a list representation to make the arbitrary-number-of-groups
-- assumption explicit.
def Bounded : List Nat → List Nat → Prop
  | [], [] => True
  | c::cs, a::as => a ≤ c ∧ Bounded cs as
  | _, _ => False

theorem boxRealization (cs : List Nat) (s : Nat) (h : s ≤ cs.sum) :
    ∃ as : List Nat, Bounded cs as ∧ as.sum=s := by
  induction cs generalizing s with
  | nil =>
    exact ⟨[], trivial, by simpa using (Nat.eq_zero_of_le_zero h).symm⟩
  | cons c cs ih =>
    simp only [List.sum_cons] at h
    let a := min c s
    have ha : a ≤ c := Nat.min_le_left c s
    have has : a ≤ s := Nat.min_le_right c s
    have hrest : s-a ≤ cs.sum := by
      by_cases hcs : c ≤ s
      · have : a=c := Nat.min_eq_left hcs
        omega
      · have : a=s := Nat.min_eq_right (by omega)
        omega
    obtain ⟨as, hb, hs⟩ := ih (s-a) hrest
    exact ⟨a::as, ⟨ha,hb⟩, by simp only [List.sum_cons,hs]; omega⟩

-- Custom group, kept deliberately independent of Mathlib and characteristic.
class AddAb (A : Type u) extends Add A, Zero A, Neg A where
  assoc : ∀ a b c : A, (a+b)+c=a+(b+c)
  comm : ∀ a b : A, a+b=b+a
  zero_add : ∀ a : A, 0+a=a
  neg_add : ∀ a : A, -a+a=0

variable {A : Type u} [AddAb A]

instance : Std.Associative (fun a b : A => a+b) := ⟨AddAb.assoc⟩
instance : Std.Commutative (fun a b : A => a+b) := ⟨AddAb.comm⟩

theorem add_zero (a : A) : a+0=a := by rw [AddAb.comm a 0, AddAb.zero_add]
theorem add_neg (a : A) : a+(-a)=0 := by rw [AddAb.comm a (-a), AddAb.neg_add]

def diff (a b : A) : A := a + -b

theorem cancel_left {a b c : A} (h : a+b=a+c) : b=c := by
  have h' := congrArg (fun x => -a+x) h
  simp only [← AddAb.assoc, AddAb.neg_add, AddAb.zero_add] at h'
  exact h'

theorem cancel_right {a b c : A} (h : b+a=c+a) : b=c := by
  apply cancel_left (a:=a)
  simpa only [AddAb.comm a b, AddAb.comm a c] using h

theorem diff_add (a b : A) : diff a b+b=a := by
  unfold diff
  rw [AddAb.assoc, AddAb.neg_add, add_zero]

theorem diff_of_add {a b c : A} (h : c+b=a) : diff a b=c := by
  apply cancel_right (a:=b)
  rw [diff_add, h]

theorem diff_eq_iff (a b c d : A) : diff a b=diff c d ↔ a+d=c+b := by
  constructor
  · intro h
    calc
      a+d = (diff a b+b)+d := by rw [diff_add]
      _ = (diff c d+d)+b := by rw [h]; ac_rfl
      _ = c+b := by rw [diff_add]
  · intro h
    apply cancel_right (a:=b+d)
    calc
      diff a b+(b+d) = a+d := by rw [← AddAb.assoc, diff_add]
      _ = c+b := h
      _ = diff c d+(b+d) := by
        rw [AddAb.comm b d, ← AddAb.assoc, diff_add]

theorem diff_zero_iff (a b : A) : diff a b=0 ↔ a=b := by
  constructor
  · intro h
    have := diff_add a b
    rw [h, AddAb.zero_add] at this
    exact this.symm
  · intro h
    rw [h]
    unfold diff
    exact add_neg b

-- Equality of the two opposite mixed differences, deduced from four
-- feasible cycle equations. The unused edge terms are arbitrary u and v.
-- This is over every commutative additive group, not just characteristic 0.
theorem triangleRectangleTransport
    (a00 a10 a01 a11 c00 c10 c01 c11 u v : A)
    (h001 : a00+u+c10=0) (h101 : a10+u+c11=0)
    (h010 : a01+v+c00=0) (h110 : a11+v+c01=0) :
    diff (a11+a00) (a10+a01) = diff (c11+c00) (c10+c01) := by
  apply (diff_eq_iff _ _ _ _).2
  apply cancel_right (a:=u+v)
  calc
    ((a11+a00)+(c10+c01))+(u+v) = (a00+u+c10)+(a11+v+c01) := by ac_rfl
    _ = 0 := by rw [h001,h110,AddAb.zero_add]
    _ = (a10+u+c11)+(a01+v+c00) := by rw [h101,h010,AddAb.zero_add]
    _ = ((c11+c00)+(a10+a01))+(u+v) := by ac_rfl

-- Mixed difference zero is equivalent to identical successive row increments.
theorem rectangleZero_iff (a00 a10 a01 a11 : A) :
    diff (a11+a00) (a10+a01)=0 ↔ diff a11 a01=diff a10 a00 := by
  rw [diff_zero_iff, diff_eq_iff]

-- A constant-on-interval lemma, used twice in band separability.
omit [AddAb A] in
theorem intervalConstant (f : Nat → A) (a b : Nat) (hab : a≤b)
    (h : ∀ i, a≤i → i<b → f (i+1)=f i) : f a=f b := by
  induction b with
  | zero =>
    have heq : a=0 := by omega
    rw [heq]
  | succ b ih =>
    by_cases h' : a=b+1
    · rw [h']
    · have hle : a≤b := by omega
      calc
        f a = f b := ih hle (fun i hi hib => h i hi (by omega))
        _ = f (b+1) := (h b hle (by omega)).symm

-- The rectangle domains used in the proof are convex bands of a grid.
def Band (L U : Int) (ca cb a b : Nat) : Prop :=
  a ≤ ca ∧ b ≤ cb ∧ L ≤ (a:Int)+(b:Int) ∧ (a:Int)+(b:Int) ≤ U

theorem bandColumnConvex (L U : Int) (ca cb a b₁ b₂ b : Nat)
    (h₁ : Band L U ca cb a b₁) (h₂ : Band L U ca cb a b₂)
    (hl : b₁≤b) (hu : b≤b₂) : Band L U ca cb a b := by
  unfold Band at *; omega

theorem bandRowConvex (L U : Int) (ca cb a₁ a₂ a b : Nat)
    (h₁ : Band L U ca cb a₁ b) (h₂ : Band L U ca cb a₂ b)
    (hl : a₁≤a) (hu : a≤a₂) : Band L U ca cb a b := by
  unfold Band at *; omega

theorem bandRowIncrement (L U : Int) (ca cb : Nat) (g : Nat → Nat → A)
    (hrect : ∀ a b,
      Band L U ca cb a b → Band L U ca cb (a+1) b →
      Band L U ca cb a (b+1) → Band L U ca cb (a+1) (b+1) →
      diff (g (a+1) (b+1)+g a b) (g (a+1) b+g a (b+1))=0)
    (a b₁ b₂ : Nat) (h₁ : Band L U ca cb a b₁)
    (h₁' : Band L U ca cb (a+1) b₁) (h₂ : Band L U ca cb a b₂)
    (h₂' : Band L U ca cb (a+1) b₂) :
    diff (g (a+1) b₁) (g a b₁) = diff (g (a+1) b₂) (g a b₂) := by
  have inc : ∀ (lo hi : Nat), lo≤hi →
      Band L U ca cb a lo → Band L U ca cb (a+1) lo →
      Band L U ca cb a hi → Band L U ca cb (a+1) hi →
      diff (g (a+1) lo) (g a lo) = diff (g (a+1) hi) (g a hi) := by
    intro lo hi hloh h1 h1' h2 h2'
    apply intervalConstant (fun b => diff (g (a+1) b) (g a b)) lo hi hloh
    intro i hlo hhi
    apply (rectangleZero_iff _ _ _ _).1
    apply hrect a i
    · exact bandColumnConvex L U ca cb a lo hi i h1 h2 hlo (by omega)
    · exact bandColumnConvex L U ca cb (a+1) lo hi i h1' h2' hlo (by omega)
    · exact bandColumnConvex L U ca cb a lo hi (i+1) h1 h2 (by omega) (by omega)
    · exact bandColumnConvex L U ca cb (a+1) lo hi (i+1) h1' h2' (by omega) (by omega)
  by_cases h : b₁≤b₂
  · exact inc b₁ b₂ h h₁ h₁' h₂ h₂'
  · exact (inc b₂ b₁ (by omega) h₂ h₂' h₁ h₁').symm

def scanPrefix (d : Nat → A) : Nat → A
  | 0 => 0
  | n+1 => scanPrefix d n + d n

theorem scanPrefixStep (d : Nat → A) (n : Nat) :
    diff (scanPrefix d (n+1)) (scanPrefix d n)=d n := by
  apply diff_of_add
  rw [scanPrefix, AddAb.comm]

-- Full scalar band separability, allowing all capacities and any integer
-- lower/upper sums. Choice merely selects arbitrary feasible rows/columns;
-- no division, averaging, or field characteristic assumption.
theorem bandSeparable (L U : Int) (ca cb : Nat) (g : Nat → Nat → A)
    (hrect : ∀ a b,
      Band L U ca cb a b → Band L U ca cb (a+1) b →
      Band L U ca cb a (b+1) → Band L U ca cb (a+1) (b+1) →
      diff (g (a+1) (b+1)+g a b) (g (a+1) b+g a (b+1))=0) :
    ∃ p q : Nat → A, ∀ a b, Band L U ca cb a b → g a b=p a+q b := by
  classical
  let d : Nat → A := fun a => if h : ∃ b, Band L U ca cb a b ∧ Band L U ca cb (a+1) b
    then diff (g (a+1) (Classical.choose h)) (g a (Classical.choose h)) else 0
  let p := scanPrefix d
  have hd : ∀ a b, Band L U ca cb a b → Band L U ca cb (a+1) b →
      d a=diff (g (a+1) b) (g a b) := by
    intro a b hab hab'
    have he : ∃ b, Band L U ca cb a b ∧ Band L U ca cb (a+1) b := ⟨b,hab,hab'⟩
    dsimp [d]
    rw [dite_eq_left he]
    exact bandRowIncrement L U ca cb g hrect a (Classical.choose he) b
      (Classical.choose_spec he).1 (Classical.choose_spec he).2 hab hab'
  have hstep : ∀ a b, Band L U ca cb a b → Band L U ca cb (a+1) b →
      diff (g (a+1) b) (p (a+1))=diff (g a b) (p a) := by
    intro a b h1 h2
    have hh : diff (g (a+1) b) (g a b)=diff (p (a+1)) (p a) := by
      calc
        diff (g (a+1) b) (g a b) = d a := (hd a b h1 h2).symm
        _ = diff (p (a+1)) (p a) := (scanPrefixStep d a).symm
    apply (diff_eq_iff _ _ _ _).2
    rw [AddAb.comm (g a b) (p (a+1))]
    exact (diff_eq_iff _ _ _ _).1 hh
  have hcol : ∀ a a' b, Band L U ca cb a b → Band L U ca cb a' b →
      diff (g a b) (p a)=diff (g a' b) (p a') := by
    intro a a' b ha ha'
    have hc : ∀ lo hi, lo≤hi → Band L U ca cb lo b → Band L U ca cb hi b →
        diff (g lo b) (p lo)=diff (g hi b) (p hi) := by
      intro lo hi hle h1 h2
      apply intervalConstant (fun i => diff (g i b) (p i)) lo hi hle
      intro i hil hih
      exact hstep i b (bandRowConvex L U ca cb lo hi i b h1 h2 hil (by omega))
        (bandRowConvex L U ca cb lo hi (i+1) b h1 h2 (by omega) (by omega))
    by_cases h : a≤a'
    · exact hc a a' h ha ha'
    · exact (hc a' a (by omega) ha' ha).symm
  let q : Nat → A := fun b => if h : ∃ a, Band L U ca cb a b
    then diff (g (Classical.choose h) b) (p (Classical.choose h)) else 0
  refine ⟨p,q,?_⟩
  intro a b hab
  have he : ∃ a, Band L U ca cb a b := ⟨a,hab⟩
  have hq : q b=diff (g a b) (p a) := by
    dsimp [q]
    rw [dite_eq_left he]
    exact hcol (Classical.choose he) a b (Classical.choose_spec he) hab
  rw [hq, AddAb.comm (p a), diff_add]

#print axioms commonExtension
#print axioms adjacentRectangleExtension
#print axioms adjacentStateExtension
#print axioms triRect_iff
#print axioms triangleMiddleCube
#print axioms boxRealization
#print axioms triangleRectangleTransport
#print axioms bandSeparable

end NetSquareAgent23
