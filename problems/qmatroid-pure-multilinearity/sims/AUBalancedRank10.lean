import Std

namespace AUBalancedRank10

-- Dot product over F2; unbounded Nat is just a packed bit vector.
def dot : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | n+1, h, v => (h.testBit n && v.testBit n) ^^ dot n h v

theorem dot_zero_left (n v : Nat) : dot n 0 v = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [dot, ih]

theorem dot_zero_right (n h : Nat) : dot n h 0 = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [dot, ih]

theorem dot_xor_left (n a b v : Nat) :
    dot n (a ^^^ b) v = (dot n a v ^^ dot n b v) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, Nat.testBit_xor, Bool.and_xor_distrib_right, ih]
    rw [Bool.xor_assoc, ← Bool.xor_assoc (b.testBit n && v.testBit n),
      Bool.xor_comm (b.testBit n && v.testBit n), Bool.xor_assoc, ← Bool.xor_assoc]

theorem dot_xor_right (n h a b : Nat) :
    dot n h (a ^^^ b) = (dot n h a ^^ dot n h b) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, Nat.testBit_xor, Bool.and_xor_distrib_left, ih]
    rw [Bool.xor_assoc, ← Bool.xor_assoc (h.testBit n && b.testBit n),
      Bool.xor_comm (h.testBit n && b.testBit n), Bool.xor_assoc, ← Bool.xor_assoc]

-- Columns of a completely arbitrary binary-linear map. No field linearity.
def eval : List Nat → Nat → Nat → Nat
  | [], _, _ => 0
  | c::cs, t, i => (if t.testBit i then c else 0) ^^^ eval cs t (i+1)

structure Eqn where
  t : Nat
  h : Nat
  c : Bool
  deriving Repr

def lhs (es : List Eqn) (cols : List Nat) (i : Nat) : Bool :=
  es.foldr (fun e v => dot 12 e.h (eval cols e.t i) ^^ v) false

def rhs (es : List Eqn) : Bool := es.foldr (fun e v => e.c ^^ v) false

def rowSum (es : List Eqn) (i : Nat) : Nat :=
  es.foldr (fun e v => (if e.t.testBit i then e.h else 0) ^^^ v) 0

theorem lhs_nil_cols (es : List Eqn) (i : Nat) : lhs es [] i = false := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    change (dot 12 e.h (eval [] e.t i) ^^ lhs es [] i) = false
    rw [eval, dot_zero_right, Bool.false_xor, ih]

theorem lhs_cons (es : List Eqn) (c : Nat) (cs : List Nat) (i : Nat) :
    lhs es (c::cs) i = (dot 12 (rowSum es i) c ^^ lhs es cs (i+1)) := by
  induction es with
  | nil => simp [lhs, rowSum, dot_zero_left]
  | cons e es ih =>
    have he : dot 12 e.h (if e.t.testBit i then c else 0) =
        dot 12 (if e.t.testBit i then e.h else 0) c := by
      cases e.t.testBit i <;> simp [dot_zero_right, dot_zero_left]
    change (dot 12 e.h (eval (c::cs) e.t i) ^^ lhs es (c::cs) i) =
        (dot 12 ((if e.t.testBit i then e.h else 0) ^^^ rowSum es i) c ^^
          (dot 12 e.h (eval cs e.t (i+1)) ^^ lhs es cs (i+1)))
    rw [eval, dot_xor_right, he, dot_xor_left, ih]
    -- four Boolean summands, with the two middle summands interchanged.
    simp only [Bool.xor_assoc]
    rw [Bool.xor_left_comm (dot 12 e.h (eval cs e.t (i + 1)))]

theorem lhs_zero (es : List Eqn) (cols : List Nat) (i : Nat)
    (hz : ∀ k, k < cols.length → rowSum es (i+k) = 0) :
    lhs es cols i = false := by
  induction cols generalizing i with
  | nil => exact lhs_nil_cols es i
  | cons c cs ih =>
    rw [lhs_cons, show rowSum es i = 0 from by simpa using hz 0 (by simp)]
    rw [dot_zero_left, Bool.false_xor]
    apply ih
    intro k hk
    have h := hz (k+1) (by simp; omega)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h

theorem lhs_rhs (es : List Eqn) (cols : List Nat) (i : Nat)
    (h : ∀ e ∈ es, dot 12 e.h (eval cols e.t i) = e.c) :
    lhs es cols i = rhs es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    change (dot 12 e.h (eval cols e.t i) ^^ lhs es cols i) = (e.c ^^ rhs es)
    rw [h e (by simp), ih (fun e he => h e (by simp [he]))]

-- This checker is independent of the source of the equations.
def contradiction (es : List Eqn) (n : Nat) : Bool :=
  rhs es && (List.range n).all (fun i => rowSum es i == 0)

theorem contradiction_sound (es : List Eqn) (cols : List Nat)
    (hc : contradiction es cols.length = true)
    (he : ∀ e ∈ es, dot 12 e.h (eval cols e.t 0) = e.c) : False := by
  simp only [contradiction, Bool.and_eq_true, List.all_eq_true, beq_iff_eq,
    List.mem_range] at hc
  have hz : lhs es cols 0 = false := lhs_zero es cols 0 (by simpa using hc.2)
  rw [lhs_rhs es cols 0 he, hc.1] at hz
  contradiction

-- Literal 6-dimensional subspace spanned by three vectors.
def span3 (u v w : Nat) : List Nat :=
  [0,u,v,w,u^^^v,u^^^w,v^^^w,u^^^v^^^w].eraseDups

def act (m z : Nat) : Nat :=
  eval ((List.range 6).map (fun i => (m >>> (6*i)) % 64)) z 0

-- A pair of matrices (a,b) acts on the top rows; (p,q) on the bottom rows.
structure Pencil where
  a : Nat
  b : Nat
  p : Nat
  q : Nat
  deriving Repr

def topSpan (P : Pencil) (t : Nat) : List Nat :=
  let u := t % 64
  let v := t / 64
  span3 u v (act P.a u ^^^ act P.b v)

-- Exact bad values of the last two rows after subtracting their w terms.
-- At top rank 3, all of w,x,y must be in the top span.
-- At top rank 2, the three images in the quotient have rank at most 1.
def localBad (S : List Nat) (w : Nat) : List (Nat × Nat) :=
  if S.length == 8 then
    if S.contains w then S.flatMap (fun x => S.map (fun y => (x,y))) else []
  else if S.contains w then
    (S.flatMap (fun x => (List.range 64).map (fun y => (x,y)))) ++
    (S.flatMap (fun y => (List.range 64).map (fun x => (x,y)))) ++
    ((List.range 64).flatMap (fun x => S.map (fun s => (x,x^^^s))))
  else
    let T := S ++ S.map (fun s => s^^^w)
    T.flatMap (fun x => T.map (fun y => (x,y)))

def badValues (P : Pencil) (t : Nat) : List Nat :=
  let S := topSpan P t
  (List.range 64).flatMap (fun w =>
    let pw := act P.p w
    let qw := act P.q w
    (localBad S w).map (fun (x,y) => (pw^^^x) + 64*(qw^^^y)))

-- Bitset compression of a list, with a proved membership characterization.
def mask (xs : List Nat) : Nat := xs.foldr (fun x m => (1 <<< x) ||| m) 0

theorem mask_spec (xs : List Nat) (z : Nat) :
    (mask xs).testBit z = true ↔ z ∈ xs := by
  induction xs with
  | nil => simp [mask]
  | cons x xs ih =>
    change ((1 <<< x) ||| mask xs).testBit z = true ↔ z ∈ x :: xs
    simp only [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow,
      Bool.or_eq_true, decide_eq_true_eq, ih, List.mem_cons]
    exact or_congr (eq_comm) Iff.rfl

def violationMask (e : Eqn) : Nat :=
  mask ((List.range 4096).filter (fun z => dot 12 e.h z != e.c))

def equationCheck (P : Pencil) (e : Eqn) : Bool :=
  let v := violationMask e
  let b := mask (badValues P e.t)
  (v &&& b) == v

-- If a map satisfies the exact rank-avoidance condition, every checked
-- affine equation is forced. The finite computation is confined to masks.
theorem equation_sound (P : Pencil) (e : Eqn) (z : Nat) (hz : z < 4096)
    (hc : equationCheck P e = true) (hgood : z ∉ badValues P e.t) :
    dot 12 e.h z = e.c := by
  by_cases h : dot 12 e.h z = e.c
  · exact h
  exfalso
  have hv : z ∈ (List.range 4096).filter (fun z => dot 12 e.h z != e.c) := by
    simp [hz, h]
  have hv' : (violationMask e).testBit z = true := (mask_spec _ _).2 hv
  have hb : (mask (badValues P e.t)).testBit z = false := by
    cases hbit : (mask (badValues P e.t)).testBit z
    · rfl
    · exact False.elim (hgood ((mask_spec _ _).1 hbit))
  have heq : (violationMask e &&& mask (badValues P e.t)) = violationMask e := by
    simpa [equationCheck] using hc
  have hbit := congrArg (fun n : Nat => n.testBit z) heq
  simp [Nat.testBit_and, hv', hb] at hbit

def certificateCheck (P : Pencil) (es : List Eqn) : Bool :=
  contradiction es 12 && es.all (equationCheck P)

-- This is the formal lower-bound statement for a pinned pencil pair:
-- no 12-column binary-linear map can avoid all required bad outputs.
def Avoids (P : Pencil) (cols : List Nat) : Prop :=
  cols.length = 12 ∧ ∀ t, t > 0 → t < 4096 →
    eval cols t 0 < 4096 ∧ eval cols t 0 ∉ badValues P t

-- We additionally check that all certificate input points are nonzero and in range.
def checked (P : Pencil) (es : List Eqn) : Bool :=
  certificateCheck P es && es.all (fun e => e.t > 0 && e.t < 4096)

theorem checked_excludes (P : Pencil) (es : List Eqn) (hc : checked P es = true) :
    ∀ cols, ¬ Avoids P cols := by
  intro cols ha
  have hlen := ha.1
  have hdata := ha.2
  simp only [checked, certificateCheck, Bool.and_eq_true, List.all_eq_true,
    decide_eq_true_eq] at hc
  apply contradiction_sound es cols (by simpa [hlen] using hc.1.1)
  intro e he
  have hr := hc.2 e he
  have hg := hdata e.t hr.1 hr.2
  exact equation_sound P e _ hg.1 (hc.1.2 e he) hg.2

#print axioms checked_excludes

end AUBalancedRank10
