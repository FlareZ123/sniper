import Std
namespace Tail26Kernel
set_option linter.unusedSimpArgs false

def Span : List Nat → Nat → Prop
  | [], y => y = 0
  | x::xs, y => Span xs y ∨ Span xs (y ^^^ x)

def Indep : List Nat → Prop
  | [] => True
  | x::xs => Indep xs ∧ ¬ Span xs x

def clear (x k y : Nat) : Nat := if y.testBit k then y ^^^ x else y

theorem clear_zero (x k : Nat) : clear x k 0 = 0 := by simp [clear]
theorem clear_xor (x k a b : Nat) : clear x k (a ^^^ b) = clear x k a ^^^ clear x k b := by
  unfold clear
  rw [Nat.testBit_xor]
  cases ha : a.testBit k <;> cases hb : b.testBit k <;>
    simp [ha, hb] <;> apply Nat.eq_of_testBit_eq <;> intro i <;>
    simp only [Nat.testBit_xor] <;>
    cases a.testBit i <;> cases b.testBit i <;> cases x.testBit i <;> decide

theorem span_clear (x k : Nat) (xs : List Nat) (y : Nat) (h : Span xs y) :
    Span (xs.map (clear x k)) (clear x k y) := by
  induction xs generalizing y with
  | nil => simp only [Span, List.map_nil] at h ⊢; rw [h, clear_zero]
  | cons a xs ih =>
    simp only [Span, List.map_cons] at h ⊢
    rcases h with h | h
    · exact Or.inl (ih y h)
    · exact Or.inr (by rw [← clear_xor]; exact ih (y ^^^ a) h)

theorem indep_of_map (x k : Nat) (xs : List Nat) (h : Indep (xs.map (clear x k))) :
    Indep xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    simp only [List.map_cons, Indep] at h ⊢
    exact ⟨ih h.1, fun hs => h.2 (span_clear x k xs a hs)⟩

theorem clear_injective_on_span (x k : Nat) (xs : List Nat)
    (hi : Indep (xs.map (clear x k))) (y : Nat) (hs : Span xs y)
    (hy : clear x k y = 0) : y = 0 := by
  induction xs generalizing y with
  | nil => exact hs
  | cons a xs ih =>
    simp only [Span] at hs
    simp only [List.map_cons, Indep] at hi
    rcases hs with hs | hs
    · exact ih hi.1 y hs hy
    · have h := span_clear x k xs (y ^^^ a) hs
      rw [clear_xor, hy, Nat.zero_xor] at h
      exact False.elim (hi.2 h)

def independentFuel : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | k+1, x::xs => if x = 0 then false else independentFuel k (xs.map (clear x x.log2))

def independent (xs : List Nat) : Bool := independentFuel xs.length xs

theorem independentFuel_sound (k : Nat) (xs : List Nat)
    (h : independentFuel k xs = true) : Indep xs := by
  induction k generalizing xs with
  | zero => cases xs <;> simp [independentFuel, Indep] at h ⊢
  | succ k ih =>
    cases xs with
    | nil => trivial
    | cons x xs =>
      by_cases hx : x = 0
      · simp [independentFuel, hx] at h
      · simp only [independentFuel, if_neg hx] at h
        have hi := ih _ h
        refine ⟨indep_of_map x x.log2 xs hi, ?_⟩
        intro hs
        have hz : clear x x.log2 x = 0 := by simp [clear, Nat.testBit_log2 hx]
        exact hx (clear_injective_on_span x x.log2 xs hi x hs hz)

theorem independent_sound (xs : List Nat) (h : independent xs = true) : Indep xs :=
  independentFuel_sound xs.length xs h

def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || a.log2 < b.log2 then a
      else premFuel k (a ^^^ (b <<< (a.log2 - b.log2))) b
def prem (a b : Nat) : Nat := premFuel (a.log2 + 1) a b
-- Sequential multiplication by T uses at most one reduction per step.
def next (p b : Nat) : Nat :=
  let c := b <<< 1
  if c.testBit p.log2 then c ^^^ p else c

def colsAux (p : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, b => b :: colsAux p n (next p b)
def cols (n p b : Nat) : List Nat := colsAux p n (prem b p)

def spanList : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := spanList bs; v ++ v.map (· ^^^ b)
def pairs (B : List Nat) : List (Nat × Nat) :=
  let S := spanList B
  S.flatMap fun b => (S.filter fun c => b != 0 && b < c && c < (b ^^^ c)).map fun c => (b,c)
structure Record where
  m : Nat
  p : Nat
  B : List Nat
  deriving Repr

def r53 : Record := ⟨53,0x265b2d4d2dd3b1,[1,88408858,176817664,353635454,707270888]⟩
def r57 : Record := ⟨57,0x2710c46afa6dc41,[1,472561946,945123840,1890247806,3780495592]⟩
def r59 : Record := ⟨59,0x891e76897d87ead,[1,1012199186,2024398352,4048796766,8097593512]⟩
def r61 : Record := ⟨61,0x2f14c45a1afcee2d,[1,1772033378,3544066800,7088133534,14176267048]⟩
def records : List Record := [r53,r57,r59,r61]

def pairCols (r : Record) (bc : Nat × Nat) : List Nat :=
  cols ((r.m-1)/2) r.p bc.1 ++ cols ((r.m-1)/2) r.p bc.2

def rankOK (r : Record) : Bool := (pairs r.B).all (fun bc => independent (pairCols r bc))
set_option maxRecDepth 100000
set_option maxHeartbeats 0

end Tail26Kernel
