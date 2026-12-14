import Std

/-!
Elementary arithmetic core for the sparse n+7-edge Cheeger--Pareto family.

The manuscript proves the graph-to-quotient incidence inequalities and the
rooted-tree mismatch bound. This file checks their exact arithmetic consequences;
it is not a formalization of arbitrary real graphs or a novelty certificate.
-/

namespace SparseCheegerDirector

theorem quotient_without_hub (a b e : Nat)
    (hsize : 2*a+b ≤ 7) (hendpoints : e ≤ 2*b)
    (hzero : a=0 → e=0) (hone : a=1 → e≤b)
    (htwo : a=2 → e≤b+1) : 2*e ≤ a+2*b := by
  by_cases h0 : a=0
  · have := hzero h0; omega
  by_cases h1 : a=1
  · have := hone h1; omega
  by_cases h2 : a=2
  · have := htwo h2; omega
  have : a=3 := by omega
  omega

theorem quotient_with_hub (a b e : Nat)
    (hsize : 2*a+b+1 ≤ 7) (hendpoints : e ≤ 2*b)
    (hdegrees : e ≤ 3*a) (htwo : a=2 → e≤b+1) :
    2*e ≤ a+5 := by
  by_cases h0 : a=0
  · omega
  by_cases h1 : a=1
  · omega
  by_cases h2 : a=2
  · have := htwo h2; omega
  have : a=3 := by omega
  omega

theorem small_hub_mass (a b e : Nat)
    (hsize : 2*a+b+1 ≤ 7) (hendpoints : e ≤ 2*b)
    (hdegrees : e ≤ 3*a) (hone : a=1 → e≤b)
    (htwo : a=2 → e≤b+1) : 2*e ≤ 3*a+b := by
  by_cases h0 : a=0
  · omega
  by_cases h1 : a=1
  · have := hone h1; omega
  by_cases h2 : a=2
  · have := htwo h2; omega
  have : a=3 := by omega
  omega

theorem quotient_cut_without_hub (a b e cut : Nat)
    (hcut : cut+2*e=3*a+3*b) (hinc : 2*e≤a+2*b) :
    2*a+b≤cut := by omega

theorem quotient_cut_with_hub (a b e cut : Nat)
    (hcut : cut+2*e=3*a+b+6) (hinc : 2*e≤a+5) :
    2*a+b+1≤cut := by omega

theorem quotient_hub_mass (a b e cut : Nat)
    (hcut : cut+2*e=3*a+b+6) (hinc : 2*e≤3*a+b) :
    6≤cut := by omega

/-- `cut` and `q` here are cut values scaled by 2s; all sizes are unscaled. -/
theorem rooted_rounding_small (cut q W R A size : Nat)
    (hsize : size+R=W+A) (hquotient : W≤q)
    (hinternal : q+R+A≤cut) : size≤cut := by omega

theorem rooted_rounding_large (cut q W R A size N : Nat)
    (hsize : size+R=W+A) (hadmissible : 2*size≤N)
    (hquotient : N≤q+W) (hinternal : q+R+A≤cut) : size≤cut := by
  omega

theorem rooted_rounding_large_mass (cut q W R A size s : Nat)
    (hsize : size+R=W+A) (hadmissible : 2*size≤30*s)
    (hquotient : 30*s≤q+W) (hinternal : q+R+A≤cut) :
    15*s≤cut := by omega

theorem unscale_large_mass (cut s : Nat) (hs : 1≤s)
    (hcut : 15*s≤(2*s)*cut) : 6≤cut := by
  by_cases h : 6≤cut
  · exact h
  have hsmall : cut≤5 := by omega
  have hm : (2*s)*cut≤10*s := by
    calc
      (2*s)*cut ≤ (2*s)*5 := Nat.mul_le_mul_left _ hsmall
      _ = 10*s := by omega
  omega

/-- The two vertices of a pair carry complementary incidence bits. -/
def bit (b : Bool) : Nat := if b then 1 else 0

theorem three_ports_coincide : ∀ a b c : Bool,
    (bit a≤bit b+bit c) → (bit b≤bit a+bit c) → (bit c≤bit a+bit b) →
    (bit (!a)≤bit (!b)+bit (!c)) →
    (bit (!b)≤bit (!a)+bit (!c)) →
    (bit (!c)≤bit (!a)+bit (!b)) → a=b ∧ b=c := by decide

theorem pair_edge_forced (edge : Nat) (hsimple : edge≤1)
    (hbalanced : 2*edge+1≥2) : edge=1 := by omega

theorem hub_edge_forced (edge : Nat) (hsimple : edge≤1)
    (hbalanced : 2*edge≥2) : edge=1 := by omega

theorem three_internal_edges (edges : Nat) (hdegrees : 5≤2*edges) :
    3≤edges := by omega

theorem template_edge_bound (p0 p1 p2 p3 : Nat)
    (h0 : 3≤p0) (h1 : 3≤p1) (h2 : 3≤p2) (h3 : 3≤p3) :
    37≤18+7+p0+p1+p2+p3 := by omega

theorem exact_edge_count (s : Nat) (hs : 1≤s) :
    (30*s-11)+18=30*s+7 := by omega

theorem equality_ratio_scaled (s : Nat) : 5*6*(2*s)=4*(15*s) := by omega

#print axioms quotient_without_hub
#print axioms quotient_with_hub
#print axioms small_hub_mass
#print axioms quotient_cut_without_hub
#print axioms quotient_cut_with_hub
#print axioms quotient_hub_mass
#print axioms rooted_rounding_small
#print axioms rooted_rounding_large
#print axioms rooted_rounding_large_mass
#print axioms unscale_large_mass
#print axioms three_ports_coincide
#print axioms pair_edge_forced
#print axioms hub_edge_forced
#print axioms three_internal_edges
#print axioms template_edge_bound
#print axioms exact_edge_count
#print axioms equality_ratio_scaled

end SparseCheegerDirector
