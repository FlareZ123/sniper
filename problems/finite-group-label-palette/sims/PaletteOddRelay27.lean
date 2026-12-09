import Std

namespace OddRelay27
set_option maxHeartbeats 400000
set_option maxRecDepth 10000

-- A state is a Boolean relation on (bit, residue), encoded as a 64-bit natural.
def bit (m i : Nat) : Bool := m.testBit i
def rel (a : Nat) : Nat :=
  ((List.range 8).flatMap fun i => (List.range 8).map fun j =>
    if i / 4 == j / 4 && i % 4 != j % 4 &&
      (j % 4 + 8 - a - 2 * (i / 4)) % 4 <= 1 then 2^(8*i+j) else 0).sum

def mul (a b : Nat) : Nat :=
  ((List.range 8).flatMap fun i => (List.range 8).map fun k =>
    if (List.range 8).any (fun j => bit a (8*i+j) && bit b (8*j+k))
    then 2^(8*i+k) else 0).sum

def path (m r s x y : Nat) : Bool :=
  (List.range 4).any fun u => u != s && bit m (8*(4*x+r)+4*y+u)

-- Eight-state exact submonoid, including the physical interior parity.
def states : List (Nat × Bool) :=
  [(1193612780784190470,true), (6926607007974230280,true),
   (6935579022974322945,false), (6944656590990018825,false),
   (6944656590990018825,true), (9264062831995912710,false),
   (10416984886358705670,false), (10416984886358705670,true)]

def extend (s : Nat × Bool) (t : Bool) : Nat × Bool :=
  (mul s.1 (rel (if t then 3 else 1)), !s.2)

def relayStart (t : Bool) : Nat × Bool := (rel (if t then 3 else 1),true)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem initial : ∀ t : Bool, relayStart t ∈ states := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem closed : states.all (fun s => states.contains (extend s false) && states.contains (extend s true)) = true := by decide

attribute [irreducible] states extend relayStart

theorem extension_mem (s : Nat × Bool) (hs : s ∈ states) (t : Bool) : extend s t ∈ states := by
  have h := List.all_eq_true.mp closed s hs
  have h' := Bool.and_eq_true_iff.mp h
  cases t
  · exact List.contains_iff_mem.mp h'.1
  · exact List.contains_iff_mem.mp h'.2

def fold (s : Nat × Bool) (ts : List Bool) : Nat × Bool := ts.foldl extend s

theorem word_mem (s : Nat × Bool) (ts : List Bool) (hs : s ∈ states) : fold s ts ∈ states := by
  induction ts generalizing s with
  | nil => exact hs
  | cons t ts ih => exact ih (extend s t) (extension_mem s hs t)

def word (t : Bool) (ts : List Bool) : Nat × Bool := fold (relayStart t) ts

theorem word_state (t : Bool) (ts : List Bool) : word t ts ∈ states :=
  word_mem (relayStart t) ts (initial t)

def evenGood (m : Nat) : Bool :=
  (List.range 4).all fun r => (List.range 4).all fun s =>
    (r == s) || (List.range 2).all fun x => path m r s x x

def oddGood (m a : Nat) : Bool :=
  (List.range 4).all fun r => (List.range 4).all fun s =>
    (List.range 2).all fun x => (List.range 2).all fun y =>
      !path (rel a) r s x y || path m r s x y

def good (s : Nat × Bool) : Bool :=
  if s.2 then oddGood s.1 1 || oddGood s.1 3 else evenGood s.1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem state_good : states.all good = true := by
  unfold states
  decide

theorem all_relay_words (t : Bool) (ts : List Bool) : good (word t ts) = true :=
  List.all_eq_true.mp state_good (word t ts) (word_state t ts)

-- Distinct bit index spaces: the embedding of a path bit pair into Z4^2.
def pairIndex (x y : Fin 2) : Nat := 2*x.val+y.val
def sumIndex (x y : Fin 2) : Nat := 4*x.val+y.val

theorem encoding_inj (x y x' y' : Fin 2) : sumIndex x y = sumIndex x' y' → x=x' ∧ y=y' := by
  intro h; have hx:=x.isLt; have hy:=y.isLt; have hx':=x'.isLt; have hy':=y'.isLt
  unfold sumIndex at h
  have : x.val=x'.val ∧ y.val=y'.val := by omega
  exact ⟨Fin.ext this.1, Fin.ext this.2⟩

-- Periodic reachability: equality of exact frontiers is enough, independent of enumerator.
theorem fold_forever {α : Type} (step : α → α) (s : Nat → α)
    (hs : ∀ i, s (i+1) = step (s i)) (a b : Nat) (h : s a = s b) :
    ∀ n, s (a+n) = s (b+n) := by
  intro n; induction n with
  | zero => simpa using h
  | succ n ih => simp only [Nat.add_succ, hs, ih]

#print axioms initial
#print axioms closed
#print axioms all_relay_words
#print axioms encoding_inj
#print axioms fold_forever
end OddRelay27
