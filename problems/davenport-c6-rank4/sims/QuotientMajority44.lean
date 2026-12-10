import Std.Tactic

-- All quantities are integer counts; use doubled binomial counts.
theorem pair_surplus (m b : Int) (_hm : 0 <= m) (_hb : 0 <= b) (hbm : b <= m) :
    2 * (2*m+1)*b <= (m+1+b)*(m+b) := by
  have h := Int.mul_nonneg (show 0 <= m-b by omega) (show 0 <= m-b+1 by omega)
  grind

theorem cap_merge (c a b : Int) (_ha : 0 <= a) (_hb : 0 <= b)
    (hac : a <= c) (hbc : b <= c) (_hs : c <= a+b) :
    a*a+b*b <= c*c+(a+b-c)*(a+b-c) := by
  have h := Int.mul_nonneg (show 0 <= c-a by omega) (show 0 <= c-b by omega)
  grind

theorem cap_combine (a b : Int) (ha : 0 <= a) (hb : 0 <= b) :
    a*a+b*b <= (a+b)*(a+b) := by
  have h := Int.mul_nonneg ha hb
  grind

theorem majority_threshold (p : Int) (hp : 11 <= p) :
    0 < (p-12)*(p+1)+22 := by
  have h := Int.mul_nonneg (show 0 <= p-11 by omega) (show 0 <= p by omega)
  grind

theorem weighted_repeat_numerator (p : Int) :
    (p-4)*(p+1)-(4*p-7) = (p-1)*(p-6)-3 := by
  grind

#print axioms pair_surplus
#print axioms cap_merge
#print axioms cap_combine
#print axioms majority_threshold
#print axioms weighted_repeat_numerator

-- A fixed matching and one singleton: a scalar class can contain at most
-- one position per pair, plus the number of doubly occupied pairs.
def marked : Bool -> Nat | true => 1 | false => 0
def hits (ps : List (Bool × Bool)) : Nat :=
  (ps.map fun t => marked t.1 + marked t.2).sum
def doubles (ps : List (Bool × Bool)) : Nat :=
  (ps.map fun t => marked (t.1 && t.2)).sum

theorem pair_hits (a b : Bool) :
    marked a + marked b <= 1 + marked (a && b) := by
  cases a <;> cases b <;> decide

theorem matched_hits (ps : List (Bool × Bool)) :
    hits ps <= ps.length + doubles ps := by
  induction ps with
  | nil => simp [hits, doubles]
  | cons p ps ih =>
    obtain ⟨a,b⟩ := p
    have h := pair_hits a b
    simp only [hits, doubles, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem matched_surplus (ps : List (Bool × Bool)) (s : Bool) (B : Nat)
    (h : ps.length + 1 + B <= hits ps + marked s) : B <= doubles ps := by
  have hh := matched_hits ps
  have hs : marked s <= 1 := by cases s <;> decide
  omega

theorem threshold_seven (p : Int) (hp : 7 <= p) :
    0 < (p-1)*(p-6)-3 := by
  have h := Int.mul_nonneg (show 0 <= p-7 by omega) (show 0 <= p by omega)
  grind

#print axioms pair_hits
#print axioms matched_hits
#print axioms matched_surplus
#print axioms threshold_seven
