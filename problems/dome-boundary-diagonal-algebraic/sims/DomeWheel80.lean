import Std

namespace DomeWheel80

-- A valuation ring and its maximal ideal, presented by the exact closure
-- and inverse dichotomy needed below. Every valuation of a field supplies
-- this data, including higher-rank valuations and residue characteristic 2.
structure ValData (F : Type) [Lean.Grind.Field F] where
  good : F -> Prop
  small : F -> Prop
  goodZero : good 0
  goodOne : good 1
  goodAdd : {x y : F} -> good x -> good y -> good (x+y)
  goodSub : {x y : F} -> good x -> good y -> good (x-y)
  goodMul : {x y : F} -> good x -> good y -> good (x*y)
  smallZero : small 0
  smallGood : {x : F} -> small x -> good x
  smallAdd : {x y : F} -> small x -> small y -> small (x+y)
  smallSub : {x y : F} -> small x -> small y -> small (x-y)
  smallMul : {x y : F} -> small x -> good y -> small (x*y)
  oneNotSmall : Not (small 1)
  invSmall : (x : F) -> Not (good x) -> small (Inv.inv x)

variable {F : Type} [Lean.Grind.Field F] (V : ValData F)

def High (x : F) : Prop := Not (V.good x)
def Dom (x y : F) : Prop := And (Not (x = 0)) (V.small (y * Inv.inv x))

-- Determinant of the symmetric matrix with diagonal blocks
-- [[a,b],[b,d]], [[h,i],[i,j]], and cross block [[A,X],[C,B]].
def det4 {R : Type} [Lean.Grind.CommRing R]
    (a b d h i j A B C X : R) : R :=
  a * (d * (h*j-i*i) - C * (C*j-B*i) + B * (C*i-B*h))
  - b * (b * (h*j-i*i) - C * (A*j-X*i) + B * (A*i-X*h))
  + A * (b * (C*j-B*i) - d * (A*j-X*i) + B * (A*B-X*C))
  - X * (b * (C*i-B*h) - d * (A*i-X*h) + C * (A*B-X*C))

def rem4 {R : Type} [Lean.Grind.CommRing R]
    (a b d h i j A B C X w : R) : R :=
    (a*d-b*b)*(h*j-i*i)*w*w
    - a*C*C*j + 2*a*C*B*i - a*B*B*h
    + 2*b*A*C*j - 2*b*A*B*i - 2*b*X*C*i + 2*b*X*B*h
    - d*A*A*j + 2*d*A*X*i - d*X*X*h

theorem det_normalized {R : Type} [Lean.Grind.CommRing R]
    (a b d h i j A B C X w : R) :
    det4 a b d h i j A B C X * w^2 =
      ((A*B-X*C)*w)^2 + rem4 a b d h i j (A*w) (B*w) (C*w) (X*w) w := by
  unfold det4 rem4
  grind

-- Verify the actual rank-four identity for a Gram matrix of four vectors
-- in three dimensions. No division by 2, no characteristic assumption.
def dot3 {R : Type} [Lean.Grind.CommRing R] (p q : Prod R (Prod R R)) : R :=
  p.1*q.1 + p.2.1*q.2.1 + p.2.2*q.2.2

def gram3 {R : Type} [Lean.Grind.CommRing R] (p q : Prod R (Prod R R)) : R :=
  2 * dot3 p q

set_option maxHeartbeats 10000000 in
theorem gram_det_zero {R : Type} [Lean.Grind.CommRing R]
    (p q r s : Prod R (Prod R R)) :
    det4 (gram3 p p) (gram3 p q) (gram3 q q) (gram3 r r)
      (gram3 r s) (gram3 s s) (gram3 p r) (gram3 q s)
      (gram3 q r) (gram3 p s) = 0 := by
  unfold det4 gram3 dot3
  grind


-- Left multiplication by an integral element preserves the maximal ideal.
theorem smallMulLeft {x y : F} (hx : V.good x) (hy : V.small y) :
    V.small (x*y) := by
  have h := V.smallMul hy hx
  rw [Lean.Grind.CommSemiring.mul_comm] at h
  exact h

theorem smallSquareMinusOne {t : F} (ht : V.small t) :
    V.small ((1-t)^2 - 1) := by
  have h2 : V.good (1+1) := V.goodAdd V.goodOne V.goodOne
  have h := V.smallMul ht (V.goodSub (V.smallGood ht) h2)
  have heq : t*(t-(1+1)) = (1-t)^2 - 1 := by grind
  rw [heq] at h
  exact h

theorem rem4_small (a b d h i j A B C X w : F)
    (ha : V.good a) (hb : V.good b) (hd : V.good d)
    (hh : V.good h) (hi : V.good i) (hj : V.good j)
    (hA : V.small A) (hB : V.small B) (hC : V.small C)
    (hX : V.small X) (hw : V.small w) :
    V.small (rem4 a b d h i j A B C X w) := by
  have h2 : V.good (2 : F) := by
    have h := V.goodAdd V.goodOne V.goodOne
    have he : (1+1 : F) = 2 := by grind
    rw [he] at h
    exact h
  have gA := V.smallGood hA
  have gB := V.smallGood hB
  have gC := V.smallGood hC
  have gX := V.smallGood hX
  have gw := V.smallGood hw
  have m0 : V.small ((a*d-b*b)*(h*j-i*i)*w*w) :=
    V.smallMul (smallMulLeft V
      (V.goodMul (V.goodSub (V.goodMul ha hd) (V.goodMul hb hb))
        (V.goodSub (V.goodMul hh hj) (V.goodMul hi hi))) hw) gw
  have m1 : V.small (a*C*C*j) := V.smallMul (V.smallMul (smallMulLeft V ha hC) gC) hj
  have m2 : V.small (2*a*C*B*i) := V.smallMul (V.smallMul (smallMulLeft V (V.goodMul h2 ha) hC) gB) hi
  have m3 : V.small (a*B*B*h) := V.smallMul (V.smallMul (smallMulLeft V ha hB) gB) hh
  have m4 : V.small (2*b*A*C*j) := V.smallMul (V.smallMul (smallMulLeft V (V.goodMul h2 hb) hA) gC) hj
  have m5 : V.small (2*b*A*B*i) := V.smallMul (V.smallMul (smallMulLeft V (V.goodMul h2 hb) hA) gB) hi
  have m6 : V.small (2*b*X*C*i) := V.smallMul (V.smallMul (smallMulLeft V (V.goodMul h2 hb) hX) gC) hi
  have m7 : V.small (2*b*X*B*h) := V.smallMul (V.smallMul (smallMulLeft V (V.goodMul h2 hb) hX) gB) hh
  have m8 : V.small (d*A*A*j) := V.smallMul (V.smallMul (smallMulLeft V hd hA) gA) hj
  have m9 : V.small (2*d*A*X*i) := V.smallMul (V.smallMul (smallMulLeft V (V.goodMul h2 hd) hA) gX) hi
  have m10 : V.small (d*X*X*h) := V.smallMul (V.smallMul (smallMulLeft V hd hX) gX) hh
  unfold rem4
  exact V.smallSub (V.smallAdd (V.smallSub (V.smallAdd (V.smallSub (V.smallSub
      (V.smallAdd (V.smallSub (V.smallAdd (V.smallSub m0 m1) m2) m3) m4) m5) m6) m7) m8) m9) m10


theorem high_nonzero {x : F} (hx : High V x) : Not (x = 0) := by
  intro h
  apply hx
  rw [h]
  exact V.goodZero

theorem high_dom_good {x y : F} (hx : High V x) (hy : V.good y) :
    Dom V x y := by
  exact And.intro (high_nonzero V hx) (smallMulLeft V hy (V.invSmall x hx))

-- If the two near off-diagonal entries dominate the middle one and
-- are nonintegral, the distant entry strictly dominates both.  This
-- proves precisely the induction needed in the wheel argument using
-- no numerical value group and no residue-field arithmetic.
theorem block_no_integral_ratio (a b d h i j A B C X : F)
    (ha : V.good a) (hb : V.good b) (hd : V.good d)
    (hh : V.good h) (hi : V.good i) (hj : V.good j)
    (hA : High V A) (hB : High V B)
    (hAC : Dom V A C) (hBC : Dom V B C)
    (hdet : det4 a b d h i j A B C X = 0)
    (hbad : Or (V.good (X*Inv.inv A)) (V.good (X*Inv.inv B))) : False := by
  let u := Inv.inv A
  let v := Inv.inv B
  let w := u*v
  have hu : V.small u := V.invSmall A hA
  have hv : V.small v := V.invSmall B hB
  have hAu : A*u = 1 := Lean.Grind.Field.mul_inv_cancel hAC.1
  have hBv : B*v = 1 := Lean.Grind.Field.mul_inv_cancel hBC.1
  have hCu : V.small (C*u) := hAC.2
  have hCv : V.small (C*v) := hBC.2
  have hw : V.small w := V.smallMul hu (V.smallGood hv)
  have hAw : V.small (A*w) := by
    have he : A*w = v := by dsimp [w]; grind
    rw [he]
    exact hv
  have hBw : V.small (B*w) := by
    have he : B*w = u := by dsimp [w]; grind
    rw [he]
    exact hu
  have hCw : V.small (C*w) := by
    have he : C*w = (C*u)*v := by dsimp [w]; grind
    rw [he]
    exact V.smallMul hCu (V.smallGood hv)
  have hXw : V.small (X*w) := by
    rcases hbad with hx | hx
    . have he : X*w = (X*u)*v := by dsimp [w]; grind
      rw [he]
      exact smallMulLeft V hx hv
    . have he : X*w = (X*v)*u := by dsimp [w]; grind
      rw [he]
      exact smallMulLeft V hx hu
  let t := X*C*w
  have ht : V.small t := by
    rcases hbad with hx | hx
    . have he : t = (X*u)*(C*v) := by dsimp [t,w]; grind
      rw [he]
      exact smallMulLeft V hx hCv
    . have he : t = (X*v)*(C*u) := by dsimp [t,w]; grind
      rw [he]
      exact smallMulLeft V hx hCu
  have he : (A*B-X*C)*w = 1-t := by dsimp [t,w]; grind
  have hnorm := det_normalized a b d h i j A B C X w
  rw [hdet,he] at hnorm
  have hs := V.smallAdd (smallSquareMinusOne V ht)
    (rem4_small V a b d h i j (A*w) (B*w) (C*w) (X*w) w
      ha hb hd hh hi hj hAw hBw hCw hXw hw)
  have hm : (1-t)^2 - 1 + rem4 a b d h i j (A*w) (B*w) (C*w) (X*w) w = -1 := by
    grind
  rw [hm] at hs
  have hs1 := V.smallSub V.smallZero hs
  have h1 : (0 : F) - (-1) = 1 := by grind
  rw [h1] at hs1
  exact V.oneNotSmall hs1

theorem inverse_ratio (x y : F) (hx : Not (x = 0)) (hy : Not (y = 0)) :
    Inv.inv (x*Inv.inv y) = y*Inv.inv x := by
  have hxi := Lean.Grind.Field.mul_inv_cancel hx
  have hyi := Lean.Grind.Field.mul_inv_cancel hy
  have he : (x*Inv.inv y)*(y*Inv.inv x) = 1 := by grind
  have hz : Not (x*Inv.inv y = 0) := by
    intro h
    rw [h,Lean.Grind.Semiring.zero_mul] at he
    exact Lean.Grind.Field.zero_ne_one he
  have hi := Lean.Grind.Field.mul_inv_cancel hz
  calc
    Inv.inv (x*Inv.inv y) = Inv.inv (x*Inv.inv y)*1 := by grind
    _ = Inv.inv (x*Inv.inv y)*((x*Inv.inv y)*(y*Inv.inv x)) := by rw [he]
    _ = y*Inv.inv x := by grind

theorem dom_of_bad_ratio {x y : F} (hy : High V y)
    (h : Not (V.good (x*Inv.inv y))) : Dom V x y := by
  have hx : Not (x = 0) := by
    intro hx
    apply h
    rw [hx,Lean.Grind.Semiring.zero_mul]
    exact V.goodZero
  have hh := V.invSmall (x*Inv.inv y) h
  rw [inverse_ratio x y hx (high_nonzero V hy)] at hh
  exact And.intro hx hh

theorem block_dominance (a b d h i j A B C X : F)
    (ha : V.good a) (hb : V.good b) (hd : V.good d)
    (hh : V.good h) (hi : V.good i) (hj : V.good j)
    (hA : High V A) (hB : High V B)
    (hAC : Dom V A C) (hBC : Dom V B C)
    (hdet : det4 a b d h i j A B C X = 0) :
    And (High V X) (And (Dom V X A) (Dom V X B)) := by
  have hn := block_no_integral_ratio V a b d h i j A B C X
    ha hb hd hh hi hj hA hB hAC hBC hdet
  have hXA : Not (V.good (X*Inv.inv A)) := fun h => hn (Or.inl h)
  have hXB : Not (V.good (X*Inv.inv B)) := fun h => hn (Or.inr h)
  have hX : High V X := by
    intro h
    exact hXA (V.goodMul h (V.smallGood (V.invSmall A hA)))
  exact And.intro hX (And.intro (dom_of_bad_ratio V hA hXA) (dom_of_bad_ratio V hB hXB))

-- Matrix-level finite-wheel lemma. Indexing is the ordinary linear
-- order 0,...,n-1; the closing edge is separately assumed integral.
-- Stronger conclusion: at least one nonwrapping gap-two entry is good.
theorem matrix_wheel (n : Nat) (G : Nat -> Nat -> F)
    (hn : 4 <= n)
    (hdiag : forall i, i < n -> V.good (G i i))
    (hadj : forall i, i+1 < n -> V.good (G i (i+1)))
    (hclose : V.good (G 0 (n-1)))
    (hminor : forall i j, i+3 <= j -> j < n ->
       det4 (G i i) (G i (i+1)) (G (i+1) (i+1))
        (G (j-1) (j-1)) (G (j-1) j) (G j j)
        (G i (j-1)) (G (i+1) j) (G (i+1) (j-1)) (G i j) = 0) :
    Exists (fun i => And (i+2 < n) (V.good (G i (i+2)))) := by
  apply Classical.byContradiction
  intro hnone
  have hbase (i : Nat) (hi : i+2 < n) : High V (G i (i+2)) := by
    intro h
    exact hnone (Exists.intro i (And.intro hi h))
  have hgap : forall t i j : Nat, j = i+t+2 -> j < n ->
      And (High V (G i j))
        (And (Dom V (G i j) (G i (j-1)))
          (Dom V (G i j) (G (i+1) j))) := by
    intro t
    induction t with
    | zero =>
      intro i j he hj
      have he2 : j = i+2 := by omega
      have hj1 : j-1 = i+1 := by omega
      have hx : High V (G i j) := by rw [he2]; exact hbase i (by omega)
      have ha : V.good (G i (j-1)) := by rw [hj1]; exact hadj i (by omega)
      have hb : V.good (G (i+1) j) := by
        have he3 : j = (i+1)+1 := by omega
        rw [he3]
        exact hadj (i+1) (by omega)
      exact And.intro hx (And.intro (high_dom_good V hx ha) (high_dom_good V hx hb))
    | succ t ih =>
      intro i j he hj
      have hA := ih i (j-1) (by omega) (by omega)
      have hB := ih (i+1) j (by omega) hj
      have hBC : Dom V (G (i+1) j) (G (i+1) (j-1)) := hB.2.1
      have hAC : Dom V (G i (j-1)) (G (i+1) (j-1)) := hA.2.2
      have hlast : V.good (G (j-1) j) := by
        have h : j-1+1 = j := by omega
        have h' := hadj (j-1) (by omega)
        rw [h] at h'
        exact h'
      exact block_dominance V (G i i) (G i (i+1)) (G (i+1) (i+1))
        (G (j-1) (j-1)) (G (j-1) j) (G j j)
        (G i (j-1)) (G (i+1) j) (G (i+1) (j-1)) (G i j)
        (hdiag i (by omega)) (hadj i (by omega)) (hdiag (i+1) (by omega))
        (hdiag (j-1) (by omega)) hlast (hdiag j hj)
        hA.1 hB.1 hAC hBC (hminor i j (by omega) hj)
  have hc := (hgap (n-3) 0 (n-1) (by omega) (by omega)).1
  exact hc hclose

-- The actual coordinates and squared-distance hypotheses, not a
-- pre-assumed rank-four matrix. The equality relates Gram integrality
-- to rim/spoke squared distances in every field.
def vecSub {R : Type} [Lean.Grind.CommRing R]
    (p q : Prod R (Prod R R)) : Prod R (Prod R R) :=
  (p.1-q.1, p.2.1-q.2.1, p.2.2-q.2.2)

def sqdist {R : Type} [Lean.Grind.CommRing R]
    (p q : Prod R (Prod R R)) : R := dot3 (vecSub p q) (vecSub p q)

theorem gram_distance {R : Type} [Lean.Grind.CommRing R]
    (p q r : Prod R (Prod R R)) :
    gram3 (vecSub q p) (vecSub r p) = sqdist p q + sqdist p r - sqdist q r := by
  unfold gram3 sqdist dot3 vecSub
  grind

theorem gram_diag_distance {R : Type} [Lean.Grind.CommRing R]
    (p q : Prod R (Prod R R)) :
    gram3 (vecSub q p) (vecSub q p) = sqdist p q + sqdist p q := by
  unfold gram3 sqdist dot3 vecSub
  grind

theorem finite_wheel_chord (n : Nat) (p : Prod F (Prod F F))
    (q : Nat -> Prod F (Prod F F))
    (hn : 4 <= n)
    (hspoke : forall i, i < n -> V.good (sqdist p (q i)))
    (hrim : forall i, i+1 < n -> V.good (sqdist (q i) (q (i+1))))
    (hclose : V.good (sqdist (q 0) (q (n-1)))) :
    Exists (fun i => And (i+2 < n) (V.good (sqdist (q i) (q (i+2))))) := by
  let G := fun i j : Nat => gram3 (vecSub (q i) p) (vecSub (q j) p)
  have hdiag (i : Nat) (hi : i < n) : V.good (G i i) := by
    dsimp [G]
    rw [gram_diag_distance]
    exact V.goodAdd (hspoke i hi) (hspoke i hi)
  have hadj (i : Nat) (hi : i+1 < n) : V.good (G i (i+1)) := by
    dsimp [G]
    rw [gram_distance]
    exact V.goodSub (V.goodAdd (hspoke i (by omega)) (hspoke (i+1) hi)) (hrim i hi)
  have hc : V.good (G 0 (n-1)) := by
    dsimp [G]
    rw [gram_distance]
    exact V.goodSub (V.goodAdd (hspoke 0 (by omega)) (hspoke (n-1) (by omega))) hclose
  have hminor (i j : Nat) (_h : i+3 <= j) (_hj : j < n) :
      det4 (G i i) (G i (i+1)) (G (i+1) (i+1))
        (G (j-1) (j-1)) (G (j-1) j) (G j j)
        (G i (j-1)) (G (i+1) j) (G (i+1) (j-1)) (G i j) = 0 := by
    exact gram_det_zero (vecSub (q i) p) (vecSub (q (i+1)) p)
      (vecSub (q (j-1)) p) (vecSub (q j) p)
  have hex := matrix_wheel V n G hn hdiag hadj hc hminor
  cases hex with
  | intro i hp =>
    have hi := hp.1
    have hg := hp.2
    dsimp [G] at hg
    rw [gram_distance] at hg
    have h := V.goodSub (V.goodAdd (hspoke i (by omega)) (hspoke (i+2) hi)) hg
    have he : sqdist p (q i) + sqdist p (q (i+2)) -
        (sqdist p (q i) + sqdist p (q (i+2)) - sqdist (q i) (q (i+2))) =
        sqdist (q i) (q (i+2)) := by grind
    rw [he] at h
    exact Exists.intro i (And.intro hi h)

#print axioms det_normalized
#print axioms gram_det_zero
#print axioms block_no_integral_ratio
#print axioms block_dominance
#print axioms matrix_wheel
#print axioms gram_distance
#print axioms finite_wheel_chord

end DomeWheel80
