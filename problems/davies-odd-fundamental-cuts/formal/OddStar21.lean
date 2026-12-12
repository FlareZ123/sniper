import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace OddStar21
abbrev Label := BitVec 2
abbrev Row := Nat → Label

-- Balanced pair and triple blocks merge at the actual coordinate.
def sx : List Label → Label
  | [] => 0
  | x :: xs => x ^^^ sx xs

theorem sx_append (a b : List Label) : sx (a ++ b) = sx a ^^^ sx b := by
  induction a with
  | nil => simp [sx]
  | cons x a ih => simp [sx, ih, BitVec.xor_assoc]

theorem balanced_pairs (xs : List Label) : sx (xs.flatMap fun x => [x,x]) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.flatMap_cons, sx, ih]

theorem triple_balanced (a b c : Label) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : sx [a,b,c] = 0 := by
  have h : ∀ a b c : Fin 4, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c →
      sx [BitVec.ofFin (w := 2) a, BitVec.ofFin (w := 2) b, BitVec.ofFin (w := 2) c] = 0 := by decide
  have ha' : a.toFin ≠ 0 := fun e => ha (BitVec.eq_of_toFin_eq e)
  have hb' : b.toFin ≠ 0 := fun e => hb (BitVec.eq_of_toFin_eq e)
  have hc' : c.toFin ≠ 0 := fun e => hc (BitVec.eq_of_toFin_eq e)
  simpa only [BitVec.ofFin_toFin] using h a.toFin b.toFin c.toFin ha' hb' hc'
    (fun e => hab (BitVec.eq_of_toFin_eq e)) (fun e => hac (BitVec.eq_of_toFin_eq e))
    (fun e => hbc (BitVec.eq_of_toFin_eq e))

-- Triangular original-coordinate elimination, not virtual-coordinate elimination.
def rx (xs : List (Nat × Row)) (g : Nat) : Label := sx (xs.map fun p => p.2 g)

def Tri : List (Nat × Row) → Prop
  | [] => True
  | (g,v) :: xs => (v g = 0 → ∀ h, v h = 0) ∧ (∀ p ∈ xs, p.2 g = 0) ∧ Tri xs

theorem sx_zero (xs : List Label) (h : ∀ x ∈ xs, x = 0) : sx xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [sx, h x (by simp), ih (fun y hy => h y (by simp [hy]))]
    decide

theorem rx_zero_at (xs : List (Nat × Row)) (g : Nat) (h : ∀ p ∈ xs, p.2 g = 0) : rx xs g = 0 := by
  apply sx_zero
  intro x hx
  rcases List.mem_map.mp hx with ⟨p,hp,rfl⟩
  exact h p hp

theorem triangular_elimination (xs : List (Nat × Row)) (htri : Tri xs)
    (hrel : ∀ p ∈ xs, rx xs p.1 = 0) : ∀ p ∈ xs, ∀ g, p.2 g = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rcases a with ⟨g,v⟩
    change (v g = 0 → ∀ h, v h = 0) ∧ (∀ p ∈ xs, p.2 g = 0) ∧ Tri xs at htri
    rcases htri with ⟨hinj,hlater,hrest⟩
    have heq : v g ^^^ rx xs g = 0 := hrel (g,v) (by simp)
    rw [rx_zero_at xs g hlater] at heq
    have hv : ∀ k, v k = 0 := hinj (by simpa using heq)
    have hr : ∀ p ∈ xs, rx xs p.1 = 0 := by
      intro p hp
      have hh : v p.1 ^^^ rx xs p.1 = 0 := hrel p (by simp [hp])
      simpa [hv p.1] using hh
    intro p hp k
    rcases List.mem_cons.mp hp with he | he
    · subst p; exact hv k
    · exact ih hrest hr p he k

-- At a repeated true triple, a prescribed mismatch excludes both lines.
theorem mismatch_excludes (a b : Label) (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b)
    (x y : Bool) (h : (if x then a else 0) ^^^ (if y then b else 0) = 0) :
    x = false ∧ y = false := by
  cases x <;> cases y <;> simp_all <;> bv_decide

-- The literal strict example: group 3 odd and nonparent; group 1 has forced loop.
def ports : List (List Nat) := [
  [0,1,2], [0,6,11], [0,6,9], [0,8,7], [0,8,5],
  [1,4,5], [1,4,11], [1,4,12], [2,10,12], [2,5,9], [2,7,13],
  [3,10,13], [3,7,10], [3,8,11], [3,13,12], [3,9,6]]

def witnesses : List (List (List Nat)) := [
  [[1,2,3],[1,1,1],[3,3,1],[1,1,2],[2,2,2],[1,3,3],[1,1,2],[2,2,1],
   [1,1,2],[1,1,2],[3,3,1],[2,2,2],[1,1,3],[3,3,3],[3,3,3],[3,3,2]],
  [[1,1,2],[1,1,1],[3,3,1],[1,1,3],[2,2,2],[2,3,3],[1,1,2],[2,2,1],
   [1,1,2],[1,1,2],[2,2,1],[2,2,2],[1,1,3],[3,3,3],[3,3,3],[3,3,2]],
  [[1,2,1],[1,1,1],[3,3,1],[1,1,2],[2,2,1],[1,3,2],[1,1,2],[2,2,1],
   [1,1,2],[3,3,2],[3,3,1],[2,2,2],[1,1,3],[3,3,3],[3,3,3],[3,3,2]],
  [[1,2,2],[1,1,1],[3,3,1],[1,1,3],[2,2,2],[1,3,3],[1,1,2],[2,2,1],
   [1,1,2],[1,1,2],[2,2,1],[2,2,2],[1,1,3],[3,3,3],[3,3,3],[3,3,2]]]

def groups := List.range 14

def mul (g : Nat) : Nat := ports.countP (fun p => p.contains g)

theorem multiplicities : groups.map mul = [5,4,4,5,3,3,3,3,3,3,3,3,3,3] := by decide

theorem high_preferred_low : ports.tail.all (fun p => p.length == 3 && p[0]! < 4 &&
    p[1]! >= 4 && p[2]! >= 4 && p[1]! != p[2]!) = true := by decide

def coords (w : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip w).flatMap (fun (p,l) => (p.zip l).filterMap fun (h,x) => if h == g then some x else none)

def balanced (w : List (List Nat)) : Bool := groups.all (fun g => (coords w g).foldl Nat.xor 0 == 0)
def valid (w : List (List Nat)) : Bool := w.length == ports.length &&
  w.all (fun p => p.length == 3 && p.all (fun x => 0 < x && x < 4)) && balanced w

def exceptions (w : List (List Nat)) : List Nat := (List.range w.length).filter fun i =>
  i != 0 && w[i]![0]! != w[i]![1]!

theorem literal_witnesses : witnesses.all valid = true := by decide

theorem literal_shapes : witnesses.map (·.head!) = [[1,2,3],[1,1,2],[1,2,1],[1,2,2]] := by decide

theorem literal_single_exception : witnesses.map exceptions = [[5],[5],[5],[5]] := by decide

theorem forced_loop : (ports.filter (fun p => p[0]! == 1 && p[1]! == 4)).length = 3 ∧
    coords witnesses[0]! 4 = [3,1,2] := by decide

-- Check the stronger deletion-connectivity condition: after deleting at most
-- three groups, at least 15 of 16 ports remain in a single component.
def gmask (g : Nat) : Nat := (List.range ports.length).foldl (fun m i =>
  if ports[i]!.contains g then m ||| (1 <<< i) else m) 0

def subsetsAtMost3 : List (List Nat) := [[]] ++ groups.map (fun x => [x]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).map fun y => [x,y]) ++
  (groups.flatMap fun x => (groups.filter (· > x)).flatMap fun y => (groups.filter (· > y)).map fun z => [x,y,z])

def grow (ms : List Nat) (m : Nat) : Nat := ms.foldl (fun v e => if v &&& e != 0 then v ||| e else v) m

def reachable (ms : List Nat) (start : Nat) : Nat := (List.range ports.length).foldl (fun m _ => grow ms m) (1 <<< start)

def bitcount (m : Nat) : Nat := (List.range ports.length).countP (fun i => m.testBit i)

def goodDeletion (ds : List Nat) : Bool :=
  let ms := (groups.filter (fun g => !ds.contains g)).map gmask
  bitcount (reachable ms 0) >= 15 || bitcount (reachable ms 1) >= 15

theorem literal_deletion_count : subsetsAtMost3.length = 470 := by decide

theorem literal_deletion_connectivity : subsetsAtMost3.all goodDeletion = true := by decide

#print axioms sx_append
#print axioms balanced_pairs
#print axioms triple_balanced
#print axioms triangular_elimination
#print axioms mismatch_excludes
#print axioms multiplicities
#print axioms high_preferred_low
#print axioms literal_witnesses
#print axioms literal_shapes
#print axioms literal_single_exception
#print axioms forced_loop
#print axioms literal_deletion_count
#print axioms literal_deletion_connectivity

end OddStar21
