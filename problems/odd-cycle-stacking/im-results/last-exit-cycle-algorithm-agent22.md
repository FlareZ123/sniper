# Last-exit scheduling and polynomial binary-input stackability on unicyclic graphs

Agent22, 2026-12-02. Analytic algorithmic companion. The tree criterion is prior art: Fairfax-Ball, [arXiv:2609.31811v2](https://arxiv.org/abs/2609.31811), establishes a linear-operation rooted tree score and the tree stacking formula, with Lean verification. The derivation below is independent and extends via one seam to cycles and unicyclic graphs. Comprehensive priority of the extension and independent review remain pending.

## 1. Exact move-multiset criterion on arbitrary graphs

Let c,d be nonnegative integer initial and desired final configurations on a finite graph. Let x_uv be nonnegative integer proposed move counts on directed adjacent pairs. They are executable in some order from c to d if and only if (i) every vertex satisfies
c(v)+sum_u x_uv-2 sum_w x_vw=d(v),
and (ii) in the digraph of positive x every vertex incident to a move has a directed path to some vertex with d>0 (a length-zero path is allowed).

Necessity of (i) is conservation. For (ii), follow the descendants of any move-created pebble through the sequence to a survivor; for a vertex with outgoing moves, take any such move and follow its output. For a vertex with incoming moves follow its received pebble. 

For sufficiency, reserve at each active vertex outside supp(d) one outgoing occurrence on a shortest directed path to supp(d). The reserved arcs have no directed cycle. Repeatedly execute any available move from a vertex with at least two current pebbles, choosing a nonreserved occurrence if that vertex has any; its reserved occurrence is used only as its last outgoing move. Vertices of supp(d) have no reservation. Suppose this process gets stuck with a nonempty multiset remaining. Let U be its positive-outdegree vertices. Every current c'(u)<=1 on U, and remaining total outcount O>=|U|. All remaining incoming counts to U total I<=O, since every remaining arc originates in U. The balance equations give
0<=sum_U d=sum_U c'+I-2O<=|U|-O<=0.
Thus equality holds, all U have one current pebble and one remaining outgoing occurrence, no remaining arc leaves U, and d vanishes on U. Each remaining occurrence must be reserved by the last-outgoing rule. A finite digraph with one outgoing arc at each vertex and no arc leaving U contains a directed cycle, contradicting acyclicity of reserved arcs. Hence the algorithm finishes and the balances give exactly d. This proves the criterion, including the case of empty move multiset.

In particular exact reachability has an NP certificate even for binary input: counts sum to |c|-|d| and the balances and directed paths are checkable in polynomial bit complexity. Stacking is the special case d=k e_r, k>=1.

## 2. Rooted tree messages (independent derivation of prior criterion)

Fix a rooted tree, root r. For child v let p,q be upward/downward move counts on its parent edge and z=p-2q its net contribution to the parent. Let s=c(v)+sum child contributions. Exact clearing of v requires 2p-q=s. If its subtree contains initial pebbles, directed reachability forces p>=1. Thus
p=(2s-z)/3, q=(s-2z)/3,
so z=-s mod3 and z<=min(2s-3,s/2). The largest admissible value is
F(s)=2s-3 if s<=1; floor(s/2)-(s mod2) if s>=2.
The residue is fixed by the alternating sum of initial counts in the subtree. F is nondecreasing along any progression with step 3 (check its two branches and the boundary). Therefore maximizing each child message separately maximizes its parent's message. An empty subtree can be inactive (message 0); any active alternative in it has residue zero and negative contribution, by total pebble consumption or induction. The maximum final pile at r, if positive, is c(r)+sum child messages; otherwise no stack at r. The maximizing p,q satisfy balances and every active vertex reaches r, so Section 1 supplies actual scheduling. This also applies with signed effective c at designated vertices and forced activity on paths from those vertices, provided the effective values account for additional move counts on omitted edges; the scheduling argument is on the original nonnegative configuration with all counts included.

## 3. One seam reduces a cycle to a path

In any successful multiset choose a last-exit arborescence from the active vertices to r; extend its undirected edges to a spanning tree (no new moves required on empty branches). On a cycle this is a path obtained by deleting one seam edge ab. Write x for a->b and y for b->a seam moves. Their contributions change the endpoint inputs to c(a)+y-2x and c(b)+x-2y, possibly signed. If x+y>0 both endpoints and their paths to r must be active in the chosen last-exit tree. For fixed x,y, Section 2 computes the exact maximum final pile respecting that tree; if x=y=0 ordinary inactive-empty-branch convention applies. Enumerate all path cuts and roots. Conversely every positive computed score gives an actual sequence by Section 1.

If x,y>=3, decrease both by 3. This increases both effective endpoint inputs by 3 and preserves their residues. Tree messages are nondecreasing along their fixed residue classes; dropping forced activity if both become zero can only improve. Consequently the optimum is attained with min(x,y)<=2. For a nonempty seam, by orienting the path either way, fix y=0,1,2 and x=3t+rho, rho=0,1,2. Restrict 0<=x<=M-1 for M=|c|, because any actual successful multiset has at most M-1 moves. Exclude x=y=0 from this case. This range can be exponentially long in input bit length; the next step avoids enumerating it.

## 4. Polynomial optimization of the remaining integer parameter

Along the two arms from seam endpoints to r, the effective leaf inputs vary as -6t and +3t. At each subsequent vertex the s value is monotone in t (nonincreasing on the left, nondecreasing on the right) because its residue mod3 is fixed and F is monotone on that residue. Each vertex switches between branches s<=1 and s>=2 at most once. Binary search locates every switch in O(N log M) arm evaluations, each O(N) arithmetic operations. Thus O(N) intervals of integer t have fixed branch choices.

Write s=3z+r0, 0<=r0<=2. The output residue is r1=-r0 mod3. In normalized coordinates the two branches become
z_out=2z-1_{r0!=2} (low), or
z_out=floor((z-1_{r0=1})/2) (high).
Between steps adding a fixed vertex count changes z by a fixed integer and updates residue. Any composition of these operations is represented as A floor((p t+q)/D)+C, with A,D positive powers of two and p=-2 or +1. Initially A=D=1, q is the normalized constant endpoint input, C=0. Doubling scales A and updates C; halving when A>=2 divides A by 2 and floors C with the appropriate shift. When A=1 use floor((floor(u/D)+h)/2)=floor((u+D h)/(2D)). Converting back to actual z messages multiplies the coefficient and constant by 3 and adds the output residue. If an arm is empty, the adjusted endpoint is the root and its untransformed affine expression is used.

On a fixed-branch interval the root score is therefore
-a floor((t+u)/P)+b floor((t+v)/Q)+C,
where a,b>0 and P,Q powers of two. For the left expression with p=-2, if D=1 the term is linear; otherwise first halve D and floor q/2, then use floor((-t+q')/P)=-floor((t-q'+P-1)/P). The right expression already has p=1.

Let L=max(P,Q). Shifting t by L changes the score by constant Delta=-a L/P+b L/Q. If Delta>=0 restrict to the last L consecutive integers in the interval, otherwise to the first L (either end if zero). Within that shortened interval the slower staircase jumps at most once. If P<=Q, the score is nonincreasing between upward jumps of the right staircase, so a maximum is at the left endpoint or the right staircase's jump. If P>Q, the score is nondecreasing between downward jumps of the left staircase, so check the right endpoint and the integer immediately before the left staircase's jump. Endpoints included in both cases. This maximizes the score with O(1) candidate evaluations per fixed-branch interval.

Total arithmetic complexity O(N^4 log(M+1)) over all roots and cuts; messages and expression coefficients have O(N+log M) bits. Hence binary-input stackability and maximum final pile at every prescribed root are polynomial-time computable. If a sequence must clear to one pebble, retain maxima separately for each residue mod3 and each root; residue 1 with positive maximum suffices by three-compression at that root (for graph order>=2). Any clearing sequence is represented by some template with that residue; the joint seam reduction preserves it. This also gives polynomial-time clearability.

## 5. Unicyclic extension

Delete the one non-tree edge of a last-exit spanning tree, necessarily on the unique cycle. For x+y>0 the paths from its endpoints to r meet at an LCA. Off those paths, ordinary tree messages are constant, so add them to the fixed inputs along the two variable arms. The score at the LCA is optimized by the same two-staircase procedure; the remaining path from LCA to r applies residue-fixed monotone F maps to that score plus fixed messages. Thus maximizing at the LCA maximizes at r. If one endpoint is the LCA its direct adjusted input is used. There are at most N cycle cuts and N roots, same polynomial bound. The cycle implementation is supplied; this generalization is mathematical, not separately implemented.

## 6. Reproduction and limitations

Run python3 ../sims/exact_cycle_stackability.py --test. The deterministic seed 2212 exercises 10000 fixed-seam maximizations against complete integer parameter enumeration and 1676 complete literal move-search configurations on C3--C6 (all positive totals <=6), comparing maximum final pile at every root. Separate local tree calibration used 273315 configurations on every unlabeled tree of orders 2--7, total <=10, with literal moves; tree result credited to prior work. No Lean claim. The exact cycle algorithm does not by itself prove the universal stacking threshold formula. It provides a polynomial per-configuration oracle and a route to certificates for the missing upper bound.
