import Lean
open Lean.Grind
namespace DomeAntiprism17
variable {F : Type} [CommRing F]
set_option maxHeartbeats 8000000
def p (x y : F) : F :=
  (45) * x^2 + (-12) * x^1 * y^1 + (-84) * x^1 + (4) * y^2 + (8) * y^1 + (4)
def q (x y : F) : F :=
  (225) * x^2 * y^2 + (-5688) * x^2 * y^1 + (38736) * x^2 + (-420) * x^1 * y^2 + (10464) * x^1 * y^1 + (-76608) * x^1 + (196) * y^2 + (-4320) * y^1 + (35136)
def r (x y : F) : F :=
  (405) * x^4 * y^2 + (-9720) * x^4 * y^1 + (58320) * x^4 + (-108) * x^3 * y^3 + (1296) * x^3 * y^2 + (10368) * x^3 * y^1 + (-124416) * x^3 + (36) * x^2 * y^4 + (216) * x^2 * y^3 + (-14328) * x^2 * y^2 + (39744) * x^2 * y^1 + (512640) * x^2 + (-144) * x^1 * y^4 + (816) * x^1 * y^3 + (28800) * x^1 * y^2 + (-150528) * x^1 * y^1 + (-949248) * x^1 + (144) * y^4 + (-1632) * y^3 + (-13040) * y^2 + (116352) * y^1 + (499968)
def cp (x y : F) : F :=
  (26664108715925059500) * x^3 * y^4 + (-1296028633587317423820) * x^3 * y^3 + (25321515179468877432720) * x^3 * y^2 + (-232134314042005942559040) * x^3 * y^1 + (825944103166015434965760) * x^3 + (4873475977859993625) * x^2 * y^6 + (-239235296553977363640) * x^2 * y^5 + (4353633641999901887100) * x^2 * y^4 + (-33133966971758945242920) * x^2 * y^3 + (48550293779968641602016) * x^2 * y^2 + (562416736105196382612096) * x^2 * y^1 + (-1784419393043348988258816) * x^2 + (-19493903911439974500) * x^1 * y^6 + (842576949935461604160) * x^1 * y^5 + (-12531015934200914050560) * x^1 * y^4 + (59848616883697660780080) * x^1 * y^3 + (176539113907111437815232) * x^1 * y^2 + (-1644138713968843576474368) * x^1 * y^1 + (-718852504086566392200192) * x^1 + (19493903911439974500) * y^6 + (-816931636345300571040) * y^5 + (11437282634176573543600) * y^4 + (-44430363158674577746272) * y^3 + (-240524812534937409265536) * y^2 + (1420086609659161430742528) * y^1 + (2276964665766240226412544)
def cq (x y : F) : F :=
  (2599187188191996600) * x^1 * y^4 + (-40111270906398241440) * x^1 * y^3 + (-163550827946488462944) * x^1 * y^2 + (2733512930044915055040) * x^1 * y^1 + (9190939398295382750976) * x^1 + (1386233167035731520) * y^5 + (-31358163171410938720) * y^4 + (140033072864356567488) * y^3 + (991616505251172464640) * y^2 + (-4993158271578300189824) * y^1 + (-17432962201262073017856)
def cr (x y : F) : F :=
  (-2962678746213895500) * x^1 * y^2 + (72898891600568443980) * x^1 * y^1 + (-637302548739209440560) * x^1 + (-541497330873332625) * y^4 + (13585763676148612960) * y^3 + (-83653365788281016860) * y^2 + (-128396908471752702760) * y^1 + (1206919469289412195680)
theorem certificate (x y : F) :
    cp x y * p x y + cq x y * q x y + cr x y * r x y = (4411981209600000000000 : F) := by
  unfold cp p cq q cr r
  grind

theorem noRoots [IsCharP F 0] (x y : F)
    (hp : p x y = 0) (hq : q x y = 0) (hr : r x y = 0) : False := by
  have h := certificate x y
  rw [hp,hq,hr] at h
  grind

def H (X Y Z : F) : F :=
  45*X^2 - 12*X*Y - 84*X*Z + 4*Y^2 + 8*Y*Z + 4*Z^2

def aa (y : F) : F := 3*(12-y)
def bb (x : F) : F := 3*(2-x)
def mm (y : F) : F := 2*aa y - 32
def nn (x : F) : F := 12*bb x - 32

theorem circle (x y z : F) (h1 : 6*x-y+3*z=7)
    (h2 : 3*x^2+(y-1)^2+3*z^2=16) : p x y = 0 := by
  have hh : p x y = 9*x^2+3*(y-1)^2+(7-6*x+y)^2-48 := by
    unfold p; grind
  have hz : 7-6*x+y=3*z := by grind
  rw [hh,hz]
  grind

theorem homogenize (x y d : F) : H (x*d) (y*d) d = d^2 * p x y := by
  unfold H p; grind

theorem secondCircleIdentity (x y : F) :
    H (mm y * bb x) (nn x * aa y) (aa y * bb x) = 144*q x y := by
  unfold H mm nn aa bb q; grind

def K (X Y U V Z : F) : F :=
  9*(X+U)^2+3*(Y+V)^2+(-6*X+Y+6*U-V)^2-48*Z^2

theorem diagonalIdentity (x y : F) :
    K (x*(aa y*bb x)) (y*(aa y*bb x)) (mm y*bb x) (nn x*aa y) (aa y*bb x) = 9*r x y := by
  unfold K mm nn aa bb r; grind

theorem diagonalScale (x y u v d : F) :
    K (x*d) (y*d) (u*d) (v*d) d = d^2*K x y u v 1 := by
  unfold K; grind

theorem diagonalZero (x y z u v w : F)
    (h1 : 6*x-y+3*z=7) (h3 : 6*u-v+3*w=7)
    (h7 : 3*(x+u)^2+(y+v)^2+3*(z-w)^2=16) : K x y u v 1 = 0 := by
  have hz : -6*x+y+6*u-v=3*(z-w) := by grind
  unfold K
  rw [hz]
  clear h1 h3 hz
  calc
    _ = 3*(3*(x+u)^2+(y+v)^2+3*(z-w)^2-16) := by clear h7; grind
    _ = 0 := by rw [h7]; grind

theorem scaledCertificate (x y : F) :
    1296*cp x y*p x y + 9*cq x y*(144*q x y) + 144*cr x y*(9*r x y) = (1296*4411981209600000000000 : F) := by
  have h := certificate x y
  calc
    _ = 1296*(cp x y*p x y + cq x y*q x y + cr x y*r x y) := by grind
    _ = _ := by rw [h]

theorem noAntiprism [IsCharP F 0] (x y z u v w : F)
    (h1 : 6*x-y+3*z=7)
    (h2 : 3*x^2+(y-1)^2+3*z^2=16)
    (h3 : 6*u-v+3*w=7)
    (h4 : 3*u^2+(v-1)^2+3*w^2=16)
    (h5 : 3*(12-y)*(2-u)=32)
    (h6 : 3*(12-v)*(2-x)=32)
    (h7 : 3*(x+u)^2+(y+v)^2+3*(z-w)^2=16) : False := by
  have hp := circle x y z h1 h2
  have hp2 := circle u v w h3 h4
  have hau : aa y*u=mm y := by
    clear h1 h2 h3 h4 h6 h7 hp hp2
    unfold mm aa
    grind
  have hbv : bb x*v=nn x := by
    clear h1 h2 h3 h4 h5 h7 hp hp2 hau
    unfold nn bb
    grind
  let d := aa y*bb x
  have hu : u*d=mm y*bb x := by
    change u*(aa y*bb x)=_
    calc
      _ = (aa y*u)*bb x := by clear h1 h2 h3 h4 h5 h6 h7 hp hp2 hau hbv; grind
      _ = _ := by rw [hau]
  have hv : v*d=nn x*aa y := by
    change v*(aa y*bb x)=_
    calc
      _ = (bb x*v)*aa y := by clear h1 h2 h3 h4 h5 h6 h7 hp hp2 hau hbv hu; grind
      _ = _ := by rw [hbv]
  have hq : 144*q x y=0 := by
    have hh := homogenize u v d
    rw [hu,hv,hp2] at hh
    have hi := secondCircleIdentity x y
    change H (mm y*bb x) (nn x*aa y) d = 144*q x y at hi
    rw [hi] at hh
    rw [Semiring.mul_zero] at hh
    exact hh
  have hk := diagonalZero x y z u v w h1 h3 h7
  have hr : 9*r x y=0 := by
    have hh := diagonalScale x y u v d
    rw [hu,hv,hk] at hh
    have hi := diagonalIdentity x y
    change K (x*d) (y*d) (mm y*bb x) (nn x*aa y) d = 9*r x y at hi
    rw [hi] at hh
    rw [Semiring.mul_zero] at hh
    exact hh
  have hc := scaledCertificate x y
  rw [hp,hq,hr] at hc
  clear h1 h2 h3 h4 h5 h6 h7 hp hp2 hau hbv hu hv hq hk hr
  grind

#print axioms certificate
#print axioms noRoots
#print axioms circle
#print axioms homogenize
#print axioms secondCircleIdentity
#print axioms diagonalIdentity
#print axioms diagonalScale
#print axioms diagonalZero
#print axioms scaledCertificate
#print axioms noAntiprism

-- Literal rank-three Gram determinant, no floating point or external axioms.
def dot (a b : F × F × F) : F := 3*a.1*b.1 + a.2.1*b.2.1 + 3*a.2.2*b.2.2

def diff (a b : F × F × F) : F × F × F := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def dist (a b : F × F × F) : F := dot (diff a b) (diff a b)
def gdet (M : Nat → Nat → F) : F :=
  (M 0 0 * M 1 1 * M 2 2 * M 3 3) - (M 0 0 * M 1 1 * M 2 3 * M 3 2) - (M 0 0 * M 1 2 * M 2 1 * M 3 3) + (M 0 0 * M 1 2 * M 2 3 * M 3 1) + (M 0 0 * M 1 3 * M 2 1 * M 3 2) - (M 0 0 * M 1 3 * M 2 2 * M 3 1) - (M 0 1 * M 1 0 * M 2 2 * M 3 3) + (M 0 1 * M 1 0 * M 2 3 * M 3 2) + (M 0 1 * M 1 2 * M 2 0 * M 3 3) - (M 0 1 * M 1 2 * M 2 3 * M 3 0) - (M 0 1 * M 1 3 * M 2 0 * M 3 2) + (M 0 1 * M 1 3 * M 2 2 * M 3 0) + (M 0 2 * M 1 0 * M 2 1 * M 3 3) - (M 0 2 * M 1 0 * M 2 3 * M 3 1) - (M 0 2 * M 1 1 * M 2 0 * M 3 3) + (M 0 2 * M 1 1 * M 2 3 * M 3 0) + (M 0 2 * M 1 3 * M 2 0 * M 3 1) - (M 0 2 * M 1 3 * M 2 1 * M 3 0) - (M 0 3 * M 1 0 * M 2 1 * M 3 2) + (M 0 3 * M 1 0 * M 2 2 * M 3 1) + (M 0 3 * M 1 1 * M 2 0 * M 3 2) - (M 0 3 * M 1 1 * M 2 2 * M 3 0) - (M 0 3 * M 1 2 * M 2 0 * M 3 1) + (M 0 3 * M 1 2 * M 2 1 * M 3 0)

def row (a b c d : F × F × F) (i : Nat) : F × F × F :=
  if i=0 then a else if i=1 then b else if i=2 then c else d

theorem gramRank (a b c d : F × F × F) :
    gdet (fun i j => 2*dot (row a b c d i) (row a b c d j)) = 0 := by
  rcases a with ⟨a1,a2,a3⟩
  rcases b with ⟨b1,b2,b3⟩
  rcases c with ⟨c1,c2,c3⟩
  rcases d with ⟨d1,d2,d3⟩
  simp [gdet,row,dot]
  grind

theorem gramEntry (a b o : F × F × F) :
    2*dot (diff a o) (diff b o) = dist a o+dist b o-dist a b := by
  rcases a with ⟨a1,a2,a3⟩
  rcases b with ⟨b1,b2,b3⟩
  rcases o with ⟨o1,o2,o3⟩
  simp [dot,diff,dist]
  grind

theorem distSelf (a : F × F × F) : dist a a=0 := by
  rcases a with ⟨a1,a2,a3⟩
  simp [dot,diff,dist]
  grind

theorem distSym (a b : F × F × F) : dist a b=dist b a := by
  rcases a with ⟨a1,a2,a3⟩
  rcases b with ⟨b1,b2,b3⟩
  simp [dot,diff,dist]
  grind

def wheelMat (X Y : F) (i j : Nat) : F :=
  if i=j then 32 else if (i=0 ∧ j=2) ∨ (i=2 ∧ j=0) then 32-X
  else if (i=1 ∧ j=3) ∨ (i=3 ∧ j=1) then 32-Y else 16

theorem wheelDet (X Y : F) :
    gdet (wheelMat X Y) = X*Y*((64-X)*(64-Y)-1024) := by
  simp [gdet,wheelMat]
  grind

theorem wheelZero (a b c d o : F × F × F)
    (ha : dist a o=16) (hb : dist b o=16) (hc : dist c o=16) (hd : dist d o=16)
    (hab : dist a b=16) (hbc : dist b c=16) (hcd : dist c d=16) (hda : dist d a=16) :
    dist a c * dist b d * ((64-dist a c)*(64-dist b d)-1024)=0 := by
  have h := gramRank (diff a o) (diff b o) (diff c o) (diff d o)
  have he : gdet (fun i j => 2*dot (row (diff a o) (diff b o) (diff c o) (diff d o) i)
      (row (diff a o) (diff b o) (diff c o) (diff d o) j)) = gdet (wheelMat (dist a c) (dist b d)) := by
    simp [gdet,row,wheelMat,gramEntry,ha,hb,hc,hd,hab,hbc,hcd,hda,
      distSelf, distSym b a,distSym c b,distSym d c,distSym a d,distSym c a,distSym d b]
    grind
  rw [he,wheelDet] at h
  exact h

#print axioms gramRank
#print axioms gramEntry
#print axioms wheelDet
#print axioms wheelZero

section Literal
variable {E : Type} [Field E] [IsCharP E 0]
def A0 : E × E × E := (0,1,0)
def A1 : E × E × E := (2,0,1)
def A2 : E × E × E := (0,-1,0)
def A3 : E × E × E := (-2,0,1)
def B0 (x y z : E) : E × E × E := (x,y,z)
def B2 (u v w : E) : E × E × E := (-u,-v,w)

omit [IsCharP E 0] in theorem boundary12 : dist (A1 : E × E × E) A2 = 16 := by
  simp [A1,A2,dist,dot,diff]
  grind

omit [IsCharP E 0] in theorem boundary30 : dist (A3 : E × E × E) A0 = 16 := by
  simp [A3,A0,dist,dot,diff]
  grind

theorem boundaryCircle0 (x y z : E)
    (h0 : dist (B0 x y z) A0=16) (h1 : dist (B0 x y z) A1=16) :
    6*x-y+3*z=7 ∧ 3*x^2+(y-1)^2+3*z^2=16 := by
  simp [B0,A0,A1,dist,dot,diff] at h0 h1
  constructor <;> grind

theorem boundaryCircle2 (u v w : E)
    (h2 : dist (B2 u v w) A2=16) (h3 : dist (B2 u v w) A3=16) :
    6*u-v+3*w=7 ∧ 3*u^2+(v-1)^2+3*w^2=16 := by
  simp [B2,A2,A3,dist,dot,diff] at h2 h3
  constructor <;> grind

theorem cross02 (x y z : E) (h : dist (B0 x y z) A0=16) : dist A2 (B0 x y z)=16+4*y := by
  simp [A0,A2,B0,dist,dot,diff] at h ⊢
  grind

theorem cross03 (x y z : E) (h : dist (B0 x y z) A1=16) : dist A3 (B0 x y z)=16+24*x := by
  simp [A1,A3,B0,dist,dot,diff] at h ⊢
  grind

theorem cross21 (u v w : E) (h : dist (B2 u v w) A3=16) : dist A1 (B2 u v w)=16+24*u := by
  simp [A1,A3,B2,dist,dot,diff] at h ⊢
  grind

theorem cross20 (u v w : E) (h : dist (B2 u v w) A2=16) : dist A0 (B2 u v w)=16+4*v := by
  simp [A0,A2,B2,dist,dot,diff] at h ⊢
  grind

theorem literalDiagonal (x y z u v w : E) (h : dist (B0 x y z) (B2 u v w)=16) :
    3*(x+u)^2+(y+v)^2+3*(z-w)^2=16 := by
  simp [B0,B2,dist,dot,diff] at h
  grind

theorem cancelWheel (X Y : E) (hX : X ≠ 0) (hY : Y ≠ 0)
    (h : X*Y*((64-X)*(64-Y)-1024)=0) : (64-X)*(64-Y)=1024 := by
  have h' := Field.of_mul_eq_zero h
  rcases h' with hh | hh
  · rcases Field.of_mul_eq_zero hh with h0 | h0 <;> contradiction
  · grind

theorem normalizeWheel (y u : E) (h : (64-(16+24*u))*(64-(16+4*y))=1024) :
    3*(12-y)*(2-u)=32 := by
  grind

theorem noLiteral (x y z u v w : E) (b1 b3 : E × E × E)
    (h00 : dist (B0 x y z) A0=16) (h01 : dist (B0 x y z) A1=16)
    (h22 : dist (B2 u v w) A2=16) (h23 : dist (B2 u v w) A3=16)
    (h02 : dist (B0 x y z) (B2 u v w)=16)
    (h11 : dist A1 b1=16) (h12 : dist A2 b1=16)
    (h1b0 : dist (B0 x y z) b1=16) (h1b2 : dist (B2 u v w) b1=16)
    (h33 : dist A3 b3=16) (h30 : dist A0 b3=16)
    (h3b0 : dist (B0 x y z) b3=16) (h3b2 : dist (B2 u v w) b3=16)
    (n21 : dist A1 (B2 u v w) ≠ 0) (n02 : dist A2 (B0 x y z) ≠ 0)
    (n03 : dist A3 (B0 x y z) ≠ 0) (n20 : dist A0 (B2 u v w) ≠ 0) : False := by
  have hc0 := boundaryCircle0 x y z h00 h01
  have hc2 := boundaryCircle2 u v w h22 h23
  have hcb := literalDiagonal x y z u v w h02
  have hrev : dist (B2 u v w) (B0 x y z)=16 := by rw [distSym,h02]
  have ha2 : dist A2 (B2 u v w)=16 := by rw [distSym,h22]
  have ha0 : dist A0 (B0 x y z)=16 := by rw [distSym,h00]
  have hw1 := wheelZero A1 A2 (B2 u v w) (B0 x y z) b1 h11 h12 h1b2 h1b0 boundary12 ha2 hrev h01
  have hw3 := wheelZero A3 A0 (B0 x y z) (B2 u v w) b3 h33 h30 h3b0 h3b2 boundary30 ha0 h02 h23
  have hw1' := cancelWheel _ _ n21 n02 hw1
  have hw3' := cancelWheel _ _ n03 n20 hw3
  rw [cross21 u v w h23,cross02 x y z h00] at hw1'
  rw [cross03 x y z h01,cross20 u v w h22] at hw3'
  exact noAntiprism x y z u v w hc0.1 hc0.2 hc2.1 hc2.2 (normalizeWheel y u hw1') (normalizeWheel v x hw3') hcb

#print axioms boundaryCircle0
#print axioms boundaryCircle2
#print axioms cross02
#print axioms cross03
#print axioms cross21
#print axioms cross20
#print axioms literalDiagonal
#print axioms cancelWheel
#print axioms normalizeWheel
#print axioms noLiteral
-- Nondegeneracy is the only property of the real positive definite metric
-- needed beyond field arithmetic.  This handles coincident nonadjacent images.
theorem noLiteralDefinite (x y z u v w : E) (b1 b3 : E × E × E)
    (definite : ∀ a b : E × E × E, dist a b = 0 → a = b)
    (h00 : dist (B0 x y z) A0=16) (h01 : dist (B0 x y z) A1=16)
    (h22 : dist (B2 u v w) A2=16) (h23 : dist (B2 u v w) A3=16)
    (h02 : dist (B0 x y z) (B2 u v w)=16)
    (h11 : dist A1 b1=16) (h12 : dist A2 b1=16)
    (h1b0 : dist (B0 x y z) b1=16) (h1b2 : dist (B2 u v w) b1=16)
    (h33 : dist A3 b3=16) (h30 : dist A0 b3=16)
    (h3b0 : dist (B0 x y z) b3=16) (h3b2 : dist (B2 u v w) b3=16) : False := by
  have d13 : dist (A1 : E × E × E) A3 = 48 := by simp [A1,A3,dist,dot,diff]; grind
  have d31 : dist (A3 : E × E × E) A1 = 48 := by rw [distSym,d13]
  have d20 : dist (A2 : E × E × E) A0 = 4 := by simp [A2,A0,dist,dot,diff]; grind
  have d02 : dist (A0 : E × E × E) A2 = 4 := by rw [distSym,d20]
  have n21 : dist A1 (B2 u v w) ≠ 0 := by
    intro h
    have he := (definite _ _ h).symm
    rw [he,d13] at h23
    grind
  have n02 : dist A2 (B0 x y z) ≠ 0 := by
    intro h
    have he := (definite _ _ h).symm
    rw [he,d20] at h00
    grind
  have n03 : dist A3 (B0 x y z) ≠ 0 := by
    intro h
    have he := (definite _ _ h).symm
    rw [he,d31] at h01
    grind
  have n20 : dist A0 (B2 u v w) ≠ 0 := by
    intro h
    have he := (definite _ _ h).symm
    rw [he,d02] at h22
    grind
  exact noLiteral x y z u v w b1 b3 h00 h01 h22 h23 h02 h11 h12 h1b0 h1b2 h33 h30 h3b0 h3b2 n21 n02 n03 n20

#print axioms noLiteralDefinite
end Literal
end DomeAntiprism17
