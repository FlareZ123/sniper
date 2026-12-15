import Std

set_option warningAsError true
set_option maxHeartbeats 0
namespace FullOddIndependent53

-- Actual signed-fiber Fourier inversion: when the factor product is 4*k,
-- at least one factor has magnitude two. The zero A fiber forces X+kY=0.
-- The B fiber has size y with M*y=32, so k=+/-5 or +/-7 is impossible
-- unless its signed Fourier coefficient is zero.
theorem high_swap_zero (k X Y M beta : Int)
    (hk : k=5 ∨ k= -5 ∨ k=7 ∨ k= -7)
    (ha : X+k*Y=0) (hb : M*beta=2*(k*X+Y))
    (hl : -32≤M*beta) (hu : M*beta≤32) (hM : M=8 ∨ M=16) : beta=0 := by
  rcases hk with h|h|h|h <;> subst k <;>
    rcases hM with h|h <;> subst M <;> omega

theorem signed_fiber_vanish (v u K : Int) (hK : K=16 ∨ K=32)
    (hinv : K*v=u) (hm : u%3=0) (hev : v%2=0)
    (hl : -4≤v) (hu : v≤4) : v=0 := by
  rcases hK with h|h <;> subst K <;> omega

theorem four_even_lifts (x00 x10 x01 x11 : Int)
    (h00 : x00%2=0) (h10 : x10%2=0) (h01 : x01%2=0) (h11 : x11%2=0)
    (hs : x00+x10+x01+x11=4)
    (hp : x00-x10+x01-x11=0)
    (hq : x00+x10-x01-x11=0)
    (hr : x00-x10-x01+x11=0) : False := by omega

-- A has at least a q-pairs, B at least b p-pairs. The amplitudes on
-- characters negative on these directions are bounded by singleton counts.
def evenA (a : Int) : Int := if a≤8 then 64 else 16
def evenB (b : Int) : Int := if b≤18 then 64 else 16
def oddA (a : Int) : Int := if a=7 then 100 else if a≤9 then 36 else 4
def oddB (b : Int) : Int := if b=17 then 100 else if b≤19 then 36 else 4
def joint1 (b : Int) : Int := if b≤18 then 68 else 52
def joint2 (a : Int) : Int := if a≤8 then 68 else 52
def joint3 (a b : Int) : Int := 4 + max (oddA a) (oddB b)

-- All exact maxima are on unsigned Walsh magnitudes. These small finite
-- checks include every positive admissible pair (u,v) with uv<=32.
-- Finite ranges are the original cardinalities, not a heuristic truncation.
def bound1 (b : Fin 4) (u v : Fin 45) : Bool :=
  if u.val > 0 && v.val > 0 && u.val % 4 == 2 && v.val % 4 == 0 &&
      v.val ≤ 44-2*(b.val+17) && u.val*v.val ≤ 32 then
    u.val*u.val ≤ 36 &&
    (v.val*v.val : Int) ≤ evenB (b.val+17) &&
    (u.val*u.val+v.val*v.val : Int) ≤ joint1 (b.val+17)
  else true

def bound2 (a : Fin 4) (u v : Fin 45) : Bool :=
  if u.val > 0 && v.val > 0 && u.val % 4 == 0 && v.val % 4 == 2 &&
      u.val ≤ 24-2*(a.val+7) && u.val*v.val ≤ 32 then
    (u.val*u.val : Int) ≤ evenA (a.val+7) &&
    v.val*v.val ≤ 36 &&
    (u.val*u.val+v.val*v.val : Int) ≤ joint2 (a.val+7)
  else true

def bound3 (a b : Fin 4) (u v : Fin 13) : Bool :=
  if u.val > 0 && v.val > 0 && u.val % 4 == 2 && v.val % 4 == 2 &&
      u.val ≤ 24-2*(a.val+7) && v.val ≤ 44-2*(b.val+17) && u.val*v.val ≤ 32 then
    (u.val*u.val : Int) ≤ oddA (a.val+7) &&
    (v.val*v.val : Int) ≤ oddB (b.val+17) &&
    (u.val*u.val+v.val*v.val : Int) ≤ joint3 (a.val+7) (b.val+17)
  else true

-- Nested Fin quantifiers are checked by ordinary kernel reduction.
set_option maxRecDepth 8192 in
theorem amplitude_slice1 : ∀ b u v, bound1 b u v = true := by decide
set_option maxRecDepth 8192 in
theorem amplitude_slice2 : ∀ a u v, bound2 a u v = true := by decide
set_option maxRecDepth 8192 in
theorem amplitude_slice3 : ∀ a b u v, bound3 a b u v = true := by decide

-- Let w0,...,w3 be twice the normalized T-square energies of the
-- (++),(-+),(+-),(--) slices, respectively. Their exact values follow
-- from the three directional pair counts. The earlier slice identities
-- give p+q+r <= 8(a+b)-216. The support-quotient index is at most four,
-- so the principal/saturation corrections to the two energy upper bounds
-- are at most 1408 and 4128 after multiplying by two. The joint correction
-- is only 5248, because at a saturated nonprincipal character one factor
-- has magnitude eight and the other four.
theorem independent_energy_terminal (a b p q r w0 w1 w2 w3 : Int)
    (ha : 7≤a ∧ a≤10) (hb : 17≤b ∧ b≤20)
    (hp : 0≤p) (hq : 0≤q) (hr : 0≤r)
    (hs : p+q+r≤8*(a+b)-216)
    (h0 : w0=16+p+q+r) (h1 : w1=16-p+q-r)
    (h2 : w2=16+p-q-r) (h3 : w3=16-p-q+r)
    (hn0 : 0≤w0) (hn1 : 0≤w1) (hn2 : 0≤w2) (hn3 : 0≤w3)
    (heA : 3072≤1408+16*w0+36*w1+evenA a*w2+oddA a*w3)
    (heB : 5632≤4128+16*w0+evenB b*w1+36*w2+oddB b*w3)
    (heAB : 8704≤5248+32*w0+joint1 b*w1+joint2 a*w2+joint3 a b*w3) : False := by
  have ha' : a=7 ∨ a=8 ∨ a=9 ∨ a=10 := by omega
  have hb' : b=17 ∨ b=18 ∨ b=19 ∨ b=20 := by omega
  rcases ha' with h|h|h|h <;> subst a <;>
    rcases hb' with h|h|h|h <;> subst b <;>
    simp [evenA, evenB, oddA, oddB, joint1, joint2, joint3] at heA heB heAB <;> omega

#print axioms high_swap_zero
#print axioms signed_fiber_vanish
#print axioms four_even_lifts
#print axioms amplitude_slice1
#print axioms amplitude_slice2
#print axioms amplitude_slice3
#print axioms independent_energy_terminal
end FullOddIndependent53
