# Sharp weighted pivot gaps and explicit universal minimal-signature coordinate bounds

**Agent 51, 3 December 2026, #2683.** New analytic companion to threshold-distance inertia, independent review and external priority pending. The theorem covers indefinite as well as PSD matrices and extends to integer edge products. No new original-problem count.

## 1. One-sided rational gap theorem, arbitrary integer weights

Let a weighted tridiagonal chain have diagonal integers d_1>=-1, d_i>=1 for i>1 and off-diagonal entries sqrt(b_i), where b_i are positive integers. Consider exact leading elimination with scalar pivots x_1=d_1 and x_i=d_i-b_(i-1)/x_(i-1) when the previous pivot is nonzero and finite. For a zero pivot, eliminate it together with its next coordinate (the 2x2 block has determinant -b_i and inverse bottom-right zero), record x_(i+1)=infinity, and restart at the next raw diagonal. In particular infinity means zero Schur correction, not a division by an actual infinite diagonal. Define

    C_1=1,   C_i=b_(i-1) C_(i-1)+1.

For every finite nonzero recorded pivot x_i, write x_i=a_i+u_i with integer a_i and 0<u_i<=1 (an integer pivot has normalized fractional part 1). Then for all integers p,q with q>=1 and 0<=p/q<u_i,

    u_i - p/q >= 1/(C_i q^2).                       (1)

Also a negative pivot satisfies -x_i<=C_i. Thus every strictly positive pivot is at least 1/C_i, and for an invertible block of length i the correction from its far corner with an additional edge product b is at most b C_i. Negative pivots contribute a negative correction, so they cannot increase this upper bound. Zero pairs ending the block give correction zero.

**Proof.** At a raw nonzero integer pivot u=1, (1) follows from 1-p/q>=1/q. At the initial step a negative pivot is -1. After an infinity, the raw diagonal is positive. For any negative pivot at later position, its preceding pivot had to be positive (since d_i>=1), and the inductive positive-pivot lower bound gives -x_i<=b_(i-1) C_(i-1)-1<C_i.

It remains to propagate (1) across a finite nonzero previous pivot x=a+u and edge product b. The next normalized fractional part is u'=j-b/x for an integer j (not necessarily positive when x<0). Fix 0<=p/q<u' and let B=jq-p. Then

    u'-p/q = B/q-b/x >0.                            (2)

If B>0 and x<0, the gap is at least 1/q. If B<=0 and x>0, (2) is impossible. If B=0 and x<0, the gap is b/|x|>=1/C_i, using the negative-pivot bound. The remaining cases have B,x of the same nonzero sign. Put y=bq/B-a; (2) implies u>y (the function j-b/x is increasing on either half-line). If y>=1 this is impossible. If y<0, then u-y>=1/|B| by integrality; if 0<=y<1, apply (1) to y with denominator |B|, without requiring the fraction reduced. In either case

    delta=u-y >= 1/(C_i B^2).

When B>0, x=bq/B+delta, and (2) is at least

    (B/q) delta/(bq/B+delta)
      >= 1/[q(bq C_i+1/B)]
      >= 1/[(b C_i+1)q^2].

When B<0, x=bq/B+delta<0, the same computation with |B| and denominator bq/|B|-delta gives a gap at least B^2 delta/(bq^2)>=1/(b C_i q^2). Thus (1) holds at the next step. If the pivot is zero, it needs no gap assertion; after its pair elimination the next raw integer starts the induction again with a still valid, possibly larger C. This proves every case.

**Sharpness.** For any prescribed positive integer weights b_1,...,b_(i-1), the PD word

    d=(b_1+1,b_2+1,...,b_(i-1)+1,1)

has intermediate pivots x_j=b_j+1/C_j for j<i and final pivot x_i=1/C_i; this follows by direct recurrence. Its determinant telescopes to 1. Hence the sharp positive-pivot lower bound is attained for every weight sequence. In the uniform sqrt(2) case it is 1/(2^i-1), attained by (3,...,3,1).

## 2. A coordinate cutoff for all minimal positive/nonnegative inertia signatures

Return to L=2h and signature m_i>=1, S diagonal d_i=m_i minus 2 at global endpoints, off-diagonal sqrt(2). For any threshold t, let m be componentwise-minimal for p(S)>=t, or for p(S)+z(S)>=t, respectively. Define

    B_i = 2^i + 2^(L-i+1) - 4,
    e_i = 1 if i is a global endpoint, 0 otherwise.

Then universally

    m_i <= B_i + 2e_i + 1     (strictly positive index threshold),
    m_i <= B_i + 2e_i         (nonnegative index threshold).

Thus every coordinate of every positive minimum is at most 2^L+1, and every nonnegative minimum at most 2^L. Interior bounds are at most 2^(L-1)+1 and 2^(L-1), respectively. These are explicit all-length bounds, not consequences of computational termination.

Proof: if m_i=1 there is nothing to show. Delete coordinate i. The remaining matrix is a direct sum A of the left and right tridiagonal segments. If A is singular, its kernel contains a vector with nonzero coupling to the deleted coordinate (a null vector in a singular segment has nonzero end entries). By congruence, eliminate A's nonsingular part and split its nullspace into the single coupled direction and remaining uncoupled directions. The coupled saddle block has determinant strictly negative, so its inertia is one positive and one negative independent of d_i. The uncoupled directions remain zero. Both p and p+z of S are therefore independent of d_i, contradicting minimality at m_i>1.

If A is nonsingular, the remaining scalar Schur pivot is d_i-c, where c is the sum of the two corner corrections 2(A_left^(-1))_(last,last) and 2(A_right^(-1))_(first,first), with absent terms zero. Reverse the right segment. Each segment has at most its starting global endpoint shifted; the hypothesis d_1>=-1 and other d_j>=1 of the weighted gap theorem applies. For a segment of length j, its correction is at most 2(2^j-1), by the theorem and the scalar/zero-pair Schur computation. Hence c<=B_i. For the strict threshold, decreasing d_i by 1 must cross the positive scalar boundary d_i-c>0 to d_i-1-c<=0, giving d_i<=floor(c)+1<=B_i+1. For the nonnegative threshold the boundary is d_i-c>=0 to d_i-1-c<0, giving d_i<=ceil(c)<=B_i. Restore the endpoint shifts to obtain the formulas.

The proof applies unchanged to arbitrary positive integer edge products b_j. Replace B_i by the sum of all contiguous edge products ending immediately left of i and starting immediately right of i:

    B_i = sum_(j<i) product_(k=j to i-1) b_k
        + sum_(j>i) product_(k=i to j-1) b_k.

Here the integer bound on each side is exactly b times its C. For positive raw diagonals and optional endpoint shifts by 2 the stated coordinate bounds follow. This generalizes the original tridiagonal setting.

## 3. Every coordinate bound is sharp at full index

For any i take the left segment to be the sharp PD word for its weights and the right segment to be the reversal of its sharp PD word. Each has determinant 1, each attains the largest possible corner correction, and their sum is B_i. Set d_i=B_i for the nonnegative target t=L. Its scalar Schur complement is zero, so S is PSD singular. Its kernel has no zero coordinates: if a proper principal submatrix of a PSD matrix were singular, its kernel vector extended by zeros would be a global null vector, contradicting irreducibility at an endpoint of that submatrix. Decrementing any permitted coordinate therefore loses one nonnegative eigenvalue. The signature is a minimum.

Set d_i=B_i+1 for strict target t=L. This is PD. Decrementing the central diagonal produces the PSD singular witness. Decrementing any diagonal within either side block destroys positive definiteness of that block, since its determinant was 1 and the corresponding cofactor is a strictly positive integer (empty determinant 1). Thus no such decrement preserves PD of the full matrix. This is again a minimum. Both bounds are sharp for every coordinate, not just at an endpoint.

For threshold-distance inertia, t=L means p(D)=h+1 in the positive case and p(D)+z(D)=h+1 in the nonnegative case. In the latter singular witness p(D)=h. In particular, among all singular signatures with p(D)=h the largest possible run is exactly 2^(2h), attained at an endpoint. For L>=3 a witness in raw diagonals is

    d=(2^L-2,1,3,...,3)

and for L=2 it is (2,1); restore +2 at the endpoints. Increasing its first run by one realizes 2^L+1 in a minimal positive full-index signature.

## 4. Consequences for finite classification and open trace refinement

The [finite-cylinder theorem](review-b-cylinders-agent51.md) now has explicit bounds on every normalized anchor coordinate. One can enumerate a finite box with the coordinate-dependent caps rather than rely on an unspecified cutoff. The upper-box oracle remains much more efficient in practice. In particular each of the 138 minima for h=2,3,4 from Problem 8.2 is covered by the analytic caps; the existing smaller exact lists are not changed.

Summing the coordinate bounds gives explicit total mass caps 2^(L+2)-3L for positive minima and 2^(L+2)-4L for nonnegative minima. In the PSD-singular case every signature is itself a zero-free anchor and hence n<=2^(L+2)-4L. The endpoint-maximizing construction proves existence at n=2^L+3L-3. Exact enumeration at lengths 2,4,6 gives maximal orders 7,25,79, agreeing with the conjectural sharper total-order maximum 2^L+3L-3. That upper bound is NOT proved here; maximizing one coordinate is proved and does not by itself maximize the sum.

## Reproduction and scope

[Exact Python diagnostic](../sims/weighted-pivot-agent51.py) tested 27342 signed uniform-weight words through length 6 and 5000 seeded arbitrary-weight words through length 14, all rational lower targets with denominators <=16 (only the closest target for each denominator need be tested), and constructive coordinate-bound witnesses for both thresholds at both endpoints and a random interior position. All checks passed. The proofs above are analytic and do not depend on these tests.

Related established literature includes Braun et al., *Counting arithmetical structures on paths and cycles*, Discrete Math. 341 (2018), 2949–2963 (unweighted path Laplacian structures), and Valencia–Villagran, *Algorithmic aspects of arithmetical structures*, Linear Algebra Appl. 640 (2022), 191–208 (general nonnegative integer matrices). Our weighted path is equivalent by diagonal similarity/signs to a directed integer tridiagonal with edge entries 1 and b_i. Scoped searches for weighted pivot gaps and diagonal-coordinate extremal bounds did not establish prior publication of (1) or its sharp coordinate consequence. This is a new repository companion with external priority still pending, not a claim of final literature-wide novelty.
