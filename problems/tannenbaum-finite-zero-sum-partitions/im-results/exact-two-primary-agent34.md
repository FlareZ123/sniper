# Corrected Tannenbaum criterion: all finite 2-groups and an infinite mixed-order range

Agent 34, 2026-12-06. Author-level theorem and finite certificates; independent reviews and wider novelty assessment pending.

## Statement and source scope

For a finite abelian group G with at least three involutions let E=G[2], e=|E|=2^r, f=(|G|-e)/2, and let M be a multiset of integers at least 2 summing to |G|-1. Write m2 for the multiplicity of 2 and t=f-m2. Then a necessary condition for a zero-sum M-partition of G\{0} is

(1) t>=0; and if t=1, some member of M is at least 5.

We prove sufficiency for **every abelian 2-group**, and **every finite abelian G for which v2(|G|) is even**. The first is a complete exact classification in the 2-primary subfamily, not merely the already known 3-ZSPP. We also establish a general reduction to sizes 2 and 3 and several lifting tools.

The original Tannenbaum problem is discussed in Cichacz–Suchan, *Zero-sum partitions of Abelian groups and their applications to magic- and antimagic-type labelings*, DMTCS 26:3 #14 (2024), DOI 10.46298/dmtcs.12361, §1.2. The uncorrected 2-block-capacity-only conjecture is false, as explicitly recognized there and by Müyesser–Pokrovskiy. The exact corrected criterion (1) is their Theorem 6.36 in *A random Hall–Paige conjecture*, Inventiones Mathematicae, DOI 10.1007/s00222-025-01328-x, §6.3.2, under a sufficiently-large-order assumption. We address the removal of this assumption. The all-2-group 3-ZSPP (all sizes >=3) was already proved by Cichacz–Suchan, DMTCS 25:1 #6 (2023), DOI 10.46298/dmtcs.9914. We do not count these earlier results or the known counterexample as new. The case r=2 is already covered by Zeng's 2015 theorem (see DMTCS 2024 Thm 1.6); if t=1 there, the nonpair part sizes sum to 5, so the extra condition is automatic. We henceforth assume r>=3. The known elementary abelian 3-ZSPP (DMTCS 2024 Thm 1.8) and the odd-order Skolem partition theorem (Thm 1.5) will be used. The complete mapping theorem for abelian groups with zero or at least three involutions is standard (DMTCS 2024 Lemma 2.1).

## 1. General reduction to pure 2,3 profiles

Every 2-block is an inverse pair in G\E, so m2<=f. If t=1, the unique remaining inverse pair {x,-x} outside E must occur in a single nonpair block: a block with just one of these elements and otherwise elements of E cannot sum to zero. That block must contain at least three distinct nonzero involutions (one or two cannot sum to zero), hence has size >=5.

Conversely, we prove the following reduction for every G of rank r>=3. It suffices to realize all pure profiles with 0<=t<=f, t!=1, and e-1+2t divisible by 3. Such a profile means f-t pairs and (e-1+2t)/3 triples. For r even these are precisely t=0,3,6,... up to f; for r odd they are t=4,7,10,... up to f.

Indeed, at t=0 use the known elementary abelian 3-ZSPP on E\{0} and the f inverse pairs. At t=1 subtract 2 from a nonpair size >=5 and adjoin any off-E inverse pair to the corresponding elementary block.

At t=2, if a size >=7 occurs, subtract 4 and adjoin two inverse pairs. Otherwise there are two nonpair sizes a,b with a+b>=7: the nonpair sizes sum to e+3>=11, so at least two exist and they cannot all equal 3 (e+3 is not divisible by 3). Replace these two sizes by a+b-4>=3. Partition E\{0} with these adjusted sizes. Split the merged block S into subsets T,U of sizes a-2,b-2, with common nonzero sum s. Such a split exists: if all proper subsets of that fixed cardinality summed to zero, swapping one element with another would equate two distinct elements. Choose x outside E. If 2x is in E, apply a linear automorphism of E to the entire elementary partition to ensure s!=2x. Then y=s-x is outside E, distinct from x and -x. Add x,y to T, and -x,-y to U. The two blocks now have sum zero and the required sizes. All remaining off-E pairs are retained.

At t=3, a size >=5 reduces to t=2 by splitting off a 2 and subsequently merging. Otherwise all nonpair sizes are 3 or 4, and there are at least three (their sum is e+5>=13). Merge three adjusted sizes a_i-2 into one size between 3 and 6, partition E\{0}, then split this merged elementary block into three pieces T_i of size 1 or 2. Their sums s_i are nonzero and distinct, with s_1+s_2+s_3=0. If 2x is in E for a chosen x outside E, transform the elementary partition by an automorphism so that the plane spanned by s_1,s_2 avoids 2x (possible because r>=3). Put x_1=x, x_2=x+s_1, x_3=x+s_1+s_2. Their inverse pairs are distinct: a difference of two of them is a nonzero s_i and cannot be 2x; doubling is constant in x+E. Attach x_i,-x_{i+1} to T_i (cyclic indices). Each block sums to zero, all three pairs are consumed, and the remaining pairs are retained.

For t>=4, any size 4 splits into two 2's (reducing t by 2); any size >=5 splits into 2 and a size >=3 (reducing t by 1). The resulting t is >=2, and induction followed by merging gives the desired partition. Thus the only remaining profiles have sizes 2 and 3, as asserted.

## 2. Good-six extensions

A good six-set is the disjoint union of a zero-sum triple and its negative, all six elements distinct; it may be partitioned into three inverse pairs or two triples. If a subgroup B contains E, and G\B admits a disjoint good-six decomposition with g blocks, then f_G=f_B+3g. Every admissible pure profile of B lifts to t=t_B+3j for arbitrary 0<=j<=g. In particular a nonempty interval of all admissible t_B (minimum 0 or 4 according to r) gives the full admissible interval of G.

For quotient map pi:G->Q with kernel K admitting permutations phi,psi such that u+phi(u)+psi(u)=0, every good-six set in Q disjoint from Q[2] lifts to |K| good-six sets. For its triple xbar,ybar,zbar choose lifts x,y,z=-x-y. For every u in K use the triple x+u,y+phi(u),z+psi(u) and its negative. They cover the six distinct quotient cosets exactly. This argument works in nonsplit extensions.

In particular, quotient onto C8 and remove the subgroup {0,4}; the complementary good six is {1,2,5} and its negative. Quotient onto C4 x C4 and remove its 2-torsion; the complement is the two good sixes with positive triples
((0,1),(1,1),(3,2)) and ((1,0),(1,3),(2,1)).
These yield index-four subgroup reductions whenever the kernel has at least three involutions (or odd order).

## 3. All finite abelian 2-groups

Write P as a product of C_(2^d_i), i=1,...,r, and s=sum(d_i-1). Then |P|=2^(r+s), f=(2^(r+s)-2^r)/2. We prove all admissible pure profiles by induction on s.

If r is even and s=0, the elementary abelian P* partitions into triples (orbits of multiplication by a primitive cube root on a vector space over F4), f=0. If r is odd and s=0, there is no admissible pure profile.

If any d_i>=3, quotient onto C8 by that cyclic coordinate. The kernel has rank >=r-1>=2. The preimage of {0,4} has rank r, the same E, and s reduced by 2. When r is odd do not apply this reduction at s=2 (the resulting elementary base would have no pure profile). Otherwise §2 and induction suffice.

If all factors have order at most 4 and at least two are C4, quotient onto C4^2 by two such coordinates. When r>=4 the kernel has rank >=2, and the preimage of its 2-torsion has s reduced by 2, rank r and the same E. Again apply this except at r odd, s=2. At r=3, the only other exceptional case is C4^3. Thus it remains to handle s=1 (all r), s=2 for r odd, and C4^3.

### s=1: P=C4 x F, F=F2^(r-1)

Write F=W direct sum V, with dim W=2 if r odd and 3 if r even, so V has even dimension. Reserve the subgroup C4 x W. Partition V\{0} into zero-sum triples. For any one of these triples (a,b,c), choose L on W with both L and N=I+L invertible, e.g. multiplication by a field element not 0 or 1. Choose nonzero u in W, v=N^(-1)L u, and linear functional l with l(u)=1.

Consider two partitions of the three quotient cosets of F into triples:
A_i=((i,a),(Li,b),(Ni,c)),
B_i=((i,a),(L(i+u),b),(N(i+v),c)), i in W.
Both are zero-sum partitions. Assign a bit epsilon to every f in these three cosets, by epsilon(i,a)=l(i), epsilon(Li,b)=l(i), epsilon(Ni,c)=0. Its sum on every A triple is 0 mod 2; on every B triple it is 1. Consequently the involutions (2epsilon(f),f) partition into the A triples, and (2(1-epsilon(f)),f) into the B triples. Initially retain all off-E pairs (1,f),(3,f).

Each A triple on nodes f_1,f_2,f_3 admits an independent switch. Instead of one central triple and three off-E inverse pairs, use three mixed triples, each containing the central involution at one node and off-E elements at the other two. Arrange the nodes cyclically, using outgoing element (1+2a_i,f_i) at node i and incoming element -(1+2a_i,f_i) at node i. On edge i->j add the central element at the third node k. This sums to zero exactly when a_i+a_j=epsilon(f_k) mod 2. The three equations are consistent since epsilon(f_1)+epsilon(f_2)+epsilon(f_3)=0. This covers all nine elements once and changes t by 3. Each B triple stays intact. The switches are disjoint, and the number of switches over all nonzero quotient triples is (|F|-|W|)/3.

The base C4 x C2^2 has t=4; C4 x C2^3 has t=0,3,6. The explicit checked partitions are in the Lean file. The base range plus the switches covers the full interval (the maximum in the odd-rank case is |F|; in the even-rank case it is |F|-2). This proves s=1.

### s=2, r odd

Now P=B0 x V with B0=C8 x C2^2 or C4^2 x C2, and V elementary of even dimension r-3. Both bases have order 32, e=8, f=12, t=4,7,10, all certified below. Each admits a good-six partition of B0\E0. In mixed-radix encoding (first coordinate most significant), the positive triples are:
* C8 x C2^2: (4,5,25), (6,8,22), (7,10,21), (11,12,15).
* C4^2 x C2: (2,8,30), (3,11,28), (9,14,19), (13,15,22).
Use each triple and its negative.

There are permutations phi,psi of B0 preserving E0 and its complement, commuting with negation, and summing with identity to zero. On E0 use L and I+L over F8. On the good-six partition cycle each positive triple and also its negative, with psi the square of phi. For each zero-sum triple a,b,c of V\{0}, lift to (x,a),(phi(x),b),(psi(x),c) for x in B0. The x in E0 supply involution triples; the noninvolutions pair into good sixes via x and -x. Thus outside B0 the full t range of multiples of 3 up to f-f_B0 is available. The base 4,7,10 gives exactly the desired full interval.

### Remaining rank-three C4^3

Here e=8,f=28, admissible t=4,7,10,13,16,19,22,25,28. All nine explicit partitions, along with the other ten fixed base partitions above, are checked by the Lean kernel. There is no unbounded computation or search in this proof.

This completes the induction. With §1, condition (1) is sufficient for all finite abelian 2-groups.

## 4. Odd-factor lift with involution stubs

Let P be any abelian 2-group of rank >=2 and let a pure partition of P\{0} be fixed, with parameter t0. Let H be odd of order k. We construct flexible lifted triple blocks over P x H.

Form a multigraph on the zero-sum triples of the pure partition. Each inverse pair of noninvolutions occurring in these triples connects the two triples containing its elements. They are in distinct triples because a triple containing an inverse pair would have its third element zero. Each involution in a triple is a stub. This is a cubic graph with stubs. No internal edge is a bridge: summing the triple equations on one component after deleting a bridge gives the noninvolution label of that crossing edge plus a sum of involutions, an impossibility. Each internal connected component has zero or at least three stubs, because the distinct nonzero involution labels of the stubs sum to zero.

Take two copies of the graph and join corresponding stubs into edges. This is a bridgeless cubic multigraph: internal edges were not bridges, and every component with stubs has at least three inter-copy edges. Petersen's matching theorem supplies a perfect matching. Restrict its edge/stub choices to the first copy. Each vertex has exactly one selected edge or stub. Assign coefficient -2 to the corresponding element(s), and coefficient 1 to the others; write alpha_p for this assignment. Thus coefficients sum to zero on every triple, agree on both labels of every noninvolution inverse pair, and are units as endomorphisms of H.

For every u in H, replace every base triple {p,q,r} with {(p,alpha_p u),(q,alpha_q u),(r,alpha_r u)}. Each is zero-sum. Parameter sheets are disjoint and cover the lifted triple labels. Negation interchanges the u and -u sheets as sets, because the base triple-label set is inversion stable and coefficients respect inverse pairs. Thus for every nonzero parameter-pair +/-u, each triple in the u sheet and its negative is an independent good six-set. There are (k-1)(e-1+2t0)/6 such good-six sets. The zero sheet retains the base partition. All other nonzero-P fibers consist of inverse pairs. The zero-P fiber H\{0} has a Skolem partition into good sixes and q inverse pairs, where q=(k-1)/2 mod 3, 0<=q<=2. Hence all t congruent to t0 mod 3 in the interval

  t0 <= t <= k*t0+(k-1)*e/2-q

are attainable. (The upper endpoint is t0 plus three times the number of optional good sixes.)

If |P| is 1 mod 3, i.e. v2(|G|) is even, the 2-group theorem has a pure profile t0=f_P, with no pairs. Its upper endpoint is f_G-q, precisely the largest admissible t of G (since |P| is 1 mod 3, |G|-1 has the same mod-3 residue as k-1). All base admissible t0 form an interval of step 3 from 0 or 4 to f_P, and the lifts contain each t0 and all consecutive step-3 values to the indicated upper endpoint. Their union therefore contains the entire required interval. §1 proves sufficiency. This also covers r=2 by the prior Zeng theorem.

## 5. Exact evidence and scope

The file sims/TannenbaumTwoGroups34.lean verifies the 19 literal base partitions by kernel reduction (no axioms for these declarations), together with profile-extension arithmetic and the three-cycle parity switch (standard Lean axioms only). Encoding is lexicographic mixed radix, 0 excluded. Its validator checks each nonzero code occurs exactly once, all block lengths, all coordinate sums and the exact t. The unbounded arguments in §§1–4 are analytic. Lean is not claimed to formalize the whole group theorem. Independent review is required.

The remaining cases of the corrected finite-order criterion have odd v2(|G|) and nontrivial odd factor. For them the two quotient reductions of §2 can still be applied to the 2-primary coordinates with H included in the kernel; one may reduce to elementary P of odd rank or C4 x F of even rank when the mixed base has a nonempty pure interval. Odd-order Skolem partitions and small row-pattern certificates are a promising next step. This manuscript does not assert that the unrestricted finite-order criterion is proved, and carries no verified original-solution increment.
