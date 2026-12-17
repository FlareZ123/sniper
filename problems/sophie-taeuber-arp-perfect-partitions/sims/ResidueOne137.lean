import Lean

namespace ResidueOne137

def area (x y c p : Int) : Int := 2*x*y-c*c-p*p

-- The mod-four area only depends on the four length parities.
theorem areaReduce (x y c p : Int) :
    area x y c p % 4 = area (x%2) (y%2) (c%2) (p%2) % 4 := by
  have hx : x = 2*(x/2)+x%2 := by omega
  have hy : y = 2*(y/2)+y%2 := by omega
  have hc : c = 2*(c/2)+c%2 := by omega
  have hp : p = 2*(p/2)+p%2 := by omega
  have h : area x y c p = area (x%2) (y%2) (c%2) (p%2) +
      4*(2*(x/2)*(y/2)+(x/2)*(y%2)+(y/2)*(x%2)-
           (c/2)*(c/2)-(c/2)*(c%2)-(p/2)*(p/2)-(p/2)*(p%2)) := by
    unfold area
    conv => lhs; rw [hx,hy,hc,hp]
    grind
  rw [h]
  omega

theorem areaOne (x y c p : Int) (h : area x y c p % 4 = 1) :
    x%2=1 ∧ y%2=1 ∧ (c+p)%2=1 := by
  rw [areaReduce] at h
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  have hc : c%2=0 ∨ c%2=1 := by omega
  have hp : p%2=0 ∨ p%2=1 := by omega
  rcases hx with hx|hx <;> rcases hy with hy|hy <;>
    rcases hc with hc|hc <;> rcases hp with hp|hp <;>
    simp [area,hx,hy,hc,hp] at h <;> omega

-- At a same-side single-acute arc, the outgoing inward length is y-c.
theorem adjacentBoundaryNoOne (x y c x' c' : Int)
    (h : area x y c 0 % 4 = 1) (h' : area x' (y-c) c' 0 % 4 = 1) : False := by
  have a := areaOne x y c 0 h
  have b := areaOne x' (y-c) c' 0 h'
  omega

-- The two-residue band {1,2} is stronger: after a one, the next bottom
-- shape has even incoming height, and cannot have mass 1 or 2 mod four.
theorem evenHeightNotOneTwo (x y c : Int) (hy : y%2=0) :
    area x y c 0 % 4 ≠ 1 ∧ area x y c 0 % 4 ≠ 2 := by
  rw [areaReduce]
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hc : c%2=0 ∨ c%2=1 := by omega
  rcases hx with hx|hx <;> rcases hc with hc|hc <;>
    simp [area,hx,hy,hc]

theorem boundaryOneTerminal (x y c x' c' : Int)
    (h : area x y c 0 % 4 = 1)
    (h' : area x' (y-c) c' 0 % 4 = 1 ∨ area x' (y-c) c' 0 % 4 = 2) : False := by
  have a := areaOne x y c 0 h
  have b := evenHeightNotOneTwo x' (y-c) c' (by omega)
  omega

-- Cyclic side lengths of the clipped rectangle are
-- (x-p, y-c, c, x-c, y-p, p). A zero slot is a collapsed side.
theorem hexAlternation (x y c p : Int) (h : area x y c p % 4 = 1) :
    ((x-p)+(y-c))%2=1 ∧ ((y-c)+c)%2=1 ∧ (c+(x-c))%2=1 ∧
    ((x-c)+(y-p))%2=1 ∧ ((y-p)+p)%2=1 ∧ (p+(x-p))%2=1 := by
  have ha := areaOne x y c p h
  omega

-- In either residue 1 or 2, every even side slot has odd neighbors.
-- In particular, both sides at a true acute corner (zero missing slot) are odd.
theorem oneTwoAcute (x y c p : Int)
    (h : area x y c p % 4 = 1 ∨ area x y c p % 4 = 2) :
    ((x-p)%2=0 → p%2=1 ∧ (y-c)%2=1) ∧
    ((y-c)%2=0 → (x-p)%2=1 ∧ c%2=1) ∧
    (c%2=0 → (y-c)%2=1 ∧ (x-c)%2=1) ∧
    ((x-c)%2=0 → c%2=1 ∧ (y-p)%2=1) ∧
    ((y-p)%2=0 → (x-c)%2=1 ∧ p%2=1) ∧
    (p%2=0 → (y-p)%2=1 ∧ (x-p)%2=1) := by
  simp only [areaReduce x y c p] at h
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  have hc : c%2=0 ∨ c%2=1 := by omega
  have hp : p%2=0 ∨ p%2=1 := by omega
  rcases hx with hx|hx <;> rcases hy with hy|hy <;>
    rcases hc with hc|hc <;> rcases hp with hp|hp <;>
    simp [area,hx,hy,hc,hp] at h <;> omega

-- Three matched lengths around an ordinary triple 120-degree vertex
-- cannot be pairwise opposite in parity.
theorem noTripleObtuse (a b c : Int)
    (hab : (a+b)%2=1) (hbc : (b+c)%2=1) (hca : (c+a)%2=1) : False := by omega

-- Integer potential stencils on the six-neighbor reciprocal triangular grid.
def X (g : Int → Int → Int) (i j : Int) : Int := g (i+1) j + g (i-1) j - 2*g i j

def Y (g : Int → Int → Int) (i j : Int) : Int := g i (j+1) + g i (j-1) - 2*g i j

def C (g : Int → Int → Int) (i j : Int) : Int := g (i+1) j + g i (j+1) - g (i+1) (j+1) - g i j

def K (g : Int → Int → Int) (i j : Int) : Int := area (X g i j) (Y g i j) (C g i j) (C g (i-1) (j-1))

theorem horizontalClip (g : Int → Int → Int) (i j : Int) :
    C g i j + C g (i-1) j = X g i j - X g i (j+1) + 2*C g (i-1) j := by
  unfold C X
  simp only [Int.sub_add_cancel]
  omega

theorem verticalClip (g : Int → Int → Int) (i j : Int) :
    C g (i-1) j + C g (i-1) (j-1) = Y g (i-1) j - Y g i j + 2*C g (i-1) (j-1) := by
  unfold C Y
  simp only [Int.sub_add_cancel]
  omega

-- Three full-neighbor mass-one residues at centre, north and west are impossible.
theorem noLTriple (g : Int → Int → Int) (i j : Int)
    (hc : K g i j % 4 = 1) (hn : K g i (j+1) % 4 = 1)
    (hw : K g (i-1) j % 4 = 1) : False := by
  have a := areaOne (X g i j) (Y g i j) (C g i j) (C g (i-1) (j-1)) hc
  have b := areaOne (X g i (j+1)) (Y g i (j+1)) (C g i (j+1)) (C g (i-1) (j+1-1)) hn
  have d := areaOne (X g (i-1) j) (Y g (i-1) j) (C g (i-1) j) (C g (i-1-1) (j-1)) hw
  have h := horizontalClip g i j
  have v := verticalClip g i j
  omega

-- Negating both lattice coordinates preserves area and swaps the two clips.
def negG (g : Int → Int → Int) (i j : Int) : Int := g (-i) (-j)

theorem negArea (g : Int → Int → Int) (i j : Int) :
    K (negG g) i j = K g (-i) (-j) := by
  unfold K area X Y C negG
  have h1 : -(i+1) = -i-1 := by omega
  have h2 : -(i-1) = -i+1 := by omega
  have h3 : -(j+1) = -j-1 := by omega
  have h4 : -(j-1) = -j+1 := by omega
  have h5 : -(i-1+1) = -i := by omega
  have h6 : -(j-1+1) = -j := by omega
  simp only [h1,h2,h3,h4,h5,h6]
  grind

theorem noOppositeLTriple (g : Int → Int → Int) (i j : Int)
    (hc : K g i j % 4 = 1) (hs : K g i (j-1) % 4 = 1)
    (he : K g (i+1) j % 4 = 1) : False := by
  apply noLTriple (negG g) (-i) (-j)
  all_goals rw [negArea]
  · simpa using hc
  · have h : -(-j+1) = j-1 := by omega
    simpa only [Int.neg_neg,h] using hs
  · have h : -(-i-1) = i+1 := by omega
    simpa only [Int.neg_neg,h] using he

-- F is the count of ordinary triple interior vertices; P is the count
-- of ordinary boundary breakpoints (equivalently all true acute corners).
-- Each clean same-side single-acute arc charges a different bad acute corner.
-- A bad polygon has 2*a+b=6 by exterior-angle sum.
theorem cornerLedger (r t S F P badA badB cleanSingle cleanSink cleanCorner : Int)
    (he : 2*r=F+P+2) (hf : F<=badB)
    (hp : P<=badA+cleanSingle+cleanSink+cleanCorner)
    (hs : cleanSingle<=badA) (hk : cleanSink<=2*S)
    (hc : cleanCorner<=6) (hb : badB+2*badA=6*t) :
    r<=3*t+S+4 := by omega

-- In the {1,2} band no clean single-acute arc stays on one parent side,
-- because its obtuse-end inward chord is even but its neighbor is acute.
theorem bandCornerLedger (r t S F P badA badB cleanSingle cleanSink cleanCorner : Int)
    (he : 2*r=F+P+2) (hf : F<=badB)
    (hp : P<=badA+cleanSingle+cleanSink+cleanCorner)
    (hs : cleanSingle=0) (hk : cleanSink<=2*S)
    (hc : cleanCorner<=6) (hb : badB+2*badA=6*t) :
    2*r+badA<=6*t+2*S+8 := by omega

-- A97 gives 2*S<=25*sqrt(r), hence 4*S^2<=625*r. Complete a square
-- entirely over integers, without rounding away the coefficient.
theorem rootElimination (r S : Int) (hr : 0<=r)
    (h : 4*(S*S)<=625*r) : 8*S<=4*r+625 := by
  by_cases hgood : 8*S<=4*r+625
  · exact hgood
  exfalso
  have h1 : 0<8*S-(4*r+625) := by omega
  have h2 : 0<8*S+(4*r+625) := by omega
  have hp := Int.mul_pos h1 h2
  have hsq : 0<=(4*r-625)*(4*r-625) := by
    simpa [Int.pow_succ] using Int.sq_nonneg (4*r-625)
  have he : (8*S-(4*r+625))*(8*S+(4*r+625)) =
      16*(4*(S*S)-625*r)-(4*r-625)*(4*r-625) := by grind
  omega

theorem affineBound (r t S : Int) (hr : 0<=r)
    (h : r<=3*t+S+4) (hs : 4*(S*S)<=625*r) : r<=6*t+164 := by
  have h' := rootElimination r S hr hs
  omega

-- If all cells have residue one, there are no ordinary interior triple
-- vertices. The geometry in the note leaves at most three full chords,
-- so 2<=r<=4. Total area alone now contradicts the residue.
theorem squareModFour (n : Int) : (n*n)%4=n%2 := by
  have hn : n=2*(n/2)+n%2 := by omega
  have h : n*n=(n%2)*(n%2)+4*((n/2)*(n/2)+(n/2)*(n%2)) := by
    conv => lhs; rw [hn]
    grind
  rw [h]
  have hp : n%2=0 ∨ n%2=1 := by omega
  rcases hp with hp|hp <;> simp [hp]

theorem noSmallPerfectOne (n r k : Int) (hr : 2<=r ∧ r<=4)
    (hk : k%4=1) (ha : r*k=6*(n*n)) : False := by
  have hm := squareModFour n
  have hcases : r=2 ∨ r=3 ∨ r=4 := by omega
  rcases hcases with h|h|h <;> subst r <;> omega

-- Full-chord cap area, z=2*n-s, for a cut at 0<s<n.
theorem capAreaIdentity (n s : Int) :
    3*(n*n)-4*n*s+s*s=(2*n-s)*(2*n-s)-n*n := by grind

theorem oddParentOddChordCap (n z : Int) (hn : n%2=1) (hz : z%2=1) :
    (z*z-n*n)%4=0 := by
  have h1 := squareModFour n
  have h2 := squareModFour z
  omega

theorem allOneCount (n r : Int) (hr : 2<=r ∧ r<=4)
    (h : r%4=(6*(n*n))%4) :
    (n%2=1 ∧ r=2) ∨ (n%2=0 ∧ r=4) := by
  have hm := squareModFour n
  omega

-- For three noncrossing alternating peripheral chords, sort z1>=z2>=z3.
-- Each z is in [n,2n], and the two largest sum to at most 3n.
-- Central mass minus the smallest cap is at least n^2.
theorem threeCapGap (n z1 z2 z3 : Int)
    (hn : 0<=n) (hlo : n<=z3) (h32 : z3<=z2) (h21 : z2<=z1)
    (hhi : z1<=2*n) (hs : z1+z2<=3*n) :
    n*n<=10*(n*n)-z1*z1-z2*z2-2*(z3*z3) := by
  by_cases h : 2*z1<=3*n
  · have h1 : 0<=(3*n-2*z1)*(3*n+2*z1) := Int.mul_nonneg (by omega) (by omega)
    have h2 : 0<=(3*n-2*z2)*(3*n+2*z2) := Int.mul_nonneg (by omega) (by omega)
    have h3 : 0<=(3*n-2*z3)*(3*n+2*z3) := Int.mul_nonneg (by omega) (by omega)
    have e1 : (3*n-2*z1)*(3*n+2*z1)=9*(n*n)-4*(z1*z1) := by grind
    have e2 : (3*n-2*z2)*(3*n+2*z2)=9*(n*n)-4*(z2*z2) := by grind
    have e3 : (3*n-2*z3)*(3*n+2*z3)=9*(n*n)-4*(z3*z3) := by grind
    omega
  · have h2 : 0<=(3*n-z1-z2)*(3*n-z1+z2) := Int.mul_nonneg (by omega) (by omega)
    have h3 : 0<=(3*n-z1-z3)*(3*n-z1+z3) := Int.mul_nonneg (by omega) (by omega)
    have h4 : 0<=(2*z1-3*n)*(6*n-2*z1) := Int.mul_nonneg (by omega) (by omega)
    have e2 : (3*n-z1-z2)*(3*n-z1+z2)=(3*n-z1)*(3*n-z1)-z2*z2 := by grind
    have e3 : (3*n-z1-z3)*(3*n-z1+z3)=(3*n-z1)*(3*n-z1)-z3*z3 := by grind
    have e4 : (2*z1-3*n)*(6*n-2*z1)=9*(n*n)-z1*z1-3*((3*n-z1)*(3*n-z1)) := by grind
    omega

#print axioms areaReduce
#print axioms areaOne
#print axioms adjacentBoundaryNoOne
#print axioms evenHeightNotOneTwo
#print axioms boundaryOneTerminal
#print axioms hexAlternation
#print axioms oneTwoAcute
#print axioms noTripleObtuse
#print axioms horizontalClip
#print axioms verticalClip
#print axioms noLTriple
#print axioms negArea
#print axioms noOppositeLTriple
#print axioms cornerLedger
#print axioms bandCornerLedger
#print axioms rootElimination
#print axioms affineBound
#print axioms squareModFour
#print axioms noSmallPerfectOne
#print axioms capAreaIdentity
#print axioms oddParentOddChordCap
#print axioms allOneCount
#print axioms threeCapGap

end ResidueOne137
