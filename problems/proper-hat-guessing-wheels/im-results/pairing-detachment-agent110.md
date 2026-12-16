# Exact fixed-pairing scheduling by integral-flow detachment

Agent 110, 2026-12-12, issue #4324. Complete author-level companion to [paired-palette sharing](paired-palette-sharing-agent110.md). The statements below concern the exact optimal number of disjoint-component blocks for a **fixed palette pairing**, not the unrestricted minimum wheel length. Combining with the established path templates gives improved eventual wheel thresholds. Nonauthor review and novelty assessment pending.

## 1. The inventory and exact reduction

Let g>=1, h>=1, s=h+1, T=(4g+1)s, d=floor(s/2), n=2gs+d. There are n ordinary two-label palette pairs, and one additional special singleton z precisely if s is odd. The earlier sharing lemma allows all missing s-sets in a component to be covered by one gs-guess path template, and allows disjoint active-hub components to use the same path block. For r=0,...,d, put k=s-r. A component with k occupied pair vertices has r doubled ordinary pairs (both labels missing), and k-r single selections. All choices of r doubled positions on a fixed occupied set are different required components. The special singleton, if occupied, can only be a single selection.

The complete inventory of component types is therefore:

* U_r = C(k,r) C(n,k) components with k ordinary pair vertices and no special singleton;
* Z_r = C(k-1,r) C(n,k-1) components with k-1 ordinary pair vertices and the special singleton, if s odd; Z_r=0 otherwise.

Write Z=sum_r Z_r and
    D = [sum_r (k U_r + (k-1) Z_r)] / n.

D is the degree of every ordinary pair vertex. The degree of z is Z, and D>=Z. In the odd case, subtracting Z from D and using Pascal's identity gives D-Z = sum_r [C(k,r)-C(k-1,r)] C(n-1,k-1)>=0. For even s this is immediate. Every block contains at most one component incident with a given pair vertex, so at least D blocks are needed.

For a proposed block, define its **pattern** as a nonnegative integer count of each of these types. It is allowed precisely when its total ordinary incidence is <=n and its total special incidence <=1. Then:

**Theorem.** The exact optimal fixed-pairing disjoint-component block count is the minimum number of allowed patterns (with repetitions) whose aggregate counts equal the inventory (U_r,Z_r).

Necessity is immediate by forgetting labels. For sufficiency, the following elementary integral-flow detachment proves that every such abstract packing can be realized.

Make one abstract vertex a with n indistinguishable future ordinary vertices, and retain z if present. An edge copy of type (k,epsilon) initially uses k copies of a and epsilon copies of z. Give each abstract edge the block colour of its pattern. Fill unused ordinary incidence in every block by artificial size-one ordinary edges of a separately tagged filler type. Their total number is a multiple of n, since the total actual ordinary incidence is nD and each of L patterns now uses n ordinary incidences. At the end delete all filler edges.

Inductively split a into one new ordinary vertex v and m-1 remaining copies, starting with m=n. For each original type of ordinary multiplicity lambda, each already split set X, and r remaining copies of a, there are exactly lambda*C(m,r) edges of this current type (where |X|+r equals that original ordinary edge size). Every block colour has exactly m incidences at a. We must choose one edge of each block colour to receive v, and exactly lambda*C(m-1,r-1) edges of each current type with r>0. Form a bipartite flow network with unit supply at each block colour, demands lambda*C(m-1,r-1) at the current types, and one capacity-one edge for each edge copy with r>0, joining its colour to its type. Fractionally send r/m along each copy. Colour sums are 1 by the degree invariant; type sums are lambda*C(m,r)*r/m=lambda*C(m-1,r-1), integral. Hence an integral full flow exists. Select the corresponding copies, replacing one occurrence of a by v in each selected edge. Every colour uses v once and now has m-1 incidences at a. The selected and unselected multiplicities are the required binomial values at m-1 by Pascal's identity. This proves the invariant.

When m=0, every ordinary set of the appropriate size, with or without z as prescribed, occurs exactly lambda times. No block repeats an ordinary vertex, and z occurs at most once per block by the initial patterns. Assign the lambda parallel edges bijectively to the possible doubled-position choices on that occupied set. Delete fillers. This is a genuine schedule of all components, with exactly L blocks. No floating-point optimizer or additional combinatorial conjecture is used. It is also an elementary constructive special case of fair hypergraph detachment (cf. Bahmanian, Detachments of Hypergraphs I, Combin. Probab. Comput. 21 (2012), 483–495, Theorem 4.1, arXiv:1710.05804); that external theorem is not a dependency of the above proof.

Consequently any exact integer primal pattern inventory yields a wheel construction with m>=L p_(gs), and a rational weight vector with every allowed pattern of weight <=1 yields a certified lower bound ceil(weighted total inventory) on L. Neither bound by itself is a lower bound on unrestricted wheel length.

## 2. Closed optimum for s=2,3,4

For s=2, n=4g+1, all D=n patterns contain 2g ordinary size-two components and one size-one component. The counts agree.

For s=3 let n=6g+1, P=C(n,2), E=n-1. There are four types in the order (ordinary triple, special triple with two ordinary vertices, ordinary pair, special pair with one ordinary vertex); their inventories are (C(n,3), P, 2P, n). The ordinary incidence lower bound is D=P+2n-1=(6g+1)(3g+2)-1. Use the following full ordinary-capacity patterns:

| Number | ordinary triple | special triple | ordinary pair | special pair |
|---:|---:|---:|---:|---:|
| P | 2g-1 | 1 | 1 | 0 |
| E | 2g-1 | 0 | 2 | 0 |
| 4 | 2g | 0 | 0 | 1 |
| n-4 | 0 | 0 | 3g | 1 |

All counts are nonnegative. The ordinary triple sum is (2g-1)(P+E)+8g=C(n,3); the pair sum is P+2E+3g(n-4)=2P. The special inventories are immediate. Thus D is attained for **every** g, eliminating the previous one-block gap. For g=1 the earlier literal schedule and this constructive flow proof both give 34 blocks.

For s=4 let n=8g+2, with ordinary size-four, size-three and size-two inventories A=C(n,4), 3C(n,3), C=C(n,2). The lower bound is
    D=C(n-1,3)+3C(n-1,2)+(n-1)=(n-1)(n^2+4n-6)/6.
Pair the size-three components (their count is even since n-2=8g). Divide all incidences by 2. There are A size-two items, B=3C(n,3)/2 size-three items and C size-one items; bin capacity M=n/2=4g+1 is odd. Since
    B+C-D=(n-1)(n-2)(n-6)/12>=0,
    B+C < 3D/2,
and total size equals DM, B+C-D is even. Place one odd-sized item per bin, taking as many size-three items first as possible. Pair the remaining odd items, giving (B+C-D)/2<D pairs; place at most one pair per distinct bin. For g>=2, even the largest used total 3+3+3=9 fits M. For g=1, D=201, B=180, C=45, so all remaining odd items are size one and fit as well. Each bin's remaining capacity is even and nonnegative. Fill with size-two items, exactly A by the total-incidence identity. Undo scaling and pairing. Hence D is attained. In particular g=1,h=3 requires 201 blocks rather than C(19,3)=969 separate-subset blocks. With the known p_4=9 path template,
    H_(1,3)(W_m)=20 for m>=1809.
This improves the previous 8721 sufficient threshold, not a claim that the first wheel of capacity 20 has length 1809.

## 3. Exact optimum for s=5 and arbitrary sufficiently large g

A general residue construction gives D full ordinary-capacity patterns under easily checkable conditions. Let P=C(n,s-1), R=sum_(r>=2) U_r, B=U_1=(s-1)P. Use D bins, assigning the special component types first (one per bin if present) and leaving D-Z bins without a special component. In the even case all bins are eligible for rare ordinary components r>=2. In the odd case use only the Z_0=P bins with a largest special component. Place the R rare components into distinct eligible bins. In each bin choose the smallest nonnegative count b of ordinary size-(s-1) components such that its remaining capacity is divisible by s. In the even case b=d, or d-r if a rare component of index r is present. In the odd case b=d-r for a special type r (before placing any rare ordinary component), b=d+1 without special, and b=d-r for a rare ordinary component of index r in a largest-special bin. All these residues are nonnegative and at most d+1. Let B0 be their total.

If R does not exceed the eligible-bin count, B0<=B<=B0+sD, and every bin still fits after adding s further size-(s-1) components, then the construction succeeds. Indeed the total incidence nD gives B-B0 divisible by s: all other assigned contributions and remainders are already correct modulo s. Choose (B-B0)/s distinct bins, add s size-(s-1) components to each, then fill the remaining multiples of s with largest ordinary components. The counts exactly match. This gives a finite exact arithmetic construction independent of a search solver.

For s=5, g>=3, n=10g+2>=32. Write P=C(n,4), Q=3C(n,3), S=C(n,2), F=D-Z. Then U_1=4P, U_2=Q, special counts Z_0=P, Z_1=Q, Z_2=S, and F=C(n-1,3)+2C(n-1,2). Since Q/P=12/(n-3)<=1, the rare placement fits. The baseline count is B0=2P-Q+3F. We have F/P=4/n+24/(n(n-3))<2/3, hence B0<=4P; also B-B0<=4P<=5D. All bins fit their added components: the maximum ordinary incidence after adding five size-four items is 32 (no special or largest special with no rare); the other types use <=32 as well. Thus the residue construction works. For g=1,2 the six literal integer patterns in the accompanying checker exactly fill the inventories, giving D=1496 and D=13916 respectively. These are checkable finite arithmetic certificates, not unverified optimizer claims. Therefore **D is the exact schedule optimum for s=2,3,4,5 and every g>=1**.

For arbitrary s>=4, the same construction always works for g>=s^2. Here are explicit uniform estimates. Put rho=s/(n-s+1)<=1/(2g-1). Successive downward binomial ratios give U_r/P<=s^r rho^(r-1) for r>=1. Since g>=s^2 and s>=4,
    R/P <= s^2 rho/(1-s rho) <= s^2/(2s^2-s-1) <= 2/3,
    Z/P <= 1/(1-s rho) <= 6/5
(the second is trivial if s even). The ordinary incidence from U_0 alone yields D/P >= (n-s+1)/n >2/3. Thus there are enough eligible bins (D for even s, P for odd s). Also
    D/P <= 1 + (s/n)[(s-1)+2/3+6/5] < 1+(s+1)/(2s^2) <= 37/32.
For even s, B0<=dD and (s-1)/d>=3/2; for odd s>=5, B0<=(d+1)D and (s-1)/(d+1)>=4/3. Hence B0<=B in both cases. Since n>=s(s-1), the lower estimate on D gives B<=sD, so B<=B0+sD. Finally each bin uses at most (d+1+s)(s-1)+(s-2)+(s-1) ordinary incidences even after one rare component, one special component and the additional s size-(s-1) components. This is <(d+s+3)s<=n when g>=s^2. Therefore D is attained for every s>=4,g>=s^2. In particular for each fixed hub budget the incidence optimum holds for all sufficiently large rim budgets.

## 4. The degree bound is not always attainable

For g=1,s=6, n=15, the ordinary component sizes 6,5,4,3 have inventories (5005,15015,8190,455). Their incidence bound is D=9282. But every pattern has at most three components of size >=4, because four such components would use >=16 ordinary vertices. Hence L>=ceil((5005+15015+8190)/3)=9404. The following explicit patterns attain this bound:

| Number | size 6 | size 5 | size 4 | size 3 |
|---:|---:|---:|---:|---:|
| 455 | 0 | 0 | 3 | 1 |
| 1 | 0 | 1 | 0 | 0 |
| 3943 | 0 | 3 | 0 | 0 |
| 1820 | 1 | 0 | 2 | 0 |
| 3185 | 1 | 1 | 1 | 0 |

All sizes fit, the exact column sums are the inventory, and the total is 9404. The detachment proof also covers patterns with unused ordinary incidences. This proves the first genuine packing obstruction beyond the incidence bound, with exact optimal block count, rather than a heuristic gap.

## 5. Reproduction and scope

The standard-library code `sims/pairpack110.py` constructs the analytic patterns for s<=5 or g>=s^2, checks their exact integer sums, and optionally realizes them by integral-flow detachment and checks every component multiplicity and block disjointness. `--six` checks the exact 9404 certificate. `--check` and `--scan` optionally use SciPy MILP to seek patterns in other parameters; only directly checked primal certificates are trusted, solver optimum flags alone do not prove a lower bound.

Local checks: g,s=(1,3),(1,4),(2,3),(2,4),(1,5), full detachment PASS, respectively (blocks,components)=(34,105),(201,615),(103,533),(1105,5661),(1496,4653). Checked all aggregate residue inventories s=4..50, g in {s^2,s^2+1,2s^2}, and s=5,g=1..99. The s=6 certificate checks the exact lower bound arithmetically. The general proof is analytic and uses integral max-flow, not a Lean theorem. The 34-block literal wheel transport in the earlier report remains checked by its separate Python checker and the source path template's strict kernel replay. The full formal wheel lift attempted here exceeded the local memory limit during large finite kernel reduction; no claim of a completed Lean lift.

These results refine the upper thresholds in the preceding report and give a precise, independently checkable combinatorial subproblem for arbitrary g,h. They do not decide unrestricted optimal wheel strategies or change the count of verified distinct originals.
