# General fixed-treewidth bound within one sixth of the lower coefficient

Agent 13, 2026-12-01. Analytic companion to the [exact crown-core reduction](fixed-treewidth-core-agent13.md). Candidate partial theorem; independent mathematical review and comprehensive novelty adjudication pending.

## Theorem

For every finite loopless multigraph G with at least one edge, underlying simple graph of treewidth t>=4, and maximum degree D (counting multiplicity),

    tw(L(G))+1 <= floor((2t+1)D/3).

In the notation of the crown-core theorem, the exact fixed-treewidth asymptotic coefficient satisfies

    (4t+1)/6 <= A_t <= (2t+1)/3    (t>=4).

Thus the remaining absolute gap is 1/6, rather than the previous 1/2. For t=4 this narrows the coefficient to [17/6,3]. The exact values A_2=3/2 and A_3=13/6 and the complete finite-degree classification at t=3 are unchanged.

We prove the stronger constructive routing statement: if n=t+1>=5 and a nonnegative n-by-n matrix w has zero diagonal, row sums 1, and all entries at most 1/2, then the weighted crown core on root ports r_i and group ports g_j has a subcubic port tree of maximum node load at most

    U=(2n-1)/3.

The core edges r_i g_j have weights w_ij for i!=j. The load of a node is the sum of weights of all unique port-to-port paths through it. Such a tree gives a weighted decomposition of the line graph, since each edge occurs on a connected path and incident edge-vertices share their port bag. The crown reduction transfers this bound to arbitrary graph order; its lower construction is unchanged.

## 1. Group tree, strict medians, and base ordering

Let d_j=sum_i w_ij. Their sum is n. Choose a binary caterpillar on the n group ports, with the four largest d_j at its two end cherries (two at each end, in any pairing). Every remaining group port is the singleton leaf of a distinct interior spine node. Its d_j is at most n/5, because at least five column totals are >=d_j. For n=5 the sole interior singleton is a minimum column, d_j<=1.

For each row, regard its weights as a unit mass on the group ports. If some original tree edge splits that mass exactly in half, choose a median in the interior of that edge. Otherwise the unique weighted median is an internal node with all three branch masses strictly less than 1/2. It exists by the centroid argument: walk toward a branch of mass >1/2 until none remains, and a leaf median would require mass >=1/2, which would give a half edge or contradict the entry cap. Uniqueness follows since two medians would force a half-mass edge on their joining path. Every branch of a strict median has positive mass (two masses strictly below 1/2 cannot sum to 1).

At a strict median x choose one of the three incident branches and insert a distinct base on its first edge, with the corresponding root port as a new leaf at that base. For a row with half-mass edge, insert its base on that edge. On each original edge put all strict-median bases near their own endpoint and half-edge bases between the two endpoint blocks. Order within an endpoint block as specified below. All choices stay in the hull of the row's support. The resulting tree is subcubic.

The contribution of a strict median row at its own original node is 1-p, where p is the chosen branch mass. Every other row contributes <=1/2 at that node: its port and its median are on the same side of the node, and the witness mass in the opposite direction is in a branch of its median of mass <=1/2. At a base, its own row contributes 1. For another row, contribution <=1/2 unless it is a strict median at the same endpoint, chooses the same edge, and its own base lies farther from the endpoint. Such a row contributes 1-p. These claims follow immediately from the edge ordering: an opposite-endpoint median is placed before the current base when approaching from its own endpoint, so it only contributes mass toward the current base, <=1/2. A half-edge median has exactly half on either side. Other medians lie on a fixed side of the original edge and their port stays on that side. At a half-edge base itself all other rows contribute <=1/2. Thus its load <=(n+1)/2<=U for n>=5.

At a base along an original edge to a singleton group j, row j contributes zero (its support omits g_j and its port lies inside its support hull). A group leaf has load d_j<= (n-1)/2, and each root leaf load 1. These are <=U.

## 2. End cherries: two omitted rows

At an end cherry with singleton group branches a,b, the rows a,b cannot be strict medians there because one branch mass is zero. Thus there are m<=n-2 strict medians. Assign these rows to the three branches with group sizes differing by at most one, maximizing the sum of chosen masses among all such assignments. Averaging over the three cyclic permutations of any balanced assignment gives chosen sum >=m/3. Hence the original-node load is <=2m/3+(n-m)/2 <=U.

Consider a base belonging to an assigned group of size g. All but at most g-1 other rows contribute <=1/2. Write n-2=3q+r, r=0,1,2.

* If g<=q, its load is <=1+(n-1)/2+(g-1)/2=(n+g)/2 <=U.
* If r=1 and g=q+1, necessarily m=n-2 and branch group sizes q+1,q,q. Every row in the large group chose a largest branch mass: moving it to either smaller group preserves the balance condition and cannot improve the maximizing objective. Thus p>=1/3 and its complement <=2/3. The base load <=(n+1)/2+q/6=5q/3+2 <=2q+5/3=U since q>=1.
* If r=2 and g=q+1, there is at least one smaller group. The chosen mass p is at least the mass of that branch by the same move argument. The remaining branch is <=1/2, so 1<=2p+1/2, giving p>=1/4. The base load <=(n+1)/2+q/4=7q/4+5/2 <=2q+7/3=U since q>=1.

For n=5, q=1,r=0, only the first case occurs. This handles every cherry node and its endpoint bases.

## 3. Interior singleton nodes for n>=6

At an interior node x let its singleton group be j and let the other two branches be L,R. Write each strict median row's masses as (l_i,r_i,c_i), where c_i=w_ij. Assign the rows with c_i>1/3 to the singleton branch S. For the remaining strict medians, greedily partition their c_i into two bins: insert the next weight into a currently lighter bin. The absolute difference of bin sums C_L,C_R is at most the largest item, hence <=1/3. Orient these bins toward L,R to maximize the sum of chosen masses. Averaging over the two orientations gives chosen sum >=(m'-C_L-C_R)/2, where m' is the number of nonsingleton-assigned strict medians.

Use a uniform bound of 1/2 for all nonmedian contributions at x or at a base belonging to an endpoint group of x. The resulting upper bound for the original node is

    Q <= n/2 + (C_L+C_R)/2 + sum_(i in S)(1/2-c_i)
      <= n/2 + d_j/2 <= 3n/5 <= U.

The second inequality uses 1/2-c_i <= c_i/2 for singleton-assigned rows and the total singleton mass d_j. The final inequality is equivalent to n>=5.

At a base on L, relative to this upper bound, the own row can add at most 1/2, other L rows cannot increase, R rows lose exactly c_i (their node load 1-r_i becomes l_i), and S rows lose r_i (their node load 1-c_i becomes l_i). Nonmedian rows retain the uniform 1/2 bound. Therefore the base load is at most

    n/2+1/2+(C_L-C_R)/2 + sum_(i in S)(1/2-c_i-r_i)
    = n/2+1/2+(C_L-C_R)/2 + sum_(i in S)(l_i-1/2)
    <= n/2+2/3 <= U,

since n>=6. The symmetric argument covers R. At a base on S with g assigned strict medians, row j is absent. Other rows contribute <=1/2 except at most g-1 same-endpoint, farther bases, whose complement is <2/3. Thus its load <=1+(n-2)/2+(g-1)/6<=U since g<=n-1. This exhausts the interior nodes for n>=6.

## 4. The five-port case

There is one interior singleton j, d_j<=1. At most four rows have strict median here. If m<=3, assign them to distinct branches maximizing chosen sum; averaging gives original-node load <=2m/3+(5-m)/2<=3. Bases have at most 1+4/2=3.

If m=4, write the four strict median rows' branch masses as (l_i,r_i,c_i). Let T_L be the two largest l_i rows and T_R the two largest r_i rows, ties arbitrary. There is a partition of the four rows into two pairs splitting each of T_L,T_R: if the sets coincide or are disjoint, take one from each relevant pair; if they intersect in exactly one row, pair that common row with the unique row outside their union. Either orientation gives each branch's assigned pair at least one member of its top two set. Choose the orientation with larger total chosen mass; this total is at least half the sum of l_i+r_i, i.e. (4-sum c_i)/2>=3/2. No strict median is assigned to the singleton. The original-node load is <=4-3/2+1/2=3.

On L order the two endpoint bases by increasing l_i from x (larger selected mass farther). At the nearer base, if l_* denotes the farther row's chosen mass, its load is bounded by

    1 + (1-l_*) + l_u+l_v + 1/2,

where u,v are the two R-assigned rows. Because L includes one of the two top l_i rows, min(l_u,l_v)<=l_*; also max(l_u,l_v)<=1/2. Hence l_u+l_v<=l_*+1/2 and the load <=3. At the farther base all other rows contribute <=1/2, so its load <=3 as well. The same argument applies to R. This proves the five-port case and completes the theorem.

## 5. Exact constructive diagnostics and remaining gap

The [integer path-load diagnostic](../sims/crown_median_bound_agent13.py) constructs actual port trees and independently sums weights along every root-to-group path. It checks all 916 simultaneous symmetry classes of support-two/symmetric-three integer rows on the five-port core and 1,760 seeded sparse/dense integer matrices on n=5,...,12. Local output:

    exact path-load diagnostics: 1760 random integer matrices + 916 support-two/three symmetry classes

The exact tested source SHA-256 is d24279275d284ed95c2cdfc42453a93333033138a888c4dae8f276fe3dccaeac. The tests are diagnostic only; the general theorem is the analytic proof above.

For n>=8 the interior construction in Section 3 already meets the lower target K=2n/3-1/2 on all nonsingleton bases and original nodes (since 3n/5<=K and n/2+2/3<=K). Singleton base groups also meet K whenever g<=n-2, which holds since g<3d_j<=3n/5. Thus the remaining 1/6 gap in this particular layout is confined to the two end cherries and their bases. At five ports, the restricted support-two/symmetric-three grid attains 17/6; exploratory larger grids found no greater value, but no universal upper bound 17/6 is certified. The later [sharp theorem](sharp-fixed-treewidth-agent13.md) closes the end-cherry gap by optimal balanced swaps and bad-triangle averaging, proving A_t=(4t+1)/6 for every t>=7; the [treewidth-six theorem](sharp-treewidth-six-agent13.md) then proves A_6=25/6 using heavy singleton selection and two-measure balancing, the [treewidth-five theorem](sharp-treewidth-five-agent13.md) proves A_5=7/2 via heavy-column averaging, leaving only t=4 open. This companion does not count as a new original problem or promote the earlier candidate disproof.
