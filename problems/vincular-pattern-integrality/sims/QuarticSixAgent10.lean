import Std

namespace QuarticSixAgent10
set_option maxHeartbeats 2000000

abbrev Edge (α : Type) := α × α

def bit (b : Bool) : Nat := if b then 1 else 0

def edges {α : Type} (a : α) : List α → List (Edge α)
  | [] => []
  | b :: bs => (a,b) :: edges b bs

def lastValue {α : Type} (a : α) : List α → α
  | [] => a
  | b :: bs => lastValue b bs

@[simp] theorem lastValue_snoc {α : Type} (a b : α) (xs : List α) :
    lastValue a (xs ++ [b]) = b := by
  induction xs generalizing a with
  | nil => rfl
  | cons c cs ih => simpa [lastValue] using ih c

theorem edges_snoc {α : Type} (a b : α) (xs : List α) :
    edges a (xs ++ [b]) = edges a xs ++ [(lastValue a xs,b)] := by
  induction xs generalizing a with
  | nil => rfl
  | cons c cs ih => simp [edges,lastValue,ih]

def sumWith {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | a :: as => f a + sumWith f as

def pairsWith {α : Type} (f : α → α → Nat) : List α → Nat
  | [] => 0
  | a :: as => sumWith (f a) as + pairsWith f as

theorem sumWith_snoc {α : Type} (f : α → Nat) (xs : List α) (a : α) :
    sumWith f (xs ++ [a]) = sumWith f xs + f a := by
  induction xs with
  | nil => simp [sumWith]
  | cons b bs ih => simp [sumWith,ih,Nat.add_assoc]

theorem pairsWith_snoc {α : Type} (f : α → α → Nat) (xs : List α) (a : α) :
    pairsWith f (xs ++ [a]) = pairsWith f xs + sumWith (fun b => f b a) xs := by
  induction xs with
  | nil => simp [pairsWith,sumWith]
  | cons b bs ih => simp [pairsWith,sumWith,sumWith_snoc,ih]; omega

theorem bit_xor (a b : Bool) : bit (a != b) % 2 = (bit a + bit b) % 2 := by
  cases a <;> cases b <;> decide

def delta {α : Type} (p : α → Bool) (e : Edge α) : Bool := p e.1 != p e.2

/-- Parity telescoping along every finite path. -/
theorem path_coboundary {α : Type} (p : α → Bool) (a : α) (xs : List α) :
    sumWith (fun e => bit (delta p e)) (edges a xs) % 2 =
      (bit (p a) + bit (p (lastValue a xs))) % 2 := by
  induction xs generalizing a with
  | nil => simp [edges,lastValue,sumWith]; omega
  | cons b bs ih =>
    have he := bit_xor (p a) (p b)
    have ht := ih b
    simp only [edges,lastValue,sumWith,delta] at *
    omega

theorem sumWith_mod_add {α : Type} (f g h : α → Nat) (xs : List α)
    (H : ∀ a, f a % 2 = (g a + h a) % 2) :
    sumWith f xs % 2 = (sumWith g xs + sumWith h xs) % 2 := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    have he := H a
    simp only [sumWith]
    omega

theorem pairsWith_mod_add {α : Type} (f g h : α → α → Nat) (xs : List α)
    (H : ∀ a b, f a b % 2 = (g a b + h a b) % 2) :
    pairsWith f xs % 2 = (pairsWith g xs + pairsWith h xs) % 2 := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    have he := sumWith_mod_add (f a) (g a) (h a) as (H a)
    simp only [pairsWith]
    omega

def forwardCost {α : Type} (φ : Edge α → α → Bool) (e p : Edge α) : Nat := bit (delta (φ e) p)
def backwardCost {α : Type} (ψ : Edge α → α → Bool) (e p : Edge α) : Nat := bit (delta (ψ p) e)

/-- Sum of all forward coboundaries is even if each starts and ends at 0. -/
theorem forward_even {α : Type} (φ : Edge α → α → Bool) (a : α) (xs : List α)
    (hstart : ∀ e, φ e e.2 = false)
    (hend : ∀ e, φ e (lastValue a xs) = false) :
    pairsWith (forwardCost φ) (edges a xs) % 2 = 0 := by
  induction xs generalizing a with
  | nil => rfl
  | cons b bs ih =>
    have hlast : ∀ e, φ e (lastValue b bs) = false := by simpa [lastValue] using hend
    have ht := ih b hlast
    have hf := path_coboundary (φ (a,b)) b bs
    have hz : φ (a,b) b = false := hstart (a,b)
    rw [hz,hlast] at hf
    simp [bit] at hf
    change sumWith (forwardCost φ (a,b)) (edges b bs) % 2 = 0 at hf
    simp only [edges,pairsWith]
    omega

theorem snoc_induction {α : Type} (P : List α → Prop) (hn : P [])
    (hs : ∀ (xs : List α) (b : α), P xs → P (xs ++ [b])) (xs : List α) : P xs := by
  have h : ∀ ys : List α, P ys.reverse := by
    intro ys
    induction ys with
    | nil => exact hn
    | cons b bs ih => simpa [List.reverse_cons] using hs bs.reverse b ih
  simpa using h xs.reverse

/-- Sum of all backward coboundaries is even; use the last column. -/
theorem backward_even {α : Type} (ψ : Edge α → α → Bool) (a : α) (xs : List α)
    (hstart : ∀ e, ψ e a = false)
    (hend : ∀ e, ψ e e.1 = false) :
    pairsWith (backwardCost ψ) (edges a xs) % 2 = 0 := by
  induction xs using snoc_induction with
  | hn => rfl
  | hs xs b ih =>
    rw [edges_snoc,pairsWith_snoc]
    have hb := path_coboundary (ψ (lastValue a xs,b)) a xs
    have hz := hend (lastValue a xs,b)
    rw [hstart,hz] at hb
    simp [bit] at hb
    change sumWith (fun e => backwardCost ψ e (lastValue a xs,b)) (edges a xs) % 2 = 0 at hb
    omega

/-- The nonnegative XOR of the two coboundaries need not be their sum,
    but has the same parity. This is the universal arbitrary-word lemma. -/
theorem asymmetric_xor_even {α : Type} (φ ψ : Edge α → α → Bool) (a : α) (xs : List α)
    (hf0 : ∀ e, φ e e.2 = false) (hf1 : ∀ e, φ e (lastValue a xs) = false)
    (hb0 : ∀ e, ψ e a = false) (hb1 : ∀ e, ψ e e.1 = false) :
    pairsWith (fun e p => bit (delta (φ e) p != delta (ψ p) e)) (edges a xs) % 2 = 0 := by
  have h := pairsWith_mod_add
    (fun e p => bit (delta (φ e) p != delta (ψ p) e))
    (forwardCost φ) (backwardCost ψ) (edges a xs)
    (fun e p => bit_xor (delta (φ e) p) (delta (ψ p) e))
  have hf := forward_even φ a xs hf0 hf1
  have hb := backward_even ψ a xs hb0 hb1
  omega

/-- Literal rank-dependent potentials, zero on anchors and on the two
    endpoints of their own selected edge. -/
def phi (A B : Nat) (e : Edge Nat) (v : Nat) : Bool :=
  if v == A || v == B || v == e.1 || v == e.2 then false
  else if e.1 < A && B < e.2 then (v < A && v < e.1) || (B < v && v < e.2)
  else if e.2 < A && B < e.1 then (v < A && v < e.2) || (B < v && v < e.1)
  else false

def psi (A B : Nat) (e : Edge Nat) (v : Nat) : Bool :=
  if v == A || v == B || v == e.1 || v == e.2 then false
  else e.1 < A && B < e.2 && B < v

@[simp] theorem phi_end (A B : Nat) (e : Edge Nat) : phi A B e e.2 = false := by simp [phi]
@[simp] theorem phi_right (A B : Nat) (e : Edge Nat) : phi A B e B = false := by simp [phi]
@[simp] theorem psi_left (A B : Nat) (e : Edge Nat) : psi A B e A = false := by simp [psi]
@[simp] theorem psi_start (A B : Nat) (e : Edge Nat) : psi A B e e.1 = false := by simp [psi]

def W (A B : Nat) (e p : Edge Nat) : Nat := bit (delta (phi A B e) p != delta (psi A B p) e)

def twiceSpan (A B : Nat) (xs : List Nat) : Nat :=
  if A < B then pairsWith (W A B) (edges A (xs ++ [B])) else 0

/-- Universal literal doubled span parity, including overlapping edges.
    Repeated natural ranks are allowed in this theorem, which is stronger
    than the distinct-rank permutation application. -/
theorem twiceSpan_even (A B : Nat) (xs : List Nat) : twiceSpan A B xs % 2 = 0 := by
  unfold twiceSpan
  split
  · apply asymmetric_xor_even (phi A B) (psi A B) A (xs ++ [B])
    · exact phi_end A B
    · intro e; rw [lastValue_snoc]; exact phi_right A B e
    · exact psi_left A B
    · exact psi_start A B
  · rfl

-- The literal band centers translated by +12; A=12,B=22.
def a (x : Fin 4) : Nat := match x.val with
  | 0 => 3 | 1 => 5 | 2 => 7 | _ => 9
def b (x : Fin 4) : Nat := match x.val with
  | 0 => 25 | 1 => 27 | 2 => 31 | _ => 29

def rightPath (j : Fin 3) (y : Bool) : List Nat :=
  match j.val,y with
  | 0,false => [8,30]
  | 0,true => [8,24,2,30]
  | 1,false => [30,10,24,4]
  | 1,true => [30,4]
  | _,false => [4,8]
  | _,true => [4,32,8]

def edgeList (xs : List Nat) : List (Edge Nat) := match xs with
  | [] => []
  | x :: rest => edges x rest

def leftPath (rev : Bool) (x : Fin 4) : List Nat :=
  if rev then [34,b x,a x,0] else [0,a x,b x,34]

def feature (j : Fin 3) (x : Fin 4) : Bool :=
  if j.val == 0 then x.val < 2 else
  if j.val == 1 then x.val % 2 == 0 else x.val == 1 || x.val == 2

def crossCost (l r : List Nat) : Nat :=
  sumWith (fun e => sumWith (W 12 22 e) (edgeList r)) (edgeList l)

theorem literal_zone_costs : ∀ (rev : Bool) (x : Fin 4) (j : Fin 3) (y : Bool),
    crossCost (leftPath rev x) (rightPath j y) = bit (feature j x != y) := by decide

theorem feature_parity : ∀ x : Fin 4,
    (bit (feature 0 x) + bit (feature 1 x) + bit (feature 2 x)) % 2 = 0 := by decide

def threeCost (M : Fin 3 → Fin 4 → Bool → Nat) (x : Fin 4)
    (y0 y1 y2 : Bool) : Nat := M 0 x y0 + M 1 x y1 + M 2 x y2

def wanted (x : Fin 4) (y0 y1 y2 : Bool) : Nat :=
    bit (feature 0 x != y0) + bit (feature 1 x != y1) + bit (feature 2 x != y2)

/-- The finite obstruction is universal over arbitrary natural-valued tables,
    not a bounded enumeration of possible coefficients. -/
theorem no_integer_tables (M N : Fin 3 → Fin 4 → Bool → Nat)
    (h : ∀ (x z : Fin 4) (y0 y1 y2 : Bool),
      2 * (threeCost M x y0 y1 y2 + threeCost N z y0 y1 y2) =
        wanted x y0 y1 y2 + wanted z y0 y1 y2) : False := by
  have hz0 := h 0 0 true true false
  have hz1 := h 1 1 true false true
  have hz2 := h 2 2 false true true
  have hz3 := h 3 3 false false false
  have ha := h 0 3 false false false
  have hb := h 1 3 false false false
  have hc := h 2 3 false false false
  have ha0 := h 0 3 true false false
  have ha1 := h 0 3 false true false
  have hb0 := h 1 3 true false false
  have hb2 := h 1 3 false false true
  have hc1 := h 2 3 false true false
  have hc2 := h 2 3 false false true
  change 2 * ((M 0 0 true + M 1 0 true + M 2 0 false) + (N 0 0 true + N 1 0 true + N 2 0 false)) = 0 at hz0
  change 2 * ((M 0 1 true + M 1 1 false + M 2 1 true) + (N 0 1 true + N 1 1 false + N 2 1 true)) = 0 at hz1
  change 2 * ((M 0 2 false + M 1 2 true + M 2 2 true) + (N 0 2 false + N 1 2 true + N 2 2 true)) = 0 at hz2
  change 2 * ((M 0 3 false + M 1 3 false + M 2 3 false) + (N 0 3 false + N 1 3 false + N 2 3 false)) = 0 at hz3
  change 2 * ((M 0 0 false + M 1 0 false + M 2 0 false) + (N 0 3 false + N 1 3 false + N 2 3 false)) = 2 at ha
  change 2 * ((M 0 1 false + M 1 1 false + M 2 1 false) + (N 0 3 false + N 1 3 false + N 2 3 false)) = 2 at hb
  change 2 * ((M 0 2 false + M 1 2 false + M 2 2 false) + (N 0 3 false + N 1 3 false + N 2 3 false)) = 2 at hc
  change 2 * ((M 0 0 true + M 1 0 false + M 2 0 false) + (N 0 3 true + N 1 3 false + N 2 3 false)) = 2 at ha0
  change 2 * ((M 0 0 false + M 1 0 true + M 2 0 false) + (N 0 3 false + N 1 3 true + N 2 3 false)) = 2 at ha1
  change 2 * ((M 0 1 true + M 1 1 false + M 2 1 false) + (N 0 3 true + N 1 3 false + N 2 3 false)) = 2 at hb0
  change 2 * ((M 0 1 false + M 1 1 false + M 2 1 true) + (N 0 3 false + N 1 3 false + N 2 3 true)) = 2 at hb2
  change 2 * ((M 0 2 false + M 1 2 true + M 2 2 false) + (N 0 3 false + N 1 3 true + N 2 3 false)) = 2 at hc1
  change 2 * ((M 0 2 false + M 1 2 false + M 2 2 true) + (N 0 3 false + N 1 3 false + N 2 3 true)) = 2 at hc2
  omega

#print axioms path_coboundary
#print axioms asymmetric_xor_even
#print axioms twiceSpan_even
#print axioms literal_zone_costs
#print axioms feature_parity
#print axioms no_integer_tables
end QuarticSixAgent10
