import Std

namespace SunTwoLarge10

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mul (X Y : Mat) : Mat :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩
def M (x : Int) : Mat := ⟨x, -1, x*(x-1), -x⟩
def det (X : Mat) : Int := X.a*X.d-X.b*X.c
def tr (X : Mat) : Int := X.a+X.d

theorem pair (a b : Int) : mul (M a) (M b) =
  ⟨b*(a-b+1), -(a-b), a*b*(a-b), a*(1-(a-b))⟩ := by
  simp [mul, M]
  constructor <;> grind

theorem cut_diagonal (d q r : Int) :
  (mul (mul (M d) ⟨0,q,r,0⟩) (M d)).a = d*(d*(d-1)*q-r) := by
  simp [mul, M]
  grind

theorem bad_cut_next_good (d q r : Int) (hd : 1 ≤ d) (h : q*r < 0) :
  d*(d-1)*q-r ≠ 0 := by
  intro h0
  have h1 : r = d*(d-1)*q := by omega
  have h2 : 0 ≤ d*(d-1) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ q*q := by simpa [Int.pow_succ] using Int.sq_nonneg q
  have h4 : 0 ≤ d*(d-1)*(q*q) := Int.mul_nonneg h2 h3
  rw [h1] at h
  have h5 : q*(d*(d-1)*q) = d*(d-1)*(q*q) := by grind
  omega

theorem four_cut (a b c d : Int) :
  let x := a-b
  let y := c-d
  let Q := mul (mul (M a) (M b)) (mul (M c) (M d))
  Q.a = d*(b*(x+1)*(y+1)-c*x*y) ∧
  Q.d = a*(c*(1-x)*(1-y)-b*x*y) := by
  dsimp
  rw [pair a b, pair c d]
  simp [mul]
  constructor <;> grind

theorem square_ge_one (x : Int) (hx : x ≠ 0) : 1 ≤ x*x := by
  by_cases h : x < 0
  · have h' : 1 ≤ -x := by omega
    have h'' := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ -x by omega)
    rw [Int.neg_mul_neg] at h''
    omega
  · have h' : 1 ≤ x := by omega
    have h'' := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ x by omega)
    omega

theorem impossible_four_bad (a b c d : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hc : 1 ≤ c) (hd : 1 ≤ d) :
  let Q := mul (mul (M a) (M b)) (mul (M c) (M d))
  Q.a ≠ 0 ∨ Q.d ≠ 0 := by
  dsimp
  by_cases h0 : (mul (mul (M a) (M b)) (mul (M c) (M d))).a = 0
  · right
    intro h1
    obtain ⟨e0,e1⟩ := four_cut a b c d
    rw [h0] at e0
    rw [h1] at e1
    have ea := (Int.mul_eq_zero.mp e0.symm).resolve_left (show d ≠ 0 by omega)
    have eb := (Int.mul_eq_zero.mp e1.symm).resolve_left (show a ≠ 0 by omega)
    let x := a-b
    let y := c-d
    change b*(x+1)*(y+1)-c*x*y=0 at ea
    change c*(1-x)*(1-y)-b*x*y=0 at eb
    have eq0 : b*(x+1)*(y+1)=c*x*y := by omega
    have eq1 : c*(1-x)*(1-y)=b*x*y := by omega
    have hb0 : b ≠ 0 := by omega
    have hc0 : c ≠ 0 := by omega
    have hx : x ≠ 0 := by
      intro hx0
      rw [hx0] at eq0 eq1
      simp at eq0 eq1
      have hy0 := (Int.mul_eq_zero.mp eq0).resolve_left hb0
      have hy1 := (Int.mul_eq_zero.mp eq1).resolve_left hc0
      omega
    have hy : y ≠ 0 := by
      intro hy0
      rw [hy0] at eq0 eq1
      simp at eq0 eq1
      have hx0 := (Int.mul_eq_zero.mp eq0).resolve_left hb0
      have hx1 := (Int.mul_eq_zero.mp eq1).resolve_left hc0
      omega
    have prod : (b*(x+1)*(y+1))*(c*(1-x)*(1-y))=(c*x*y)*(b*x*y) := by rw [eq0,eq1]
    have hp : b*c*(1-x*x-y*y)=0 := by grind
    have hsum' := (Int.mul_eq_zero.mp hp).resolve_left (Int.mul_ne_zero hb0 hc0)
    have xx := square_ge_one x hx
    have yy := square_ge_one y hy
    omega
  · exact Or.inl h0

def opp (a b : Int) : Int := tr (mul (mul (M a) (M 1)) (mul (M b) (M 1)))

theorem opp_shift (u v : Int) : opp (u+3) (v+3) =
  u*u*v*v + 3*u*u*v + (u*u-u) + 3*u*v*v + 7*u*v + (v*v-v) - 6 := by
  simp [opp, tr, mul, M]
  grind

theorem opp_positive (u v : Int) (hu : 1 ≤ u) (hv : 1 ≤ v) :
  0 < opp (u+3) (v+3) := by
  rw [opp_shift]
  have uu : 0 ≤ u*u-u := by
    have := Int.mul_nonneg (show 0 ≤ u by omega) (show 0 ≤ u-1 by omega)
    grind
  have vv : 0 ≤ v*v-v := by
    have := Int.mul_nonneg (show 0 ≤ v by omega) (show 0 ≤ v-1 by omega)
    grind
  have uv : 1 ≤ u*v := by
    have := Int.mul_le_mul_of_nonneg_left hv (show 0 ≤ u by omega)
    grind
  have hu0 : 0 ≤ u := by omega
  have hv0 : 0 ≤ v := by omega
  have h0 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hu0 hu0) hv0) hv0
  have h1 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 3 by decide) hu0) hu0) hv0
  have h2 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 3 by decide) hu0) hv0) hv0
  have h3 : 1 ≤ 7*(u*v)-6 := by omega
  have h4 : 7*u*v=7*(u*v) := by grind
  omega

theorem opp_zero (a b : Int) (ha : 3 ≤ a) (hb : 3 ≤ b) (h : opp a b = 0) :
  (a=3 ∧ b=6) ∨ (a=6 ∧ b=3) := by
  have hh : opp ((a-3)+3) ((b-3)+3) = 0 := by simpa using h
  by_cases ha0 : a = 3
  · have hh' : (b-6)*(b-1)=0 := by
      rw [opp_shift] at hh
      rw [ha0] at hh
      grind
    have hb6 := (Int.mul_eq_zero.mp hh').resolve_right (show b-1 ≠ 0 by omega)
    exact Or.inl ⟨ha0, by omega⟩
  · by_cases hb0 : b = 3
    · have hh' : (a-6)*(a-1)=0 := by
        rw [opp_shift] at hh
        rw [hb0] at hh
        grind
      have ha6 := (Int.mul_eq_zero.mp hh').resolve_right (show a-1 ≠ 0 by omega)
      exact Or.inr ⟨by omega,hb0⟩
    · have hp := opp_positive (a-3) (b-3) (by omega) (by omega)
      omega

theorem six_binary_cut (a b : Int) :
  (mul (mul (M 1) (mul (M a) (M b))) (M 1)).a = b*(1+(a-b)*(1-a)) := by
  simp [mul, M]
  grind

theorem six_good (a b : Int) (ha : 2 ≤ a) (hb : 2 ≤ b) :
  (mul (mul (M 1) (mul (M a) (M b))) (M 1)).a ≠ 0 := by
  rw [six_binary_cut]
  intro h
  have hb0 : b ≠ 0 := by omega
  have h0 := (Int.mul_eq_zero.mp h).resolve_left hb0
  have h1 : (a-b)*(a-1)=1 := by grind
  have h2 : 1 ≤ a-b := by
    by_cases h2 : a-b ≤ 0
    · have := Int.mul_nonpos_of_nonpos_of_nonneg h2 (show 0 ≤ a-1 by omega)
      omega
    · omega
  have h3 : a-1 ≤ 1 := by
    have := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ a-1 by omega)
    omega
  omega

theorem triple_cut (a b c : Int) :
  let Q := mul (mul (M a) (M b)) (M c)
  Q.a = c*((a-b)*(b-c+1)+b) ∧
  Q.d = -a*((a-b)*(b-c)+c) ∧
  Q.b = -((a-b)*(b-c)+b) ∧
  Q.c = a*c*((a-b)*(b-c)+a-b+c-1) := by
  simp [mul, M]
  constructor
  · grind
  · constructor
    · grind
    · constructor <;> grind

theorem triple_antidiag (a b c : Int) (ha : 1 ≤ a) (_hb : 1 ≤ b) (hc : 1 ≤ c)
    (h0 : (mul (mul (M a) (M b)) (M c)).a = 0)
    (h1 : (mul (mul (M a) (M b)) (M c)).d = 0) :
    a = c ∧ a=(a-b)*(a-b) := by
  obtain ⟨e0,e1,_,_⟩ := triple_cut a b c
  rw [h0] at e0
  rw [h1] at e1
  have p := (Int.mul_eq_zero.mp e0.symm).resolve_left (show c ≠ 0 by omega)
  have q := (Int.mul_eq_zero.mp e1.symm).resolve_left (show -a ≠ 0 by omega)
  have h : a=c := by grind
  constructor
  · exact h
  · grind

theorem triple_not_diagonal (a b c : Int) (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) :
    let Q := mul (mul (M a) (M b)) (M c)
    Q.b ≠ 0 ∨ Q.c ≠ 0 := by
  dsimp
  by_cases h0 : (mul (mul (M a) (M b)) (M c)).b = 0
  · right
    intro h1
    obtain ⟨_,_,e0,e1⟩ := triple_cut a b c
    rw [h0] at e0
    rw [h1] at e1
    have p : (a-b)*(b-c)+b = 0 := by omega
    have q := (Int.mul_eq_zero.mp e1.symm).resolve_left (Int.mul_ne_zero (show a ≠ 0 by omega) (show c ≠ 0 by omega))
    have heq : c = b-(a-b)+1 := by omega
    have bad : (a-b)*(a-b-1) = -b := by grind
    let x := a-b
    change x*(x-1) = -b at bad
    have hn : 0 ≤ x*(x-1) := by
      by_cases h : 0 < x
      · exact Int.mul_nonneg (by omega) (by omega)
      · have := Int.mul_nonneg (show 0 ≤ -x by omega) (show 0 ≤ -(x-1) by omega)
        rwa [Int.neg_mul_neg] at this
    omega
  · exact Or.inl h0

def five (a c : Int) : Mat := mul (mul (mul (mul (M 1) (M c)) (M 1)) (M a)) (M 1)

theorem five_entry (a c : Int) : (five a c).c = a*c*((a-2)*(c-2)-1) := by
  simp [five,mul,M]
  grind

theorem five_not_diagonal (a c : Int) (ha : 2 ≤ a) (hc : 2 ≤ c) :
    (five a c).b ≠ 0 ∨ (five a c).c ≠ 0 := by
  by_cases h : (five a c).c=0
  · left
    have e := five_entry a c
    rw [h] at e
    have h0 := (Int.mul_eq_zero.mp e.symm).resolve_left (Int.mul_ne_zero (show a ≠ 0 by omega) (show c ≠ 0 by omega))
    have h1 : (a-2)*(c-2)=1 := by omega
    have h2 : 1 ≤ a-2 := by
      by_cases h2 : a=2
      · simp [h2] at h1
      · omega
    have h3 : 1 ≤ c-2 := by
      by_cases h3 : c=2
      · simp [h3] at h1
      · omega
    have h4 := Int.mul_le_mul_of_nonneg_left h3 (show 0 ≤ a-2 by omega)
    have h5 := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ c-2 by omega)
    have ea : a=3 := by omega
    have ec : c=3 := by omega
    rw [ea,ec]
    decide
  · exact Or.inr h

#print axioms pair
#print axioms bad_cut_next_good
#print axioms impossible_four_bad
#print axioms opp_zero
#print axioms six_good
#print axioms triple_antidiag
#print axioms triple_not_diagonal
#print axioms five_not_diagonal
end SunTwoLarge10
