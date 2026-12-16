# Exact weight-transfer thresholds and union classification

Agent 126 — 2026-12-13. Author-level companion to Karp–Vishnyakova, arXiv:2509.13897v1, Open Problem 1 and Vishnyakova, arXiv:2608.03723v1, Open Problems 1.3, 1.5, 1.10–1.12. This is not a complete fixed-weight characterization and is not an original-question count. Independent review requested.

## 1. Statements

Use the source's map L_a(x falling k)=(a)_k t^k, a>0, where x falling k=x(x-1)...(x-k+1) and (a)_k=a(a+1)...(a+k-1). For a nonzero polynomial P of degree m, call it a-admissible if L_a(P) has every root in [-1,0], including multiplicities. Define U_{<=n}(a) to include all such P of degree at most n (nonzero constants allowed). Write T_{a,b}=L_b L_a^{-1}; it is diagonal on t^k with multiplier (b)_k/(a)_k.

**Theorem A (sharp universal transfer).** For n>=1 and a,b>0, put d=b-a. Then

    U_{<=n}(a) subset U_{<=n}(b)
    iff d is a nonnegative integer or d >= n-1.

The same criterion holds if only exact degree n is considered. For n>=2, the weaker requirement that every degree-at-most-n a-admissible polynomial have a real-rooted L_b(P), without the interval restriction, holds iff

    d is a nonnegative integer or d >= n-2.

In this weaker regime T_{a,b} in fact preserves all real-rooted polynomials of degree at most n. For n=1 this weaker property always holds. Failure of either criterion has an explicit exact-degree-n witness P(x)=(x+a)_n/(a)_n.

**Theorem B (which inputs work for at least one weight).** Write P(x)=sum c_k x falling k, l=min{k:c_k !=0}, and D(P)(t)=sum c_k t^k (so c_k=Delta^k P(0)/k!). Then

    there exists a>0 with P a-admissible
    iff every root of t^(-l)D(P)(t) is simple and strictly negative.

The constant case is vacuous. In fact if the condition holds, P is a-admissible for every sufficiently large a. The same union is obtained if one only requires all L_a(P) roots real nonpositive, with no bound on their magnitudes. If one instead requires strict negativity, add l=0. Thus the union over weights is completely characterized by a weight-independent polynomial with a simple-root requirement, not merely an inverse parametrization of the admissible output.

**Theorem C (weight sets).** Let A(P)={a>0:P is a-admissible}, m=deg(P)-l. If m=0, A(P)=(0,infinity). Otherwise if A(P) is nonempty it is relatively closed, contains a ray, and can be found by a finite root-isolation procedure using at most m(m+1)/2 distinct critical weights in (0,infinity). In particular it has finitely many components. For every n>=1 and a>0 there exist degree-n P for which A(P) has at least n different connected components with nonempty interior. The exact witness in Theorem A has weight set

    A((x+a)_n/(a)_n) = {a,a+1,...,a+n-2} union [a+n-1,infinity),

where the finite set is empty for n=1. Hence even for one fixed polynomial a-admissibility need not be monotone under fractional increases of a. A universal transfer argument cannot establish the remaining fractional nesting of the shifted-power endpoints.

## 2. Complete elementary symbol zero census

Let

    H_n(y;a,b) = sum_{k=0}^n (-1)^k binom(n,k)(b)_k/(a)_k y^k.

This is the terminating Gauss polynomial 2F1(-n,b;a;y), and J_n(t)=H_n(-t)=T_{a,b}((1+t)^n). For a,b>0, every coefficient of H_n(-t) is positive. There are no roots of H_n on (-infinity,0], and its leading coefficient has sign (-1)^n.

Direct coefficient comparison (including the top degree cancellation) gives

    H_n' = -nb/a H_{n-1}(y;a+1,b+1),
    y(1-y)H_n'' + [a-(b-n+1)y]H_n' + nb H_n = 0.             (1)

The first identity is immediate from the ratio of adjacent coefficients. For the second, the coefficient of y^k reduces to (k+1)(a+k) h_{k+1}+(n-k)(b+k)h_k=0, where h_k denotes the coefficient and h_{n+1}=0.

The endpoint identity H_n(1)=(-d)_n/(a)_n follows by induction from Pascal's rule: if S_n(a,b)=H_n(1), then S_n=S_{n-1}(a,b)-(b/a)S_{n-1}(a+1,b+1), and the two inductive terms combine by the factor a+n-1-b. Thus

    H_n^(j)(1)=(-1)^j n falling j (b)_j (-d)_{n-j}/(a)_n.   (2)

Every root other than 0 or 1 is simple, including complex roots: if a root z away from those points had multiplicity >=2, the lowest-order nonzero term of (1) at z would be the H_n'' term with nonzero factor z(1-z), impossible. H_n(0)=1.

If d is a nonnegative integer, define r=min(n,d). Then H_n has r distinct roots in (0,1), and the remaining n-r roots are at 1. Otherwise define r=min(n,max(0,floor(d)+1)). Then H_n has exactly r simple roots in (0,1), no root at 1, exactly (n-r) mod 2 simple roots in (1,infinity), and all remaining roots are nonreal.

Proof of the interior count by induction simultaneously for all a,b with fixed d. The n=0 polynomial is 1. The derivative in (1) has the claimed number s of interior roots by induction; these are simple. Its initial sign is negative. At each critical point u in (0,1), (1) yields H_n(u)=-u(1-u) H_n''(u)/(nb). Consequently the first minimum is negative, the next maximum positive, and the signs alternate: the i-th extremum has sign (-1)^i. Starting with H_n(0)=1, exactly s roots occur before the last critical point, one in each strictly monotone segment. With s=0 interpret this as no roots counted yet and initial value positive. In the last strictly monotone segment:
* if n is at most r's unrestricted cutoff, then s=n-1 and H_n(1) has sign (-1)^n, opposite the last extremal (or initial) sign, giving one additional interior root;
* otherwise s=r and the endpoint either has sign (-1)^r (nonintegral or negative d) or is zero (nonnegative integral d). Monotonicity then gives no additional interior root.

For integer d>=0, (2) gives multiplicity max(0,n-d) at 1; degree exhaustion completes that case. For other d, (2) has nonzero endpoint value with sign (-1)^r. On (1,infinity), (1) gives H_n''(u)=nb H_n(u)/(u(u-1)) at a critical point. Thus a positive local maximum or a negative local minimum is impossible. Two distinct roots in (1,infinity) would enclose an extremum of one of these types (all roots there are simple), so there is at most one. Since the sign at infinity is (-1)^n, there is exactly one iff n-r is odd. This proves the claimed census, with nonreal count n-r-((n-r) mod 2). No orthogonality or asymptotic approximation is needed.

## 3. From the symbol to every input: proof of A

The interval property of J_n is now equivalent to d in the displayed set of Theorem A. Necessity follows by choosing Q=(1+t)^n in the L_a-coordinate: its inverse is P=(x+a)_n/(a)_n, by the falling/rising binomial identity, also equation (11) in the August source. For the real-rootedness-only property, the census gives exactly the weaker condition for n>=2; when d<0, r=0 and n>=2, at least two roots are nonreal. For degree one there is always one negative real root of J_1.

For sufficiency of real-rootedness use the classical finite Pólya–Schur criterion: a real diagonal operator on degree-at-most-n polynomials with symbol sum binom(n,k) gamma_k t^k preserves real-rootedness if the symbol has all roots real and of one sign. Here gamma_k=(b)_k/(a)_k>0 and the census puts all the real symbol roots on the negative axis. This establishes preservation for every real-rooted input of the bounded degree. This classical criterion is the only external theorem used in A.

To prove the stronger interval restriction, assume the interval criterion for n. It also holds for every m<=n. Let Q be a monic polynomial of degree m with roots in [-1,0], Q=product_i(t+r_i), 0<=r_i<=1. Expand each factor as (1-r_i)t+r_i(t+1). This expresses Q as a convex combination of t^j(t+1)^(m-j), j=0,...,m. By differentiating the symbol J_m, or comparing coefficients,

    T_{a,b}[t^j(t+1)^(m-j)] = t^j J_m^(j)(t)/(m falling j).

The J_m roots lie in [-1,0] and so do the roots of its derivatives by Rolle's theorem (including repeated endpoints). Each image has degree m with the same positive leading coefficient gamma_m. It follows that all these images have positive sign for t>0 and sign (-1)^m for t<-1. Their convex combination has the same signs there. By real-rootedness already proved, all roots lie in [-1,0]. A nonzero scalar factor does not affect the conclusion. This works also for m=0.

For the strictly negative finite numerator convention of the 2025 source, Q's roots at -1 mean degree loss of the numerator under the Möbius map; Q's roots at 0 are excluded by nonzero constant term. If one requires a numerator of full positive degree, necessity remains by replacing Q=(1+t)^n by product_i(t+r_i) with distinct r_i strictly between 0 and 1 and sufficiently close to 1. Any root outside the closed interval has positive distance from it and survives a sufficiently small perturbation (continuity of the polynomial root multiset). Thus endpoint/vacuity conventions do not hide the obstruction.

## 4. Strict inverse weighting and proof of B

For a>0 define S_a(sum q_k t^k)=sum q_k t^k/(a)_k. We prove by induction on degree that if Q has all its roots nonpositive real, then S_a(Q) has all roots nonpositive real and all nonzero roots simple. We may normalize positive leading coefficient.

The exact identities are

    S_a((t+r)Q)=r S_a(Q)+(t/a) S_{a+1}(Q),
    S_a(Q)=S_{a+1}(Q)+(t/a) S_{a+1}'(Q).                      (3)

The first follows from (a)_{k+1}=a(a+1)_k and the second from (a+1)_k/(a)_k=(a+k)/a. Constants initialize the induction. If r=0 the first identity merely adds a zero root and shifts the parameter, preserving simplicity of all nonzero roots. For r>0 put S_{a+1}(Q)=t^l G(t), with G having only simple strictly negative roots and positive leading coefficient by induction. Combining (3),

    S_a((t+r)Q) = (t^l/a)[(t+r(a+l))G + r t G'].

If G has degree s>0, evaluate the bracket at its s negative roots. The signs alternate, and at its rightmost root the sign is negative. Its value at 0 is positive, while at minus infinity the sign is (-1)^(s+1), opposite to its sign (-1)^s at the leftmost root. The intermediate value theorem gives one root to the left of the leftmost root, one between each consecutive pair, and one between the last root and 0, exactly s+1 distinct negative roots. Degree exhaustion gives simplicity and no other roots. If G is constant the bracket has its single root at -r(a+l). This proves strict inverse weighting for all a>0 and all degrees.

If P is a-admissible, apply S_a to Q=L_a(P) to obtain D(P). This proves necessity, even when the interval condition on Q is weakened to nonpositive real roots only.

Conversely, suppose D(P)=t^l G(t) has all nonzero roots simple negative. Write m=deg G, d_j=c_{l+j}, u=a+l. Factoring L_a(P) gives

    L_a(P)(t) = (a)_l t^l G_u(t),
    G_u(t)=sum_{j=0}^m d_j (u)_j t^j,
    G_u(t/u) -> G(t) coefficientwise as u -> infinity.

Choose disjoint compact strictly negative intervals around the m simple roots of G, with opposite nonzero endpoint values. Uniform convergence on this finite sign grid gives one root of G_u(t/u) in each interval for all sufficiently large u; degree exhaustion gives all roots simple and negative. These intervals are bounded independently of u, so after dividing by u they lie in (-1,0) for all sufficiently large u. The m=0 case is immediate. The zero multiplicity l is fixed for all a>0. This proves B and the strict-negative variant.

A computable large-weight cutoff follows directly: let R be the largest absolute endpoint of the chosen grid, M=min |G(endpoint)|>0, C=max_grid sum_j |d_j t^j|. Since (u)_j/u^j <= exp(j(j-1)/(2u)), any u>R with C[exp(m(m-1)/(2u))-1]<M works. For m<=1 the bracket is zero and only the interval-radius bound is needed. This is an explicit constructive sufficient weight, not a test of the roots of L_a(P).

## 5. All weight components: proof of C

Relative closedness follows from fixed nonzero leading coefficient locally in a>0 and continuity of roots. The ray assertion follows from B; more quantitatively A implies that from any admissible a, every b>=a+n-1 is admissible, and so is a+k for each nonnegative integer k. Factoring t^l first improves this delay to m-1 when m>=1, using the parameter shift u=a+l.

For m>=1 with nonempty A(P), the polynomial G from Section 4 has all simple negative roots. Consider the two polynomial functions of u:

    B(u)=G_u(-1),       D(u)=disc_t(G_u(t)).

B has degree exactly m because d_m !=0. D is nonzero and of degree exactly m(m-1): the scaling identity disc(G_u(t/u))=u^(-m(m-1)) D(u) and the coefficientwise limit G imply that its leading coefficient is disc(G), which is nonzero. For m=1 use disc=1. In fact the degree bound on the positive critical discriminant values is only m(m-1)/2. To see this, reverse G_u to t^m G_u(1/t), whose leading coefficient is the fixed nonzero d_0. At u=-j, 0<=j<=m-2, this reversed polynomial has t^(m-j) as a factor because (u)_k=0 there for k>j. Its gcd with its derivative has degree at least m-j-1. Thus the resultant Sylvester matrix has nullity at least m-j-1 at u=-j (the degrees of the reversed polynomial and its derivative remain constant). A polynomial matrix with nullity r at a scalar point has determinant divisible by the r-th power of the corresponding linear factor: constant invertible row operations make r rows vanish at the point, and each of those rows contributes a factor. Discriminant of the reversed polynomial equals that of the original by the reciprocal-root formula and polynomial continuation. The reversed leading coefficient is constant, so the Sylvester determinant argument gives

    product_{j=0}^{m-2} (u+j)^(m-j-1) divides D(u).

The residual polynomial has degree m(m-1)/2. Since u=a+l>0, these removed factors contribute no critical positive weight. Together with B, there are at most m(m+1)/2 distinct values u>l where the residual discriminant or B vanishes. On each component of the complement, roots remain simple, none crosses -1, and none crosses 0 because d_0 is constant nonzero. Hence admissibility is constant there. Isolate these finitely many critical values, test one interior point per interval and test the critical points themselves. For rational or real-algebraic c_k, standard exact univariate real-root isolation and algebraic arithmetic implement this as a finite decision of the entire weight set. The prescription does not assume that the endpoint roots are simple. For arbitrary real coefficients it is a finite mathematical partition, not a claim of computability from arbitrary uncomputable reals.

For the explicit witness Q=(1+t)^n at weight a, the census gives the displayed exact set, including absence of b<a. For an interior-component construction, take Q=product_i(t+r_i) with 0<r_i<1 distinct and all sufficiently close to 1. Integer increments preserve simple strictly interior roots: T_{v,v+1}=1+(t/v)d/dt. At every root of a monic Q with simple roots in (-1,0), the image has alternating signs, negative at the rightmost root and positive at 0; the n-1 gaps and the last interval to 0 yield n distinct strictly interior roots. Iterate this for a+k, k=0,...,n-1. All these weights are therefore interior points of A(P), P=L_a^{-1}(Q). For the unperturbed Q=(1+t)^n, the n-1 intermediate weights a+k+1/2, k=0,...,n-2, all violate interval admissibility by the census. This violation is open in the coefficients. Take r_i close enough to 1 that all finitely many midpoint failures survive simultaneously. Thus the n interior points are in n distinct components with nonempty interior. No generic simplicity assumption at a critical weight is used.

## 6. Evidence, literature, limitations

Primary statements: https://arxiv.org/html/2509.13897v1 (Karp–Vishnyakova, September 2025, Open Problem 1; journal DOI 10.1016/j.laa.2026.06.024) and https://arxiv.org/html/2608.03723v1 (Anna Vishnyakova, August 4 2026, Definition 1.4 and Open Problems 1.3,1.5,1.10–1.12). The latter supplies the Möbius equivalence and Newton coefficient formulas. Cheng–Xin, arXiv:2611.17839v1 (November 13 2026), resolves the separate same-weight product closure question, not a weight-change theorem in its stated main results. The classical finite multiplier criterion and hypergeometric/Jacobi root theory are prior tools; in particular the symbol's root census should not be claimed as a new general Jacobi result. The application to the weight inclusion, strict inverse weighting, union characterization and exact weight-set structure is the contribution of this note. A scoped search on December 13 for weighted Eulerian admissibility, Karp–Vishnyakova characterization, and Pochhammer multiplier/weight changes found the source and related classical multiplier literature, but no exact matching union/transfer theorem. Full literature priority remains pending; the Cheng–Xin HTML was unavailable in the web tool, and its accessible abstract/summary was used only for the stated scope. No exhaustive novelty claim.

Reproduction: [weighted_admissibility126.py](../sims/weighted_admissibility126.py) uses standard-library rational Sturm arithmetic, not float roots. Local run checked 440 parameter/degree symbol cases including the ODE coefficients and all endpoint derivatives, 120 inverse strict-root cases, and explicit rational instances of n separated open components for n=2,...,7. The checks are supplementary to the all-degree proofs. Lean extraction timed out; the analytic argument is not formally verified. No complete source question is claimed solved, no count increment. Remaining task: fixed-a classification (especially with real-rooted input restrictions) and independent proof/priority assessment. In particular Theorem B gives a sharp weight-independent necessary condition, not sufficiency at a prescribed a.
