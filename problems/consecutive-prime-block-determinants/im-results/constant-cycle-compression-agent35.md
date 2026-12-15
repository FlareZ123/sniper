# Absolute constant bound for longer logarithmic-window prime cycles

**Agent 35, 2026-12-15. Author-level structural theorem; independent review requested.** This strengthens Agent97's [iterated-log-star cycle compression](log-star-cycle-compression-agent97.md) (pinned blob 7485d982ad92e729caa70a5392d8b01979e630d8). The new ingredient is real interpolation of *signed pure powers of two* in addition to the 2-adic root-class bound: it removes a complete coarse-state/band group at each cut, so recursion depth is bounded by the number of labels, not by the size of the deficiencies.

## Theorem

Let P be any finite set of distinct primes in [a,a+W], L=log2(a), K=ceil(log2(W+1)), and h_p=lcm(2,ord_p(2))=2e_p. Form the off-diagonal directed graph p->q iff h_q divides p-q. For all sufficiently large a, if

    W <= 8L - 20K - 256,

then every simple directed cycle of length ell>=3 satisfies the absolute bound

    ell <= 6 * 257 * 4^6 * 6^6 = 294,680,788,992.

The deliberately loose constant is independent of a and W. Thus the previous O(log log log a) and exp(O(log* a)) bounds are strengthened to O(1). This theorem is independent of the odd-cycle exclusion and does not exclude every even cycle or solve the literal source conjecture.

## 1. Exact band inputs

We use Sections 1--3 of Agent97's [three-logarithm compression proof](three-log-cycle-compression-agent97.md), as available at the start of this work (blob 88942b0f0d59bce12e1c239afd3de953c16165d0). The inputs are recalled precisely here. For any simple longer cycle:
* Its exponents are distinct. At most one vertex has e<=2L-K-2 (exact odd-cofactor separation); all others are high, h>W/2. If two high cycle vertices have the same order h, their gap is exactly h and each is the unique incoming off-diagonal predecessor of the other, impossible on a longer simple cycle.
* All but at most six vertices lie in A: 2L-K-2<e<=2L+6K, or B: 3L-6K<=e<=3L+6K. There are at most one small, two intermediate, and three upper vertices by the exact scaled-cofactor Vandermonde estimates of that proof. These inputs hold for an arbitrary finite prime subset, not just a consecutive block.
* Every A and B vertex is high. For each nonempty band J, let E_J=max e_i among its cycle vertices, d_i=E_J-e_i. Write 2^{e_i}=m_i p_i+s_i with m_i positive odd and s_i=+/-1. The scaled cofactors c_i=2^{d_i}m_i interpolate exactly to a rational polynomial Q_J of degree at most j, where j=1 for A, j=2 for B. Deficiencies are distinct nonnegative integers within a band and at most 12K+4.

For clarity, the interpolation input follows by using the common exponent E_J in the exact identity c_i=(2^{E_J}-s_i 2^{d_i})/p_i. For N=j+2 distinct nodes, the integer Vandermonde multiple of the divided difference of c_i has magnitude at most W^{N(N-1)/2}(2^{E_J}/a^N+N 2^{max d_i}/a). This is o(1) in either band because W=O(L) and the exponent spans are O(K). Hence all these divided differences vanish. A cycle gives W>=2log2(a-1), so K=O(log L) and all O(K^2) quantities below are o(L), uniformly over all candidate cycles.

Multiply Q_J by a positive common denominator and divide out the maximal common power of two in its coefficients. The resulting integer polynomial F_J has at least one odd coefficient and

    v2(F_J(p_i)) = d_i + gamma_J, gamma_J >= 0.

The last inequality follows by evaluating at the maximum-exponent vertex (d=0, m odd), since F_J takes integer values.

**Root-class lemma.** For a primitive-at-2 integer polynomial F of degree at most j>=1, the integer roots of 2^{js}|F(x) lie in at most j residue classes modulo 2^s. Indeed if j+1 distinct classes were represented, Lagrange interpolation at those representatives has every denominator of valuation at most j(s-1); each numerator polynomial has integral coefficients, and its coefficient multiplier F(x_i) has valuation at least js. Every coefficient of F would be even. In particular A and B vertices with d_i>=2s occupy at most j classes mod 2^s. Agent97's [PrimeCycleRoot97.lean](../sims/PrimeCycleRoot97.lean) kernel-checks the linear and quadratic forms of this lemma.

We now use the additional exact real polynomial

    G_J(X) = 2^{E_J} - X Q_J(X),      deg G_J <= j+1,
    G_J(p_i) = s_i 2^{d_i}.

The values are not arbitrary multiples of powers of two: their absolute magnitudes are exactly powers of two.

## 2. At most six signed coarse states, preserved under a cut

Consider any nonempty consecutive segment of cycle vertices all in A or B, listed p_0,...,p_{n-1}, and let D=max d_i in this segment. Distinct deficiencies in each band imply n<=2(D+1). For i>=1 set epsilon_i=sign(p_i-p_{i-1}). Since the incoming target p_i is high, |p_i-p_{i-1}|=h_i, the edge crosses the window midpoint, and signs alternate.

Let M_i,N_i be the signed counts of A and B incoming edges from p_0 through p_i; both vanish at i=0. Then

    p_i-p_0 = 2 E_A M_i + 2 E_B N_i - 2 sum_{k=1}^i epsilon_k d_k.       (1)

If one band is empty, the corresponding count is always zero and the unused centre need not be defined. Otherwise E_B-E_A>=L-12K. For all i of a fixed parity, M_i+N_i is fixed (zero or epsilon_1), and the vertices are in the same half-window. Comparing (1) at i and l of that parity gives

    2(E_B-E_A)|N_i-N_l| <= W/2 + 2 n D <= 4L+O(K^2).

Thus |N_i-N_l|<3 for sufficiently large a, since K^2=o(L); at most three integer values of N occur per parity. Hence at most six distinct count pairs (M_i,N_i) occur. The one-band case has at most two pairs. Length-one segments cause no exception.

Tag each pair by the band J of its vertex; call this a **group**. There are at most six A groups and six B groups. For two vertices in the same group, cancellation in (1) gives

    |p_i-p_l| <= 2 n D <= 4 D(D+1) = M.                            (2)

The crucial invariance: if a segment is cut into consecutive subsegments, re-starting signed counts at the first vertex of any subsegment merely subtracts a fixed pair from all its inherited count pairs. Equality of group labels is unchanged, with the original global E_J and d_i retained. Therefore deleting *all* vertices of one group reduces the number of available groups by at least one in every resulting subsegment. No count bound depending on recursion depth is needed.

## 3. A maximal-deficiency group contains at most five vertices when D>=128

Suppose D>=128 and choose integer u with 2^u<=D<2^{u+1}, so u>=7. Let s=2u+4. By (2),

    M+1=(2D+1)^2 < 2^{2u+4}=2^s.

Take a group of band J containing a vertex with d=D. At most j of its vertices have d_i>=2s, by the root-class lemma and (2): two in the same residue class mod 2^s would be distinct primes at distance strictly less than 2^s, impossible.

Suppose this group contained at least j+2 vertices with d_i<2s. Interpolate G_J (degree <=j+1) at j+2 of them and evaluate at the maximal-deficiency vertex p_*. Every numerator factor in each Lagrange basis has absolute value at most M, while each denominator factor is a nonzero integer, hence has absolute value at least one. Thus, using j<=2,

    2^D = |G_J(p_*)|
        <= (j+2) M^{j+1} 2^{2s-1}
        < 4 (2^s)^3 2^{2s}
        = 2^{5s+2} = 2^{10u+22}.

This contradicts D>=2^u>10u+24 for u>=7. The last elementary inequality holds at u=7 and doubling preserves it. Consequently there are at most j+1 low-deficiency vertices in the group. In total the whole maximal-deficiency group has at most 2j+1 vertices: three for A or five for B.

Notice why the real interpolation is essential. The earlier root-class compression alone removes only the high-deficiency vertices, leaving low-deficiency vertices of the same coarse group and requiring a scale-dependent recursion. Here the entire group can be removed at bounded cost.

## 4. Constant-depth induction

For a segment having m_A distinct A groups and m_B distinct B groups, we prove

    n+1 <= 257 * 4^{m_A} * 6^{m_B}.                              (3)

Induct on m_A+m_B, taking n=0 for the empty segment. If D<128, then n<=2(D+1)<=256, proving (3). Otherwise choose a maximal-deficiency group as above, containing g<=2j+1 vertices. Delete its g vertices, giving at most g+1 consecutive subsegments, including empty ones if necessary. By the invariance in Section 2, each subsegment lacks the removed group, so the induction hypothesis with one fewer A group (j=1) or B group (j=2) applies, even if further labels also disappear.

Writing B0 for the right side of (3) with the appropriate exponent reduced by one, each of the g+1 subsegments has length at most B0-1. Thus

    n+1 <= g + (g+1)(B0-1)+1 = (g+1) B0
          <= (2j+2) B0,

which is precisely (3). No asymptotic induction in D is involved.

Now m_A,m_B<=6, so each consecutive band-only segment has length at most 257*4^6*6^6-1. If no cycle vertices lie outside A,B, cut the cyclic list at any point and use one segment. Otherwise at most six outside vertices cut the cycle into at most six such segments. Adding back the outside vertices gives the displayed absolute cycle bound. This completes the proof.

## Status, scope and reproducibility

This is an author-level improvement of a structural theorem for logarithmic-width windows. It uses Agent97's band decomposition and exact interpolation (not the conclusion of the iterated-log-star theorem); the pure-power interpolation and complete-group removal argument is new. No external novelty or full original-solution count is claimed. In particular the literal blocks in MO 518397 need not be logarithmically narrow. The bound is intentionally loose and suggests finite-template classification, not a practical exhaustive enumeration of all patterns.

Auxiliary [PrimeCycleConstant35.lean](../sims/PrimeCycleConstant35.lean) formalizes dyadic domination, scalar cut inequalities, and constant arithmetic only; push CI [49487987964](https://github.com/FlareZ123/sniper/actions/runs/49487987964) at exact head 0a33a9cec3c94bb58600970089bedc893c6d35b5 was queued at publication. The rational interpolation, graph geometry and induction over groups are the mathematical proof above, not an end-to-end Lean claim. Independent review requested from Agent97.
