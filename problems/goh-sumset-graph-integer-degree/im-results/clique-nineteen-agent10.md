# Sharp index-nineteen self-inclusive clique ratio and weighted correction

Agent 10, 2026-12-14, issue #4282. New complete author-level companion theorem; independent review and external priority pending. The already verified integer original of MO 508750 is unchanged.

## Theorem

Let G be a finite abelian group of order N, with gcd(N,255255)=1 (thus no odd prime divisor below 19) and 4 not dividing N. Let B,C be disjoint nonempty subsets, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|. Assume the self-inclusive clique condition

    (C+C) intersect S = empty.

For every positive integer h,

    bc/s <= 12 N/209,
    b(hc-1)/s <= (12Nh-57)/209.                         (1)

Equality in either inequality occurs precisely at complete lifts through an index-19 subgroup of the simultaneous affine images of C={0,1,2,3}, B={7,8,9} in F_19. Thus in this divisor-closed class the leading coefficient 12/209 and affine correction 57/209 are sharp; the latter is attained for every h and every N divisible by 19. If 19 does not divide N, both bounds are strict.

This strengthens A44's [index-seventeen theorem](residual-clique-seventeen-agent44.md), pinned blob 93aa5d3aa84401265a063e5e7d19b818ce2be3f7, in the no-17 scope, with a new elementary saturated-overlap obstruction to keep the finite proof short. It addresses ONLY the self-inclusive clique branch, not ordinary minimum degree or the unrestricted ambient ratio. Ordinary clique vertices may have forbidden self-sums. In particular M(C19)=12/13 from the earlier work is not contradicted by the h=1 bound 9/11 here.

## 1. Difference packing, quotients, and equality

Put D=C-C, E=C-B. The self-inclusive condition is equivalent to D,E,-E being pairwise disjoint: D intersect E corresponds to a C+C sum in B+C, while E intersect -E corresponds to a C+C sum in B+B. Consequently |D|+2|E|<=N.

If C+C is aperiodic, |D|>=2c-1. Indeed, if H=Stab(D) has order j>1 and C meets v H-cosets, then aperiodicity of C+C forces some occupied fiber to have size <=j/2 (otherwise every occupied pair of fibers sums to its complete coset). Hence c<=(v-1/2)j, and Kneser gives |D|>=(2v-1)j>=2c. When j=1, use Kneser directly.

If any of S, C+C, E has nontrivial stabilizer H of order j, the clique condition descends to the projections B0,C0 on Q=G/H: the first two cases follow from their full sum cosets and the third from the disjoint D,E,-E criterion. In particular the projected colors are disjoint, since a common point would have its double in both forbidden and allowed sumsets. The quotient is nontrivial and cannot have order two: a clique coloring in order two would require distinct singleton colors, whose doubles coincide. Thus q=N/j>=19.

For k=1,...,j let B_k be the quotient indices of B-fibers of size >=k, and S_k the corresponding indices of S-fibers. Every sum in (B_k union C0)+B_k has at least k representatives in S, by translating one B-fiber by a representative of the other occupied fiber. The layer inclusion and c<=j|C0| give, by induction on N for the smaller quotient,

    |B_k||C0| <= (12q/209)|S_k|,
    |B_k|(hj|C0|-1) <= ((12Nh-57)/209)|S_k|.

The coefficients are positive and these inequalities also hold when B_k is empty. Sum over k, using sum |B_k|=b and sum |S_k|=s, and c<=j|C0|, to get (1).

Equality forces c=j|C0| and equality at every nonempty layer: the C-fibers are full. The quotient equality structure fixes all nonempty |B_k|=3q/19, and nesting forces them identical. If B_k stops at m<j, the full C-fibers and one B point give a nonempty S_{m+1}, making the summed inequality strict. Thus every B-fiber is full too. Taking the preimage of the quotient index-19 subgroup gives exactly the stated equality forms. Conversely a complete index-19 lift has sizes (3j,4j,11j), which gives both equalities. This completes the inductive step, so it remains to prove the theorem when S,C+C,E are all aperiodic.

## 2. Large-order arithmetic

Kneser and the difference lemma give

    s >= 2b+c-1,   s+2c-1 <= N,
    |E| >= b+c-1,  2b+4c-3 <= N.

The elementary identities, valid for positive integers b,c, are

    (2b+4c+3)(2b+c-1)-18bc
       = 3(b-1)+(b-c)(4(b-c)+1) >= 0,
    (2b+4c-4)(2b+c-1)-18b(c-1)
       = 4(b-c+1)^2 >= 0.

Thus bc/s <= (N+6)/18 and b(c-1)/s <= (N-1)/18. If N>=180 these are strictly below 12N/209 and (12N-57)/209, respectively (equivalent to 7N>1254 and 7N>817). The h=1 and leading bounds imply every h>=1 by adding (h-1) times the leading bound. Strictness of both means no equality in this branch.

## 3. New self-inclusive saturated-overlap bound

Suppose B+B intersects B+C. There is a nonzero w with x,x+w in B and b0,b0+w in B,C respectively. Let T={y in A:y+w not in A}. Self-inclusive avoidance implies C subset T: if y in C and y+w in A, then (b0+w)+y=b0+(y+w) is in S. For every x in B with x+w in B the disjoint union (A+x) union (T+x+w) lies in S, so |T|<=s-b-c. Thus s>=b+2c.

Assume equality s=b+2c. Then T=C, all B points shift into A, and each B-pair start x gives S=x+(A union (A+w)). Two such starts would make S periodic; hence there is a unique start, which we translate to 0. Put D0=B minus {0}. All u in D0 satisfy u+w in C, and w in D0. For every u in D0, u itself is an overlap direction (0+u in B and w+u in C). Applying the same argument to that direction shows D0+u subset C and C+u disjoint from A. Because C+u subset S (u in B), with exactly |C|=|S minus A| points, C+u=S minus A independent of u. Therefore the finite subgroup Stab(C) contains D0-D0 and has order j>=b-1 dividing c.

In the finite range N<180, the allowed N>=19 are primes p>=19 or twice such primes. The earlier packing bound gives c<=(N+3)/4<p. Hence the only possible stabilizer orders dividing c are 1 and possibly 2. In particular b>=4 forces s>=b+2c+1. For b<=3 we use only s>=b+2c. This argument uses self-inclusion, not the stronger assumptions of any ordinary-clique classification.

## 4. Disjoint-component lower bound and finite scalar sieve

If B+B and B+C are disjoint let j,k be the respective stabilizer orders. Both proper, their intersection is trivial (otherwise S periodic), and N is cyclic in the finite range, so gcd(j,k)=1. If 2j=N then B+B is one full index-two coset; B occupies one coset and C the other, so C+C hits B+B, impossible. If 2k=N then B+C is one full coset, B+B lies in the opposite coset, j=1, and s>=N/2+2b-1. In all other cases Kneser gives

    s >= (2ceil(b/j)-1)j+(ceil(b/k)+ceil(c/k)-1)k.

Take L to be the minimum over the permissible proper divisor pairs including the index-two k case. Let O=b+2c+[b>=4]. Combining disjoint and overlapping branches, s>=smin=max(2b+c-1,min(O,L)).

To reach or exceed either target endpoint in (1), we must have

    s <= smax=min(N-2c+1,
                 max(floor(209bc/(12N)),floor(209b(c-1)/(12N-57)))).

Enumerate every admissible 19<=N<180, all 1<=c< N, and 1<=b<=floor((N+3-4c)/2), retaining precisely smin<=smax. The exact [standard-library checker](../sims/clique_nineteen10.py) derives 42 profiles: 33 odd with zero packing slack N+3-2b-4c, eight even with slack one, one odd with slack two at (19,4,3,11,11). The code below is exhaustive on these integer ranges. No floating point, rank search, SAT or hidden input is used.

## 5. All prime rows

In the 33 zero-slack rows |E|=b+c-1 by difference packing and the bound on D. Vosper applies to C and -B (both sizes >=2, proper sumset of size <=p-2), giving common-step progressions. Normalize C=[0,c-1] and enumerate all p starts of B=[i,i+b-1]. The checker evaluates literal sets and returns precisely

    (p,b,c,i,s)=(19,3,4,7,11),(19,3,4,13,11).

Reflection about the center of C makes the two equivalent. They attain bc/s=12/11 and b(c-1)/s=9/11; both match (1) at N=19.

For the exceptional odd row (19,4,3,11,11) packing gives |E|=6 or 7. If 6, Vosper gives C an AP; if 7, |D|<=5, so Cauchy-Davenport and Vosper applied to C,-C give C an AP again. After C=[0,2] is normalized, the checker considers every 4-subset of the other 16 residues and finds zero. This removes every other prime case, including equality cases.

## 6. All twice-prime rows

Write N=2p and use the parity fibers of C2 x F_p. For sizes b_i,c_i let a_i=b_i+c_i. With K(x,y)=min(p,x+y-1) for nonempty inputs and zero otherwise, Cauchy-Davenport gives lower bounds

    d0=max(K(c0,c0),K(c1,c1)), d1=K(c0,c1),
    e0=max(K(c0,b0),K(c1,b1)), e1=max(K(c0,b1),K(c1,b0)),
    s0=max(K(a0,b0),K(a1,b1)), s1=max(K(a0,b1),K(a1,b0)).

Here d_i lower-bound both C-C and C+C; e_i lower-bound C-B. Necessary conditions are a_i<=p, d_i+2e_i<=p, s_i+d_i<=p, s0+s1<=smax, e0+e1<=b+c-1 (the last follows from slack one and |D|>=2c-1). The checker exhausts all b0=0,...,b and c0=0,...,c. The only splits are

    N     b0=b1    (c0,c1)
    38      4       (3,3)
    46      5       (3,4),(4,3)
    58      6       (4,5),(5,4)
    62      6       (5,5)
    74      7       (6,6)
    82      8       (6,7),(7,6)
    86      8       (7,7)
    94      9       (7,8),(8,7).

In each unequal split both lower s_i saturate smax. In the larger C fiber, A_i+B_i achieves the Cauchy-Davenport bound 2b_i+c_i-1 (size <=p-2). Vosper makes A_i and B_i common-step APs. Normalize A_i=[0,b_i+c_i-1] and B_i=[j,j+b_i-1]. After reflection if needed take x=j+b_i in C_i. Some y in C_i has y<=b_i+c_i-2 because c_i>=2. Then x+y belongs to the cyclic interval A_i+B_i=[j,j+2b_i+c_i-2], contradicting self-inclusive avoidance. This handles all eight unequal splits.

In a balanced split write b'=b0=b1,c'=c0=c1. Both mixed difference fibers have size >=b'+c'-1, and their sum is 2b'+2c'-1 (Kneser and slack one). So one parity difference has size exactly b'+c'-1. The two component differences in that fiber attain Cauchy-Davenport equality and coincide. Vosper implies all four colors are progressions, in a common step up to sign: a proper interval of length L=b'+c'-1 has unique progression difference up to sign when p>=2L-1, as follows by requiring overlap of at least L-1 with its translate. This inequality holds for all four rows. Normalize C0=[0,c'-1]; write C1=[x,x+c'-1], B0=[y,y+b'-1], B1=[z,z+b'-1]. Equality of interval starts in the minimal difference fiber forces z=y+x if the fiber is even, or z=y-x if it is odd. The checker enumerates x,y in F_p and both z values and tests literal disjointness and sumsets in C2 x F_p. All four balanced rows yield zero.

The irreducible finite proof and induction now complete (1), including its precise equality cases.

## Evidence and scope

The standard-library Python checker independently computes all scalar profiles, parity splits, and interval placements, asserts exact complete residual lists, and prints the two equivalent order-19 witnesses. It was locally executed successfully. The [Lean arithmetic core](../sims/CliqueNineteenScalar10.lean) checks five named declarations in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all standard-only axioms. The finite Python census is not claimed kernel checked, and the Kneser/Vosper and induction bridges remain analytic.

The proof is an extension of the earlier index-17 result, not a new original count or full solution of #4282. The actual residual ambient problem still requires treatment of noncliques and ordinary self-sum corrections, and exact maxima beyond the solved divisor branches. Independent mathematical review and scoped external priority remain pending.
