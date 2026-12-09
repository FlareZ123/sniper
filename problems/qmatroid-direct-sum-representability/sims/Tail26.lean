import Std
namespace Tail26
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

def linComb : List Nat → List Bool → Nat
  | x::xs, b::bs => (if b then x else 0) ^^^ linComb xs bs
  | _, _ => 0

theorem linComb_span (xs : List Nat) (bs : List Bool)
    (hl : bs.length = xs.length) : Span xs (linComb xs bs) := by
  induction xs generalizing bs with
  | nil => simp [Span, linComb]
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have ht := ih bs (by simpa using hl)
      cases b with
      | false => exact Or.inl (by simpa [linComb] using ht)
      | true =>
        apply Or.inr
        simp only [linComb, if_true]
        rw [Nat.xor_comm x (linComb xs bs), Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
        exact ht

theorem indep_zero_coefficients (xs : List Nat) (bs : List Bool)
    (hi : Indep xs) (hl : bs.length = xs.length)
    (hz : linComb xs bs = 0) : bs.all (fun b => !b) = true := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have hl' : bs.length = xs.length := by simpa using hl
      rcases hi with ⟨hit, hin⟩
      cases b with
      | false => simpa [linComb] using ih bs hit hl' (by simpa [linComb] using hz)
      | true =>
        have hzero : x ^^^ linComb xs bs = 0 := by simpa [linComb] using hz
        have he : linComb xs bs = x := by
          calc
            linComb xs bs = x ^^^ (x ^^^ linComb xs bs) := by simp [← Nat.xor_assoc]
            _ = x := by rw [hzero, Nat.xor_zero]
        exact False.elim (hin (he ▸ linComb_span xs bs hl'))

-- Polynomial encodings over F2; low bit is constant coefficient.
def pdeg (a : Nat) : Nat := a.log2
def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || pdeg a < pdeg b then a
      else premFuel k (a ^^^ (b <<< (pdeg a - pdeg b))) b
def prem (a b : Nat) : Nat := premFuel (pdeg a + 1) a b
def pgcdFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b == 0 then a else pgcdFuel k b (prem a b)
def pgcd (a b : Nat) : Nat := pgcdFuel (pdeg a + pdeg b + 3) a b
def squareFuel : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, a => (a % 2) + 4 * squareFuel k (a >>> 1)
def psquare (a : Nat) : Nat := squareFuel (pdeg a + 1) a
def irredLoop (p : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | k+1, x => let y := prem (psquare x) p
      pgcd p (y ^^^ 2) == 1 && irredLoop p k y
def irred (m p : Nat) : Bool := p % 2 == 1 && pdeg p == m && irredLoop p (m/2) 2

def spanList : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := spanList bs; v ++ v.map (· ^^^ b)
def pairs (B : List Nat) : List (Nat × Nat) :=
  let S := spanList B
  S.flatMap fun b => (S.filter fun c => b != 0 && b < c && c < (b ^^^ c)).map fun c => (b,c)
def cols (n p b : Nat) : List Nat :=
  (List.range n).map fun i => prem (b <<< i) p
structure Record where
  m : Nat
  p : Nat
  B : List Nat
  deriving Repr

def records : List Record := [
  ⟨53,0x265b2d4d2dd3b1,[1,88408858,176817664,353635454,707270888]⟩,
  ⟨57,0x2710c46afa6dc41,[1,472561946,945123840,1890247806,3780495592]⟩,
  ⟨59,0x891e76897d87ead,[1,1012199186,2024398352,4048796766,8097593512]⟩,
  ⟨61,0x2f14c45a1afcee2d,[1,1772033378,3544066800,7088133534,14176267048]⟩
]
def pairCols (r : Record) (bc : Nat × Nat) : List Nat :=
  cols ((r.m-1)/2) r.p bc.1 ++ cols ((r.m-1)/2) r.p bc.2

def shape (r : Record) : Bool := r.m % 2 == 1 && r.B.length == 5 &&
  (spanList r.B).eraseDups.length == 32 && (spanList r.B).all (· < 2^r.m) &&
  (pairs r.B).length == 155

def coverage : Bool := (List.range 10).all fun k =>
  let m := 53+k
  if m%2 == 1 then m%5 == 0 || m%7 == 0 || records.any (fun r => r.m == m) else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shape_checked : records.length = 4 ∧ records.all shape = true ∧ coverage = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem irred_checked : records.all (fun r => irred r.m r.p) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ranks_checked : records.all (fun r => (pairs r.B).all (fun bc => independent (pairCols r bc))) = true := by native_decide

theorem pair_independent (r : Record) (hr : r ∈ records) (bc : Nat × Nat)
    (hb : bc ∈ pairs r.B) : Indep (pairCols r bc) :=
  independent_sound _ (List.all_eq_true.mp (List.all_eq_true.mp ranks_checked r hr) bc hb)

theorem pair_no_nonzero_coefficients (r : Record) (hr : r ∈ records) (bc : Nat × Nat)
    (hb : bc ∈ pairs r.B) (bs : List Bool) (hl : bs.length = (pairCols r bc).length)
    (hz : linComb (pairCols r bc) bs = 0) : bs.all (fun b => !b) = true :=
  indep_zero_coefficients _ _ (pair_independent r hr bc hb) hl hz

#print axioms shape_checked
#print axioms irred_checked
#print axioms ranks_checked
#print axioms pair_no_nonzero_coefficients
end Tail26
