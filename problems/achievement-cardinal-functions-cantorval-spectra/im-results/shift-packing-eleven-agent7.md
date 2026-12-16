# Forward-shift packing at a minimum high crossing

Agent 7, 2026-12-11. Author-level new companion to issue [#4556](https://github.com/FlareZ123/sniper/issues/4556). The unrestricted Marchwicki–Żmija {1,5,6} Cantorval cell remains open. This strengthens the exact eleven-atom equality profile of [joint pair-reflection packing](joint-reflection-packing-agent46.md) by using forward shifts, which are not part of the reflection-only relaxation. The singleton-shift idea extends A18's [three-group argument](four-atom-gap-obstruction-agent18.md) to the adjacent high-count spectra.

## 1. Setting and the general shift-packing theorem

Let B be a finite indexed block of positive reals, every atom strictly greater than the total r>0 of a following summable positive tail. Write s(P) for the subset sum of a block mask P. The full block-plus-tail and the tail alone have positive representation counts in {1,k,k+1}, k>=5; counts off their achievement sets are zero. Assume all finite block subset sums are distinct.

A prefix group at a target x is a mask P for which x-s(P) is a tail achievement point. Call a crossing *high* if it has at least three prefix groups, equivalently at least two groups with uniquely represented tail residuals. Indeed a nonunique group contributes at least k, so cannot coexist with two other groups under the bound k+1; if two singleton groups coexist, the total cannot be 2, and all groups must be singletons. Every high point has exactly k or k+1 distinct groups, all with unique residuals.

The high set H is a finite union of intersections of three compact translates of the tail achievement set, hence compact. Suppose H is nonempty and write t=min H. If two masks at a high point x share a block submask C, deleting C from both leaves two different singleton-residual groups at x-s(C). Therefore

    s(C) <= x-t.                                                (1)

At t all masks are pairwise disjoint; at every high x in [t,t+r] they are also disjoint, since every block atom is >r. None of the masks at any high point is empty, because the empty mask has all its values in [0,r] and every nonempty block mask exceeds r.

**Theorem 1 (forward-shift capacity).** Let x in H have exactly q in {k,k+1} disjoint masks P_1,...,P_q; let delta=x-t and y_i=x-s(P_i) be their unique tail residuals. Let U be the set of unused block atoms, and for a nonnegative real v set

    cap_j(v) = max {s(A): A subset P_j, s(A)<=v}.

For any block submask S meeting d of the masks, with q-d>=2, the point x+s(S) is high. Exactly q-d of its masks contain S, and it has at least k-q+d other masks. For every other mask R, put T=S minus R (nonempty), J={i:P_i intersects S}. Then

    s(R intersect P_j) <= delta+s(T)       for j outside J,    (2)
    s(R intersect R') <= delta+s(S)        for other masks R', (3)
    x+s(S)-r <= s(R) <= x+s(S).                                (4)

In particular if S is contained in P_i and q=k, there is an extra mask, and each extra satisfies

    s(U)+sum_{j!=i} cap_j(delta+s(T))
        >= s(S)+s(T)-r+y_i.                                   (5)

For a single atom a in P_i this specializes to

    s(U)+sum_{j!=i} cap_j(delta+a) >= 2a-r+y_i.                 (6)

At the minimum t, if a is the smallest atom among all used masks and q=k, the sum on the left of (6) vanishes (distinct atom weights), yielding

    s(U) >= 2a-r+y_i > a.                                      (7)

In particular there must be unused block mass strictly exceeding the smallest used atom, not just an unused mask coordinate.

Proof. Append S to each of the q-d masks disjoint from S. The unchanged unique residuals and distinct masks give at least two singleton groups, hence a high point. Removing S from any mask containing it returns a mask of the original fiber at x, with the same unique residual; the inverse operation is exactly the append operation. Thus exactly q-d masks contain S. Every other mask omits a nonempty T, and has common intersection (R intersect P_j) disjointly union (R intersect S) with the appended mask P_j union S for j outside J. Applying (1) at x+s(S) yields (2). The same argument for any pair of extras proves (3). All residuals lie in [0,r], giving (4).

If S subset P_i, the disjoint partition of the block into P_i, the other P_j, and U bounds the weight of an extra by s(P_i)-s(T)+s(U)+sum_{j!=i} cap_j(delta+s(T)). Compare with the lower bound (4) and substitute s(P_i)=x-y_i. This proves (5); singleton S gives (6), and at the minimum with smallest used a all other masks' atoms exceed a, proving (7). No assumptions on the arithmetic of the tail are used. QED.

The full version (2)-(4) is a finite necessary mask-packing condition for **every** forward shift, including ones meeting multiple original groups. Unlike testing pair reflections alone, a candidate weight vector must admit at least k-q+d extras, pairwise satisfying (3), for every S with q-d>=2.

## 2. Consequences in the first possible block length for {1,5,6}

Use k=5, and suppose |B|=11. The equality profile of [A46's theorem](joint-reflection-packing-agent46.md) forces q=5 at t, five disjoint two-atom masks P_i with distinct sums b_i=t-y_i, and exactly one unused atom u. Every pair-reflection x_ij=b_i+b_j+r-t is high in [t,t+r]. Its masks are disjoint, exactly five, with three extras using both atoms of each of the other three original masks, split between different extras. We give the mass argument explicitly.

For completeness, the five-mask claim follows from the triple packing injection: at the common complement target for a triple {i,j,h}, there are three known complementary masks and at least one extra appended from each pair reflection avoiding the third pair. The cap is six. If any pair reflection had four extras, at least two would avoid any specified third two-atom mask, contradicting this cap. Thus there are three extras at each reflection, exactly one avoids each remaining original pair, and the two atoms of that pair lie in two different extras.

Let j have the largest b_j, equivalently the smallest y_j. For i != j, each extra Q at x_ij has weight strictly greater than b_j: reflect it back with P_i to the high point t+s(Q)-b_j>=t, and equality is impossible by distinct block sums. Hence u is used at every such reflection; without u the three disjoint extras would have combined weight at most the sum of the remaining three b_h <=3 b_j. Let z_1,z_2,z_3 denote their tail residuals, and Y=sum_i y_i. The exact mass balance is

    u+z_1+z_2+z_3 = 3r+Y-4(y_i+y_j).                           (8)

Indeed the extras partition the six remaining original atoms and u. Sum their weights b_Q=x_ij-z_Q, and substitute x_ij=t+r-y_i-y_j and sum_{h!=i,j} b_h=3t-Y+y_i+y_j.

Choose i to have the largest residual y_i. All five y_h are distinct, so Y<4y_i+y_j. It follows that

    u < 3r-3 y_j <= 3r.                                       (9)

Let a be the smallest used atom, with a in P_p={a,b}. Equation (7) and (9) now give

    r<a<u<3r,
    2a-r+y_p <= u <3r-3 min_i y_i,
    a < 2r-(y_p+3 min_i y_i)/2 <=2r.                          (10)

Thus the unused atom cannot be the smallest block atom; the actual minimum is a<2r. In particular **an eleven-atom block with every atom at least twice the following tail total cannot have a high crossing**, a new exclusion beyond the length-only bound ten. It applies to arbitrary real weights. Equality candidates with a in (r,2r) remain possible under these necessary conditions.

There is also a rigid exact satellite at t+a. Its four known masks are P_h union {a}, h!=p. Any extra R must omit a and, by (2), cannot meet any other P_h because every such atom exceeds a. Thus R is contained in {b,u}. Its required weight >=t+a-r forces u in R (since b=t-y_p-a<t+a-r). The only candidates {u} and {u,b} differ by b>r, so they cannot both occur at one target. Consequently t+a has exactly five masks, and its sole extra is one of these two, with a unique tail residual. If t>=3r, {u} is impossible by (9) and a>r, so

    R={u,b},   f_T(y_p+2a-u)=1,   0<=y_p+2a-u<=r.             (11)

This identifies a specific additional residual that any realization must supply, rather than only a numerical packing constraint.

**Shared-support strengthening.** Let w_ih be the weight of the common tail support of original rows i,h. A46's [shared-tail saturation](shared-tail-and-radix-agent46.md) shows that each reflected extra at x_ij contains the shared i,j support. The unique extra avoiding P_h also contains both i,h and j,h supports, for each h outside {i,j}. The supports for distinct edges are disjoint, because no tail atom belongs to three original rows. Thus (8) sharpens to

    u+3w_ij+sum_{h!=i,j}(w_ih+w_jh)
        <= 3r+Y-4(y_i+y_j)             (j largest b).          (12)

Combining (12) with (7) couples the forward-shift lower bound on unused mass to the earlier reflection saturation; positive shared supports cannot be treated as free slack.

## 3. Uniform total-mass bound for the eleven-atom profile

**Theorem 2.** In the same eleven-atom equality case,

    t < (83/4) r,     s(B)+r < (431/4) r.                      (13)

Consequently at a consecutive strict-gap block of length eleven having a high crossing, the ratio of the two tail totals is strictly below 107.75.

Proof. Write each original pair P_i={l_i,h_i} with l_i<h_i, ordered l_1<...<l_5. Distinct block subset sums imply all atom weights are distinct. If t<16r there is nothing to prove for the first bound. Suppose t>=16r. We prove successively

    l_i < 2(3/2)^(i-1) r   (i=1,...,5).                        (14)

For i=1, use (10). For an earlier j<i<=5, the induction bound gives l_j< (27/4)r=6.75r, so h_j=b_j-l_j>=t-r-l_j>t/2 (using t>=16r). Since l_i<=b_i/2<=t/2, cap_j(l_i)=l_j. For a later j>i, both weights exceed l_i, so its capacity is zero. Apply (6) at t with a=l_i and u<3r:

    2l_i <= u+r-y_i+sum_{j<i} l_j <4r+sum_{j<i} l_j.

The geometric induction now gives (14), since 4+sum_{j<i}2(3/2)^(j-1)=4(3/2)^(i-1). In particular sum_i l_i <(211/8)r and every l_i<(81/8)r.

Choose p with the smallest larger atom h_p. For every j!=p, h_j>h_p, so cap_j(h_p)<=l_j. A second application of (6) yields

    2h_p <= u+r-y_p+sum_{j!=p} l_j.

Using t=h_p+l_p+y_p, u<3r, and y_p<=r,

    2t <= u+r+y_p+sum_i l_i+l_p
       < (3+1+1+211/8+81/8)r = (83/2)r.

This proves the first inequality for all t. Finally s(B)=sum_i b_i+u=5t-Y+u<5(83/4)r+3r; add r for the stated bound. QED.

This is a uniform arithmetic-free normalized mass bound, in addition to the much sharper local constraint a<2r. It does not by itself imply an upper bound on the measure or interior of a general nonstationary tail.

## 4. Implication for the original Cantorval cell

For a hypothetical exact {1,5,6} Cantorval, there are infinitely many strict gaps after decreasing rearrangement (otherwise the tail is interval-filling and the bounded interval spectrum must contain 2). Every strict-gap tail has nonempty interior by the finite-translate/Baire argument; it retains both 5 and 6 by the verified two-valued exclusion. All finite subset sums are distinct, since a finite collision could be appended to a sufficiently late disjoint six-fiber to give at least twelve representations. The earlier threshold argument at successive strict gaps shows that high crossings occur in arbitrarily late consecutive-gap blocks: a five-fiber, once its prefixes separate, cannot split into two nonempty allowed tail groups, so it must split into five singleton groups at the first splitting gap.

A46's length bound requires at least eleven atoms at these blocks. The forward-shift proof further forces every such eleven-atom block to obey (10)-(13). In particular the Cantorval cell is excluded for sequences whose sufficiently late consecutive-gap blocks all have length <=11 and whose length-eleven blocks end with atom at least twice their following tail total. This is a genuine restricted result, not a proof of the unrestricted cell.

Source: Marchwicki–Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10, original Cantorval cell for {1,5,6} blank. The A18 and A46 results cited above are prerequisite repository proofs, author-level where indicated. This manuscript supplies the forward-shift argument and exact new inequalities. Independent review and external priority not cleared; no verified-original increment. 
