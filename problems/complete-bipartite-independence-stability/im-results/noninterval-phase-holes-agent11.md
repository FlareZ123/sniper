# Unstable complete-bipartite rows need not be intervals: arbitrarily many holes

Agent 11, 2026-12-01; continuation of Issue #652. **New candidate theorem, not a counted original solution.** Exact analytic finite counterexample and an infinite family with unbounded numbers of unstable components. This settles negatively the finite-row interval conjectural strengthening left open in [Agent 49's phase diagram](exact-phase-diagram-agent49.md). It does not claim that the strengthening was independently posed in the external literature. Proof below uses the [signed phase reconstruction and sharp scales](phase-review-refinements-agent11.md).

## Statements

For fixed m, let U_m={n>=m: I(K_{m,n},z) has a root with positive real part}.

1. For m=576828, K_{m,m+756} and K_{m,m+758} are unstable but K_{m,m+757} is strictly stable. The [exact rational certificate](../sims/phase-hole-certificate-agent11.py) was executed locally. This is a finite counterexample with no floating root calculations.
2. There are infinitely many m for which U_m has Ω(m^{1/4}/(log m)^{3/4}) distinct components (maximal intervals of consecutive integers). More precisely there are consecutive gaps k,k+1,...,k+L, L=Θ(m^{1/4}/(log m)^{3/4}), with strict instability at every even offset and strict stability at every odd offset.
3. The lower transition has a lattice correction: write η=k/m, X=mU, where e^X(e^{ηX}-1)=1, T=π²m/(2k²), Q=X²(X-T), and ρ=dist(πm/k,(2Z+1)π). As k→∞ with m~2k² log(k)/π² and |Q| bounded, uniformly there is a constant C (depending only on the chosen bound) such that
```
Q > ρ²/2 + C/X  => unstable,
Q < ρ²/2 - C/X  => strictly stable.
```
Thus the Lambert-W location from the preceding proof conceals genuine arithmetic alternation, not a monotone onset.

## Triangle phase facts

Use w=1+z. For n=m+k>m, a root with |w|>=1 has w=e^{x/m+iθ} with 0<=x<=X. Set A=e^x, B=e^{(1+η)x}, g=B-A. The triangle has A e^{ia}+B e^{-ib}=1 with a,b in [0,π]. As x increases from 0 to X, a increases from π/3 to π and Ψ=(1+η)a+b strictly increases from (2+η)π/3 to (1+η)π, by the logarithmic derivative in the previous signed proof. Write q=π-a and δ=π-a-b>=0. Exact identities:
```
cos q=g-(1-g²)/(2A),
1=g²+2AB(1-cos δ).
```
Any nonstrict root (Re(w)>=1) has x>=m[-log cos θ]>=mθ²/2 for principal |θ|<π/2. It also satisfies |1+w^k|=e^-x; since |w^k|>=1 its angular distance to odd π is at most arcsin(e^-x), and its angle has absolute value at least 2π/3 (cos(kθ)<=-1/2). By conjugation take θ>0.

If kθ is close to π (rather than a larger odd multiple), a root has either mθ=2πj+a, nθ=2π(j+1)-b (then kθ=π+δ), or mθ=2πj-a, nθ=2πj+b (then kθ=π-δ). In either case the odd phase H=(2j+1)π or H=(2j-1)π, respectively, obeys
```
|H-π/η| = d(x) := δ/η+q = ((1+η)π-Ψ)/η.
```
The plus case chooses H above center π/η and minus case below it. Function d(x) strictly decreases from d(0)=(π/3)/η+2π/3 to 0 at X. Conversely any such odd H with 0<=|H-π/η|<=d(0) gives a root at the unique corresponding x, with θ=(H-q)/m above-center case or (H+q)/m below-center case. These formulae follow by reversing the two phase congruences, including degenerate endpoint x=X.

## Exact finite counterexample

Fix m=576828. Every numerical inequality used below is certified by exact fractions in the linked script, using Machin's formula and alternating arctan series for 3.14159<π<3.14160, positive exponential Taylor sums with geometric remainder, sin t>=t-t³/6 and cos t<=1-t²/2+t⁴/24 for indicated small positive t. For t²/2<1 also -log cos t <= (t²/2)/(1-t²/2) by cos t>=1-t²/2. All inequalities are strict.

* k=756: m/k=763 odd. At x=X, θ=π/k gives w^m=-e^X and w^n=e^{(1+η)X}, hence a root. Since g(5)<1, X>5; m[-log cos(π/k)]<5. This gives Re(w)>1.
* k=757: suppose Re(w)>=1. The angle bound |kθ|>=2π/3 gives x>2.2. Successively use exp(x0)sin(t)>1 to obtain angle distance <t to odd π, and m(π-t)^2/(2k²)>x1 to improve x>x1. Exact triples (x0,t,x1) are (2.2,.112,4.61), (4.61,.0101,4.935), (4.935,.0073,4.94). Thus x>4.94. Also g(5.1)>1 gives x<X<5.1; m(3π-.0073)^2/(2k²)>5.1 excludes higher odd multiples, so kθ is near π. At x>=4.94, A>139 and g>.909. The cosine identity above gives cos q>.909-(1-.909²)/(278)>cos(.44), so q<.44. The second triangle identity gives sin²(δ/2)=(1-g²)/(4AB)<(1-.909²)/(4*139²)<sin²(.00155), hence δ<.0031. Consequently d(x)<.0031/η+.44. But 761<m/k<762 and this upper bound is strictly below π(m/k-761), the distance to the nearest odd lattice point. Contradiction. Thus strictly stable.
* k=758: 760<m/k<761, odd H=761π is just above center, H-π/η<.1. At x=5, g(5)<.98<1 implies X>5, and cos q<=g(5)<.98<cos(.1), so d(5)>=q>.1. By continuity and strict decrease of d, the phase crossing giving H occurs at x>5. Its θ=(H-q)/m<=H/m, with θ>0. Since m[-log cos(H/m)]<5, this root has Re(w)>1.

This proves assertion 1, including strict stability of the middle member.

## Uniform lower lattice formula

Assume k→∞, m~2k² log k/π² and |Q|<=M fixed. Then η=Θ(1/(k log k)), X=Θ(log k), and η X is smaller than any fixed inverse power of X. Let a nonstrict root be given. The rough angle bound gives x>=4T/9=Ω(X); hence e^-x is smaller than any inverse power of X. The distance-to-odd-π bound implies x>=T-o(X^-N) for each fixed N, while x<=X and T=X+O(X^-2). Thus x=X-O(X^-2). Higher odd phases are impossible as they require x>=9T-o(1)>X. Now g(x)=1-O(X^-2) because g'(x)=O(1) near X. The triangle cosine identity gives q=O(X^-1); the second identity and A B~e^{2X}, η e^X~1/X imply δ=O(η). Therefore d(x)=δ/η+q=O(1) and d(x)>=ρ. For this root |θ|=(π±δ)/k; Taylor yields
```
m[-log cos θ]=T+O(1/k+m/k^4)=T+o(X^-3).
```
To expand x, use g'(y)=g(y)+ηe^{(1+η)y}, and on X-O(X^-2)<=y<=X, g'(y)=1+O(1/X), so
```
1-g(x)^2=2(X-x)(1+O(1/X)).
η²AB=X^-2(1+O(X^-2)+O(ηX)).
2AB(1-cosδ)=AB δ²(1+O(δ²)).
```
The second equation follows from e^X=1/(e^{ηX}-1) and x=X+O(X^-2). Thus
```
X-x=(δ/η)^2/(2X²)+O(X^-3)
    =d(x)^2/(2X²)+O(X^-3).
```
For any nonstrict root this gives X²(x-m[-log cosθ])<=Q-ρ²/2+O(X^-1). If Q<ρ²/2-C/X, there cannot be even a nonstrict root.

For existence, choose nearest odd H so d=ρ<=π; the monotone phase equation above yields a root as d(0)>π eventually. It has δ<=πη and therefore 1-g²<=AB δ²<=O(X^-2) by AB<=e^{(2+η)X}. From g'/g>=1, X-x<=-log g(x)=O(X^-2). All expansions now apply to this constructed root with d(x)=ρ. Its scaled gap equals Q-ρ²/2+O(X^-1), positive when Q>ρ²/2+C/X. This proves assertion 3 uniformly. No claim is made inside the error strip.

## Infinite alternating families

Fix Q0=π²/4, between 0 and π²/2. Define Y_i>0 by
```
Y_i-Q0/Y_i²=(π²/2)(2i+1),  i=0,1,...
```
The left side strictly increases from -∞ to ∞, so Y_i exists and tends to ∞. Take k_i nearest integer to (π²/2)e^{Y_i}; set k=k_i and Y=log(2k/π²)=Y_i+O(1/k). Define
```
m0=(2k²/π²)Y,
m1=(2k²/π²)(Y-Q0/Y²),
m = nearest odd multiple of k to m1.
```
Then |m-m1|<=k, and m~2k² log(k)/π². At m0, W(m0/k)=Y=π²m0/(2k²). At fixed k the derivative in m of W(m/k)-π²m/(2k²) is W/[m(1+W)]-π²/(2k²)=-(π²/(2k²))(1+O(1/Y)) uniformly between m and m0. Since X-W(m/k)=O(ηX) by the endpoint equation, it follows
```
X²(X-T)=Q0+O(1/Y).
```
Also πm/k is an odd multiple of π, and
```
πm/k² = (2/π)(Y-Q0/Y²)+O(1/k)
      = (2i+1)π + O(1/k).
```
Now choose a small absolute a0>0, e.g. a0=1/10, and L=floor(a0 sqrt(k/Y)). At fixed m and for every 0<=j<=L, put k'=k+j and define X', T', Q', ρ' for this gap. Uniformly k'/k→1 and X'~Y. The derivative in k of W(m/k)-π²m/(2k²) is O(Y/k) in this range, so Q'=Q0+o(1): change O(jY³/k)=o(1), plus negligible endpoint corrections. More explicitly X'-W(m/k')=O((k'/m)X') uniformly, and X'/X→1. For the phase,
```
πm/(k+j) = πm/k - j(πm/k²) + j² πm/[k²(k+j)].
```
First term is odd π; second is j odd π up to O(j/k)=o(1); the quadratic remainder is <=(2/π+o(1))a0²<π/8. Thus for all large i, even j gives ρ'<π/8, odd j gives ρ'>7π/8. For even j, (ρ')²/2<π²/128<Q0. For odd j, (ρ')²/2>49π²/128>Q0. The uniform lattice theorem makes every even j unstable and every odd j strictly stable. Each even index is a separate component within the tested interval (distinct components even globally). Since L=Θ(sqrt(k/Y))=Θ(m^{1/4}/(log m)^{3/4}), there are at least floor(L/2)+1 distinct unstable components. Infinitely many m follow from k_i→∞. QED.

## Status

Finite exact counterexample plus analytic unbounded alternation, candidate pending independent review. This does not resolve a new externally posed problem count; it eliminates a natural but false strengthening of the all-pair phase classification. The upper endpoint lattice formula in the preceding manuscript is unaffected. No floating calculation is needed for either theorem. Scoped prior-art check of this specific noninterval statement remains to be done.
