import Std
import Lean

namespace GohAffineGrowth9

private theorem sqLower (q n : Int) (h : n ≤ q) (hq : 0 ≤ q) : n*q ≤ q^2 := by
  rw [Int.pow_succ, Int.pow_one]
  exact Int.mul_le_mul_of_nonneg_right h hq

-- Index-two quasi-periodic and progression cases, with affine rather than leading target.
theorem indexTwoSame (j b : Int) (hj : 17 ≤ j) :
  68*b*(j-2*b+1) < (8*j-17)*(j+2*b-1) := by
  have h : (272*b-(52*j+102))^2 + 1648*j^2-24208*j-1156 =
      544*((8*j-17)*(j+2*b-1)-68*b*(j-2*b+1)) := by grind
  have hs : 0 ≤ (272*b-(52*j+102))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := sqLower j 17 hj (by omega)
  have hp : 0 < 1648*j^2-24208*j-1156 := by omega
  omega

theorem indexTwoOpp (j b : Int) (hj : 17 ≤ j) :
  68*b*(j-b+1) < 2*(8*j-17)*(j+b) := by
  have h : (136*b-(52*j+102))^2 + 1648*j^2-19856*j-10404 =
      272*(2*(8*j-17)*(j+b)-68*b*(j-b+1)) := by grind
  have hs : 0 ≤ (136*b-(52*j+102))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := sqLower j 17 hj (by omega)
  have hp : 0 < 1648*j^2-19856*j-10404 := by omega
  omega

-- Endpoint inequalities for the two high-excess branches.
theorem highEndpoint (q s : Int) (hq : 239 ≤ q) :
  68*(q-s)*(2*s-q+1) < 3*(4*q-17)*s := by
  have h : (272*s-(192*q-17))^2 + 128*q^2-30464*q-289 =
      544*(3*(4*q-17)*s-68*(q-s)*(2*s-q+1)) := by grind
  have hs : 0 ≤ (272*s-(192*q-17))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 239 hq (by omega)
  have hp : 0 < 128*q^2-30464*q-289 := by omega
  omega

theorem lowEndpoint (q s : Int) (hq : 239 ≤ q) :
  68*(q-s)*(3*s-2*q+1) < 2*(4*q-17)*s := by
  have h : (408*s-(332*q-34))^2 + 752*q^2-32912*q-1156 =
      816*(2*(4*q-17)*s-68*(q-s)*(3*s-2*q+1)) := by grind
  have hs : 0 ≤ (408*s-(332*q-34))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 := sqLower q 239 hq (by omega)
  have hp : 0 < 752*q^2-32912*q-1156 := by omega
  omega

-- The vertex maxima use (s+1)^2 <= s*(s+3) for s>=1.
theorem highVertex (q s : Int) (hq : 239 ≤ q) (hs : 1 ≤ s) (h : 3*s ≤ 2*q-1) :
  68*(s+1)^2 < 12*(4*q-17)*s := by
  have h1 : (s+1)^2 ≤ s*(s+3) := by grind
  have h2 : 68*(s+3) < 12*(4*q-17) := by omega
  have h3 := Int.mul_lt_mul_of_pos_right h2 (by omega : 0 < s)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int) ≤ 68)
  calc
    68*(s+1)^2 ≤ 68*(s*(s+3)) := h4
    _ = (68*(s+3))*s := by grind
    _ < _ := h3

theorem lowVertex (q s : Int) (hq : 239 ≤ q) (hs : 1 ≤ s) (h : 5*s ≤ 4*q-1) :
  68*(s+1)^2 < 16*(4*q-17)*s := by
  have h1 : (s+1)^2 ≤ s*(s+3) := by grind
  have h2 : 68*(s+3) < 16*(4*q-17) := by omega
  have h3 := Int.mul_lt_mul_of_pos_right h2 (by omega : 0 < s)
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int) ≤ 68)
  calc
    68*(s+1)^2 ≤ 68*(s*(s+3)) := h4
    _ = (68*(s+3))*s := by grind
    _ < _ := h3

-- Small-B cutoff: if 17b<=q, then (q-2b)/(q+2b) times b lies below affine target.
theorem smallB (q b : Int) (hq : 34 ≤ q) (hb : 0 ≤ b) (h : 17*b ≤ q) :
  68*b*(q-2*b) < (4*q-17)*(q+2*b) := by
  have hs : 0 ≤ q-17*b := by omega
  -- A simpler rational bound: 323*b*(q-2*b) <= 15*q*(q+2*b).
  have hfac : 15*q*(q+2*b)-323*b*(q-2*b) = (q-17*b)*(15*q-38*b) := by grind
  have hlin2 : 0 ≤ 15*q-38*b := by omega
  have hp := Int.mul_nonneg hs hlin2
  have hq2 : 68*15*q < 323*(4*q-17) := by omega
  have hpos : 0 < q+2*b := by omega
  have h3 := Int.mul_lt_mul_of_pos_right hq2 hpos
  have h4 : 323*b*(q-2*b) ≤ 15*q*(q+2*b) := by omega
  have h5 := Int.mul_le_mul_of_nonneg_left h4 (by decide : (0:Int) ≤ 68)
  have h6 : 323*(68*b*(q-2*b)) = 68*(323*b*(q-2*b)) := by grind
  have h7 : 68*(15*q*(q+2*b)) = (68*15*q)*(q+2*b) := by grind
  have h8 : (323*(4*q-17))*(q+2*b) = 323*((4*q-17)*(q+2*b)) := by grind
  have hh : 323*(68*b*(q-2*b)) < 323*((4*q-17)*(q+2*b)) := by
    calc
      323*(68*b*(q-2*b)) = 68*(323*b*(q-2*b)) := h6
      _ ≤ 68*(15*q*(q+2*b)) := h5
      _ = (68*15*q)*(q+2*b) := h7
      _ < (323*(4*q-17))*(q+2*b) := h3
      _ = _ := h8
  omega

-- Exact enumeration for 34<=q<239, q even and admissible.
def ceilDiv (a b : Nat) := (a+b-1)/b
abbrev Row := Nat × Nat × Nat × Nat × Nat

def profilesAt (q : Nat) : List Row :=
  if q ≥ 34 && q%2 == 0 && q%4 != 0 && q.gcd 15015 == 1 then
    (List.range (q/2+1)).flatMap fun b =>
      let n := 4*q-17
      if 68*b>n then
        let cmin := max 2 (2*n*b/(68*b-n)+2)
        let cap := (68*b*q-1)/(n+68*b)
        let cmax := cap+1-2*b
        (List.range (cmax+1-cmin)).flatMap fun ci =>
          let c := cmin+ci
          let smin := 2*b+c-1
          let smax := min cap ((68*b*(c-1)-1)/n)
          ((List.range (smax+1-smin)).map fun si =>
            let s := smin+si
            (q,b,c,s,n*s/(68*b)+1)).filter fun (_,b,c,s,t) =>
              t≤min (c-1) (q-s) && (s+1≥3*b+c-1 || s+2≥2*b+c+t)
      else []
  else []

def profiles := (List.range 239).flatMap profilesAt

def K (q x y : Nat) : Nat :=
  [1,2,q/2,q].foldl (fun acc j => min acc ((ceilDiv x j+ceilDiv y j-1)*j)) q

def poll (q x y k : Nat) : Nat := max (k*max x y) (k*min (q/2) (x+y-k)-1)

def afterR := profiles.filter fun (q,b,c,s,t) => (K q c c-1)*(2*t-(q-s)) ≤ c*(c-1)
def afterCC := afterR.filter fun (q,b,c,s,t) =>
  (List.range c).all fun i => poll q c c (i+1) ≤ (i+1)*(q-s)+c*(c-t)
def afterBP := afterCC.filter fun (q,b,c,s,t) =>
  if 2*t>q-s+c-t then
    (List.range (min b c)).all fun i =>
      if i+1≥2*(c-t) then 2*poll q b c (i+1) ≤ (i+1)*(q-K q c c) else true
  else true

#eval (profiles.length, afterR.length, afterCC.length, afterBP.length)

end GohAffineGrowth9
#print axioms GohAffineGrowth9.indexTwoSame
#print axioms GohAffineGrowth9.indexTwoOpp
#print axioms GohAffineGrowth9.highEndpoint
#print axioms GohAffineGrowth9.lowEndpoint
#print axioms GohAffineGrowth9.highVertex
#print axioms GohAffineGrowth9.lowVertex
#print axioms GohAffineGrowth9.smallB
