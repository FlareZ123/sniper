# Gap-product and orthant-compression inequalities (Agent 10, 2026-12-01)

Status: analytic companion candidate; independent review and scoped priority pending. No new original-problem count. This strengthens the interior critical-window bounds in [overlap-sensitive slices](overlap-slices-agent10.md).

## Theorem
Fix k>=2, let n,d->infinity with k^d/n->lambda in (0,infinity), and write B=b(P_n strong-power d), a=1/(2k), U=1/(2(k-1)), q=(k-1)/k, p=(k-2)/k. For each fixed integer j>=1 let Z~Binomial(j,p), and X_{k,j} be the unique positive solution of

    X - E[(X-2^Z)_+^(j+1)]/X^j = (j+1)q^j.                 (1)

Then liminf B/n >= min(U, a + (lambda/k) max(1,X_{k,j})). All j may be used simultaneously. In particular j=1 recovers the earlier explicit x_k; j=k-2 for k>=3 gives X>=(k-1)((k-1)/k)^(k-2), strictly improving the j=1 slope for k>=4. Thus saturation B/n->U holds for lambda>=1/(2(k-1)max(1,X)), and the stronger slopes apply throughout the interior, not just at saturation.

For k=2,3,4,5,6 the choices j=max(1,k-2) give X approximately 1, 1.414214, 1.718941, 2.057183, 2.413353; saturation thresholds respectively .5, .176777, .096959, .060763, .041436. These decimals are illustrative, not assumptions. As k->infinity, X_{k,k-2}/k->1/e, hence saturation thresholds are asymptotic to e/(2k^2). The j=1 thresholds alone are of order 1/k. The earlier overlap-slice theorem already gave thresholds of order 1/k^2; the present theorem upgrades that behavior to a linear lower-bound slope valid at every lambda. The binomial term also improves the old saturation inequality when X>2 and p>0.

## Compression lemma
In a product of j coordinate spaces, each coordinate consists of one or two disjoint rays (discrete positions starting at a common boundary). Suppose m coordinates have two rays, the rest one. Each box is a product of prefixes of the available rays, with total prefix length in each coordinate at most H_i for box i (the same integer bound H_i in every coordinate). Then the size of the union of any finite family of such boxes is at most the sum of the largest 2^m numbers H_i^j (or all numbers if fewer boxes).

Proof. Enlarge rays to unlimited rays and pad each coordinate of each box to total length H_i. Fix a two-ray coordinate of one box, all its other factors, and all other boxes. With a and H_i-a the prefix lengths on the two rays, for each fixed point y in its other factors the union of the other boxes intersects this coordinate in prefixes of lengths L(y),R(y). The new points contributed by this box over y are

    (a-L(y))_+ + (H_i-a-R(y))_+.

The sum over y is convex as a function of a in [0,H_i]; hence one endpoint gives at least the current union size. Replace by that endpoint. Repeat for every box and two-ray coordinate; the finitely many replacements never decrease union size. One-ray coordinates are padded to H_i. Every final box occupies a single sign orthant; in each orthant the boxes are nested, since each factor is a prefix of length H_i. Distinct orthants are disjoint. At most 2^m largest-box contributions are therefore needed. QED.

## Gap-product slices
Take a subsequence T=B with T/n->t<U. Prior periodic measure lower bound gives t>=a+lambda/k. Set M=k^d, s=2T-1, L=n-(k-1)s, G=s-L, b=1/2-(k-1)t, Delta=t-b=k(t-a), x=Delta/lambda>=1. For sufficiently large n, 0<L<s, L/n->2b>0 and G/n->2Delta>0. Partition each coordinate path into k cores C_i=[i s,i s+L-1], i=0,...,k-1, and k-1 intervening gaps of length G. Independently choose in each coordinate an offset uniform on {0,...,L-1} and put anchors at that offset in each core. A ball of radius r<T has interval length at most ell=2r+1<=s, so meets at most one anchor per coordinate.

Fix small delta>0, D=ceil(delta n)<L/2, and eta>0. Discard the O(delta n+1) balls with ell>s-2D. In a coordinate call an interval good if it meets at least L-D points of the union of cores. Such an interval meets only one core: if it meets two, it must span a gap G, and contains at most ell-G<=L-2D core points. In a bad coordinate the probability of hitting an anchor is <=1-D/L, because each eligible offset occurs at most once in an interval of length <=s. Thus a ball bad in at least eta*d coordinates hits a full anchor with probability <=(1-D/L)^(eta*d). Since T=O(n), some independent-offset outcome has o(n) inefficient anchor-containing balls; fix that outcome.

For any j-subset J of the coordinates, fix the other coordinates at arbitrary anchors. There are k^(d-j)=M/k^j such slices; require coverage only of products of the unions of the k-1 gaps in the free coordinates. Each slice has ((k-1)G)^j target points. Every ball meets at most one slice for a given J, contributing at most n^j. A ball without a full anchor can hit a slice only if every coordinate missing an anchor is free, a proportion at most j/d of the J's. Their average total contribution is o(n^(j+1)). The discarded top and inefficient anchor-containing balls contribute O(delta n^(j+1))+o(n^(j+1)). An efficient ball hits a bad free coordinate for at most j eta of the J's, whose average contribution is O(j eta n^(j+1)).

Group the remaining anchor-containing balls by their unique full anchor vector v. For each J, every retained ball in a group has good intervals in the free coordinates, meeting exactly the corresponding core, and its intersection with the gap target consists of prefixes of the adjacent gaps, starting at core boundaries. There is one adjacent gap at an endpoint core and two at an interior core. It cannot reach a nonadjacent gap without meeting another core. The total gap length in a free coordinate is <=ell-(L-D)<=H(r):=(ell-L)_++D. Apply the compression lemma within this group on the slice: if Z_v(J) free coordinates are interior cores, its union contributes at most the largest 2^Z_v(J) values H(r)^j among the retained group radii. For an upper bound use the ranks in the full group instead. Replacing H(r)^j by ((ell-L)_+)^j costs O_j(D n^(j-1)) per term and at most T terms total per J.

For typical anchors v the fraction of interior coordinates is p+o(1): under uniform counting of the M vectors this is the mean of d independent Bernoulli(p) indicators. More explicitly take tolerance epsilon>0; the fraction of atypical anchors is o(1) by Chebyshev (including p=0). Discard entire atypical groups, each contributing at most n^j to any given J, hence o(M n^j) average regardless of how many balls concentrate there. For each typical v, uniform J induces the hypergeometric distribution, within O_j(epsilon)+o(1) of Binomial(j,p) (sample j positions with replacement versus without replacement; collision probability <=j(j-1)/(2d)). Thus the h-th largest radius in each typical group contributes weight at most w_h=Pr(2^Z>=h)+O_j(epsilon)+o(1), h=1,...,2^j. There are at most M radii at each rank; the weights are decreasing, so rearrangement bounds the sum by assigning the top M global radii weight w_1, next M weight w_2, etc., stopping at T available radii. The total weight-error contribution is O_j(epsilon n^(j+1))+o(n^(j+1)), since actual balls are counted at most once per rank.

Divide the total target count by n^(j+1), use T/n->t, M/n->lambda, G/n->2Delta and L/n->2b, and take Riemann sums. Let delta,eta,epsilon tend to zero after the subsequence limit. With lower integrals clipped at b, this gives

    lambda (2q Delta)^j
      <= sum_{h=1}^{2^j} w_h integral_{max(b,t-h lambda)}^{max(b,t-(h-1)lambda)}
                               [2(u-b)]^j du.

Here b>0, so no fictitious negative radii are included. Substitute u-b=lambda y. The right side telescopes as an expectation over Z, and cancellation gives

    (j+1)(q x)^j <= x^(j+1) - E[(x-2^Z)_+^(j+1)].          (2)

This holds for every fixed j. For each c>0 the function x-(x-c)_+^(j+1)/x^j is continuous strictly increasing on x>0: it has derivative 1 for x<c, and 1-(1-c/x)^j(1+j c/x)>0 for x>c, by (1-z)^j(1+jz)<1 for 0<z<1. Its endpoint limits are 0 and (j+1)c. Hence the expectation has range (0,(j+1)(1+p)^j), strictly containing the right side (j+1)q^j, establishing unique X in (1). Equation (2) forces x>=X; the previous bound x>=1 and t=a+lambda x/k yield the theorem, with min(U,...) because limits >=U need no argument. Upper saturation U comes from the earlier (k-1)-cell covering.

For j=1 and 1<=x<=2, (2) reduces to x^2-(2/k)(x-1)^2>=2 q x; the equality root is 1+(sqrt(1+(k-2)^2)-1)/(k-2) for k>2, and 1 for k=2. For k>=4, j=k-2 gives X>=(k-1)q^(k-2); for k=4 this is 27/16>x_4, for k>=5 it exceeds 2 (k=5,6 directly; k>=7 use q^(k-2)>1/e). As k grows, this lower estimate X_0 satisfies X_0/k->1/e. At x=(1+epsilon)X_0 the correction term divided by x is bounded by Pr(2^Z<x), which tends to zero: j-Z has expectation 2j/k<=2, while 2^Z<x implies j-Z>=j-log_2 x->infinity. Markov's inequality suffices. Thus the left side of (1) at x=(1+epsilon)X_0 exceeds X_0 for large k, proving X/X_0->1.

Finally at t=U one has Delta=U, x=U/lambda. The previous overlap slice saturation test used only the Z=0 contribution in (2) there. The additional nonnegative contributions of Z>=1 in (1) are strictly positive if x>2 and p>0. This verifies the asserted improvement without treating decimal evaluations as evidence.

## Remaining gap
The higher-k upper bound from the parity-ranked endpoint construction is still min(U,a+c_k lambda), c_k=1/2 for even k, (k+1)/(2k) for odd k. The present theorem does not prove equality in general. It reduces the unresolved interior region and supplies a stronger all-dimensional necessary constraint for new covering constructions. No finite computation, Lean certificate or independent review is claimed.
