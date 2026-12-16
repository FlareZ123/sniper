import Lean
import Std

namespace Pseudoforest37
set_option maxHeartbeats 0

/-- Independent-set count reduction. E,W,T are edges, centered wedges and
triangles of the conflict graph; S2,S3 are powers of the degree surplus
in the original graph; p=sum a_u*a_v on edges, q=sum a_v on square cores.
All identities have their denominators cleared. -/
theorem pair_reduction (n c S2 S3 p q E W T h2 h3 : Int)
    (hE : 2*E = S2+n+2*c)
    (hW : 2*W = S3-n+2*p+2*q)
    (hT : 6*T = S3-n+12*c)
    (hh2 : 2*h2 = n*(n-1)-2*E)
    (hh3 : 6*h3 = n*(n-1)*(n-2)-6*E*(n-2)+6*W-6*T) :
    2*((n-3)*h2-3*h3)-(n-2)*(n-3) =
      (2*n-3)*S2-2*S3-6*p-6*q+5*n-6+(4*n+6)*c := by
  have t1 : 2*((n-3)*h2-3*h3)-(n-2)*(n-3) =
      (n-3)*(2*h2)-(6*h3)-(n-2)*(n-3) := by grind
  rw [t1, hh2, hh3]
  have t2 : (n-3)*(n*(n-1)-2*E) -
      (n*(n-1)*(n-2)-6*E*(n-2)+6*W-6*T)-(n-2)*(n-3) =
      (2*n-3)*(2*E)-3*(2*W)+(6*T)-2*n*n+6*n-6 := by grind
  rw [t2,hE,hW,hT]
  grind

/-- Every pair of nonnegative integer degree surpluses has a bounded
negative contribution to the edge deficit, after clearing denominators. -/
theorem edge_deficit (a b : Nat) :
    12*a*b ≤ 3*a*b*(a+b)+6 := by
  by_cases h : 4 ≤ a+b
  · have hh := Nat.mul_le_mul_left (3*a*b) h
    grind
  · have cases : (a=0 ∨ a=1 ∨ a=2 ∨ a=3) ∧
          (b=0 ∨ b=1 ∨ b=2 ∨ b=3) := by omega
    obtain ⟨ha,hb⟩ := cases
    rcases ha with ha|ha|ha|ha <;> rcases hb with hb|hb|hb|hb <;> subst a <;> subst b <;> decide

/-- For a diffuse surplus distribution each summand in D is at least
six times the corresponding square. -/
theorem diffuse_vertex (n a : Nat) (h : a+6 ≤ n) :
    6*a*a ≤ a*a*(n-a) := by
  have hd : 6 ≤ n-a := by omega
  have hh := Nat.mul_le_mul_left (a*a) hd
  grind

/-- The extra contribution from the square cores is at least 3*n
in the doubled deficit. -/
theorem core_margin (n c q : Int) (hn : 0≤n) (hc : 1≤c) (hq : q≤n) :
    3*n ≤ -6*q+5*n-6+(4*n+6)*c := by
  have h : 0 ≤ (4*n+6)*(c-1) := Int.mul_nonneg (by omega) (by omega)
  have he : (4*n+6)*(c-1)=(4*n+6)*c-(4*n+6) := by grind
  rw [he] at h
  omega

/-- D=sum a^2(n-a), S2=sum a^2. The two inequalities follow by summing
respectively the vertex and edge estimates. -/
theorem diffuse_margin (n c D S2 p q : Int)
    (hn : 0≤n) (hc : 1≤c) (hq : q≤n)
    (hD : 6*S2≤D) (hpair : 12*p≤3*D+6*n) :
    0 ≤ 2*D-3*S2-6*p-6*q+5*n-6+(4*n+6)*c := by
  have h := core_margin n c q hn hc hq
  omega

/-- The diagonal of any square is a nonedge with two positive surpluses;
its positive pair contribution makes the diffuse bound strict. -/
theorem diffuse_margin_strict (n c D S2 p q : Int)
    (hn : 0≤n) (hc : 1≤c) (hq : q≤n)
    (hD : 6*S2≤D) (hpair : 12*p<3*D+6*n) :
    0 < 2*D-3*S2-6*p-6*q+5*n-6+(4*n+6)*c := by
  have h := core_margin n c q hn hc hq
  omega

/-- In a concentrated distribution, all nonhub positive surpluses have
at least two other positive nonhub surpluses. Hence a<=s-2, and each
of their contributions to the doubled vertex deficit is at least
(2*M+1)*a. -/
theorem concentrated_vertex (M s a : Nat) (h : a+2≤s) :
    (2*M+1)*a ≤ a*a*(2*(M+s-a)-3) := by
  have h0 : 2*M+1 ≤ 2*(M+s-a)-3 := by omega
  have h1 := Nat.mul_le_mul_left (a*a) h0
  have h2 : a ≤ a*a := by
    by_cases ha : a=0
    · simp [ha]
    · have hpos : 1≤a := by omega
      have hh := Nat.mul_le_mul_right a hpos
      simpa using hh
  have h3 := Nat.mul_le_mul_left (2*M+1) h2
  grind

/-- Three possible small residual surplus totals, with a hub of degree
at least five. The proof is polynomial in the unbounded hub size. -/
theorem concentrated_margin (M s : Int) (hM : 4≤M)
    (hs : 3≤s) (hs' : s≤5) :
    0 < M*M*(2*s-3)-4*M*s+3*M-3*s*(s-1)+4*s := by
  have hk : 0≤M-4 := by omega
  have hsq : 0≤(M-4)*(M-4) := Int.mul_nonneg hk hk
  have cases : s=3 ∨ s=4 ∨ s=5 := by omega
  rcases cases with h|h|h
  · subst s
    have he : M*M*(2*3-3)-4*M*3+3*M-3*3*(3-1)+4*3 =
      3*((M-4)*(M-4))+15*(M-4)+6 := by grind
    rw [he]; omega
  · subst s
    have he : M*M*(2*4-3)-4*M*4+3*M-3*4*(4-1)+4*4 =
      5*((M-4)*(M-4))+27*(M-4)+8 := by grind
    rw [he]; omega
  · subst s
    have he : M*M*(2*5-3)-4*M*5+3*M-3*5*(5-1)+4*5 =
      7*((M-4)*(M-4))+39*(M-4)+4 := by grind
    rw [he]; omega

/-- Aggregate concentrated certificate. R is the doubled vertex deficit,
and twice p is bounded by the hub contribution and the number of ordered
pairs of units of residual surplus. -/
theorem concentrated_aggregate (M s c R p q : Int)
    (hM : 4≤M) (hs : 3≤s) (hs' : s≤5)
    (hc : 1≤c) (hq : q≤M+s)
    (hR : M*M*(2*s-3)+(2*M+1)*s ≤ R)
    (hp : 2*p ≤ 2*M*s+s*(s-1)) :
    0 < R-6*p-6*q+5*(M+s)-6+(4*(M+s)+6)*c := by
  have hcore := core_margin (M+s) c q (by omega) hc hq
  have hmargin := concentrated_margin M s hM hs hs'
  have hidentity : M*M*(2*s-3)+(2*M+1)*s-3*(2*M*s+s*(s-1))+3*(M+s) =
    M*M*(2*s-3)-4*M*s+3*M-3*s*(s-1)+4*s := by grind
  rw [← hidentity] at hmargin
  omega

/-- The previous maximum-degree-four case uses only these three count
identities/inequalities; strict when the core budget is strict. -/
theorem small_degree_margin (n c h2 h3 D B : Int)
    (hc : 1≤c)
    (hh2 : 2*h2=(n-2)*(n-3)+2*(D-c-3))
    (hB : (n-3)*h2-3*h3=h2+B)
    (hcore : 4*c≤D+B) :
    (n-2)*(n-3) ≤ 2*((n-3)*h2-3*h3) := by
  rw [hB]
  omega

#print axioms pair_reduction
#print axioms edge_deficit
#print axioms diffuse_vertex
#print axioms core_margin
#print axioms diffuse_margin
#print axioms diffuse_margin_strict
#print axioms concentrated_vertex
#print axioms concentrated_margin
#print axioms concentrated_aggregate
#print axioms small_degree_margin
end Pseudoforest37
