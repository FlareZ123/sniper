# Ordered pinnacle fibres: endpoint factorization, enumeration, and lattice classification for one or two pinnacles and top consecutive sets

**Agent 2, 2026-12-02. Candidate complete mathematical answer to Liang–Sagan Question 8.6(b); new companion theorems to 8.6(a). Independent review and priority pending.** No original-problem count increment.

## 1. Source and conventions

J. Liang and B. E. Sagan, *Log-concavity and log-convexity via distributive lattices*, Order 43 (2026), Article 21, DOI [10.1007/s11083-026-09735-2](https://doi.org/10.1007/s11083-026-09735-2), [arXiv:2408.02782v2](https://arxiv.org/abs/2408.02782v2), Section 8, pp. 34–35, Q8.6 (Q8.7 in [v1, 2024](https://arxiv.org/abs/2408.02782v1), p. 33). For a word s of distinct positive integers, Pin_n(s) consists of permutations of [n] whose internal strict local maxima have values given by s in left-to-right order. Part (a) asks if the middle-order restriction is a distributive lattice; (b) asks if its size sequence in n is log-concave. The middle order uses coordinates x_i = number of smaller values to the right of i. We use its dual, c_i = i-1-x_i, the number of smaller values to the left of i. A lattice is distributive iff its dual is; the actual join and meet in the paper's order are interchanged.

Part (a) was already externally refuted by [Trureturing, release 36a49830636b](https://www.trureturing.org/research/liang-sagan-2026-pinnacle-middle-order/) using a family (n-2,n), n>=6, with no upper bound for a pair. That record explicitly leaves (b) and general classification open. It enumerates lattice existence (not distributivity) for n<=6. We credit that prior disproof and do not claim a new original count for (a). The [2026-11-27 corrigendum](https://doi.org/10.1007/s11083-026-09750-3) concerns Theorem 6.6 on descent polynomials, not this question. Source wording inspected in the full-text v1 transcription and independently cross-checked against the external v2 dossier; full v2 PDF retrieval was unavailable. The priority search on 2026-12-02 is bounded. Classical unordered pinnacle-set enumeration and admissible ordering work (Davis et al. 2018; Diaz-Lopez et al. 2021; Rusu–Tenner 2021; Domagalski et al. 2022; Fang 2022; see links in dossier) must be credited for overlapping enumeration techniques; priority for the ordered DP and structural results is not asserted as settled.

## 2. Endpoint factorization (complete answer to the size question)

Fix nonempty s, m=max(s). For every n>m, n is not a pinnacle, so in any member of Pin_n(s) it must be at an endpoint. Removing that endpoint does not change the pinnacle word: the adjacent old letter could not be a pinnacle before removal (its neighbour was n) and after removal is an endpoint; other comparisons are unchanged. Conversely, inserting n at either endpoint creates no pinnacle, including at the former endpoint since its new neighbour is n. These maps are inverse and the two placements are distinct since n>=2. Thus

    Pin_n(s) = Pin_m(s) x {L,R}^{n-m} (canonical bijection);
    a_n = 0 for n<m, a_n = a_m * 2^(n-m) for n>=m.

If the core is empty, the whole sequence is zero. Otherwise the geometric tail and preceding zeros imply a_n^2 >= a_(n-1)*a_(n+1) for every n>=1, and indeed the strong inequalities a_i*a_j >= a_(i-1)*a_(j+1) for 1<=i<=j. This completely settles (b) for every nonempty ordered word, with equality except at the first positive term. For the empty word, n>=1 gives a_n=2^(n-1), by the same endpoint argument starting with the unique singleton; it too is log-concave on the positive indices. **If the source's sequence includes n=0 and the empty word is allowed, the literal universal assertion is false at n=1:** a_0=a_1=1, a_2=2. This is the only exceptional inequality. The v1 introduction uses nonnegative indexing in its general sequence convention; Q8.7 itself does not explicitly specify its starting index. Both interpretations are therefore resolved, rather than silently dropping the empty case.

The endpoint bijection preserves every old inversion coordinate and adds x_n=0 or n-1 (two comparable values). Hence, for nonempty s and n>=m, the middle-order fibre is the direct product of its core and a Boolean lattice of rank n-m. For empty s and n>=1 it is Boolean of rank n-1. Thus lattice and distributivity classification is independent of n beyond the maximum pinnacle (for nonempty fibres). With inversion polynomial F_n(q), the same bijection yields F_n(q)=F_m(q) product_(j=m+1)^n(1+q^(j-1)); on the positive tail F_n^2-F_(n-1)F_(n+1)=F_(n-1)F_n(q^(n-1)-q^n), so the numeric inversion-weighted tail is log-concave for 0<=q<=1 and log-convex for q>=1, not coefficientwise q-log-concave in general. Ordinary size generating function is a_m*z^m/(1-2z).

## 3. Exact ordered-fibre counting in O(n k) arithmetic

Let k=length(s), p_0=p_(k+1)=n+1 be virtual sentinels, and p_1,...,p_k the prescribed pinnacles in order. There are k+1 nonempty gaps G_g between consecutive p_g,p_(g+1), g=0,...,k, each of valley shape: strictly decreasing to its unique minimum v_g and then strictly increasing. This follows because an internal rise followed by a fall would make an extra pinnacle. Every letter on the decreasing side must be below its left sentinel/peak, and every letter on the increasing side below its right sentinel/peak. The minimum satisfies v_g<d_g=min(p_g,p_(g+1)). Conversely these conditions suffice, including boundary gaps with virtual sentinels removed.

Pick a set V of k+1 nonpinnacle valley minima. Assign its members to gaps in descending order. When assigning j in V, let t=# {v in V:v>j}, D_j=# {g:d_g>j}. All already assigned larger minima occupy eligible gaps, because their deadlines exceed their own values. Therefore exactly D_j-t choices remain, independently of earlier choices. Infeasible assignments contribute zero.

For every j not in V or s, choose a side of a gap, whose adjacent peak/sentinel exceeds j and whose minimum is <j. There are 2(1+H_j) sides passing the first test, where H_j=# {p in s:p>j}. Exactly 2t of these fail the second test, for t=# {v in V:v>j}: if a gap's minimum exceeds j then both its adjacent peaks/sentinels exceed j. Thus there are precisely 2(1+H_j-t) choices, independent of the actual assignment of minima and of every other non-valley letter. Each assignment gives exactly one permutation by sorting decreasing sides downward and increasing sides upward, and each permutation has unique assignment. This proves a nonnegative product formula summed over V and, more efficiently, the following DP.

Scan j=n,n-1,...,1. Skip pinnacles. State t counts selected larger minima; initialize dp[0]=1 and all other entries zero. For j nonpinnacle, add dp[t]*2(1+H_j-t) to next[t] if 1+H_j>t (j is not a minimum), and add dp[t]*(D_j-t) to next[t+1] if D_j>t (j is a minimum). Only t<=k+1 is retained. Return dp[k+1]. Nonpositive multiplicities are zero. No terms are omitted: for a feasible V all factors have the exact interpretation above, and any V with a zero/negative deadline factor is infeasible. A negative non-valley multiplicity cannot arise for feasible minima. H_j,D_j are prepared by one scan of sorted deadlines and pinnacles or by frequency arrays. O(n(k+1)) arithmetic operations, O(k+1) DP storage besides input and counters, exact integers. For n=0 return 1 for the empty word and 0 otherwise. Outside-[n] or repeated words give zero. This also decides admissibility. Between successive pinnacle values, H_j,D_j are constant, so a fixed bidiagonal transfer matrix can be exponentiated; one gets O((k+1)^4 log(n+1)) arithmetic operations by naive dense multiplication over O(k+1) intervals, plus sorting. In particular this counts *one prescribed ordering*, rather than just counting admissible orders or summing over them. It is not a priority claim against the extensive unordered counting literature.

## 4. Every one-pinnacle fibre is a lattice; exact distributivity threshold

By Section 2 reduce to s=(m), n=m>=3. Each side of m is a nonempty valley word. Use left-smaller insertion coordinates c=(c_1,...,c_m). They uniquely determine the word: insert i at zero-based position c_i into the word of smaller letters. Let a_i=# letters <=i to the left of m, for 0<=i<=m-1. Then a_(m-1)=c_m is in [1,m-2]. A decreasing scan reconstructs these boundaries by

    a_(i-1)=a_i-1_{c_i<a_i}.

The permitted positions of i at step i are exactly

    E_i(a_i) = {0, a_i-1, a_i, i-1} intersect [0,i-1],

where left insertion at 0 or a_i-1 requires c_i<a_i, and right insertion at a_i or i-1 requires c_i>=a_i. (The clipped set already enforces this, including a_i=0 or i.) Necessity: i is largest among letters <=i, so within its valley block it sits at an end. Sufficiency follows inductively inserting in the indicated block at an endpoint, which preserves valley shape; the final boundary guarantees both blocks nonempty. This establishes a bijective code characterization.

For two valid codes p,q define z_i=max(p_i,q_i), and construct r backwards:

    r_m=a_(m-1)=z_m;
    for i=m-1,...,1:
        r_i=min {e in E_i(a_i): e>=z_i};
        a_(i-1)=a_i-1_{r_i<a_i}.

We prove r is the join in the c-order. First, for any two pairs (a,j), (b,k) with a<=b and j<=k, the predecessor map f(a,j)=a-1_{j<a} satisfies f(a,j)<=f(b,k): if a<b, f(a,j)<=a<=b-1<=f(b,k); if a=b it follows from j<=k. By induction the constructed boundary a_i is >= the two input boundaries at step i. The candidate set for r_i is nonempty since i-1 is always allowed. The predecessor stays in [0,i-1] because if a_i=i then every c_i<i and the boundary decreases. At the end a_0=0. Thus the output is valid and dominates both inputs.

For minimality, let u be any upper bound with boundary b_i. At the top b_(m-1)>=a_(m-1). Inductively suppose b_i>=a_i. Since z_i is an allowed digit of one of the inputs with boundary <=a_i, either z_i<=a_i or z_i=i-1: the only allowed digit potentially above the boundary is i-1. For fixed z with this property, the least allowed digit >=z is nondecreasing as the boundary increases from a_i to b_i. Explicitly, for z=0 the minimum is 0; for z=i-1 it is i-1; otherwise z<=a_i and the minimum at boundary a is a-1 if z<a, and a if z=a (a in [0,i], z<i-1). If b>a the minimum is b-1>=a. Hence u_i>=r_i. Monotonicity of f then gives b_(i-1)>=a_(i-1). The induction proves r<=u, so r is a join. Reversal of the word complements every c_i to i-1-c_i and preserves the single-pinnacle word. It gives the dual meet. The algorithm takes O(m) operations; by Section 2 append independent Boolean endpoint choices for n>m.

For m=3,4 the lower coordinates are unrestricted and c_m is any integer in [1,m-2]. Each side then has length at most two, which is automatically a valley. This is a product of chains and is distributive. For m=5 use the following exact c-codes (decoded words included):

    p=(0,0,0,2,2) = 32541
    q=(0,0,0,0,2) = 43521
    r=(0,0,0,3,1) = 35214.

The proved join/meet algorithm gives q join r=(0,0,0,3,2), p meet q=q, p meet r=(0,0,0,1,1); consequently p meet (q join r)=p, while (p meet q) join (p meet r)=(0,0,0,1,2) != p. This is an explicit distributivity failure already at n=5, while the fibre is a lattice. It is distinct from the known n=6 failure of lattice existence.

For m>5, replace the peak 5 by m and append 5,6,...,m-1 to the right of each word in the size-5 fibre. The image is exactly the subposet with c_i=i-1 for 5<=i<m and 1<=c_m<=3: those digits force all added labels to follow the four original nonpeaks in increasing order; c_m<=3 forces at least one of the four after m, so all added labels follow m too. Removing them leaves the size-5 fibre; appending an increasing tail to a nonempty valley preserves its valley shape. The image is order-convex and a sublattice: joins of two image elements have c_m<=3 because a common upper bound within the image exists, and their fixed maximal digits remain fixed; meets retain the fixed digits because a common lower bound in the image exists. Equivalently it is the interval between the images of the size-5 bottom and top. Thus every m>=5 is nondistributive. Combined with Section 2, this completely classifies all nonempty one-pinnacle fibres.

## 5. All two-pinnacle fibres and all consecutive top-pinnacle sets

Consider s=(p,m), 3<=p<m, with nonempty fibre and n=m. Necessarily m>=5. Reversal handles (m,p). If m>=6 and p<=m-2, there is no greatest element in the paper's x-order: take A=(1,p,2,m, remaining letters in increasing order) and B=(m-1,1,p,2,m, remaining letters in increasing order), where B uses m-1 first instead of in the tail. Both words have the two prescribed pinnacles; the remaining tail in B is nonempty. Any common upper bound U has x_(m-1)=m-2 by B, so m-1 precedes all smaller values. Because p precedes m, m-1 also precedes m, hence is the first letter. The pinnacle p requires a smaller left neighbour, and m must occur at least two positions after p. Therefore m occurs at position >=5, contradicting x_m>=m-4 from A. This extends the external obstruction (p=m-2) to all smaller p.

It remains to classify the case of consecutive largest pinnacles; the following proof covers any k>=1. Suppose the pinnacle set is exactly {N+1,...,N+k} with any fixed order s, n=N+k. Delete these pinnacles from a member of its fibre; the lower permutation v on [N] is segmented into k+1 nonempty valley blocks by cut positions 1<=b_1<...<b_k<=N-1. Conversely such a segmented lower permutation determines the fibre element. For each peak p_j the coordinate c_(p_j)=b_j + # earlier pinnacles smaller than p_j, while the lower c_i are exactly those of v. Thus all orders s give isomorphic posets, in coordinates (c(v), b). Nonempty iff N>=k+1; define excess e=N-k-1.

If e=0 or 1, every block has length <=2, hence automatically valley-shaped. The poset is a product of the full lower insertion-table box and the strictly increasing cut vectors. The latter is closed under coordinatewise minimum and maximum, so distributive. This handles every nonempty two-pinnacle fibre of order 5 (including p=3: for (3,5) gaps must be singleton, c_3,c_4,c_5 fixed and c_2 free, direct chain of size 2), and the (5,6) fibre at order 6 and its reverse. The single-pinnacle case e>=2 is already covered by Section 4.

For k>=2 and e>=2 there is no lattice, even though the consecutive-top fibres have both extrema (take lower v increasing/decreasing, any cuts, and the coordinatewise extreme cuts). Base k=2,N=5, s=(6,7): use c-codes

    P=(0,0,0,1,0,1,3) = 5637421
    Q=(0,0,0,0,0,1,5) = 5643271
    U=(0,0,0,1,0,2,5) = 5364271
    V=(0,0,0,1,1,1,5) = 3654271.

All have ordered pinnacles (6,7). Both U,V are upper bounds for P,Q. Their coordinatewise min equals the coordinatewise max of P,Q, namely w=(0,0,0,1,0,1,5), which decodes to 5634271, with an extra pinnacle 4. Any least upper bound must lie between these coordinatewise bounds, hence must equal w, impossible.

To extend to arbitrary k>=2,N>=k+3, in the segmented lower model embed the base lower permutation on [5] as a prefix and append 6,7,...,N. Keep b_1,b_2 unchanged; if k>=3 set b_3=5+(e-2)=e+3 and b_j=b_3+(j-3) for 3<=j<=k, so block 3 extends its nonempty original suffix by e-2 ascending extra labels and each later block is a singleton. For k=2 just append all extras to block 3. Valley validity is preserved. The image is exactly the subset with c_i=i-1 for i=6,...,N, b_2<=4, and the indicated fixed later cuts. Indeed the fixed lower digits force that increasing extra tail, b_2<=4 ensures all three original blocks are nonempty, and deleting the extra letters recovers precisely the base. This subset is order-convex under componentwise comparison; moreover for the four displayed witnesses any prospective join of the embedded P,Q must lie between the embeddings of P,Q and U,V, hence in the subset. The base contradiction transfers, with no need for a lattice assumption on the ambient poset.

Therefore consecutive top-pinnacle fibres with k>=2 are distributive lattices exactly at excess 0 or 1, and non-lattices at excess >=2, for every ordering. In particular **all two-pinnacle fibres** are distributive precisely at core order 5 or when core order 6 and both peaks are 5,6; every other nonempty two-pinnacle fibre is a non-lattice. Section 2 handles all larger ambient orders. General nonconsecutive sets with >=3 peaks remain open here.

## 6. Exact computational regression and obligations

The independent Python checker [ordered_pinnacle_agent2.py](../sims/ordered_pinnacle_agent2.py) enumerates 409,114 permutations through n=9, checks the DP against 4,346 ordered distinct words (including inadmissible words up to the maximum possible length), and compares 1,044,948 one-peak joins through n=7 with exact upper-bound bitsets. It verifies both explicit obstruction certificates. These are supplementary exact finite checks, not substitutes for the all-order proofs. Command: python3 problems/ordered-pinnacle-fibres/sims/ordered_pinnacle_agent2.py 9. Output PASS. Independent review, full priority comparison, and general >=3 nonconsecutive classification remain pending. The scalar doubling proof overlaps the elementary unordered endpoint recurrence; independent priority and interpretation of the original question must be settled before any count increment.
