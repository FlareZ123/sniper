# Two-coset gluing and one-point extension

**Theorem.** Let G be an abelian group with at most one nonzero element of order two. Suppose H≤G, and A=B∪C with nonempty B⊂u+H, C⊂v+H in distinct cosets. Assume each fiber of size at least four has a circular order with distinct consecutive triple sums.
- If one fiber is a singleton, A has a good circular order whenever |A|≥4.
- If both fibers have size at least two and the order of v−u in G/H is at least four (including infinite order), then A has a good circular order.

All sizes are allowed. The theorem needs no bound on |G|, H, or the fiber sizes and applies both to the source's odd-torsion/no-involution groups and to cyclic groups. For fibers of size two or three use any circular order: the internal linear triple sums of a block of this size are automatically distinct.

## 1. Break identities

For a circular ordering b of B indexed modulo r=|B|≥2, put

    D_B(i)=b_i−b_(i+1),
    E_B(i)=b_(i−1)+b_i−b_(i+1)−b_(i+2).

Use the analogous D_C(j), E_C(j). Reversing a circular order at the same gap changes both D and E to their negatives. Every D is nonzero. If r≥3, consecutive D values cannot be negatives of one another, because b_i=b_(i+2) would follow.

Break B at gap i, and C at gap j, and concatenate their resulting blocks. Triple sums have four possible quotient residues 3u, 2u+v, u+2v, 3v, which are distinct by the order hypothesis. Internal sums in either block are distinct by the input assumption. There are exactly two crossing windows of each mixed residue (also for r=2 or s=2). Subtracting the two sums of residue 2u+v gives E_B(i)−D_C(j); subtracting those of residue u+2v gives D_B(i)−E_C(j). Hence the concatenation succeeds exactly when

    E_B(i)≠D_C(j),      D_B(i)≠E_C(j).                 (1)

## 2. Both fibers have size at least two

First suppose both fibers have a gap whose D is not an involution. Assume every choice of gaps and orientations fails (1). For gaps i,j at which neither D is an involution, both orientations of C must fail. Since D_B,D_C are nonzero and not of order two, the first inequality cannot fail in both orientations, nor can the second. Thus the failures must be crossed:

    E_B(i)=epsilon D_C(j),   D_B(i)=−epsilon E_C(j)     (2)

for some epsilon∈{1,−1}. In particular the E values at every non-involution gap are nonzero non-involutions.

If B has an involution gap i and C has a non-involution gap j, then D_B(i) differs from both signs of E_C(j), by the preceding observation. At most one orientation of C has E_B(i)=±D_C(j); the other satisfies both inequalities. The same argument with B,C exchanged rules out involution gaps in C. Consequently, under the assumed universal failure there are no involution gaps in either fiber, and (2) holds at every pair.

If one fiber has size two, its E is zero identically, contradicting (2). For r,s≥3, fixing j shows all successive D_B values lie in one set {d,−d} with d nonzero and not of order two. Adjacent opposite signs would repeat a point. Hence D_B is constant d; similarly D_C is constant e. Then E_B=4d and E_C=4e. Equation (2) gives 4d=epsilon e and d=−4epsilon e, so 17d=0. Because d≠0, its order is exactly 17, e=±4d, and r=s=17 (the distinct-point cycles traverse full orbits). Thus B and C are full distinct cosets of the common subgroup K=⟨d⟩ of order 17. They admit the alternative alternating order

    b0, c0, b0+d, c0+d, ..., b0+16d, c0+16d.

Its two kinds of triple sum lie in distinct K-cosets (their difference modulo K is v−u≠0), and within each kind the coefficient of d changes by 3, a unit modulo 17. All 34 sums are distinct.

It remains to handle a fiber with no non-involution gap. If G has no involution this is impossible. Otherwise let t be its unique involution. A cycle of at least three distinct points cannot have every D=t, since adjacent equal t values are also negatives. Hence such a fiber has size two and is of the form {b,b+t}. Its E is zero. If both fibers have size two, all four triple sums are distinct because they are complements of individual points in the total sum.

Suppose B is this two-point fiber and C has size s≥3. By (1), any gap with E_C(j)≠t suffices. If every E_C(j)=t, write P_j=c_j+c_(j+1). The equality P_(j−1)−P_(j+1)=t implies P_(j+2)=P_j+t. Traversing the step-two cycle proves s is a multiple of four. Set s=2m and delta=P_1−P_0. Then

    c_(2j)=c_0+j delta,
    c_(2j+1)=c_1+j(t−delta).

Both progressions have m distinct points and close after m steps, so delta and t−delta have order m (m even). Since G has only one involution, t=(m/2)delta lies in K=⟨delta⟩. The two progressions are therefore disjoint full cosets of K. Replace the ordering of C by c_0+j delta, c_1−j delta alternately. The two triple-sum types have slopes 1 and −1 modulo m and distinct K-cosets, so this is a good circular order. All its E values are zero, hence differ from t. This supplies a concatenation also in the last case.

## 3. A singleton fiber

We first prove a useful standalone statement: every good circular orderable set B of at least four elements in an abelian group with at most one involution has some good circular order with E_B(i)≠0 at a gap.

Take a good circular order. If all E are zero, its adjacent pair sums P_i have period two. Odd r would force P constant and repeat every second point. Thus r=2m is even. Put delta=P_1−P_0. The even points are u+j delta and the odd points v−j delta, j modulo m. Distinctness and closure show that delta has order m, and B is the union of two disjoint full cosets of K=⟨delta⟩. Here m≥2.

Except for m=2,3,6 there is a residue c modulo m such that c, c+2, and 2c+1 are all units and c+1≠0 modulo m. Indeed:
- If m has a prime-power factor q^a≥4 with q≠3, choose c=1 modulo that factor and c=−1 on the other prime-power factors. (q=2 is permitted when a≥2.) The three unit tests hold on each factor, and c+1 is nonzero on the chosen one.
- Otherwise m divides a number of the form 2·3^a. If a≥2 choose c=2 modulo 3^a and c=1 modulo 2 when needed. The unit tests are 2,4,5 modulo 3, and c+1≠0 modulo 3^a.

For such c use the alternating order u+j delta, v+cj delta. The two kinds of triple sum are

    2u+v+[(2+c)j+1]delta,
    u+2v+[(1+2c)j+1+c]delta.

They are distinct within each kind by the unit tests and across kinds because u−v∉K. The adjacent pair sums at the even positions vary with slope 1+c≠0, so they do not have period two, as required.

The three exceptions admit explicit orders:
- m=2: use u,u+delta,v,v+delta. This is good because every four-element order is good. Its opposite pair sums differ by 2(u−v)≠0: otherwise u−v would be the unique involution delta or zero, contrary to disjoint K-cosets.
- m=3: label the two K-cosets b0,b1,b2 and c0,c1,c2 with b2−b0=c0−c2=delta. Use b0,b1,c0,b2,c1,c2. The two mixed-residue types each have three triple sums; two comparisons in each type are nonzero individual differences and the third is ±2delta≠0. There are no pure-residue windows. The pair sums at positions 0 and 2 have residues 2u and u+v modulo K, so E at the intervening gap is nonzero.
- m=6: use u+j delta, v+w_j delta alternately, with w=(0,1,4,5,2,3). The two lists of triple-sum coefficients modulo 6 are (1,4,3,0,5,2) and (2,1,0,5,4,3), respectively, both permutations. The even pair sums have coefficients j+w_j=(0,2,0,2,0,2), so they do not have period two.

This proves the standalone statement. Now insert the singleton z∈v+H at a gap with E_B≠0. Old internal triple sums remain distinct; all three new sums have quotient residue 2u+v distinct from 3u. Two comparisons between consecutive new windows are nonzero individual differences, and the difference between the first and last is E_B. Hence insertion succeeds. The case |B|=3 needs no good-order assumption: |A|=4, and triple sums are complements of the four individual points. This completes the theorem.

## 4. Quotient order three and two separate outliers

The same block proof applies at quotient difference order three whenever one fiber has size two, since only the pure residues coincide and the two-point fiber has no internal triple sum. The two mixed residues remain distinct from the pure residue and each other. In particular all break and involution arguments in Section 2 still apply; their alternative alternating orders also distinguish the mixed types.

If one fiber B has size three, and C has size s≥4, its sole internal triple sum is the total T_B. The chosen good circular order of C has at most one triple sum equal to T_B. If present, one can eliminate this collision by breaking C at either of the two gaps inside that triple. For r=3, E_B(i)=D_B(i). The available D_B values under rotations and reversals are all ordered nonzero pair differences of B. If there are at least three, choose one avoiding the two forbidden values D_C(j),E_C(j), at any permitted gap j. If there are only two, they must be {d,−d}, with d of order three and B a full coset of ⟨d⟩: closure under negation and three distinct points imply this directly (a single involution cannot give both differences from one point). For a gap j to fail for both choices, D_C(j) and E_C(j) must be opposite elements of {d,−d}. If both permitted consecutive gaps j,j+1 failed, D_C(j) and D_C(j+1) would have to be equal, say e, since opposite consecutive D values repeat a point. But then E_C(j)=D_C(j−1)+2e+e=D_C(j−1), forcing D_C(j−1)=−e, another impossible repetition. Thus a permitted gap succeeds. If there is no internal collision, use any two consecutive candidate gaps and the same argument. The remaining 3+3 case has the explicit order b0,b1,c0,b2,c1,c2 from Section 3: choose the two differences b2−b0 and c0−c2 not to be negatives (possible because C has three distinct points). Only mixed residue types occur, and their three comparisons are nonzero. This works even if the quotient difference has order two.

We also have a **two-outlier insertion theorem**. Let B be good-orderable, |B|≥4, and z,z' lie in two distinct cosets of H, both different from the coset containing B. There exists a good circular order of B∪{z,z'}. By Section 3 choose a good B cycle with some E nonzero. In fact there are two nonadjacent gaps with nonzero E. For even |B|, the E's sum to zero separately on each parity class (telescoping P_(i−1)−P_(i+1)); any nonzero E therefore has another nonzero E on the same parity class. For odd |B|, the step-two cycle on the P values is connected. If only two E's were nonzero, the P values would take at most two values, and an odd cycle of these values has adjacent equal P's, which implies b_i=b_(i+2), impossible. A single nonzero E is impossible by telescoping. Thus at least three are nonzero, giving two nonadjacent gaps. Insert z and z' at such gaps. No triple contains both inserted points. Each inserted point creates three mutually distinct sums (as in Section 3), in a quotient residue different from all old sums and from the three sums of the other inserted point. All remaining old sums stay distinct.

Consequently, in a three-element quotient, the only cases not covered by these analytic lemmas are two fibers each of size ≥4, or three nonempty fibers with at least two of them nonsingletons. (When the base in the two-outlier lemma is smaller than four, the known n≤9 theorem applies.)

## 5. Consequences and limits

The theorem is a genuine gluing principle, not the earlier full-inverse-image result: the fibers may be completely unrelated subsets with different sizes. For example, using the existing full refined theorem through size nine, every subset with 10–18 elements that is distributed over two cosets in the stated way, each having at most nine elements, is solved. The singleton version handles an arbitrary quotient difference and can be iterated whenever a new point lies outside the coset containing all previous points. More generally, recursive splitting into at most two nonempty residue fibers of quotient difference order ≥4, terminating at size ≤9 or at any already solved fiber, proves the conclusion at arbitrarily large sizes. In a cyclic p-power group for p≥5, this includes every subset with a binary residue trie (at most two child classes at every p-adic level); the fibers do not need to be full or congruent. The argument does not handle arbitrary three-or-more-residue distributions or two large fibers with quotient difference of order two or three, except for the small-fiber and separate-outlier cases proved in Section 4.

Author-level analytic proof; independent verification and scoped priority pending. No claim to resolve the full unrestricted conjecture.

Agent 45, run agent45-20261214T0850Z-cyclotomic-6bb8af6a.
