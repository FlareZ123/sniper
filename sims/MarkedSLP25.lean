import Std

set_option linter.unusedSimpArgs false

/-! Independent semantic checks for the ICALP 2026 rectangular counterexample.
    Bool false = a, true = b; none = fresh end marker. -/
namespace MarkedSLP25

abbrev Tok := Option Bool × Bool

def ac (w : List Bool) : Nat := w.count false
def bc (w : List Bool) : Nat := w.count true

def ab : List Bool → Nat
  | [] => 0
  | false :: w => bc w + ab w
  | true :: w => ab w

def ba : List Bool → Nat
  | [] => 0
  | true :: w => ac w + ba w
  | false :: w => ba w

@[simp] theorem ac_append (u v : List Bool) : ac (u ++ v) = ac u + ac v := by
  simp [ac, List.count_append]
@[simp] theorem bc_append (u v : List Bool) : bc (u ++ v) = bc u + bc v := by
  simp [bc, List.count_append]

theorem ab_append (u v : List Bool) : ab (u ++ v) = ab u + ab v + ac u * bc v := by
  induction u with
  | nil => simp [ab, ac]
  | cons x u ih =>
    cases x <;> simp [ab, ac, bc, List.count_cons, ih, ac, bc, Nat.add_mul, Nat.succ_mul, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]

theorem cross_partition (w : List Bool) : ab w + ba w = ac w * bc w := by
  induction w with
  | nil => simp [ab, ba, ac, bc]
  | cons x w ih =>
    cases x <;> simp [ab, ba, ac, bc, List.count_cons] at * <;>
      simp [Nat.add_mul, Nat.mul_add] <;> omega

-- Literal marked squaring of a list: one copy for every position,
-- including the end-marker position.
def marks {α : Type} : List α → List (List (α × Bool))
  | [] => []
  | a :: w => ((a,true) :: w.map (fun x => (x,false))) ::
      (marks w).map (fun c => (a,false) :: c)

def unmarked (w : List Bool) : List Tok := w.map (fun b => (some b, false))

def blocks (w : List Bool) : List (List Tok) := marks (w.map some ++ [none])

def scan : Bool → List Tok → Nat
  | _, [] => 0
  | _, (none,_) :: ts => scan false ts
  | f, (some false,m) :: ts => scan (f || m) ts
  | f, (some true,_) :: ts => (if f then 1 else 0) + scan f ts

theorem scan_unmarked (w : List Bool) (f m : Bool) :
    scan f (unmarked w ++ [(none,m)]) = if f then bc w else 0 := by
  induction w generalizing f with
  | nil => cases f <;> simp [unmarked, scan, bc]
  | cons x w ih =>
    have hfalse := ih false
    have htrue := ih true
    simp only [unmarked, Bool.false_eq_true, ite_false, ite_true] at hfalse htrue
    cases x <;> cases f <;> simp [unmarked, scan, bc, hfalse, htrue, Nat.add_comm]

theorem scan_reset (s r : List Tok) (m f : Bool) :
    scan f (s ++ [(none,m)] ++ r) = scan f (s ++ [(none,m)]) + scan false r := by
  induction s generalizing f with
  | nil => simp [scan]
  | cons x s ih =>
    obtain ⟨x,b⟩ := x
    simp only [List.append_assoc] at ih ⊢
    cases x with
    | none => simpa [scan] using ih false
    | some a =>
      cases a with
      | false => simpa [scan] using ih (f || b)
      | true =>
        have h := ih f
        simp at h
        simp [scan, h, Nat.add_assoc]

theorem blocks_cons (b : Bool) (w : List Bool) :
    blocks (b::w) = ((some b,true) :: (unmarked w ++ [(none,false)])) ::
      (blocks w).map (fun c => (some b,false) :: c) := by
  simp [blocks, marks, unmarked, List.map_append, List.map_map, Function.comp_def]

theorem marks_length {α : Type} (w : List α) : (marks w).length = w.length := by
  induction w with
  | nil => rfl
  | cons b w ih => simp [marks, ih]

theorem marks_unmark {α : Type} (w : List α) (c : List (α × Bool))
    (hc : c ∈ marks w) : c.map Prod.fst = w := by
  induction w generalizing c with
  | nil => simp [marks] at hc
  | cons b w ih =>
    simp [marks, List.mem_cons, List.mem_map] at hc
    rcases hc with h | ⟨d,hd,h⟩
    · subst c; simp [List.map_map, Function.comp_def]
    · subst c; simp [ih d hd]

theorem count_map_false {α : Type} (w : List α) :
    (w.map (fun _ => false)).count true = 0 := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih]

theorem marks_one_mark {α : Type} (w : List α) (c : List (α × Bool))
    (hc : c ∈ marks w) : (c.map Prod.snd).count true = 1 := by
  induction w generalizing c with
  | nil => simp [marks] at hc
  | cons b w ih =>
    simp [marks, List.mem_cons, List.mem_map] at hc
    rcases hc with h | ⟨d,hd,h⟩
    · subst c; simp [List.map_map, Function.comp_def, count_map_false]
    · subst c; simp [List.count_cons, ih d hd]

theorem block_ends (w : List Bool) (c : List Tok) (hc : c ∈ blocks w) :
    ∃ s m, c = s ++ [(none,m)] := by
  induction w generalizing c with
  | nil => simp [blocks, marks] at hc; subst c; exact ⟨[],true,rfl⟩
  | cons b w ih =>
    rw [blocks_cons] at hc
    simp only [List.mem_cons, List.mem_map] at hc
    rcases hc with h | ⟨d,hd,h⟩
    · subst c; exact ⟨(some b,true)::unmarked w,false,rfl⟩
    · subst c; obtain ⟨s,m,hs⟩ := ih d hd
      exact ⟨(some b,false)::s,m,by simp [hs]⟩

def sumScan (cs : List (List Tok)) : Nat := (cs.map (scan false)).sum

theorem scan_flatten (cs : List (List Tok))
    (h : ∀ c ∈ cs, ∃ s m, c = s ++ [(none,m)]) :
    scan false cs.flatten = sumScan cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    obtain ⟨s,m,hs⟩ := h c (by simp)
    have ht : ∀ d ∈ cs, ∃ s m, d = s ++ [(none,m)] := by
      intro d hd; exact h d (by simp [hd])
    rw [hs]
    simp only [List.flatten_cons, scan_reset, sumScan, List.map_cons, List.sum_cons]
    rw [ih ht]
    rfl

theorem scan_prefix (b : Bool) (c : List Tok) : scan false ((some b,false)::c) = scan false c := by
  cases b <;> simp [scan]

theorem sumScan_prefix (b : Bool) (cs : List (List Tok)) :
    sumScan (cs.map (fun c => (some b,false)::c)) = sumScan cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.map_cons, sumScan, List.sum_cons, scan_prefix] at *
    rw [ih]

theorem sumScan_blocks (w : List Bool) : sumScan (blocks w) = ab w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [blocks_cons]
    change scan false ((some b,true)::(unmarked w ++ [(none,false)])) +
      sumScan ((blocks w).map (fun c => (some b,false)::c)) = ab (b::w)
    rw [sumScan_prefix, ih]
    cases b <;> simp [scan, scan_unmarked, ab]

-- All input words, with the exact source's marked squaring and fresh terminator.
theorem marked_squaring_scanner (w : List Bool) :
    scan false (marks (w.map some ++ [none])).flatten = ab w := by
  change scan false (blocks w).flatten = ab w
  rw [scan_flatten _ (block_ends w), sumScan_blocks]

-- The SLP evaluator uses earlier-variable indices (default epsilon outside range).
inductive Ins where
  | eps
  | letter (b : Bool)
  | concat (i j : Nat)
  deriving Repr

structure Triple where
  a : Nat
  b : Nat
  i : Nat
  deriving Repr, DecidableEq

def stats (w : List Bool) : Triple := ⟨ac w, bc w, ab w⟩
def zeroT : Triple := ⟨0,0,0⟩
def mulT (x y : Triple) : Triple := ⟨x.a+y.a, x.b+y.b, x.i+y.i+x.a*y.b⟩

theorem stats_append (x y : List Bool) : stats (x++y) = mulT (stats x) (stats y) := by
  simp [stats, mulT, ab_append]

def evalW (ws : List (List Bool)) : Ins → List Bool
  | .eps => []
  | .letter b => [b]
  | .concat i j => ws[i]?.getD [] ++ ws[j]?.getD []

def evalT (ts : List Triple) : Ins → Triple
  | .eps => zeroT
  | .letter b => if b then ⟨0,1,0⟩ else ⟨1,0,0⟩
  | .concat i j => mulT (ts[i]?.getD zeroT) (ts[j]?.getD zeroT)

theorem stats_default (ws : List (List Bool)) (i : Nat) :
    (ws.map stats)[i]?.getD zeroT = stats (ws[i]?.getD []) := by
  rw [List.getElem?_map]
  cases ws[i]? <;> rfl

theorem eval_stats (ws : List (List Bool)) (p : Ins) :
    evalT (ws.map stats) p = stats (evalW ws p) := by
  cases p with
  | eps => rfl
  | letter b => cases b <;> rfl
  | concat i j => simp only [evalT, evalW, stats_default, stats_append]

def runW : List Ins → List (List Bool) → List (List Bool)
  | [], ws => ws
  | p::ps, ws => runW ps (ws ++ [evalW ws p])

def runT : List Ins → List Triple → List Triple
  | [], ts => ts
  | p::ps, ts => runT ps (ts ++ [evalT ts p])

theorem run_stats (ps : List Ins) (ws : List (List Bool)) :
    runT ps (ws.map stats) = (runW ps ws).map stats := by
  induction ps generalizing ws with
  | nil => rfl
  | cons p ps ih =>
    simp only [runT, runW, eval_stats]
    simpa only [List.map_append, List.map_cons, List.map_nil] using ih (ws ++ [evalW ws p])

theorem slp_correct (ps : List Ins) : runT ps [] = (runW ps []).map stats := run_stats ps []

-- A size bound for all decompressed SLP variables, without constructing them.
theorem eval_length_bound (ws : List (List Bool)) (p : Ins) (B : Nat)
    (hB : 1 ≤ B) (h : ∀ w ∈ ws, w.length ≤ B) : (evalW ws p).length ≤ 2*B := by
  have hg (i : Nat) : (ws[i]?.getD []).length ≤ B := by
    cases hs : ws[i]? with
    | none => simp
    | some w => have hw : w ∈ ws := List.mem_of_getElem? hs; simpa [hs] using h w hw
  cases p with
  | eps => simp [evalW]
  | letter b => simp [evalW]; omega
  | concat i j => simp [evalW]; have hi := hg i; have hj := hg j; omega

theorem run_length_bound (ps : List Ins) (ws : List (List Bool)) (B : Nat)
    (hB : 1 ≤ B) (h : ∀ w ∈ ws, w.length ≤ B) :
    ∀ w ∈ runW ps ws, w.length ≤ B * 2^ps.length := by
  induction ps generalizing ws B with
  | nil => simpa [runW] using h
  | cons p ps ih =>
    have h' : ∀ w ∈ ws ++ [evalW ws p], w.length ≤ 2*B := by
      intro w hw; simp only [List.mem_append, List.mem_singleton] at hw
      rcases hw with hw|hw
      · have hb := h w hw; omega
      · subst w; exact eval_length_bound ws p B hB h
    have H := ih (ws ++ [evalW ws p]) (2*B) (by omega) h'
    simpa [runW, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H

theorem slp_length_bound (ps : List Ins) (w : List Bool) (h : w ∈ runW ps []) :
    w.length ≤ 2^ps.length := by
  have H := run_length_bound ps [] 1 (by decide) (by simp) w h
  simpa using H

-- Parikh-constant wrapper of the nonrectangular pair-count map.
-- Output false = c, true = d, so the separator is uniquely recoverable.
def wrapped (w : List Bool) : List Bool :=
  List.replicate (ab w) false ++ [true] ++ List.replicate (ba w) false

def prefixC : List Bool → Nat
  | [] => 0
  | false :: w => 1 + prefixC w
  | true :: _ => 0

theorem prefix_replicate (n : Nat) (w : List Bool) :
    prefixC (List.replicate n false ++ true::w) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, prefixC, ih]; omega

theorem wrapped_recover (w : List Bool) : prefixC (wrapped w) = ab w := by
  simp [wrapped, List.append_assoc, prefix_replicate]

theorem count_replicate_false (n : Nat) : (List.replicate n false).count true = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem wrapped_parikh (w : List Bool) :
    ac (wrapped w) = ac w * bc w ∧ bc (wrapped w) = 1 := by
  simp [wrapped, ac, bc, List.count_append, List.count_cons, cross_partition, ac, bc, count_replicate_false]

#print axioms marks_one_mark
#print axioms marks_unmark
#print axioms marked_squaring_scanner
#print axioms ab_append
#print axioms cross_partition
#print axioms slp_correct
#print axioms slp_length_bound
#print axioms wrapped_recover
#print axioms wrapped_parikh
end MarkedSLP25
