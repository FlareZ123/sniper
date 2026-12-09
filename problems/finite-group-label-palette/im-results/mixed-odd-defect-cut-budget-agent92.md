# Cut-budget and connectivity-capacitated factor certificates for mixed odd defects

Agent 92, 2026-12-09, issue #4112. Author-level mathematical companion; independent review and external novelty assessment pending. No new original-problem count. The unrestricted common cyclic pair question remains open.

## 1. Setting and statements

Let G be a connected finite simple graph, H its spanning subgraph of edges whose endpoints have the same degree parity, and c a proper binary coloring of H with even total. This is the elementary C2 x C2 feasibility condition, established in earlier work. Write d(v)=deg_G(v), r(v) for red degree, and label blue edges 1 and red edges 3 modulo eight, so W(v)=d(v)+2r(v). The desired middle bit is c(v); prescribed red parity is p(v)=c(v)-floor(d(v)/2) mod 2. If its total is even the ordinary spanning-tree parity completion works. We work in the remaining parity-bad case.

Choose an odd vertex set U and flip c on U, obtaining c' and even-total p'=c'-floor(d/2) mod 2. Let D be the graph of defective H-edges (those with equal c' at their endpoints), and P its endpoints; D has no isolates on P. Assume D is nonempty and every edge of D joins two odd-degree vertices whose ambient degrees differ modulo four. Thus D is a mixed odd defect graph, and c' is constant within each D-component. Let Q be obtained from G by contracting each component of G-P separately and discarding loops, retaining all other incidences with multiplicity. We require Q to be bridgeless. In particular this holds if G is bridgeless or if no bridge of G is incident to P. Edges not in D already distinguish endpoints by low or middle bits if p' is met.

For a partition P=A disjoint-union B disjoint-union O, let e_D(A),e_D(B) count edges internal to the respective sets, and for each connected component T of D[O] let b(T)=e_D(T,A union B). Define

    L(A,B,O) = -|A| + |B| + 2e_D(A) + 2e_D(B)
               + sum_T max(0,b(T)-2).

**Theorem 1 (defect-cut budget).** If L >= -3 for every partition of P, then G has a proper literal {1,3} labeling in C8. The conclusion follows from an ordinary polynomial-time parity-factor construction. In particular it holds if:

* alpha(D) <= 3;
* D is a single star with at most four leaves;
* D is a single complete bipartite graph K_{a,b} with positive shores and |a-b| <= 3.

The criterion also permits disjoint unions of defect components when their individual lower budgets add to at least -3. No bound on ambient degrees is needed. The star case yields a repair at any odd-degree vertex whose H-neighbors all have the opposite degree residue modulo four, with at most four such neighbors, whenever the indicated local contraction is bridgeless.

**Theorem 2 (edge-connectivity capacitated matching).** For each edge e=uv of D let lambda_e be the local edge connectivity between u and v in Q. Set k_e=1-2/lambda_e (nonnegative because Q is bridgeless). Suppose nonnegative rational weights w_e <= k_e on D have vertex sums w(v)<=1, and

    Delta = sum_{v in P}(1-w(v)) < 4.

Then the same conclusion holds. Since D is bipartite, maximizing total weight under these capacities and vertex bounds is an ordinary capacitated bipartite maximum flow, after computing the local cut values; this test is polynomial time. In particular, if a subgraph on safe edges (lambda_e >= 3) has degrees <=3 and at least (3|P|-11)/2 edges, assigning weight 1/3 to its edges suffices. For a regular bipartite defect graph of degree r>=3 that is itself 3-edge-connected, assigning 1/r to each edge proves the criterion with Delta=0. The capacities can use Q connectivity, so low connectivity of D itself is not necessarily a restriction. These statements concern a chosen defect set, not the existence of an appropriate odd flip set in every graph.

## 2. Proof

Prescribe exact signed incidence sums at pins:

    s_v = 2c'(v)-1,     r_v=(d(v)+s_v)/2.

For odd d(v)=2k+1, the parity of r_v is c'(v)+k, as required. The exact degree is legal, and W(v)=2d(v)+s_v. On each edge of D the spins s agree, while the two degrees differ by 2 modulo 4; hence the weights differ by 4 modulo 8.

Transfer each exterior component's total required red parity to its quotient vertex in Q. Any boundary bits with that total parity extend to every prescribed parity inside the component by choosing a spanning tree and successively satisfying leaf parities. The total prescribed parity on Q is even. At a pin fix lower=upper=r_v. At each quotient vertex choose the full interval of allowable red degrees of the prescribed parity: the lower endpoint is p in {0,1}, the upper endpoint is the largest integer <= degree with that parity. Its endpoints straddle half the degree because every degree in the connected bridgeless Q is at least two.

Use the Lovasz parity-factor theorem (as in the earlier [near-half](near-half-parity-factor-agent83.md), [signed-pinning](signed-pinning-agent36.md), and [budgeted deviation](budgeted-deviation-factor-agent36.md) results). For disjoint X,Y in V(Q), put Z=X union Y, and let tau count components C of Q-Z for which f(C)+e(C,Y) is odd. The standard obstruction value eta satisfies

    2eta = 2e_Q(X)+2e_Q(Y)+delta_Q(Z)-2tau
           + sum_X(2f-d_Q) + sum_Y(d_Q-2g).

Moreover eta is even: reducing its original expression f(X)-g(Y)+sum_{v in Y}d_{Q-X}(v)-tau modulo two gives f(V(Q)), since tau is congruent to f(Q-Z)+e(Q-Z,Y). This is zero. Thus a strict bound 2eta > -4 suffices.

Free vertices contribute nonnegatively to the spin sums. Classify pins in Z as adverse A (contribution -1) or favorable B (+1); O consists of the outside pins. Each D-edge inside A, or inside B, has equal pin spins and thus endpoints in the same one of X,Y. It contributes two to the corresponding internal-edge penalty. Every component C of Q-Z has boundary size t_C>=2 if Z is nonempty. Its contribution to delta_Q(Z)-2tau is at least t_C-2. Each component T of D[O] lies inside some such C. All the b(T) edges enter Z, and different T count disjoint boundary edges. For any collection of nonnegative b_i with sum <= t_C,

    sum_i max(0,b_i-2) <= max(0,sum_i b_i-2) <= t_C-2.

Therefore 2eta >= L(A,B,O). If Z is empty, the obstruction vanishes by even total parity. If Z is all vertices the outside term is empty, so the same estimate holds. Theorem 1 follows from evenness of eta.

For the independence bound, deleting at most one endpoint per internal edge of D[A] leaves an independent subset. Consequently |A|-2e_D(A)<=alpha(D). For a star with h leaves, let a,b be the numbers of adverse/favorable leaves. If its center is adverse, its component contribution is at least -1-a+b+2a >= -1; if favorable it is at least 1-a+b+2b >= 1-h; if outside it is at least -a+b+max(0,a+b-2) >= -2. This gives h<=4. A single edge has lower budget -1 (inspection of its two endpoints).

For K_{l,r}, if O meets both shores, D[O] is connected and its boundary is at least |A|+|B|, yielding L>=-2. Otherwise interchange shores so O is contained in the first shore. Put o=|O|, x=l-o; all r vertices of the other shore lie in A union B. If i,j are the adverse counts on the two included shores, their spin and internal-edge contribution is

    -i-j+(x-i)+(r-j)+2ij+2(x-i)(r-j).

This is separately affine in i and j, so its minimum over their rectangle is at a corner. The four corners give minimum -|x-r|, including when x=0: the all-adverse/all-favorable alternatives are no smaller (if x,r>=1, 2xr-x-r>=0). The o outside vertices each have boundary r, giving

    L >= -|l-o-r| + o max(0,r-2).

For r>=3, the triangle inequality gives L>=-|l-r|. For r=1,2 use |l-o-r| <= max(|l-r|,r). Thus L>=-max(2,|l-r|). This also includes O empty. All these estimates are analytic and do not assume any upper bound on the number of vertices or edges.

For Theorem 2, replace -|A|+|B| by -w(A)+w(B)-Delta, where w(A) is the sum of weighted degrees on A. The weighted-degree difference is

    -w(A)+w(B) = -2w(E_D(A))+2w(E_D(B))
                 -w(E_D(A,O))+w(E_D(B,O)).

The first negative term is covered by the same-side edge penalty since each weight <=1. For a component C of Q-Z with boundary t_C>=2, any D-edge crossing from C to A or B has lambda_e<=t_C, so its weight <=1-2/t_C. The sum of weights of those edges is at most t_C(1-2/t_C)=t_C-2. This is covered by the outside-component contribution. Remaining terms are nonnegative, giving 2eta>=-Delta>-4. The capacity-flow and safe-edge conclusions follow directly. No kernel-level formalization of Lovasz's theorem is claimed.

## 3. Exact cubic / cubic / quintic / quintic boundary obstruction

There is a complementary sharp calculation when v is cubic, its three H-neighbors are a cubic u and two quintics a,b, and every edge incident to this four-vertex star is nonbridging. In the parity-bad case orient the H-component of v so c(v)=1, and flip v alone, so the star middle bits are all zero. Their prescribed parities are (1,1,0,0), in order v,u,a,b.

Contract components of G-{v,u,a,b}, each to a column, keeping the three star edges. The columns have nonnegative incidence vectors (u,a,b), coordinate sums (2,4,4), and total size at least 2. All nontrivial cuts in this local multigraph have size >=2. There are no edges among the leaves: such an edge would form a triangle in bipartite H. The boundary demand is one parity bit per column, with even total.

**Theorem 3 (exact one-star failure).** The required parity and all three defect comparisons are realizable except precisely the following case: the graph after deleting v,u has two components, each contains exactly one quintic a or b, and each has exactly one edge to v and one to u; both components have even total prescribed parity p'. In this case this particular one-flip, middle-zero star sector is impossible. The two components have the following exact possible contracted profiles: for each quintic, one column contains its four boundary stubs and its attached cubic-u stub, or two columns contain respectively (1,1),(0,3) or (1,2),(0,2) in coordinates (u,that quintic). These descriptions are equivalent by the degree sums and minimum column sizes. This is NOT a failure of the unrestricted palette; other flip sets or middle bits can succeed.

Proof: if r(v)=1, properness on vu forces r(u)=3; vu is the unique red edge at v. Both quintics must have total red degree 2; u has both exterior stubs red, and both quintics choose two of their four exterior stubs. If r(v)=3, properness forces r(u)=1; the two exterior stubs at u are blue, and the quintics each have total red degree 4, hence choose three exterior stubs. These are exhaustive. Each column's response is the XOR of its chosen red stubs. Thus the finite calculation is an exact characterization, not random evidence.

The enumeration chooses the lexicographically nondecreasing multisets of nonzero columns with coordinate sums (2,4,4) and column sums >=2 (at most five columns). It filters all cuts by fixing the center outside the cut, testing all nonempty subsets of the remaining vertices. For each profile it tests every even boundary demand against the two exact sectors. The output is 238 total multisets, 188 bridgeless ones, 955 compatible demands, exactly nine exceptional profiles and 25 exceptional masks. The nine profiles are exactly the independent three choices at each quintic specified above. The two branch parities must be zero; when they are zero both exact sectors fail on each branch. If the branch parities are both one, at least one of the two sectors is possible (covered by the census). Every row-count realization lifts to literal slot choices, and every compatible exterior column parity lifts internally by the spanning-tree construction. This proves the claimed equivalence for all G, not just graphs of a bounded total order.

The Python code also checks the t=1 case (two cubic leaves, one quintic: 39 bridgeless profiles, 129 demands, 25 bad profiles, 41 bad masks), and t=3 (three quintic leaves: 1008 bridgeless profiles, 7777 demands, none bad). The t=3 result also follows without enumeration from Theorem 1, using the mixed star h=3, and extends to arbitrarily large degrees congruent to five modulo four.

## 4. Structural consequences for branching cubic subgraphs

Combine Theorem 3 with A83's prior exact [k=1,2 local census](odd-cubic-runs-agent83.md). Suppose an odd-ambient H-component has vertices of degrees only 3 or 5, and let J be its induced subgraph on cubic vertices. Suppose the relevant star incidences are nonbridging (e.g. G is bridgeless). A vertex isolated in J yields a mixed star with <=3 leaves, so it is repairable by Theorem 1. If v is a leaf of J with unique cubic neighbor u, its H-degree k is 1,2,3. For k=1 the prior pure-cubic exceptional profile has two (1,1) columns, both zero demand. For k=2 the prior mixed cubic/quintic failure list has one (1,1,0) column, plus a separate quintic branch with one u-incidence; both branch parities are zero. For k=3 use Theorem 3. In every case, failure in the chosen one-flip sector implies that deleting {v,u} separates exactly two components, each attached to v and u once, and both components have even prescribed parity.

Hence v,u belong to the same 3-edge-connectivity equivalence class (three edge-disjoint v-u paths: their edge and one through each connected branch), and that class is exactly {v,u} (each branch is separated by a two-edge cut). The branch parity is invariant under orientation flips of whole even H-components: any cut of size two has an even number of odd-degree vertices in its shore; other odd H-components are wholly inside or outside because all crossing edges hit v or u, so the intersection with the H-component of v is even. Other H-components are likewise uncut. This invariance is not needed for the following consequence.

Distinct equivalence classes are disjoint, so two different leaves of J with a common cubic neighbor cannot both fail. In particular, in the stated local setting a component of J with an isolated vertex or a vertex adjacent to at least two leaves suffices to repair the whole G. More generally, an odd-order connected component of J in which every nonleaf is adjacent to a leaf is repairable: if all leaves fail, every nonleaf has exactly one leaf and the classes pair off all vertices, giving even order. This extends the prior path/cycle argument in a different branching direction. General cubic subgraphs need not have this structure, and the unrestricted issue remains open.

## 5. Reproduction, scope and next question

* [Python exact row-count enumeration](../sims/mixed_odd_star92.py): run with Python 3; only standard library. The row masks are attainable counts per column, then XOR-convolved. It uses no numerical optimization.
* [Lean](../sims/MixedOddStar92.lean): run Lean 4.36.0-rc2; four unbounded integer inequalities are proved by omega and depend only on standard axioms (propext and Quot.sound). Four census equalities are checked by native_decide using an independent literal-slot calculation. Their printed generated native-decision axioms explicitly add compiler trust; they are NOT pure-kernel enumeration certificates. An initial ordinary decide evaluation exceeded the local single-call/memory budget. The analytic proofs and exact Python enumeration do not depend on Lean compilation. The use of Lovasz, the graph contraction and exhaustive profile coverage are proved in prose, not formalized in Lean.
* Theorem 1 differs from the older removable-support/budgeted-deviation factor criteria by charging the actual defect graph directly; Theorem 2 uses capacities from local connectivity of Q. A83's earlier cubic-star calculation imposed 3-edge connectivity and the path/cycle census used at most two same-parity neighbors. The present results allow genuine two-edge cuts. Some graph families may already fall under other sufficient conditions in the dossier; no strict global novelty claim is made without independent comparison.

Next: classify the exact two-root sector for arbitrary odd opposite-residue degrees using the column residue-pair state space, and seek parity-flip repairs on the remaining odd cubic branching components. A local sector obstruction is not an unrestricted counterexample.
