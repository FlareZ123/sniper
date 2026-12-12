import Std

namespace QuaternionStar22

structure Q where
  r : Rat
  i : Rat
  j : Rat
  k : Rat
  deriving DecidableEq

def zero : Q := ⟨0,0,0,0⟩
def real (a : Rat) : Q := ⟨a,0,0,0⟩
def conj (a : Q) : Q := ⟨a.r,-a.i,-a.j,-a.k⟩
def add (a b : Q) : Q := ⟨a.r+b.r,a.i+b.i,a.j+b.j,a.k+b.k⟩
def mul (a b : Q) : Q :=
  ⟨a.r*b.r-a.i*b.i-a.j*b.j-a.k*b.k,
   a.r*b.i+a.i*b.r+a.j*b.k-a.k*b.j,
   a.r*b.j-a.i*b.k+a.j*b.r+a.k*b.i,
   a.r*b.k+a.i*b.j-a.j*b.i+a.k*b.r⟩
def normSq (a : Q) : Rat := a.r*a.r+a.i*a.i+a.j*a.j+a.k*a.k

theorem mul_assoc (a b c : Q) : mul (mul a b) c = mul a (mul b c) := by
  cases a; cases b; cases c
  simp [mul,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem add_mul (a b c : Q) : mul (add a b) c = add (mul a c) (mul b c) := by
  cases a; cases b; cases c
  simp [mul,add,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem mul_add (a b c : Q) : mul a (add b c) = add (mul a b) (mul a c) := by
  cases a; cases b; cases c
  simp [mul,add,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem conj_mul (a : Q) : mul (conj a) a = real (normSq a) := by
  cases a
  simp [mul,conj,real,normSq,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem mul_conj (a : Q) : mul a (conj a) = real (normSq a) := by
  cases a
  simp [mul,conj,real,normSq,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem real_comm (r : Rat) (a : Q) : mul (real r) a = mul a (real r) := by
  cases a
  simp [real,mul,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem mul_real_cancel (r : Rat) (a b : Q) (hr : r ≠ 0)
    (h : mul a (real r) = mul b (real r)) : a = b := by
  cases a; cases b
  simp [mul,real,Q.mk.injEq] at h ⊢
  grind

theorem zero_mul (a : Q) : mul zero a = zero := by
  cases a
  simp [mul,zero,Q.mk.injEq]
  grind

theorem mul_zero (a : Q) : mul a zero = zero := by
  cases a
  simp [mul,zero,Q.mk.injEq]
  grind

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem norm_zero (a : Q) (h : normSq a = 0) : a = zero := by
  cases a with
  | mk r i j k =>
    simp [normSq] at h
    have hr := sq_nonneg r
    have hi := sq_nonneg i
    have hj := sq_nonneg j
    have hk := sq_nonneg k
    have hr0 : r*r = 0 := by grind
    have hi0 : i*i = 0 := by grind
    have hj0 : j*j = 0 := by grind
    have hk0 : k*k = 0 := by grind
    simp [zero,Q.mk.injEq]
    exact ⟨(Rat.mul_eq_zero.mp hr0).elim id id, (Rat.mul_eq_zero.mp hi0).elim id id, (Rat.mul_eq_zero.mp hj0).elim id id, (Rat.mul_eq_zero.mp hk0).elim id id⟩

theorem right_cancel (a b c : Q) (hc : c ≠ zero)
    (h : mul a c = mul b c) : a = b := by
  have hn : normSq c ≠ 0 := by
    intro hz; exact hc (norm_zero c hz)
  have he := congrArg (fun x => mul x (conj c)) h
  rw [mul_assoc, mul_assoc, mul_conj] at he
  exact mul_real_cancel _ _ _ hn he

theorem real_left (r : Rat) (a b : Q) : mul a (mul (real r) b) = mul (real r) (mul a b) := by
  rw [← mul_assoc, ← real_comm r a, mul_assoc]

def starLeft (q1 q2 lam : Q) : Prop :=
  ∃ x1 x2 x3 : Q,
    (x1 ≠ zero ∨ x2 ≠ zero ∨ x3 ≠ zero) ∧
    mul q1 x3 = mul lam x1 ∧ mul q2 x3 = mul lam x2 ∧
    add (mul (conj q1) x1) (mul (conj q2) x2) = mul lam x3

-- Literal 3x3 equal-diagonal star left-eigenvector equation, with its
-- denominator-cleared necessary and sufficient quaternionic reduction.
theorem starReduction (q1 q2 lam : Q) (hl : lam ≠ zero) :
    starLeft q1 q2 lam ↔
    add (mul (mul (conj q1) (conj lam)) q1)
        (mul (mul (conj q2) (conj lam)) q2) =
      mul (real (normSq lam)) lam := by
  constructor
  · rintro ⟨x1,x2,x3,hne,h1,h2,h3⟩
    have hx3 : x3 ≠ zero := by
      intro hz
      rw [hz,mul_zero] at h1 h2
      have hx1 : x1 = zero := by
        by_cases hx : x1 = zero
        · exact hx
        · have hh : mul lam x1 = mul zero x1 := by rw [zero_mul]; exact h1.symm
          exact False.elim (hl (right_cancel lam zero x1 hx hh))
      have hx2 : x2 = zero := by
        by_cases hx : x2 = zero
        · exact hx
        · have hh : mul lam x2 = mul zero x2 := by rw [zero_mul]; exact h2.symm
          exact False.elim (hl (right_cancel lam zero x2 hx hh))
      rcases hne with h | h | h
      · exact h hx1
      · exact h hx2
      · exact h hz
    have ha := congrArg (mul (conj lam)) h1
    have hb := congrArg (mul (conj lam)) h2
    rw [← mul_assoc, ← mul_assoc, conj_mul] at ha hb
    have hA : mul (mul (mul (conj q1) (conj lam)) q1) x3 =
        mul (conj q1) (mul (real (normSq lam)) x1) := by
      calc
        _ = mul (conj q1) (mul (mul (conj lam) q1) x3) := by simp only [mul_assoc]
        _ = _ := congrArg (mul (conj q1)) ha
    have hB : mul (mul (mul (conj q2) (conj lam)) q2) x3 =
        mul (conj q2) (mul (real (normSq lam)) x2) := by
      calc
        _ = mul (conj q2) (mul (mul (conj lam) q2) x3) := by simp only [mul_assoc]
        _ = _ := congrArg (mul (conj q2)) hb
    apply right_cancel _ _ x3 hx3
    rw [add_mul,hA,hB,real_left,real_left,← mul_add,h3,← mul_assoc]
  · intro h
    have hn : normSq lam ≠ 0 := by
      intro hz; exact hl (norm_zero lam hz)
    have hx : real (normSq lam) ≠ zero := by
      intro he
      exact hn (congrArg Q.r he)
    refine ⟨mul (conj lam) q1, mul (conj lam) q2, real (normSq lam), Or.inr (Or.inr hx), ?_, ?_, ?_⟩
    · rw [← mul_assoc, mul_conj, real_comm]
    · rw [← mul_assoc, mul_conj, real_comm]
    · simpa only [mul_assoc, real_comm (normSq lam) lam] using h

structure V where
  x : Rat
  y : Rat
  z : Rat
  deriving DecidableEq

def vzero : V := ⟨0,0,0⟩
def imag (q : Q) : V := ⟨q.i,q.j,q.k⟩
def pure (v : V) : Q := ⟨0,v.x,v.y,v.z⟩
def dot (a b : V) : Rat := a.x*b.x+a.y*b.y+a.z*b.z
def cross (a b : V) : V := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def va (a b : V) : V := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def sc (r : Rat) (v : V) : V := ⟨r*v.x,r*v.y,r*v.z⟩
def rot (q : Q) (v : V) : V := imag (mul (mul (conj q) (pure v)) q)

theorem rotFormula (q : Q) (v : V) :
    mul (mul (conj q) (pure v)) q =
      pure (va (va (sc (q.r*q.r-dot (imag q) (imag q)) v)
        (sc (2*dot (imag q) v) (imag q))) (sc (2*q.r) (cross v (imag q)))) := by
  cases q; cases v
  simp [mul,conj,pure,imag,dot,cross,va,sc,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem rotDot (q : Q) (v : V) :
    dot v (rot q v) + normSq q*dot v v =
      2*(q.r*q.r*dot v v + dot (imag q) v*dot (imag q) v) := by
  cases q; cases v
  simp [rot,mul,conj,pure,imag,dot,normSq]
  grind

theorem splitOne (q lam : Q) :
    mul (mul (conj q) (conj lam)) q =
      ⟨lam.r*normSq q,-(rot q (imag lam)).x,-(rot q (imag lam)).y,-(rot q (imag lam)).z⟩ := by
  cases q; cases lam
  simp [mul,conj,rot,pure,imag,normSq,Q.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

-- Full rational quaternionic eigenvector reduction to real part plus
-- a three-dimensional linear equation. No real spectral assumptions.
theorem starSplit (q1 q2 lam : Q) (hl : lam ≠ zero) :
    starLeft q1 q2 lam ↔
      lam.r*(normSq lam-(normSq q1+normSq q2))=0 ∧
      va (sc (normSq lam) (imag lam)) (va (rot q1 (imag lam)) (rot q2 (imag lam)))=vzero := by
  rw [starReduction _ _ _ hl,splitOne,splitOne]
  simp [add,mul,real,va,sc,imag,vzero,Q.mk.injEq,V.mk.injEq]
  constructor <;> intro h <;> grind

theorem dotAdd (a b c : V) : dot a (va b c) = dot a b + dot a c := by
  cases a; cases b; cases c
  simp [dot,va]
  grind

theorem dotScale (a b : V) (r : Rat) : dot a (sc r b) = r*dot a b := by
  cases a; cases b
  simp [dot,sc]
  grind

theorem dotZero (a : V) : dot a vzero = 0 := by
  cases a
  simp [dot,vzero]
  grind

theorem sq_pos (r : Rat) (hr : r ≠ 0) : 0 < r*r := by
  apply Rat.lt_of_le_of_ne (sq_nonneg r)
  intro h
  exact hr ((Rat.mul_eq_zero.mp h.symm).elim id id)

theorem dotSelfPos (v : V) (hv : v ≠ vzero) : 0 < dot v v := by
  cases v with
  | mk x y z =>
    have hx := sq_nonneg x
    have hy := sq_nonneg y
    have hz := sq_nonneg z
    simp [dot]
    have hn : 0 ≤ x*x+y*y+z*z := by grind
    apply Rat.lt_of_le_of_ne hn
    intro h
    have h1 : x*x=0 := by grind
    have h2 : y*y=0 := by grind
    have h3 : z*z=0 := by grind
    apply hv
    simp [vzero,V.mk.injEq]
    exact ⟨(Rat.mul_eq_zero.mp h1).elim id id,(Rat.mul_eq_zero.mp h2).elim id id,(Rat.mul_eq_zero.mp h3).elim id id⟩

-- Noncentral nonreal eigenvalues cannot occur if an edge has nonzero real part.
theorem realPartZero (q1 q2 lam : Q) (hl : lam ≠ zero)
    (hv : imag lam ≠ vzero) (hq : q1.r ≠ 0 ∨ q2.r ≠ 0)
    (h : starLeft q1 q2 lam) : lam.r = 0 := by
  let v := imag lam
  have hp := (starSplit _ _ _ hl).mp h
  by_cases ht : lam.r = 0
  · exact ht
  · exfalso
    have hnorm : normSq lam = normSq q1+normSq q2 := by
      rcases Rat.mul_eq_zero.mp hp.1 with h0 | h0
      · exact False.elim (ht h0)
      · grind
    have hd := congrArg (dot v) hp.2
    change dot v (va (sc (normSq lam) v) (va (rot q1 v) (rot q2 v))) = dot v vzero at hd
    rw [dotAdd,dotScale,dotAdd,dotZero,hnorm] at hd
    have h1 := rotDot q1 v
    have h2 := rotDot q2 v
    have hsum : q1.r*q1.r*dot v v + dot (imag q1) v*dot (imag q1) v +
        q2.r*q2.r*dot v v + dot (imag q2) v*dot (imag q2) v = 0 := by grind
    have hvp : 0 < dot v v := dotSelfPos v hv
    have hn1 := Rat.mul_nonneg (sq_nonneg q1.r) (Rat.le_of_lt hvp)
    have hn2 := Rat.mul_nonneg (sq_nonneg q2.r) (Rat.le_of_lt hvp)
    have hn3 := sq_nonneg (dot (imag q1) v)
    have hn4 := sq_nonneg (dot (imag q2) v)
    rcases hq with hq | hq
    · have hs := Rat.mul_pos (sq_pos q1.r hq) hvp
      grind
    · have hs := Rat.mul_pos (sq_pos q2.r hq) hvp
      grind

-- Rank-two pencil: bottom row with positive diagonal and nonzero coupling.
theorem axisAndSign (p s c x z : Rat) (hp : 0 < p) (hs : 0 < s)
    (h : p*z+4*s*c*x=0) : (z=0 ↔ c*x=0) ∧ (z ≠ 0 → z*(c*x)<0) := by
  constructor
  · constructor
    · intro hz
      rw [hz] at h
      have hf : 4*s ≠ 0 := by grind
      have he : (4*s)*(c*x)=0 := by grind
      exact (Rat.mul_eq_zero.mp he).elim (fun h => False.elim (hf h)) id
    · intro hx
      have he : p*z=0 := by grind
      exact (Rat.mul_eq_zero.mp he).elim (fun h => False.elim (by grind)) id
  · intro hz
    have h2 : (4*s)*(z*(c*x)) = -p*(z*z) := by grind
    have hpz := Rat.mul_pos hp (sq_pos z hz)
    by_cases hn : z*(c*x)<0
    · exact hn
    · exfalso
      have hnon : 0 ≤ z*(c*x) := by grind
      have hf : 0 ≤ 4*s := by grind
      have hm := Rat.mul_nonneg hf hnon
      grind

-- Gram-bound contradiction used to exclude a negative 2D eigenspace
-- in the two-edge star when the skew part is nonzero.
theorem twoEdgeNoPlane (A l m h2 : Rat) (hl : 0 < l)
    (hneg : A+l-m<0) (hgram : h2 ≤ A*l) (hdet : h2=l*(m-l)) : False := by
  have hh := Rat.mul_lt_mul_of_pos_left (show A < m-l by grind) hl
  grind

-- Sharp rational parameters for the explicit two-edge star family.
-- a=alpha^2, b=beta^2, d=delta^2, rho=r^2.
def radPoly (a b d rho : Rat) : Rat := (rho-b+d)^2-a*a+4*b*d

theorem starTwoRadii : radPoly (13/3) 4 1 (4/3)=0 ∧
    radPoly (13/3) 4 1 (14/3)=0 ∧
    0 < (4/3:Rat) ∧ 0 < (14/3:Rat) ∧
    (13/3:Rat)-4-1 < 0 := by decide +kernel

theorem starCommonAndHidden : radPoly (5/2) 1 1 (3/2)=0 ∧
    0 < (3/2:Rat) ∧ (5/2:Rat)-1-1=1/2 ∧ 0 < (1/2:Rat) := by decide +kernel

end QuaternionStar22
#print axioms QuaternionStar22.starReduction
#print axioms QuaternionStar22.rotFormula
#print axioms QuaternionStar22.rotDot
#print axioms QuaternionStar22.starSplit
#print axioms QuaternionStar22.realPartZero
#print axioms QuaternionStar22.axisAndSign
#print axioms QuaternionStar22.twoEdgeNoPlane
#print axioms QuaternionStar22.starTwoRadii
#print axioms QuaternionStar22.starCommonAndHidden
