import Lean

namespace DiagonalFive65

structure Row where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving Inhabited, DecidableEq, Repr

def plus (u v : Row) : Row := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩
def minus (u v : Row) : Row := ⟨u.a-v.a,u.b-v.b,u.c-v.c,u.d-v.d⟩
def neg (u : Row) : Row := ⟨-u.a,-u.b,-u.c,-u.d⟩
def dot (u : Row) (a b c d : Int) : Int := u.a*a+u.b*b+u.c*c+u.d*d

def nnz (u : Row) : Prop :=
  0 ≤ u.a ∧ 0 ≤ u.b ∧ 0 ≤ u.c ∧ 0 ≤ u.d ∧
  (0 < u.a ∨ 0 < u.b ∨ 0 < u.c ∨ 0 < u.d)
instance (u : Row) : Decidable (nnz u) := by unfold nnz; infer_instance

def signCert (u : Row) : Bool := decide (nnz u ∨ nnz (neg u))

theorem dot_plus (u v : Row) (a b c d : Int) :
  dot (plus u v) a b c d = dot u a b c d + dot v a b c d := by
  simp only [dot, plus, Int.add_mul]
  omega

theorem dot_minus (u v : Row) (a b c d : Int) :
  dot (minus u v) a b c d = dot u a b c d - dot v a b c d := by
  simp only [dot, minus, Int.sub_mul]
  omega

theorem dot_neg (u : Row) (a b c d : Int) :
  dot (neg u) a b c d = -(dot u a b c d) := by
  simp only [dot, neg, Int.neg_mul]
  omega

theorem nnz_pos (u : Row) (a b c d : Int) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) (h : nnz u) : 0 < dot u a b c d := by
  rcases h with ⟨h1,h2,h3,h4,h5⟩
  have t1 := Int.mul_nonneg h1 (Int.le_of_lt ha)
  have t2 := Int.mul_nonneg h2 (Int.le_of_lt hb)
  have t3 := Int.mul_nonneg h3 (Int.le_of_lt hc)
  have t4 := Int.mul_nonneg h4 (Int.le_of_lt hd)
  unfold dot
  rcases h5 with h5 | h5 | h5 | h5
  · have := Int.mul_pos h5 ha; omega
  · have := Int.mul_pos h5 hb; omega
  · have := Int.mul_pos h5 hc; omega
  · have := Int.mul_pos h5 hd; omega

theorem signCert_sound (u : Row) (a b c d : Int) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) (h : signCert u = true) : dot u a b c d ≠ 0 := by
  have h' : nnz u ∨ nnz (neg u) := of_decide_eq_true h
  intro h0
  rcases h' with h' | h'
  · have t := nnz_pos u a b c d ha hb hc hd h'; omega
  · have t := nnz_pos (neg u) a b c d ha hb hc hd h'
    rw [dot_neg] at t
    omega

def bad (E : List Row) : Bool :=
  E.any signCert || E.any (fun u => E.any (fun v => signCert (plus u v) || signCert (minus u v)))

theorem bad_sound (E : List Row) (a b c d : Int) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) (h : bad E = true) :
    ¬ (∀ u ∈ E, dot u a b c d = 0) := by
  intro hs
  rw [bad, Bool.or_eq_true] at h
  rcases h with h | h
  · obtain ⟨u,hu,ht⟩ := List.any_eq_true.mp h
    exact signCert_sound u a b c d ha hb hc hd ht (hs u hu)
  · obtain ⟨u,hu,h⟩ := List.any_eq_true.mp h
    obtain ⟨v,hv,h⟩ := List.any_eq_true.mp h
    rw [Bool.or_eq_true] at h
    rcases h with h | h
    · apply signCert_sound (plus u v) a b c d ha hb hc hd h
      rw [dot_plus, hs u hu, hs v hv]; rfl
    · apply signCert_sound (minus u v) a b c d ha hb hc hd h
      rw [dot_minus, hs u hu, hs v hv]; rfl

-- All permutations by insertion of the first element in all possible slots.
def insertions (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y::ys => (x::y::ys) :: (insertions x ys).map (fun zs => y::zs)
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (perms xs).flatMap (insertions x)

def diag (s : List Nat) : List Nat :=
  (List.range (2*s.length)).map (fun x => 2*(s.getD (x/2) 0)+x%2)
def comp (p q : List Nat) : List Nat := q.map (fun x => p.getD x 0)

-- Walk to the first return to start (fuel n is sufficient for a permutation).
def walk (p : List Nat) (start : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | fuel+1, x => if x == start then [] else x :: walk p start fuel (p.getD x 0)
def orbit (p : List Nat) (x : Nat) : List Nat := x :: walk p x p.length (p.getD x 0)
def cycles (p : List Nat) : List (List Nat) :=
  ((List.range p.length).map (orbit p)).filter (fun C => C.all (fun x => C.headD 0 ≤ x))

def row (c C : List Nat) : Row :=
  let bases := C.map (fun x => (c.getD x 0)/2)
  ⟨bases.count 0,bases.count 1,bases.count 2,bases.count 3⟩
def rows (s c : List Nat) : List Row := (cycles (comp (diag s) c)).map (row c)

-- Choose a partner for the first row and recurse on all remaining rows.
def systemsAux : Nat → List Row → List (List Row)
  | _, [] => [[]]
  | 0, _ => []
  | fuel+1, x::xs => (List.range xs.length).flatMap (fun j =>
      (systemsAux fuel (xs.eraseIdx j)).map (fun E => minus x (xs.getD j default) :: E))
def systems (r : Nat) (c : List Nat) : List (List Row) :=
  (perms (List.range r)).flatMap (fun s => systemsAux r (rows s c))

-- The four forbidden 5-cycle representatives in image-list form.
def c3 : List Nat := [0,2,4,5,3,1]
def c4a : List Nat := [0,2,4,1,7,5,6,3]
def c4b : List Nat := [0,2,4,3,5,7,6,1]
def c4c : List Nat := [0,2,5,1,4,7,6,3]

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem c3_all_bad : (systems 3 c3).all bad = true := by decide
theorem c4a_all_bad : (systems 4 c4a).all bad = true := by decide
theorem c4b_all_bad : (systems 4 c4b).all bad = true := by decide
theorem c4c_all_bad : (systems 4 c4c).all bad = true := by decide

theorem checked_system_impossible (r : Nat) (c : List Nat)
    (h : (systems r c).all bad = true) (E : List Row) (hE : E ∈ systems r c)
    (a b c' d : Int) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c') (hd : 0 < d) :
    ¬ (∀ u ∈ E, dot u a b c' d = 0) :=
  bad_sound E a b c' d ha hb hc hd (List.all_eq_true.mp h E hE)

def paired (L : List Nat) : Bool := L.all (fun n => L.count n % 2 == 0)
def witness (s c : List Nat) : Bool := paired ((cycles (comp (diag s) c)).map List.length)

-- Sixteen remaining orbit representatives have literal witnesses at unit weights.
def positiveWitnesses : List (List Nat × List Nat) := [
  ([1, 0, 2], [0, 2, 3, 4, 5, 1]),
  ([0, 2, 1], [0, 2, 3, 5, 1, 4]),
  ([1, 2, 0], [0, 2, 4, 1, 5, 3]),
  ([2, 0, 1], [0, 2, 5, 1, 3, 4]),
  ([0, 2, 1], [0, 2, 5, 4, 1, 3]),
  ([0, 2, 1], [0, 3, 4, 2, 5, 1]),
  ([0, 2, 1], [0, 3, 5, 4, 2, 1]),
  ([0, 2, 1, 3], [0, 2, 3, 4, 6, 5, 1, 7]),
  ([1, 0, 2, 3], [0, 2, 3, 5, 4, 6, 1, 7]),
  ([1, 0, 2, 3], [0, 2, 3, 5, 4, 7, 6, 1]),
  ([1, 3, 2, 0], [0, 2, 4, 1, 6, 5, 3, 7]),
  ([1, 2, 3, 0], [0, 2, 4, 6, 3, 5, 1, 7]),
  ([0, 1, 4, 2, 3], [0, 2, 4, 3, 6, 5, 8, 7, 1, 9]),
  ([0, 3, 1, 2, 4], [0, 2, 4, 3, 6, 5, 9, 7, 8, 1]),
  ([0, 1, 3, 4, 2], [0, 2, 4, 3, 7, 5, 6, 8, 1, 9]),
  ([0, 1, 4, 2, 3], [0, 3, 2, 5, 4, 7, 6, 9, 8, 1])]

theorem all_witnesses : positiveWitnesses.all (fun (s,c) => witness s c) = true := by decide

#print axioms all_witnesses
#print axioms dot_plus
#print axioms dot_minus
#print axioms dot_neg
#print axioms nnz_pos
#print axioms signCert_sound
#print axioms bad_sound
#print axioms c3_all_bad
#print axioms c4a_all_bad
#print axioms c4b_all_bad
#print axioms c4c_all_bad
#print axioms checked_system_impossible

end DiagonalFive65
