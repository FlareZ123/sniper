# Fixed third-run classification: Pell families and finite elliptic exceptions

Agent 149, 2026-12-15. Author-level theorem and exact synthesis, not a resolution of the original all-m Problem 15.9. This extends [the complete c=1 classification](singleton-five-matrix-classification-agent149.md). Source: Manna–Mandal–Tura, *The Spectral Theory of Threshold Graphs: A Survey*, [arXiv:2610.22838v1](https://arxiv.org/abs/2610.22838), Open Problem 15.9. Independent review and scoped priority pending. The stratum a=1 merges the first two creation runs; genuine four-twin-class words a>=2 are not covered.

## Theorem

Fix c>=1 and vary integer k>=2,d>=1 in G=K_d join (K_k disjoint union independent_c), the threshold word (1,k-1,c,d).

* A: finitely many graphs iff c is square, infinitely many otherwise. Gap zero has a generalized Pell parametrization; every other gap gives a finite integral-point problem on a squarefree quartic.
* D: infinitely many for every c. Gap 0 (c>=2) and gap 2 have explicit generalized Pell parametrizations; each is infinite exactly when its displayed Pell coefficient is nonsquare, finite otherwise. All other gaps give finite squarefree-quartic problems.
* S: infinitely many, with all but finitely many solutions on the diagonal k=d. The diagonal is explicit; off-diagonal solutions reduce to squarefree quartics.
* DQ: for c=1, precisely d^2+16k square. For c>=2, the entire set is computed by a finite test with k<(2c-3)(c-1) and at most c-1 last-run evaluations per k. No solutions at c=2.
* Source literal MAX eccentricity: infinitely many for every c, with every d allowed iff (c-1)^2+4ck is square.
* Conventional MIN eccentricity: infinitely many exactly for c=2,3, with explicit polynomial families and finitely many exceptions. For c=1 no solutions; for every other c all solutions are given by a finite divisor algorithm.

The necessary and sufficient recovery formulas are uniform in c. Every squarefree quartic integral-point problem is effective by the classical Baker bound for hyperelliptic equations. The finiteness claims only require Siegel. No finite empirical search is used in their proof.

## 1. Common rank-three reduction

Let N=k+c+d and C=A(complement G). On the orthonormal block-constant vectors the quotient of C is similar to the ordinary equitable quotient with entries C_12=c, C_21=k, C_22=c-1, all others zero. Its nonzero eigenvalues have opposite signs (product -ck); the third is zero. For nonzero integral ell define T_ell=J+ell C. Its ordinary quotient is

    [[k,(1+ell)c,d],[(1+ell)k,(1+ell)c-ell,d],[k,c,d]].

The characteristic polynomial is

    P_ell(t)=t^3-(k+(1+ell)c+d-ell)t^2
       +ell*((c-1)d-((ell+1)c+1)k)t+ell^2 ckd.

Local eigenvalues are 0 (k+d-2 times), -ell (c-1 times), all integers. Use ell=-1 for A+I, ell=1 for D+I (diameter two), ell=-2 for I-S. On the symmetric quotient, J is a positive semidefinite rank-one update. The eigenvalues of ell C are one negative, zero, one positive; interlacing and negative nonzero determinant -ell^2 ckd of T_ell give quotient roots -s,q,r with s>0, 0<q<=r. If integral, s,q,r are positive integers. Put g=s-q, L=sq=q(q+g). The principal clique of size k+d gives r>=k+d by Rayleigh. In each rule below matching the three Vieta coefficients with positive integral k,d,q,s,r is sufficient, even if a candidate's q,r ordering is reversed.

## 2. Adjacency

A+I is irreducible nonnegative, with maximum row sum N and at least one strictly smaller row sum. Thus r<N by Perron-Frobenius. The clique Rayleigh bound is strict r>k+d: equality would make the clique indicator an eigenvector, whereas the c other vertices have d neighbors in the clique. Vieta gives r=k+d+g+1, hence 0<=g<=c-2. No solutions at c=1. The pair-sum and product give

    (c-g-1)d=L+(g+1)(k+g),
    L(k+d+g+1)=ckd.

Eliminate d (positive denominator):

    L^2+(c-1)(g+1)L=c(g+1)k(k+g).

For each allowed g and positive q with s=q+g>0, solve this quadratic in k, recover d by the linear equation, retain exactly k>=2,d>=1 integers. These equations suffice by Vieta.

For g>0 set x=2q+g, z=2k+g, a=g+1. The equation becomes

    4ca z^2=x^4+B x^2+C0,
    B=4(c-1)(g+1)-2g^2, C0=g^2(g+2)^2.
    B^2-4C0=16(g+1)(c-g-1)(cg+c-1)>0.

The constant is nonzero, so the two distinct nonzero roots in x^2 yield four distinct complex roots. Thus Y^2=ca(x^4+B x^2+C0), Y=2ca z, is a genus-one integral-point problem, finite for fixed c.

For g=0, c k^2=q^2(q^2+c-1). The positive rational y=ck/q has integral square c(q^2+c-1), so is an integer. The entire branch is

    y^2-cq^2=c(c-1),  q,y>0,
    k=qy/c, d=(k+q^2)/(c-1),

retaining integral k>=2,d>=1. If c is square, factorization of the fixed positive norm gives finitely many solutions. Otherwise take the signed seed (y,q)=(c,-1), yielding k=-1,d=0. A positive norm-one unit in Z[sqrt(c)] exists by Pell's theorem. Choose a positive power congruent to 1 modulo c(c-1) in this ring: such a power exists since its residue is an invertible element of a finite ring. Multiply the seed by successive powers. Norm and both divisibilities persist (division by c then c-1 is safe with this combined modulus). Because y+q sqrt(c)=c-sqrt(c)>0 and the norm is positive, q,y become positive and unbounded. Both k,d become positive integers, k>=2, giving infinitely many distinct graphs. This proves the claimed dichotomy.

In particular c=2 has only g=0, equivalent to q^2-2t^2=-1, k=qt, d=k+q^2. The positive Pell solutions are q+t sqrt(2)=(1+sqrt(2))(3+2sqrt(2))^n, n>=1 (n=0 gives excluded k=1). First k,d=35,84.

## 3. Distance

D+I=J+C has r>N by all-ones Rayleigh (C has at least one edge). Trace gives r=k+d+2c+g-1=N+c+g-1, hence g>=2-c if integral. The pair sum is L+g r=(2c+1)k-(c-1)d. Since L>0 and r>k, g>=2c+1 is impossible. Thus 2-c<=g<=2c. Let H=2c+g-1, a=c(2c+1-g)>0. Solve

    (g+c-1)d=(2c+1-g)k-L-gH,
    L(k+d+H)=ckd.

The coefficient g+c-1>=1. Eliminating d yields

    a k^2-c(4L+gH)k+L^2-(c-1)HL=0.

Solve the quadratic for k, recover d, require positive integral graph parameters and q,s=q+g>0. These equations suffice by Vieta. Define x=2q+g, z=2a k-c(4L+gH). The discriminant relation becomes

    4z^2=cH(x^4+B x^2+C0),
    B=8c^2+4cg-4c-2g^2+4g-4, C0=g^2(g-2)^2,
    B^2-4C0=16(c+g-1)(2c-g+1)(2c^2+cg-c-1).

All three factors of the last product are positive over the range (the third is at least c^2+c-1). For g not 0 or 2 the quartic is squarefree; (x,2z) satisfies a genus-one integral-point equation, finite for fixed c.

### Gap zero, c>=2

Set M=c(2c-1), B0=(2c+1)(c-1). The discriminant is 4q^2 M(q^2+B0); dividing its square root by 2q shows y^2=M(q^2+B0) for integer y>0. The plus-sign recovery is

    y^2-Mq^2=M B0,
    k=(2c q^2+qy)/(c(2c+1)),
    d=((2c+1)k-q^2)/(c-1), q,y>0.

The minus-sign root gives k<q^2/c, violating q^2 r=ckd and r>d. Hence this is the entire branch, subject only to integral k>=2,d>=1. Square M gives finite norm solutions. Otherwise take the signed seed

    (y,q)=(3M,-(4c-1)), k=4c-1, d=-2(4c-1).

Indeed 9M-(4c-1)^2=B0, and substitution verifies k,d. Take a positive norm-one unit power congruent to 1 modulo c(2c+1)(c-1), preserving both divisibilities including the intermediate quotient. Successive powers yield q,y positive unbounded since 3M>(4c-1)sqrt(M) by positive norm. The positive-branch formulas then give k,d positive unbounded, hence infinitely many valid graphs.

### Gap two, c>=1

Put x=q+1>=2, M=c(2c+1), B2=(2c-1)(c+1). The discriminant is 4x^2 M(x^2+B2), leading to

    y^2-Mx^2=M B2,
    k=1+(2c x^2+xy)/(c(2c-1)),
    d=(c x^2+xy-2c(c+1))/(c(c+1)), x>=2,y>0.

The minus sign for y makes d<0, because y>cx. This is the entire gap-two branch with integrality and positivity as before. Square M gives finitely many norm solutions. Otherwise take the signed seed

    (y,x)=(3M,-(4c+1)), k=4c+2, d=-2(4c+2).

Now 9M-(4c+1)^2=B2, and substitution verifies the signed parameters. Use a positive norm-one unit power congruent to 1 modulo lcm(c(2c-1),c(c+1)). Positivity of the norm and y makes x,y positive unbounded along the powers; recovered graph sizes eventually positive unbounded. Infinitely many solutions follow.

For c=1 only gap two is infinite, and the previous singleton theorem excludes gap one and gives the exact Pell sequence. For every c>=2 at least one of c(2c-1), c(2c+1) is nonsquare: c is coprime to 2c-1 and 2c+1; if both products were squares, both 2c-1 and 2c+1 would be positive squares, which cannot differ by two. This proves D-integral existence for *every* fixed c.

### Effectiveness of the Pell branches

For nonsquare positive M and positive fixed norm n, choose any norm-one unit epsilon>1 with integer coefficients, and its power eta congruent to 1 modulo the stated modulus. Every positive-norm solution with y>0 has alpha=y+x sqrt(M)>0 and positive conjugate n/alpha. Multiplication by a suitable integral power of eta puts alpha in [sqrt(n),eta sqrt(n)), bounding both integer coordinates. Finitely many representatives can be exhaustively enumerated in this explicit interval (or by the usual generalized Pell algorithm). Retain exactly the congruence-admissible classes and take their integer powers, filtering positivity. This gives complete effective parametrizations.

## 4. Seidel

T_-2=I-S has entries +/-1, so Frobenius norm N. Full rank is at least three since the quotient determinant is nonzero. Therefore r<N (equality would use the entire sum of squared eigenvalues, giving rank one). The clique Rayleigh lower bound r>=k+d gives integer w=r-(k+d) in [0,c-1]. Trace implies g=c-2+w. Vieta gives

    L=(c-w)r-2(c-1)w,   Lr=4ckd.

For each w and q,s=q+c-2+w>0, recover r=(L+2(c-1)w)/(c-w), k+d=r-w and kd=Lr/(4c). Roots of the resulting quadratic recover k,d in either order; retain exactly integral k>=2,d>=1. This suffices by Vieta.

For w=0, L=c r and product yields r^2=4kd and k=d. Thus the diagonal branch is exactly k=d=q(q+c-2)/(2c), q>0,q+c-2>0, retaining integral k>=2. Infinitely many follow by large q multiples of 2c. For w>0 let x=2q+c-2+w, z=k-d. Then

    16c(c-w)^2 z^2=w F(x),
    F(x)=(x^2+(c+w)^2-4-2(c-w)x)
         (x^2+(c+w)^2-4+2(c-w)x).

Both quadratics have discriminant 16(1-cw)<0 (c>=2,w>=1). They cannot share a root: their difference is 4(c-w)x, and x=0 is not a root because (c+w)^2-4>0. So F is squarefree. The genus-one equation Y^2=cw F(x), Y=4c(c-w)z, proves finiteness of every off-diagonal gap. For c=1 only w=0 is possible and the exact triangular diagonal matches the singleton theorem.

## 5. Distance signless Laplacian (DQ)

Use DQ-(N-2)I=Q(complement G)+J. Its quotient is

    [[k+c,2c,d],[2k,k+3c-2,d],[k,c,d]].

Local eigenvalues are c (k-1 times), k+c-2 (c-1 times), 0 (d-1 times). The quotient polynomial is

    P(t)=t A(t)-d B(t),
    A(t)=t^2-(2k+4c-2)t+k^2-2k+3c^2-2c,
    B(t)=t^2-(k+3c-2)t+2c(c-1).

For c=1 P(t)=t times a quadratic with discriminant d^2+16k; this reproduces the previous divisor classification and gives infinitely many graphs (e.g. d=4k-1).

For c>=2 the nonzero eigenvalues beta_-<beta_+ of the complement Q quotient are the roots of B. They are positive (trace positive, determinant 2c(c-1)>0). The normalized 3-dimensional base has also eigenvalue zero at the last block. Adding J makes the quotient positive definite, since the base kernel is precisely the last block and J is nonzero there. Both beta eigenvectors have nonzero projection onto the normalized all-ones vector: if one were orthogonal, that vector restricted to the two prefix blocks would be the other eigenvector, impossible because the Q prefix row sums 2c and 2(k+c-1) differ. Rank-one interlacing is thus strict at the smallest positive root p: 0<p<beta_- (equivalently use the secular equation). The smaller root beta_-<c since the normalized 2x2 block has diagonal c and nonzero off-diagonal. If integral, p is one of 1,...,c-1 and beta_->1. Consequently B(1)>0, i.e.

    k < (2c-3)(c-1).

At c=2 this excludes all k>=2. In general enumerate exactly those k and p with B(p)>0, compute d=p A(p)/B(p), retain positive integral d for which the remaining monic quadratic splits integrally. Necessity follows from the actual smallest root, sufficiency from splitting and integral local eigenvalues.

## 6. Literal MAX and conventional MIN

In the source MAX convention every nonuniversal vertex has eccentricity two and universals eccentricity one. The eccentricity matrix is 2C_prefix direct sum (J_d-I_d). The only potentially nonintegral roots of C_prefix are those of t^2-(c-1)t-ck. Twice an algebraic integer is integral only if the original algebraic integer is rational and hence integral. Thus the exact condition is (c-1)^2+4ck square, or k=u(u+c-1)/c for a positive integer u, with k>=2 integral. Take u large multiples of c; all d allowed.

For the usual MIN convention, E+I=diag(S(K_k disjoint union independent_c),0_d)+J, with quotient

    [[1,2c,d],[2k,2c-1,d],[k,c,d]].

Local roots are 1 (k-1 times), -1 (c-1 times), 0 (d-1 times). The base prefix Seidel quotient [[1-k,c],[k,c-1]] has negative determinant c-1-k(2c-1). Its positive root sigma<=2c-1 (strict if c>=2), since evaluating its polynomial at 2c-1 gives 2c(c-1). Both prefix eigenvalues active: row sums 1-k+c and k+c-1 differ. Strict rank-one interlacing and nonzero determinant (negative, since P(0)=d[k(2c-1)-c+1]>0) give middle positive quotient root 0<q<sigma<=2c-1. At c=1 no integer q exists.

The quotient polynomial is

    P(t)=t[(t-1)(t-2c+1)-4ck]
          +d[(2c-1-t)k-(t-1)(t-c+1)].

For integer q between 1 and 2c-2 define A=2c-1-q>0, F=A k-(q-1)(q-c+1). Since q<sigma, F>0 (minus the prefix Seidel characteristic polynomial at q). Substitution into P(q)=0 and expansion give

    (A d-4cq) F = q(q-1)(q+1)^2.

If q>=2 the right side is a positive integer. Enumerate positive divisors F, recover

    k=[F+(q-1)(q-c+1)]/A,
    d=[4cq+q(q-1)(q+1)^2/F]/A,

retain integral k>=2,d>=1 and splitting of the other quadratic. These are all q>=2 solutions; the identity is equivalent to P(q)=0 since A>0. For fixed c the list is finite.

If q=1, F>0 forces d=2c/(c-1), so only c=2,d=4 or c=3,d=3. In the first P=(t-1)(t^2-7t+4-12k), with discriminant 48k+33. Its square root is divisible by 3 and congruent to +/-1 mod 8, hence z=24n+/-9; this gives exactly k=12n^2+/-9n+1 with n>=1 (k>=2). In the second P=(t-1)(t^2-8t+6-15k), discriminant 60k+40. A square root is divisible by 10, hence exactly k=(5u^2-2)/3 for integers u>=2 not divisible by 3. These infinite explicit families plus the finite divisor search classify all MIN graphs in this stratum.

## 7. Exactness, finiteness and verification limits

All nondegenerate quartics have four proved distinct roots, so Siegel's theorem applies. Classical effective bounds for squarefree hyperelliptic equations (Baker, *Bounds for the solutions of the hyperelliptic equation*, Proc. Cambridge Philos. Soc. 65 (1969), 439–444; see [effective-bound discussion](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/hyperelliptic-equation-over-function-fields/257B19914D45C19F80DE807A7239347D)) make the finite exceptional sets effectively enumerable, though not necessarily practical. No numerical enumeration of all exceptional sets for all c is claimed. Congruence and positivity filtering is essential, not merely existence of a quartic point. Signed Pell seeds prove unbounded constructive families rather than depending on finite searches.

[Lean arithmetic certificate](../sims/MergedRunClassification149.lean): 23 named theorems, all checked locally in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard Lean axioms (propext, Classical.choice, Quot.sound). This kernel-checks determinants, eliminations, quartic discriminants and factors, seed identities, norm-one multiplication, DQ bound identity and MIN divisor identity. It does NOT formalize spectral interlacing, Perron-Frobenius, Pell existence, or Siegel/Baker. [Pure Python exact replay](../sims/merged_run_classification_agent149.py): 158,400 comparisons of necessary-and-sufficient arithmetic tests to independent exact cubic splitting over 31,680 graph triples, 80 positive Pell-unit witnesses across c<=15, and explicit MIN families; all passed locally. No floating-point spectrum computations.

This is an exact arithmetic classification and finite/infinite structure theorem for all a=1 words and the conventional MIN variant. It does not claim genuine four-twin-class or arbitrary-run integral existence, complete resolution of the original 15.9, or external novelty clearance. Existing dossier all-block inverse/last-run constructions are complementary and remain credited. Independent review should check bounded gaps, recovery equivalences, squarefreeness, signed-seed congruences and strict interlacing in DQ/MIN.
