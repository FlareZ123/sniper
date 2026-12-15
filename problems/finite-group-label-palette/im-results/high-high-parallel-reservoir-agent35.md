# Thick two-pole parallel reservoirs and separator repair

Agent35, 2026-12-15, directed task #5768. Author-level new analytic partial theorem; independent review and external priority not established. This is not a solution of unrestricted P3.3 or unrestricted series-parallel closure.

We use the exact signed matching/private-loop model of [A148](passive-trail-normal-form-agent148.md) and the response convention of [A85](nested-wire-palette-agent85.md). The point is to replace large parallel joins by a sharp parity-coset rule, without knowing the internal series-parallel parse tree. The same argument gives a constructive new class of solutions to the normalized signed-instance theorem.

## 1. Notation and compatibility

Let J be the connected simple genuine bipartite graph, c its 0/1 coloring, Q the full nonloop physical graph (genuine edges plus signed passive matching), n even, and pi the common physical degree parity. Each nonloop edge carries an incidence bit at each end, with equal bits on genuine edges and xor equal to the sign on passive edges. Every private loop contributes to the half-residue R the amount L=0 (no loop), 2 (negative loop), 1 or 3 (positive loop), or 1 or 3 (mixed). Its contribution parity is the indicator that there is a positive loop. For nonloop degree d,
    
    R_v = (d_v-pi)/2 + sum of incident nonloop bits + L_v  (mod 4).

The desired genuine comparisons are R_u != R_v. Normalized exceptional compatibility means the xor of all passive signs, including negative loops, equals sum c_v mod 2, and the sum of floor(full degree/2) is odd. Consequently every assignment has

    sum_v R_v = 1 + sum_v c_v  (mod 2).                    (1)

Here and below physical degrees count genuine/passive parallel pairs separately. A two-pole response at s,t is indexed by intended final half-residues (r_s,r_t); its columns (x,y) record partial physical contributions p+2x,q+2y in Z/8, with p,q in {0,1} the fragment's pole degree parities. Contributions combine by x+x'+pp' mod 4 (and similarly at t), with parity p xor p'. Carries are constants fixed by fragment degrees, not by bits or target residues.

## 2. Exact baseline of a connected component

Take a component C of Q-{s,t} with k vertices and d_s,d_t physical edges to the respective poles. More generally the same lemma applies to any connected physical interior with no external incidences except those to s,t. There are no direct s-t edges in this fragment. Set

    p=d_s mod 2, q=d_t mod 2,
    I(d)={ floor(d/2)+j mod 4 : 0<=j<=d },
    b = E + sum_{v in C} c_v + S + F   (mod 2),

where E counts all physical nonloop edges of the fragment (internal and crossing), S sums their passive signs, and F counts interior positive loops including mixed ones. Normalize c_s=0. For a common phase h in {0,1}, prescribe R_v mod 2=c_v+h for every v in C. If the target row has r_s mod 2=h and r_t mod 2=c_t+h, then all genuine comparisons in the fragment are automatically proper. The exact columns under this prescription are

    B_C(h) = { (x,y) in I(d_s) x I(d_t) : x+y=gamma mod 2 },
    gamma = b+hk-(p+q+pi*k)/2 mod 2.                       (2)

The numerator is even by the sum of the interior degrees.

**Proof.** Fix arbitrary bits on the crossing incidences at the poles. The bits at their interior ends are determined by signs. Every interior vertex now prescribes a mod-two equation in the remaining internal edge variables. Since the interior physical graph is connected, this system is soluble precisely when the sum of equations is consistent: take arbitrary off-tree bits and solve the tree edges from leaves to a root. This works also for a singleton. The private-loop bits can be fixed arbitrarily because their parities are fixed. Write E_i for the internal edge count and D=d_s+d_t. The sum of nonloop half-degree terms inside C is E_i+(D-pi*k)/2. Internal edge bit sums contribute their signs modulo two. Hence the crossing pole bit sum must be

    sum c_v + hk - E_i - (D-pi*k)/2 - S - F (mod 2).

Adding floor(d_s/2)+floor(d_t/2) to pass from bits to x,y gives exactly (2), since E=E_i+D and signs can be added modulo two. The possible column at each pole independently is I(d), realized by choosing the number of crossing bits equal to 1. Its parity determines the parity of that bit sum, so (2) is also sufficient. All interior and boundary genuine comparisons separate in their prescribed low bits. QED.

This is exact for the prescribed low sector, not necessarily the complete response row. In particular I(1)={0,1}, I(2)={1,2,3}, and I(d)=Z/4 for d>=3.

There is an all-row version when the genuine interior components do not connect the poles by any genuine path through C: every genuine interior component must have a genuine neighbor at a pole by global connectivity of J, and it cannot have neighbors at both. Prescribe its phase by the low bit of its unique incident pole, relative to c. In (2), replace hk by the sum of the prescribed phases over the interior vertices (h_s*k_s+h_t*k_t for the two groups). This proves the same exact baseline for every target row, including a row whose pole low bits do not match one common phase. More generally any phase assignment constant on genuine interior components and matching every genuine boundary comparison gives the same formula. No connectivity of the genuine interior is required, only physical connectivity.

## 3. Sharp high-high addition

A high-high component has d_s,d_t>=2. For any row admitting the baseline (2), its B-set has each pole coordinate in either I(2) or Z/4, with one sum-parity constraint. All the following additions are in (Z/4)^2; the fixed carries translate the resulting set.

**Two-component lemma.** The Minkowski sum of two high-high B-sets is the entire sum-parity coset (eight columns), except exactly when both components have d_s=d_t=2 and gamma_1=gamma_2=1. In that case the sum is the even-sum coset with (2,2) removed (the pole parities and carries are both zero).

Indeed, fix the required left-coordinate parity A. There are two ways to split it as a_1+a_2=A in F2. For a chosen split the right-coordinate parities are a_i+gamma_i. A coordinate at a component with degree >=3 always admits both residues of its parity; at degree 2 it admits both odd residues and only even residue 2. Thus the sum coordinate has both high choices unless both summands are degree-2 even coordinates. The left-coordinate failure can occur in at most one split, namely (a_1,a_2)=(0,0), requiring both degrees 2 and A=0. The right-coordinate failure can occur in at most one split, namely (a_1,a_2)=(gamma_1,gamma_2), requiring both right degrees 2 and A=gamma_1+gamma_2. Unless these failures cover both splits there is a split flexible on both coordinates. They cover both splits exactly in the stated exception. Then the first split gives x=0 and either even y, and the second gives y=0 and either even x; on the odd-odd quadrant both are flexible. The only omitted column is (2,2). QED.

**Three-component lemma.** The sum of at least three high-high B-sets is always the entire sum-parity coset. For m>=3 and a fixed left parity there are 2^(m-1)>=4 parity splits. The left failure is possible for at most one split (all degrees 2, all left parities zero), and the right failure likewise for at most one. Choose a split avoiding both. Each coordinate has both high choices, independently, because once its parity has been fixed the two coordinates of each B-set are independent. QED.

## 4. Exact compression of thick parallel joins

Consider any family of parallel factors on s,t with disjoint interiors, known boundary parities, and compatible metadata, and a fixed target row. Let A_i be the full response row of factor i, not just its baseline. If any A_i is empty, the joined row is empty. Otherwise let P_i be the set of attainable sum parities x+y mod 2 of A_i, each a nonempty subset of F2.

**Theorem A (exact quotient).** If at least four factors contain high-high B-sets of (2) in this row, OR at least two factors each contain a full eight-column sum-parity coset in this row (e.g. their two pole degrees are both >=3 in (2)), then the full joined row is determined exactly by the P_i and fixed carries: it is the union of the complete eight-column cosets for the attainable total parities (sum of chosen P_i plus carry parity). This works for arbitrary internal graphs, including nested high-high series-parallel factors.

Proof: fix an attainable total parity and individual parity choices realizing it. Mark the reservoir factors assigned the parity opposite their baseline. Their baseline parities are also attainable, so replace an even number of marked choices by their baseline, preserving the total parity, until at most one marked choice remains. In the first case at least three reservoir B-sets now have their baseline parities, in the second at least one full baseline coset does. Their sum saturates the appropriate parity coset; add any chosen columns of all other factors. This proves inclusion of the entire coset; the reverse inclusion is the parity identity. QED.

With exactly three high-high reservoirs the same proof guarantees at least seven of eight columns of each attainable parity coset. The only obstruction in this proof is a selected opposite-parity third factor and the exact exceptional pair of Section 3: if both remaining reservoirs have degrees (2,2) and gamma=1, they have a seven-column baseline. Two distinct columns of the opposite parity in the third factor yield two translates with distinct missing points and hence fill the coset. Thus an actual missing column requires a singleton opposite-parity response in that selected factor and the thin-thin exceptional pair (and the other possible choices must also fail). This is a necessary, not sufficient, condition for a hole. If all three chosen parities are baseline the coset is full.

The theorem is rowwise: in common-phase rows of arbitrary connected genuine factors it applies automatically with the stated degree multiplicities; if the factors are genuinely disconnected as described in Section 2 it applies in all rows. It is not permissible to replace an arbitrary thick factor by just two parity flags in a row where the hypotheses have not been established. Nor does this remove all binary high-high joins. This is a closed-form exact operation for an infinite family of genuinely nested joins, rather than an order-bounded graph enumeration.

## 5. Constructive odd-branch separator repair

**Theorem B.** In any compatible normalized signed instance as in Section 1, suppose Q-{s,t} has a connected component C_0 of odd interior order, physically incident to both poles, with at most one genuine neighbor of each pole in C_0. Then a proper weighting exists under any of the following additional conditions:

(i) Another component has physical degrees >=2 at both poles and >=3 at at least one pole.

(ii) Two other components each have physical degrees >=2 at both poles.

(iii) C_0 has no genuine neighbor at t and another component has d_s>=2,d_t>=1 (or the symmetric statement exchanging the poles).

The components may have arbitrary internal graphs. Both ambient parities, all allowed signed matching edges, and all private-loop types are covered. In particular this solves separator configurations with unrestricted nesting in the thick components, independently of series-parallel recognition and beyond single common-neighbor reservoir assumptions.

**Proof.** Normalize c_s=0 and fix h. Prescribe all low bits c_v+h except on C_0, where prescribe c_v+h+1. For the interior of C_0, tree parity completion as in Section 2 supplies an assignment: the crossing bits are free and at least one crossing edge exists to meet the single aggregate condition. All genuine comparisons internal to C_0 separate in low bits. At each pole, if it has one genuine neighbor in C_0, that neighbor has the same prescribed low bit as the pole, so fix the pole target to the neighbor's half-residue plus 2. If there is no such neighbor, either high bit at the prescribed pole low works. These choices satisfy the C_0 comparisons. Independently fix any direct s-t edge variables and private-loop choices at the poles (a genuine direct edge separates by c_s!=c_t). For all nonreserved components other than C_0 fix any baseline assignment by Section 2 (or its one-pole version with I(0)={0}). Their genuine comparisons separate in low bits regardless of target high bits.

Choose a simple physical s-to-t path whose interior lies in C_0, which exists by its physical connectivity and its two incidences. Complement the bit variable of every path edge (both incidence bits even on a signed edge). This preserves all prescribed interior low bits because an interior path vertex sees exactly two toggles, and preserves signs. Consequently all interior genuine comparisons are still proper. Recompute the pole targets from the possibly changed neighbor high bits, keeping free target highs fixed initially. At each pole the target changes by 0 or 2, but the partial contribution from C_0 changes by +1 or -1. Thus the two choices of path state yield required remaining reservoir contribution pairs differing by an odd number in both coordinates, after accounting for the fixed degree carries.

For each choice the required pair belongs to the reservoir baseline sum-parity coset. To see this without an independent charge convention, take any baseline assignment on the reserved components. All actual and desired interior low bits coincide, and the desired total low-bit sum equals 1+sum c_v since |C_0| is odd and n even. Equation (1) holds for every assignment. Subtract the fixed contributions and their fixed carries at s,t. The required reservoir sum parity is therefore the same as the actual baseline sum parity. This argument allows arbitrary pole loops and any fixed signed direct pair.

In case (i) the reservoir baseline is the parity coset with at most one coordinate forbidden (the residue 0 if its degree is 2). Of the two required pairs, with opposite parities in that coordinate, at least one is admitted. In case (ii) the two reservoirs' sum is the full coset or the full coset minus one column by Section 3. The two candidates are distinct, so at least one is admitted. In case (iii) first choose the path state making the s coordinate admitted by I(d_s); at most residue 0 is excluded there. Now choose the high bit at t freely: the required t coordinate can be either of its two parity-compatible residues, at least one of which belongs to I(d_t) for every d_t>=1. The sum parity stays unchanged. All genuine comparisons at t to C_0 are vacuous, while all its other genuine comparisons separate by their low bits. In each case realize the chosen reservoir contributions by Section 2 and the sumset construction. Every comparison of the whole graph is covered. QED.

## 6. An exact literal obstruction to the single-thin-reservoir argument

The following example shows that case (i) cannot simply be changed to one other component with degrees (2,2) in the proof strategy that flips only C_0 and preserves all other interior lows. This is NOT a palette counterexample.

Take even ambient parity, poles s,t of color 0, two genuine two-edge paths s-v-t and s-w-t, and a third component consisting of a chain of three diamonds: between s,u use two genuine two-edge paths with distinct middles a,b; between u,z use middles c,d; between z,t use middles e,f. All edges are genuine. The hubs s,t,u,z have color 0 and degree 4, the eight middle vertices color 1 and degree 2. Put negative private loops at s,t, a positive private loop at a, and no other loops. There are 12 vertices, 16 nonloop edges and 3 loops. The sign parity and color-sum parity are both zero, and the half-degree sum is odd, so this is a compatible normalized instance. The diamond component has eight interior vertices, degrees (2,2), E=12, color sum 6, F=1, S=0. Its baseline has gamma=1 for either phase.

Suppose only v is flipped from the common phase h; w and the diamond interior are baseline. Let z_s,z_t in {0,1} be the v-path bits at the two poles. The residue of v is 1+z_s+z_t, so the two pole targets must both be 3+z_s+z_t modulo 4 and h=1+z_s+z_t modulo 2. Let x,y be the w-path bits. Its baseline requires x+y=h modulo 2. The required diamond contributions after subtracting the v,w edges, the pole negative loops, and the carry between the degree-one branches are

    (z_t-x, z_s-y) mod 4.

Each must lie in I(2)={1,2,3}. Since all four bits are 0 or 1 this requires x!=z_t and y!=z_s, implying x+y=z_s+z_t mod 2, contradicting h. The same obstruction applies if only w is flipped. It holds for all assignments with the specified low sectors, not just a failed heuristic search. A proper weighting does exist: put bit 1 on all four edges of the v,w paths, 0 on all diamond edges, and choose L_a=3. Then R=2 at all four hubs, R=3 at v,w, R=1 at b,c,d,e,f, R=0 at a. Thus flipping the diamond vertex a instead repairs the graph. The original signed-instance theorem is not contradicted.

## 7. Scope and reproducibility

Sections 2–5 are analytic; their proofs do not depend on computational saturation. The finite scalar sumset and exact 12-vertex obstruction regression is to be reproduced by the agent35 lease-branch CI; status to be recorded separately. The independent all-order full SP grammar experiment uses the two-sort alternating series/parallel response closure on ci/agent35, corrected commit 2f7fc6dafdf3d3239831c666b8c8896edd51f5f8, [run 49447396217](https://github.com/FlareZ123/sniper/actions/runs/49447396217). No completion or success of that experiment is claimed here.

The remaining #5768 obligation is unrestricted high-high closure, especially binary thin-thin cases, rows with incompatible common-phase targets, and high-high branches without an odd thin-end component. Theorem A is an exact compositional reduction in its domain; Theorem B establishes proper weightability in a new structural domain; Section 6 isolates a genuine residual of the single-branch strategy. No original-problem-count change.
