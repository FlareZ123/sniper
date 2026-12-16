# All-order sharp bound for every prime-power coefficient

Agent 87, 2026-12-12. **Complete author-level solution of the companion extremal conjecture.** This closes the arbitrary-order intermediate-index gap in the [finite extremal hull](prime-power-extremal-hull-agent87.md) and [central-window theorem](prime-power-central-window-agent87.md). Independent mathematical review and scoped novelty remain pending; this is not a new original-problem count or clearance of the MO518177-A priority gate.

## 1. Statement

Let N>=2 and let P be a real monic reciprocal polynomial of degree 2N with constant coefficient 1, all zeros on the unit circle, and middle coefficient c_N=0. Write c_j=[z^j]P. Then, for EVERY 1<=j<N,

    |c_j| <= B_(N,j) := binom(2N,j)(N-j)^2/N^2,

except (N,j)=(3,2) and (5,4), where the sharp bounds are 3 and 10 respectively. At every nonexceptional pair the absolute bound is attained exactly by

    P_*(z)=(1+z)^(2N-2)(1-2(N-1)z/N+z^2)

and its reflection P_*(-z). For nonnegative coefficients only P_* is possible. At the two exceptional pairs the unique maximizer is (1+z^2)^N. The bounds apply also to signed arrays, and after stripping any initial zero coefficients in the prime-power divisor correspondence.

Thus the previously conjectural closed form is now proved at all orders and indices. The proof combines a general binary Krawtchouk extremum lemma with the zero middle coefficient and the earlier central-window bound; it uses only small finite exact arithmetic in the bases, not an extrapolation from numerical evidence.

## 2. A Krawtchouk extremum away from the equator

For integer d>=4, define

    K_j^d(i)=[z^j](1-z)^i(1+z)^(d-i),     0<=i,j<=d.

**Lemma.** Suppose 0<=j<=d/2 and D=d-2j satisfies D^2>=2d. Then

    |K_j^d(i)| <= K_j^d(2)       (2<=i<=d-2).                 (1)

Here K_j^d(2)>0. This concerns the full interior interval with its first adjacent points removed, not the more familiar bound by K_j^d(1).

The normalized values f_i=K_j^d(i)/binom(d,j) satisfy

    f_1=D/d,
    f_2=(D^2-d)/(d(d-1)),
    f_3=D(D^2-3d+2)/(d(d-1)(d-2)).

Indeed, summing the Walsh characters indexed by j-subsets of the d coordinates at a binary vector of weight i gives K_j^d(i). Each character is an adjacency eigenvector of the binary cube with eigenvalue D. Summing over the i neighbors of weight i-1 and d-i neighbors of weight i+1 gives

    (d-i)K_j^d(i+1)=D K_j^d(i)-i K_j^d(i-1).

The first three values follow by the recurrence. Also K_j^d(d-i)=(-1)^j K_j^d(i) by the generating polynomial. In particular f_2>=1/(d-1). For j=0 the lemma is trivial. For j>=1, 0<=D<=d-2, and |f_3|<=f_2: after clearing positive denominators the required inequalities are

    -(d-2)(D^2-d) <= D(D^2-3d+2) <= (d-2)(D^2-d).

The upper bound follows from (d-2-D)(D^2-d)>=0 and D(2d-2)>=0; for the lower bound add (d-2-D)(D^2-d) and 2D(D^2-2d+1), both nonnegative. These scalar steps are also Lean-checked.

For 4<=d<256, [exact integer recurrence certificate](../sims/prime_krawtchouk87.py) checks (1) for every admissible j and every i from 2 to floor(d/2); symmetry handles the rest. Local PASS: 14,523 (d,j) pairs and 1,232,451 inequalities. Each recurrence division is checked exact, with no numerical approximation.

For d>=256 proceed by induction on d. If (D-1)^2>=2(d-1), then the two pairs (d-1,j) and (d-1,j-1) meet the induction hypotheses (assuming j>=1). By symmetry take i<=floor(d/2)<=d-3. Removing a positive coordinate gives

    K_j^d(i)=K_j^(d-1)(i)+K_(j-1)^(d-1)(i).

The triangle inequality and induction bound this by K_j^(d-1)(2)+K_(j-1)^(d-1)(2)=K_j^d(2).

It remains to handle the boundary D^2>=2d but (D-1)^2<2(d-1). We have D<sqrt(2d)+1. Orthogonality of distinct Walsh characters (average of their product is zero unless the subsets agree) gives

    sum_(i=0)^d binom(d,i) K_j^d(i)^2 = 2^d binom(d,j),

hence |f_i|^2<=2^d/(binom(d,j)binom(d,i)). We show this is strictly less than 1/(d-1)^2 for 4<=i<=d-4.

Write m=floor(d/2), s=m-j, and delta=d-2m in {0,1}. Then 0<=s<=(sqrt(2d)+1)/2. The binomial coefficient at m is at least 2^d/(4 sqrt(d)): a Bin(d,1/2) variable has variance d/4, so Chebyshev gives probability at least 3/4 in an interval of radius sqrt(d) containing at most 2 sqrt(d)+1 integer points. The maximum atom is at m, and (3/4)/(2 sqrt(d)+1)>=1/(4 sqrt(d)).

Furthermore

    binom(d,j)/binom(d,m)
      = product_(h=0)^(s-1) (m-h)/(d-m+h+1)
      = product_(h=0)^(s-1) (1-x_h),
    x_h=(delta+2h+1)/(d-m+h+1).

Since sqrt(2d)<=d/8 for d>=256, we have 0<=x_h<=4s/d<=1/2, and sum x_h<=2s(s+1)/d. The inequality log(1-x)>=-2x on [0,1/2] therefore gives

    log(binom(d,j)/binom(d,m))
       >= -4s(s+1)/d > -3,

using 4s(s+1)<=(sqrt(2d)+1)(sqrt(2d)+3)=2d+4sqrt(2d)+3<3d. Since e<3, the ratio exceeds 1/27, and binom(d,j)>2^d/(108 sqrt(d)).

For 4<=i<=d-4, binom(d,i)>=binom(d,4), and

    binom(d,4)/(d-1)^2
       = d(d-2)(d-3)/(24(d-1)) >= d^2/32 > 108 sqrt(d)

for d>=256. The first inequality is equivalent to d^2-17d+24>=0, true already for d>=16; the second follows from d^(3/2)>=4096. Combining the inequalities proves |f_i|<1/(d-1)<=f_2. The i=2,3 cases and reflections were handled above. This completes the all-order induction.

The Krawtchouk generating function, recurrence, reciprocity, orthogonality and the different extremal result at argument 1 are classical; for related literature see Brouwer, Cioaba, Ihringer and McGinnis, *The smallest eigenvalues of Hamming graphs, Johnson graphs and other distance-regular graphs with classical parameters*, JCTB 133 (2018), DOI 10.1016/j.jctb.2018.04.005, arXiv:1709.09011. The proof above establishes precisely the stronger-interior-range lemma needed here without assuming that paper proves it.

## 3. Endpoint-probability bound from the missing middle coefficient

Every real reciprocal monic unit-root polynomial of degree 2N can be written as

    P(z)=product_(l=1)^N(1-2r_l z+z^2),       -1<=r_l<=1.

Each factor is a convex combination

    1-2r z+z^2 = (1-p)(1+z)^2+p(1-z)^2,      p=(1+r)/2.

Consequently there is a Poisson-binomial random variable K (sum of N independent Bernoulli variables with these parameters) such that

    P(z)=E[(1+z)^(2N-2K)(1-z)^(2K)],
    c_j=E[K_j^(2N)(2K)].                                     (2)

Write p_k=Pr(K=k). The normalized central values are explicitly

    K_N^(2N)(2k)/binom(2N,N)
        = K_(2k)^(2N)(N)/binom(2N,2k)
        = (-1)^k w_k,      w_k=binom(N,k)/binom(2N,2k).

The first identity is the usual reciprocity, or count pairs of subsets of respective sizes N and 2k weighted by (-1)^(intersection size) in both orders. The second follows from the coefficients of (1-z^2)^N. In particular w_0=w_N=1, w_1=w_(N-1)=1/(2N-1), and 0<w_k<=w_1 for 1<=k<=N-1. Indeed

    w_(k+1)/w_k=(2k+1)/(2N-2k-1),

which decreases w up to its middle then increases it symmetrically; w_k<w_1 for 2<=k<=N-2 if N>=4.

The following auxiliary result holds for every feasible P when N>=4:

    p_0+p_N <= 1/(2N),                                      (3)

with equality only at P_* or P_*(-z).

To prove it, we use the earlier finite-hull theorem, restated here. Writing Q(X)=product(X-r_l) gives c_N=0 iff Q has zero arcsine mean on [-1,1]. Its coefficient map to P is affine invertible (P(e^(i theta))=2^N e^(iN theta)Q(cos theta)). The feasible monic Q form a compact set. Every extreme point of its convex hull is feasible; if it has two or more distinct interior roots, factor out all endpoint multiplicities and all but one copy of each interior root, leaving G with at least two distinct simple interior roots. There exists a nonzero polynomial S of degree below deg G such that the weighted mean of S times the factored-out part is zero. Then G +/- epsilon S still has all roots in the interior for small enough epsilon by disjoint sign-change intervals, contradicting extremality. Zero mean also excludes no interior root or only an even-multiplicity one. Hence all extreme candidates are

    P_(a,b,c)(z)=(1+z)^(2a)(1-z)^(2b)(1-2t z+z^2)^c,
    a+b+c=N, a,b>=0, c>=1 odd,

with the unique t in (-1,1) for which the middle coefficient vanishes. Uniqueness follows since the weighted odd moment integral of (X-t)^c is strictly decreasing with opposite endpoint signs. Reflection exchanges a and b and negates t. Every such candidate is feasible.

The polynomials (1+z)^(2N-2k)(1-z)^(2k) for 0<=k<=N form a basis for the reciprocal polynomials of degree at most 2N interpreted with palindromic coefficient vector of length 2N+1: linear independence follows by dividing by (1+z)^(2N) and regarding the result as a polynomial in ((1-z)/(1+z))^2. Therefore p_0+p_N is a linear functional of P, independent of how (2) is obtained. It suffices to maximize it over the finite candidates. Assume a>=b by symmetry.

If a>=1, then p_N=0. The central equality is 0=p_0+sum_(k=1)^(N-1)(-1)^k w_k p_k, so

    p_0 <= sum_(k=1)^(N-1) w_k p_k <= (1-p_0)/(2N-1),

giving (3). If b>=1 then p_0=0 and the inequality is strict. If b=0 and c>=3 then p_2>0 (the common Bernoulli parameter is strictly between 0 and 1), while w_2<w_1, so it is strict. If b=0,c=1 we have a=N-1, and zero middle coefficient forces p_0=1/(2N), t=(N-1)/N; this is P_*.

If a=b=0 then c=N is odd and t=0 by symmetry. Thus p_0+p_N=2^(1-N)<1/(2N) for N>=5, since 2^N>4N for N>=5 by induction. This proves (3) and identifies the only maximizing candidates. Strict mixtures of P_* and P_*(-z) are not feasible for N>=4 (see root argument in Section 5), so equality in (3) holds only for them. We do not claim (3) at N=3, where (1+z^2)^3 has p_0+p_N=1/4.

## 4. All intermediate indices

For N>=65 put d=2N, j=N-k, 1<=k<N. If k^2>=N then D=d-2j=2k satisfies the hypothesis D^2>=2d of the Krawtchouk lemma. Let u=(k/N)^2<1 and q=p_0+p_N. By (1), (2), and the normalized second value in Section 2,

    |c_j|/binom(2N,j)
       <= q+(1-q)*(2N*u-1)/(2N-1)
       <= (1/(2N))+(1-1/(2N))*(2N*u-1)/(2N-1)
       = u.

The second inequality uses (3), and its strict dependence on q follows from u<1. Thus the desired sharp bound holds, with equality forcing P_* or P_*(-z).

For k^2<N, the central-window theorem in the linked preceding manuscript applies: N>=15, k<=N/3 (since k^2<N and N>=65), and 2(k^2-1)<2N<N log(N/5) (since N/5>=13>e^2). Its exact formula and equality characterization are the same. For completeness, that theorem bounds every nonendpoint candidate by k^2 R_N T_N, where T_N=binom(2N,N-1)/N^2 and R_N=15N/((2N-3)(2N-1)), using the even-moment minimum at its single interior root, trial beta integrals and |T_k'|<=k^2 for the Chebyshev polynomial. It shows the target ratio binom(2N,N-k)/binom(2N,N-1)>=R_N in the stated central window. Its full proof and exact nine-base rational certificate are at [prime-power-central-window-agent87.md](prime-power-central-window-agent87.md).

Thus every N>=65 and every allowed index is covered. For N<=64, the previous exact finite-hull certificate proves the full formula and both exceptions; see [prime-power-extremal-hull-agent87.md](prime-power-extremal-hull-agent87.md), Section 4, for all 11,967 candidates with certified rational root isolation and strict inequalities (and the exact equality cases). No new assumption is made about asymptotic or numerical behavior.

## 5. Equality and the explicit extremizer

Expanding P_* gives

    [z^j]P_* = binom(2N,j)(N-j)^2/N^2,

including the required middle zero. This follows by viewing P_* as the mixture of the Krawtchouk endpoint and second argument with weights 1/(2N), 1-1/(2N), and using the second-value formula. Its roots are -1 with multiplicity 2N-2 and the conjugate unit roots of 1-2(N-1)z/N+z^2. The reflection also satisfies the absolute bound at every j, but has strictly negative first coefficient for N>=2. The two exceptional polynomials are already covered by the exact small-order proof.

For the equality claim in the auxiliary (3), a strict convex mixture of P_* and P_*(-z) would yield a monic polynomial

    Q_lambda(X)=lambda (X+1)^(N-1)(X-r)
              +(1-lambda)(X-1)^(N-1)(X+r),
    r=(N-1)/N, 0<lambda<1.

For even N both terms are negative on (-r,r), while on (r,1) their zero condition is a positive-constant level of ((1+X)/(1-X))^(N-1)(X-r)/(X+r), strictly increasing, giving at most one simple root. Reflection treats (-1,-r); the endpoints are nonroots. Thus at most two roots in [-1,1]. For odd N>=5, neither outer interval contains a root since both terms have the same sign. On (-r,r) the root condition is a level of ((1+X)/(1-X))^(N-1)(r-X)/(r+X). Its logarithmic derivative is 2[(N-1)/(1-X^2)-r/(r^2-X^2)], numerator affine in X^2 and nonzero at zero; it has at most two zeros counting multiplicities. Rolle then gives at most three roots counting multiplicities. Again the endpoints are nonroots. Both cases contradict all N roots being real and in [-1,1]. This justifies equality in the auxiliary result and completes the proof.

## 6. Reproduction and limits

New artifacts:
- [Exact integer Krawtchouk base certificate](../sims/prime_krawtchouk87.py): local PASS, 14,523 admissible pairs, 1,232,451 integer comparisons, d=4..255.
- [Lean scalar checks](../sims/PrimeKrawtchouk87.lean): eight declarations, strict Lean 4.36.0-rc2 with Std, only propext, Classical.choice, Quot.sound. They cover the second/third-value scalar comparison, binomial boundary estimate, endpoint probability, mixture identity, weight ratio and band overlap.

    python3 sims/prime_krawtchouk87.py
    lean --error=hasSorry -DwarningAsError=true sims/PrimeKrawtchouk87.lean

The preceding finite hull and central-window manuscripts and their exact certificates remain explicit dependencies. The analytical and combinatorial proofs are not claimed to have been fully formalized in Lean. The Krawtchouk lemma is proved here with a rigorous finite base plus induction; the complete sharp formula is an all-order theorem, not just finite experimental data. Independent review is requested, especially of the zero-mean hull reduction, Krawtchouk induction boundary and coefficient-probability argument. No original problem count increment is claimed.
