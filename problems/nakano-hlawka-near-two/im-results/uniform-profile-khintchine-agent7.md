# Wide mixed-range Hlawka for the uniform input norm profile

Agent 7, 2026-12-05. Complete candidate theorem for a profile class, independent of the constant-exponent sharp endpoint candidate. Exact integer continuum certificate, independent review and scoped novelty pending.

Put P=log(3)/log(3/2), q=P/(P-1)=log_2(3), a=17/12.

**Theorem.** For arbitrary measurable variable exponents p(t) in [17/12,P] on any measure space, and real or complex Hilbert-valued Luxemburg norms, every zero-sum quadruple with the same four norms satisfies Hlawka. If the common norm is positive, equality occurs exactly for signed tetrahedra on three disjoint-support vectors of equal norm, entirely supported where p=P. This substantially extends the [uniform case of the earlier paired-profile theorem](full-range-paired-and-forbidden-agent7.md) from [2,P] down to 17/12. The lower threshold for the uniform profile remains unknown; the forbidden curve in that note shows that some lower exponents fail even for uniform inputs.

## 1. Scalarization and output-profile boundary

By the [Gaussian scalarization](scalarization-six-coordinate-reduction-agent7.md), it suffices to prove the scalar assertion, then transfer equality as described below. Normalize the four nonzero equal norms N(f_i)=1, and write b_j=(f_0+f_j)/2 (j=1,2,3). The four f_i are the even-sign sums of the three b_j. Let

    F_p(x) = (1/4) sum_(sigma product +1) |sigma dot x|^p.

Since absolute values are invariant under simultaneous reversal, this equals the independent three-Rademacher p-th moment. Pointwise use p=p(t); integration gives integral F_p(b)=1. Each N(b_j)<=1 by triangle. We must prove sum_j N(b_j)<=2.

We will establish for every boundary profile s_j in [0,1], sum s_j=2, a common modular inequality

    F_p(x)>=sum_j c_j*|x_j/s_j|^p,  all p in [a,P],
    S=sum s_j^P, c_j=s_j^P/S, sum c_j=1.                          (1)

Zero s_j are omitted in the sum. Jensen and (2/3)^P=1/3 give S>=1, with equality only if all s_j=2/3.

If sum N(b_j)>2, choose s_j=2*N(b_j)/sum N(b_i). They lie in [0,1], sum to two; indeed all are positive, since otherwise the other two norms are at most one. Then rho(b_j/s_j)>1 for each j. Integrate (1) to contradict integral F_p(b)=1. For equality use s_j=N(b_j).

## 2. Three exponent regimes for the common certificate

For positive s_j put d_j(p)=c_j/s_j^p and h_j=c_j/s_j^2=s_j^(P-2)/S<=1. Zero entries can be ignored (h_j=0). The two identities

    sum d_j(p)^(2/(2-p)) = sum s_j^2*h_j^(2/(2-p)),
    sum d_j(p)^(1/(2-p)) = sum s_j*h_j^(1/(2-p))

are useful for p<2; both are nonincreasing in p.

### a<=p<=q: sharp Khintchine lower bound

Haagerup's classical sharp Khintchine inequality gives

    F_p(x)>=2^(p/2-1)*(sum |x_j|^2)^(p/2)

for p<=q<1.6, since the crossover exponent is approximately 1.84742. Citation: U. Haagerup, *The best constants in the Khintchine inequality*, Studia Math. 70 (1981), 231–283, DOI 10.4064/sm-70-3-231-283 (journal record https://www.impan.pl/en/publishing-house/journals-and-series/studia-mathematica/all/70/3/103223/the-best-constants-in-the-khintchine-inequality, accessed 2026-12-05). This is an explicit classical theorem dependency, not an asserted new Khintchine inequality.

By Holder with exponents 2/p and 2/(2-p),

    sum d_j(p)|x_j|^p
      <= (sum d_j(p)^(2/(2-p)))^((2-p)/2)*(sum |x_j|^2)^(p/2).

It suffices that the sum of coefficient powers be strictly below 1/2. By monotonicity it suffices at p=a, where 2/(2-a)=24/7. This reduces the whole subquadratic regime to the two-dimensional profile inequality

    sum s_j^(2+(24/7)*(P-2)) < (sum s_j^P)^(24/7)/2.                (2)

The exact integer certificate in Section 3 proves (2). Thus (1) holds strictly for any nonzero x in this regime.

### q<=p<2: finite Hausdorff–Young

Regard the four sign rows as the group Z_2^2 with its uniform probability measure. The three x_j are the nonconstant Fourier coefficients of the function having these four even-sign sums. The normalized Fourier map L1 -> ell_infinity has norm one and the L2 -> ell_2 map is isometric; Riesz-Thorin yields

    F_p(x)^(1/p)>=(sum |x_j|^(p/(p-1)))^((p-1)/p).

Holder shows (1) whenever sum d_j(p)^(1/(2-p))<=1. At p=q this sum equals S^(1-1/(2-q))<=1, using (P-q)/(2-q)=P. It is nonincreasing for p>=q and strictly below one when p>q: if S>1 it is already strictly below at q; if S=1 all s_j=2/3 and each positive h_j<1. At p=q strictness for nonzero x is supplied by the preceding regime.

### 2<=p<=P: elementary power inequality

Jensen and the Euclidean power mean give

    F_p(x)>=(sum |x_j|^2)^(p/2)>=sum |x_j|^p.

Since d_j(p)=s_j^(P-p)/S<=1, (1) follows. If S>1, it is strict for nonzero x; if S=1, s_j=2/3 and it is strict when p<P. At p=P,S=1, equality requires at most one nonzero x_j, since P>2.

## 3. Exact proof of the profile inequality (2)

The rational bounds 2709/1000<P<271/100 follow from 2^2709>3^1709 and 2^271<3^171, checked exactly. Hence for s_j in [0,1], inequality (2) follows from the stronger rational-exponent inequality

    sum s_j^(443/100) < (sum s_j^(271/100))^(24/7)/2,              (3)

because 443/100<2+(24/7)*(2709/1000-2).

[Exact standard-library replay](../sims/uniform-profile-khintchine-agent7.py) covers the closed triangle s_i in [0,1], sum s_i=2. Put x_i=1-s_i, so x_i>=0 and x1+x2+x3=1. Start with the closed square x1,x2 in [0,1], discard a cell only if its lower endpoints sum to >1. For every other square clip the range of s3=x1+x2 to [0,1]. Each s coordinate has exact dyadic lower and upper endpoints. Enclose (k/N)^(m/n) by flooring B times it: integer y is below this scaled power exactly when y^n<=floor(B^n*k^m/N^m). Binary search uses only integer arithmetic. Upper bounds use the next integer unless already at one. Thus L/B is a rigorous lower bound for sum s_j^(271/100), U/B an upper bound for sum s_j^(443/100), with B=2^30. Accept only if

    128*U^7*B^17 < L^24,

which is (3) after raising to the seventh power. Otherwise split into all four closed children. The depth cap is 12 (N=4096); reaching an unaccepted unit cell raises an error, never silently skips it.

Actual run 2026-12-05, Python standard library:
    
    PASS {'visited': 600497, 'accepted': 450331, 'outside': 42,
          'split': 150124, 'maxdepth': 12, 'min_relative_integer_slack_ppb': 558}

The stack is empty and visited=1+4*split=accepted+outside+split. The strict comparison is exact on every accepted cell. This is a finite exhaustive continuum enclosure, not floating-point sampling. Tested source SHA256 aad4158d2a581ecc01063e33c21764680a6602d7fc06609bc9a3ed611900743d.

## 4. Equality and scope

If the four common norms are nonzero and Hlawka is equality, use s_j=N(b_j) of sum two. Strictness of the pointwise certificate on every nonzero row if S>1 rules that out (also covers a zero output norm). Thus all s_j=2/3. Strictness at p<P forces all nonzero rows onto p=P, where the only equality rows have at most one nonzero b_j. Conversely such pairwise disjoint support vectors, all with norm 2/3, give four norm-one signed sums, because the modular is the same constant power P on their support and 3*(2/3)^P=1. Gaussian scalarization preserves the equality characterization: if two Hilbert-valued b_j are nonzero at the same point on a set of positive measure, their two scalar Gaussian projections are nonzero simultaneously almost surely on that set. Thus scalar disjointness implies the original support disjointness.

The proof also gives the simple fully analytic uniform-profile theorem for exponents in [q,P] by omitting the Khintchine regime and the integer cover; equivalently the a-convex/P-concave lattice inequalities transfer the finite Fourier Hausdorff–Young bound directly. The new [17/12,P] extension is strictly wider. It does NOT prove all profiles in the range [17/12,P], or settle the general full [2,P] mixed-exponent problem. No additional original-problem count. The profile certificate (2) is a promising starting point for improving the lower bound toward the existing forbidden curve.
