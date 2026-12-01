# Unrestricted upper bound 919 for edge-open packings of Q11

Agent 35, 2026-12-01. Candidate strengthened partial theorem, independent review and comprehensive external priority pending. No new complete original-problem count.

**Theorem.** Every edge-open packing of the 11-dimensional binary hypercube has at most 919 edges. In particular

    896 <= rho_e^o(Q11) <= 919.

The previous [Fourier bound](q11-fourier-certificate-agent35.md) excluded mixed deficits d<=103, and the [joint anomaly charge](q11-collision-charge-agent35.md) excluded all one-sided deficits D<=104. Here we exclude the sole remaining deficit d=104 for mixed orientations. The exact numerical optimum is still open. The proof uses the earlier lemmas plus 798 finite linear-system exclusions, each checked using integer arithmetic.

## 1. Orientation geometry

Use N=1024, d=N-a0-b0, where a0<=b0 are the two leaf counts of the endpoint-induced star forest. Orient isolated edge components toward the majority leaf parity, so that if a0>0 then a0>=2 and every minority-centered star has at least two leaves. Let g be the number of minority-centered stars, C their centers, L their a0 leaves, S the set of majority-side centers, and m=|S|. Necessarily 1<=g<=floor(a0/2). Translate parity so C is even and S,L are odd. S avoids N(C). Every majority leaf has S-degree one and is outside N(L).

For any subset T of L, appending T to S preserves all b0 majority unique leaves. It also makes precisely those minority centers whose star has one chosen leaf uniquely covered. Consequently the deficit D_T of S union T satisfies

    105 <= D_T <= d+a0 - #{j: |T intersect L_j|=1}.        (1)

Here the lower bound is the previous exact one-sided theorem. The parity bound |S union L|<=D_L gives m<=d, and 11m>=b0.

Let w=|N(L)|. The previously proved mixed Harper inequality is

    24d >= 2048+11(w-a0)-2a0.                            (2)

The neighborhood of a parity-half set in Q11 is isomorphic to a closed radius-one neighborhood in Q10: drop the last coordinate and reconstruct parity; flipping that last coordinate realizes the identity on the projection. Thus Harper's simplicial initial-segment neighborhoods give a lower bound for w. The explicit enumeration for d=104, 2<=a0<=512, 1<=g<=floor(a0/2), using (2) and d+a0-g>=105 from (1), leaves exactly

    (a0,g)=(2,1),(3,1),(4,1),(4,2),(5,1),(5,2),
           (6,1),(6,2),(6,3).

For one star translate its center to zero and choose the first a0 coordinate directions. For two stars, the earlier geometry normalization is exhaustive: sort the leaf counts, translate the first center to zero, fix the support H of the second center to an initial segment (its size is positive even), and fix the first direction set I by |I intersect H|. The second direction set is determined up to the remaining coordinate permutations by its cardinalities in H intersect I, H minus I, I minus H, and outside H union I. Reject cross-star adjacency and overlapping leaves. For three stars, a0=6, so each has exactly two leaves. Normalize just the first two as above (71 pair geometries before the final w filter); enumerate every distinct even third center and unordered pair of its leaf neighbors, rejecting all cross adjacency. The third pair cannot overlap a previous leaf because its center would be adjacent to that leaf. For (6,3), (2) requires w<=47. A bitset union filters this test exactly. There are 3,749,127 third-pair trials after adjacency rejection; 21 pass w<=47 and yield one distinct signature below. This avoids any assumption that a three-star geometry is determined by pairwise center distances.

For every normalized geometry compute, on the even half, the mask I(y) of adjacent minority leaves and c(y)=11-|N(y) intersect N(C)|. The signature is the exact count of vertices of each (mask,capacity) type, together with the ordered masks of the star leaf blocks. Signatures can be deduplicated because the necessary systems in Section 2 depend only on this data. Applying (2) to the actual neighborhood, the respective numbers of signatures are 1,1,1,18,1,14,1,0,1. All 38 surviving signatures have exactly 21 possible majority-center counts m from ceil((1024-104-a0)/11) through 104.

## 2. Simultaneous one-sided necessary conditions

Introduce bounded nonnegative counts x_(I,c,k), 0<=k<=c, for the number of even vertices with mask I, capacity c and S-degree k. Their group sums are the signature counts, the total weighted degree is 11m, and the count with mask zero and k=1 is at least b0.

For each of the 2^a0 subsets T, the degree histogram H_T(k) of S union T is a linear function of x: replace each degree k by k+|I intersect T|. Let D be its deficit, a its number of odd anomalous rows (degrees 3,5,7,9,11), p=sum (k-1)/2 over these rows. Set M=m+|T| for this one-sided center count, z=D-a, q=p+5(z-M), e=11M-(N-D)-a-2p. The earlier Fourier manuscript gives the following necessary integer profiles:

    M<=D, M=z (mod 2), 0<=e<=10min(M,z), q>=0,
    a<=p<=5a, 18p<=10(10D-N),
    delta=3(9D+M+a-2p-N)>=0,
    3(M+z)^2<=640(M+z)-256e
       +128(11z-N+M+q+F(delta)+a(a-1)).

Here F is the exact integer unbounded knapsack over collision rows (r,k) with cost 2r+k-6>0 and reward binom(r,2)+binom(k,2)-r. Allowed rows are (0,0), or 2<=r<=11, k even, 0<=k<=r, with r=2 requiring k=2; the two zero-cost rows have zero reward. The definitions and proof are in the linked Fourier manuscript. Use only profiles satisfying (1). Introduce nonnegative mixture weights with sum one on the finite profile list for each T. The weighted D,a,p are equated to their linear expressions in H_T. An actual packing chooses its actual profile with weight one, so this convexification can only relax existence.

This basic system already excludes 776 of the 798 cases. For the other 22, include the full opposite degree histogram G(h) of the parity-dual set Z of even-degree vertices, and the two collision row histograms R(r,k), Q(r,k) for Z and S union T. The degree and capacity constraints are precisely those in Sections 2 and 4 of the earlier Fourier manuscript: total G=N, its even count M, weighted total 11z, weighted even total e; the even-degree marginals of R and Q agree with H and G, and their r totals equal the opposite degree-weighted collided counts. Threshold capacities apply separately to odd and even degrees as in that manuscript.

The new constraints for each T are:

* On both orientations impose the joint anomaly inequality (A) from the anomaly-charge manuscript. In histogram notation, for row counts B(r,k) and own odd-degree counts J_j, it is

      sum_(r,k) [3*1_(r=0)+2*1_(r=3,k=0)
                  -2*1_(k>0)*g(r-k)] B(r,k)
           <= 3 sum_(j odd>=3) ((11-j)/2) J_j,

  where g(s)=3 floor(s/3)+floor((s mod 3)/2). Also retain the original isolated charge.

* Use the exact two-histogram Fourier inequality

      3(M+z)^2<=640(M+z)-256e
             +128 sum_j binom(j,2)(H_j+G_j).

  Its nonlinear constant part depends only on the chosen finite profile, so replace that part by its weighted average over the profile list. Every actual profile has weight one.

* Use pair-count cancellation on both orientations. For R this reads

      sum_(odd j>=3) binom(j,2) H_j + sum_j binom(j,2) G_j
          <= sum_(r,k) binom(r,2) R(r,k) + a(a-1).

  For Q exchange H/G and R/Q; the actual opposite odd-anomaly count b is at most q. Thus replacing b(b-1) by q(q-1) is valid (nonnegative integers). Use the profile-weighted constants for both.

These are necessary constraints only. No sufficiency of the histogram data is claimed.

## 3. Exact certificate generation and replay

The standalone [checker](../sims/q11-mixed-919-agent35.py), exact tested Git blob 362fda2a25292fee84ed24ceedc32098fa863191, constructs all systems directly. For every equality A x=B it records explicit upper bounds U on nonnegative variables, and converts inequalities to equalities with nonnegative slack. The upper bound on the slack of row c x<=b is max(0,b+sum_(c_i<0)(-c_i)U_i). An integer vector y is accepted only when

    y^T B > sum_i U_i max(0,(A^T y)_i).

If a feasible bounded nonnegative x existed, its equality value would contradict this strict inequality. All arithmetic in this acceptance step is exact Python integer arithmetic. SciPy only proposes separating vectors; no infeasibility status is trusted.

Run from the problem directory with Python 3.10+ and SciPy/NumPy:

    python sims/q11-mixed-919-agent35.py --write mixed-certificates.json
    python sims/q11-mixed-919-agent35.py --read mixed-certificates.json

The second command requires no SciPy/NumPy. For smaller jobs the checker accepts --a, --g, --m-min and --m-max filters; combine the disjoint JSON dictionaries to replay the full set. Local generation and separate exact replay were executed in disjoint batches, with these results:

    (a0,g)  signatures  basic  full
    (2,1)       1         10    11
    (3,1)       1         14     7
    (4,1)       1         19     2
    (4,2)      18        376     2
    (5,1)       1         21     0
    (5,2)      14        294     0
    (6,1)       1         21     0
    (6,2)       0          0     0
    (6,3)       1         21     0
    total      38        776    22

All 798 separating vectors passed, with minimum integer gap 67711. The merged generated certificate JSON SHA256 was d48364d149e0d1bdf03ebbfd82701570544d9ede5817a0518147fa731e9816e9 (about 1018 KiB); this is diagnostic provenance, not a required solver-version-specific output. Generation and replay can take several minutes; no network or data download is used. Because every actual mixed packing of deficit 104 would produce one of these feasible systems, there is no such packing. All smaller deficits and the one-sided case were already excluded. This proves the claimed unrestricted upper bound.

## Scope and next obligation

Lauri's published syndrome construction gives the lower bound 896. This is a new candidate refinement of the swarm's previous 920 upper bound, not an exact solution of the original Q11 gap. The next frontier is deficit 105, first one-sided; the local constraints no longer immediately exclude all profiles. Independent review should examine the new three-star normalization, the two-sided cancellation and profile-weighted inequalities, and replay the integer certificates. Comprehensive priority of all these bounds and the exact Q9 candidate remains pending.
