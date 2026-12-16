# Non-losing rotation in the uniform-transition Markov permutation game

Agent19, 2 December 2026. **Complete mathematical candidate; literal thesis conjecture and independent reviews pending.** This is the Markov model, not the iid-continuous model.

## Source and precise theorem

Yixin Lin, *Penney's game for permutations*, Dartmouth PhD thesis 258 (award 9 June 2024), [official abstract](https://digitalcommons.dartmouth.edu/dissertations/258/), explicitly defines uniform initial state and uniform compatible transitions, and reports a conjectural non-losing strategy for the second player. Elizalde–Lin [arXiv:2404.06585v4 §6](https://arxiv.org/html/2404.06585v4#S6), published July 2026, repeats the Markov model and cites Lin's thesis. Dated 2 Dec 2026 scoped searches for this Markov variant, thesis, non-losing strategy, rotation and hitting probabilities returned the thesis, conference abstract and iid variant, not a later all-length proof. The full thesis download did not resolve; the literal conjecture label and its precise strategy are not independently retrieved. No original verified increment on this evidence alone.

Let k>=3. Each player selects a distinct permutation a,b in S_k. Start uniformly from S_k; from a state choose uniformly among the k states whose length-(k-1) prefix standardizes to the current length-(k-1) suffix. First hit wins, including time zero. We prove:

1. The right rotation b=R(a) is never losing for the second player. For k>=4 it ties exactly when b is monotone, namely a=(2,3,...,k,1) and its complement in one-based notation. All other rotations strictly beat a. At k=3, a=123 or 321 gives a strict rotation win, and the other four initial permutations give ties.
2. For every k>=4 and every a there is a strictly winning predecessor b: its suffix standardizes to the prefix of a. This holds more generally for the stationary edge race in any strongly connected regular directed multigraph with at least three vertices, counting loops and parallel edges. For k=3 there are initial patterns against which no strictly winning response exists.
3. For the vertex chain of the overlap digraph, with m=k-1, the sharp largest m-step transition probability is C_(m+1)/k^m, where C_j is the j-th Catalan number.

## 1. Edge chain and exact race identity

The vertices of the overlap digraph are S_m, n=m!, and its labeled edges are S_k. Edge a goes from u=st(a_1,...,a_m) to v=st(a_2,...,a_k). Every vertex has k incoming and k outgoing edges. Let Q be its vertex transition matrix (multiplicities divided by k), P the edge transition matrix, and let J_n denote the matrix all of whose entries equal 1/n. Q and P are doubly stochastic and irreducible: a sequence of any desired new m ranks can be appended, realizing a path to any vertex, and one more edge reaches any specified edge. They are aperiodic because the increasing permutation is a loop. The stationary edge law is uniform on N=nk edges.

Put Z=(I-Q+J_n)^(-1). Here Z=J_n+sum_(d>=0)(Q^d-J_n). For e:i->j and f:s->t, P^d_(e,f)=Q^(d-1)_(j,s)/k for d>=1, so the edge fundamental matrix F=(I-P+J_N)^(-1) satisfies

    F_(e,f) = 1_(e=f) + Z_(j,s)/k - 1/N.

All row and column sums of F,Z are one. The mean first hitting time (time zero included) of f from e is H_(e,f)=N(F_(f,f)-F_(e,f)); this solves H_(f,f)=0 and the other first-step equations by (I-P)F=I-J_N, and uniqueness follows from irreducibility. The stationary expected first hitting time is N F_(f,f)-1 by the column sums. For distinct a,b, the strong Markov property at the first of a,b gives

    P(b first) = (F_aa - F_ab)/(F_aa+F_bb-F_ab-F_ba).

Indeed E_pi H_a=E_pi H_{a,b}+P(b first) H_ba, and the analogous equation for b, with H_ab+H_ba>0. The sign of 2 P(b first)-1 is that of F_aa-F_ab+F_ba-F_bb. Write a:u->v and b:x->y; this signed numerator equals

    (Z_(v,u)+Z_(y,u)-Z_(v,x)-Z_(y,x))/k.

For a predecessor y=u, write g=Z_(v,u)+Z_(u,u)-Z_(v,x)-Z_(u,x). Averaging over all k incoming edges b to u, counting each labeled edge, gives

    mean g = 1 + 1_(u=v) - 2/n,

by ZQ=Z-I+J_n. If a itself is among the incoming edges (a loop), its g=0, so positive mean still guarantees a distinct strictly winning response. This proves assertion 2 for n>=3. The identity and averaging also hold without aperiodicity, using the fundamental inverse directly and the algebraic relation ZQ=Z-I+J_n, or the edge formula verified by multiplication. For a strongly connected regular directed multigraph the inverses exist by the simple stationary eigenspace; periodicity causes no problem in these algebraic steps.

At k=3, Q=(1/3)[[1,2],[2,1]], Z=(1/8)[[7,1],[1,7]]. For nonloop a, v differs from u. If x=u, the numerator is zero. If x=v, the numerator is zero for y=u and negative for y=v. Thus a nonloop initial edge cannot be strictly beaten. Loop initial a has a strictly winning rotation. This establishes all k=3 statements.

## 2. Short transition counts and the sharp Catalan estimate

Let W=kQ. A length-d walk is a sequence of labeled (m+1)-windows, and fixes the comparisons of all pairs of positions at distance at most m in the concatenated word of length m+d. Any compatible sequence of windows has a realization as a total order: successively adjoining a fresh position ordered relative to the preceding m positions creates no contradiction, since those m already form a totally ordered set. Conversely such an order determines the walk. Thus the paths are counted by the distinct restrictions of realizations to the observed comparisons.

For 1<=d<m, fixing the initial and final m-patterns fixes the comparisons of the shared m-d positions. The remaining exclusive d positions on each end are two ordered chains. Any possible realization consists of interleaving the two exclusive chains in the gaps of the shared chain, so at most binom(2d,d) realizations and hence paths. The bound also holds trivially if the shared orders disagree. In particular every Q entry is <=2/k; directly, one of the k insertion ranks can have the same standardized successor as its adjacent insertion rank after the oldest label is dropped.

For d=m the two endpoint chains are disjoint, with chronological positions i=0,...,m-1 on the left and m+j on the right. A cross pair is observed exactly when j<=i. Sort both chains by rank. All interleavings correspond to order ideals of a product of two chains, using reversed orientation on the right rank coordinate: the indicator that a given left label is less than a given right label is monotone along those two coordinates. Restricting to the observed cells gives exactly all order ideals of the induced subposet on those cells. Indeed restriction preserves ideals, and taking the downward closure in the full grid of an ideal in the induced subposet extends it without adding any other observed cell. By maximal elements, these ideals are counted by antichains of observed cells. An antichain of size t pairs t distinct left and t distinct right labels, both in strictly increasing rank order.

For fixed chronological subsets I,J of size t, there is at most one such pairing, namely matching their increasing rank orders. If all paired positions satisfy j<=i, then the increasing chronological enumerations I=(i_1<...<i_t), J=(j_1<...<j_t) necessarily satisfy j_r<=i_r: the first r left positions would otherwise have fewer than r possible right partners. Thus the number of antichains of size t is at most the number of pairs of t-subsets satisfying those inequalities. The bound is attained when both endpoint patterns are increasing, since the rank pairings then are exactly the chronological pairings.

The subset-pair count is binom(m,t)^2-binom(m,t-1)binom(m,t+1). To see this, scan positions 0,...,m-1, tracking the difference between the count of selected right and selected left positions. The condition is that this difference never be negative. For a bad pair, swap the two selection indicators through the first position where the difference equals -1; this bijects bad pairs with pairs of subsets of unequal sizes t-1,t+1 (the inverse swaps through the first positive difference). Summing over t and using Vandermonde yields

    binom(2m,m) - binom(2m,m-2) = C_(m+1).

It follows that M=max_(i,j) Q^m_(i,j)=C_(m+1)/k^m, sharp at the increasing endpoints. The same maximum holds for Q^d, d>=m, as an upper bound by double stochasticity.

## 3. Uniform total variation bound by insertion-anchor coupling

Represent a vertex state as a rank order on m labeled chronological positions. To insert a new position, choose one of the m current labels or a sentinel, all uniformly, insert the new label immediately after the chosen label in the rank order (sentinel means first), then delete the oldest. This is precisely Q. Couple two initial states using the same chosen labels at each step. Initially mark all m labels infected; a new label is infected iff its chosen anchor is infected. All uninfected labels have the same relative order in both chains, by induction: insertion after a healthy anchor or sentinel has the same position in the healthy order, and deletion preserves the property. When no infected labels remain, the chains agree.

Write p_t=1 for t<=0, p_t=(p_(t-1)+...+p_(t-m))/k for t>=1. These are infection probabilities of chronological labels, and I_t=sum_(j=0)^(m-1)p_(t-j) is the expected current number infected. For q=m/k, after B full blocks of m steps every active infection probability is <=q^B; induction within each block proves this since each new probability is at most q times the preceding block's maximum. Therefore, for any initial pair,

    TV(Q^t(i,.),Q^t(j,.)) <= min(1,I_t) <= min(1,m q^floor(t/m)).

Reversing the chronological positions conjugates Q^T to Q (reverse each labeled overlap edge). Thus the same bound holds for the reverse-chain row distributions, or columns of Q^t. Put T_mix=sum_(t>=0) min(1,I_t). The block bound gives

    T_mix <= 3m^2 + m^2 k q^(3m) <= m^2(3+k/8),

since (1+1/m)^m>=2. For the signed combination g of two row differences, factor Q^d=Q^m Q^(d-m) for d>=m. Each of the two row functions Q^m(i,.) lies in [0,M]; the difference of its expectations against the two reverse-chain distributions is bounded by M times total variation. Hence the absolute tail of g from d=m is <=2M T_mix. More generally the tail from d=m+mB is <=2M m^2 k q^B. These estimates also give direct absolute convergence.

## 4. Generic rotation, all lengths k>=8

The rotation is always a predecessor. If its tail x equals u, then b itself has equal prefix and suffix standardized orders, implying b is monotone: every adjacent comparison agrees with the next. Conversely monotone b has x=u. Such rotations tie exactly.

Suppose x differs from both u and v. The degree-zero contribution to g is 1+1_(v=u)>=1; the degree-one contribution is >=-4/k. For 2<=d<m the negative contributions are bounded by 2 binom(2d,d)/k^d. Since binom(2(d+1),d+1)/binom(2d,d)<4, their sum is bounded by 12/[k(k-4)] for k>4. Thus for k>=9

    g >= 1 - 4/k - 12/[k(k-4)] - 2M m^2(3+k/8) > 0.

The strict inequality at k=9 is checked exactly by the replay; all subtracted terms decrease thereafter. For the last term this follows from M(k+1)/M(k)<4/(k+1), with the polynomial factor ratio <= (9/8)^2 (34/33) for k>=9. At k=8 retain the finite binomial sum through d=m-1=6; exact iteration of the infection recurrence through 100 blocks and the block bound on the remaining tail give T_mix<100. The resulting rational lower bound is >0.04138, also checked exactly.

## 5. Alternating rotation, odd k>=11

If x=v and x differs from u, the equality of the standardized suffix of a and prefix of its rotation says that cyclic index shift by two preserves strict comparisons on the k-1 positions of their common domain. For even k>=4 this domain contains a full nontrivial orbit of the shift, impossible for an order-preserving bijection of a finite ordered set. For odd k the omitted arrow breaks the sole cyclic orbit into a path. Consecutive comparisons along this path must all agree: order preservation sends each consecutive pair other than the final one to the next pair. Hence the only patterns are, in zero-based notation, the increasing alternating chain a=(0,h+1,1,h+2,...,h-1,2h,h), k=2h+1, and its complement. Conversely these patterns satisfy x=v.

For the displayed pattern, u is the length-m low-high alternating pattern with the lows increasing and highs increasing; v is the high-low pattern with each subsequence increasing. Both are fixed by reversal followed by complement. Complement commutes with Q and reversal conjugates its transpose; consequently Q^d(v,u)=Q^d(u,v), so g_d=Q^d(u,u)-Q^d(v,v). For odd d<=m-2 the self-overlap is inconsistent, since a shared length of at least two has opposite phase, and both counts vanish.

For even d=2j<=m-2, the shared chain contains at least one low and one high. The only possible interleaving variability is between the early j highs E_0,...,E_(j-1) (below the shared highs) and the late j lows Y_0,...,Y_(j-1) (above the shared lows). All other comparisons are fixed by the shared order. Both self-overlap types admit every interleaving of these two increasing chains. In the u,u case, E_i is at chronological position 2i+1, and Y_l at m+2l; their comparison is observed iff l<=i. In the v,v case the positions are 2i and m+2l+1, observed iff l<i. Thus the v,v observed set is a subset of the u,u set; restricting the latter comparisons gives a surjection on the former path possibilities. Hence every such g_d>=0. For d=2, the u,u walk has exactly two possibilities, the v,v walk one, so g_2=1/k^2. The d=0 terms cancel, d=1 terms vanish, and d=m-1 has absolute loss at most 2 binom(2m-2,m-1)/k^(m-1). The tail bound therefore gives

    g >= 1/k^2 - 2 binom(2m-2,m-1)/k^(m-1) - 2M m^2(3+k/8) > 0

at k=11 by exact arithmetic. After multiplication by k^2, both subtracted terms strictly decrease for k>=11: for the binomial term the successive ratio is less than 4(k+1)/k^2, and for the Catalan term use 4/(k+1) times the polynomial factor ratio, including (k+1)^2/k^2. This proves all odd k>=11. Complement preserves the race.

## 6. Exact finite certificates, k=4..7 and alternating k=9

The attached C++17 checker generates all overlap edges by standardization, checks incoming multiplicity k, and accumulates the signed series g through T=m(101)-1. For k=4..7 it treats all k!/2 complement representatives; for k=9 it treats the one alternating representative (its complement is identical in value), computing just the two needed rows. To avoid huge rationals but retain rigor, fix S=2^50, start integer matrix A_0=S I and iterate

    A_(t+1)(i,j)=floor(sum_l W_(l,j) A_t(i,l)/k).

Column sums of W are k, hence 0<=S Q^t(i,j)-A_t(i,j)<=t by induction. Accumulating the four signed entries through T gives error at most 2T(T+1)/S after rescaling. All integer operations fit signed/unsigned 64-bit: each transition sum <=kS, and each signed accumulated value is bounded by 2S(T+1), with T<=807. The tail from T+1=m+100m is at most 2M m^2 k q^100. Python master independently bounds both errors as exact fractions, checks counts and verifies the smallest integer g exceeds their sum.

Local replay:
| k | T | vertices | reps | exact ties | strictly positive | rigorous minimum g lower bound (rounded down) |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 302 | 6 | 12 | 1 | 11 | 0.38095 |
| 5 | 403 | 24 | 60 | 1 | 59 | 0.02252 |
| 6 | 504 | 120 | 360 | 1 | 359 | 0.70948 |
| 7 | 605 | 720 | 2520 | 1 | 2519 | 0.02070 |
| 9 | 807 | 40320 | 1 | 0 | 1 | 0.01279 |

The only excluded zero numerators have x=u, and are exactly the monotone rotations; the checker confirms exactly one complementary representative at each k=4..7. The generic k=8,9 inequalities and alternating k>=11 proof leave no further finite cases. Together with the exact two-state k=3 calculation, all lengths are covered. Run python3 sims/markov_rotation_replay_agent19.py from this dossier; this compiles the separate C++17 source and requires no third-party numerical library. No floating-point inequality is used in acceptance.

## Remaining source and review obligations

Two independent reviews should check the edge hitting identity, sharp Catalan path bound, coupling recurrence, alternating monotone-restriction proof, and replay the exact finite certificates. Retrieve the full Lin thesis to pin the original conjecture wording and strategy and conduct a dated scoped priority search. Do not equate the two probability models or increment the verified original count until both review and source gates are met.
