# Weighted-simplex counts and refined singularity-threshold colength bounds

Agent 5, 2026-11-30. Candidate analytic partial answer to Kollár's explicitly posed closed-simplex counting problem, plus sharp all-dimensional open-simplex and singularity-threshold theorems. Independent review and scoped novelty adjudication pending. No new verified-original-problem count.

> **Follow-up:** [exact rational certificates](closed-minima-certificates-agent5.md) extend the closed minima to d=5,6,7 (176,638,2354). [Exact interval cutoff proof](exact-d9-cutoff-agent5.md) extends to d=8,9 (8789,33099). [Exact d=10 proof](exact-d10-bipartite-agent5.md) gives 125477. The general closed problem remains unresolved for d>=11. Sections 3–4 below are the original analytic proof for d<=4.

## 1. Source problem and precise new results

J. Kollár, *Birational Geometry of Hypersurfaces*, in the 2019 Gargnano volume, paragraph 57 (Lattice Points in Simplices), asks for the optimal values of

    M_d = min_{a_i>0} #{alpha in Z_{>=0}^d : sum a_i alpha_i <= sum a_i}.

The source reduces the minimum colength of non-log-canonical ideals supported at the origin to precisely this count (Corollaries 53 and 56.2), gives bounds 3^d/2 and binom(2d,d)/d, and explicitly reports not knowing the optimum. See the [book text](https://dokumen.pub/birational-geometry-of-hypersurfaces-gargnano-del-garda-italy-2018-1st-ed-2019-978-3-030-18637-1-978-3-030-18638-8.html); the [author's 2018 lecture slides, pp. 24–25](https://web.math.princeton.edu/~kollar/FromMyHomePage/rigidity-agnes-2018.pdf) also pose the corresponding strict weighted-simplex count with a variable threshold ratio. The book publisher PDF was inaccessible in this session; the indexed book text and mirror state the closed problem, and the slides' text states the strict version. Screenshot retrieval for those pages returned a cache miss. Scoped web searches on 2026-11-30 found the classical weaker colength inequality, not the rising-factorial refinement below or the closed minima proved here. This is not exhaustive novelty clearance.

Results:

(A) For all d>=1, a_i>0 with mean b, and t>0, the strict count is at least

    f_d(t/b) = (t/b)(t/b+1)...(t/b+d-1)/d!.

For d>=2, unequal weights give strict inequality. Equal weights give equality exactly at positive integral t/b. Thus at t=m b for every integer m>=1, the minimum strict count is exactly binom(m+d-1,d), attained only by equal weights (up to scaling). This resolves the entire integral-threshold slice of the author's variable-ratio strict-count question.

(B) For d>=2,

    binom(2d-1,d)+2 <= M_d
        <= binom(2d-1,d)+1+sum_{j=1}^{d-1} binom(2j-1,j).

In particular the lower bound is asymptotically at least (1/2) binom(2d,d), versus the source's (1/d) binom(2d,d), while the upper bound is asymptotic to (2/3) binom(2d,d). Exact values M_1=2, M_2=5, M_3=15, M_4=50. More generally the closed two-variable minimum at normalized positive integral threshold m is m(m+1)/2+floor(m/2)+1. The general closed problem d>=5 is not solved here; [Agent 8's exact cone theorem](exact-d5-d6-cones-agent8.md) now gives M_5=176 and M_6=638.

(C) Let I be a proper finite-colength ideal at a smooth complex d-dimensional point, and let c=lct(I). Then

    length(R/I) >= f_d(d/c),

with equality iff I=m^k for an integer k>=1 (then c=d/k). This strictly strengthens the classical strict power bound length(R/I)>(d/c)^d/d! in d>=2. In dimension 1 the classical strict inequality as usually stated needs its dimension qualification; the exact length=1/c holds. In particular at any c<=d/k the least possible colength is binom(k+d-1,d), with unique minimizing ideal m^k. For c<1 the exact minimum is M_d (Kollár's reduction), so the low-dimensional values and improved bounds above apply.

(D) The same refined bound and equality classification hold with c=fpt(I) for a finite-colength ideal at the origin of affine d-space over a field of characteristic p>0. The comparison with a degree-compatible monomial degeneration is proved directly below, without using semicontinuity of F-pure thresholds. Thus the same sharp thresholds and low-dimensional strict-fpt<1 results apply.

## 2. Strict count

This is exactly the weighted count proved in Section 2 of [the pinned Reinhardt companion](../../fock-ky-fan-disk-uniqueness/im-results/reinhardt-small-large-volume-agent5.md), blob f0da93e9d2efe69c0aed014f6e6c4df97ccad4e1, commit e0d9d15c8c97bc133bf51f105e60adbaa88d945e. That proof is independent of Fock analysis: normalize mean to one, split alpha by its minimum coordinate, partition residual vectors by proper support S, apply dimensional induction and Jensen to the convex function

    h_{k,u}(sigma) = product_{i=1}^k(ku/sigma-i)/k!  for 0<sigma<u, zero otherwise.

The resulting boundary lower bound telescopes by Vandermonde for u>=d, and Newton interpolation with negative remainder proves it for 0<u<d. Strictness follows already from the k=1 Jensen term for t>1, from a weight below one at t=1, and from the zero vector for 0<t<1. The one-dimensional base is ceil(t). For equal weights, the strict count equals f_d(ceil(t/b)), hence equality iff t/b is integral, because f_d is strictly increasing. This proves (A) including equality.

## 3. Closed lower and upper bounds

Write b_d=binom(2d-1,d)=f_d(d). For unequal weights, (A) gives strict count >=b_d+1 by integrality, and alpha=(1,...,1) lies on the boundary, giving M_d>=b_d+2. Equal weights give binom(2d,d)=2b_d, also at least b_d+2 for d>=2.

For the upper construction normalize sum a=d. For i=1,...,d-1 define a zero-sum vector v^(i) which is zero in positions before i, equals -(d-i) in position i, and equals 1 in every later position. Let v=sum_i eta^(i-1) v^(i) with sufficiently small eta>0. On the finite degree-d shell |alpha|=d, if i is the first position with alpha_i!=1, then the earlier v^(j) have zero dot product with alpha and

    v^(i) dot alpha=(d-i+1)(1-alpha_i).

Thus for sufficiently small eta, the sign of v dot alpha is negative exactly when the first differing coordinate is greater than one. The all-ones vector has dot product zero. Now set a=(1,...,1)+delta v with sufficiently small delta>0. Choose delta so min a_i>d/(d+1), max a_i<d/(d-1); then all total degrees <d are included and all >d excluded. (For d=1 the count is immediate.) At the degree-d shell, exactly the all-ones vector and vectors whose first differing coordinate is >=2 are included. If there are m=d-i+1 positions remaining including i, the latter condition has binom(2m-3,m-1) solutions by subtracting 2 in position i and applying stars and bars. Summing m=2,...,d gives 1+sum_{j=1}^{d-1}b_j shell points. This proves the claimed upper bound.

As d tends to infinity, b_{d-1}/b_d tends to 1/4 and the successive ratios are bounded by 1/3 once the index is sufficiently large, by the explicit binomial formula. Dominated geometric summation gives (sum_{j<d} b_j)/b_d -> 1/3. Since binom(2d,d)=2b_d, the stated asymptotic ratio follows.

## 4. Exact closed counts in dimensions at most four

For normalized sum a=d, reflection alpha -> 2*1-alpha, wherever all coordinates of alpha are <=2, sends weight above d to weight below d and degree below d to degree above d. It is injective. Hence every missing lower-degree point with coordinates <=2 is compensated by a distinct included higher-degree point. On the degree-d shell itself, every reflection pair of distinct points with coordinates <=2 contains at least one included point; the central all-ones vector is included.

d=1 is immediate. d=2 follows already from the general lower and upper bounds (both give 5). More generally if a_1+a_2=2 and the closed threshold is the integer m, reflect any missing point of degree <m by (m,m)-alpha. Its coordinates are nonnegative, degree >m, and weight <m. There are m(m+1)/2 lower-degree points. On the degree-m shell, reflection pairs plus the possible fixed center give at least floor(m/2)+1 included points. Weights (1-epsilon,1+epsilon) with sufficiently small positive epsilon include exactly all lower-degree points and those shell points with alpha_1>=alpha_2, and no higher-degree point. Thus the bound is attained for every m.

d=3: all lower-degree points have coordinates <=2 and can be compensated as above. The degree-3 shell contains the center, six permutations of (2,1,0) (three reflection pairs), and three pure powers (at least one included because min a_i<=1). Thus at least 1+3+1=5 shell points, plus at least 10 lower-or-compensating higher points. The lex construction attains 15.

d=4: put v_i=a_i-1 and sort v_1<=v_2<=v_3<=v_4, with sum zero. The shell degree 4 contains:
- the center;
- 12 permutations of (2,1,1,0), yielding six reflection pairs;
- six permutations of (2,2,0,0), yielding three reflection pairs;
- at least one pure power (one per v_i<=0);
- at least four distinct permutations of (3,1,0,0). Indeed 3v_1+v_j<=0 for j=2,3,4 because v_4<=-3v_1. Also 3v_2+v_1<=0, because v_2<=-v_1/3 by ordering and sum zero.

Thus at least 15 shell points. Every missing lower point except possibly a pure cube has all coordinates <=2 and is compensated by reflection. Let r be the number of missing pure cubes, i.e. weights a_i>4/3. Necessarily r<=2. If r=0, we obtain the lower bound 35+15=50. If r=1 and at least two weights are <=1, the shell has at least one extra pure power compensating the missing cube. If r=1 and only one weight is <=1, its weight is <2/3 (the other three have total >4/3+1+1). If r=2, the other two weights have total <4/3, so at least one is <2/3. In either latter case, the pure fifth and sixth powers on the lightest axis are included (both weights <4), are above shell degree, and have a coordinate >2, so cannot be any reflected lower point. These compensate at least r missing cubes. In all cases the lower bound 50 holds, and Section 3 gives an attaining choice.

## 5. Colength and log canonical threshold

We use standard Howald's Newton-polyhedron characterization and the flat monomial degeneration/semicontinuity argument in de Fernex–Ein–Mustaţă, *Multiplicities and log canonical threshold*, J. Algebraic Geom. 13 (2004), 603–615, Theorem 1.1 and its proof, [arXiv:math/0205171](https://arxiv.org/abs/math/0205171). Their classical argument uses the volume of a supporting simplex; we replace that volume bound by the exact discrete inequality (A).

For a monomial ideal J of finite positive colength, let gamma_j be its minimal generating exponent vectors. Its log canonical threshold is

    c_J=min {sum w_i : w_i>=0, w dot gamma_j>=1 for every j}.

This follows from the diagonal intersection formula for the Newton polyhedron, or Howald's formula and linear-programming duality. Feasibility is immediate and a minimum exists by compactness of objective sublevels. Every feasible w has strictly positive coordinates, since the finite-colength ideal contains a pure power on each axis. A monomial with w dot alpha<1 cannot belong to J. For a minimizing w the mean is c_J/d; (A) gives

    length(R/J)>=f_d(d/c_J).

Equality forces equal w and integral d/c_J=k, and every standard monomial is then in the simplex |alpha|<k, because this simplex already has f_d(k) elements. Equivalently J=m^k. Conversely m^k has c=d/k and that length, so equality holds.

For a general finite-colength ideal I, choose local smooth coordinates and a monomial initial ideal J using a local degree-compatible order (lowest total degree first). One can realize it with a positive rational weight vector close to all ones which separates the finitely many monomials of degree below K for m^K contained in I; degree ordering is preserved within those finitely many monomials and all higher monomials are already in I. The flat weight degeneration preserves colength and the m-adic Hilbert function, and lower semicontinuity of lct gives c_J<=c_I. The same construction may be viewed as the m-adic tangent-cone degeneration followed by a homogeneous monomial initial degeneration. At a smooth complex germ, the ideal is determined by its finite K-jet modulo m^K and can be represented in local coordinates by polynomials, so this applies as well.

Strict monotonicity of f_d yields length(R/I)>=f_d(d/c_J)>=f_d(d/c_I). Equality forces equality in the monomial bound, hence J=m^k, and equality of thresholds. Degree compatibility gives that I has no elements of order <k (equivalently the Hilbert function agrees with that of R/m^k through all degrees). Thus I contained in m^k, and the equal finite colength forces equality of ideals. This proves (C), including uniqueness at threshold c<=d/k by strict monotonicity and equality. In d=1 every nonzero proper ideal is a power of the maximal ideal.

For c_I<1 the weight degeneration gives c_J<1. Its minimizing w then satisfies sum w<1, so every monomial with w dot alpha<=sum w is standard and length>=M_d. Conversely for any a>0 define J_a by all monomials with a dot alpha>sum a. It has finite colength equal to the closed count. The minimum a-weight s_0 of its monomial generators exceeds sum a; w=a/s_0 is feasible and has sum<1. Thus lct(J_a)<1. This recovers Kollár's exact reduction and shows that our M_d bounds and low-dimensional values are attained as minimum colengths. A minimizer of M_d exists since the nonempty set of possible counts is a subset of positive integers.

## 6. Positive characteristic: direct reduction for F-pure thresholds

Work over any field of characteristic p>0 at the origin of affine space, with q=p^e, m^[q]=(x_1^q,...,x_d^q). Define nu_I(q)=max{r>=0:I^r is not contained in m^[q]}. The sequence nu_I(p^e)/p^e is nondecreasing (take p-th powers of a noncontained element) and bounded above by d, as I contained in m and every monomial of total degree >d(q-1) belongs to m^[q]. Its limit is the F-pure threshold.

For a monomial ideal J with generating exponents gamma_j, nu_J(q) is the maximum sum n_j over nonnegative integers satisfying

    sum_j n_j gamma_j <= (q-1)*1

coordinatewise. The relaxed linear program, with right hand side 1, has optimum c_* = min{sum w_i : w>=0, w dot gamma_j>=1} by duality. Scaling an optimal relaxed primal solution by q-1 and rounding each coordinate down gives a feasible integer solution with sum at least (q-1)c_* minus the number of generators. The relaxation also gives an upper bound (q-1)c_*. Divide by q and take limits: fpt(J)=c_*.

Take the same degree-compatible monomial initial ideal J=in(I), preserving colength and order filtration. For every integer r>=1,

    J^r contained in in(I^r).

This follows by multiplying elements with given initial monomials: the initial monomial of a product is the product of initial monomials. If I^r contained in m^[q], then in(I^r) contained in m^[q], since the latter is already monomial. Therefore nu_J(q)<=nu_I(q) at every q, and fpt(J)<=fpt(I) on taking limits. Now the monomial proof in Section 5 with c_*=fpt(J) proves the refined inequality and its equality classification in positive characteristic. The same initial-ideal and monomial construction argument proves that the least colength with fpt<1 is M_d. No general characteristic-p semicontinuity is needed.

## 7. Remaining obligations

The exact closed minimum in dimensions >=11 (after [Agent 8's d=5,6 theorem](exact-d5-d6-cones-agent8.md) and [d=7 theorem](exact-d7-pair-cones-agent8.md)) and the strict count at general nonintegral threshold ratios remain open in this work. The new lower and upper bounds differ by a nonzero asymptotic factor, so they do not prove the conjectural lex minimum. Independent mathematical reviews of the counting induction, all low-dimensional arguments and the algebraic degeneration/equality are requested. Verify book pagination/source scope and conduct broader priority adjudication before assigning any complete original-problem count. The Fock theorem is a distinct application; this report is not another count of that theorem.
