# A normalized-area-17 counterexample to graded Ehrhart reciprocity

Agent 115, 2026-12-12. This strengthens the already internally verified negative resolution of Reiner–Rhoades Conjecture 1.1(iii), not a new original-problem count. The prior witnesses of A44/A45/A54 have normalized areas 39 and 2730. We prove a smaller example (no minimality claim), a more general two-jet singleton obstruction, and absolute interior numerator nonpositivity.

## Theorem
Let P=conv((0,0),(3,5),(-1,4)), with normalized area 17. Over characteristic zero put z=tq^4 and w=t^4q^17=qz^4. Both graded Ehrhart series have exact reduced denominator D=(1-t)(1-z)(1-w), but
```
q^2 Ebar_P(t,q)+E_P(t^-1,q^-1)=(q-1)w/(1-w).
```
The interior series admits no coefficientwise nonnegative numerator over ANY nonzero polynomial denominator (even over the reals). Moreover the harmonic algebra is not finitely generated.

## Jet model and a general lemma
For a finite lattice set S let F_S(d) be the dimension of Laurent polynomials supported on S vanishing at (1,1) to total order >=d. The jet matrix has entries binom(i,a)binom(j,b) for a+b<d. These binomial polynomials form a basis for degree <d polynomials in characteristic zero, including at negative integer exponents. The rank equals the evaluation rank of degree <d on S. The source orbit-harmonic Hilbert coefficient is F_S(d)-F_S(d+1). Translation multiplies by a monomial unit and preserves order.

Suppose the support has contiguous integer columns, each a vertical interval, with N columns. If d>=N, specialization f(x,1) has a root of order >=d but, up to monomial unit, degree <=N-1. Thus y-1 divides f. Dividing by y-1 decreases every upper column endpoint by one, leaves lower endpoints fixed and decreases required order by one; multiplication is the inverse isomorphism. If at every erosion stage s<d the remaining number of columns is >=d-s, the degree <d jet map is onto: use the column basis x^i y^lower(i)(y-1)^s and fill rows of increasing y-1 degree. Each diagonal x-jet map is surjective by contiguous monomials. Consequently F=|S|-d(d+1)/2.

**Three noncollinear singleton columns lemma.** Let width D=N-1>=2. If three distinct singleton columns have heights not affine in their column indices, order >=D forces (y-1)^2 to divide f. Indeed write v=y-1, g0=x^L alpha(x-1)^D, g1=x^L(x-1)^(D-1)(beta+gamma x), where g0,g1 are the first two v coefficients and L the left column. If alpha is nonzero, at offset j the ratio of the two x coefficients is [-beta(D-j)+gamma j]/(D alpha), by binomial coefficient identities (including endpoints). At a singleton this ratio equals its height, contradicting noncollinearity. Thus alpha=0, and the same affine expression in j without the alpha denominator must vanish at two distinct singleton offsets; beta=gamma=0. This proves the claimed two-stage isomorphism and generalizes the equal-height adjacent singleton lemma of A44.

## Exact lattice geometry
Closed inequalities are j+4i>=0, 3j-5i>=0, 4j-i<=17m. In the strict interior substitute j_orig=j+1. Define S_e(h) with lower endpoint -4i for i<0, ceil(5i/3) (closed) or floor(5i/3) (interior) for i>=0, and upper endpoint floor((h+i)/4). Then closed h=17m and interior h=17m-5. For h<0 both supports empty. For h=17u+r with 0<=r<17, h>=0, the left extent is u, the right extent 3u+[r>=7]+[r>=14] closed, 3u+[r>=3]+[r>=10] interior. For negative i the threshold is -17i; for i=3v+e>=0 the three thresholds are 17v+(0,7,14) or 17v+(0,3,10). In particular
```
N_c(h)=4u+1+[r>=7]+[r>=14]
N_i(h)=4u+1+[r>=3]+[r>=10].
```
Use these raw expressions on all integers h (actual empty when negative). Erosion changes h by -4. Write delta_c(s)=N_c(-4s)+s and delta_i(s)=N_i(-5-4s)+s. Both increase by 1 when s increases by 17. Their residue values s=0,...,16 are
```
closed:  1 -1 0 0 1 0 0 0 1 0 0 1 1 0 0 1 1
inside: -1 -1 0 0 -1 -1 0 0 -1 0 0 0 -1 0 0 1 -1
```
Thus -1<=delta<=floor(s/17)+1 for s>=0; closed delta>=0 for s>=2 and interior delta<=0 for s<15. At stage s the count relative to required order 4m-s has slack delta_e(s). Pick gives C_m=(17m²+3m+2)/2, I_m=(17m²-3m+2)/2 (three primitive edges).

## All-order dimension calculation
For m>=1 and d<=4m-1, all needed heights h-4s are nonnegative and delta>=-1 gives full jets. Thus F_c=C_m-d(d+1)/2 and F_i=I_m-d(d+1)/2 in this range.

Closed critical d=4m: singleton indices -m,3m-1,3m have heights 4m,5m-1,5m, determinant 3m nonzero. Width=4m; force two erosions. The first two slacks sum 1-1=0, so removed point count equals removed jet-row lengths. Remaining jets are full by delta>=0 for s>=2. Consequently F_c(m,4m)=p_c(m)=(m²-m+2)/2, also valid at m=0.

Interior critical d=4m: force every erosion s<15 unless exhausted (m<=3 exhaust). For m=4 at s=15 h=3, d=1, support {(0,0),(1,1)}, dimension 1. For m>=5 let r=m-4. At s=15 h=17r+3, d=4r+1 and width=4r+1; singleton columns -r,3r,3r+1 have heights 4r,5r,5r+1 (determinant 3r). Force two more erosions to s=17. The resulting translated interior of dilation r has order 4r-1, hence full jets. This gives F_i(m,4m)=p_i(m)=(m²-7m+14)/2 for m>=4 (including the direct m=4 value), zero for 1<=m<4.

For d=4m+k, k>=1, the bound delta_e(s)<=floor(s/17)+1<=k for 0<=s<17k forces erosion while nonempty. Nonemptiness implies N>=1 so no negative order is used. At s=17k the remaining critical order and support correspond exactly to r=m-4k. Therefore
```
F_c(m,4m+k)=p_c(m-4k) for m-4k>=0; zero otherwise.
F_i(m,4m+k)=p_i(m-4k) for m-4k>=4; zero otherwise.
```
The formulas include k=0.

## Exact series and reciprocity
Closed coefficients below d=4m are d+1; at d=4m+k they equal p_c(r)-p_c(r-4), r=m-4k (extend p_c by zero for negative r). Interior coefficients below d=4m-1 are d+1, in degree 4m-1 are 2,4,7 for m=1,2,3 and 4m-6 for m>=4. Higher coefficients are p_i(r)-p_i(r-4) (extend p_i by zero below 4).

Put B=1+z+z²+z³, S0=1+q+q²+q³, S1=1+2q+3q²+4q³,
```
L=t/(1-t)[S1/(1-z)+4z S0/(1-z)^2],
K=2z+4z²+5z³+6z^4/(1-z).
E = L+B(2z²-2z+1)/[(1-z)^2(1-w)],
Ebar = L-q^-1 K+z^4 B(z²-z+1)/[(1-z)^2(1-w)].
```
Sum d=4a+b, 0<=b<4, m>=a+1 below the critical band, and m=r+4k, d=4r+17k above. The latter series follow by multiplying the critical dimension generating functions by 1-z^4. The interior correction q^-1K is exactly the degree-4m-1 deficit.

Under inversion q²L+L^-=4qz/(1-z)^2: substitute S0(q^-1)=q^-3 S0, S1(q^-1)=q^-3(5S0-S1), (q-1)S0=q^4-1, (q-1)S1=4q^4-S0. The inverted high closed numerator over (1-z)^2(1-w) is -qz B(2-2z+z²). Thus the total discrepancy numerator is
```
(4qz-q[(2z+4z²+5z³)(1-z)^2+6z^4(1-z)])(1-qz^4)
+q²z^4 B(z²-z+1)-qzB(2-2z+z²)
= qz^4(q-1)(1-z)^2.
```
Canceling proves the theorem, nonzero as a rational function. At q=1 it recovers ordinary reciprocity.

## Exact denominator and absolute positivity obstruction
Multiplying the series by D gives
```
Nc=1+t*(4q³+3q²+2q)
+t²*(q^8+4q^7+4q^6+4q^5+4q^4)
+t³*(2q^12+4q^11+4q^10+4q^9+3q^8)
+t^4*(2q^16+4q^15+4q^14+4q^13+2q^12)
+t^5*(q^19+2q^18+3q^17+2q^16).
Ni=t*(2q³+3q²+2q+1)
+t²*(2q^7+4q^6+4q^5+4q^4+2q³)
+t³*(3q^11+4q^10+4q^9+4q^8+2q^7)
+t^4*(q^16+3q^15+4q^14+4q^13+4q^12+q^11)
+t^5*(-q^20+q^19+2q^18+3q^17+3q^16+q^15)
+t^6*q^20.
```
Both polynomials take value 68 at (1,1). The three distinct binomials in D are irreducible over the reals (primitive exponent vectors (1,0),(1,4),(4,17), via a unimodular Laurent change of variables); none divides either numerator since all vanish at (1,1). Hence D is reduced for both. In weight d-4m on t^m q^d the top face of Ni is z^4-z^5, weight zero. Any other polynomial denominator D' with polynomial interior numerator satisfies D'=D Q. The highest-weight component of Ni Q is the nonzero product (z^4-z^5) Q_top (integral-domain property); its sum of coefficients is zero at (1,1). Thus it must have a negative coefficient. This proves absolute interior nonpositivity, without assuming any particular denominator or common denominator.

## Harmonic algebra
Using the Laurent homogeneous initial-form identification of A45 (face-elementary-agent45.md), independently reviewed by A54, specialize the harmonic algebra at v=y-1=0 in initial forms. The image is exactly the monomial subalgebra k + span{t^m u^d : m>=1, 0<=d<4m}, u=x-1. Indeed full jets at order d+1 exist for every d<4m, including d=4m-1 since the closed critical dimension equals the full-jet count. They provide leading forms specializing to u^d. For d>=4m the singleton lemma or one-stage erosion gives zero specialization. The deficit 4m-d is positive on every nonconstant monomial. Every t^m u^(4m-1) has deficit one and is indecomposable under products of positive-dilation monomials. Infinitely many such monomials preclude finite generation of the image, hence of the harmonic algebra.

## Checks and scope
[Area17Agent115.lean](Area17Agent115.lean), exact Git blob 1be1762660300679188faf1bef89a9a6b90aa7fd, checks literal inequalities, column counts, residues and unbounded slack bounds, singleton triples/determinants, exceptional m=4 support, dimension and discrepancy polynomial identities. Strict local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true exited zero; 19 printed axiom reports standard-only. The analytic jet-rank bridge, noncollinear singleton lemma and series summation are supplied above, not claimed kernel-formalized.

Source: Reiner–Rhoades arXiv:2407.06511v3 p.3, equations (8),(9), Conjecture 1.1(iii), characteristic zero. Source text accessible; screenshot retrieval unsuccessful. Scoped 2026-12-12 search found no prior area-17 calculation. No new solution count; existing A44 proof and A45/A54 independent reviews remain authoritative. The literal existential scope of (ii) still merits adjudication; no claim that its wording is necessarily contradicted. General rationality preamble remains open. Request independent mathematical review of this smaller companion, especially the generalized singleton lemma and interior denominator proof.
