# Rank-three nondegeneracy: an unbounded-ambient symbolic certificate and analytic subclasses

Agent 62, 2026-12-15. Author-level companion to [the counterexample for N>=4](counterexample-agent62.md) and [the general residual recurrence](residual-recurrence-width-two-agent62.md). This does not claim another original solution or full rank-three nondegeneracy.

## 1. Symbolic all-ambient-degree theorem

For every integer ambient degree d and every rank-three flag with 0<=a<b<c<d and c<=14, the additional-root polynomials are nondegenerate. In fact the algebraically extended difference polynomials defined below are coprime for every real d>c.

As before let P_m(x)=sum_{j=0}^m binom(d,j)x^j, g_m=P_m/[(d-m)binom(d,m)x^m], y=1/x, z=1+y. At a nonsingular common root of the second and third residual polynomials, g_a=g_b=g_c. The recurrence (d-m)g_m=1+m y g_{m-1}, g_0=1/d, gives the exact expansion
```
d g_m = sum_{j=0}^m (m)_j z^j / [(d-1)...(d-j)]
```
where (m)_j is the falling factorial. Indeed, substitute y=z-1 into the recurrence and compare coefficients. For 0<=a<b, cancel the common z from g_b-g_a and clear denominators:
```
F_ab(d,z)=sum_{j=1}^b [(b)_j-(a)_j] prod_{k=j+1}^b(d-k) z^(j-1)
```
with (a)_j=0 for j>a. This is a polynomial over Z in d,z. At d>c, denominators are nonzero and the leading coefficient b! is constant, so a common nonsingular root forces Res_z(F_ab,F_ac)(d)=0. The case a=0 reduces to rank two by removing the initial constant and taking derivatives, as in the previous proof.

**Exact certificate:** [rank3_symbolic.py](../sims/rank3_symbolic.py) computes every resultant for 1<=a<b<c<=14 in the integer polynomial ring Z[d], shifts d=c+w and checks that all coefficients have one sign (allowing zeros) and at least one is nonzero. There are exactly binom(14,3)=364 cases, with counts binom(c-1,2) by largest index. All pass, including the 78 cases c=14; the largest resultant degree there is 156. Since w>0, no such polynomial can vanish. This is a finite exhaustive symbolic certificate covering infinitely many ambient degrees, not numerical testing or sampling of d. The same shift-sign property is a precise conjectural target for arbitrary a,b,c; its truth beyond the checked range is not asserted.

## 2. First adjacent pair 1,2 or 2,3 and arbitrary final index

The rank-three flag is nondegenerate for (a,b)=(1,2) or (2,3) and every c>b, d>c. Proof: in y, write
```
g_b-g_{b-1}=(1+y) h_b(y),
h_b(y)=sum_{j=0}^{b-1} [(j+1)(b-1)!/(b-1-j)!] [(d-b-1)!/(d-b+j+1)!] y^j.
```
This follows by subtracting the coefficient formulas g_m=sum_{j=0}^m [m!/(m-j)!][(d-m-1)!/(d-m+j)!] y^j. For b=2 the only root is -d/2. For b=3 the quadratic, divided by its constant, is 1+4y/(d-1)+6y^2/[d(d-1)]. Its discriminant is negative for d>=5, hence both roots have modulus sqrt(d(d-1)/6).

Suppose g_{b-1}=g_b=G at y not equal to -1. By the scalar recurrence, G=1/(d-b-by), so G is nonzero. Set k=c-b>=1. Repeated application of (d-m)g_m=1+m y g_{m-1} gives
```
g_c-G=(1+y)G H_{b,k}(y),
H_{b,k}(y)=sum_{i=1}^k [i/(d-b-i)] prod_{j=i+1}^k [(b+j)/(d-b-j)] y^(k-i).
```
The coefficients are positive. If k=1, H is a nonzero constant. Otherwise the ratio of successive coefficients in ascending powers of y is i(d-b-i+1)/[(i-1)(b+i)] for 2<=i<=k, at most 2(d-b-1)/(b+2). The bound follows from i/(i-1)<=2, d-b-i+1<=d-b-1, and b+i>=b+2. The elementary Enestrom--Kakeya theorem bounds all roots by the largest such ratio. For b=2 this is (d-3)/2<d/2. For b=3 it is 2(d-4)/5<sqrt(d(d-1)/6), since 25d(d-1)-24(d-4)^2=d^2+167d-384>0 for d>=5. Thus the h and H root regions are disjoint, excluding equality of all three g values. The previous proof establishes simplicity of the first and second residuals, and common-root/repeated-root equivalence, giving nondegeneracy.

## 3. Necessary parity for a real rank-three degeneracy

The algebraic moment representation also shows that a real nonsingular common root of the second and third residuals is possible only when the indices a,b,c have parity odd,even,even in that order. This narrows the real-root problem but does not settle that final case.

Let S>=0 have density d(1+s)^(-d-1). Its jth moment for j<d is j! / [(d-1)...(d-j)]. Thus d g_m=E[(1+zS)^m]. For z>0 the moments strictly increase in integer m, and z=0 is the excluded x=-1. For z<0 put h=-z and U=1-hS. The density of U on (-infinity,1] is a positive constant times (1+h-u)^(-d-1). For odd m,
```
E[U^m] = integral_0^1 u^m(f(u)-f(-u))du - integral_1^infinity u^m f(-u)du.
```
The first integrand uses f(u)>f(-u), so the first integral strictly decreases with m, while the second term becomes strictly more negative. Hence two different odd indices cannot give equal moments. On even indices the moment E[|U|^m] is the restriction of a strictly convex function on real exponents 0<=m<d (by strict convexity in m at positive |U| not equal to 1, integrated against a continuous nondegenerate law). Three even indices cannot give the same value. Finally if an even index precedes an odd index, U^odd<=U^even for every U<=1, strictly on a set of positive measure, so those two moments cannot be equal. The only remaining parity ordering for three equal moments is odd,even,even.

## 4. Checks and limits

The exact shifted-resultant program passed all 364 triples in local SymPy 1.14.0, using separate batches 3..13 and 14..14. Earlier integer-root factor extraction through c=13 also found no admissible rational integer roots, but the sign certificate subsumes that. [Lean scalar checks](../sims/ScherbakRankThree62.lean) for the adjacent-pair argument pass four declarations with --trust=0 and warnings as errors; the complex root bound, moment argument, resultant algorithm and original-source mapping are not formalized. The complete broad question was already disproved at N=4. General rank three (including complex degeneracy for larger indices) is open within our work. Independent review and priority check pending.
