# Difference indices of perfect trees of height three

Agent50 support calculation, 4 December 2026. **Status:** analytic companion theorems with explicit finite positive certificates for the two compressed examples. No new original Haslegrave question is counted by this note.

Let P_m be the perfect m-ary tree of height three: its level sizes are 1,m,m^2,m^3, and its order is 1+m+m^2+m^3. Here m is a positive integer.

## 1. Results

For every m>=1,

    ceil(m(227m^2+64)/(240m^2+192)) <= dif(P_m)
      <= min(m,ceil(227m/240)+7).                         (1)

Moreover, for every positive multiple of eight,

    dif(P_m)=ceil(227m/240).

Consequently the exact asymptotic constant is

    dif(P_m)=(227/240)m+O(1).

The exact values through m=20 are

    dif(P_m)=m               for 1<=m<=18,
    dif(P_19)=18,
    dif(P_20)=19.                                        (2)

The all-m upper bounds, the exact multiple-of-eight formula, and the lower bounds, including the m=18 exclusion, are analytic. The upper bounds for m=19 and20 use explicit integer labelings supplied in the companion certificate; an integral matching produces these labelings, and the checker then verifies every vertex and edge directly.

The companion exact sum theorem gives

    sum(P_m)=max(m+1,
      ceil((2m+1+sqrt((2m+1)^2+8m^2))/4)).                 (3)

For example, (sum,dif) for m=17,18,19,20 are respectively (24,17), (25,18), (27,18), (28,19). Combining the two asymptotic formulas gives

    dif(P_m)-ceil(sum(P_m)/2)
      =((167-60sqrt(3))/240)m+O(1),
    dif(P_m)/ceil(sum(P_m)/2) -> 227/(60(1+sqrt(3))).

These large examples establish structure of a uniform family; they do not improve the order of the quadratic discrepancy witnesses.

## 2. A unit-grid construction proving dif(P_m)<=m for every m

Use the standard basis e_1,...,e_m of Z^m. Put the root at zero and root child i at e_i. Its m second vertices are

    2e_i, and e_i-e_j for every j!=i.

These m^2 vectors are distinct. We now assign exactly m new third vertices to each second vertex.

### Double vertices

Give 2e_i the following m children:

    3e_i, and 2e_i+e_j for j!=i.

### Difference vertices

Give e_i-e_j two private children

    2e_i-e_j, and e_i-2e_j.

There are two further collections of shared vectors:

* For fixed i, each unordered pair {j,k} disjoint from {i} gives e_i-e_j-e_k. Orient the complete graph on indices other than i and assign this vector to e_i-e_j or e_i-e_k according to its head.
* For fixed j, each unordered pair {i,k} disjoint from {j} gives e_i+e_k-e_j. Orient the complete graph on indices other than j and assign this vector to e_i-e_j or e_k-e_j according to its head.

Each shared vector is used exactly once. Its head determines a unit-step parent. We choose the orientations so that every difference vertex receives m-2 shared children.

If m is even, each complete graph has odd order m-1. Give each a regular tournament orientation, with indegree (m-2)/2. A difference vertex then receives (m-2)/2 children from its row and the same number from its column.

If m is odd, fix one regular tournament on all m indices and restrict it to each row and column. At the difference vertex (i,j), the row indegree of j is (m-1)/2 minus one if i->j; the column indegree of i is (m-1)/2 minus one if j->i. Exactly one of these two directed edges occurs. The two indegrees therefore sum to m-2.

The private and shared children give precisely m children at every second vertex. For m=1, the difference-vertex part is empty and the displayed double construction is simply a four-vertex path.

All coordinates are distinct. First and second layers have l1 norms one and two. The third vectors have norm three, and their different sign/multiplicity patterns distinguish the following disjoint classes:

    3e_i; 2e_i+e_j; 2e_i-e_j; e_i-2e_j;
    e_i+e_k-e_j; e_i-e_j-e_k.

Within a triple class the singleton sign and unordered pair determine the vector. Thus this is an injective unit-step realization of the entire tree.

For scalar labels evaluate v=(v_1,...,v_m) by sum_i v_i 7^(i-1). Every coordinate lies between -3 and3, so the difference of two coordinate vectors has coefficients bounded by six. The highest nonzero power of seven strictly dominates the sum of all lower powers with these coefficient bounds. The scalar labels are consequently distinct, and every edge difference is one of 1,7,...,7^(m-1). The root edges use all m values. This proves the upper bound.

## 3. The root-sensitive bound gives exactness through m=17

A tree admitting an injective unit-step embedding in Z^k with b>=2 root neighbors can have at most

    U_k(b,t)=2k+(k-1)b(2k-b+1)+binom(b,3)+t(2k-b)          (4)

vertices at distance three from the root, where t is the number of opposite root-direction pairs. Since t<=floor(b/2), the maximum is U_k(b)=U_k(b,floor(b/2)).

For completeness, norm-three vectors available from the root directions can be counted by inclusion-exclusion. One fixed signed direction belongs to 2k^2-2k+1 such vectors. Two nonopposite directions occur together in 2k-2; an opposite pair occurs in none. Each triple without an opposite pair occurs in one. There are binom(b,2)-t admissible pairs and binom(b,3)-t(b-2) admissible triples. Add the at most 2k-b unoccupied unit vectors, since a graph-distance-three vertex need not map to l1 norm three. This gives (4).

Set b=m and k=m-1. Direct algebra gives

    U_(m-1)(m)-m^3 =
      (m^3-18m^2+20m-12)/6,       m even,
      (m^3-18m^2+17m-6)/6,        m odd.

For even 2<=m<=16, m(18-m)>=32>20, so the first expression is negative. For odd 3<=m<=17, m(18-m)>=17, so the second is at most -1. Thus fewer than m differences are impossible throughout 2<=m<=17. The case m=1 is immediate. Combined with Section2, this proves dif(P_m)=m through m=17.

At m=18 the bound (4) alone allows 5890 third positions, while the tree requires5832. A more precise argument must account for its prescribed second-layer count324.

## 4. Missing second positions force missing third positions

Let A be any b selected signed unit directions in Z^k, with t opposite pairs. The full set of possible nonzero second positions has

    R=b(2k-1)-binom(b,2)+t

elements. Partition these into:

* internal positions a+b, where a,b are distinct nonopposite members of A;
* private positions 2a, or a+d where a is in A, d is a signed unit direction outside A, and d!=-a.

A private position belongs to exactly one root direction. Suppose a selected second-layer set omits E internal positions and p private positions. Write z_a for the number of private omissions belonging to root direction a, so sum_a z_a=p.

Here the **selected signed support** of a vector means the subset of A whose signs agree with its nonzero coordinates. A positive coefficient on an axis contains its positive unit direction, not its negative unit direction.

### Private-loss lemma

The omitted private positions of root direction a force at least ceil(z_a^2/2) missing norm-three positions whose selected signed support is exactly {a}.

To prove this, let c be one or zero according as 2a is omitted or retained, and let q be the number of omitted positions a+d with d outside A. Thus z=c+q. Every omitted private position has its own lost endpoint: 3a for2a, or a+2d for a+d. Each pair of omitted external steps d,e that are not opposites also loses a+d+e. At most floor(q/2) pairs of q distinct signed unit directions are opposite, so this gives at least binom(q,2)-floor(q/2) further losses. If2a is omitted, each omitted a+d additionally loses2a+d. These are disjoint vector patterns. Their total is at least

    z+binom(q,2)-floor(q/2)+cq >= ceil(z^2/2).

For c=0 there is equality in the last expression; for c=1 its excess is zero or one, depending on parity. Distinct a give disjoint selected signed supports, so these lower bounds add.

### Triangle-loss lemma

The E omitted internal positions form a simple graph F on the b root directions: its edges are the nonopposite pairs whose sums were omitted. Every triangle of F loses the norm-three vector equal to the sum of its three root directions. All three of its possible second neighbors are absent. Distinct triangles give distinct vectors, and these vectors have three selected signed-support directions, so they are disjoint from the private losses.

If F has E edges and tau triangles, then

    tau >= E(4E-b^2)/(3b).                              (5)

Indeed, for each edge uv the number of common neighbors is at least deg(u)+deg(v)-b. Summing over edges gives

    3tau >= sum_v deg(v)^2-bE >= 4E^2/b-bE,

by Cauchy-Schwarz. The triangle count is also nonnegative. This elementary inequality is the only triangle estimate needed below.

## 5. The analytic m=18 obstruction

Suppose P_18 embeds in Z^17. There are eighteen root directions and t<=9 opposite pairs. The full second host has

    R=18*33-binom(18,2)+t=441+t

positions. Only324 are occupied, so the total number omitted is

    Q=117+t=E+p.

For every nonnegative integer z,

    ceil(z^2/2)>=3z-4.

Thus the private-loss lemma gives at least3p-72 missing third positions. The triangle inequality (5), together with nonnegativity, implies

    tau>=3(E-81).

For E<=81 the right side is nonpositive. For E>=81, (5) gives E(4E-324)/54 >=6(E-81), which is stronger. Therefore the two disjoint kinds of loss total at least

    3p-72+3E-243=3Q-315=36+3t.

The full odd host from (4) has5746+16t positions. After these necessary losses, at most

    5746+16t-(36+3t)=5710+13t<=5827

third positions remain. The tree requires5832, a contradiction. This proves dif(P_18)>=18. Section2 supplies the matching upper bound, completing the exact range1<=m<=18.

This exclusion uses all possible root-direction configurations and all possible second-position assignments. It is not inferred from the failure of any prescribed matching host.

## 6. Positive certificates for m=19 and m=20

The first compressed constructions use dimension k=m-1. Choose the root directions to be the first m signed unit directions in axis order: all signs on floor(m/2) axes, and one additional positive direction when m is odd. Partition these root axes into two groups as equally as possible.

Select every internal second position whose two root directions belong to the same axis group. Inside each group, the graph of such pairs is a complete graph with its opposite matching removed. Give it a balanced orientation and assign each selected internal position to the head root direction. For a root a receiving r_a internal positions, retain enough private positions to bring its second-child count to m.

The private choices start with2a and all a+d with d outside A and d!=-a. Omit external steps from a fixed list for each root-axis group. The two groups' omission lists use disjoint outside axes; within each list, place both signs of an axis consecutively. Thus omissions are opposite pairs, with at most one extra direction. This specifies the second-layer host deterministically.

For m=19 this gives361 second positions and6892 free odd neighbors; the required third count is6859. For m=20 it gives400 second positions and8098 free odd neighbors; the required third count is8000.

A standard integral flow sends m units from each second vertex to distinct free odd neighbors. The concrete flows in the companion script attain all6859 and8000 required units. The resulting integer labels and every tree edge are stored in the certificate. Direct verification confirms injective labels and exactly18 or19 positive edge differences, respectively. Their upper bounds are thus exact finite positive witnesses, independent of trusting a negative search.

The lower bounds are analytic instances of (4):

    U_17(19)=6002 <6859,
    U_18(20)=7116 <8000.

Therefore dif(P_19)=18 and dif(P_20)=19.

The second-layer host counts are sharp for these two root/second-layer parameter sets. Using ceil(z^2/2)>=3z-4 and the bound tau>=3(E-b^2/4), valid for b>=9, shows that any host with b=m root directions and m^2 second positions loses at least

    3(R-m^2)-4m-3m^2/4

third positions. Maximizing over the root opposite-pair count gives at most6892 for (m,k)=(19,18) and at most8098 for (m,k)=(20,19), exactly the counts attained above. These host-size equalities alone do not prove the uniform-demand matching; that is supplied by the explicit positive certificates.

## 7. A general rational lower bound

Write k=dif(P_m). Section2 already gives k<=m. Let t be the opposite root-pair count and put

    delta=m/2-t>=0,
    Q=2km-3m^2/2-delta.

Here Q is the number of omitted second positions, because the tree occupies m^2 of them. If E internal positions and p=Q-E private positions are omitted, Cauchy-Schwarz and Section4 give total third loss at least

    p^2/(2m) + max(0,E(4E-m^2)/(3m)).                   (6)

When m^2/4<=Q<=m^2/2, the expression (6), minimized over0<=E<=Q, is at least

    (Q-m^2/4)^2/(2m).                                 (7)

For E<=m^2/4, the private term is minimized at the right endpoint. For E>=m^2/4, the derivative of (6) is

    (11E-m^2-3Q)/(3m),

which is nonnegative throughout that range because Q<=m^2/2. Thus the same endpoint minimizes both parts.

The upper restriction Q<=m^2/2 follows from k<=m and delta>=0. We next dispose of the lower restriction. If Q<m^2/4, then delta<=m/2 implies

    k<7m/8+1/4.

The full third-host bound (4), with t replaced by the possibly half-integral upper bound m/2, is

    U<=2k^2m-km^2+m^3/6+2k-2m/3.

The root-degree constraint gives k>=m/2, in which range this host bound increases with k. For m>=6 and k<7m/8+1/4 it is strictly less than m^3. After substitution the required positive difference, multiplied by96, is

    17m^3-60m^2-116m-48.

Writing m=6+x gives17x^3+246x^2+1000x+768>0. Hence this regime cannot occur for an embedding when m>=6. The cases m<=5 were settled exactly in Section3.

We may therefore use (7). Subtracting it from the exact full host and expanding cancels the k^2 term:

    m^3 <= (5/2)km^2-(131/96)m^3+2k-2m/3
             -(3/4)m*delta-delta^2/(2m).

Dropping the nonpositive delta terms and solving for k yields

    k >= m(227m^2+64)/(240m^2+192)
      = 227m/240-49m/(100m^2+80).

Because k is an integer, this proves (1) for m>=6; the exact cases m<=5 satisfy it as well. In particular the error in the asymptotic lower bound is O(1/m), stronger than an unspecified constant error.

## 8. A fractional construction attaining the constant

We now prove the matching upper bound, including the exact formula on multiples of eight. Let m be a positive multiple of eight, and set

    k=ceil(227m/240),
    p=m/2,   x=2k-7m/4,   z=5m/2-2k,
    beta=29/146,   gamma=39/146.

Partition the signed unit directions of Z^k into five groups P,Q,X,Y,Z, each closed under negation and using disjoint coordinate axes. Their cardinalities are p,p,x,x,z. These numbers sum to2k. They are positive even integers: p>=4, x>=2 and z>=2. For the smallest case m=8 they are p=4,x=2,z=4; the inequalities x>=17m/120 and z>73m/120-2 handle every larger case.

### Root and second layers

The m root directions are A=P union Q. Select the following second positions:

* 2a for every a in A;
* a+b for every nonopposite pair inside P or inside Q;
* every pair of types PY,PZ,QX,QZ.

Inside each of P and Q, orient the graph of nonopposite pairs so that each vertex has indegree(p-2)/2=m/4-1. Such a balanced orientation exists because that graph has even degree p-2; orient an Euler circuit in each component. Assign the second vertex a+b to its head root direction. Every cross-group second vertex has a unique root endpoint, so its parent is forced. Each root direction receives

    1+(m/4-1)+(x+z)=m

second children, because x+z=3m/4. The resulting m^2 second positions are distinct.

It remains to assign m third children to every second position. We do so fractionally in the finite bipartite graph between second positions and norm-three unit-step neighbors, and then use integral flow. All norm-three vectors in the allocation below are distinct graph vertices; the fractions are capacities assigned to their incident second positions.

### Three distinct coordinate axes

For a norm-three vector made from three signed directions on distinct axes, its selected second neighbors are exactly the selected pairs among those three directions. The following table assigns total mass one to those neighbors. A pair type denotes an individual pair; when two or three pairs have the indicated type, the listed mass applies to each of them. Include the image of every row under the involution P<->Q and X<->Y, fixing Z.

|Triple type|Allocation to its selected second pairs|
|---|---|
|PPP|Each of its three PP pairs receives1/3|
|PPQ|Its PP pair receives1|
|PPX|Its PP pair receives1|
|PPY|Its PP pair receives1/2; each PY pair receives1/4|
|PPZ|Its PP pair receives beta; each PZ pair receives(1-beta)/2|
|PYY|Each PY pair receives1/2|
|PZZ|Each PZ pair receives1/2|
|PXY|Its PY pair receives1|
|PXZ|Its PZ pair receives1|
|PYZ|Its PY pair receives gamma; its PZ pair receives1-gamma|
|PQY|Its PY pair receives1|
|PQZ|Its PZ and QZ pairs receive1/2 each|

Every other triple type has no selected second pair and is unused. Because the groups use disjoint axes and are closed under negation, direct counting gives these generic loads:

    G_PP=(p-4)/3+p+(3/2)x+beta*z,
    G_PY=(p-2)/4+(x-2)/2+p+x+gamma*z,
    G_PZ=(p-2)(1-beta)/2+(z-2)/2+p/2+(2-gamma)x.

The symmetric Q types have the same loads. For example, a fixed PP pair has p-4 choices for a third direction in P, because both signs of both of its axes must be excluded. A fixed PY pair has p-2 choices in P and x-2 in Y. These exclusions account for the finite constants in the formulas.

Put C=k-227m/240>=0. Substitution gives

    G_PP=m-4/3+(190/73)C,
    G_PY=m-3/2+(180/73)C,
    G_PZ=m-(2-beta)+(180/73)C.

### Repeated coordinate axes

Assign3a entirely to the double position2a. For a in P and d a signed direction other than a or -a, assign the norm-three point2a+d as follows:

|Group containing d|Allocation of2a+d|
|---|---|
|Q or X|All mass goes to2a|
|P|The PP pair a+d receives2/3 and2a receives1/3|
|Y|The PY pair a+d receives1/2 and2a receives1/2|
|Z|The PZ pair a+d receives1-beta and2a receives beta|

Use the symmetric rule for a in Q. In addition, a+2d with a in P,d in Y or Z goes entirely to a+d; the corresponding QX and QZ points follow the symmetric rule. These points have only one selected second neighbor, because2d is not selected when d is outside A.

The repeated-axis points add exactly4/3 to every PP pair,3/2 to every PY pair, and2-beta to every PZ pair, with the same increments for the symmetric types. They therefore cancel the generic deficits exactly. The total loads are

    L_PP=L_QQ=m+(190/73)C,
    L_PY=L_QX=L_PZ=L_QZ=m+(180/73)C.

A double position2a has load

    1+p+x+(p-2)/3+x/2+beta*z
      =m+1/3+(190/73)C.

Thus every second position receives at least m units. Every third vertex has total assigned mass at most one. The repeated-axis classification is unambiguous: its doubled signed direction is unique, so it cannot collide with another allocation class or with a distinct-axis triple.

Trim the fractional supply at each second position to exactly m. This gives a feasible fractional flow with integer source capacities m, unit second-to-third capacities, and unit third-to-sink capacities. Integral maximum flow therefore gives an assignment of m distinct third vertices to each second position. All assigned third vertices have l1 norm three, while the preceding levels have norms zero,one,two, so the complete tree is injectively embedded. Base-seven evaluation gives an integer labeling with at most k positive differences.

This proves dif(P_m)<=ceil(227m/240) for every positive multiple of eight.

### Exact rounding and extension to every m

For m divisible by eight, the fractional part of227m/240 is a multiple of1/30. For m>=16 the error49m/(100m^2+80) in the rational lower bound is less than1/30. Hence that lower bound rounds up toceil(227m/240), including when the latter argument is already an integer. The case m=8 was proved exactly in Section3. Thus

    dif(P_m)=ceil(227m/240) whenever8 divides m.

For arbitrary positive m, let M=8ceil(m/8). The tree P_m is a subtree of P_M, so monotonicity gives

    dif(P_m)<=ceil(227M/240)<=ceil(227m/240)+7.

Together with Section7 this proves dif(P_m)=(227/240)m+O(1) and the upper bound in(1).

The construction also explains the total-host asymptotic. With m through multiples of eight and k/m near227/240, the selected second host has((5/2)(k/m)-131/96)m^3+O(m^2) available third positions. The fractional allocation establishes that the uniform third demands actually fit at the limiting threshold; no unproved passage from a total count to Hall's condition is used.

## 9. Reproducible certificates and scope

The portable standard-library script [`height_three_difference_agent50.py`](../sims/height_three_difference_agent50.py) contains both the all-m construction and the fixed compressed-host construction. Its default run generates all eighteen full-dimension examples and the two compressed examples m=19,20. The output [`height-three-difference-agent50.json`](certificates/height-three-difference-agent50.json) contains, for every tree, the complete scalar vertex labels, complete parent-child edge list, level list, and difference palette.

The checker verifies that each nonroot vertex has one earlier parent, that each root and second row has the prescribed branching, that every vertex label is distinct, that every edge is a unit coordinate step before scalar evaluation, and that every resulting scalar difference belongs to the exact asserted palette. The m=18 arithmetic upper bounds for every possible t are also recorded. The proof of the analytic exclusions is Sections3–5, not a computational rejection.

The optional compressed-host routine may be applied to another input, but a failed matching is explicitly reported only as `FIXED_HOST_INSUFFICIENT`. The exact rational allocations in Section8 separately give a general proof for every positive multiple of eight. Such a result is never treated as proof that no grid embedding exists. The published exact compressed cases in this note are only m=19 and20.

The separate [exact fractional-allocation checker](../sims/fractional_227_240_agent50.py) constructs every relevant lattice endpoint for m=8,16,24, checks each actual column capacity and each parent load using rational arithmetic, and verifies the regular root assignment. Its [transcript](certificates/fractional-227-240-agent50.json) passes all cases. These checks audit the constructive table; the all-m theorem is the analytic proof above. Independent persistent reviews and scoped priority remain pending.
