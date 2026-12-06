import Lean
open Lean.Grind

/-! Four-club principal-minor companion. Universal scalar obstructions and
    exact characteristic-two polynomial certificates. The geometric Moore
    determinant, affine holes lemma and coefficient-selection bridge are
    proved in the accompanying manuscript, not assumed as a Lean theorem. -/
namespace FourClub16
section Universal
variable {F : Type} [Field F] [IsCharP F 2]

-- If the first coefficient A is zero, but B,C are nonzero, the first
-- four index window already contradicts the two triple and two pair minors.
theorem zeroA_nonzeroBC (b c x y v w : F) (hb : b ≠ 0) (hc : c ≠ 0)
    (hxy : x*y=0) (h7 : y+b^3*x=c) (h9 : v*w=b^3)
    (h11 : x^2*w+b*y^2*v=0) : False := by
  rcases Field.of_mul_eq_zero hxy with hx | hy
  · have hy' : y=c := by grind
    have hv : v ≠ 0 := by
      intro hz; have : b^3=0 := by grind
      exact hb (Field.of_pow_eq_zero b 3 this)
    grind
  · have hx' : x ≠ 0 := by grind
    have hw : w ≠ 0 := by
      intro hz; have : b^3=0 := by grind
      exact hb (Field.of_pow_eq_zero b 3 this)
    grind

-- A=B=0, C,D nonzero. After d1=1,e1=0,d2=0,e2=C,
-- the minor 23 is C^(-1)(C^3 v+w)^2, and its coefficient is zero.
theorem zeroAB (c t v w p : F) (hc : c ≠ 0) (ht : t ≠ 0)
    (h15 : w+c^3*v=t) (h21 : c^5*p=c^3)
    (h23 : c^5*v^2+c*p*w^2=0) : False := by
  have hp : c^2*p=1 := by
    have h : c^3*(c^2*p+1)=0 := by grind
    have h3 : c^3 ≠ 0 := by intro hz; exact hc (Field.of_pow_eq_zero c 3 hz)
    grind
  have hz : t^2=0 := by grind
  exact ht (Field.of_pow_eq_zero t 2 hz)

-- A=0, B scaled to 1, C=0: two adjacent odd-distance pairs force
-- the even differences to vanish, the coefficient 21 gives D=1.
theorem alternatingReduction (x y v w p q t : F)
    (h5 : x*y=0) (h7 : x+y=0) (h9 : v*w=1)
    (h17 : p*q=0) (h19 : v^2*q+w^2*p=0)
    (h21 : x^5*q+y^5*p=1+t) (h15 : v+w=1+t) :
    x=0 ∧ y=0 ∧ p=0 ∧ q=0 ∧ t=1 ∧ v=1 ∧ w=1 := by
  have hx : x=0 := by
    have hz : x^2=0 := by grind
    exact Field.of_pow_eq_zero x 2 hz
  have hy : y=0 := by grind
  have hv : v≠0 := by grind
  have hw : w≠0 := by grind
  have hpq : p=0 ∧ q=0 := by
    rcases Field.of_mul_eq_zero h17 with hp | hq
    · have h : v^2*q=0 := by grind
      grind
    · have h : w^2*p=0 := by grind
      grind
  obtain ⟨hp,hq⟩ := hpq
  have ht : t=1 := by grind
  have hvw : v=w := by grind
  have hvs : (v+1)^2=0 := by grind
  have hv' : v+1=0 := Field.of_pow_eq_zero (v+1) 2 hvs
  grind

theorem alternatingLast (s t : F) (hp : s*t=1)
    (hm : (1+s)*(1+t)=0) : s=1 ∧ t=1 := by
  have h : s+t=0 := by grind
  have hs : (s+1)^2=0 := by grind
  have hs' : s+1=0 := Field.of_pow_eq_zero (s+1) 2 hs
  grind

-- A=1,B=0,C nonzero. The 19 and 17 minors give D=C;
-- 15,21,23 then force C=D=1 and the fourth difference (1,0).
theorem shearZeroB (c t v w p q : F) (hc : c≠0)
    (h9 : v*w=c) (h17 : p*q=c+t) (h19 : v^2*q=0)
    (h21 : c^5*p=c^3) (h15 : w+c^3*v=c+t)
    (h23 : c^5*v^2+c*p*w^2=c^3+c) :
    c=1 ∧ t=1 ∧ v=1 ∧ w=1 ∧ p=1 ∧ q=0 := by
  have hv : v≠0 := by grind
  have hq : q=0 := by grind
  have ht : t=c := by grind
  have hp : c^2*p=1 := by
    have h : c^3*(c^2*p+1)=0 := by grind
    have h3 : c^3≠0 := by intro hz; exact hc (Field.of_pow_eq_zero c 3 hz)
    grind
  have hw : w=c^3*v := by grind
  have hz : c^3+c=0 := by grind
  have hcc : (c+1)^2=0 := by grind
  have hc' : c+1=0 := Field.of_pow_eq_zero (c+1) 2 hcc
  have hc1 : c=1 := by grind
  have hv2 : (v+1)^2=0 := by grind
  have hv' : v+1=0 := Field.of_pow_eq_zero (v+1) 2 hv2
  grind

theorem shearZeroBC (p q s t D : F) (hD : D≠0)
    (h17 : p*q=D) (h33 : s*t=D) (h35 : p^2*t=0) : False := by
  grind

-- Singular fourth-index window with b*x=1. The preceding identities
-- force c=b=1, and then v=w=1; this is the pre-elimination branch.
theorem singularFirst (b x y c v w : F) (hb : b≠0)
    (hx : b*x=1) (h5 : x*y=b) (h7 : b^3*x+y=b+c)
    (h9 : v*w=b^3+b+c) (h11 : x^2*w+b*y^2*v=b^3+b)
    (h13 : x*w+b^4*y*v=b^2*c+b) :
    b=1 ∧ x=1 ∧ y=1 ∧ c=1 ∧ v=1 ∧ w=1 := by
  have hy : y=b^2 := by grind
  have hc : c=b := by grind
  have h : (b+1)^3=0 := by grind
  have hb' : b+1=0 := Field.of_pow_eq_zero (b+1) 3 h
  have hb1 : b=1 := by grind
  have hv : (v+1)^2=0 := by grind
  have hv' : v+1=0 := Field.of_pow_eq_zero (v+1) 2 hv
  grind

theorem singularSecond (p q : F) (h19 : p+q=0) (h31 : p+q+1=0) : False := by
  grind

-- The rank-one residual linear system in GF(16) has a unique solution
-- even in an arbitrary characteristic-two extension.
theorem rankOne (p q : F) (h : p+q=0) (hp : p*q=1) : p=1 ∧ q=1 := by
  have hs : (p+1)^2=0 := by grind
  have hp' : p+1=0 := Field.of_pow_eq_zero (p+1) 2 hs
  grind

-- Literal Frobenius-Toeplitz minors; signs are all plus in char 2.
def entry (d e : Nat → F) (i j : Nat) : F :=
  if i<j then d (j-i)^(2^i) else if j<i then e (i-j)^(2^j) else 0

def laplace (d e : Nat → F) : List Nat → List Nat → F
  | [],_ => 1
  | i::is,js => (js.map fun j => entry d e i j * laplace d e is (js.erase j)).sum

def minor (d e : Nat → F) (is : List Nat) := laplace d e is is

def weight (is : List Nat) := (is.map fun i => 2^i).sum

-- Strict boundary: coefficient at k=2^n-1 is not part of the law.
def MinorLaw (n : Nat) (H d e : Nat → F) : Prop :=
  ∀ is : List Nat, is.Nodup → (∀ i ∈ is, i<n) → weight is<2^n-1 →
    minor d e is=H (weight is)

theorem m0124 (d e : Nat → F) (h1 : d 1=1) (he1 : e 1=0)
    (h2 : d 2=0) (he4 : e 4=0) :
    minor d e [0,1,2,4] = e 2^5*d 3^2+e 2*d 4*e 3^2 := by
  simp [minor,laplace,entry,h1,he1,h2,he4]; grind

#print axioms zeroA_nonzeroBC
#print axioms zeroAB
#print axioms alternatingReduction
#print axioms alternatingLast
#print axioms shearZeroB
#print axioms shearZeroBC
#print axioms singularFirst
#print axioms singularSecond
#print axioms rankOne
#print axioms m0124
end Universal
end FourClub16

namespace FourClub16.Certificate
-- Integer bit-polynomials: bit i is the coefficient of b^i.
def cmulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, z => z
  | k+1, a,b,z => cmulAux k (a/2) (2*b) (if a%2=1 then Nat.xor z b else z)
def cmul (a b : Nat) : Nat := cmulAux (a.log2+1) a b 0
def cpow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => cmul a (cpow a n)
def padd : List Nat → List Nat → List Nat
  | [],bs => bs
  | as,[] => as
  | a::as,b::bs => Nat.xor a b :: padd as bs
def pmul : List Nat → List Nat → List Nat
  | [],_ => []
  | a::as,bs => padd (bs.map (cmul a)) (0::pmul as bs)
def norm (a : List Nat) := (a.reverse.dropWhile (· == 0)).reverse
def P : List Nat := [0x20, 0x50, 0x2, 0x55, 0x2, 0x50, 0x20]
def J : List Nat := [0x4, 0x0, 0x55, 0x0, 0x4]
def G : List Nat := [0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x1100000000, 0xaa80000000, 0x15000000000, 0xa0a2000000, 0x15455000000, 0x280a0800000, 0x440000000, 0xa2a2a80000, 0x5050040000, 0x8a2a208000, 0x10504040000, 0xa22008000, 0x15554044000, 0xa2a0a8800, 0x14400450000, 0x822a88000, 0x15515414000, 0x0, 0x15515414000, 0x822a88000, 0x14400450000, 0xa2a0a8800, 0x15554044000, 0xa22008000, 0x10504040000, 0x8a2a208000, 0x5050040000, 0xa2a2a80000, 0x440000000, 0x280a0800000, 0x15455000000, 0xa0a2000000, 0x15000000000, 0xaa80000000, 0x1100000000]
def UJ : List Nat := [0x20aa, 0x5505, 0x288, 0x404]
def VJ : List Nat := [0x5400, 0x2020, 0x5151, 0x2222, 0x4410, 0x2020]
def UG : List Nat := [0x11405005144555000000000000, 0x2a208808a2a800800000000000, 0x40455115454054100000000000, 0x8a8882a88a8882a80000000000, 0x110015540100155410000000000, 0x2228a8288a28a828a8000000000, 0x454151045441510411000000000, 0x280820a8aaa80a8a80a280000000, 0x11504155510011011040400000000, 0xaa8aa8a2820008a828a280000000, 0x554011115150451014005000000, 0x2822aa82a22288880a8200a000000, 0x4154145515015110115400400000, 0x8a800a2220280880aa888a200000, 0x4145015555150014555141140000, 0x2a028028208a280802aaaa200000, 0x15545145045445410444000454000, 0x8888a00a00aa8a8a088208a8a000, 0x10405145400514451510450451000, 0x82800a88a28a0080a0282a222800, 0x11041005450044411055144450000, 0x8aa00800aa808aa8008028020000, 0x10451510154451401401044004000, 0x82080a8a800a8a8028002a880000, 0x10450555440005040454441040000, 0x82a02200228a802280a2a0aa2000, 0x11441410504140511441404405000, 0x82a8802002a200aa82220828a800, 0x11005415114511101155151004000, 0xaa2288802222820a002a20a88000, 0x14151554550514545051455110000, 0xa002aa2288a8aa2aaaa208228000, 0x4141504004414541405511440000, 0x2a2a22a02a2a88882a0aa0880000, 0x10045451500100045544001000000, 0x208222a002a2a082028a2a0800000, 0x15511544154451515104445000000, 0x2288aa00000a88082a2a0a000000, 0x11500104551445400015500000000, 0xaaaa802882200a200a2280000000, 0x1054104510151155154500000000]
def VG : List Nat := [0x45010550151045105450, 0x228082a08200800a22a0, 0x41541550141141445145, 0x20a22080202a82002a8a, 0x45045055401515400150, 0x228022a0220a8a0a82a0]

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem bezoutJ : norm (padd (pmul UJ P) (pmul VJ J)) =
    [cmul (cpow 2 6) (cmul (cpow 3 8) (cpow 7 2))] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem bezoutG : norm (padd (pmul UG P) (pmul VG G)) =
    [cmul (cpow 2 53) (cmul (cpow 3 26) (cmul (cpow 7 4) (cmul (cpow 11 2) (cpow 103 2))))] := by decide

#print axioms bezoutJ
#print axioms bezoutG
end FourClub16.Certificate

namespace FourClub16.Certificate
-- Exact polynomial-basis arithmetic in GF(2^d), using a monic modulus.
def remAux (m : Nat) : Nat → Nat → Nat
  | 0,a => a
  | k+1,a => if a=0 || a.log2<m.log2 then a else
      remAux m k (Nat.xor a (m <<< (a.log2-m.log2)))
def crem (a m : Nat) := remAux m (a.log2+1) a
def fmul (m a b : Nat) := crem (cmul a b) m
def fpowAux (m : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0,_,_,z => z
  | k+1,a,n,z => fpowAux m k (fmul m a a) (n/2) (if n%2=1 then fmul m z a else z)
def fpow (m a n : Nat) := fpowAux m (n.log2+1) a n 1
def finv (m a : Nat) := fpow m a (2^m.log2-2)
def evalAux (m b : Nat) : Nat → Nat → Nat
  | 0,_ => 0
  | k+1,a => Nat.xor (a%2) (fmul m b (evalAux m b k (a/2)))
def spec (m b : Nat) (p : List Nat) := norm (p.map fun a => evalAux m b (a.log2+1) a)
def fieldPmul (m : Nat) : List Nat → List Nat → List Nat
  | [],_ => []
  | a::as,bs => padd (bs.map (fmul m a)) (0::fieldPmul m as bs)
def fremAux (m : Nat) (g : List Nat) : Nat → List Nat → List Nat
  | 0,f => f
  | k+1,f => if f.length<g.length || g.isEmpty then f else
      let a := fmul m (f.getLastD 0) (finv m (g.getLastD 0))
      let h := List.replicate (f.length-g.length) 0 ++ g.map (fmul m a)
      fremAux m g k (norm (padd f h))
def fgcdAux (m : Nat) : Nat → List Nat → List Nat → List Nat
  | 0,f,_ => f
  | k+1,f,g => if g.isEmpty then f.map (fmul m (finv m (f.getLastD 0))) else
      fgcdAux m k g (fremAux m g (f.length+1) f)
def fgcd (m : Nat) (f g : List Nat) := fgcdAux m (f.length+g.length+1) f g

def irreducibleSmall (m : Nat) : Bool :=
  (List.range (m.log2/2)).all fun d =>
    (List.range (2^(d+1))).all fun k => crem m (2^(d+1)+k) != 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem moduli : [7,11,103,19,67].all irreducibleSmall = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem split16 :
    evalAux 19 6 3 7=0 ∧
    fgcd 19 (spec 19 6 P) (spec 19 6 J)=[1,0,6,0,1] ∧
    fgcd 19 (spec 19 6 P) (spec 19 6 G)=[1,0,6,0,1] ∧
    norm (fieldPmul 19 (fieldPmul 19 [8,1] [8,1]) (fieldPmul 19 [15,1] [15,1]))=[1,0,6,0,1] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem split64a :
    evalAux 67 14 4 11=0 ∧
    fgcd 67 (spec 67 14 P) (spec 67 14 J)=[1] ∧
    fgcd 67 (spec 67 14 P) (spec 67 14 G)=[1,25,1] ∧
    norm (fieldPmul 67 [6,1] [31,1])=[1,25,1] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem split64b :
    evalAux 103 2 7 103=0 ∧
    fgcd 103 (spec 103 2 P) (spec 103 2 J)=[1] ∧
    fgcd 103 (spec 103 2 P) (spec 103 2 G)=[1,43,1] ∧
    norm (fieldPmul 103 [22,1] [61,1])=[1,43,1] := by decide

-- Literal leading reciprocal coefficient recurrence and binary shear.
def hlist (m a b c t N : Nat) : Array Nat :=
  (List.range N).foldl (fun ar i =>
    if i=0 then ar.push 1 else
      ar.push ([(1,a),(3,b),(7,c),(15,t)].foldl (fun acc (j,z) =>
        if j<=i then Nat.xor acc (fmul m z (ar.getD (i-j) 0)) else acc) 0)) #[]
def H (m a b c t k : Nat) : Nat :=
  let h := hlist m a b c t (k+1)
  if a=0 then h.getD k 0 else
    (List.range (k+1)).foldl (fun z j => if Nat.land j k=j then Nat.xor z (h.getD j 0) else z) 0

def fentry (m : Nat) (d e : List Nat) (i j : Nat) : Nat :=
  if i<j then fpow m (d.getD (j-i) 0) (2^i) else
  if j<i then fpow m (e.getD (i-j) 0) (2^j) else 0
def fdet (m : Nat) (d e : List Nat) : List Nat → List Nat → Nat
  | [],_ => 1
  | i::is,js => js.foldl (fun z j => Nat.xor z (fmul m (fentry m d e i j) (fdet m d e is (js.erase j)))) 0
def fminor (m : Nat) (d e : List Nat) (is : List Nat) := fdet m d e is is

def checkFinal (m b c t : Nat) (d e : List Nat) (n u v : Nat) : Bool :=
  fminor m d e (List.range n)==u && H m 1 b c t (2^n-1)==v && u != v

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem sixContradictions :
    [checkFinal 19 6 0 1 [0,1,13,7,1] [0,6,11,1,1] 5 7 6,
     checkFinal 19 6 0 1 [0,1,11,7,1] [0,6,13,1,1] 5 7 6,
     checkFinal 67 14 24 14 [0,1,55,7,61,25] [0,14,39,30,63,1] 6 0 1,
     checkFinal 67 14 24 14 [0,1,56,30,37,25] [0,14,49,7,41,1] 6 0 1,
     checkFinal 103 2 7 37 [0,1,11,5,12,28] [0,2,58,63,20,1] 6 0 1,
     checkFinal 103 2 7 37 [0,1,45,31,17,28] [0,2,63,36,45,1] 6 0 1].all id = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem directFinals :
    fminor 3 [0,1,0,1,0,1] [0,1,0,1,0,1] (List.range 6)=0 ∧ H 3 0 1 0 1 63=1 ∧
    fminor 3 [0,1,0,1,1,0] [0,0,1,1,0,1] (List.range 6)=1 ∧ H 3 1 0 1 1 63=0 := by decide

-- Finite graph witness in GF(64), with the original diagonal restored.
def slope (x : Nat) := fmul 67 (finv 67 x)
  (([1,1,55,7,61,25].zipIdx).foldl (fun z (a,j) => Nat.xor z (fmul 67 a (fpow 67 x (2^j)))) 0)
def counts := (List.range 64).map fun y => ((List.range 63).map (fun i => slope (i+1))).count y
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem witness6 : counts.getD 0 0=15 ∧ counts.count 1=48 ∧ counts.count 0=15 := by decide

#print axioms moduli
#print axioms split16
#print axioms split64a
#print axioms split64b
#print axioms sixContradictions
#print axioms directFinals
#print axioms witness6
end FourClub16.Certificate
