import Std

namespace QuarticSevenAgent41
set_option maxHeartbeats 2000000

/-- The selected word is represented by natural ranks. Categories are the
three intervals cut by the endpoint ranks, and the endpoints themselves. -/
inductive Cat where
  | low | mid | high | anchor
  deriving DecidableEq, Repr

def cat (A B v : Nat) : Cat :=
  if v == A || v == B then .anchor
  else if v < A then .low else if v < B then .mid else .high

def state (A B a b : Nat) : Bool :=
  match cat A B a, cat A B b with
  | .mid, .high | .high, .mid => true
  | .mid, .mid => a > b
  | _, _ => false

def q (A B a b : Nat) : Bool :=
  match cat A B a, cat A B b with
  | .low, .low => a > b
  | .high, .high => a < b
  | _, _ => false

abbrev Triple := Nat × Nat × Nat

def lowHigh (A B u h v : Nat) : Bool :=
  (v < A && v < u) || (B < v && v < h)

/-- Literal rank-dependent potential of a crossing triple, including default
zero on all other triples and explicitly zero at both endpoints. -/
def phi (A B : Nat) (e : Triple) (v : Nat) : Bool :=
  if v == A || v == B then false else
  let (a,b,c) := e
  match cat A B a, cat A B b, cat A B c with
  | .low,.mid,.high => lowHigh A B a c v
  | .low,.high,.mid => lowHigh A B a b v
  | .mid,.high,.low => lowHigh A B c b v
  | .high,.mid,.low => lowHigh A B c a v
  | .high,.high,.mid => a < b && a < v && v < b
  | .mid,.high,.high => b < c && b < v && v < c
  | _,_,_ => false

def bit (b : Bool) : Nat := if b then 1 else 0

def W (A B : Nat) (e : Triple) (a b : Nat) : Nat :=
  bit ((q A B a b != phi A B e a) != phi A B e b)

@[simp] theorem cat_left (A B : Nat) : cat A B A = .anchor := by simp [cat]
@[simp] theorem cat_right (A B : Nat) : cat A B B = .anchor := by simp [cat]
@[simp] theorem state_left (A B b : Nat) : state A B A b = false := by simp [state]
@[simp] theorem state_right (A B a : Nat) : state A B a B = false := by simp [state]
@[simp] theorem phi_left (A B : Nat) (e : Triple) : phi A B e A = false := by simp [phi]
@[simp] theorem phi_right (A B : Nat) (e : Triple) : phi A B e B = false := by simp [phi]

def pairSum {α : Type} (w : α → α → Nat) (a : α) : List α → Nat
  | [] => 0
  | b :: bs => w a b + pairSum w b bs

def lastValue {α : Type} (a : α) : List α → α
  | [] => a
  | b :: bs => lastValue b bs

@[simp] theorem lastValue_snoc {α : Type} (a b : α) (xs : List α) :
    lastValue a (xs ++ [b]) = b := by
  induction xs generalizing a with
  | nil => rfl
  | cons c cs ih => simpa [lastValue] using ih c

theorem bit_xor3 (a b c : Bool) :
    bit ((a != b) != c) % 2 = (bit a + bit b + bit c) % 2 := by
  cases a <;> cases b <;> cases c <;> decide

/-- Universal parity telescoping for an arbitrary finite word, not a
bounded enumeration. The potential is any Boolean function on letters. -/
theorem pair_coboundary_parity {α : Type} (q : α → α → Bool) (p : α → Bool)
    (a : α) (xs : List α) :
    pairSum (fun a b => bit ((q a b != p a) != p b)) a xs % 2 =
    (pairSum (fun a b => bit (q a b)) a xs + bit (p a) + bit (p (lastValue a xs))) % 2 := by
  induction xs generalizing a with
  | nil => simp [pairSum,lastValue]; omega
  | cons b bs ih =>
    have he := bit_xor3 (q a b) (p a) (p b)
    have ht := ih b
    simp only [pairSum,lastValue]
    omega

-- Crossing triples and terminal pair state of a sequence with at least two letters.
def events {α : Type} (s : α → α → Bool) (a b : α) : List α → List (α × α × α)
  | [] => []
  | c :: cs =>
    if s a b != s b c then (a,b,c) :: events s b c cs else events s b c cs

def endState {α : Type} (s : α → α → Bool) (a b : α) : List α → Bool
  | [] => s a b
  | c :: cs => endState s b c cs

theorem event_parity {α : Type} (s : α → α → Bool) (a b : α) (xs : List α) :
    (events s a b xs).length % 2 = (bit (s a b) + bit (endState s a b xs)) % 2 := by
  induction xs generalizing a b with
  | nil => simp [events,endState]; omega
  | cons c cs ih =>
    have ht := ih b c
    cases h1 : s a b <;> cases h2 : s b c <;> cases h3 : endState s b c cs <;>
      simp [events,endState,h1,h2,h3,bit] at ht ⊢ <;> omega

theorem endState_snoc {α : Type} (s : α → α → Bool) (A a b : α)
    (xs : List α) (h : ∀ v, s v A = false) : endState s a b (xs ++ [A]) = false := by
  induction xs generalizing a b with
  | nil => simp [endState,h]
  | cons c cs ih => simpa [endState] using ih b c

def wordEvents (A B : Nat) (xs : List Nat) : List Triple :=
  match xs with
  | [] => []
  | b :: bs => events (state A B) A b (bs ++ [B])

theorem wordEvents_even (A B : Nat) (xs : List Nat) :
    (wordEvents A B xs).length % 2 = 0 := by
  cases xs with
  | nil => rfl
  | cons b bs =>
    have he := event_parity (state A B) A b (bs ++ [B])
    have hz := endState_snoc (state A B) B A b bs (state_right A B)
    simpa [wordEvents,hz,bit] using he

def eventSum (A B : Nat) (e : Triple) (xs : List Nat) : Nat :=
  pairSum (W A B e) A (xs ++ [B])

def Q (A B : Nat) (xs : List Nat) : Nat := pairSum (fun a b => bit (q A B a b)) A (xs ++ [B])

theorem eventSum_parity (A B : Nat) (e : Triple) (xs : List Nat) :
    eventSum A B e xs % 2 = Q A B xs % 2 := by
  change pairSum (fun a b => bit ((q A B a b != phi A B e a) != phi A B e b)) A (xs ++ [B]) % 2 = Q A B xs % 2
  rw [pair_coboundary_parity,lastValue_snoc,phi_left,phi_right]
  simp [bit,Q]

def sumEvents (g : Triple → Nat) : List Triple → Nat
  | [] => 0
  | e :: es => g e + sumEvents g es

theorem sum_same_parity (g : Triple → Nat) (c : Nat) (es : List Triple)
    (h : ∀ e, g e % 2 = c % 2) :
    sumEvents g es % 2 = (es.length * c) % 2 := by
  induction es with
  | nil => simp [sumEvents]
  | cons e es ih =>
    have he := h e
    simp only [sumEvents,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

/-- Twice the literal span value of the fixed length-seven coefficient rule.
The word is A :: xs ++ [B]. No hypothesis on xs (even repeated ranks are
allowed by the parity proof), and descending endpoints yield zero. -/
def twiceSpan (A B : Nat) (xs : List Nat) : Nat :=
  if A < B then sumEvents (fun e => eventSum A B e xs) (wordEvents A B xs) else 0

theorem twiceSpan_even (A B : Nat) (xs : List Nat) : twiceSpan A B xs % 2 = 0 := by
  unfold twiceSpan
  split
  · have h := sum_same_parity (fun e => eventSum A B e xs) (Q A B xs)
      (wordEvents A B xs) (fun e => eventSum_parity A B e xs)
    rw [h,Nat.mul_mod,wordEvents_even]
    simp
  · rfl

-- Exact literal event examples and the right cycle. Rank bands are translated
-- by +10 from the manuscript; distinct actual values within a band are handled
-- by the analytic band-separation and descending-run arguments.
def E (x : Fin 4) : Triple :=
  match x.val with
  | 0 => (2,17,13) | 1 => (24,28,15) | 2 => (6,15,28) | _ => (6,24,15)
def D (x : Fin 4) : Triple :=
  match x.val with
  | 0 => (17,13,2) | 1 => (15,24,28) | 2 => (15,28,6) | _ => (24,15,6)

def crosses (e : Triple) : Bool :=
  let (a,b,c) := e
  state 10 20 a b != state 10 20 b c

def enters (e : Triple) : Bool :=
  let (a,b,c) := e
  !state 10 20 a b && state 10 20 b c

def exits (e : Triple) : Bool :=
  let (a,b,c) := e
  state 10 20 a b && !state 10 20 b c

theorem literal_crossings : ∀ x : Fin 4, enters (E x) = true ∧ exits (D x) = true := by decide

def feature (j : Fin 3) (x : Fin 4) : Bool :=
  if j.val == 0 then x.val / 2 == 1
  else if j.val == 1 then x.val % 2 == 1
  else (x.val / 2 == 1) != (x.val % 2 == 1)

def wanted (x : Fin 4) (y0 y1 y2 : Bool) : Nat :=
  bit (feature 0 x != y0) + bit (feature 1 x != y1) + bit (feature 2 x != y2)

def rightPath (y0 y1 y2 : Bool) : List Nat :=
  [8] ++ (if y0 then [4] else []) ++ [22] ++
  (if y1 then [] else [4]) ++ [26] ++ (if y2 then [] else [8]) ++ [30]

theorem literal_right_path : ∀ (x : Fin 4) (a b c : Bool),
    pairSum (W 10 20 (E x)) 30 (rightPath a b c) = wanted x a b c ∧
    pairSum (W 10 20 (D x)) 30 (rightPath a b c) = wanted x a b c := by decide

theorem right_path_no_crossings : ∀ (a b c : Bool),
    wordEvents 10 20 (30 :: rightPath a b c) = [] := by decide

/-- Duplicating a zero-cost self-loop does not change a path sum. This is
used symbolically for a descending run in one fine band. -/
theorem pairSum_repeat {α : Type} (w : α → α → Nat) (a : α)
    (h : w a a = 0) (n : Nat) (xs : List α) :
    pairSum w a (List.replicate n a ++ xs) = pairSum w a xs := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,pairSum,h,ih]

#print axioms pair_coboundary_parity
#print axioms wordEvents_even
#print axioms twiceSpan_even
#print axioms literal_crossings
#print axioms literal_right_path
#print axioms right_path_no_crossings
#print axioms pairSum_repeat
end QuarticSevenAgent41
