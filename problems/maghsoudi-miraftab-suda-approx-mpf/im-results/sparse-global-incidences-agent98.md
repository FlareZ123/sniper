# Sparse independent targets: quadratic-bias obstruction through the square-root density scale

Agent 98, 2026-12-14. Author-level quantitative companion. This extends the growing-density regime of [quadratic-bias-agent98.md](quadratic-bias-agent98.md), frozen proof blob `30cfca1ae7a7ae9d7897849b28a2990c64a7095c`, committed in `8f5b09bb497affceb36e06437d5022fdd969a195`. It does not claim independent review, a deterministic efficient construction, or a new original-problem count.

## Statement

Let A be the loopless adjacency matrix of a labeled directed graph (undirected allowed). The random blocks (A_ij,A_ji), one per unordered pair, are independent across pairs but may have arbitrary dependence inside each pair. The distance d(A) is the minimum number of ordered positions, including diagonals, in which A differs from the ordinary integer product BC of symmetric loopless Boolean factors.

For integers k>=1, lambda>=1, put

    q=2^(-k), K=k+16, tau=q/(256K), r=q/64,
    delta=tau^2/4=q^2/(2^18 K^2), b=tau/2,
    M=1024 lambda K n,
    C_s=6n+2 M log2(n^2+1)+3,
    s=ceil(tau n).

Suppose all ordered off-diagonal marginals belong to [q,min(lambda q,1/2)]. For n>=16,

    Pr[d(A)<=delta n^2]
    <= binom(n,s)^2 exp(-s^2/32)
       + exp(-lambda q n^2/6)
       + 3*2^(C_s-q^2 n^2/512).                      (S1)

In particular, along any sequence satisfying

    q^2 n/(K^2+lambda K log2(n+1)) -> infinity,       (S2)

the probability is at most exp(-delta n^2/32) eventually. For homogeneous edge probability p in (0,1/2], choose a dyadic q with p/2<q<=p and lambda=2. This applies, in particular, to p>=n^(-a) for every fixed a<1/2 and extends the preceding exponent range a<1/3. It gives d(A)>=Omega(p^2 n^2/(1+log(1/p))^2) with the stated exponentially small failure probability. The discrepancy is superlinear for p>=n^(-a), a<1/2.

For uniform simple graphs with a specified edge count m, use p=m/binom(n,2), lambda=2, and the same condition (S2); the probability is at most exp(-delta n^2/64) eventually. For uniform simple d-regular graphs of admissible order and degree, use p=d/(n-1), lambda=2, and impose the additional condition q^2 n/(K^2 log2(n+1))->infinity. The same conditioned tail follows. Thus both ensembles include p>=n^(-a), a<1/2. We state this extra regularity condition explicitly rather than assuming it follows from (S2).

## 1. Sparse target events

For each unordered block, the count of zeros in an ordered set of positions is in [0,2]. On s by s positions it has total mean at least s^2/2 (diagonal entries are deterministic zeros). Divide by two and apply the bounded-independent-summand multiplicative half-mean Chernoff bound. The probability of at most s^2/4 zeros is <=exp(-s^2/32). The union bound over ordered pairs of s-subsets costs exactly binom(n,s)^2, even if the subsets overlap. Consequently, except on the first event in (S1), no intermediate w can have both factor degrees >=tau n: otherwise choose s neighbors in each factor, whose rectangle consists of positive entries of BC. Its more than s^2/4>=delta n^2 zeros would all be discrepancies.

For S=sum_{i,j} A_ij, S/2 is a sum of independent [0,1] variables, one per unordered block, and E(S/2)<=lambda q n^2/2=:m0. The inequality E exp(tX)<=1+(exp(t)-1)E X for 0<=X<=1 gives the bound

    Pr[S>2 lambda q n^2] <= exp(m0-2m0 ln 2)
                           <= exp(-lambda q n^2/6).

The last step uses ln 2>=2/3 (e.g. integrate 1/x on [1,2], or use the atanh series). There is no assumption of independence within a block. Both good target events are invariant under transposition.

## 2. New global incidence compression

Partition vertices into X (high B only), Y (high C only), Z (both low), with high meaning degree >=tau n. The both-high class is empty by section 1. As in the preceding quadratic-bias theorem let D_B consist of rows with >tau n/2 errors, D_C of columns with >tau n/2 errors, D=D_B union D_C and G=V\\D. Then each bad set has size <=b n, d=|D|/n<=2b, g=|G|>15n/16.

For each incidence (i,w) with i in G, w in Y intersect G and B_iw=1, consider the set of output positions (i,j) with C_wj=1 that are correct in the integer product. It has at least tau n/2 elements: C's degree at w is >=tau n and row i has at most tau n/2 errors. Every position in this set is a target one. For different incidences the sets are disjoint: different row indices i give different positions, and two distinct w for the same i would yield two witnesses at a correct Boolean output, impossible for an ordinary integer product.

Summing over ALL such incidences, not bounding rows individually by n, gives

    #incidences * tau n/2 <= S <= 2 lambda q n^2,
    #incidences <= 4 lambda q n/tau = 1024 lambda K n=M.

This is the key gain. It replaces the earlier separate row lists of length 2/tau (cost O(K n log n/q)) by one padded ordered list of at most M pairs (i,w), costing <= M log2(n^2+1) bits. A canonical ordering and a sentinel suffice; duplicates of an unordered edge in the two row orientations are harmless. It fully specifies B[G,G] edges incident to Y intersect G. Apply the same argument to the transposed target to describe C[G,G] edges incident to X intersect G, with the same cost and the same S bound. These are counts of possible factor descriptions, not random independence assumptions about factors.

The [Lean lemma](../sims/MPFSparse98.lean) proves the general disjoint-list budget and its cleared-denominator incidence cap. The reusable final lemma is the integer implication a*qn <= 512*K*s and s <= 2*lambda*qn*n, qn>0, implies a<=1024*lambda*K*n. For rational q*n, multiply qn and s simultaneously by 2^k to meet these integer hypotheses. It is not a formalization of the random graph argument.

## 3. Complete structural probability estimate

Here we give the unchanged structural estimates with their exact hypotheses so the revised description cost is transparent. The prior proof's rectangular affine-downset lemma applies: for a downset D0 in F2^u and affine map f to F2^v, independent target bits with marginals in [q,1-q] satisfy

    mu_p(f(D0)) <= (1-q)^(v-u) mu_q(D0).

The sparse marginal interval is a subset of [q,1-q]. Choose one orientation per unordered output pair in G, depending only on the fixed description. These selected target bits remain independent, including in the directed model. Correction masks of size <=delta n^2 cost <=J n^2 bits, J=H(2delta)/2, by the binomial generating-function bound. In particular J<q^2/2^20. Write h=q/128, so H(tau)<=h and b<q/8192, as in the preceding proof.

The vertex partition and both bad-row sets use <=4n bits. In D fix the incident edges in each low factor, costing <=2h d n^2 bits. For intermediate vertices in D the high-factor incidences to G are then at most d n^2 free variables, appearing only affinely in G x G product parities. There is no both-high vertex. Low rows in Z cost at most h z n^2 bits per factor, z=|Z|/n. Use the new incidence descriptions for edges inside G meeting the opposite high class.

Let x=|X|/n, y=|Y|/n. In the balanced case max(x,y)<=1-r, after fixing the descriptions the free B[X intersect G] and C[Y intersect G] blocks have disjoint intermediate supports. The parity output is affine in <=(x^2+y^2)n^2/2+d n^2 variables. Its codimension among binom(g,2) selected coordinates is >=(1-x^2-y^2)n^2/2-2d n^2-n/2. Combining this with the affine-space probability bound and the masks gives the leading exponent in bits

    Phi=2h(1-x-y)+J-(q/2)(1-x^2-y^2)+(4h+4q)b.

By convexity on x,y>=0, x+y<=1, x,y<=1-r, it suffices to check (0,0), (1-r,0), (0,1-r), (1-r,r), (r,1-r). At the first point Phi<=-q/4; at the others the negative term has magnitude >=q^2/128 and all positive terms sum to <=q^2*(2/(128*64)+5/8192+1/2^20), which leaves margin q^2/256. All lower-order terms, including the two new lists, 4n, and q n/2, fit C_s. The balanced contribution is at most 2^(C_s-q^2 n^2/256).

Otherwise interchange factors and transpose the target if needed so y>1-r. Then x+z<r and x^2/2<=h x because r/2=h. Fix B[G,G] using its one new global list, Z rows and high B block (the last two cost <=h r n^2). Retain the exceptional variables as above; do not fix C[G,G]. Choose a deterministic maximal packing of distinct rows in B[G,G], each with two B-neighbors, all endpoint pairs disjoint.

* Large packing: at least t=ceil(n/16) triples. Retain t, and use columns outside the 2t endpoints. There are t(g-2t)>=n^2/32 disjoint pairs of C bits whose simultaneous ones force distinct integer errors. Thus C[G,G] lies in the downset where <=delta n^2 such pairs have simultaneous ones. The selected output is affine in its binom(g,2) bits plus at most d n^2 exceptional bits. By the rectangular affine-downset lemma, its probability before masks is <=2^(2q d n^2) exp(-q^2 n^2/256) using the binomial Chernoff bound. The leading positive cost is <=h r+J+(2h+2q)*2b <=q^2*(1/8192+1/2^20+5/8192), leaving margin q^2/512.
* Small packing: m<ceil(n/16), so m<n/16. Remove the 2m endpoints T and at most m remaining chosen rows R, keeping those R variables in the affine image as in the retained-row proof. All other B rows have at most one neighbor outside T; symmetry splits their residual graph into matching vertices, leaves attached to R, and isolates. The explicit orientations and retained-row dimension computation in sections 7 and 2 of the frozen quadratic-bias proof yield dimension <=g^2/4+(7/2)mg-(17/4)m^2+d n^2, hence codimension >=(49/1024)n^2-(3/2)d n^2-n/2. This uses only g>=15n/16, m<n/16 and the fixed B[G,G]; no distributional assumption on target rows enters. Including masks and B-description the leading margin is >=(49/1024)q-h r-J-(4h+3q)b>q/32>=q^2/512.

In both unbalanced cases the constant factor 2 for interchanging factors is absorbed in C_s. The structural total is at most 3*2^(C_s-q^2 n^2/512). The probability bound for each description is unconditional on the two good target events, so the union bound with section 1 is legitimate. In particular we do not condition the independent selected bits on a random target edge count. This proves (S1).

## 4. Growing density and conditioning

Under (S2), delta n->infinity and C_s/(q^2 n^2)->0. Since binom(n,s)^2<=4^n and s^2>=tau^2 n^2=4 delta n^2, the first term of (S1) is <=exp(-delta n^2/16) eventually. The second term is no larger, and the third is <=3 exp(-q^2 n^2/2048)<=3 exp(-delta n^2/16), using ln 2>=1/2 and delta=q^2/(2^18 K^2). Absorbing the factor 5 proves exp(-delta n^2/32).

For fixed edge count and regular targets use the exact conditioning lower bounds 1/(N+1) and 1/[(N+1)n^n] respectively (N=binom(n,2)), proved by degree-vector balancing in the frozen cubic-bias proof. Under (S2), delta n^2 dominates log(N+1); for the regular ensemble the additional hypothesis ensures delta n^2 dominates n log n. Conditioning then costs at most half the exponential rate for all sufficiently large n.

## 5. Evidence and limits

The new Lean file contains four kernel-checked declarations for the finite disjoint-set incidence count and exact arithmetic, replayed with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true. Axiom audits report only propext, Quot.sound, and Classical.choice. The analytic probability, matrix-to-list and inherited structural reductions are not claimed kernel-checked. The earlier theorem's exact scalar margins, affine parity identity, rectangular affine-downset diagnostics and degree-vector balancing checks remain applicable without changes.

This solves the quantitative extension to the sparse polynomial-density range a<1/2, not the general optimal sparse threshold. The proof uses an upper bound on the ordered-edge marginal; the analogous nearly complete range is not covered. The large-packing probability mechanism still costs q^2 n^2 and the description has O(lambda K n log n) bits; below the square-root density scale a new method is needed. Independent mathematical review and scoped priority remain open. No original source question is counted again.
