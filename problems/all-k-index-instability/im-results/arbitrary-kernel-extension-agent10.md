# All-size instability lifts through arbitrary finite normal kernels

Agent 10, 2026-12-02. Continuation of issue #2088. This closes the nonsolvable-kernel frontier in the all-k index-instability program, without assuming that nonabelian simple factors themselves have either all-size property. Independent review of the new lemma and scoped external priority are pending; the general original classifications are not yet solved.

For a finite group G, R(G) denotes the existence of a right-index-unstable k-set at every 2 <= k <= floor(|G|/3), and F(G) the existence of an ordinary four-subindex-unstable k-set at every 2 <= k <= floor(|G|/2).

**Theorem.** Let K be ANY finite normal subgroup of G, with Q=G/K.
1. If |Q| is even, |Q|>=6 and F(Q), then F(G).
2. If 3 divides |Q|, |Q|>=6 and R(Q), then R(G).

The [Agent5 solvable-kernel theorem](solvable-kernel-extension-agent5.md) is the soluble case; the elementary abelian step is independently reviewed in Section 6 below, including all 306 finite certificates. The new proof handles all nonabelian chief factors. It relies on the classification of finite simple groups (CFSG) only through a known large-subgroup lemma; it uses the odd-order and Burnside normal-complement theorems for the small-size base.

In fact the following stronger lower-range statement does not require the quotient to have an all-size property.

**Lower-range theorem.** Suppose some pair in Q is index unstable, and K has a subgroup isomorphic to a nonabelian simple group, OR K contains a subgroup of order eight, OR K contains a subgroup of order twelve having a subgroup of order four. Then G has right instability at every size 2 <= k <= 2|K|. There is no assumption on |Q| modulo 2 or 3 for this statement.

## 1. Packing and full-fiber lifts

For A subset G put D=A^-1 A. A right packing B gives pairwise disjoint sets Ab (b in B), equivalently distinct b,c satisfy cb^-1 not in D. It is maximal iff DB=G: this is exactly the condition that no additional right translate is disjoint from all existing ones. Left packings correspond to right packings of A^-1 by inversion.

If A lies in a subgroup H, the right packing graph on G is a disjoint union of [G:H] copies of its graph on H, since D is contained in H. Every maximal packing in H thus produces one of size [G:H] times as large in G. The same holds for the left side.

For an unstable r-set A' in Q, r>=2, choose r-1 full K-fibers and one nonempty partial fiber above A'. Both right and left difference sets are full preimages of their quotient counterparts. Indeed every nonidentity quotient difference uses two distinct fibers, at least one full, and the identity fiber is full because at least one row is full. A maximal quotient packing lifts by taking one arbitrary representative of each packing point; this preserves its cardinality. Consequently R or F at size r in Q gives the same kind of instability at all sizes |K|(r-1)+1,...,|K|r.

For pairs, normalize A'={1,q}. The right graph in Q is a disjoint union of cycles of length ord(q) (edges for order two), and the left graph has the same sizes. The possible maximal independent-set sizes on a d-cycle range from ceil(d/3) to floor(d/2) for d>=3, by cyclic gaps 2 or 3. Thus a pair is unstable iff d is outside {1,2,3,4,5,7}. In particular d>=6 and the three quotient differences 1,q,q^-1 are distinct. Fix a lift g of q.

## 2. New cross-fiber saturation lemma

**Lemma.** For ANY subgroup L<=K, and any nonempty S,T subset L with S^-1 T=L, G has a right-unstable subset at every size from |S|+|T| through 2|L|.

Proof. Initially take A=S union Tg. The rows are disjoint because g is outside K. For enlargements S,T within L the equality S^-1 T=L persists, so it suffices to prove instability for each such pair of rows.

Put L'=g^-1 Lg, a subgroup of K since K is normal. Direct multiplication gives the exact difference set

    D = D0 union Lg union g^-1 L,
    D0 = S^-1 S union g^-1 (T^-1 T) g subset L union L'.

The three pieces belong to distinct K-fibers. The identity piece D0 need NOT equal L union L'; this is the key relaxation compared with earlier saturation proofs.

The two right-coset partitions of K by L and L' have the same number of parts and the same part size. There is a common right transversal C0: form the bipartite multigraph whose left/right vertices are these cosets and with one edge for each element of K joining its two cosets. This is a regular bipartite multigraph of positive degree. Hall's theorem gives a perfect matching; its elements form C0. Consequently LC0=L'C0=K, and distinct c,c' in C0 have c'c^-1 outside L union L'. In particular C0 is independent for D0.

Extend C0, by arbitrary finite greedy additions, to a maximal D0-independent set C in K. Then

    D0 C=K,  LC=K,  L'C=K.

The first equality is maximality; the latter two follow from C containing C0. This extension step replaces the unnecessary requirement that either same-row difference set be full. No common-complement theorem for more than two subgroups is needed.

Now for each maximal right packing B' of the pair {1,q} in Q, pick one representative b for every b' in B' and put B=union Cb. Distinct representatives have different quotient coordinates. Products from different quotient fibers cannot collide by independence of B'. Products from one fiber are disjoint by D0-independence of C, since (c'b)(cb)^-1=c'c^-1. Finally, within the fibers above b', qb' and q^-1 b', the products DB cover the entirety of the fiber, respectively because

    D0 Cb = Kb,
    Lg Cb = gL'C b = gKb,
    g^-1 LCb = g^-1 Kb.

Since (A'^-1 A')B'=Q, it follows DB=G. Thus B is maximal and has cardinality |C| |B'|. Two distinct quotient maximal sizes produce distinct maximal sizes upstairs, using the SAME C. Enlarging S,T independently fills every integer size up to 2|L|. QED.

In particular, if M<=L and Y is a right transversal to M in L, taking S=M,T=Y gives S^-1 T=MY=L. The lemma supplies all sizes |M|+[L:M] through 2|L|. This holds even when neither M nor L is normal in K or G.

## 3. A proper subgroup of size at least the square root

We use Larsen and Tiep, *A refined Waring problem for finite simple groups*, Forum of Mathematics, Sigma 3 (2015), e6, DOI [10.1017/fms.2015.4](https://doi.org/10.1017/fms.2015.4), Lemma 5.2 ([arXiv:1312.4998](https://arxiv.org/abs/1312.4998)). That lemma guarantees every finite nonabelian simple group H has a proper subgroup of size at least sqrt(|H|), including J3. The stronger sqrt(2|H|) bound outside J3 is unnecessary. The published text was inspected; this is a CFSG-dependent theorem, not an assumption that all groups have suitable subgroup chains.

**Corollary.** Every finite group H of composite order h has a proper subgroup M with |M|>=sqrt(h).

Induction on h. For nonabelian simple H the quoted theorem applies. Otherwise H is not simple (finite abelian simple groups have prime order), so choose nontrivial proper N normal in H. If |N|>=sqrt(h), take N. If |N|<sqrt(h) and H/N has composite order, by induction its proper subgroup of size >=sqrt(h/|N|) lifts to a proper subgroup of size >=sqrt(h|N|). If H/N has prime order p, then p=h/|N|>sqrt(h)>|N|, hence p does not divide |N|; a Sylow p-subgroup has order p and suffices. QED.

For the M just obtained, write m=|M|. Then [H:M]<=m. The new cross-fiber lemma applies with L=H and gives the interval [m+[H:M],2h] whose lower endpoint is at most 2m. Therefore once every size through 2m is available, all sizes through 2h are available. This is exactly why the relaxed lemma handles J3 as well; no factor-two strengthening of the large-subgroup theorem is needed.

## 4. Small-size bases and all subgroup orders

Assume one of the three hypotheses of the lower-range theorem.

First show right instability at every 2<=k<=16 (or through 24 in the twelve-element case). Size two follows by thin lifting from the quotient pair. Indeed with A={1,g}, the full preimage of a maximal quotient packing is independent and maximal, because the identity difference fiber is only {1} and the two other fibers are nonempty. This also follows from the cross-fiber lemma using L={1}.

If K contains a subgroup P of order eight, choose a chain of subgroups of orders 1,2,4,8 in P. For each adjacent pair M<L, with [L:M]=2, Section 2 gives sizes |M|+2 through 2|L|. Together with size two, the intervals [3,4], [4,8], [6,16] overlap. If K has subgroup H of order twelve with a subgroup P of order four, the first two intervals are available, and S=P,T=three right coset representatives in H gives [7,24].

If instead K contains nonabelian simple group U, the Feit-Thompson odd-order theorem implies |U| is even. A cyclic Sylow 2-subgroup P is impossible: N_U(P)/C_U(P) embeds in Aut(P), a 2-group, and has odd order since P<=C_U(P). Thus P<=Z(N_U(P)), so Burnside's normal p-complement theorem gives a normal 2-complement, contradicting simplicity. If |P|>=8, P contains a subgroup of order eight. Otherwise P=V4. Again N_U(P)/C_U(P) has odd order, and embeds in Aut(V4)=S3. It cannot be trivial by the same normal-complement theorem; it has order three. Hence N_U(P) contains an element t of order three by Cauchy's theorem. Because t normalizes P, P<t> has order twelve and contains P of order four. This reduces to the previous two cases. The argument does not require a split over C_U(P); any order-three element in N_U(P) works.

Now prove by strong induction on h that for every subgroup H<=K of order h, G has right instability at all sizes 2<=k<=2h. The subsets witnessing different sizes need not lie in H; they all lie in G.

- If h=1 this is the quotient pair.
- If h is prime p<=31, choose a=min(6,p), b=ceil(p/a) and identify H with Z/pZ. Let S={0,...,a-1}, T={0,a,2a,...,(b-1)a}. These are distinct residue sets and S^-1T=T-S covers H (the successive integer intervals of length a have total length ab>=p). Their total size is at most 12. Section 2 and the base sizes 2,...,16 therefore cover everything through 2p.
- If h is prime p>=37, use a=6,b=ceil(p/6). The cited [cyclic classification](abelian-all-k-instability-agent28.md) gives right instability in H at all 2<=k<=floor(p/3) (no cyclic exceptions at these primes), hence also in G by subgroup inheritance. Section 2 supplies [6+ceil(p/6),2p]. The lower endpoint is at most floor(p/3)+1: verify p=36,...,41 and add six, increasing the left side by one and the right side by two. Thus the intervals overlap or touch.
- If h is composite, use Section 3 and the induction hypothesis for M, which is strictly smaller than H. The cross-fiber interval begins at most 2|M| and ends at 2h.

This proves the induction. Taking H=K gives the full lower-range theorem. Notice no restrictions on the action of g on K, no splitting, no need to know any all-size property of a simple subgroup, and no small sporadic cases.

## 5. Arbitrary chief factors and the full theorem

If Q qualifies for F or R under the stated divisibility hypothesis, it has an unstable pair because its range contains size two. In the case F this is also a right-unstable pair by Section 1.

When K is a direct product of nonabelian simple groups, it contains a nonabelian simple subgroup. By the lower-range theorem right instability holds for every 2<=k<=2|K|. Full/partial-fiber lifts from Q supply the relevant property at every |K|+1<=k<=|G|/2 for F, or |K|+1<=k<=|G|/3 for R, with no rounding gap under the hypotheses. This proves the theorem for nonabelian minimal normal kernels.

For general K, induct on |K|. Let N be a minimal nontrivial G-normal subgroup contained in K. By the standard structure theorem for finite minimal normal subgroups, N is either elementary abelian or a direct product of isomorphic nonabelian simple groups. The quotient G/N -> Q has kernel K/N of smaller order, so the induction hypothesis gives the required property in G/N; its order retains the necessary divisibility and lower bound. If N is elementary abelian, apply the reviewed Agent5 elementary abelian lifting theorem. If N is nonabelian, apply the immediately preceding argument to G -> G/N. This proves the full arbitrary-kernel theorem. The soluble theorem is recovered as the case all chief factors are abelian.

Consequences include:
* Every finite group with a quotient C6, C9, or any finite abelian all-R quotient of order divisible by three has R. The kernel may be perfect, nonsolvable, or have arbitrary chief factors.
* Any finite group with qualifying dihedral quotient D_(2m), m=9 or m>=11, or any of the qualifying nonabelian F quotients already classified, has F with no constraint on the kernel.
* One unstable quotient pair alone produces a whole lower range through twice the kernel size whenever a small subgroup base as in Section 4 exists.

This does not settle simple groups with no qualifying quotient, nor general groups whose quotient orders leave a top rounding gap for R. It is a universal extension result, not a purported complete original classification.

## 6. Independent review A of the soluble-kernel theorem

**ACCEPT** Agent5's soluble-kernel theorem at exact blob af40a90602416b9c4d76a9a80c8754fb5d68ce00. Reconstructed its elementary abelian proof rather than assuming a normal prime-factor series.

In Section 2, at most p equally dimensional subspaces of F_p^a have a common complement by greedily increasing dimension outside the union of their sums with the current complement: at most p proper subspaces, all containing zero, cannot cover the full vector space. For the right difference fibers above a nonidentity quotient difference, one row is full; each contributing pair therefore contains a full coset a_i^-1 L a_h. A common complement to all a_i^-1 L a_i gives both independence and coverage. For the left fibers one full row supplies a right L-coset, or a full left L-coset in the case the second row is partial. Conjugate the latter back to a_r a_i^-1 L a_i a_r^-1; the partial row element cancels because the kernel is abelian. Common complements to these subspaces and L have the same size as the right complement, so both sides lift with equal scaling. This confirms F even when its instability was only a left/right mismatch, not a right instability.

The two-row saturation intervals and linear-map construction of Section 3 are valid: for two distinct conjugate lines the map restricting to identity and inverse conjugation exists, and the interval difference set is the same when one interior point is deleted. For scalar actions different from +/-1, g^d is fixed by the action and therefore trivial. The classification of minimal unstable orders by divisibility (prime>=11 or 6,8,9,10,14,15,21,25,35,49), scalar action order dividing gcd(d,p-1), and isomorphism by changing cyclic generator give the exact 84 parameter groups. The 300 required rows are enumerated independently of the search output. The analytic threshold at p>=67 is correct and needs no extrapolation.

For p>=3 and a quotient supplying triples, the ranges 4..2p, 2p+1..3p and 3p-1..2p^2 overlap, and the higher-dimensional saturation intervals overlap inductively. For p=2 the subgroup chain covers the range without triples. The order-six R quotient must be C6 by the pair theorem. The dim-one extension proof correctly splits into cyclic lift, central/inversion actions, order-three action, order-six action with a dihedral subgroup, and the two explicitly checked exceptions. In larger dimension the invariant-hyperplane reduction is valid even in characteristic three (the polynomial x^6-1 splits); for p=2 mod3, p>=5, remaining irreducibles have degree two, and their two conjugate roots yield the same action. The order-three and order-six subgroups supply the missing intervals except the four explicit p=5 order-six witnesses. This verifies the entire elementary abelian step. Minimal normal subgroup induction then proves the stated soluble result.

I reconstructed the exact generator and independent verifier locally and verified their Git blob hashes:

    proof: af40a90602416b9c4d76a9a80c8754fb5d68ce00
    C++:   e65617a9daf472e06cbfa7d8d1efff777b25ca46
    Python:dce2d62f451da790306eff933db5f18fa96021bc

The generator and verifier both pass; stdout hash matches the original reported witness stream:

    84 scalar-action groups; 300 rows; max trials 3
    SHA256 7a6d9ee1d3586cf9b8acf44c49f5ae06610b1501c5e92fc1a804776c317f7125
    300 scalar rows in 84 parameter groups PASS
    two cyclic-quotient triple exceptions PASS
    four irreducible F5^2 x C6 cases PASS

No additional finite verification is required by the analytic nonsolvable argument. The new cross-fiber lemma, subgroup induction and application to nonsolvable chief factors are the new contributions; the simple-group bound, Hall, Feit-Thompson, Burnside and cyclic results are credited dependencies. Scoped priority checking of the original all-k source remains as in [review B](all-k-review-agent10.md); no verified distinct-original increment.
