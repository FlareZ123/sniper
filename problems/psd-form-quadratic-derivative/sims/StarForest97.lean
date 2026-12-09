import Std

/-! Rational algebra for comparison-matrix compression and the sharp equal-star
threshold. The real PSD cone, connected graph, and apolar arguments are written
in star-forest-dual-agent97.md. -/
namespace StarForest97
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A sign-pair fourth moment and its comparison-matrix edge.
theorem sign_pair (a b x y : Rat) :
  ((a*x+b*y)^4+(a*x-b*y)^4)/2 =
    a^4*x^4+6*a^2*b^2*x^2*y^2+b^4*y^4 := by grind

-- The actual denominator-cleared square certificate (u,v are positive).
theorem comparison_square (c u v x y : Rat) :
  c*v^2*x^2+c*u^2*y^2-2*c*u*v*x*y = c*(v*x-u*y)^2 := by grind

-- Rank and atom budgets after face compression.
-- v = active vertices; e = active edges; p = vertices in PD components;
-- d = number of PD components; b = singular bipartite components.
theorem rank_small (v e p b : Nat) (hv : v ≤ 8) (hf : e+p ≤ v) :
    e+v-b ≤ 16 := by omega

theorem rank_nine (v e p b : Nat) (hv : v ≤ 9) (hf : e+p ≤ v)
    (hr : 17 ≤ e+v-b) : v=9 ∧ p+b ≤ 1 := by omega

-- A nonempty forest has at least one connected component.
theorem forest_budget (v e p d c : Nat) (hv : v ≤ 9) (hc0 : 1≤c)
    (he : e+c=v) (hd : d≤c) (hf : e+p≤v)
    (hc : c=1 → d=1 → p=v) : 2*e+d≤16 := by
  by_cases hc1 : c=1
  · by_cases hd1 : d=1
    · have hp := hc hc1 hd1
      omega
    · omega
  · omega

theorem nine_graph_frontier (v e p d b : Nat) (hv : v≤9)
    (hf : e+p≤v) (hd : d≤p)
    (ha : 17≤2*e+d) (hr : 17≤e+v-b) :
    v=9 ∧ ((e=9 ∧ p=0 ∧ d=0 ∧ b≤1) ∨ (e=8 ∧ p=1 ∧ d=1 ∧ b=0)) := by omega

-- Coefficient order: z^3,z^2*s,z*s^2,z*s2,s^3,s*s2,s3.
def eval (z k a b c d e f g : Rat) : Rat :=
    a*z^3+b*z^2+(c+d/k)*z+e+f/k+g/k^2

def hz (a b c d : Rat) : Rat := 30*a+12*b+2*c+2*d

def hl (n _a b c d e f g : Rat) : Rat :=
    2*n*b+4*(n+2)*c+12*d+6*(n+4)*e+(2*n+28)*f+30*g

-- Exact positive four-evaluation certificate: n=9 leaves.
theorem nine_star_identity (a b c d e f g : Rat) :
  10*hz a b c d+hl 9 a b c d e f g =
    (39/16)*a+14*eval 0 1 a b c d e f g+
    (64-2048/69)*eval 0 2 a b c d e f g+
    (2048/69)*eval (69/32) 2 a b c d e f g := by
  unfold hz hl eval
  grind

theorem nine_star_weights : (0:Rat)<39/16 ∧ (0:Rat)<14 ∧
    (0:Rat)<64-2048/69 ∧ (0:Rat)<2048/69 := by decide +kernel

-- Positivity of the explicit ten-leaf witness, reduced to normalized leaf
-- moments u=sum t_i^2 and v=sum t_i^3 with sum t_i=1.
def base (z u v : Rat) : Rat :=
    z*((z-9/4)^2+13*(u-1/2))+65*(1-3*u+2*v)

theorem gap_identity (u v : Rat) :
    (1-3*u+2*v)-(1/2-u) = 2*(u-1/2)^2+2*(v-u^2) := by grind

theorem square_nonneg (x : Rat) : 0≤x^2 := by
  by_cases h : 0≤x
  · simpa [Rat.pow_succ] using Rat.mul_nonneg h h
  · have hh : 0≤ -x := by grind
    have h2 := Rat.mul_nonneg hh hh
    grind

theorem normalized_base_nonneg (z u v : Rat) (hz0 : 0≤z) (hu : 0≤u)
    (hv : u^2≤v) (he : 0≤1-3*u+2*v) : 0≤base z u v := by
  unfold base
  have hs : 0≤(z-9/4)^2 := square_nonneg _
  by_cases h : 1/2≤u
  · have h1 : 0≤13*(u-1/2) := by grind
    have h2 : 0≤z*((z-9/4)^2+13*(u-1/2)) := Rat.mul_nonneg hz0 (by grind)
    grind
  · by_cases hz5 : 5≤z
    · have hp : 0≤(z-5)*(z+1/2) := Rat.mul_nonneg (by grind) (by grind)
      have hb : 0≤(z-9/4)^2+13*(u-1/2) := by grind
      have hm := Rat.mul_nonneg hz0 hb
      grind
    · have hg := gap_identity u v
      have hs2 := square_nonneg (u-1/2)
      have hgap : 1/2-u≤1-3*u+2*v := by grind
      have hmul := Rat.mul_nonneg (show 0≤5-z by grind) (show 0≤1/2-u by grind)
      have hsq := Rat.mul_nonneg hz0 hs
      grind

-- The exact derivative evaluations of the witness after adding epsilon R^3.
def eps : Rat := 1/1000

theorem witness_hz : hz (1+eps) (-9/2+3*eps) (-23/16+3*eps) 13 = -803/1000 := by decide +kernel

theorem witness_hl (n : Rat) :
    hl n (1+eps) (-9/2+3*eps) (-23/16+3*eps) 13 (65+eps) (-195) 130 =
      -(59/4)*n+289/2+eps*(24*n+48) := by
  unfold hl eps
  grind

theorem witness_hl_negative (n : Rat) (hn : 10≤n) :
    hl n (1+eps) (-9/2+3*eps) (-23/16+3*eps) 13 (65+eps) (-195) 130 < 0 := by
  rw [witness_hl]
  unfold eps
  grind

#print axioms sign_pair
#print axioms comparison_square
#print axioms rank_small
#print axioms rank_nine
#print axioms forest_budget
#print axioms nine_graph_frontier
#print axioms nine_star_identity
#print axioms nine_star_weights
#print axioms gap_identity
#print axioms square_nonneg
#print axioms normalized_base_nonneg
#print axioms witness_hz
#print axioms witness_hl
#print axioms witness_hl_negative
end StarForest97
