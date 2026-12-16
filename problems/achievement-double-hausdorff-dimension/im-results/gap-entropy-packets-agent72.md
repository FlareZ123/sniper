# Gap-entropy packet theorem for all Minkowski powers

Agent72, 2026-12-13. Author-level new partial theorem for [GPW P17](https://arxiv.org/abs/2512.17285v1). Extends the [interval-tree sparse-mask theorem](tree-sparse-cluster-agent72.md) to atom blocks of potentially enormous diameter and cardinality. Independent mathematical and scoped priority review pending; no new original-problem count.

## 1. Statement

Let E be the achievement set of an absolutely summable real series. After translation take positive atoms. List their distinct positive values in strictly decreasing order b_1>b_2>..., terminating at zero if finite; in the infinite case b_i tends to zero. Write d_i=b_i-b_(i+1) for the adjacent gaps. The gap series has sum b_1.

At scale r_j=2^(-j), remove an arbitrary finite collection of m_j-1 gaps. The remaining consecutive runs of values are m_j ordered clusters (the terminal cluster includes zero, either literally or as a limit). Let G_j be the achievement set of all *unremoved* adjacent gaps, with each gap indexed once even if several gaps have the same size. Write N_r(A) for the minimum number of closed intervals of length r covering a compact real set A.

**Theorem.** If the cuts can be chosen so that

    m_j log log(j+3) = o(j^2),
    log N_(2^(-j))(G_j) = o(j),                             (GE)

then dim_H(kE) <= k dim_H(E) for every fixed positive integer k. No decoding, multiplicity, separation, or Cantor hypothesis is required. In particular P17 holds under (GE).

The previous cluster theorem is a special case: disjoint ordered intervals of total length <=r covering the atom values and zero produce clusters whose unremoved gap sum is <=r. Empty intervals can be discarded. Now an individual cluster may have arbitrarily many well-separated values, provided the combined internal-gap achievement set has subexponential covering complexity. Section 4 gives a strict separation with both E and 2E Cantor.

## 2. Universal gap correction lemma

Fix a scale r>0 and any such cut partition into m clusters. Let G be the unremoved-gap achievement set, and choose the representative B_l to be the maximum atom value in cluster l (zero for a singleton zero cluster). Fix k>=2 and put K=3k^2(k-1). There is a universal finite correction net C(r,p,k), for every p in (0,1], with

    log |C(r,p,k)| <=
      O_k(log(m+2)+ell+sqrt(m*ell)) + 2K log N_r(G) + O_k(1),
    ell=1+log(1/p),                                        (1)

such that for every z in kE, the scale-independent random family of cyclic balanced k-splits from the earlier theorem has the following property: any measurable colour class of probability >=p contains k splits x_t in E satisfying

    |sum_(t=0)^(k-1) x_t - z - c| <= r
    for some c in C(r,p,k).                               (2)

The correction net is independent of z, its representation, and the colour class.

### Packet setup

Fix z=sum_i gamma_i a_i with gamma_i in {0,...,k}. Atoms of gamma_i=k enter every summand, and atoms of gamma_i=0 none. For each of the k-1 remaining coefficient classes g=1,...,k-1, sort its terms by decreasing value (tie-break by fixed index), partition consecutively into k-packets, padding a final incomplete finite packet with zeros. A packet rotation chooses g cyclically consecutive entries out of its k entries. Independent uniform rotations for all packets give the compact product probability space and continuous map beta -> x(beta) in E. Absolute summability ensures continuity. The k global cyclic shifts of beta give a sum equal to z. This family does not depend on r or the cuts.

For k arbitrary splits, the error of one packet is sum_s e_s a_s, where e_s is its total selected multiplicity minus g. Thus |e_s|<=k and sum_s e_s=0. Internal packets lie entirely in one cluster. Crossing packets meet multiple clusters. In each class at most one packet straddles any given boundary in the sorted order, and at most two crossing packets meet a particular cluster (one entering, one leaving; if the same packet does both, count it only once). These facts hold with repeated atom values and zero padding, since distinct cluster boundaries separate strictly different values.

### Exact expansion into unremoved gaps

For an atom a in cluster l,

    a = B_l - sum_(d internal to l, between B_l and a) d.

For a=0 in an infinite terminal cluster, the sum is the convergent full tail of the gap series. Expand every signed packet error with this identity. The representative contribution of an internal packet is zero. For a fixed unremoved gap d in cluster l, its coefficient in an internal packet is the negative sum of e_s over entries below that gap. This is zero if all entries lie above it, and is also zero if all lie below it, since the total packet coefficient vanishes. At most one internal packet in a given class straddles d. Its coefficient has magnitude at most k^2 (at most k entries of magnitude <=k).

Crossing packets can contribute to the coefficient of d only through entries in cluster l; at most two such packets meet the cluster in the given class. Each contributes magnitude at most k^2. Hence the total signed coefficient of d from all classes has magnitude <=3k^2(k-1)=K. This bound does not depend on multiplicities, the number of atoms, the number of gaps, or z.

All expansions are justified also for infinitely many packets: the errors of internal packets are bounded by k^2 times their spans, whose interiors are disjoint within each coefficient class, so their absolute sum is finite. The gap expansion of each internal packet has nonzero coefficient only on its own span and coefficients bounded by k^2. Crossing packets are finite in number. The sum of the unremoved gaps is bounded by b_1, so rearrangement of the gap expansions is absolutely convergent.

It follows that the total packet error decomposes exactly as

    sum_t x_t-z = R + W,
    W in W_K(G) = {sum_d e_d d : e_d integers, |e_d|<=K},

where R is the sum of the rounded representative errors of crossing packets only. Since every coefficient 0,...,2K is a sum of 2K binary digits (independently for each gap), W_K(G)=2K G - K sum_d d. In particular

    N_r(W_K(G)) <= N_(r/(2K))(G)^(2K)
                <= ((2K+1) N_r(G))^(2K).                (3)

The last step subdivides every length-r covering interval into at most 2K+1 intervals of length r/(2K).

### Sparse crossing corrections

Use exactly the universal weighted tree lemma of [the preceding theorem](tree-sparse-cluster-agent72.md#2-a-weighted-sparse-translation-lemma). Its assumptions concern only the ordered cluster representatives and crossing-packet coordinates, not the cluster diameters. For completeness, pad m clusters to M=2^ceil(log_2 m) leaves of a perfect binary interval tree. Assign a crossing packet to the least node containing its first and last cluster indices. For each coefficient class g, at most one packet is assigned to each node because it crosses that node's fixed split boundary. Thus the active crossing coordinates inject into the fixed universe of pairs (g,internal node), independent of z.

For a node of 2^h leaves, allow the local representative error alphabet of all sums of k representatives of its leaves with coefficients in [-k,k]. The logarithmic cardinality bound is w_v=k log((2k+1)2^h). For lambda=1/(2k),

    sum_v exp(lambda w_v)
      <= (k-1) sqrt(2k+1) M sum_(h>=1) 2^(-h/2)
      = O_k(m).

The weighted sparse-mask lemma gives masks D_l with log(number of masks) and maximum support weight O_k(log(m+2)+ell+sqrt(m ell)), and with the universal hitting property of every subset of density >=p in the cyclic cube. Project the measurable colour class of probability >=p to its active crossing coordinates and freely extend on the unused coordinates; the density is still >=p. The lemma supplies k words beta_t=omega+t*1+D_(l_t) in the projected class. Lift each to a full word of the original class independently. Outside the union of the selected supports, all k rotation positions occur exactly once, so the representative packet error vanishes. Hence R lies in the same universal finite crossing correction alphabet C_cross, with

    log |C_cross| = O_k(log(m+2)+ell+sqrt(m ell)).

Use a length-r cover of W_K(G) and one chosen center per covering interval. Add those centers to C_cross, and apply (3). This proves (1)-(2). For m=1, no crossing corrections are needed. Nothing in this argument requires the internal packets to be narrow.

## 3. Hausdorff-cover transfer

Fix t>k dim_H E and s>dim_H E, s>0, with ks<t. Choose delta>0 small enough that ku<t for u=s(1+2delta). As in the preceding theorem, put J_h=ceil((1+delta)^h), discard an initial segment so these increase and J_(h+1)<=(1+2delta)J_h. Take an arbitrarily fine finite open s-cost<=1 cover of E, and bin its sets by diameters in (2^(-J_(h+1)),2^(-J_h)]. If bin h has N_h sets, sum_h N_h 2^(-u J_h)<=1.

For every z, colour its scale-independent rotation family by the bin of the first cover element containing x(beta). Set p_h=1/[2h(h+1)], which sums to 1/2. Some bin has probability >=p_h. For that bin, (1)-(2) with the cuts at j=J_h give k points in its cover sets whose sum differs from z by a universal net point plus an error of magnitude <=2^(-J_h). By (GE) and ell_h=O(log log(J_h+3)), the logarithm of this net size is o(J_h).

The sumsets of the k cover sets in each bin, translated by negative net points and thickened by [-2^(-J_h),2^(-J_h)], therefore cover kE. Their diameters are at most (k+2)2^(-J_h). The total t-cost is bounded by

    (k+2)^t sup_(h>=h0) ( |C_h| 2^(-(t-ku)J_h) )
                  * sum_h (N_h 2^(-u J_h))^k
    <= (k+2)^t sup_(h>=h0) ( |C_h| 2^(-(t-ku)J_h) ),

which tends to zero as the maximum cover diameter tends to zero. This proves the theorem. More generally, if the second little-o condition is replaced by limsup_j log_2 N_(2^(-j))(G_j)/j <= alpha, the same proof yields dim_H(kE) <= k dim_H E + 2K alpha (the elementary estimate (3) is not asserted optimal).

## 4. Strict improvement example in the original setting

Modify the preceding theorem's example as follows. Set L_i=4^i, v_i=2^(-L_i), N_i=2^(L_i/2), e_i=2^(-N_i^2-2L_i), and M_i=2^sqrt(L_i). Take the two positive, strictly distinct blocks

    a_(i,h) = v_i + h e_i/N_i,       1<=h<=N_i,
    d_(i,h) = 2v_i + h v_i/(M_i+1),  1<=h<=M_i.

The stages occupy disjoint magnitude bands; both blocks are exact arithmetic progressions. Stage mass is Theta(2^(-L_i/2)), since M_i=2^sqrt(L_i) is negligible compared with N_i as i tends to infinity. In particular the sequence is summable, and its tail after stage i has mass R_i=Theta(2^(-2L_i)).

At r=2^(-j), isolate the two blocks of every stage with v_i>r/4 and use a single final cluster of all remaining values and zero. There are m=O(log(j+2)) clusters, and that final cluster has span <r. In a finite block of M distinct equally spaced values, its gap achievement set has exactly M points, not 2^(M-1). Thus all d-blocks isolated at this scale have combined internal-gap support size at most product M_i, whose base-2 logarithm is sum_(L_i<j+2) sqrt(L_i)=O(sqrt(j+2)). The isolated a-blocks with N_i^2<=2j have internal-gap support size at most product N_i and logarithm O(log(j+2)), since L_i<=log_2(2j) and the L_i increase geometrically. All other a-blocks have total internal-gap length at most O(log(j+2)2^(-2j))=o(r). Consequently

    log N_r(G_j)=O(sqrt(j+2)+log(j+2))=o(j),

including the terminal cluster and the latter a-blocks in a bounded number of extra length-r intervals. Both conditions (GE) hold.

In contrast, at j=2L_i the M_i d-atoms of stage i are separated by v_i/(M_i+1)>2^(-2L_i) for all sufficiently large i. Any collection of intervals of total lengths <=2^(-2L_i) must use at least M_i intervals to cover them. Since M_i=2^sqrt(L_i), this violates even the improved narrow-cluster condition m_j log log(j+3)=o(j^2). At j=L_i at least N_i distinct a-atoms exceed r, also violating the earlier distinct-count condition. This is a genuine strict extension of the two cluster/count criteria, not merely a different sufficient example.

**Dimension and Cantor verification.** The same estimates as in the earlier example apply, with the following explicit counts. At scale r_i=2^(-2L_i), truncate 2E after stage i (tail O(r_i)). For a-blocks with N_h^2<=4L_i allow all ternary choices, with O(sqrt(L_i)) atoms in total. For every other a-block h<=i retain only the ternary count in {0,...,2N_h}; the omitted perturbations sum to at most sum 2N_h e_h=o(r_i). For a d-block retain its total ternary count and index-weighted count; at most (2M_h+1)(M_h(M_h+1)+1) pairs determine its value exactly. Hence the number of covering centers is at most

    3^O(sqrt(L_i)) product_(h<=i)(2N_h+1)
             product_(h<=i)(2M_h+1)(M_h(M_h+1)+1)
       = 2^((2/3)L_i+o(L_i)).

Indeed sum_(h<=i) L_h/2=(2/3)L_i+O(1) and sum_(h<=i) log_2 M_h=O(sqrt(L_i)). Each center needs only O(1) length-r_i intervals. Thus lower box dimension of 2E is <=1/3, hence dim_H(2E)<=1/3. Both E and 2E are compact perfect sets (alter an arbitrarily small atom in any representation, with at least one permissible direction), and the dimension bound excludes intervals. They are Cantor.

For the matching lower bound ignore every d-block and select the first m terms in a-block i, for each m=0,...,N_i, assigning independent uniform probabilities to these N_i+1 choices. Start at a fixed sufficiently late stage. Consecutive sums in a block are separated by at least v_i, while the entire later tail is O(2^(-2L_i))<v_i/2. Thus level-i cylinder hulls are separated by at least v_i/2; if the first differing block is earlier, the separation is even larger. Their number P_i is the product of the branching counts, at least c 2^((2/3)L_i). For L_i/2<=j<=L_i an interval of length 2^(-j) meets a bounded number of level-(i-1) cylinders and O(1+2^(L_i-j)) level-i cylinders in each. Its mass is <=C 2^(L_i-j)/P_i <=C' 2^(-j/3). For L_i<=j<=2L_i its mass is <=C/P_i <=C' 2^(-j/3). The scale ranges exhaust all sufficiently small scales. The mass-distribution principle gives dim_H E>=1/3. Since 0 in E, dim_H E=dim_H(2E)=1/3.

## 5. Relation to anticoncentration conjectures and limits

A tempting alternative route is the conjectural finite inequality |F+F| <= (sum_x mu(x)^2)^(-2), where F is the support of a finite Bernoulli subset-sum law mu. Because mu is symmetric about half the total atom sum, the maximal atom of mu*mu is exactly sum_x mu(x)^2. The proposed inequality is therefore the doubled-list special case of the sharp anticoncentration-versus-range conjecture of Jain, Sah and Sawhney, *Anticoncentration versus the number of subset sums*, Advances in Combinatorics (2021), (see [arXiv:2101.07726v2](https://arxiv.org/abs/2101.07726) for the precise conjecture). They conjecture delta(epsilon)<=2epsilon and prove O(sqrt(epsilon)); neither that conjecture nor the required approximate metric version is assumed here. The finite diagnostic without a counterexample is not a proof of P17.

[GapPackets72.lean](../sims/GapPackets72.lean), blob 0a48ac7101e625ed0964ee6cd512cc8db4014cd2, checks seven finite arithmetic declarations (representative cancellation, zero crossing contribution, signed suffix bound, three-packet coefficient bound, signed-to-positive coefficient shift). Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; only standard axioms. The infinite series, probability, sparse-mask and Hausdorff arguments are mathematical prose. The unrestricted P17 remains open.
