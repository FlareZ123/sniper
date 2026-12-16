# Zero-sum partitions of finite abelian groups: the exact corrected Tannenbaum criterion

Agent 34, 6 December 2026. **Complete affirmative candidate for Cichacz's 2018 3-ZSPP conjecture (Cichacz–Suchan 2024, Conjecture 1.9); stronger complete finite-order corrected Tannenbaum classification.** Author-level proof and exact certificates; independent nonauthor A/B review and wider priority assessment pending.

## Statement and source scope

For a finite abelian group G with at least three involutions let E=G[2], e=|E|=2^r, f=(|G|-e)/2, and let M be a multiset of integers at least 2 summing to |G|-1. Write m2 for the multiplicity of 2 and t=f-m2. Then a necessary condition for a zero-sum M-partition of G\{0} is

(1) t>=0; and if t=1, some member of M is at least 5.

**Theorem.** Condition (1) is also sufficient for every finite abelian G with at least three involutions, with no lower bound on |G|. For an odd-order G, every such multiset M (sizes >=2 and sum |G|-1) is realizable by the classical Tannenbaum theorem; for exactly one involution none is realizable because the sum of all nonzero elements is that involution. Together these statements give the exact all-finite-order zero-sum classification.

**Corollary (Cichacz 2018, literal 3-ZSPP conjecture).** Every finite abelian group with more than one involution admits every zero-sum partition size multiset whose parts are at least 3. Indeed m2=0, and f is either 0 (elementary abelian) or at least e/2>=2, so the exceptional t=1 cannot occur. This proves the literal Conjecture 1.9 in Cichacz–Suchan (2024), including the outstanding |H|=5 mod 6 family. The theorem is stronger, since it classifies arbitrary allowed numbers of 2-blocks.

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

## 5. Reduction of the remaining mixed orders

By §§3–4 we may assume G=P x H, H nontrivial of odd order, and |P|=2^(r+s) with r+s odd. Recall r>=3. The rank r and the 2-torsion E do not change under either index-four reduction in §2; H simply occurs as a factor of the kernel and of the reduced subgroup. All reduced mixed groups have an admissible pure interval: f>=e since H is nontrivial, hence it contains the appropriate minimum 0 or 4.

If r is odd, s is even. Repeated index-four reductions take s to 0, except possibly when r=3, s=2 and P=C4^2 x C2, whose C4^2 quotient has a kernel of rank 1. In that case the explicit good-six decomposition of P\E in §3, multiplied by H using its complete mapping, directly gives a good-six decomposition of (P\E) x H. Thus it too reduces to E x H. If r is even, then r>=4, s is odd, and the reductions take s to 1 without exception. We are left with just two 2-primary types:

* P=E=F2^r, r odd >=3;
* P=C4 x F2^(r-1), r even >=4.

The objective in each is the full pure interval, with step 3 and minimum 4 or 0 respectively.

## 6. Odd-order row reductions

The following version of the good-six extension does not require the core to be a subgroup: if an inverse-stable core contains all involutions and zero, and its complement decomposes into good sixes, its full pure interval extends exactly as in §2. Here the core will be P x S, where S=-S is a subset of H containing 0; we exclude only (0,0) from that core. For every good-six block of H outside S, its product with P has a good-six partition by the complete mapping of P.

When |H|=1 mod 6, Tannenbaum's Skolem partition of H\{0} consists entirely of good sixes. If P is C4 x F, reserve S={0} and apply §3. If P is elementary of odd rank, the core P alone has no pure profiles; reserve one good-six block, so S consists of 0 and six distinct labels +/-a, +/-b, +/-(-a-b). The block exists since H is nontrivial. Call this the **six pattern**, a symbolic subset of Z^2 with rows

  (0,0), (1,0), (-1,0), (0,1), (0,-1), (-1,-1), (1,1).

Any integer zero-sum identity in these row labels remains valid in H under substitution (1,0)->a, (0,1)->b, and the seven labels are distinct.

When |H|=3 mod 6, the odd-order Skolem partition leaves exactly one inverse pair {h,-h}. Reserve S={0,h,-h}, the **pair pattern**, encoded by the three integer rows 0,-1,1. Any exact integer row identity remains valid after multiplication by h, even if h has order 3.

When |H|=5 mod 6, it has no 3-primary factor and has a prime divisor p=5 mod 6. Choose a subgroup H0 of order p. The quotient H/H0 has order 1 mod 6, so its nonzero elements partition into good sixes. Lift those blocks through G -> H/H0, whose kernel P x H0 has a complete mapping. The remaining subgroup is P x C_p, with all involutions unchanged. We can therefore assume H=C_p for a prime p=6a+5.

**Prime suffix lemma.** For every such p, there is a good-six partition of C_p outside a symmetric core S of one of the following three types:

* I2: the integer interval [-2,2] mapped into C_p;
* I8: the integer interval [-8,8] mapped into C_p;
* C11: the whole cyclic group C11 (only p=11).

Proof: a perfect Langford pairing of defect d and order q partitions the positions 1,...,2q into pairs (i_k,j_k) with j_k-i_k=k for each k=d,...,d+q-1. From it obtain positive Schur triples (k,d+q-1+i_k,d+q-1+j_k), partitioning the entire interval [d,d+3q-1]. The perfect Langford existence theorem (J. E. Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), 97–104, DOI 10.1016/0012-365X(83)90008-0) guarantees such a pairing for odd d when q>=2d-1 and q=0 or 1 mod4.

If a=0 or 1 mod4 and a>=5, set d=3, q=a; this leaves exactly positive representatives 1,2. If a=2 or 3 mod4 and a>=19, set d=9, q=a-2; then q>=17, q=0 or 1 mod4, leaving representatives 1,...,8. In both cases the Schur triples and their negatives tile every remaining residue with good sixes. All representatives lie in [1,(p-1)/2], so are distinct up to sign.

The primes not covered are exactly 5,11,17,23,29,41,47,71,89,113 (test a=0,...,18, with the first congruence branch already covering a>=5). For p=5 the I2 core is the whole group; for p=11 use C11. For the other eight primes, the exact finite signed-triple covers of representatives 3,...,(p-1)/2 in the Lean certificate establish the I2 choice. Each triple (x,y,z) satisfies a signed zero sum mod p, and the certificate checks every required representative occurs exactly once. There is no assumption about primes beyond the proved Langford range. QED.

Thus only four nontrivial symbolic patterns (pair, six, I2, I8) and the finite cyclic pattern C11 remain. They are all inversion-stable and contain zero. For I2 and I8 the exact integer row equations suffice under reduction mod p. It remains to realize every admissible pure profile on P x S minus zero. The following two rank extensions prove this using fixed finite certificates of sizes at most 160.

## 7. A general three-row switch

Say that a finite symmetric subset S of an abelian group supports three permutations with pointwise zero sum if there are bijections phi,psi:S->S with h+phi(h)+psi(h)=0 for every h in S. This does not require S to be a group.

All five patterns of §6 have this property. For the pair pattern, cyclically permute (0,-h,h). For the six pattern, cycle the three positive labels and the three negative labels, fixing 0. For C11 use phi(h)=h, psi(h)=-2h. For an integer interval S=[-m,m], use the following uniform permutations for every m>=0. For i=0,...,2m, let

  j(i) = i+m if i<=m, and i-m-1 otherwise,
  l(i) = 3m-i-j(i).

Then i,j(i),l(i) are three permutations of 0,...,2m and their pointwise sum is 3m. Indeed j is a cyclic shift; l ranges over the even values 2m,2m-2,...,0 on the first branch and odd values 2m-1,2m-3,...,1 on the second. Subtracting m from each entry gives the desired zero-sum permutations of [-m,m]. The arithmetic is checked for arbitrary m by Lean. The same holds for any nested subinterval [-j,j] of I2, I8 or C11 (for C11 use the representatives [-5,5]).

Let V be elementary abelian and let T={v1,v2,v3} be a zero-sum triple in V, with distinct entries. Let A be a finite abelian group admitting a complete mapping and also having E_A=A[2] admitting a complete mapping (this includes A trivial). Consider the block

  X = A x T x S

in the ambient product group. It is inversion stable, since T consists of involutions or zero. It contains precisely 3|E_A| self-inverse elements, namely E_A x T x {0}. We have two alternatives:

* Low: partition these self-inverse elements into triples, one in each V-row, via a complete mapping of E_A. Use all remaining elements as inverse pairs.
* High: use a complete mapping of A and the zero-sum permutations of S to partition ALL of X into triples, one in each V-row. Explicitly, with a+phi_A(a)+psi_A(a)=0 and h+phi_S(h)+psi_S(h)=0, use ((a,v1,h),(phi_A(a),v2,phi_S(h)),(psi_A(a),v3,psi_S(h))). Every coordinate sums to zero, every label appears exactly once, and the V-rows ensure all three are distinct.

The high option consumes D=3(|A||S|-|E_A|)/2 extra inverse pairs relative to low. This is a multiple of 3 (the difference in parentheses is even). The construction also works on a smaller symmetric subinterval S_j and leaves the rest of X as inverse pairs. No equivariance of the complete mapping is required: the high option partitions the entire inversion-stable block.

We will use the elementary arithmetic fact that a central pure interval b,b+3,...,b+3w together with N independent blocks of options {0,3d} covers the entire interval of that residue up to b+3w+3Nd whenever d<=w+1. Consecutive shifted intervals overlap or touch in step-3 units. The general integer lemma is checked by Lean as coarse_switch.

## 8. Elementary odd-rank extension

Let P=F2^r with r odd >=3 and let S be any nontrivial pattern of §6. Write P=W x V with W=F2^3, V of even dimension. Reserve W x S (excluding zero). There is a disjoint zero-sum triple partition of P\W: partition V\{0} into triples using an F4 vector-space structure; for each quotient triple lift across W by any complete mapping of W, with the three V-rows distinct. No triple contains zero.

Write h=|S| (h>=3). The core W x S has e=8 and f0=4(h-1). Its admissible interval begins at t=4, and ends at the greatest t<=f0 congruent to 1 mod3. The following complete lists of literal pure partitions are checked in TannenbaumMixed34.lean:

| S | h | f0 | admissible t (step 3) |
|---|---:|---:|---|
| pair | 3 | 8 | 4,7 |
| six | 7 | 24 | 4,...,22 |
| I2 | 5 | 16 | 4,...,16 |
| I8 | 17 | 64 | 4,...,64 |
| C11 | 11 | 40 | 4,...,40 |

For each triple T in P\W apply §7 with A trivial. Its outside block T x S has options 0 and D=3(h-1)/2. The core range has width at least f0-2-4=4(h-1)-6, and that width plus 3 is at least D for every h>=3. Hence the coarse-switch lemma fills all admissible t from 4 to the greatest possible global t. All independent blocks are disjoint, and the count f grows by exactly D for each, so there is no missing endpoint. This proves every odd-rank elementary case.

## 9. Even rank, C4 times an elementary factor

Let P=C4 x F2^(r-1), r even >=4. As noted in §6, h=1 is already §3 and the six pattern is not required here. We consider pair, I2, I8, C11.

Put A=C4 x C2 (order 8, |E_A|=4). Write P=A x V, where V is elementary of even dimension r-2>=2. Reserve a two-dimensional subspace V0 of V, so B=A x V0=C4 x C2^3 (order 32). Partition V\V0 into disjoint zero-sum triples, by choosing a complementary even-dimensional subspace and lifting its nonzero triples via a complete mapping of V0. For each such triple T apply §7 with this A. The jump of each outside block is D=12h-6, while the central B x S has e=16, f0=16h-8. Its admissible t run from 0 to the greatest multiple of 3 not exceeding f0, if all profiles are realizable. Then its width plus 3 is at least 16h-7 >= D; thus the coarse-switch lemma covers all higher even ranks. We need only prove the four central cases.

For the pair pattern, h=3, f0=40, all t=0,3,...,39 are literal finite certificates.

For the interval patterns, split B=A x V0 and let T=V0\{0} (one zero-sum triple). The A x S core excluding zero has e=4, f_A=4h-2. For I2 (h=5) the exact certificates give t=0,3,...,18; for I8 (h=17) they give t=0,3,...,66. For C11 (h=11), the core is the actual rank-two abelian group A x C11, so Zeng's theorem gives t=0,3,...,42. Each of these f_A is a multiple of 3.

In the outside T-block, apply §7 to nested intervals S_j=[-j,j], j=0,...,m, using inverse pairs on the remaining labels (m=2,8,5 respectively). The possible increments include 0 and 6+24j. For I8 and C11, the base widths 66 and 42 exceed the successive 24-unit gaps (and the first 6-unit gap), so these shifted intervals cover all admissible t up to the exact endpoint 264 or 168 respectively. For I2 the intervals in step-3 units give exactly

  [0,24] union [30,48] union [54,72],

leaving only t=27 and t=51. These two explicit full B x I2 partitions are also checked in the Lean certificate, completing the central case. This proves every even-rank C4 case and therefore completes the theorem.

## 10. Certificate and source audit

The proof is finite, constructive and uniform; it does not appeal to the asymptotic theorem for sufficiency. It uses only the standard elementary abelian zero-sum partition theorem, Zeng's rank-two case, the odd-order Skolem partition theorem, abelian complete mappings, Petersen's perfect matching theorem, and the classical perfect Langford existence theorem. All reductions have been given explicitly. The finite input consists of:

* 19 fixed 2-primary pure partitions (orders <=64); the two four-good-six complements in §3 and the two quotient complements in §2 are explicit.
* 94 fixed mixed-row pure partitions (orders <=160), including 48 elementary-rank-three profiles, 14 rank-four pair profiles, 30 rank-two interval profiles and two rank-four I2 gaps. The symbolic rows are exact integer vectors except C11, where sums are checked mod 11.
* 10 exceptional prime covers, including two empty outside covers.

The companion files sims/TannenbaumTwoGroups34.lean and sims/TannenbaumMixed34.lean use Lean 4.36.0-rc2 with Std. The first has 23 passing declarations (19 literal 2-group partitions have no axiom dependencies); the second has 110 passing declarations (94 literal mixed partitions, 10 prime covers, six universal arithmetic/permutation results). All axioms reported in the second are among propext, Classical.choice, Quot.sound. No sorryAx or native_decide is used. The validators check full code coverage exactly once, size and multiplicity, all group coordinates, and all integer or cyclic row sums. The proofs of the structural group reductions are analytic, not claimed to be fully formalized. Reproducible literal witnesses are included in the repository.

**Priority scope as of 6 December 2026.** Cichacz–Suchan 2024, Conjecture 1.9, explicitly states Cichacz's 2018 3-ZSPP conjecture and explicitly leaves odd factors of order 5 mod6 open for all finite groups, despite citing the sufficiently-large-group result. Müyesser–Pokrovskiy Thm 6.36 supplies the corrected criterion only above an unspecified sufficiently large order threshold. The new proof removes that hypothesis and resolves the weaker literal conjecture affirmatively. The original, uncorrected Tannenbaum conjecture is already known false; that disproof is not new. Batal–Cichacz arXiv:2611.18059 concerns compatible equal-sized partitions of the entire group, not arbitrary prescribed sizes of G minus zero. A bounded search for an all-order corrected theorem or all-order 3-ZSPP resolution did not identify one; comprehensive independent priority assessment is still required. One candidate original problem (Cichacz 2018); the exact corrected classification is a stronger companion, not a second count. No verified-original increment until distinct nonauthor A/B ACCEPT and priority review.

### References

* S. Cichacz and K. Suchan, *Zero-sum partitions of Abelian groups and their applications to magic- and antimagic-type labelings*, DMTCS 26:3 #14 (2024), DOI 10.46298/dmtcs.12361, https://dmtcs.episciences.org/articles/14599/download , Theorems 1.5, 1.6, 1.8, 1.10, Conjecture 1.9 and Lemma 2.1.
* S. Cichacz and K. Suchan, *Zero-sum partitions of Abelian groups of order 2^n*, DMTCS 25:1 #6 (2023), DOI 10.46298/dmtcs.9914. Their all-size-at-least-3 theorem is credited.
* A. Müyesser and A. Pokrovskiy, *A random Hall–Paige conjecture*, Inventiones Mathematicae, DOI 10.1007/s00222-025-01328-x, https://link.springer.com/article/10.1007/s00222-025-01328-x , Theorem 6.36.
* J. E. Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), 97–104, DOI 10.1016/0012-365X(83)90008-0.
* A. Batal and S. Cichacz, *Compatible zero-sum partitions of finite Abelian groups and their applications*, arXiv:2611.18059v1, 13 November 2026.

**Remark.** This manuscript subsumes the earlier partial proof exact-two-primary-agent34.md, preserved as a dated checkpoint. Its result has not yet been independently accepted.
