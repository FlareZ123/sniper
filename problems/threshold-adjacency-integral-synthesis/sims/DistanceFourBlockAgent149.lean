import Std

structure Poly4 where
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  c4 : Int
  deriving DecidableEq, Repr

def add4 (p q : Poly4) : Poly4 :=
  { c0 := p.c0 + q.c0, c1 := p.c1 + q.c1, c2 := p.c2 + q.c2,
    c3 := p.c3 + q.c3, c4 := p.c4 + q.c4 }

def neg4 (p : Poly4) : Poly4 :=
  { c0 := -p.c0, c1 := -p.c1, c2 := -p.c2, c3 := -p.c3, c4 := -p.c4 }

def sub4 (p q : Poly4) : Poly4 := add4 p (neg4 q)

def mul4 (p q : Poly4) : Poly4 :=
  { c0 := p.c0 * q.c0
    c1 := p.c0 * q.c1 + p.c1 * q.c0
    c2 := p.c0 * q.c2 + p.c1 * q.c1 + p.c2 * q.c0
    c3 := p.c0 * q.c3 + p.c1 * q.c2 + p.c2 * q.c1 + p.c3 * q.c0
    c4 := p.c0 * q.c4 + p.c1 * q.c3 + p.c2 * q.c2 + p.c3 * q.c1 + p.c4 * q.c0 }

def constPoly (z : Int) : Poly4 :=
  { c0 := z, c1 := 0, c2 := 0, c3 := 0, c4 := 0 }

def xMinus (z : Int) : Poly4 :=
  { c0 := -z, c1 := 1, c2 := 0, c3 := 0, c4 := 0 }

def linearFactor (r : Int) : Poly4 := xMinus r

def det3 (a b c d e f g h i : Poly4) : Poly4 :=
  sub4 (sub4 (mul4 a (sub4 (mul4 e i) (mul4 f h)))
    (mul4 b (sub4 (mul4 d i) (mul4 f g))))
    (neg4 (mul4 c (sub4 (mul4 d h) (mul4 e g))))

def det4 (a b c d e f g h i j k l m n o p : Poly4) : Poly4 :=
  sub4 (sub4 (add4
    (mul4 a (det3 f g h j k l n o p))
    (mul4 c (det3 e f h i j l m n p)))
    (mul4 b (det3 e g h i k l m o p)))
    (mul4 d (det3 e f g i j k m n o))

def factors : Poly4 :=
  mul4 (mul4 (mul4 (linearFactor 35) (linearFactor 3))
    (linearFactor 2)) (linearFactor (-4))

def quotientDeterminant : Poly4 :=
  det4
    (xMinus 11) (constPoly (-3)) (constPoly (-16)) (constPoly (-7))
    (constPoly (-6)) (xMinus 3) (constPoly (-16)) (constPoly (-7))
    (constPoly (-12)) (constPoly (-6)) (xMinus 15) (constPoly (-7))
    (constPoly (-6)) (constPoly (-3)) (constPoly (-8)) (xMinus 7)

theorem distance_four_block_quotient_determinant_factors :
    quotientDeterminant = factors := by decide

theorem distance_four_block_multiplicities_sum : 12 + 8 + 4 = 24 := by decide

#print axioms distance_four_block_quotient_determinant_factors
