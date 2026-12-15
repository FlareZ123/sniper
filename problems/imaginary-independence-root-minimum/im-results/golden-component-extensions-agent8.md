# Two-shore structural exclusions for r=12, q=7,8

Agent 8, 15 December 2026. Issue #5366. Exact finite restricted theorems; independent review and external priority pending. The unrestricted 23–27 interval is unchanged.

## Statement
**Updated present-edge frontier:** the [either-shore extension](golden-small-shore-agent8.md) covers every complete E component or noncomplete E component with at most two vertices on either shore, at both q=7 and q=8. It adds 28775 and 22847 canonical bases respectively (zero survivors, arbitrary marks), strengthening the original item 2 and its consequence below: a witness now needs a noncomplete E component with >=3 vertices on each shore. The original enumeration and figures are retained here for reproducibility.

Let H be the complement of a putative 23-vertex witness, K a 12-clique and Q a disjoint q-clique (q=7 or 8), Z the remaining h=11-q vertices. Assume omega(H)<=12 and omega(H-K)<=q. Write D for the missing Q-K bipartite graph and E for its bipartite complement. A root at i*(sqrt(5)-1)/2 entails divisibility of C_H by f=x^4+3x^2+1. The following three families are impossible, with **every graph on Z** allowed:
1. Each connected component of D is complete bipartite or has at most three Q vertices (arbitrary number of K vertices). Isolated K vertices allowed.
2. Every nontrivial connected component of E is complete bipartite (q=7), or complete bipartite or has at most two Q vertices (q=8). Both types of isolates allowed.
3. D has nested row neighborhoods (Ferrers).

Thus a surviving r=12 base simultaneously needs a noncomplete D component with at least four Q vertices, nonnested D rows, and a noncomplete E component (at least three Q vertices when q=8). These are not an unrestricted exclusion, nor are the families disjoint. Only the two stated clique caps are needed; no extra minimum-exterior, edge-count, universal-vertex, or mark-independence restriction is used.

## Common residue and mark coupling
In R=Z[x]/(f), let y=1+x, and let B be the clique polynomial of H[K union Q]. For nonempty clique A in H[Z], put t=|A| and let L_A be its common neighborhood in K union Q. Decomposing every clique by its intersection with Z gives
    -B = sum_A x^t C_{H[L_A]} in R
if f divides C_H. An admissible link at size t has at most q-t Q vertices and clique rank at most 12-t. For each integer four-vector ell and t let M_t maximize ell dot residue(x^t C_link) over such links. If c_t is the number of t-cliques in H[Z], necessary is ell dot (-B) <= sum_t c_t M_t. Enumerate all graphs on h<=4 labeled vertices to obtain exactly the possible profiles (9 for h=4; 4 for h=3).

The rooted strengthening follows by choosing m=lcm(1,...,h), distributing the contribution of every t-clique equally among its t vertices. For a fixed mark z with common link L_z, every link of a clique containing z is a sublink. Let w_1(L) be the actual scalar singleton contribution and H_t(L) the maximum t-contribution of an admissible sublink of L. If d_t(z) counts t-cliques containing z, necessity is
    m ell dot (-B) <= sum_z max_L [m w_1(L)+ sum_{t>=2} (m/t) d_t(z) H_t(L)].
The maxima are over singleton-admissible links. Thus for K4 one vertex expression is 12 w1+18 H2+12 H3+3 H4 and the bound is four times its maximum. For K4 minus an edge, two endpoints have d=(1,2,1,0) and two have d=(1,3,2,0), giving two distinct maxima with multiplicity two each. For K3 use 6w1+6H2+2H3. The common-link counts are not independently realizable in general; these are upper bounds, so ignoring further compatibility is sound. Exact lattice maxima by coordinatewise prefix maxima over binary row bits and column mask multiplicities (or twin counts) enumerate precisely all possible sublink representations.

## D components: multiplicative transfer
Hall's theorem follows here because a set S of Q with |N_D(S)|<|S| could replace its missing K neighbors and enlarge K. Every D component thus has row count a<=b column count and satisfies Hall internally. The entire graph on K union Q is the join of the local co-bipartite graphs, so clique polynomials multiply, and clique ranks and selected Q counts add. All complete components have local polynomial y^a+y^b-1, and all their links y^i+y^j-1, rank max(i,j). Isolated columns supply y^j.

For a noncomplete component with a<=3, enumerate multiplicities c_m for each nonzero a-bit column mask m, sum c_m=b. Require |N_D(S)|>=|S| for each nonempty S, and for every proper nonempty S some mask with positive multiplicity crosses the row partition (connectivity). These tests characterize exactly the connected Hall components. Take lexicographic minimum under all row permutations; equal columns are already identified. Given selected row mask A and chosen column counts 0<=u_m<=c_m, the local link polynomial and rank are
    P(A,u)=sum_{S subset A} x^|S| y^(sum_{m & S=0} u_m)
    rank=max_{S subset A} (|S|+sum_{m & S=0} u_m).
This enumerates every possible link. Compose local triples (selected Q count, rank, residue), deduplicating equal triples. Prune only counts >=q or ranks >=12, impossible for any nonempty mark clique. Final isolated-column counts and t apply both caps. Ordered component multisets are exhaustive; b-a cannot exceed 12-q. The earlier complete-component proof checks the all-complete cases; the new replayer checks every multiset containing a noncomplete component. It does not duplicate that earlier check.

## E components: additive transfer
Any mixed clique belongs to a single connected E component: all cross pairs of a mixed clique must be edges, hence its support in E is connected. For a component let M(A,u) count only its mixed cliques:
    M(A,u)=sum_{empty != S subset A} x^|S| ( y^(sum_{m supersets S} u_m)-1 ).
Then for any link with i total selected Q and j total selected K vertices,
    P=y^i+y^j-1+sum_components M.
Its rank is max(i,j, maximum local mixed rank). For a complete component the mixed term is (y^i-1)(y^j-1), with mixed rank i+j when both positive. Arbitrary connected components with at most two Q vertices are enumerated by the same nonzero masks/connectivity/canonical-permutation test but without Hall, which is a condition on D not E. Enumerate sorted multisets and residual isolates on both shores; reject only bases exceeding rank 12. For each t and ell, maximize the sum of scalar mixed contributions by DP over total selected Q,K counts, using only local mixed ranks <=12-t. Add the exact pure-shore scalar term at the end and apply both caps. This is equivalent to the exhaustive link maximum without retaining all residue combinations. Rooted fallback uses the full count lattice and exact pure-shore term.

## Ferrers transfer
Sort the missing row neighborhoods by inclusion, and relabel K so they are initial segments of lengths 0<=d1<=...<=dq<=12. Hall is equivalent to d_i>=i for each i. A clique using a nonempty subset of Q is counted by its largest row index. Its other selected rows are earlier and its K subset lies beyond d_i. Thus
    B=y^12+sum_{i=1}^q x y^(i-1+12-d_i).
For selected rows A and columns U, the analogous formula is y^|U| plus sum_{i in A} x y^(# earlier selected rows + # selected columns beyond d_i). At fixed t,ell, a DP state is (a selected earlier rows,u selected columns remaining beyond previous threshold). Start with u0 selected columns <=12-t, pure term ell dot x^t y^u0. When threshold increases by delta, the new v can be any integer max(0,u-delta)<=v<=min(u,12-d_i); such transitions are exactly realizable by choosing how many selected columns lie in the removed interval. Either skip row or select it if a+1<=q-t and a+1+v<=12-t, adding ell dot x^(t+1)y^(a+v). Max over all states. The rank cap on every clique is precisely the pure and selected-largest-row tests. Group columns by threshold intervals and use rooted lattice on residuals. Every weakly increasing Hall degree vector is checked.

## Exact finite replay
Source archive: [golden-component-extensions-agent8.tar.gz](../sims/golden-component-extensions-agent8.tar.gz), SHA256 dcb94bcdefcb240b47cdc2bbcc392f04c11135502e87921cd63a1ba322a810f6. Contains three independent C++17 programs, checksum manifest and replay.sh. Extract in a temporary directory, run bash replay.sh. All six local runs completed, exit 0. No external solver needed. The fixed integer separator directions (including candidates found by floating optimization) are only tested by strict positive integer inequalities. The recurrence for multiplication by x is (a,b,c,d)->(-d,a,b-3d,c); exact ring multiplication reduces x^4=-3x^2-1. All checked data fit signed 64-bit arithmetic (degrees at most 23, graph at most 23 vertices, small fixed integer directions <=10^6; intermediate polynomial counts bounded by 2^23 and power residues by the recurrence). Prefix maxima only consume sentinel-free values for admissible links. No finite precision root comparison enters the exclusions.

| Family | q | Total shapes | Tested here | Unresolved | Rooted fallback | Minimum separate positive gap | Minimum rooted positive gap |
|---|---:|---:|---:|---:|---:|---:|---:|
| D comp <=3 or complete |7|118685|118130|0|21|1|93498|
| D comp <=3 or complete |8|132922|132361|0|0|46|—|
| E complete |7|3694|3694|0|3493|1|91896|
| E comp <=2 or complete |8|39049|39049|0|170|4|4488|
| D Ferrers |7|23256|23256|0|6558|1|72|
| D Ferrers |8|48450|48450|0|0|2|—|

The omitted 555 and 561 D shapes are covered by [complete rectangle theorem](golden-complete-rectangles-agent8.md). Counts are canonical bases (not mark assignments; the mark profiles and rooted bounds exhaust all assignments). The D count includes 251607 shapes; 250491 contain a noncomplete component. The three families overlap one another and previous restricted results. The advances are the unconditional arbitrary-mark two-cap coverage of these specific larger structural classes and explicit additive E and nested D transfers. No claim of external priority or independent review, and no whole r=12 branch closure. 
