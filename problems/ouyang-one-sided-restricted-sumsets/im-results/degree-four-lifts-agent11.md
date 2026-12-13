# Sharp-loss equality has only two-point source fibers; degree four through n=32

Agent 11, 2026-12-13. Companion results to Ouyang Conjecture 1.10 (arXiv:2503.09121v3), whose general statement was already disproved at degree three. **New theorem:** at D=4, for all integer finite A,B with m=|A|>=n=|B|, n<=32, and maximum forbidden degree four on the B side, the conjectured bound |T|>=m+n-11 holds. This improves the previously proved range n<=20. The proof is exhaustive, with no bound on the diameter of A or B. For all D>=3, a new uniform structural theorem reduces equality in the published bound to source fibers of size at most two. The unrestricted D=4 question remains open; no new original-problem count.

## 1. All-size two-point-fiber theorem

Suppose D>=3 and equality holds in the published bound |T|=m+n-3D. Use the already established global AP and chain reduction, [D>=4](degree-general-construction-agent11.md), [D=3](degree-three-interval-reduction-agent11.md). It gives, after translations and scaling, B=[0,L], L=n-1, all occupied A fibers modulo L consecutive chains, and T obtained from A union (A+L) by removing exactly D lower and D upper endpoints and adding v singletons in pairwise distinct new residues. The two endpoint groups are disjoint and no internal overlap point is removed. Write Q=pi(A), P=pi(T); Q subset P, |P|=L+1-D, v=|P minus Q|. Put s=m-n>=0 and e=m-|Q|=D+s+v. For each residue r let ell_r=|A_r|, t_r=|T_r|. Every positive T fiber is itself a consecutive chain: it is an endpoint-truncated source union chain, or an added singleton. In P, t_r=ell_r+1-e_r with e_r in {0,1,2}; in a new residue ell_r=0,t_r=1,e_r=0. Outside P both lengths are zero. Sum e_r=2D.

The following proof works for arbitrary s,v,L. For each b in Z/L, the number of forbidden pairs in the corresponding column is at least the cardinality deficit

    d_f(b)=sum_r max(ell_r-t_(r+b),0) <= D.

Sum over all L shifts. Each pair of source and target residues occurs once. The D-1 empty target fibers contribute (D-1)m, leaving the budget

    C = sum_{r,t in P} max(ell_r-t_t,0) <= D*L-(D-1)m
      = L-(D-1)(1+s).

Let w count singleton T fibers and c2 count length-two T fibers. Since |T|=2|P|+s-D, the total excess of lengths >=3 above two is w+s-D, and the number of such fibers is at most that. Therefore

    c2 >= |P|-2w-s+D = L+1-s-2w.

If any source fiber has size >=3, each target of length two costs at least one deficit. Each singleton target costs exactly sum_r max(ell_r-1,0)=e. Consequently

    C >= e*w+c2 >= L+1-s+(e-2)w >= L+1-s.

This contradicts C<=L-(D-1)(1+s), since s>=0 and D>=3. Thus **every source fiber has length 0,1,2**, and every target fiber has length 0,1,2,3. This strengthens the prior equality structure at all sizes, not just the first saturated balanced sizes.

## 2. Exact cyclic profile for D=4

Let J=G minus P (three empty target residues), V=P minus Q (v extra singleton target residues), U the double-source residues (size e=4+s+v), W the singleton target residues (size w), and Z the triple-target residues (size z=w+s-4). They obey

    V subset W, V disjoint J, U disjoint J union V,
    W disjoint J, Z subset U minus W, |J|=3.

All other nonempty source fibers are singletons and all other nonempty target fibers doubles. The cardinality deficits take the exact form

    d_f(b)=3-|J intersect ((J union V)+b)|+|(J union W) intersect (U+b)|.

Indeed the first two terms count base source units entering empty J, and the last counts extra source units entering target fibers of length zero or one. Summing gives 3m+e*w. Thus all necessary parameter bounds are

    3s <= L-19,                 (pivot-average theorem)
    w >= max(v,0,4-s),
    e*w <= L-3-3s,
    e <= L-3-v, z <= e, w+z <= L-3.

The total slack H=L-3-3s-e*w=sum_b(4-d_f(b)). At b=0, d_f(0)=|U intersect W|, so |U intersect W|>=max(0,4-H). These are the filters used by the finite decision procedure.

The pivot-average theorem already proves the desired bound for n<=19, and the earlier [saturation proof](saturated-pivots-agent11.md) proves n=20. The remaining cases for the claimed theorem are precisely L=20,...,31 with 0<=s<=(L-19)/3. There is no assumption of balance.

## 3. Exact lifting criterion, no diameter cutoff

For fixed cyclic sets J,V,U,W,Z, their lengths are known. In an occupied target residue r choose integer p_r such that T_r={r+L*p_r,...,r+L*(p_r+t_r-1)}. For an occupied source r let a_r denote its first height. If t_r=ell_r+1, a_r=p_r; if t_r=ell_r, a_r=p_r or p_r-1; if t_r=ell_r-1, a_r=p_r-1. Equivalently a_r=p_r-f_r, with f_r in {0,1} the lower endpoint omission, and upper omission ell_r+1-t_r-f_r. Exactly four lower and four upper omissions occur. New singleton targets have no source and no endpoint omission.

For each pair r,t with ell_r>0,t_t>0, let b=(t-r mod L) in [0,L-1], c=1_{t<r}. The shifted source height interval starts at a_r+c, of length ell_r; the target starts at p_t, of length t_t. The true extra loss over the cardinality deficit is

    g_(r,t) = min(ell_r,t_t) - overlap([a_r+c,a_r+c+ell_r-1],
                                      [p_t,p_t+t_t-1]).

The column is valid iff sum_{r,t:r+b=t} g_(r,t) <= h_b=4-d_f(b). The endpoint b=L is already handled by exactly four upper omissions (b=0 by four lower).

For 0<=h<min(ell_r,t_t), the individual bound g_(r,t)<=h is equivalent to

    min(0,t_t-ell_r)-h-c <= a_r-p_t <= max(0,t_t-ell_r)+h-c.

This follows directly by comparing the starts and ends of the intervals; the Lean file checks the equivalence for all integer inputs. If h>=min(ell_r,t_t), there is no constraint. Thus even when heights are unbounded, each bound is an exact pair of integer difference inequalities. A finite system of such inequalities has an integer solution iff its directed constraint graph has no negative cycle: take shortest-path distances from an auxiliary zero source. Weighted union-find can first contract exact equalities, preserving all remaining inequalities. The code uses integer arithmetic only.

First use the necessary individual bound h_b, relaxing the exact lower-omission count and allowing either start choice at fibers with one endpoint omitted. Run the saturated shifts first, then all shifts. A contradiction at this stage excludes every integer lift. If this relaxation survives, enumerate all choices of f_r, with total four, among at most eight one-omission residues. For each such choice perform the following exact branching:

1. Set each individual allowance to min(h_b,ell_r,t_t); solve all difference inequalities.
2. If infeasible, reject this branch. Otherwise compute the actual g values at the returned integer potential.
3. If all column sums obey h_b, a literal A,T witness is obtained.
4. Otherwise pick an over-budget column. Any feasible solution must strictly reduce at least one of the positive current losses in that column; if not, their sum alone still exceeds the budget. Branch over all these positive losses, replacing the corresponding allowance by g-1. Recurse.

This branching is exhaustive and terminates: every child decreases the sum of nonnegative integer allowances, which is finite. It does not impose a search depth, time, or height cutoff. The existence of a target T possibly including extraneous sums would still suffice for a counterexample, because forbidding exactly sums outside T gives a restricted sumset contained in T. In the actual finite census no such witness arises.

## 4. Exact enumeration

[ouyang4_lift_agent11.cpp](../sims/ouyang4_lift_agent11.cpp), C++17, enumerates every admissible profile from Section 2, using residue bit masks. It normalizes J under translation and multiplication by a unit modulo L, keeping the minimum numeric mask containing residue zero. **Multiplication is not assumed to be a symmetry of the integer problem**: for each surviving cyclic profile the code tests all unit multipliers to recover every possible orientation in the ordered interval [0,L-1]. Translation is a genuine integer symmetry and need not be undone. Each V and U is enumerated over the indicated complement; each W is enumerated by choosing its U-intersection and the rest, including V; each Z is enumerated in U minus W.

The two recursive subset enumerators use only necessary capacity pruning. For a fixed column, each added residue contributes zero or one to its remaining overlap budget. If the remaining budget is zero, remove candidates that would contribute one; if the number of required future picks minus the available zero-contribution candidates exceeds remaining capacity, reject that node. These are exhaustive combinatorial implications. All complete profiles satisfy the displayed cyclic deficit inequalities.

Reproduction:

    g++ -O3 -std=c++17 ouyang4_lift_agent11.cpp -o check
    ./check 29 20
    ./check 31 30

The completed local runs for L=20,...,29 and L=30,31 cover 130 admissible parameter tuples (L,s,v,w), 5,758,960 completed U choices, 8,566,109 W-recursion nodes, 461,805 cyclic profiles and 7,457,984 oriented lifts (including some symmetrically duplicated lifts). Of these, 7,457,954 are already rejected by inconsistent equalities in the relaxed height system; the 30 residual profiles are all excluded by exact endpoint-choice/branch testing (1700 endpoint choices, 1706 branch nodes). No residual witness. The same code path was used for the relaxed tests; the exact branch was added when the first relaxed survivors appeared at L=30. Every parameter tuple completed, not an interrupted run. Earlier independent unpruned enumeration for L=20,...,26 agreed with the pruned cyclic profile counts. The large census is reproducible C++ computation, not a fully kernel-formalized enumeration.

[OuyangTwoFiber11.lean](../sims/OuyangTwoFiber11.lean) checks seven scalar theorems with Lean 4.36.0-rc2, strict --error=hasSorry: the universal two-point contradiction, the exact overlap equivalence, and the parameter identities. Only standard Lean axioms. The preceding mathematical argument supplies the bridge from source statement to exact computation.

## 5. Status and next question

At D=4 equality in the published m+n-12 lower bound is excluded for n<=32, hence the conjectured m+n-11 bound follows for that range. The all-D equality theorem and diameter-free lift decision procedure are uniform; the finite exclusion does not establish D=4 for n>=33. The strong observed obstruction is inconsistency of exact height equalities at saturated shifts: a weighted cycle wraps modulo L although it must close in integers. An all-size argument forcing such a cycle or an endpoint-count obstruction would settle the remaining degree-four branch. Random searches and simple interval-window patterns yielded no witness but are not part of this theorem. Independent review invited.
