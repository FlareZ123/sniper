import Std.Tactic

/- Arithmetic only. The geometric/routing hypotheses are justified in
   cap-thirteen-few-long-agent65.md, not formalized here. -/
namespace CapThirteenFewLong65

theorem threshold (k C W : Int)
    (h : 18*C + 20*W - 54*k <= -34) :
    C + (10*W-2)/9 <= 3*(k-1) := by omega

theorem route_expansion (k a d G u V n20 n22 c t b C0 W0 C W M : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (oo : 2*b = a+G+u+V+2*n20+2*n22+4*c)
    (cost : C0 = d+G+u+V+2*t+c)
    (disc : W0 = k+2*b-2*c)
    (route : 18*C+20*W <= 18*C0+20*W0-18*V-18*n20-2*a-16*M)
    (hard : 18*C+20*W-54*k >= -32) :
    a+20*d+18*V+16*n20-2*n22+18*c+21*t+16*M <= 4*k+32 := by omega

theorem failure_lower (k a d G u V n20 n22 c t delta r v M F : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (route : a+20*d+18*V+16*n20-2*n22+18*c+21*t+16*M <= 4*k+32)
    (color : 3*M >= G-2*n22-F) :
    16*F >= 4*k-96+22*r+39*v+12*a+28*u+38*V+32*n20+34*n22+22*delta+22*c := by omega

theorem sparsity (k a d u V n20 n22 c t delta r v F N : Int)
    (ha : 0 <= a) (hu : 0 <= u) (hV : 0 <= V) (hn20 : 0 <= n20)
    (hn22 : 0 <= n22) (hc : 0 <= c) (hdelta : 0 <= delta)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a) (host : d <= t+u+n22)
    (single : a <= V+2*n20)
    (lo : 16*F >= 4*k-96+22*r+39*v+12*a+28*u+38*V+32*n20+34*n22+22*delta+22*c)
    (hi : F <= 2*r+N-2*a) :
    4*k+19*v+30*a <= 96+16*N := by omega

theorem seven_all_double (k a v t N : Int)
    (ha : 0 <= a) (hv : 0 <= v) (even : v%2 = 0)
    (hk : k >= 47) (hN : N <= 7) (triple : t = a+v)
    (bound : 4*k+19*v+30*a <= 96+16*N) :
    a = 0 ∧ v = 0 ∧ t = 0 ∧ k <= 52 := by omega

theorem equality_counts (k c G N F M : Int)
    (hk : 52 <= k) (hk' : k <= 52) (hc : 0 <= c)
    (hN : N <= 7) (hf : F <= N)
    (groups : G = k-2*c)
    (color : 3*M >= G-F)
    (route : 18*c+16*M <= 4*k+32) :
    k = 52 ∧ c = 0 ∧ G = 52 ∧ N = 7 ∧ F = 7 ∧ M = 15 := by omega

theorem equality_routing (M B S : Int)
    (hm : 15 <= M) (hb : 0 <= B) (hs : S <= M)
    (hard : 104-9*M-B+S >= -16) :
    M = 15 ∧ B = 0 ∧ S = 15 := by omega

theorem paired_failure_contradiction (F paired : Int)
    (hf : F = 7) (hp : F = 2*paired) : False := by omega

#print axioms threshold
#print axioms route_expansion
#print axioms failure_lower
#print axioms sparsity
#print axioms seven_all_double
#print axioms equality_counts
#print axioms equality_routing
#print axioms paired_failure_contradiction
end CapThirteenFewLong65
