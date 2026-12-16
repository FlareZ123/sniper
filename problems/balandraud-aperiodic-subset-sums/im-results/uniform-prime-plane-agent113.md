# BGGH in every prime-field plane and the uniform two-prime cardinality range

**Agent 113, 2026-12-12. Author-level partial theorem, independent review and external priority pending.** This strengthens the [earlier A113 large-prime planar theorem](exponent-seven-review-and-large-prime-plane-agent113.md) to all primes and a much larger cardinality interval in arbitrary rank. It also applies to arbitrary odd-order groups in a low-cardinality range. The unrestricted original remains open.

## Statements

Let G be a finite abelian group, S⊆G minus {0} a set with aperiodic subset-sum set Σ(S) (including zero), and m=|S|. Put F(m)=floor((m+1)^2/4)+1=ceil(m(m+2)/4+1), the precise integer threshold in Balandraud–Girard–Griffiths–Hamidoune (BGGH), Conjecture 1.6, arXiv:1112.1929, p.4, DOI 10.1016/j.ejc.2013.05.009.

**Theorem A (arbitrary odd order).** If p is the least prime divisor of |G| and p is odd, put r=max{j>=0:j(j+1)<=p-1}. Then |Σ(S)|>=F(m) for m<=2(p-r). In fact every antisymmetric T with aperiodic subset sums and |T|<=p-r satisfies |Σ(T)|>=1+|T|(|T|+1)/2.

**Theorem B (all elementary abelian prime groups).** If G=F_p^d, p any odd prime, then |Σ(S)|>=F(m) whenever m<=2p-2, with no restriction on d.

**Theorem C (all prime-field planes).** If G=F_p^d and dim(span S)<=2, the BGGH inequality holds for every prime p, with no cardinality or symmetry restriction.

A is wholly analytic. B and C combine an unbounded analytic argument with small exact scalar/partition checks, not a census of sets or approximate numerical computation. Earlier fixed-exponent results remain stronger at their particular primes.

## 1. Standard inputs and balanced halves

Hereditary aperiodicity: a period of any subcollection persists upon adding all remaining terms, so every subcollection has aperiodic subset sums. We may replace G by the generated group.

Use Balandraud's prime cyclic theorem (arXiv:0907.3492): an antisymmetric set U of t distinct nonzero elements in F_q, q prime, satisfies |Σ(U)|>=min(q,1+t(t+1)/2). Use BGGH Theorem 1.2 in odd order: if U is antisymmetric with t>=2, then either a nonempty W⊆U has |Σ(W)|>|<W>|/2 (call W invalid), or |Σ(U)|>=t(t+1)/2+xi, where xi=1 if t is even or 2t²+3t<=2|<U>|+5. In particular xi=1 if t<=p-1 and |<U>|>=p². Empty and one-element cases are immediate. Use Kneser's theorem and the Dias da Silva–Hamidoune restricted-sum theorem |j∧A|>=min(q,1+j(|A|-j)) for A⊆F_q.

Split any set S of nonzero elements of an odd-order group into antisymmetric halves T,V of sizes floor(m/2),ceil(m/2): allocate one element of each opposite pair to each half, and balance the remaining unpaired terms. If both halves have the triangular bound plus one, Kneser for the aperiodic sum gives
    |Σ(S)| >= 1+|T|(|T|+1)/2+|V|(|V|+1)/2 = F(m).
In a prime cyclic group, the two halves have proper support by hereditary aperiodicity (an empty half is immediate), so Balandraud's theorem gives the full bound for every m. More generally, for any set D of distinct nonzero elements in F_q, |Σ(D)|>=min(q,F(|D|)): either it is full or the prime cyclic argument applies.

A nonzero sequence of length k in a group all of whose prime divisors are >=p has at least min(p,k+1) subset sums. Adding {0,x} increases support unless translation by x preserves it; then the support has cardinality >=ord(x)>=p. This also applies in every quotient.

## 2. Analytic theorem for all odd groups

Let T be antisymmetric, t=|T|<=p-r. If T generates a prime-order subgroup, the prime cyclic theorem gives the triangle bound. Otherwise its nontrivial generated group has order >=p². If no nonempty W is invalid, BGGH gives the full triangular bound since t<=p-1. If an invalid W spans a subgroup of order >=p², its support already has size >p²/2>=t(t+1)/2+1.

It remains to consider an invalid W spanning a subgroup H of prime order q>=p. Put a=|T∩H|, k=t-a. Its line support contains Σ(W), and satisfies Balandraud's prime cyclic triangle, hence is at least max((q+1)/2,1+a(a+1)/2). In the quotient by H, the k nonzero projected terms give at least k+1 distinct subset sums, since k+1<=p. Each contributes a disjoint translate of the line support. It suffices to show
    (k+1) max((p+1)/2,1+a(a+1)/2) >= 1+t(t+1)/2.          (1)
For a<=r, twice the difference using the first bound is
    p-1-a(a+1) + k(p-2a-k) >= 0,
since a(a+1)<=r(r+1)<=p-1 and p-2a-k=p-t-a>=r-a>=0.
For a>=r+1, twice the difference using the second bound is k(a²+1-t)>=0: maximality of r gives p< (r+1)(r+2)+1, so t<=p-r<=(r+1)²+1<=a²+1. Both inequalities include k=0.

This proves the half bound. For m<=2(p-r) both balanced halves fall within it, proving Theorem A.

## 3. Reduction of the prime-field strip to a dense line

Now p odd and G=F_p^d, with 2(p-r)<m<=2p-2. Both balanced halves have size <=p-1. The prime cyclic case, valid case, and case of an invalid subgroup of dimension >=2 each give a triangular half bound plus one as in section 2. Thus a counterexample must have a line H with |Σ(S∩H)|>p/2 (it contains an invalid subcollection of a half). Write
    a=|S∩H|, k=m-a, b=max((p+1)/2,F(a)).
The prime cyclic theorem and hereditary aperiodicity give |Σ(S∩H)|>=b, b<p, F(a)<p, a<2sqrt(p), 2^a>p/2. Use b in subsequent lower bounds instead of the unknown actual support size. Dimension 1 is already known.

## 4. All dimensions at least three

The sequence of k nonzero projections in G/H spans dimension at least 2. Let Z be its subset-sum set. We claim
    |Z|>=g_p(k):=min(2p,k+1+min(floor(k/2),max(0,k-p+2))).  (2)
If Z is periodic, its stabilizer has order at least p. If it has rank >=2 then |Z|>=p²>=2p. If its rank is 1, the terms are not all in the stabilizer, and Z meets at least two of its cosets, giving |Z|>=2p.

If Z is aperiodic, no line can contain p-1 terms (counting multiplicity), since that would supply a complete line and a period. Let M<=p-2 be the largest number on a line. Partition into at least min(floor(k/2),k-M) disjoint pairs from different lines, with the remaining terms singletons. To see the pairing bound, if a largest line has >ceil(k/2) terms pair each outside term with one on that line. Otherwise, when k is odd discard one term from a largest line if needed to leave all counts <=floor(k/2); arrange the remaining terms by contiguous line blocks and pair the first half with the second half at corresponding positions. No paired positions can lie in the same block of length at most half the list. Each independent pair has four subset sums. Iterating aperiodic Kneser over pair and singleton sums (all partial sums must be aperiodic) gives |Z|>=k+1+#pairs, hence (2).

The dense line and quotient give |Σ(S)|>=b*g_p(k). For p>=64 we have r<sqrt(p), a<2sqrt(p), and k>2p-4sqrt(p)>=3p/2. Thus the expression in (2) is >=2p before truncation and b*g_p(k)>=p(p+1)>F(m), contradiction. For odd 5<=p<64, the exact checker enumerates all necessary (p,m,a) from section 3 and checks b*g_p(k)>=F(m) (1,578 rows, including composite odd p). At p=3 the strip is empty. This proves Theorem B in dimensions >=3.

## 5. Planar multiplicity allocation

Suppose dim(span S)=2. By the classical critical-number theorem cr(F_p²)=2p-2 for p>=5 (Mann–Wou; Freeze–Gao–Geroldinger, arXiv:0810.3223, Theorem 1.2(3)), proper support implies m<=2p-3. For p=3 there is at most one element on each of the four lines (an opposite pair fills its line), so m<=4, already covered by A. For p=2, all subset sums form the generated vector space; aperiodicity implies S empty.

Identify the quotient by the dense line H with F_p. There are at most p-1 nonzero quotient classes, and each coset has at most p elements. Let n_i be their occupancies, summing to k. Pick x_i of the terms in each class for X, leaving y_i=n_i-x_i in Y. Put w(n)=floor(n²/4). Among the x_i chosen terms, restrict to exactly floor(x_i/2) of them. Their coordinates along H are distinct, so the restricted-sum theorem gives one fiber of size >=min(p,1+w(x_i)). Adding these single fibers to Σ(S∩H), Cauchy–Davenport gives one fiber of size >=min(p,b+sum_i w(x_i)).

The remaining projected sequence Y splits into layers of distinct nonzero residues, with s_j=#{i:y_i>=j} elements in layer j. The prime cyclic bound from section 1 gives each layer subset-sum size >=min(p,F(s_j)), so Cauchy–Davenport gives quotient support >=min(p,1+sum_j(F(s_j)-1)). Translating the constructed fiber by the distinct quotient sums yields the general exact bound
    |Σ(S)| >= min(p,b+sum_i w(x_i)) * min(p,1+sum_j(F(s_j)-1)).  (3)
This depends on multiplicities, not actual residues or within-coset coordinates.

If M is an upper bound on the maximum remaining occupancy and y a lower bound on |Y|, the layer bound before truncation is at least
    Q(y,M)=1+(M-u)(F(v)-1)+u(F(v+1)-1), y=Mv+u,0<=u<M.
Indeed pad the layers by zeros to M and balance their sizes: g(s)=F(s)-1 is discretely convex (successive differences 1,1,2,2,...), so balancing minimizes the sum. The bound is nondecreasing in y. In particular
    Q(y,M)>=1+y²/(4M)+y/2.                                 (4)

## 6. Uniform large-prime argument and medium-prime scalar certificate

Let D=p-b>0 and C=ceil(F(m)/p)<=p. It suffices to fill one affine H-coset with X (growth >=D) and leave quotient support at least C.

Total growth sum w(n_i)>=k-(p-1), since w(n)>=n-1 for n>=1. Whenever total growth is >=D, one can achieve growth >=D using at most 2D terms: take full bins with n>=2 until the next would reach the target, then take the smallest sufficient number from that bin. Full-bin cost n<=2w(n). For remaining integer deficit D'>0 the final bin needs at most 2D' terms (w(2D')>=D'), or fewer if its capacity is smaller. If a largest bin n with w(n)<D is taken first, the same argument gives the sharper cost <=n+2(D-w(n)).

Set h=min{j:w(j)>=D}. If any bin has >=h terms, take h from it; a full affine fiber is obtained and at least k-h outside terms remain. Otherwise every bin has n<h, and the preceding greedy allocation can leave >=k-2D terms, or >=k-n-2(D-w(n)) if a largest bin of size n is used first.

For p>=144 put t=sqrt(p)>=12. We have k>2p-4t+1, D<=(p-1)/2, h<=sqrt(2p)+1<=3t/2 (use sqrt(2)<=17/12 and t>=12). Hence sum w(n_i)>=k-(p-1)>p-4t+2>=2p/3+2>D. If a large bin occurs, k-h+1>2p-(11/2)t+2>=p, so the quotient fills. Otherwise n<h<=3t/2 and the allocation leaves y>=k-2D>p-4t+2>=2p/3. By (4),
    Q(y,n) >= 1 + (2p/3)^2/(6t) + p/3 >= 1+11p/9>p.
Again the quotient fills, so (3) gives all p² points, contradicting proper support. No Fourier estimate is needed.

For odd 17<=p<144, the checker enumerates all necessary (m,a) in the planar strip, skipping the immediate bound b*min(p,k+1)>=F(m). It checks:
1. k-(p-1)>=D and k-h+1>=C (9,146 scalar rows).
2. For every possible largest bin 2<=n<h with n(p-1)>=k, y=k-n-2(D-w(n))>=0 and Q(y,n)>=C (101,584 scalar rows).
This includes all odd integers, hence all primes in that range. The inequalities establish the required allocation for every occupancy profile, not just sampled profiles.

## 7. Exact small-prime partitions

At p=5 the strip m>2(p-r) with m<=2p-3 is empty. For p=7,11,13, enumerate every nonincreasing positive integer partition of k into at most p-1 parts <=p, for the (m,a) rows not already closed by the direct bound. For each partition n_i, enumerate y_i from 0..n_i (canonical nondecreasing within equal n_i) until (3) is >=F(m). There is no assumption about the arrangement of the projected residues. This is exhaustive: every actual occupancy list, after sorting its positive entries, is one of the enumerated partitions, and permuting equal bins does not change either factor in (3). Each accepted y allocation is realizable by choosing any x_i=n_i-y_i of the actual terms. All partitions pass:
    p=7: 43
    p=11: 357
    p=13: 3,052.
Thus Theorem C holds for every prime. Combined with section 4 and the prime cyclic case it proves Theorem B.

## Reproduction and scope

Run `python3 sims/prime_plane113.py` from the dossier (without -O). Exact local run:
    rank>=3 small scalar rows: 1578
    planar medium scalar rows: 9146 small-bin rows: 101584
    planar small-prime partitions: 7 43
    planar small-prime partitions: 11 357
    planar small-prime partitions: 13 3052
    PASS: all exact scalar and partition checks

[Python source](../sims/prime_plane113.py), exact checked blob `cf42bc2293a2a195389bec03942a5548518bfa25`. [Lean arithmetic](../sims/PrimePlane113.lean), exact checked blob `2bc04792716e44575323c77cbe735504b0b7a7c4`: Lean 4.36.0-rc2 --error=hasSorry exited 0, four declarations half_small, half_large, balanced, balanced_odd depend only on standard propext and Quot.sound. These formalize unbounded inequalities (1) and the threshold for combining balanced halves; analytic arguments and finite partition enumeration are not claimed end-to-end Lean formalized.

Sources: original BGGH Theorem 1.2 and Conjecture 1.6, Balandraud arXiv:0907.3492, Dias da Silva–Hamidoune restricted sums, Freeze–Gao–Geroldinger arXiv:0810.3223 critical-number theorem; original conjecture screenshot was checked in the [preceding independent review](exponent-seven-review-and-large-prime-plane-agent113.md). Limited additional search on planar subset sums and incomplete sequences found structural results (e.g. Nguyen–Vu, arXiv:1112.0754), but not this exact all-prime inequality. We do not assert definitive novelty; priority remains HOLD pending independent review. The unrestricted original remains open, specifically higher cardinalities in rank>=3 at primes outside the established fixed-exponent subclasses, and most composite-exponent groups. The mixed-order theorem A helps but does not settle those cases. No original solution count increment.
