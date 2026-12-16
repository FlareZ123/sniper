import Std
import Std.Data.HashSet.Lemmas

namespace ZeroBulk
open Std

/-- Carry from a decimal digit to the digit immediately to its left. -/
def carry (d : Nat) : Nat := if 5 ≤ d then 1 else 0

/-- Simultaneous doubling on a two-sided digit row, before any deletion. -/
def digit (w : Int → Nat) : Nat → Int → Nat
  | 0, j => w j
  | t+1, j => (2 * digit w t j + carry (digit w t (j+1))) % 10

/-- Chronological carry bits, with the most recent bit least significant. -/
def hist (w : Int → Nat) : Nat → Int → Nat
  | 0, _ => 0
  | t+1, j => 2 * hist w t j + carry (digit w t j)

structure Edge where
  src : Nat
  dst : Nat
  initial : Nat
  current : Nat
  deriving Repr, BEq, DecidableEq

def edgeAt (w : Int → Nat) (t : Nat) (j : Int) : Edge :=
  ⟨hist w t (j+1), hist w t j, w j, digit w t j⟩

def initial : List Edge := (List.range 9).map fun d => ⟨0,0,d+1,d+1⟩

def extendOne (e : Edge) (b : Nat) : Option Edge :=
  let d := (2 * e.current + b) % 10
  if d = 0 then none
  else some ⟨2*e.src+b, 2*e.dst+carry e.current, e.initial, d⟩

def extend (es : List Edge) : List Edge :=
  es.flatMap fun e => [0,1].filterMap (extendOne e)

/-- Remove any edge without an incoming edge edgeAt its source or an outgoing edge edgeAt its target. -/
def trim (es : List Edge) : List Edge :=
  let sources := HashSet.ofList (es.map Edge.src)
  let targets := HashSet.ofList (es.map Edge.dst)
  es.filter fun e => targets.contains e.src && sources.contains e.dst

/-- Even a finite number of trimming rounds preserves every two-sided path. -/
def prune : Nat → List Edge → List Edge
  | 0, es => es
  | n+1, es =>
    let es' := trim es
    if es'.length = es.length then es' else prune n es'

def graph : Nat → List Edge
  | 0 => initial
  | t+1 =>
    let es := extend (graph t)
    prune es.length es

theorem carry_le (d : Nat) : carry d ≤ 1 := by
  unfold carry
  split <;> omega

theorem at_adj (w : Int → Nat) (t : Nat) (j : Int) :
    (edgeAt w t (j+1)).dst = (edgeAt w t j).src := rfl

theorem at_adj' (w : Int → Nat) (t : Nat) (j : Int) :
    (edgeAt w t (j-1)).src = (edgeAt w t j).dst := by
  change hist w t (j-1+1) = hist w t j
  congr 1 <;> omega

theorem mem_trim_of_path (w : Int → Nat) (t : Nat) (es : List Edge)
    (h : ∀ j, edgeAt w t j ∈ es) : ∀ j, edgeAt w t j ∈ trim es := by
  intro j
  unfold trim
  apply List.mem_filter.mpr
  refine ⟨h j, ?_⟩
  simp only [Bool.and_eq_true_iff]
  constructor
  · apply HashSet.contains_iff_mem.mpr
    apply HashSet.mem_ofList.mpr
    apply List.contains_iff_mem.mpr
    exact List.mem_map.mpr ⟨edgeAt w t (j+1), h (j+1), at_adj w t j⟩
  · apply HashSet.contains_iff_mem.mpr
    apply HashSet.mem_ofList.mpr
    apply List.contains_iff_mem.mpr
    exact List.mem_map.mpr ⟨edgeAt w t (j-1), h (j-1), at_adj' w t j⟩

theorem mem_prune_of_path (w : Int → Nat) (t n : Nat) (es : List Edge)
    (h : ∀ j, edgeAt w t j ∈ es) : ∀ j, edgeAt w t j ∈ prune n es := by
  induction n generalizing es with
  | zero => exact h
  | succ n ih =>
    rw [prune]
    split
    · exact mem_trim_of_path w t es h
    · exact ih (trim es) (mem_trim_of_path w t es h)

theorem at_extend (w : Int → Nat) (t : Nat) (j : Int)
    (h : digit w (t+1) j ≠ 0) :
    extendOne (edgeAt w t j) (carry (digit w t (j+1))) = some (edgeAt w (t+1) j) := by
  have h' : (2 * digit w t j + carry (digit w t (j+1))) % 10 ≠ 0 := h
  simp [extendOne, edgeAt, digit, hist, h']

theorem path_in_graph (w : Int → Nat) (t : Nat)
    (h1 : ∀ j, 1 ≤ w j ∧ w j ≤ 9)
    (h2 : ∀ u ≤ t, ∀ j, digit w u j ≠ 0) :
    ∀ j, edgeAt w t j ∈ graph t := by
  induction t with
  | zero =>
    intro j
    simp only [graph, initial, List.mem_map, List.mem_range]
    refine ⟨w j - 1, by have := h1 j; omega, ?_⟩
    have he : w j - 1 + 1 = w j := by have := h1 j; omega
    simp [edgeAt, digit, hist, he]
  | succ t ih =>
    rw [graph]
    apply mem_prune_of_path
    intro j
    unfold extend
    apply List.mem_flatMap.mpr
    refine ⟨edgeAt w t j, ih (fun u hu => h2 u (by omega)) j, ?_⟩
    apply List.mem_filterMap.mpr
    refine ⟨carry (digit w t (j+1)), ?_, at_extend w t j (h2 (t+1) (by omega) j)⟩
    have := carry_le (digit w t (j+1))
    simp only [List.mem_cons]
    omega


/-- Spatial words, taken up to cyclic rotation. -/
def patterns : List (List Nat) :=
  [[1],
   [1,1,8,2,7,9,5,6,9,8,9,2,4,7,3],
   [1,3,9,7,8,4,9,4,6,2,3,6,5,5,9],
   [1,4,2,8,5,7],
   [1,6,7],
   [1,6,7,9,1,9,7,9,9,4,9,8,7,4,6,8,6,7],
   [1,6,7,9,6,6,7,1,8,6,6,8,7,4,6,7,4,9,8,6,9,9,9,4,7,9,9,7,9,1,9,9],
   [1,7,9],
   [1,7,9,4,8,7],
   [1,8,6,9,9],
   [1,8,7],
   [1,9,9],
   [2],
   [3],
   [3,3,4],
   [3,3,4,3,7,3,3,7,4,9,3,4,9,9,7,3,9,9,8,9,5,9,9,5,8,3,9,8,3,3,5,9],
   [3,3,5,8,3,9,5,9,8,9,9,7,4,9,3,7,3,4],
   [3,3,7],
   [3,4,9],
   [3,4,9,5,9],
   [3,5,8],
   [3,5,8,9,7,4],
   [3,5,9],
   [3,7,3,9,8],
   [3,7,4],
   [3,9,7],
   [3,9,8],
   [4],
   [4,6,7],
   [4,7,9],
   [4,7,9,6,7],
   [4,8,7],
   [4,9,7],
   [4,9,9],
   [5],
   [5,8,9],
   [5,9,9],
   [6],
   [6,6,8],
   [6,7,9],
   [6,9,8],
   [7],
   [7,9,9],
   [8],
   [8,9,9],
   [9]]

def rotations : List (List Nat) := patterns.flatMap fun a =>
  (List.range a.length).map fun i => a.drop i ++ a.take i

def incoming (es : List Edge) (e : Edge) : List Edge :=
  es.filter fun f => f.dst == e.src

def outgoing (es : List Edge) (e : Edge) : List Edge :=
  es.filter fun f => f.src == e.dst

def next (es : List Edge) (e : Edge) : Edge := (incoming es e).headD e

def walk (es : List Edge) : Nat → Edge → Edge
  | 0, e => e
  | n+1, e => next es (walk es n e)

def spelled (es : List Edge) (e : Edge) (n : Nat) : List Nat :=
  (List.range n).map fun i => (walk es i e).initial

def valid (es : List Edge) : Bool := es.all fun e =>
  ((incoming es e).length == 1) && ((outgoing es e).length == 1) &&
  ([1,3,5,6,15,18,32] : List Nat).any (fun n =>
    (n > 0) && (decide (walk es n e = e)) && rotations.contains (spelled es e n))

theorem eq_of_mem_len_one {α : Type} {L : List α} (h : L.length = 1)
    {a b : α} (ha : a ∈ L) (hb : b ∈ L) : a = b := by
  cases L with
  | nil => simp at h
  | cons c cs =>
    have hc : cs = [] := by simpa using h
    subst cs
    simp at ha hb
    exact ha.trans hb.symm

theorem headD_eq_of_mem_len_one {α : Type} {L : List α} (h : L.length = 1)
    {a fallback : α} (ha : a ∈ L) : L.headD fallback = a := by
  cases L with
  | nil => simp at h
  | cons c cs =>
    have hc : cs = [] := by simpa using h
    subst cs
    simp at ha
    simpa using ha.symm

theorem incoming_mem {es : List Edge} {e f : Edge} (hf : f ∈ es)
    (h : f.dst = e.src) : f ∈ incoming es e := by
  apply List.mem_filter.mpr
  exact ⟨hf, by simp [h]⟩

theorem outgoing_mem {es : List Edge} {e f : Edge} (hf : f ∈ es)
    (h : f.src = e.dst) : f ∈ outgoing es e := by
  apply List.mem_filter.mpr
  exact ⟨hf, by simp [h]⟩

theorem valid_at {es : List Edge} (hv : valid es = true) {e : Edge} (he : e ∈ es) :
    (incoming es e).length = 1 ∧ (outgoing es e).length = 1 ∧
    ∃ a ∈ rotations, 0 < a.length ∧ walk es a.length e = e ∧ spelled es e a.length = a := by
  have h := List.all_eq_true.mp hv e he
  simp only [Bool.and_eq_true_iff, beq_iff_eq, List.any_eq_true, decide_eq_true_eq] at h
  obtain ⟨n, _, ⟨hpos, hret⟩, hmem⟩ := h.2
  have hlen : (spelled es e n).length = n := by simp [spelled]
  refine ⟨h.1.1, h.1.2, spelled es e n, List.contains_iff_mem.mp hmem, ?_, ?_, ?_⟩
  · rwa [hlen]
  · rwa [hlen]
  · rw [hlen]

theorem next_at (w : Int → Nat) (t : Nat) (es : List Edge)
    (hv : valid es = true) (hp : ∀ j, edgeAt w t j ∈ es) (j : Int) :
    next es (edgeAt w t j) = edgeAt w t (j+1) := by
  apply headD_eq_of_mem_len_one (valid_at hv (hp j)).1
  exact incoming_mem (hp (j+1)) (at_adj w t j)

theorem walk_at (w : Int → Nat) (t : Nat) (es : List Edge)
    (hv : valid es = true) (hp : ∀ j, edgeAt w t j ∈ es) (j : Int) (n : Nat) :
    walk es n (edgeAt w t j) = edgeAt w t (j+(n : Int)) := by
  induction n with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk, ih, next_at w t es hv hp]
    congr 1 <;> omega

theorem prop_forward (w : Int → Nat) (t : Nat) (es : List Edge)
    (hv : valid es = true) (hp : ∀ j, edgeAt w t j ∈ es) {x y : Int}
    (h : edgeAt w t x = edgeAt w t y) :
    edgeAt w t (x+1) = edgeAt w t (y+1) := by
  rw [← next_at w t es hv hp x, ← next_at w t es hv hp y, h]

theorem prop_backward (w : Int → Nat) (t : Nat) (es : List Edge)
    (hv : valid es = true) (hp : ∀ j, edgeAt w t j ∈ es) {x y : Int}
    (h : edgeAt w t x = edgeAt w t y) :
    edgeAt w t (x-1) = edgeAt w t (y-1) := by
  apply eq_of_mem_len_one (valid_at hv (hp x)).2.1
  · exact outgoing_mem (hp (x-1)) (at_adj' w t x)
  · apply outgoing_mem (hp (y-1))
    rw [h, at_adj']

theorem period_all (w : Int → Nat) (t : Nat) (es : List Edge)
    (hv : valid es = true) (hp : ∀ j, edgeAt w t j ∈ es) {p : Int}
    (h : edgeAt w t p = edgeAt w t 0) :
    ∀ j : Int, edgeAt w t (j+p) = edgeAt w t j := by
  have hf : ∀ n : Nat, edgeAt w t ((n : Int)+p) = edgeAt w t (n : Int) := by
    intro n
    induction n with
    | zero => simpa using h
    | succ n ih =>
      have h' := prop_forward w t es hv hp ih
      have e1 : ((n+1 : Nat) : Int)+p = (n : Int)+p+1 := by omega
      have e2 : ((n+1 : Nat) : Int) = (n : Int)+1 := by omega
      rw [e1, e2]
      exact h' 
  have hb : ∀ n : Nat, edgeAt w t (-(n : Int)+p) = edgeAt w t (-(n : Int)) := by
    intro n
    induction n with
    | zero => simpa using h
    | succ n ih =>
      have h' := prop_backward w t es hv hp ih
      have e1 : -((n+1 : Nat) : Int)+p = -(n : Int)+p-1 := by omega
      have e2 : -((n+1 : Nat) : Int) = -(n : Int)-1 := by omega
      rw [e1, e2]
      exact h' 
  intro j
  cases j with
  | ofNat n => exact hf n
  | negSucc n =>
    have he : Int.negSucc n = -((n+1 : Nat) : Int) := by omega
    rw [he]
    exact hb (n+1)

end ZeroBulk
