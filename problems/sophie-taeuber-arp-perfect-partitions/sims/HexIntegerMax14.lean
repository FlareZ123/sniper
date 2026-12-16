import Std
import Std.Tactic

namespace HexIntegerMax14

structure Stencil where
  x : Int
  y : Int
  c : Int
  e : Int

def area (s : Stencil) : Int := 2*s.x*s.y - s.c*s.c - s.e*s.e

def positive (s : Stencil) : Prop :=
  0 <= s.c ∧ 0 <= s.e ∧ s.c <= s.x ∧ s.c <= s.y ∧ s.e <= s.x ∧ s.e <= s.y

def forwardSum (s : Stencil) : Int := s.x+s.y-s.c

def backwardSum (s : Stencil) : Int := s.x+s.y-s.e

def add (g h : Stencil) : Stencil := ⟨g.x+h.x,g.y+h.y,g.c+h.c,g.e+h.e⟩

def sub (g h : Stencil) : Stencil := ⟨g.x-h.x,g.y-h.y,g.c-h.c,g.e-h.e⟩

def mixed (u w : Stencil) : Int := u.x*w.y+u.y*w.x-u.c*w.c-u.e*w.e

theorem forward_gap (s : Stencil) :
    forwardSum s * forwardSum s - area s =
      (s.x-s.c)*(s.x-s.c)+(s.y-s.c)*(s.y-s.c)+s.e*s.e := by
  simp [forwardSum, area]
  grind

theorem backward_gap (s : Stencil) :
    backwardSum s * backwardSum s - area s =
      (s.x-s.e)*(s.x-s.e)+(s.y-s.e)*(s.y-s.e)+s.c*s.c := by
  simp [backwardSum, area]
  grind

theorem mixed_difference (g h : Stencil) : mixed (add g h) (sub g h) = area g-area h := by
  simp [mixed, add, sub, area]
  grind

theorem forward_nonnegative (s : Stencil) (hs : positive s) : 0 <= forwardSum s := by
  unfold positive at hs
  simp [forwardSum]
  omega

theorem backward_nonnegative (s : Stencil) (hs : positive s) : 0 <= backwardSum s := by
  unfold positive at hs
  simp [backwardSum]
  omega

theorem forward_square_ge (s : Stencil) : area s <= forwardSum s * forwardSum s := by
  have h := forward_gap s
  have h1 := (show 0 <= (s.x-s.c)*(s.x-s.c) by simpa [Int.pow_succ] using Int.sq_nonneg (s.x-s.c))
  have h2 := (show 0 <= (s.y-s.c)*(s.y-s.c) by simpa [Int.pow_succ] using Int.sq_nonneg (s.y-s.c))
  have h3 := (show 0 <= s.e*s.e by simpa [Int.pow_succ] using Int.sq_nonneg s.e)
  omega

theorem backward_square_ge (s : Stencil) : area s <= backwardSum s * backwardSum s := by
  have h := backward_gap s
  have h1 := (show 0 <= (s.x-s.e)*(s.x-s.e) by simpa [Int.pow_succ] using Int.sq_nonneg (s.x-s.e))
  have h2 := (show 0 <= (s.y-s.e)*(s.y-s.e) by simpa [Int.pow_succ] using Int.sq_nonneg (s.y-s.e))
  have h3 := (show 0 <= s.c*s.c by simpa [Int.pow_succ] using Int.sq_nonneg s.c)
  omega

-- A sum of two nonnegative spans, each with square at least A, exceeds D
-- whenever D^2 < 4A.  This needs no real square roots.
theorem two_spans_gt (a b A D : Int) (ha : 0<=a) (hb : 0<=b)
    (hA : A<=a*a) (hB : A<=b*b) (hD : 0<=D) (hgate : D*D < 4*A) : D<a+b := by
  apply Classical.byContradiction
  intro hn
  have hsum : a+b<=D := by omega
  by_cases hab : a<=b
  · have h2 : 2*a<=D := by omega
    have hm := Int.mul_le_mul_of_nonneg_right h2 (by omega : 0<=2*a)
    have hm2 := Int.mul_le_mul_of_nonneg_left h2 hD
    have hf : 4*(a*a)<=D*D := by grind
    omega
  · have h2 : 2*b<=D := by omega
    have hm := Int.mul_le_mul_of_nonneg_right h2 (by omega : 0<=2*b)
    have hm2 := Int.mul_le_mul_of_nonneg_left h2 hD
    have hf : 4*(b*b)<=D*D := by grind
    omega

-- Stencil at a vertex from the seven actual integer vertex values.
def stencil (p a b c d e f : Int) : Stencil :=
  ⟨a+d-2*p,c+f-2*p,a+c-b-p,d+f-e-p⟩

def mixedStar (u : Stencil) (p a b c d e f : Int) : Int :=
  (u.y-u.c)*(a-p)+u.c*(b-p)+(u.x-u.c)*(c-p)+
  (u.y-u.e)*(d-p)+u.e*(e-p)+(u.x-u.e)*(f-p)

theorem mixed_star_identity (u : Stencil) (p a b c d e f : Int) :
    mixed u (stencil p a b c d e f) = mixedStar u p a b c d e f := by
  simp [mixed, stencil, mixedStar]
  grind

theorem positive_add (g h : Stencil) (hg : positive g) (hh : positive h) : positive (add g h) := by
  unfold positive at *
  simp [add]
  omega

theorem forward_add (g h : Stencil) : forwardSum (add g h) = forwardSum g + forwardSum h := by
  simp [forwardSum, add]
  omega

theorem backward_add (g h : Stencil) : backwardSum (add g h) = backwardSum g + backwardSum h := by
  simp [backwardSum, add]
  omega

-- At an integer local maximum, if all forward positive-weight edges have
-- strictly smaller endpoint values, their total contribution is at least
-- the complete forward span.  Thus one positive-weight forward edge has
-- equal value whenever the forward span exceeds D.
theorem forward_plateau (u : Stencil) (p a b c d e f D : Int)
    (hu : positive u) (ha : a<=p) (hb : b<=p) (hc : c<=p)
    (hd : d<=p) (he : e<=p) (hf : f<=p)
    (hforce : -D <= mixedStar u p a b c d e f)
    (hspan : D<forwardSum u) :
    ((0<u.y-u.c ∧ a=p) ∨ (0<u.c ∧ b=p) ∨ (0<u.x-u.c ∧ c=p)) := by
  unfold positive at hu
  apply Classical.byContradiction
  intro hnone
  have h1 : (u.y-u.c)*(a-p) <= -(u.y-u.c) := by
    by_cases hz : u.y-u.c=0
    · rw [hz]; simp
    · have hpos : 0<u.y-u.c := by omega
      have hdrop : a-p <= -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hdrop (by omega : 0<=u.y-u.c)
      simpa using hm
  have h2 : u.c*(b-p) <= -u.c := by
    by_cases hz : u.c=0
    · rw [hz]; simp
    · have hpos : 0<u.c := by omega
      have hdrop : b-p <= -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hdrop (by omega : 0<=u.c)
      simpa using hm
  have h3 : (u.x-u.c)*(c-p) <= -(u.x-u.c) := by
    by_cases hz : u.x-u.c=0
    · rw [hz]; simp
    · have hpos : 0<u.x-u.c := by omega
      have hdrop : c-p <= -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hdrop (by omega : 0<=u.x-u.c)
      simpa using hm
  have h4 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0<=u.y-u.e) (by omega : d-p<=0)
  have h5 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0<=u.e) (by omega : e-p<=0)
  have h6 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0<=u.x-u.e) (by omega : f-p<=0)
  simp [mixedStar] at hforce
  simp [forwardSum] at hspan
  omega

theorem backward_plateau (u : Stencil) (p a b c d e f D : Int)
    (hu : positive u) (ha : a<=p) (hb : b<=p) (hc : c<=p)
    (hd : d<=p) (he : e<=p) (hf : f<=p)
    (hforce : -D <= mixedStar u p a b c d e f)
    (hspan : D<backwardSum u) :
    ((0<u.y-u.e ∧ d=p) ∨ (0<u.e ∧ e=p) ∨ (0<u.x-u.e ∧ f=p)) := by
  let rev : Stencil := ⟨u.x,u.y,u.e,u.c⟩
  have hp : positive rev := by
    unfold positive at hu ⊢
    simp [rev]
    omega
  have hfr : -D <= mixedStar rev p d e f a b c := by
    simp [mixedStar, rev] at hforce ⊢
    omega
  have hs : D<forwardSum rev := by simpa [forwardSum, backwardSum, rev] using hspan
  exact forward_plateau rev p d e f a b c D hp hd he hf ha hb hc hfr hs

-- Combined local theorem for two matched actual sites.
theorem matched_actual_forward (g h : Stencil) (p a b c d e f A D : Int)
    (hg : positive g) (hh : positive h)
    (hAg : A<=area g) (hAh : A<=area h)
    (hD : 0<=D) (hgate : D*D<4*A)
    (ha : a<=p) (hb : b<=p) (hc : c<=p) (hd : d<=p) (he : e<=p) (hf : f<=p)
    (hforce : -D<=mixedStar (add g h) p a b c d e f) :
    ((0<(add g h).y-(add g h).c ∧ a=p) ∨
      (0<(add g h).c ∧ b=p) ∨ (0<(add g h).x-(add g h).c ∧ c=p)) := by
  apply forward_plateau (add g h) p a b c d e f D (positive_add g h hg hh) ha hb hc hd he hf hforce
  rw [forward_add]
  exact two_spans_gt _ _ A D (forward_nonnegative g hg) (forward_nonnegative h hh)
    (Int.le_trans hAg (forward_square_ge g)) (Int.le_trans hAh (forward_square_ge h)) hD hgate

end HexIntegerMax14

#print axioms HexIntegerMax14.forward_gap
#print axioms HexIntegerMax14.backward_gap
#print axioms HexIntegerMax14.mixed_difference
#print axioms HexIntegerMax14.forward_square_ge
#print axioms HexIntegerMax14.backward_square_ge
#print axioms HexIntegerMax14.two_spans_gt
#print axioms HexIntegerMax14.mixed_star_identity
#print axioms HexIntegerMax14.forward_plateau
#print axioms HexIntegerMax14.backward_plateau
#print axioms HexIntegerMax14.matched_actual_forward
