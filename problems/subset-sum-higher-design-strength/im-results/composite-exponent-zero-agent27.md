# Composite complement exponents: uniform size/rank cutoffs and complete finite-exponent exclusion

Agent 27, 2026-12-10. New companion theorem, author-level; independent mathematical review and scoped priority audit pending. No new original-problem count. The preceding A22 two-primary theorem has now received independent Reviews A and B.

## Main results

Let d be an odd prime, H a finite abelian group of composite exponent E, every prime of E at least 5, and gcd(d,E)=1. Put N=|H|, n=dN, M=n/E. Delete (0,0),(1,0) from C_d × H. For any prescribed target (X,0) and 2 <= k <= n-4, complement if needed to assume k <= (n-3)/2. Then:
1. Uniform singleton incidence (even for an empty family) is impossible for k<E. Otherwise it forces k+1=0 mod d and X=(d-1)/2.
2. Uniformity is impossible if M>=2E^2+3. Independently, it is impossible if h=floor(k/E)>=3 and 2^(2h-2)>3h^3 E^3. Thus h<H(E), the first integer h>=3 satisfying this inequality; H(E)=O(log E).
3. There is an explicit O(E log E)-profile finite residual for each fixed E, involving only quadratic integer roots and a prime check. Its completeness is analytic, independent of rank. Exact enumeration of all 2,105 permitted composite E<=10000 gives only three centered maximal-scalar candidates; each fails a second pure-H character equation. Therefore all targets (X,0), all nontrivial sizes, all finite abelian H of these exponents and all permitted d have nonconstant singleton incidence. This includes many mixed squareful and three-or-more-prime exponent families not covered by the two-elementary-primary theorem.

The only inherited substantive lemmas are the prime triangular rigidity and quotient-one obstructions used in [A22](two-primary-zero-complement-agent22.md), exact blob 270d5feeff093a85ae32043db42ec1668d9ed967. Its general centered-rigidity step has been independently reconstructed in [Review B](two-primary-zero-review-agent27.md), with dependencies explicitly pinned. In particular the quotient-one lemma is the exact vector equation exclusion for prime p<d, not merely a corollary concerning a semiprime group. The present general low-quotient, arbitrary-order scalar separation and finite residual are new.

## 1. General low quotients

Use the signed forced-point Fourier vectors V_gamma of the A22 proof. For nontrivial d-frequency the positive forced denominator index i satisfies d not dividing i; roots in the H-dual obey beta^i=gamma. Write k=dK+t. The general averaged-vector lemma of A22 applies to every such H (N>=25, least prime>=5), and for K>=2 implies either t=d-1,X=(d-1)/2 or K=2,t=0. In the centered alternative the extended virtual function is uniform even at both holes and every nontrivial pure-H coefficient vanishes. For k<E the full-order H frequency has no nonzero signed shifts, so all terms at target zero have the same sign; the i=1 term is nonzero on some allowed d-fiber when k>=3. The k=2 matching argument handles that endpoint.

We extend the low-quotient exclusion to arbitrary composite E, without assuming squarefree exponent or elementary primary factors. The H-dual has a direct cyclic factor C_E: choose a maximal cyclic factor in each primary part and take their product. Let delta be a generator in that factor and trivial on all remaining factors. For i coprime to d, let g=gcd(i,E), and W_g(y) be the raw interval vector summed over all i<=k with this gcd. At K<=2 no nontrivial H-order layer has a signed shift, since every such order is >=5 and k<3d. For each proper divisor a|E, the roots of beta^i=delta^a exist exactly when g|a, and their number is |H[g]|. This follows by solving the equation in the distinguished cyclic factor and then taking the kernel on all other factors. Consequently

V_{delta^a} = sum_{g|a} |H[g]| W_g.

Uniformity makes these vectors agree modulo constant vectors. Taking a=1 and inducting over the proper divisors a>1 forces every W_g, 1<g<E, constant. For the zero H-frequency the order-d signed-shift correction is the only one, so

V_0 = sum_{g|E}|H[g]| W_g + L_d - W_all.

Thus N W_E equals -(L_d-W_all) modulo constants. For any prime p|E, the inclusive p-multiple vector W is equal modulo constants to W_E. In terms of the complementary triangles P,Q of A22, the signed order-d correction is 0 for K=0, -N P for K=1, and -N(2P-Q)+C(N,2)P for K=2. Hence W=0, W=P, W=((5-N)/2)P-Q respectively, modulo constants.

For K=0, summing over y mod d yields 2(k+1)=p(l+1) mod d with l=floor(k/p) in [1,d-1]. The positive difference is <2d, hence equals d; writing k=pl+r forces r=p-1 and d=p(l+1), impossible. For K=1, k>=E>=5p and k<2d imply p<d; the A109/A67 quotient-one theorem excludes precisely W=P modulo constants. For K=2,t=0, again p<d, and summing W=-Q gives (l+1)(2-pl)=0 mod d. Since l+1<d, pl=d+2, contradicting remainder d-2>=p. Thus only the centered alternative remains. These arguments reuse the pinned A81/A109/A67/Director inputs of Review B.

## 2. Arbitrary-order pure-H scalar equations

In the centered case a nontrivial d-character in a pure-H coefficient requires d|i and its h interval length k-i-df*j+1 is divisible by d; summing its phase gives zero. Only trivial d-characters remain. For any divisor f>1 of E and symmetric nonempty S subset {1,...,f-1}, define

F(f,S)=sum_{s in S} (-1)^q [r C(m-2,q)-f C(m-3,q-1)],
m=n/f, q=floor((k-s)/f), r=k-s-fq+1.

Indeed for i=s+f t, the inner interval sum at signed shift j is (q-j+1)r+f(q-j)(q-j+1)/2. Its generating series in q-j is r/(1-z)^2+f z/(1-z)^3; multiply by (1-z)^m to obtain the displayed scalar.

Fix a nontrivial frequency gamma of order e|E. Roots of order f occur only for e|f|E with gcd(i,f)=f/e. Within this gcd class the number c_{f,gamma} of order-f roots is constant: unit powering permutes the order-f characters and the units mod f map onto those mod e. The coefficient therefore vanishes exactly as

0 = sum_{e|f|E} c_{f,gamma} F(f,S_{f,e}),
S_{f,e}={1<=s<f: gcd(s,f)=f/e}.

These c are nonnegative integers; sum_f c_{f,gamma}<=N by bounding each by the number of characters of order f. For gamma=delta^(E/e), the maximal coefficient c_{E,gamma}>=1, since beta=delta is a root at i=E/e. No cyclic or elementary assumption on the other direct factors is needed.

Write l=floor(k/f), u=(k mod f)+1, V=C(m-3,l-1)>0 (k>=E, reduced). Splitting the residue sum below/above u gives

(-1)^l F(f,S)/V = (m-2)[a/l+b/(m-l-1)]-f|S|,
a=sum_{s in S}(u-s)_+, b=sum_{s in S}(s-u)_+,
b-a=|S|(f/2-u).

For the last identity pair s with f-s. The numerator after multiplication by l(m-l-1) is an integer. It follows that if F is nonzero then |F|>=4V/m^2; also |F|<=f|S| C(m-2,l)<=f^2 C(m-2,l), directly from the individual two-term signed-prefix differences (each nonnegative term is <=f C(m-2,l)).

## 3. Uniform domination of distinct scalar orders

For f1<f2 divisors of E write a=E/f1, b=E/f2, D=a-b>=2 (odd divisors imply even difference), x=k/E, l1=floor(ax), l2=floor(bx). Upper indices split as
Ma-3=(Mb-2)+(MD-1).
Vandermonde retains C(Mb-2,l2) C(MD-1,r), r=l1-l2-1. Thus for any nonzero F1 and nonzero F2 the ratio of their magnitudes divided by N is at least

4d b^2 C(MD-1,r)/(M^3 E^3 a^2).

All binomial indices used below are valid: floor(ax)-floor(bx) lies between floor(Dx) and ceil(Dx), and x<M/2; D is even, so ceil(Dx)<=MD/2. For h=floor(x)>=3, r>=Dh-1>=2h-1 and its complement MD-1-r>=MD/2>=2h-1.

### High-rank cutoff

With x>=3, min(r,MD-1-r)>=5, so C(MD-1,r)>=C(MD-1,5)>=(MD/2)^5/120 (MD>=10). Using a/b<=D+1 and D^5/(D+1)^2>=32/9, the magnitude ratio |F1|/|F2| is at least M^3/(270 E^2). This exceeds N<=ME/3 whenever M^2>90 E^3, in particular M>=2E^2+3 for E>=25. If h=1 or 2 instead, use the maximal unit scalar (gamma of full order). For u>=2 its lower hinge a>=1 from residue 1, so (M-2)a/h>= (2E^2+1)/2>E^2>=E phi(E) and its normalized scalar is positive. For u=1, the normalized mean is strictly negative since b/|S|=E/2-1 and (M-2)/(M-h-1)<2. Therefore no high-rank exception at small h.

### High-size cutoff, independent of rank

Put j=2h-1. The elementary product inequality C(A,j)>= (A/j)^j for A>=j gives
C(MD-1,r)>=C(MD-1,j)>=(MD/(2h))^(2h-1).
Here M>=2h+1; the last inequality follows from MD>=2h. Since a/b<=1+D and D>=2,
D^(2h-1)/(D+1)^2 >= 2^(2h-1)/9.
Substituting in the ratio divided by N and using d>=3 gives

|F1|/(N|F2|) >= (4/3)(M/h)^(2h-1)/(M^3 E^3)
               >= 2^(2h-2)/(3 h^3 E^3).

The last step uses M>=2h and 2h-4>0. Thus the claimed high-size inequality makes every nonzero smaller-order scalar dominate N times every larger-order scalar. The left/right ratio in the condition strictly increases with h>=3, since 4 h^3>(h+1)^3. It eventually exceeds 1, with H(E)=O(log E).

### Contradiction once either margin applies

For each gamma, take the smallest-order nonzero scalar with positive coefficient c. The sum of the magnitudes of all other terms is less than its magnitude, since sum c<=N. Thus every scalar with positive coefficient must vanish. Taking gamma=delta^(E/e) for every e>1 forces all gcd-class scalars F(E,S_{E,e})=0. These classes partition 1..E-1; summing gives the full-grid scalar zero, and summing over those classes whose gcd is divisible by any fixed proper divisor q>1 of E gives the q-multiple-grid scalar zero.

For the maximal scalar u=1 is strictly negative as above; at u=E-1 its vanishing would require (M-2)(E-2)=2Eh, impossible by parity; at u=E it requires M-2=2h, also impossible. So 2<=u<=E-2. Two symmetric zero scalar sets must have the same mean lower hinge a/|S|. But full grid and q-multiple grid have strictly different means. Write E=pq with p,q>=5 (not necessarily prime). By symmetry take u<=E/2, u=qb+c, 0<=c<q. The difference, multiplied by 2(p-1)(E-1), is
(p-1)c(c-1)+(q-1)b[q(p-b)-2c]>0.
For b=0 we have c>=2; otherwise 1<=b<=p-2 and the second term is positive. Reflection u↦E-u preserves the mean difference. This contradiction proves both cutoffs.

## 4. Extra arithmetic screen and exact finite residual

For maximal order the unit scalar must vanish regardless of domination. Put phi=phi(E), a=sum_{1<=s<u,gcd(s,E)=1}(u-s), h=floor(k/E), u=1+k mod E. The scalar equation is precisely

2a(M-1)(M-2)=phi h[(E+2u)M-4u-2Eh].

As a check/optional stronger screen, let D_E(u)=2E a-phi u^2 and w=Eh+u=k+1. Multiplying the displayed equation by E and expanding gives
0=D_E(u)(M-1)(M-2)+phi[u^2 M^2+M(Eu-u^2-(E+2u)w)+2w^2].
Because d|M,w and d is odd, d|D_E(u). If D_E(u)=0, divide the bracket equation by d and reduce mod d (M=dL, w=dj, gcd(d,L)=1) to obtain d|u(E-u). Also if a prime p divides L, then the full p-primary factor of E divides u: cancel gcd(E,u)^2 in the continuous (D=0) equation; if p still divides the reduced E, reduction mod p gives 2u_reduced^2=0, impossible. These screens are not needed for the final C++ enumeration.

Inclusion-exclusion gives D_E(u)=E sum_{c|rad(E)} mu(c) r_c(c-r_c)/c with r_c=u mod c, because the unrestricted triangular sum over multiples c equals u^2/(2c)-u/2+r_c(c-r_c)/(2c). Thus D_E(u)=(E/R)D_R(u mod R), R=rad(E), and |D_R|<=R product_{p|R}(p+1)/4. In particular every potential deletion prime is bounded by max(E-1,R product(p+1)/4), independently of rank.

For the actual finite reduction use h=1,...,H(E)-1, u=2,...,E-2. The maximal scalar equation is quadratic in M:

2a M^2 - [6a+phi h(E+2u)] M + [4a+4phi h u+2phi E h^2] = 0.

Its leading coefficient is positive (residue 1). Compute both exact integer roots using the discriminant. Keep odd M>=3, M<=2E^2+1, 2(Eh+u-1)<=EM-3. Strip from M every prime dividing E; the remainder must be exactly one odd prime d not dividing E (since M=d|H|/E). Keep d|(Eh+u). This is necessary for every possible H, including nonhomocyclic primary groups. No enumeration of group types is needed until a candidate survives; O(E log E) quadratic profiles suffice for each fixed E. The finite theorem below is not an asymptotic inference from samples.

## 5. Exact computation: all composite E<=10000

The standalone [C++](../sims/composite_zero27_size.cpp) enumerates every permitted exponent 25<=E<=10000, not just squarefree E. It uses signed 128-bit exact coefficients (cap E<=1e6, h<=63); a floating square-root estimate is adjusted by exact integer comparisons, and only exact square discriminants/integer roots are accepted. The square-residue mask is exactly the set of squares modulo 64. There are 2,105 exponents, H(E) from 15 to 30, and totals:
- 298,281,714 (E,h,u) profiles;
- 10,922,256 square discriminants;
- 10,938,854 positive integer roots;
- 14,549 reduced odd M roots within rank cutoff;
- 4,275 after the exact group-order/prime screen;
- 3 after centered d divisibility.

The residual rows (E,M,d,h,u,k) are (65,17,17,4,46,305), (533,91,7,1,62,594), (3971,363,3,24,1254,96557). In each choose a prime p of exponent one in E and gamma of maximal order E/p, trivial on the p-primary factor. The pure-H coefficient is
F(E/p,units)+(N_p-1)F(E,{s:gcd(s,E)=p}),
where N_p is the p-primary order determined by n/d. This formula follows from the same exact root equation; no other root orders possible. The three (p,N_p) are (5,5),(13,169),(11,1331). The coefficient residues mod 1000000007 are respectively 792168363, 588732043, 908282870, all nonzero. These three exact residues are independently checked in Lean 4.36.0-rc2, axiom-free, with actual gcd-class hinge sums and integer binomial recurrence. The other nine scalar algebra/bound declarations also pass using standard axioms only, no sorryAx. The whole analytic theorem and C++ enumeration are not end-to-end Lean formalized.

For independent replay:
g++ -O3 -std=c++17 sims/composite_zero27_size.cpp -o /tmp/composite_zero27_size
/tmp/composite_zero27_size --range 25 10000
lean sims/CompositeZero27.lean

Conclusion: no uniform singleton incidence in the stated all-rank/all-size class for any permitted composite E<=10000. The general E>10000 residual and the prime-exponent / least-prime-3 / nonzero complement-target problems remain separate; no claim that the full original open problem is solved.
