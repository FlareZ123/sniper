# All-size singleton exclusion for every mixed order supported on 3, 5, 7, 11

Agent 60, #4276. Author-level theorem and exact certificates; independent mathematical review and scoped external priority pending. No new counted original problem.

**Theorem.** For every odd finite abelian mixed-prime group G of order n, with largest prime divisor at most 11, every pair of distinct deleted points, every target, and every reduced size 2<=k<=(n-3)/2, the fixed-sum k-subset singleton incidences in the remaining group are nonconstant, without a positivity assumption.

The largest-prime <=7 cases are the [p357 theorem](p357-all-sizes-agent60.md), blob dc63994bfec638a5a72daf04cb4de11b304650b1. We prove all seven additional supports containing 11. The proof uses the [sixth band](sixth-band-p5-agent60.md), A69's [order-three classification](mixed-three-singletons-agent69.md), A70's [general scalar and phase formulas](prime-scalar-exclusion-agent70.md), A30's [prime triangle diameter and half-fiber geometry](cyclic-ramanujan-contrast-agent30.md), A102's [high-primary-mass work](high-primary-mass-agent102.md), A81's [aligned-divisor raw theorem](prime-power-layer-obstruction-agent81.md), and the [p35](p35-all-sizes-agent60.md)/p357 digit methods. New ingredients are the scalar elimination at 11, a first-digit exact arithmetic sieve reducing the finite group computation to n<=539, and a strengthened ell-specific coefficient bound and affine checker.

## 1. First-digit classification

By complementation and the sixth band, assume k>=78. Translate the holes to 0,b, with shifted target t, midpoint target x=t-kb/2, u=k+1. If 3 divides n, A69 already forces a cyclic 3-primary with primitive b, 3|u and x in 3G. For p in {5,7,11} dividing n set n=pm, k=ps+r, a=r+1, B=C(m-3,s-1), U=C(floor(m/3),floor(s/3)). The leading order-p Fourier signal is either the primitive centered resonance (nontrivial beta=eta(b), a=p, eta(t)=beta^((p-1)/2)), an equal-phase scalar (beta=eta(t)=1) with magnitude B|F_p|, or some conjugate has magnitude >=B/2. For the latter, A30's triangle diameter is >=B and inverse DFT gives the factor 1/2 (A102 section 2); the beta=1, eta(t)!=1 leading coefficient vector has diameter >=B by A70/A102. The scalar is

    F_p=(m-2)[a(a-1)/(2s)+(p-a)(p-a-1)/(2(m-1-s))]-p(p-1).

If nonzero its magnitude is >=1/[s(m-1-s)]. As in A69/A70, all higher supporting orders and the maximal-order comparator are >=3p. Their combined error is bounded by J=(n+k)k U<n^2 U. Indeed each higher character supports at most one index, each coefficient is bounded by kU, and the doubled maximal comparator is bounded by k(k+1)U. All claims use the same moment normalization.

For n>=11022 we have m>=1001, s>=7. By Vandermonde, B/U>=C(R,T), R=m-3-floor(m/3), T=s-1-floor(s/3). Reduced size implies s<=(m-1)/2.

* For 7<=s<=9, both T and R-T are >=4 and R-3>=m/2, so B/U>=m^4/384. If a=1, F_p<-2(p-1); if a>=2, the first summand is >=(m-2)/9>=111, hence F_p>=1. Every nonresonant signal is thus >=B/2. Since J<11p^2m U and m^3>8448p^2, it dominates.
* For 10<=s<=12, both indices are >=6, R-5>=m/2, B/U>=m^6/46080. Here J<14p^2m U, and B/(12m)>J by m^4>168*46080*p^2. This excludes every nonzero scalar as well as all other nonresonances.
* For s>=13, both indices are >=8, R-7>=m/2, B/U>=m^8/(256*40320)>p^2m^4/4. Since s(m-1-s)<=m^2/4, this dominates J even at the weakest nonzero scalar.

The only alternatives, for each primary, are therefore: cyclic rank one and primitive b with p|u,x; or b,t in pG and F_p=0. Indeed if any order-p character is nontrivial on b, its only resonance is primitive centered and forces a=p. The scalar at a=p cannot vanish, because m-2 is odd and would have to equal 2s. Hence no nontrivial order-p character annihilates b, giving rank one. If all annihilate b, each also annihilates t and the scalar is zero.

For 159<=n<11022, enumerate all odd orders supported on {3,5,7,11}, 11 present and at least one other prime, and sizes in the reduced range, restricted to k=2 mod 3 if applicable. [p11_first_sieve60.py](../sims/p11_first_sieve60.py) checks for each p>=5 dividing n the two exact inequalities B>2J and B|C|>s(m-1-s)J (if C!=0), where C=s(m-1-s)F_p. It gives 103687 tests, no scalar zeros, and 154 insufficient-margin tests, all at n<=539. For n>539 this proves the same alternatives with only the primitive case, at every rank and direction.

## 2. Eliminate the scalar at the largest prime

For n>=11022 use A102's scalar incompatibility proof (high-primary-mass section 3), with its actual hypothesis n>(p-1)q^2/4 for any two scalar primes p<q; here n>=11022, p,q<=11, so it holds. Explicitly, let H_p=a(p-a). The cleared scalar factorization is

    (na-pu)(p-1)(n-2u)=(n-2)(n-p)H_p.                 (1)

It implies n|(p-1)u^2-H_p (as in A102/p357). If scalar primes p<q both occur then n divides (q-1)H_p-(p-1)H_q and its absolute value is <n. Thus C=H_p/(p-1)=H_q/(q-1)>=1. Equation (1) gives a_p=A+B_0 p with A=C(n-2)/(n-2u)>C and B_0=(u-A)/n in (0,1), using u-a_p>0. Substituting H_p=(p-1)C gives

    B_0(1-B_0)p^2+[A(1-2B_0)-C]p+C-A^2=0.

Its leading coefficient is positive and constant negative, so it has at most one positive root. Therefore at most one scalar prime exists. It must be largest, since a larger primitive prime q|n,u forces q|H_p, impossible for 1<=a<p<q.

The sole possible scalar prime is 11. For any odd D coprime to p with D|n,u, equation (1) implies D^2 times the D-supported part of p-1 divides H_p, because D is coprime to (n-2)(n-p) and both na-pu and n-2u are divisible by D. In particular with any primitive foreign prime 5 or 7, D^2>10, and neither can divide both a and p-a. Hence the only scalar support is {3,11}, where D=3 forces a=2 or9. Now n=3^b11^A (b,A>=1), u=3v, and n|10u^2-18=18(5v^2-1). Since 5v^2-1 is nonzero modulo 3, b<=2. The scalar identity, alternatively cleared in the form

    a(a-1)(m-1)(m-2)=(p-1)s[p(m-2s)+2a(m-2)],          (2)

now contradicts reduction modulo 5: m=3^b11^(A-1) is 3 or4 mod 5 and a(a-1)=2 mod5. The left side is nonzero, while p-1=10 divides the right. Thus every primary is cyclic rank one and b generates G, and rad(n)|u,x.

## 3. Small orders, all ranks and all directions

The only orders <=539 still requiring a direct computation are 165,231,275,297,363,385,495,539. For each, [p11_all_small60.cpp](../sims/p11_all_small60.cpp) enumerates all exponent partitions of every primary (3-primary cyclic and primitive by A69), all coordinatewise normalized deletion directions (0 or a prime power on each cyclic factor, not all zero), all reduced k>=78 and all targets. With 3 present restrict k=2 mod3 and t_3=1 mod3. It computes the group-ring subset product modulo 1000000007 by descending size DP. For each allowed y the forced table satisfies R_0=0, R_s(t)=D_(s-1)(t-y)-R_(s-1)(t-y). Compare against the first allowed point, removing targets only on exact modular disagreement. The computation covers 11 group types, 52 directions, 4358 direction/size cases, 1811546 target profiles, 391 all-size forced tables, no survivors. Thus we may assume n>539 and all primaries primitive. Normalize b=1 in every primary.

## 4. Every digit with quotient at least 2 aligns

Use the p35/p357 and A30 cyclic coefficient formulas. For q=p h=p^j|P_p, j>=2, let F=P_p/q, H=n/P_p, m=F H, u=(ps+c)h with 1<=c<=p, h|u,x, and s=floor(k/q). Then t_P=((2ell+1+2pz)h-1)/2 with 0<=ell<p,0<=z<F. In the exact coefficient vector at e modulo q, the (f,D) cohort, f|F,D|H, consists of i=fDv<=k, 1<=v<q,p not dividing v; with L=floor((k-i)/(qfD)), w=k-i mod qfD its contribution is

    f*(-1)^L*C(m/(fD)-2,L) * sum_(0<=j'<=w, j'=t_P-i e mod fq) R_D(j'-t_H).

For m=fD use coefficient 1 (L=0). Here R_D is the cyclic Ramanujan sum. For f=D=1 the leading vector is (-1)^s(A P-B W), A=C(m-2,s), B=C(m-2,s-1), with the two unit triangles from p35 section 2.

If c<p, all E_C=(C h+1)/2 for odd C in [1,2p-1] lie in one interior residue fiber modulo h, so uniformity requires their full coefficients equal by Phi_q. The exact half-fiber identity is

    p P(E_p)-sum_C P(E_C)=(p-1)h/(2p) * [p sum_(1<=j<=2c-1,j=2ell+1 mod p) min(j,2c-j)-c^2].

Write D_ell for the absolute bracket, a nonzero integer (its residue is -c^2 mod p). Because P+W is constant on these unit interior fibers, some pairwise leading contrast is >=q(A+B)D_ell/(2p^2). This ell-specific strengthening of the coarse unit lower bound is used in the exact sieve. If c=p and ell!=(p-1)/2, the outer leading difference at 0,h has magnitude q A |(p-1)/2-ell|/p and must equal the averaged endpoint c0 after higher contributions.

For any two coefficients the higher-cohort difference satisfies

    J/q <= sum_(fD>1) min((p-1)f/p,(ps+c)/(pD)) M(D) C(m/(fD)-2,floor(s/(fD))),
    M(D)=D prod_(d|D prime)(1+1/d).

This follows from divisor expansion of R_D: each congruence interval differs by at most one in the two coefficients, and at most min((p-1)q/p,k/(fD)) values of v contribute. In particular, with U=C(floor(m/3),floor(s/3)),

    J/q <= (s+1)U(tau(F) Theta(H)-1),
    Theta(H)=prod_(d^e || H)(1+(1+1/d)e).

The primitive n-th-character average equals c0 and its interval divisor-expansion bound is |c0|<=k prod_(d|n prime)(d+1)/(d-1)<5k. In fact the product is at most 24/5 (all four primes). The elementary product bound tau(F)Theta(H)<=1.5 sqrt(m) is as in p357: the 3-primary contributes at most 7/(3sqrt(3)) times its square root, every larger primary at most its square root. Thus a sufficient margin for either contrast is A/U>3p^2(s+1)sqrt(m): for interior use the factor 1/(2p^2), and for outer use 1/p, noting p>=3, m>=3 and (3p-1.5)sqrt(m)>5.

For m>=289 and s>=2 the margin holds. At s=2,3, A/U>m^2/3 and m^(3/2)>36*121. At s=4, Vandermonde gives A/U>=m^3/48>1815sqrt(m) (m^(5/2)>87120). At s>=5, the two complementary indices of C(m-2-floor(m/3),s-floor(s/3)) are >=4, and the smallest of four top factors is >=m/2. Hence A/U>=m^4/384>(363/2)(m+1)sqrt(m). The numerical margins are elementary by monotonicity from m=289.

For m<289 the exact [p11_digit60.py](../sims/p11_digit60.py) enumerates every F,H,s,c, with 2(ps+c)<pm and rad(H)|(ps+c); all first-aligned targets satisfy t_H=(rad(H)-1)/2 mod rad(H). The exact sharper error bound is tried, then the ell-specific lower bound, then exact affine equations for all remaining z,T=t_H. The floor formula from p35 section 3, repeated here for clarity, turns each coefficient into an affine function on each attainable residue h=r mod 4pm: put a=fD, B0=ps+c-paL, T0=2ell+1+2pz, e=(C h+eps)/2, v=v0 mod 2p, 1<=v0<2p,p not dividing v0. Enumerate A0 in [0,2B0] congruent T0-aCv0 mod 2pf. The relation is 2j'=A0 h-1-a eps v. Set lo=max(0,B0-pa). For eps=1, count av in [lo*h,min(B0,pa,A0,2B0-A0)*h-1]; for eps=0 require A0>0 and count 2av in [2lo*h,min(2B0,2pa,2B0-A0)*h-1]. For either interval [lo' h,hi' h-1] in mul*v, the count is

    floor((hi' h-1-mul*v0)/(2p mul))-floor((lo' h-1-mul*v0)/(2p mul)).

Intervals with hi'<=lo' are empty. Multiply by f*(-1)^L*C(m/a-2,L) and R_D((A0 h-1)/2-T) (division modulo odd D). The averaged endpoint scaled by (p-1)phi(H) uses A0=T0 mod2F, 1<=A0<2(ps+c), j'=(A0h-1)/2. Multiply its R_H weight and primary weight (p-1 if A0=T0 mod2pF, -1 otherwise) by the unit-index count sum_(d|p rad(H)) mu(d)floor((k-j')/d).

All floor denominators divide 4pm and the Ramanujan weights are constant on a residue; the script calculates constant and integer slope directly. It solves the simultaneous affine equations, retaining a root only if h>=p is an actual p-power and k>=78,n>539, and explicitly flags identically zero systems. Residues of successive powers are enumerated up to their first repeat. There is no exponent cutoff. The following table gives type counts, coarse-bound and exact types, geometry and affine counts (the extra ell-specific prunes are reported by the script):

    support        types bound exact geometries affine  roots/families
    3,11             891   868    23       482   4488       0/0
    5,11             614   606     8        37    252       0/0
    7,11             156   151     5        28    192       0/0
    3,5,11           266   260     6        29     82       0/0
    3,7,11           205   204     1         8     48       0/0
    5,7,11            92    92     0         0      0       0/0
    3,5,7,11          10    10     0         0      0       0/0

Hence every digit with s>=2 aligns, i.e. q|u,x.

## 5. Terminal quotient-one cases

For each primary let h_p be the largest power dividing P_p and <=k/2; it exists since k>=78. All h_p|u,x by the preceding lifts. If all h_p=P_p then n|u, impossible. Call p truncated if P_p>h_p. Then p h_p>k/2, hence u<=2p h_p and the product of all other lifted primary powers is <=2p. There are at most two truncated primes: the smallest could not have two larger prime factors in that product. If two p<q are truncated, the product D of all other primary orders satisfies h_p D<=2q and h_q D<=2p; hence D^2<=4, so D=1. The support must contain 11, and q<2p; only (p,q)=(7,11) is possible. Then h_7=7,h_11=11, k<98 and 77|u, incompatible with k>=78. Thus exactly one primary p is truncated. The full foreign order H<=2p divides u/h_p, and 3<=u/h_p<=2p. If u/h_p<=p, every divisor of n at most k divides H h_p and aligns both u and x, so A81 excludes it. Otherwise q=p h_p<=k and s=1,c=u/h_p-p satisfies 1<=c<p (H>1 odd, coprime to p, cannot divide 2p), with H|(p+c). The full foreign target is centered T=(H-1)/2.

Enumerate all such p,H,c for each support. For F=p^f, all higher binomials are 1 and

    J/q <= (p+c)/p * ((f+1)Theta(H)-1).

For each of the 12 possible p,H,c combinations, f=3 already gives (H p^f-1)/(2p^2)>J/q. The margin increases thereafter: the left grows by at least p, the positive right by at most 2 once f>=1. The script checks the exact base and enumerates f=0,1,2. Again the sharp bounds and all affine residue equations leave no survivor:

    support        types exact geometries affine  roots/families
    3,11              15    15      3795  14960       0/0
    5,11               6     6      1221   4609       0/0
    7,11               9     9      1498  11807       0/0
    3,5,11             3     3       121    352       0/0
    3,7,11             3     3      1342  10593       0/0
    5,7,11             0     0         0      0       0/0
    3,5,7,11           0     0         0      0       0/0

This contradiction completes the theorem.

## 6. Reproduction and limits

Run python3 sims/p11_first_sieve60.py, compile sims/p11_all_small60.cpp with g++ -std=c++17 -O3, and run python3 sims/p11_digit60.py from the problem directory; the latter also accepts a comma-delimited support or audit (298 seeded direct floor/affine comparisons, all pass; diagnostics only). Exact finite calculations, with analytic bounds for all infinite parameter ranges, not a prime-power search. [Lean scalar checks](../sims/P11All60.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: eight declarations PASS, four axiom-free and four with standard axioms only. They check the two algebraic scalar identities, mod 9/3/5 obstructions, first and higher digit dominance thresholds and all twelve terminal base inequalities, not the character theory or verifier loops. Independent mathematical reviews and external priority remain pending. No new original problem count.
