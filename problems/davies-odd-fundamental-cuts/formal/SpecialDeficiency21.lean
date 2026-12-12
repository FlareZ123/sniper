import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SpecialDeficiency21

abbrev C := Fin 3

def inPair (a b c : C) : Prop := c = a ∨ c = b

instance (a b c : C) : Decidable (inPair a b c) := by unfold inPair; infer_instance

-- Two pairs of permitted repetitions always admit distinct choices.
theorem pair_sdr : ∀ a b c d : C, a ≠ b → c ≠ d →
    ∃ x y : C, inPair a b x ∧ inPair c d y ∧ x ≠ y := by decide

-- A fixed third occurrence is harmless unless the two pairs coincide.
theorem pair_sdr_avoid : ∀ a b c d z : C, a ≠ b → c ≠ d →
    (¬(inPair a b c ∧ inPair a b d)) →
    ∃ x y : C, inPair a b x ∧ inPair c d y ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z := by decide

-- If the two exceptional single-edge paths have equal pairs, swapping
-- the two free ends of their common odd parent makes both paths exact.
theorem swap_equal_pairs : ∀ u v a b : C, u ≠ v → u ≠ a → v ≠ b →
    inPair u a v → inPair u a b → a = v ∧ b = u := by decide

-- Two free child slots at distinct odd parents each have two choices.
theorem common_free_color : ∀ a b : C, ∃ c : C, c ≠ a ∧ c ≠ b := by decide

-- At a double special/low-loop owner, make the special row repeat at
-- its unused occurrence and make the loop row nonpreferred repeated.
theorem loop_collision : ∀ a b z : C, a ≠ b →
    ∃ c u v : C, inPair a b c ∧ c ≠ z ∧ c ≠ u ∧ c ≠ v ∧ u ≠ v ∧ inPair u v z := by decide

-- A supported A row at three singly adjustable anchors can be made good:
-- the first two positions are the designated unequal pair.
theorem good_A_three_lists : ∀ a b c : C, ∃ x y z : C,
    x ≠ a ∧ y ≠ b ∧ z ≠ c ∧ x ≠ y ∧ inPair x y z := by decide

-- All special excursion counts, including length-one self-edges.
theorem excursion_budget (k d n : Nat) (hk : k ≤ 3) (hd : d ≤ 2*k)
    (hn : 2*n ≤ d) : n ≤ k ∧ n ≤ 3 := by omega

theorem full_budget (k d : Nat) (hk : k ≤ 3) (hd : d ≤ 2*k) (hn : 6 ≤ d) :
    k = 3 ∧ d = 6 := by omega

theorem three_double_loops_two_anchors (n1 n2 n3 : Nat)
    (h1 : 2 ≤ n1) (h2 : 2 ≤ n2) (h3 : 2 ≤ n3) (h : n1+n2+n3 ≤ 6) :
    n1 = 2 ∧ n2 = 2 ∧ n3 = 2 := by omega

-- Two nonzero binary rows with distinct projections at the same actual
-- group cannot cancel, for any choice of their F2 coefficients.
theorem two_line_block : ∀ a b : Fin 4, a ≠ 0 → b ≠ 0 → a ≠ b →
    ∀ x y : Bool, (if x then a.val else 0) ^^^ (if y then b.val else 0) = 0 →
    x = false ∧ y = false := by decide

-- The literal complete special-cut deficiency example.
def ports : List (List Nat) := [[0,1,2],[0,3,6],[0,3,7],[1,4,6],[1,4,7],[2,5,6],[2,5,7],
  [3,1,9],[1,5,9],[5,2,8],[2,4,8],[4,0,9],[0,3,8]]
def witnesses : List (List (List Nat)) := [
  [[1,2,3],[2,3,2],[3,3,1],[1,3,1],[3,3,3],[1,1,3],[2,1,2],[1,1,1],[1,1,2],[1,1,1],[1,1,2],[1,1,3],[1,1,3]],
  [[1,1,2],[2,3,2],[3,3,1],[2,3,3],[3,3,2],[1,1,1],[3,1,3],[1,1,1],[1,1,2],[1,1,1],[1,1,2],[1,1,3],[1,1,3]],
  [[1,2,1],[2,3,2],[3,3,1],[1,3,1],[3,3,2],[2,2,3],[3,2,3],[1,1,1],[1,1,2],[1,1,1],[1,1,2],[1,1,3],[1,1,3]],
  [[1,2,2],[2,3,2],[3,3,1],[1,3,1],[3,3,2],[1,1,3],[3,1,3],[1,1,1],[1,1,2],[1,1,1],[1,1,2],[1,1,3],[1,1,3]]]
def groups := List.range 10
def real := (List.range 13).tail
def pref (i : Nat) : List Nat := ports[i]!.take 2
def selected (h : Nat) : List Nat := [2*h+1, 2*h+2]
def endpoint (i g : Nat) : Nat := if g < 3 && (selected g).contains i then 100 else g
def ends (i : Nat) : List Nat := (pref i).map (endpoint i)

theorem literal_mult : groups.map (fun g => ports.countP (fun p => p.contains g)) = [5,5,5,4,4,4,3,3,3,3] := by decide
theorem literal_all_high_preferred : real.all (fun i => (pref i).all (· < 6) && ports[i]![2]! ≥ 6) = true := by decide

def specialLoops : List (List Nat × List Nat) := [([1,2],[100,3,100]),([3,4],[100,4,100]),([5,6],[100,5,100])]
def cycle : List Nat × List Nat := ([7,8,9,10,11,12],[3,1,5,2,4,0,3])
def routeValid (r : List Nat × List Nat) : Bool :=
  let es := r.1; let vs := r.2
  vs.length == es.length+1 && vs.head! == vs.getLast! &&
  (es.zip (vs.zip vs.tail)).all (fun (e,a,b) => ends e == [a,b] || ends e == [b,a])

theorem literal_routes : (specialLoops ++ [cycle]).all routeValid = true ∧
    (specialLoops.flatMap Prod.fst ++ cycle.1) = real := by decide

theorem literal_cut_deficiency : real.countP (fun i => (ends i).contains 100) = 6 ∧
    real.all (fun i => (ends i).all (fun g => g < 6 || g == 100)) = true := by decide

theorem literal_two_anchor_collision : specialLoops.all (fun r => r.1.map (fun i => ports[i]![2]!) == [6,7]) = true := by decide

def coords (w : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip w).flatMap (fun (p,l) => (p.zip l).filterMap fun (h,x) => if h == g then some x else none)
def balanced (w : List (List Nat)) : Bool := groups.all (fun g => (coords w g).foldl Nat.xor 0 == 0)
def valid (w : List (List Nat)) : Bool := w.length == ports.length &&
  w.all (fun p => p.length == 3 && p.all (fun x => 0 < x && x < 4)) && balanced w
def exceptions (w : List (List Nat)) : List Nat := real.filter fun i => w[i]![0]! != w[i]![1]!
def repeatUnused (w : List (List Nat)) (i : Nat) : Bool := (w[i]!.take 2).contains w[i]![2]!

theorem literal_witnesses : witnesses.all valid = true := by decide
theorem literal_shapes : witnesses.map (·.head!) = [[1,2,3],[1,1,2],[1,2,1],[1,2,2]] := by decide
theorem literal_exceptions : witnesses.map exceptions = [[1,3,6],[1,3,6],[1,3,6],[1,3,6]] := by decide
theorem literal_repeated_collision : witnesses.all (fun w =>
    [1,3,6].all (repeatUnused w) && w[1]![2]! != w[3]![2]!) = true := by decide

def gmask (g : Nat) : Nat := (List.range ports.length).foldl (fun m i =>
  if ports[i]!.contains g then m ||| (1 <<< i) else m) 0
def subsetsAtMost3 : List (List Nat) := [[]] ++ groups.map (fun x => [x]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).map fun y => [x,y]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).flatMap fun y => (groups.filter (· > y)).map fun z => [x,y,z])
def grow (ms : List Nat) (m : Nat) : Nat := ms.foldl (fun v e => if v &&& e != 0 then v ||| e else v) m
def growFix (ms : List Nat) : Nat → Nat → Nat
  | 0,m => m
  | k+1,m => let n := grow ms m; if n == m then m else growFix ms k n
def reachable (ms : List Nat) (start : Nat) : Nat := growFix ms ports.length (1 <<< start)
def bitcount (m : Nat) : Nat := (List.range ports.length).countP (fun i => m.testBit i)

def goodDeletion (ds : List Nat) : Bool :=
  let ms := (groups.filter (fun g => !ds.contains g)).map gmask
  bitcount (reachable ms 0) >= 12 || bitcount (reachable ms 1) >= 12

theorem literal_deletion_count : subsetsAtMost3.length = 176 := by decide
theorem literal_deletion_connectivity : subsetsAtMost3.all goodDeletion = true := by decide +kernel

#print axioms pair_sdr
#print axioms pair_sdr_avoid
#print axioms swap_equal_pairs
#print axioms common_free_color
#print axioms loop_collision
#print axioms good_A_three_lists
#print axioms excursion_budget
#print axioms full_budget
#print axioms three_double_loops_two_anchors
#print axioms two_line_block
#print axioms literal_mult
#print axioms literal_all_high_preferred
#print axioms literal_routes
#print axioms literal_cut_deficiency
#print axioms literal_two_anchor_collision
#print axioms literal_witnesses
#print axioms literal_shapes
#print axioms literal_exceptions
#print axioms literal_repeated_collision
#print axioms literal_deletion_count
#print axioms literal_deletion_connectivity

end SpecialDeficiency21
