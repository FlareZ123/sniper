import Std

namespace PlanarSections33

-- All-length exact finite binary prefixes. Real series passage is separate.
def bit (b : Bool) : Nat := if b then 1 else 0
def pref (f : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => 2 * pref f n + bit (f n)

theorem bit_le (b : Bool) : bit b ≤ 1 := by cases b <;> decide

theorem bit_complement (b : Bool) : bit (!b) + bit b = 1 := by cases b <;> decide

theorem pow_pos (n : Nat) : 0 < 2 ^ n := by exact Nat.pow_pos (by decide)

theorem pref_lt (f : Nat → Bool) (n : Nat) : pref f n < 2 ^ n := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    rw [pref, Nat.pow_succ]
    have hb := bit_le (f n)
    omega

theorem complement_prefix (f : Nat → Bool) (n : Nat) :
    pref (fun i => !(f i)) n + pref f n + 1 = 2 ^ n := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    rw [pref, pref, Nat.pow_succ]
    have hb := bit_complement (f n)
    omega

-- Exact integer-scaled coordinates at level n, with denominator 2^n.
-- The chosen leading vector is g in {0,1}; tail choices are a,b.
def X (D g a b : Int) := g*D+a+2*b
def Y (D g a b : Int) := -g*D+a+b

-- An infinite zero-height sum has 0 <= D-a-b <= 2 at every prefix
-- when g=1. The error in x-(2+beta) is exactly the y-error.
theorem xy_identity (D g a b : Int) : X D g a b = 2*g*D+b+Y D g a b := by
  unfold X Y
  rw [Int.mul_assoc, Int.neg_mul]
  omega

theorem zero_cut_prefix_bounds (D a b : Int) (hD : 0 < D)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (haD : a < D) (hbD : b < D)
    (hlo : -2 ≤ Y D 1 a b) (hhi : Y D 1 a b ≤ 0) :
    2*D-2 ≤ X D 1 a b ∧ X D 1 a b < 3*D := by
  simp [X, Y] at *
  omega

theorem gate_absent (D a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hy : Y D 0 a b ≤ 0) : X D 0 a b = 0 := by
  simp [X, Y] at *
  omega

theorem complement_construct (D b : Int) (hD : 0 < D)
    (hb : 0 ≤ b) (hbD : b < D) :
    ∃ a : Int, 0 ≤ a ∧ a < D ∧ Y D 1 a b = -1 ∧
      X D 1 a b = 2*D+b-1 := by
  refine ⟨D-1-b, ?_, ?_, ?_, ?_⟩ <;> (try simp only [X,Y,Int.one_mul,Int.neg_mul]) <;> omega

-- Gap geometry with an integer clearing of denominators: a < b,
-- slope numerator p>0, denominator q>0. A nonzero small displacement
-- has x in the gap on the left, or y in the gap on the right.
theorem transverse_gap (a b p q t : Int) (hab : a < b)
    (hp : 0 < p) (hq : 0 < q) (ht : t ≠ 0)
    (hl : (a-b)*q < t) (hr : p*t < (b-a)*q) :
    (a*q < b*q+t ∧ b*q+t < b*q) ∨
    (a*q < a*q+p*t ∧ a*q+p*t < b*q) := by
  by_cases hn : t < 0
  · left
    constructor
    · have h := Int.sub_mul a b q
      omega
    · omega
  · right
    have htpos : 0 < t := by omega
    have hpt : 0 < p*t := Int.mul_pos hp htpos
    have h := Int.sub_mul b a q
    omega

-- A minimal abstract topology sufficient for the finite-prefix/tail proof.
abbrev S (α : Type) := α → Prop

def incl {α : Type} (A B : S α) : Prop := ∀ x, A x → B x

def IntAt {α : Type} (O : S α → Prop) (A : S α) (x : α) : Prop :=
  ∃ U : S α, O U ∧ U x ∧ incl U A

def ClAt {α : Type} (O : S α → Prop) (A : S α) (x : α) : Prop :=
  ∀ U : S α, O U → U x → ∃ z, U z ∧ A z

def EmptyInt {α : Type} (O : S α → Prop) (A : S α) : Prop :=
  ∀ x, ¬ IntAt O A x

def IsClosed {α : Type} (O : S α → Prop) (A : S α) : Prop :=
  O (fun x => ¬ A x)

def listUnion {α : Type} (L : List (S α)) : S α :=
  fun x => ∃ A, A ∈ L ∧ A x

-- No Baire theorem is needed for a finite union of closed sets.
theorem open_avoid_one {α : Type} {O : S α → Prop}
    (inter : ∀ U V : S α, O U → O V → O (fun x => U x ∧ V x))
    {A U : S α} (hc : IsClosed O A) (he : EmptyInt O A)
    (hU : O U) (hne : ∃ x, U x) :
    ∃ V : S α, O V ∧ (∃ x, V x) ∧ incl V U ∧ (∀ x, V x → ¬ A x) := by
  classical
  have hw : ∃ x, U x ∧ ¬ A x := by
    apply Classical.byContradiction
    intro h
    have hincl : incl U A := by
      intro x hx
      apply Classical.byContradiction
      intro ha
      exact h ⟨x,hx,ha⟩
    obtain ⟨x,hx⟩ := hne
    exact he x ⟨U,hU,hx,hincl⟩
  exact ⟨fun x => U x ∧ ¬ A x, inter U (fun x => ¬ A x) hU hc,
    hw, fun _ h => h.1, fun _ h => h.2⟩

theorem finite_avoid {α : Type} {O : S α → Prop}
    (inter : ∀ U V : S α, O U → O V → O (fun x => U x ∧ V x))
    (L : List (S α))
    (hL : ∀ A, A ∈ L → IsClosed O A ∧ EmptyInt O A)
    (U : S α) (hU : O U) (hne : ∃ x, U x) :
    ∃ x, U x ∧ ¬ listUnion L x := by
  induction L generalizing U with
  | nil =>
    obtain ⟨x,hx⟩ := hne
    refine ⟨x,hx,?_⟩
    simp [listUnion]
  | cons A L ih =>
    have hA := hL A (by simp)
    obtain ⟨V,hV,hVne,hVU,hVA⟩ := open_avoid_one inter hA.1 hA.2 hU hne
    obtain ⟨x,hx,hn⟩ := ih (fun B hB => hL B (by simp [hB])) V hV hVne
    refine ⟨x,hVU x hx,?_⟩
    intro hu
    obtain ⟨B,hB,hBx⟩ := hu
    simp only [List.mem_cons] at hB
    rcases hB with h | h
    · subst B
      exact hVA x hx hBx
    · exact hn ⟨B,h,hBx⟩

theorem finite_union_emptyInt {α : Type} {O : S α → Prop}
    (inter : ∀ U V : S α, O U → O V → O (fun x => U x ∧ V x))
    (L : List (S α))
    (hL : ∀ A, A ∈ L → IsClosed O A ∧ EmptyInt O A) :
    EmptyInt O (listUnion L) := by
  intro x hx
  obtain ⟨U,hU,hx,hsub⟩ := hx
  obtain ⟨z,hz,hn⟩ := finite_avoid inter L hL U hU ⟨x,hx⟩
  exact hn (hsub z hz)

-- Exact abstract regular-closedness conclusion. Each piece at level n is
-- a translate of a common tail. All are closed, and if one has interior
-- all do (homeomorphic translations). The small-piece axiom expresses
-- the diameter -> 0 property in neighborhoods, not the desired conclusion.
theorem prefix_tail_dichotomy {α : Type} {O : S α → Prop}
    (inter : ∀ U V : S α, O U → O V → O (fun x => U x ∧ V x))
    (A : S α) (hc : IsClosed O A)
    (pieces : Nat → List (S α))
    (cover : ∀ n x, A x ↔ listUnion (pieces n) x)
    (closedPieces : ∀ n B, B ∈ pieces n → IsClosed O B)
    (sameInt : ∀ n B C, B ∈ pieces n → C ∈ pieces n →
       (∃ x, IntAt O B x) → ∃ x, IntAt O C x)
    (small : ∀ x, A x → ∀ U : S α, O U → U x →
       ∃ n B, B ∈ pieces n ∧ B x ∧ incl B U) :
    EmptyInt O A ∨ (∀ x, A x ↔ ClAt O (IntAt O A) x) := by
  classical
  by_cases he : EmptyInt O A
  · exact Or.inl he
  · right
    have ha : ∃ x, IntAt O A x := by
      apply Classical.byContradiction
      intro h
      exact he (fun x hx => h ⟨x,hx⟩)
    have hp : ∀ n B, B ∈ pieces n → ∃ z, IntAt O B z := by
      intro n B hB
      apply Classical.byContradiction
      intro hnone
      have hAll : ∀ C, C ∈ pieces n → IsClosed O C ∧ EmptyInt O C := by
        intro C hC
        refine ⟨closedPieces n C hC, ?_⟩
        intro z hz
        exact hnone (sameInt n C B hC hB ⟨z,hz⟩)
      obtain ⟨x,U,hU,hx,hsub⟩ := ha
      have hbad := finite_union_emptyInt inter (pieces n) hAll
      exact hbad x ⟨U,hU,hx,fun z hz => (cover n z).mp (hsub z hz)⟩
    intro x
    constructor
    · intro hx U hU hUx
      obtain ⟨n,B,hB,_,hBU⟩ := small x hx U hU hUx
      obtain ⟨z,V,hV,hVz,hVB⟩ := hp n B hB
      refine ⟨z,hBU z (hVB z hVz), V,hV,hVz,?_⟩
      intro t ht
      exact (cover n t).mpr ⟨B,hB,hVB t ht⟩
    · intro hx
      apply Classical.byContradiction
      intro hnot
      obtain ⟨z,hz, V,hV,hVz,hVA⟩ := hx (fun y => ¬ A y) hc hnot
      exact hz (hVA z hVz)

#print axioms pref_lt
#print axioms complement_prefix
#print axioms xy_identity
#print axioms zero_cut_prefix_bounds
#print axioms gate_absent
#print axioms complement_construct
#print axioms transverse_gap
#print axioms prefix_tail_dichotomy
end PlanarSections33
