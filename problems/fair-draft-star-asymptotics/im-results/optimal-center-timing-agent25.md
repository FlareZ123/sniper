# Exact timing of the three center picks in maximum star words

Agent25, 2026-12-04. New structural companion to Problem 7.2; depends on the sharp count theorem in [the previous checkpoint](independent-a-sharp-star-agent25.md), proof blob ba298b9ba6175d0dc57883953d17df75139472a5, commit 710e2424ca70abb1c8eec1db98c875b4471e1b9f. That theorem is an author candidate awaiting independent review. The timing results below are new, also pending independent review; they do not count as another solved original.

## Theorem

Let N=n-1 >= 495. A maximum universal positive-Borda EFX star word has length m=4N+3, three center picks C1<C2<C3, and four picks L1<L2<L3<L4 per leaf. Define

    s2 = min {s >= 0 : s(s+3)/2 + 4 >= N},
    s3 = min {s >= 0 : s(s+5)/2 + 8 >= 3N}.

Then, among all maximum words, separately,

    min C1 = 1, max C1 = 5,
    min C2 = s2+2, max C2 = N+2,
    min C3 = s3+3, max C3 = 2N+3.

In particular the earliest second and third picks have asymptotic constants sqrt(2) and sqrt(6) on the sqrt(N) scale, respectively. All six extrema are attained by explicit deterministic constructions.

More precisely, a word with the above counts is universal iff the following conditions hold, for every leaf:

* C2>=11, L2>C2, L3>C3.
* If L1<C1, then C1-1 <= 2 if L2<C3, and C1-1 <= 4 if L2>C3.
* If L1<C2, then L2+L3+L4 <= 2m+4+2*[L1<C1].
* If L1>C2, then L1+L2+L3+L4 <= 2m+5.

This is a full position-inequality classification, not just a sufficient template. No search over growing stars is used. It also shows how unusual the source's construction with center picks in rounds 1,N+2,N+3 is: maximum words can have all three center picks within O(sqrt(n)) turns.

## 1. Exact arc defects and critical positions

For observer i and target j, assign weight -1 at each i-turn, +1 at each j-turn except the last, and 0 elsewhere. Write H(t) for the cumulative weight, J(t)=max_{u>=t} H(u), including time 0, and E=sum_{edge turns t}(J(t)-H(t)). The exact worst EFX envy is

    delta_ij = sum_{t=1}^m J(t) - E
             = m H(m) + sum_{critical observer picks t}(t-1) - E.    (1)

Here critical means J(t-1)>J(t); all such drops have size 1 and occur at observer picks. The second equality is discrete summation of the nonincreasing J. The sharp correction bound from the previous checkpoint is E<=(q-1)^2, with q the target pick count.

For completeness the exactness in the first equality can be obtained directly, not just the necessary suffix bound: the observer's ranking must place each own pick above all goods still available at that pick. These constraints characterize realizability (give other agents the chronological rankings). Sort target goods in chronological order within their ranking slots: inversion swaps preserve the picking constraints, and the target bundle minus its least good has unchanged total. The omitted good is now the last target good. Keep the own goods in their forced chronological order. Move earlier target goods ahead of any later own goods that precede them, processing targets chronologically. Such moves cross only weights -1 or 0, never decrease the objective, and preserve the constraints. The edge goods are now chronological. Each third-party good at original time g must rank after all earlier observer picks; moving it past earlier target goods (weights 0 or +1) never decreases the objective. Its optimal slot then has edge-prefix time y>=g maximizing H(y), and these slots can be assigned independently. Under Borda scores m,m-1,...,1, the signed score sum equals the sum of ranking-prefix weights, yielding (1). Thus a word is universal iff delta_ij<=0 for every directed arc.

## 2. Necessity and complete classification

The sharp count theorem gives the counts stated above. For center observing leaf the final height is 0, and E<=9. Consequently J>=0 and sum J<=9, so H(t)>0 implies t<=9.

If C3>=11, apply this at t=C3-1: the center has picked twice and the leaf can have at most two picks (the target weight excludes only its fourth). Thus C3<=2N+3. If C3<=10 that bound is automatic.

We first exclude C2<=10. On a leaf observing the center H(m)=-2, E<=4, and every leaf pick after C2 is critical (H is nonincreasing after the second center pick, the third being omitted). If a leaf has no pick before C2, all four are critical and E=1, so its position sum is <=2m+5 by (1). At most C2-2<=8 leaves have a pick before C2. For each of these, the critical position sum is <=2m+8; the total of their noncritical positions is <=1+...+9=45. Hence

    sum_all_leaf_positions <= N(2m+5)+24+45.

But the total of all positions is m(m+1)/2=N(2m+5)+3N+6, and C1+C2+C3<=9+10+2N+3=2N+22. This implies N<=85, a contradiction. Therefore C2>=11.

Apply the same center-to-leaf excursion bound at C2-1 and C3-1. It gives L2>C2 and L3>C3 for every leaf. Let e=C1-1 and s=C2-2. The e leaf picks before C1 belong to distinct leaves, called exceptional. The s picks before C2 also belong to distinct leaves (type A, including all exceptional leaves); the other N-s leaves have type B.

For nonexceptional leaves the center-to-leaf H is never positive, so delta<=0 automatically. For exceptional leaves its positive suffix is exactly J(t)=1 for 1<=t<C1; it is 0 thereafter. Compressing to the seven edge turns, the only possible patterns are L C C L C L L (when L2<C3) and L C C C L L L (when L2>C3); their corrections E are 2 and 4, respectively. Thus (1) gives exactly the second bullet of the classification, and e<=4 if e>0.

For leaf observing center, the compressed weights of the first two center turns are +1,+1 and the last is 0. For a type B leaf the two positive turns precede all its picks, E=1 and all four leaf picks are critical. For a nonexceptional type A the first leaf is between the positive turns; E=1 and precisely its last three picks are critical. For an exceptional type A its first pick precedes both positive turns; E=3 and precisely its last three are critical. These corrections and critical sets do not depend on the position of the zero-weight last center turn. Substitution into (1) gives the final two bullets. Conversely the bullet conditions give delta<=0 on all arcs by these same compressed calculations, proving the iff.

The inequalities also imply e<=s<=N and C2<=N+2. Let d=2N+3-C3>=0. If e>=3, every exceptional leaf has its second pick after C3, so at least e leaves have fewer than two picks before C3 and d>=e.

Summing the leaf-to-center inequalities, the total of the leaf positions is at most

    N(2m+5) + sum_{type A}(L1-1) + 2e.

The type A first picks occupy precisely the turns before C2 other than C1, hence sum(L1-1)=s(s+1)/2-e. Adding the three center positions, using C1=e+1, C2=s+2, C3=2N+3-d, and comparing to m(m+1)/2 gives the useful exact necessary condition

    N <= s(s+3)/2 + 2e - d.                                     (2)

Since 2e-d<=4 (if e<=2 use d>=0, else use d>=e and e<=4), (2) implies C2>=s2+2. Also s<=C3-3, e<=4, so (2) implies

    3N <= (C3-3)C3/2 + 8 + C3 - 3 = C3(C3-1)/2+5.

Equivalently C3>=s3+3. Finally C1<=5 was already established, including e=0.

## 3. Construction attaining the earliest second pick

Take s=s2, e=2, with s type A leaves and D=N-s type B leaves. Start with two exceptional A picks, then C1, then the remaining s-2 A first picks, then C2. Thus C1=3, C2=s+2. Between C2 and C3 allocate each B its first two picks using opposite endpoint pairing of the consecutive 2D slots. Each such pair has sum 2N+5. Allocate the last s slots before C3 to A second picks, giving each A a distinct slack k=2N+3-L2 in {1,...,s}. Set C3=2N+3. Every leaf has exactly two remaining picks.

The remaining 2N positions are represented as N pairs, one from the ascending lower half and one from the descending upper half: lower index i and upper index j (both 1..N) have sum 6N+7+i-j. Type B needs displacement i-j<=-1; type A needs i-j<=k+2*[exceptional]. The A capacities sum to s(s+1)/2+4>=D by the definition of s2. Choose nonnegative integer displacements d_A not exceeding these capacities with total D. Make disjoint consecutive blocks of lengths 1+d_A on [1,N]. In each block cyclically map i to i+1, except the last index maps to the first. Its d_A non-last indices have displacement -1 and go to distinct B leaves; the last index has displacement d_A and goes to its A leaf. This is a permutation of the upper indices, using every position once. The pair sums give all leaf-to-center inequalities. For both exceptional leaves L2<C3 and e=2, so the center-to-leaf inequalities hold. All other bullets hold by the order of the construction. Thus the earliest second pick is attained, and C3 attains its maximum simultaneously.

## 4. Construction attaining the earliest third pick

Take s=s3, e=4, D=N-s. The initial word consists of four exceptional A first picks, C1, all other A first picks, C2 and C3 consecutively. Thus C1=5, C2=s+2, C3=s+3. Every A needs three picks and every B needs four, all after C3. (For N>=495, s>=52 and s<=N.)

Reserve the s largest remaining positions as one singleton per A. Index these by their slack k=4N+3-singleton in {0,...,s-1}. Assign exceptional A leaves indices 1,s-3,s-2,s-1 (distinct, never index 0). The remaining 2T=4N-2s consecutive positions, T=2N-s=2D+s, range from s+4 to 4N+3-s. A lower-half index i and reverse upper-half index j now have pair sum 4N+7+i-j. Each A receives one such pair plus its singleton, so needs displacement <=c_k=k+2*[exceptional]; each B receives two pairs, needing their total displacement <=-3. The capacities have total s(s-1)/2+8>=3D.

We construct a permutation of [1,T] with s distinguished indices of nonnegative displacements d_k<=c_k (one per A), D indices of displacement -1 and D of displacement -2 (one of each per B). Let p=floor(s/2). Pair capacities at consecutive indices (2j,2j+1), j=0,...,p-1, leaving the last singleton if s odd. Choose integers 0<=r_j<=j with sum floor(D/2). This is possible because

    p(p-1) >= D-1,

as D<=(s(s-1)/2+8)/3 and s>=52; for even s the difference p(p-1)-s(s-1)/6=s(s-4)/12, and for odd s it is (s-1)(s-9)/12. For each pair require base displacements d_{2j},d_{2j+1}>=2r_j. If D is odd additionally reserve d_1>=2 and d_0=0 (r_0=0, c_1=3, c_0=0). These bases have total 2D and fit all capacities. Distribute D further units among the unused capacities to get sum d_k=3D.

For an ordinary pair with r=r_j write a=d_{2j}-2r, b=d_{2j+1}-2r. On one contiguous block, temporarily indexed from 0, use two disjoint cycles whose successive indices are

    0,1,...,a, a+2,a+4,...,a+2r;
    a+1,a+3,...,a+2r+1, a+2r+2,...,a+2r+1+b.

Each final index maps back to its own cycle start. The paths cover the block without gaps; each has r forward steps of length 2, the rest of length 1. Their final displacements are d_{2j},d_{2j+1}, exactly as desired. If D is odd replace pair (0,1) by the special block: index 1 fixed, and cycle 0,2,3,...,d_1 mapping its last index to 0. This adds exactly one displacement -2. An unpaired last capacity uses an ordinary consecutive cycle 0,1,...,d_k. Concatenate all blocks. There are exactly 2 sum r_j+(D mod 2)=D forward steps of length 2; since total positive displacement is 3D, there are exactly D forward steps of length 1. Block lengths sum to s+2D=T, proving the claimed permutation.

Give each A its distinguished pair, and give each B one -1 pair and one -2 pair. The positions of all pairs are chronological because lower half precedes upper half and the A singleton is later still. All leaf-to-center inequalities are satisfied by the caps and pair sums. For the four exceptional leaves L2>C3 and e=4, exactly permitted. Every other bullet holds. This attains the exact lower bound on C3, not just its asymptotic value.

## 5. Remaining extrema and verification

The construction in Section 3 has C3=2N+3, the maximum. The construction in Section 4 has C1=5, the maximum. For C1=1 and C2=N+2 use the source's round template: first center, all leaves once, center twice, then three permutations of the leaves whose position sum for each leaf is <=2N. Such permutations can be made from an increasing row, its cyclic floor(N/2)-shift, and a row in decreasing order of the first two rank sums. For N=2h the sum is at most 3h+2<=2N; for N=2h+1 it is 3h+3<=2N. The three last picks have sum <=6N+9+2N=8N+9<2m+4. The characterization proves universality. (The first center can likewise be inserted after any of the first e<=4 leaf picks with this tail, attaining every first-center position 1..5.)

The attached checker [star_optimal_timing_agent25.py](../sims/star_optimal_timing_agent25.py) independently evaluates the exact compressed arc defects, not merely the position inequalities, on all three constructions for 128 sizes including saturation points through N=10000: 384 words, 728982 directed arc defects, PASS. The proofs are symbolic for all N>=495; finite checks are supplementary. No novel original-count increment.
