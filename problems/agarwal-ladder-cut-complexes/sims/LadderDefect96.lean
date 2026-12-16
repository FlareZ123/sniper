import Lean

/- The integral cocycle with primitive defect for the bipartite ladder.
   The function gap depends on a chosen cut of the cyclic column order.
   These lemmas are universal in n and do not infer homotopy from finite tests. -/
namespace LadderDefect96

def gap (i j : Nat) : Int := if i < j then 1 else if i = j then 0 else -1

def next (n i : Nat) : Nat := if i + 1 = n then 0 else i + 1

def rect (i k j l : Nat) : Int := gap k l - gap i l - gap k j + gap i j

theorem gap_diag (i : Nat) : gap i i = 0 := by simp [gap]

theorem gap_skew (i j : Nat) : gap i j = -gap j i := by
  by_cases h : i < j
  · have h1 : ¬ j < i := by omega
    have h2 : j ≠ i := by omega
    simp [gap, h, h1, h2]
  · by_cases he : i = j
    · subst j
      simp [gap]
    · have h1 : j < i := by omega
      simp [gap, h, he, h1]

theorem rung_rect (i k : Nat) : rect i k i k = 0 := by
  unfold rect
  rw [gap_diag, gap_diag, gap_skew i k]
  omega

theorem disjoint_rect (n i j : Nat) (hn : 5 ≤ n) (hi : i < n) (hj : j < n)
    (h1 : i ≠ j) (h2 : i ≠ next n j) (h3 : next n i ≠ j)
    (h4 : next n i ≠ next n j) : rect i (next n i) j (next n j) = 0 := by
  unfold next at *
  split at h2 <;> split at h3 <;> split at h4 <;> simp_all [rect, gap] <;> omega

theorem adjacent_unit (n i : Nat) (hn : 5 ≤ n) (_hi : i < n) :
    rect i (next n i) (next n i) (next n (next n i)) = 1 := by
  unfold rect next gap
  split <;> simp_all <;> split <;> simp_all <;> omega

/- Exact algebraic form of the closed-walk identity.  Integer-valued
   cochains are used here; the written proof uses only addition and negatives,
   so applies to every abelian coefficient group. -/
abbrev Cochain := Nat → Nat → Nat → Int

def defect (z : Cochain) (a b c d : Nat) : Int :=
  z a b d - z a b c + z c d b - z c d a

def endpoint (a : Nat) : List Nat → Nat
  | [] => a
  | b :: bs => endpoint b bs

def walkSum (z : Cochain) (a : Nat) : List Nat → Nat → Int
  | [], _ => 0
  | b :: bs, w => z a b w + walkSum z b bs w

def edgeWalk (z : Cochain) (a b c : Nat) : List Nat → Int
  | [] => 0
  | d :: ds => defect z a b c d + edgeWalk z a b d ds

def pairSum (z : Cochain) (a : Nat) : List Nat → Int
  | [] => 0
  | b :: bs => edgeWalk z a b b bs + pairSum z b bs

theorem edge_walk_telescopes (z : Cochain) (a b c : Nat) (xs : List Nat) :
    edgeWalk z a b c xs = z a b (endpoint c xs) - z a b c
      + walkSum z c xs b - walkSum z c xs a := by
  induction xs generalizing c with
  | nil => simp [edgeWalk, endpoint, walkSum]
  | cons d ds ih =>
    simp only [edgeWalk, defect, endpoint, walkSum, ih]
    omega

theorem half_sum (z : Cochain) (ha : ∀ a b, z a b a = 0)
    (hb : ∀ a b, z a b b = 0) (a : Nat) (xs : List Nat) :
    pairSum z a xs = walkSum z a xs (endpoint a xs) - walkSum z a xs a := by
  induction xs generalizing a with
  | nil => simp [pairSum, walkSum]
  | cons b bs ih =>
    simp only [pairSum, edge_walk_telescopes, endpoint, walkSum, ih, ha, hb]
    omega

theorem closed_walk_half_sum (z : Cochain) (ha : ∀ a b, z a b a = 0)
    (hb : ∀ a b, z a b b = 0) (a : Nat) (xs : List Nat)
    (hclosed : endpoint a xs = a) : pairSum z a xs = 0 := by
  rw [half_sum z ha hb, hclosed]
  omega

def doubleDef (z : Cochain) (a : Nat) (xs : List Nat) (b : Nat) (ys : List Nat) : Int :=
  match xs with
  | [] => 0
  | c :: cs => edgeWalk z a c b ys + doubleDef z c cs b ys

theorem double_telescopes (z : Cochain) (a : Nat) (xs : List Nat) (b : Nat) (ys : List Nat) :
    doubleDef z a xs b ys = walkSum z a xs (endpoint b ys) - walkSum z a xs b
      + walkSum z b ys (endpoint a xs) - walkSum z b ys a := by
  induction xs generalizing a with
  | nil => simp [doubleDef, endpoint, walkSum]
  | cons c cs ih =>
    simp only [doubleDef, edge_walk_telescopes, walkSum, endpoint, ih]
    omega

theorem two_closed_walks (z : Cochain) (a : Nat) (xs : List Nat) (b : Nat) (ys : List Nat)
    (hx : endpoint a xs = a) (hy : endpoint b ys = b) : doubleDef z a xs b ys = 0 := by
  rw [double_telescopes, hx, hy]
  omega

#print axioms gap_diag
#print axioms gap_skew
#print axioms rung_rect
#print axioms disjoint_rect
#print axioms adjacent_unit
#print axioms edge_walk_telescopes
#print axioms half_sum
#print axioms closed_walk_half_sum
#print axioms double_telescopes
#print axioms two_closed_walks
end LadderDefect96
