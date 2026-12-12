import Std

namespace ProfileGraph30

def bxor : List Bool → Bool
  | [] => false
  | b::bs => b ^^ bxor bs

theorem bxor_append (xs ys : List Bool) : bxor (xs ++ ys) = (bxor xs ^^ bxor ys) := by
  induction xs with
  | nil => simp [bxor]
  | cons a xs ih =>
    simp only [List.cons_append,bxor,ih]
    cases a <;> cases bxor xs <;> cases bxor ys <;> rfl

def wt : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + wt bs

def refParity (B : α → α → Bool) (ext : α → Bool) (word : List α) (c : α) : Bool :=
  (ext c ^^ B c c) ^^ bxor (word.map (B c))

-- Excluding a distinguished occurrence from its row sum is exactly the
-- reference formula, with no restriction on repetitions or list length.
theorem literal_degree (B : α → α → Bool) (ext : α → Bool)
    (pre post : List α) (c : α) :
    (ext c ^^ bxor ((pre ++ post).map (B c))) = refParity B ext (pre ++ c::post) c := by
  simp only [refParity,List.map_append,List.map_cons,bxor_append,bxor]
  cases ext c <;> cases B c c <;> cases bxor (pre.map (B c)) <;>
    cases bxor (post.map (B c)) <;> rfl

theorem paired_profile_invariance (B : α → α → Bool) (ext : α → Bool)
    (word : List α) (c d : α) :
    refParity B ext (d::d::word) c = refParity B ext word c := by
  simp only [refParity,List.map_cons,bxor]
  cases B c d <;> cases bxor (word.map (B c)) <;> rfl

def oddCount (B : α → α → Bool) (ext : α → Bool) (word : List α) : Nat :=
  wt (word.map (refParity B ext word))

theorem oddCount_increment (B : α → α → Bool) (ext : α → Bool)
    (word : List α) (d : α) :
    oddCount B ext (d::d::word) = oddCount B ext word +
      (if refParity B ext word d then 2 else 0) := by
  have h : refParity B ext (d::d::word) = refParity B ext word := by
    funext c; exact paired_profile_invariance B ext word c d
  simp only [oddCount,List.map_cons,h,wt]
  cases refParity B ext word d <;> simp <;> omega

theorem evenCount_increment (B : α → α → Bool) (ext : α → Bool)
    (word : List α) (d : α) :
    (d::d::word).length - oddCount B ext (d::d::word) =
      word.length - oddCount B ext word + (if refParity B ext word d then 0 else 2) := by
  have hwt : ∀ bs : List Bool, wt bs ≤ bs.length := by
    intro bs
    induction bs with
    | nil => simp [wt]
    | cons b bs ih => cases b <;> simp [wt] <;> omega
  have h := hwt (word.map (refParity B ext word))
  simp only [List.length_map] at h
  change oddCount B ext word ≤ word.length at h
  rw [oddCount_increment]
  simp only [List.length_cons]
  cases refParity B ext word d <;> simp <;> omega

-- Degree parity across a literal 2-by-2 bipartite graph.
def crossBits (a b c d : Bool) : List Bool := [a^^b,c^^d,a^^c,b^^d]

theorem cross_total_even (a b c d : Bool) : bxor (crossBits a b c d) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem cross_nonconstant (a b c d : Bool) (h : ¬ (a=b ∧ b=c ∧ c=d)) :
    wt (crossBits a b c d) = 2 ∨ wt (crossBits a b c d) = 4 := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [wt,crossBits]

theorem cross_diagonal_difference (a b c d : Bool) (h : a ≠ d) :
    wt (crossBits a b c d) = 2 ∨ wt (crossBits a b c d) = 4 := by
  apply cross_nonconstant
  intro h'; exact h (h'.1.trans (h'.2.1.trans h'.2.2))

-- When both two-vertex internal groups have the same baseline bit g,
-- a nonconstant cross graph supplies a vector not parallel to the pure g increment.
theorem cross_shifted_weight (a b c d g : Bool) (h : ¬ (a=b ∧ b=c ∧ c=d)) :
    wt ((crossBits a b c d).map (fun x => x^^g)) = 2 ∨
    wt ((crossBits a b c d).map (fun x => x^^g)) = (if g then 0 else 4) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases g <;> simp_all [wt,crossBits]

-- The two independent marked-coin directions really identify their two
-- binomial counts, including the mixed (2,2) and pure four-vertex cases.
theorem directions_injective (g mixed : Bool) (a b a' b' : Nat)
    (h0 : (if g then 0 else 2)*a + (if mixed then 2 else if g then 4 else 0)*b =
          (if g then 0 else 2)*a' + (if mixed then 2 else if g then 4 else 0)*b')
    (h1 : (if g then 2 else 0)*a + (if mixed then 2 else if g then 0 else 4)*b =
          (if g then 2 else 0)*a' + (if mixed then 2 else if g then 0 else 4)*b') :
    a=a' ∧ b=b' := by
  cases g <;> cases mixed <;> simp at h0 h1 <;> omega

#print axioms literal_degree
#print axioms paired_profile_invariance
#print axioms oddCount_increment
#print axioms evenCount_increment
#print axioms cross_total_even
#print axioms cross_nonconstant
#print axioms cross_diagonal_difference
#print axioms cross_shifted_weight
#print axioms directions_injective

end ProfileGraph30
