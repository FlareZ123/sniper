import Std

namespace OrbitEntropy125

-- A degree-list invariant of attaching a single new leaf.
def degreeSquareSum : List Nat -> Nat
  | [] => 0
  | d :: ds => d*d + degreeSquareSum ds

def incrementAt : List Nat -> Nat -> List Nat
  | [], _ => []
  | d::ds, 0 => (d+1)::ds
  | d::ds, i+1 => d::incrementAt ds i

def attachDegree (ds : List Nat) (i : Nat) : List Nat :=
  1 :: incrementAt ds i

theorem increment_square (ds : List Nat) (i : Nat) (hi : i < ds.length) :
    degreeSquareSum (incrementAt ds i) = degreeSquareSum ds + 2*ds[i] + 1 := by
  induction ds generalizing i with
  | nil => simp at hi
  | cons d ds ih =>
    cases i with
    | zero =>
      simp only [incrementAt, degreeSquareSum, List.getElem_cons_zero]
      simp [Nat.add_mul, Nat.mul_add]
      omega
    | succ i =>
      have h : i < ds.length := by simpa using hi
      simp only [incrementAt, degreeSquareSum, List.getElem_cons_succ]
      rw [ih i h]
      omega

theorem attachment_square (ds : List Nat) (i : Nat) (hi : i < ds.length) :
    degreeSquareSum (attachDegree ds i) = degreeSquareSum ds + 2*ds[i] + 2 := by
  simp only [attachDegree, degreeSquareSum]
  rw [increment_square ds i hi]
  omega

theorem squareSum_perm {ds es : List Nat} (h : ds.Perm es) :
    degreeSquareSum ds = degreeSquareSum es := by
  induction h with
  | nil => rfl
  | cons d _ ih => simp [degreeSquareSum, ih]
  | swap d e ts => simp only [degreeSquareSum]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

-- Distinct attachment degrees cannot give isomorphic child trees.
-- An isomorphism would in particular permute the degree multiset.
theorem distinct_degree_distinct_successor (ds : List Nat) (i j : Nat)
    (hi : i < ds.length) (hj : j < ds.length) (hd : ds[i] ≠ ds[j]) :
    ¬ (attachDegree ds i).Perm (attachDegree ds j) := by
  intro h
  have he := squareSum_perm h
  rw [attachment_square ds i hi, attachment_square ds j hj] at he
  omega

theorem unique_degree_fixed {n : Nat} (d : Fin n -> Nat) (f : Fin n -> Fin n)
    (hpres : ∀ x, d (f x) = d x) (v : Fin n)
    (hunique : ∀ w, d w = d v -> w = v) : f v = v :=
  hunique (f v) (hpres v)

-- Coupling the actual age process (suppressed clocks) and a full proxy.
-- Every count is allowed to jump only by one.
theorem up_crossing (uO uD : Nat) (h : uO ≤ uD) (he : uO+1 > uD) : uO = uD := by omega

theorem down_crossing_enabled (j uO uD bO bD : Nat)
    (hu : uO ≤ uD) (hb : bO ≤ bD) (hcross : bO+1 > bD)
    (hen : bO < j+uO) : bO = bD ∧ bD < j+uD := by omega

-- Exact race lower bound for P(J(E_b)=0), at a=1 and b=23/25.
def noLeafRace (a b : Rat) : Rat := a*b/((b+2*a+1)*(b+a+1))

theorem subcritical_bound :
    (0 : Rat) < 23/25 ∧ (23/25 : Rat) < 1 ∧
    (1-noLeafRace 1 (23/25))/(23/25) < 1 := by decide +kernel

-- Finite blocked rank recurrence: each row is at least its own
-- accumulated service times and at most that sum plus an upper gap.
def serviceSum (e : Nat -> Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => serviceSum e n + e (n+1)

def blockedRow (p e : Nat -> Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => max (blockedRow p e n) (p (n+1)) + e (n+1)

theorem blockedRow_lower (p e : Nat -> Rat) (n : Nat) :
    serviceSum e n ≤ blockedRow p e n := by
  induction n with
  | zero => simp [serviceSum, blockedRow]
  | succ n ih =>
    simp only [serviceSum, blockedRow]
    have h : blockedRow p e n ≤ max (blockedRow p e n) (p (n+1)) := by rw [Rat.max_def]; split <;> grind
    grind

theorem blockedRow_upper (p e : Nat -> Rat) (C : Rat) (hC : 0 ≤ C)
    (n : Nat) (h : ∀ j, 1 ≤ j -> j ≤ n -> p j ≤ serviceSum e (j-1)+C) :
    blockedRow p e n ≤ serviceSum e n+C := by
  induction n with
  | zero => simpa [serviceSum, blockedRow, Rat.zero_add] using hC
  | succ n ih =>
    have hprev : ∀ j, 1 ≤ j -> j ≤ n -> p j ≤ serviceSum e (j-1)+C := by
      intro j hj hjn
      exact h j hj (by omega)
    have h1 := ih hprev
    have h2 := h (n+1) (by omega) (by omega)
    have h2' : p (n+1) ≤ serviceSum e n+C := by simpa using h2
    have hm : max (blockedRow p e n) (p (n+1)) ≤ serviceSum e n+C := by rw [Rat.max_def]; split <;> assumption
    simp only [blockedRow, serviceSum]
    grind

-- A rooted plane forest: cons c r has one tree with child forest c,
-- followed by its remaining sibling forest r. A tree has r=nil.
inductive Forest where
  | nil : Forest
  | cons : Forest -> Forest -> Forest
  deriving DecidableEq, Repr

def Forest.nodes : Forest -> Nat
  | .nil => 0
  | .cons c r => 1+c.nodes+r.nodes

def Forest.code : Forest -> List Bool
  | .nil => []
  | .cons c r => true :: (c.code ++ (false :: r.code))

theorem Forest.code_length (f : Forest) : f.code.length = 2*f.nodes := by
  induction f with
  | nil => rfl
  | cons c r hc hr =>
    simp only [Forest.code, Forest.nodes, List.length_cons, List.length_append, hc, hr]
    omega

-- Parse a forest until a closing bracket or the end of the word.
def parseForest : Nat -> List Bool -> Option (Forest × List Bool)
  | 0, _ => none
  | _+1, [] => some (.nil, [])
  | _+1, false :: tail => some (.nil, false :: tail)
  | fuel+1, true :: tail => do
      let (child, more) <- parseForest fuel tail
      match more with
      | false :: after =>
        let (rest, endword) <- parseForest fuel after
        some (.cons child rest, endword)
      | _ => none

def delimiter : List Bool -> Prop
  | [] => True
  | false::_ => True
  | true::_ => False

theorem parse_code (f : Forest) (tail : List Bool) (ht : delimiter tail)
    (fuel : Nat) (hf : f.code.length < fuel) :
    parseForest fuel (f.code ++ tail) = some (f, tail) := by
  induction f generalizing tail fuel with
  | nil =>
    cases fuel with
    | zero => simp [Forest.code] at hf
    | succ fuel =>
      cases tail with
      | nil => rfl
      | cons b tail =>
        cases b with
        | false => rfl
        | true => simp [delimiter] at ht
  | cons c r hc hr =>
    cases fuel with
    | zero => simp at hf
    | succ fuel =>
      simp only [Forest.code, List.cons_append, List.append_assoc] at *
      have hcl : c.code.length < fuel := by simp at hf; omega
      have hrl : r.code.length < fuel := by simp at hf; omega
      have h1 := hc (false :: (r.code ++ tail)) (by simp [delimiter]) fuel hcl
      have h2 := hr tail ht fuel hrl
      simp only [parseForest] 
      rw [h1]
      simp [h2]

theorem Forest.code_injective {f g : Forest} (h : f.code = g.code) : f = g := by
  have hf := parse_code f [] (by simp [delimiter]) (f.code.length+1) (by omega)
  have hg := parse_code g [] (by simp [delimiter]) (f.code.length+1) (by rw [← h]; omega)
  simp only [List.append_nil] at hf hg
  have he : f.code.length = g.code.length := congrArg List.length h
  rw [he] at hg
  rw [h, hg] at hf
  exact (Prod.mk.inj (Option.some.inj hf)).1.symm

-- Stars-and-bars encoding: one closing bar after each coordinate.
-- It has exactly sum(x_i)+k bits, k of which are true.
def bars : List Nat -> List Bool
  | [] => []
  | n::ns => List.replicate n false ++ true :: bars ns

def parseBars : List Bool -> Nat -> Option (List Nat)
  | [], acc => if acc=0 then some [] else none
  | false::rest, acc => parseBars rest (acc+1)
  | true::rest, acc => (parseBars rest 0).map (fun xs => acc::xs)

theorem parse_bar_segment (n acc : Nat) (tail : List Bool) :
    parseBars (List.replicate n false ++ true::tail) acc =
      (parseBars tail 0).map (fun xs => (acc+n)::xs) := by
  induction n generalizing acc with
  | zero => simp [parseBars]
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, parseBars]
    rw [ih (acc+1)]
    have he : acc+1+n = acc+(n+1) := by omega
    rw [he]

theorem parse_bars (xs : List Nat) : parseBars (bars xs) 0 = some xs := by
  induction xs with
  | nil => rfl
  | cons n xs ih => simp [bars, parse_bar_segment, ih]

theorem bars_injective {xs ys : List Nat} (h : bars xs = bars ys) : xs = ys := by
  have h1 := parse_bars xs
  have h2 := parse_bars ys
  rw [h, h2] at h1
  exact (Option.some.inj h1).symm

theorem bars_length (xs : List Nat) : (bars xs).length = xs.sum + xs.length := by
  induction xs with
  | nil => rfl
  | cons n ns ih =>
    simp only [bars, List.length_append, List.length_replicate, List.length_cons,
      List.sum_cons, ih]
    omega

theorem bars_count_true (xs : List Nat) : (bars xs).count true = xs.length := by
  induction xs with
  | nil => rfl
  | cons n ns ih => simp [bars, List.count_append, List.count_replicate, ih]

-- Combining independent encodings loses no data.
theorem tree_decoration_injective {f g : Forest} {xs ys : List Nat}
    (h : (f.code,bars xs) = (g.code,bars ys)) : f = g ∧ xs = ys := by
  have hp := Prod.mk.inj h
  exact ⟨Forest.code_injective hp.1, bars_injective hp.2⟩

#print axioms increment_square
#print axioms attachment_square
#print axioms squareSum_perm
#print axioms distinct_degree_distinct_successor
#print axioms unique_degree_fixed
#print axioms up_crossing
#print axioms down_crossing_enabled
#print axioms subcritical_bound
#print axioms blockedRow_lower
#print axioms blockedRow_upper
#print axioms Forest.code_length
#print axioms parse_code
#print axioms Forest.code_injective
#print axioms parse_bar_segment
#print axioms parse_bars
#print axioms bars_injective
#print axioms bars_length
#print axioms bars_count_true
#print axioms tree_decoration_injective

end OrbitEntropy125
