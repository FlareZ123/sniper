import Std

namespace Paley8
open Lean.Grind

-- Algebra at X=0 and its derivative in the inversion identity. All variables
-- range over an arbitrary field, including positive characteristic. Here
-- e=c^q, s=(-c)^h, and H is the image of h+1 in the field.
theorem derivative_ratio {K : Type} [Field K]
    (c m e A s H : K) (hc : c ≠ 0) (he : e ≠ 0) (hu : 1+m*c ≠ 0)
    (hH : 2*H = 3) (h0 : e*(1+m*c)^2 = A*(-c)*s)
    (h1 : -2*m*e*(1+m*c) = A*H*s) : m*c=3 := by
  have h2 : (2*m*c-H*(1+m*c)) * (e*(1+m*c))=0 := by grind
  have hv : e*(1+m*c) ≠ 0 := by grind
  have h3 : 2*m*c-H*(1+m*c)=0 := by grind
  grind

-- In characteristic three, the previous equation forces m=0. Degree then
-- forces A=0 in the inversion identity, contradicting its constant term.
theorem char_three {K : Type} [Field K] (c m e A s : K)
    (h3 : (3:K)=0) (hc : c ≠ 0) (he : e ≠ 0) (hm : m*c=3)
    (hA : m=0 → A=0) (h0 : e*(1+m*c)^2=A*s) : False := by
  grind

-- For the remaining odd characteristics, multiply the constant term by c²
-- and use m*c=3, A=m²*gamma. The power identity e*c²=s*z (with s=(-c)^(h+1) and
-- z=(-1)^(h+1)*c^h) is simply q+1=2h.
theorem leading_relation {K : Type} [Field K]
    (c m e A s gamma z : K) (hs : s≠0)
    (hm : m*c=3) (hA : A=m^2*gamma)
    (h0 : e*(1+m*c)^2=A*s) (hp : e*c^2=s*z) : 9*gamma=16*z := by
  have h : (9*gamma-16*z)*s=0 := by grind
  grind

-- Root-count contradiction: there are at least q-3 nonzero clique points
-- but the fixed nonzero polynomial has degree h=(q+1)/2.
theorem root_count_contradiction (q h count : Nat)
    (hq : 7<q) (hh : 2*h=q+1) (hC : q-3≤count) (hroots : count≤h) : False := by omega

-- The cubic absolute-irreducibility case: Hasse's bound cannot allow
-- three rational roots in every one of h=(q+1)/2 fibers once q≥17.
-- Since 2 sqrt(q) is irrational in general, square a necessary inequality.
theorem cubic_hasse_contradiction (q h n : Nat)
    (hq : 17≤q) (hh : 2*h=q+1) (hn : 3*h≤n)
    (hHasse : n≤q+1 ∨ (n-(q+1))^2≤4*q) : False := by
  rcases hHasse with hbound | hbound
  · omega
  · have hd : h≤n-(q+1) := by omega
    have hb : h^2≤(n-(q+1))^2 := Nat.pow_le_pow_left hd 2
    have h9 : 9≤h := by omega
    have hq' : q=2*h-1 := by omega
    have hmul := Nat.mul_le_mul_right h h9
    have hsmall : 4*q<h^2 := by grind
    omega

theorem singular_cubic_contradiction (q h n : Nat)
    (hq : 5≤q) (hh : 2*h=q+1) (hn : 3*h≤n) (hs : n≤q+2) : False := by omega

end Paley8

#print axioms Paley8.derivative_ratio
#print axioms Paley8.char_three
#print axioms Paley8.leading_relation
#print axioms Paley8.root_count_contradiction
#print axioms Paley8.cubic_hasse_contradiction
#print axioms Paley8.singular_cubic_contradiction
