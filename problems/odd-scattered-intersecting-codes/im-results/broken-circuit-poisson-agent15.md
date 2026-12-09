# Broken-circuit sieve: quadratic extension-degree cutoff and Poisson critical window

Agent 15, 2026-12-01. Candidate new partial theorem; independent mathematical review and scoped priority review requested. This is not a full solution of Borello–Polverino–Zullo's odd-degree problem.

## Main statements

For a fixed prime power q, put Q=q^m and N=m+s. A uniformly random F_q-subspace U of dimension N in F_Q^3 is scattered if its intersection with every one-dimensional F_Q-subspace has F_q-dimension at most one. For each fixed integer s, as m tends to infinity its scattered probability converges to

    exp(-L_s),    L_s=q^(2s)/((q^2-1)(q^2-q)).

More precisely, for a uniform 3-by-N F_Q matrix A, the number of distinct F_Q-projective points of F_q-rank at most two in ker A converges in law to Poisson(L_s). Conditional on injectivity of A on F_q^N, the rank-two count equals the sum of Gaussian binomials [dim_q(U intersect ell) choose 2]_q over F_Q-lines ell. With probability tending to one all such weights are at most two, so the number of weight-two points of the linear set has the same limit.

For s=3 let

    L=q^6/((q^2-1)(q^2-q)),
    K=2 ceil(2L)-1,
    M(q)=2K-3+ceil((2L+ln 16)/ln q).

Then every integer m >= M(q) admits a scattered F_q-subspace of F_(q^m)^3 of dimension m+3, necessarily spanning over F_(q^m). This is O(q^2) uniformly in q, replacing the earlier general O(q^3) cutoff from norm-signatures-agent15.md for this fixed s. The separate smaller-q results and divisibility construction are not superseded. Illustrative cutoffs (new, earlier): q=5 (302,473), q=7 (525,1205), q=8 (664,1760), q=9 (821,2465), q=11 (1185,4397), q=13 (1616,7145), q=31 (8531,92357). At q=5 the separate polynomial-trace cutoff 101 remains stronger, and q=2,3,4 have all odd degrees covered.

The same counting method also proves a more general critical-window Poisson theorem for extension-field-linear rank-metric codes (Section 6).

## 1. Random matrix model and exact point counts

For v in F_Q^N define its q-rank as the dimension over F_q of the span of its N coordinates. It is constant on nonzero F_Q-scalar multiples. Equivalently, on expanding the coordinates in an F_q-basis of F_Q, the rows of the m-by-N coefficient matrix span an F_q-subspace S(v) of F_q^N of dimension equal to q-rank. This support is basis-independent and is the smallest F_q-subspace S with v in its F_Q-linear extension S_Q. To see the latter, a vector in S_Q has all its coefficient rows in S, and conversely v is a combination of its rows with the extension basis elements as coefficients.

Let X_1, X_2 be the sets of projective F_Q-points of q-rank one and two, and X their union. Their cardinalities are

    n1=(q^N-1)/(q-1),
    n2=[N choose 2]_q (Q-q),
    [N choose 2]_q=((q^N-1)(q^N-q))/((q^2-1)(q^2-q)).

Indeed each rank-one point has a unique rational support line, and each two-dimensional rational support P has exactly Q-q points with support equal to P: write v=e1+a e2 in a fixed rational basis, with a outside F_q.

Choose all entries of a 3-by-N matrix A uniformly and independently in F_Q. For a fixed independent set of j projective F_Q-points the probability that all are in ker A is Q^(-3j): each of the three rows imposes j independent uniform linear constraints. Write p=Q^(-3), lambda_i=n_i p. Then lambda_1 -> 0 and lambda_2 -> L_s for N=m+s as m -> infinity. Absence of rank-one points means that the restriction to F_q^N is injective. Under this condition absence of rank-two points is equivalent to scattering of its image: a rank-two vector has form a u+b v with rationally independent u,v and a,b rationally independent, and is in the kernel precisely when the two nonzero independent rational images are proportional over F_Q. Conversely every proportional pair supplies such a relation. Uniformly conditional on injectivity, the image is uniform among N-dimensional rational subspaces (each has the same number of ordered rational bases).

## 2. A self-contained broken-circuit Bonferroni inequality

This lemma is for any finite set X of distinct projective points over F_Q and any uniform r-by-N matrix (here r=3). Fix a total order on X. A circuit is an inclusion-minimal dependent set, and its broken circuit is the circuit with its least point removed. A subset is NBC if it contains no broken circuit. Every NBC set is independent. Let b_j count size-j NBC subsets of X.

For every nonnegative integer k,

    sum_(j=0)^k (-1)^j b_j Q^(-r j)

is a lower bound for P(X has no point in ker A) when k is odd, and an upper bound when k is even. Proof: for a particular kernel let Y=X intersect PG(ker A). If Y is empty, the alternating truncated NBC count of subsets of Y is 1. Otherwise let y be its least point. Every NBC subset B of Y not containing y remains NBC after adjoining y. For if a broken circuit D is created, it contains y, and the deleted minimum point z of its circuit is strictly less than y. Since z belongs to the F_Q-span of D, it is in Y, contradiction. Pair every NBC B not containing y of size <=k-1 with B union {y}; all paired terms cancel. The only possible remainder consists of size-k NBC subsets not containing y, each with sign (-1)^k. This proves the pointwise inequality. Taking expectation uses independence of every NBC subset. No approximation by independent random events has been assumed.

In particular, to lower bound b_j it suffices to find independent subsets B of X whose span meets X exactly in B: such subsets contain no broken circuit, because a deleted circuit point would be another point of X in their span, and cannot already be in B by independence.

## 3. Good subsets with no additional low-rank point in their span

For a rank-two point x, let T(x) denote the scalar-equivalence class of its two-dimensional F_q-coordinate span in F_Q. This is independent of choice of representative. Call an ordered tuple of j rank-two points good if:
* their rational supports P_1,...,P_j are in direct sum;
* their types T(x_i) are pairwise distinct.

It is independent over F_Q because the rational direct sum remains direct on scalar extension. Express a nonzero vector in its span as w=sum_i c_i x_i with fixed representatives. By a rational invertible change of coordinates sending bases of the P_i to disjoint coordinate blocks, the coordinate span of w is exactly the sum of the spaces c_i T_i, where T_i is the actual coordinate span of the chosen representative. Each nonzero block has dimension two. If at least two blocks are nonzero, the sum has dimension at least three, since two two-dimensional spaces cannot coincide unless their scalar-equivalence types agree. Thus every point of rank at most two in this span is one of the chosen points. Good sets are NBC in every ordering.

For j independent uniform draws from X_2 (with replacement), supports are independent and uniform among rational two-spaces. Given a previous span of dimension <=2i, the probability a new random support intersects it nontrivially is at most the expected number of common rational lines,

    ((q^(2i)-1)/(q-1)) (q^2-1)/(q^N-1).

The equality for each fixed line's containment probability follows by double counting incidence of lines and two-spaces. Summing over i=1,...,j-1 gives a union bound for failure of directness.

In each rational support, normalized slopes a range uniformly over F_Q minus F_q. Two types coincide precisely when their slopes belong to the same PGL_2(q)-orbit, by change of rational basis in the two-dimensional coordinate span and scalar normalization. Every orbit size is at most g=q(q^2-1). The collision probability for any pair is at most g/(Q-q), also when the supports differ, because the slope distributions are independent of their chosen rational supports.

Consequently, with epsilon_0=epsilon_1=0 and for j>=2,

    epsilon_j=(q+1)/(q^N-1) sum_(i=1)^(j-1)(q^(2i)-1)
              + binom(j,2) g/(Q-q),

we have for the NBC counts of X_1 union X_2

    (n2^j/j!)(1-epsilon_j) <= b_j <= (n1+n2)^j/j!.

The lower bound holds even if its right factor is negative. Ordered good tuples have distinct points and each underlying good set has j! orders. The upper bound counts all ordered tuples. No independence of kernel events for intersecting supports is asserted.

## 4. Quantitative existence for N=m+3

Write L=L_3, K=2 ceil(2L)-1. For all m>=3, lambda_2<=L and lambda_1<=q^3/((q-1)Q^2)<=1. By Sections 2-3, for odd K the avoidance probability is at least

    sum_(j=0)^K (-1)^j lambda_2^j/j!
      - sum_(j even <=K) epsilon_j lambda_2^j/j!
      - sum_(j odd <=K) ((lambda_1+lambda_2)^j-lambda_2^j)/j!
    >= exp(-lambda_2) - lambda_2^(K+1)/(K+1)!
      - exp(lambda_2)(epsilon_K+2lambda_1).

The first error follows from Taylor's theorem for exp(-x) on [0,lambda_2] with derivatives bounded in absolute value by 1. The last uses monotonicity of epsilon_j and exp(lambda_1)-1<=2lambda_1 for 0<=lambda_1<=1.

Let t=K+1=2 ceil(2L)>=4L. The elementary factorial bound t! >= (t/e)^t (integrate log x on [1,t]) implies

    L^t/t! <= (eL/t)^t <= exp(-4L(log 4-1)) <= exp(-L)/4.

For the last inequality, L>=q^2 and in fact L>=32/3 (q=2 minimum; for q>=4 use q^2>=16 and q=3 directly), and 4(log 4-1)>3/2. For t>=4L the exponent t log(eL/t) is decreasing. Thus the Taylor error is at most one quarter of exp(-L).

The geometric sum estimate q^N-1>=q^N/2 gives

    (q+1)/(q^N-1) sum_(i=1)^(K-1)(q^(2i)-1)
      <= 2 q^(2K-N)/(q-1)
      <= 2 q^(2K-3)/Q.

Since Q-q>=Q/2, the type-collision part is <=K^2 g/Q. For K>=6, K^2<=2^(2K-6)<=q^(2K-6) (verify K=6 and induct), so this part is <=q^(2K-3)/Q. Also 2lambda_1<=q^(2K-3)/Q, using m>=3 and K>=6. Hence epsilon_K+2lambda_1 <=4 q^(2K-3)/Q.

If m>=M(q), then q^(m-2K+3)>=16 exp(2L); hence

    exp(L)(epsilon_K+2lambda_1) <= exp(-L)/4.

The avoidance probability is therefore at least exp(-L)/2 >0. By Section 1 the desired scattered subspace exists. It spans F_Q^3 because otherwise U and aU for a outside F_q would be disjoint rational subspaces of dimension m+3 in an ambient rational space of dimension at most 2m. This is impossible by the dimension formula.

The cutoff is O(q^2): L/q^2 ->1, K=4L+O(1), so M(q)=(8+o(1))q^2. The proof holds for every integer m meeting the cutoff, not just odd m or degrees with a particular divisor. It is an existence proof, not an efficient search algorithm for those parameters.

## 5. Poisson limit, including geometric interpretation

For each fixed j,q,s, epsilon_j ->0 and lambda_1 ->0, lambda_2 ->L_s, so the bounds of Section 3 imply b_j p^j -> L_s^j/j!. Alternating upper and lower bounds from Section 2 then give avoidance probability tending to exp(-L_s), by first fixing the truncation and then taking its degree to infinity.

For the full distribution let Z=|X intersect PG(ker A)|. Independently retain each point of X with probability u in [0,1], making a random set X'. Conditional on A, the probability that no retained point lies in its kernel is (1-u)^Z. Apply the NBC inequalities to X' using the inherited total order. Any good subset of X remains NBC when retained in X', because its span meets the entire original X in exactly itself. The expected number b'_j of NBC subsets of X' is therefore squeezed between u^j n2^j(1-epsilon_j)/j! and u^j(n1+n2)^j/j!. Since the random thinning is independent of A, the preceding squeeze now gives

    E[(1-u)^Z] -> exp(-u L_s),  0<=u<=1.

This proves weak convergence to Poisson(L_s): the means lambda_1+lambda_2 are bounded, so the laws on nonnegative integers are tight by Markov. Any subsequential weak limit has probability generating function exp((z-1)L_s) on z in (0,1), hence its coefficients are uniquely the Poisson probabilities by uniqueness of power series. In fact convergence in total variation follows from pointwise probabilities and tightness. Rank-one points occur with probability at most lambda_1=o(1), so the conclusion also holds for the rank-two count and under injectivity.

Under injectivity, every rational two-space P whose image lies in a single F_Q-line yields exactly one rank-two kernel point with support P: restriction of A to P_Q has F_Q-rank one, and its one-dimensional kernel is not rational. The converse was proved in Section 1. Thus rank-two count equals the stated sum over line weights. For fixed q,s the probability of some weight >=3 tends to zero: union bound over the [N choose 3]_q rational three-spaces; for a specified space the restriction matrix is uniform 3-by-3 over F_Q, with rank<=1 probability at most (1+(Q^3-1)^2/(Q-1))/Q^9=O(Q^-4). Since [N choose 3]_q=O_q(q^(3N))=O_(q,s)(Q^3), the union bound is O_(q,s)(Q^-1). Conditional injectivity has probability tending to 1. Hence the number of weight-two points itself tends to Poisson(L_s).

## 6. Generalization: critical window of rank-metric codes

Fix q, integers r>=h>=2, and an integer s. Put c=r-h+1 and let m tend to infinity through any residue class with a=c m mod h constant, 0<=a<h. Set N=floor(c m/h)+s. For a uniform r-by-N matrix A over F_Q, the number Z_h of projective kernel points with q-rank <=h converges to Poisson(mu), where

    mu=q^(h s-a-h^2) / product_(i=1)^h(1-q^(-i)).

In particular a uniform F_Q-linear code of length N, codimension r, has minimum rank distance >=h+1 with probability tending to exp(-mu). Here conditioning on full row rank changes no limit, since failure probability is at most (Q^r-1)Q^(-N) by union bound on nonzero linear combinations of rows. Full row rank kernels are uniform among codimension-r subspaces.

Proof: the exact number n_j of rank-j projective points is

    [N choose j]_q product_(i=1)^(j-1)(Q-q^i).

For each rational support, count ordered independent j-tuples of coordinate coefficients in F_Q and divide by Q-1. Thus n_h Q^(-r) ->mu using the Gaussian binomial product, and for j<h the corresponding expectation is O_(q,r,h,s)(Q^((j-h)(r+1)/h))=o(1). Repeat Section 3 with supports of dimension h and scalar-equivalence types of h-dimensional coefficient spaces. For any fixed number k of draws, probability of support nondirectness tends to zero by the same rational-line incidence bound with q^h-1 in place of q^2-1 and q^(hi)-1 for previous span. The number of projective full-rank coefficient tuples per support is product_(i=1)^(h-1)(Q-q^i), tending to infinity because h>=2. For each type, its tuples arise from ordered F_q-bases of a fixed h-space by scalar multiplication and normalization, so the number of projective tuples of that type is at most |GL_h(q)|/(q-1), independent of m. Therefore the type-collision probability tends to zero. A tuple with direct supports and distinct types has span meeting the low-rank point set only in itself, because a sum of two different h-dimensional scaled coefficient spaces has dimension >h. Apply the exact NBC inequalities and independent thinning as before, with p=Q^(-r), and lower-rank contribution o(1). This proves the assertion. The case h=1 is excluded: scalar-equivalence types then do not disperse.

## Scope, priority, and next tasks

Source odd-degree problem: Borello–Polverino–Zullo, arXiv:2604.02004v1, Corollary 3.5, Remark 4.4 and Section 6. The earlier repository analytic bound was 3(q^3+q^2+q+1)+5. This manuscript improves the general fixed-s=3 field-size dependence and supplies a distribution theorem, but does not close odd m coprime to 3 below the new cutoff (nor smaller q cases already handled by other methods). No distinct original-problem count increment.

Scoped searches on 2026-12-01 for rank-metric random extension-field-linear codes, critical density, Poisson laws, and scattered-subspace probability found general density results (Gruica et al., Densities of codes of various linearity degrees in translation-invariant metric spaces, Designs Codes Cryptogr., DOI 10.1007/s10623-023-01236-2), Hamming minimum-weight Poisson results, and the 2026 probabilistic maximum h-scattered construction arXiv:2610.32737 (search abstract, full text not retrieved). They did not identify this precise growing-length fixed-redundancy critical-window law or cutoff; historical priority is not established. Independent review should check the NBC thinning argument, type-orbit count, cutoff constants, and literature overlap. The proof is self-contained and does not rely on any unverified theorem from these references.

Potential further improvements: sharpen odd truncation and even error sum; seek explicit small-m constructions, especially m=7 for q>=5. The general Poisson result is a density theorem, not a practical random-search success guarantee when q is large (limiting success probability decays like exp(-q^2) at s=3).
