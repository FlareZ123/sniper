# Exact all-length path-matroid recognition on bounded modular width

Agent 23, 2026-12-02. Analytic theorem; computational replay is independent diagnostic, not a proof assumption. This extends the threshold/forest classifications to a much broader polynomial-time recognisable family, without enumerating paths. The original structural classification for unrestricted graphs remains open.

## Theorem

Let G be supplied by a modular substitution tree of width w >= 2 (disjoint unions and complete joins can be made binary). In O_w(n^(3w)) time and O_w(n^max(4,2w)) space we can classify every length t simultaneously as empty, nonempty matroidal, or nonmatroidal. With backpointers the algorithm outputs a basis-exchange counterexample for each nonmatroidal length. For cographs the bound is O(n^6) time and O(n^4) space. A modular decomposition can be computed in linear time; alternatively the cotree or substitution tree can be given directly. This is an XP algorithm in modular width, not an asserted FPT algorithm.

The graph may be disconnected. Define pc(X) as the minimum number of vertex-disjoint (possibly singleton) paths covering X in G[X], and pc(empty)=0. Thus a nonempty X is a path support iff pc(X)=1. As usual the rank-t family B_t is the family of t-element path supports.

## 1. Substitution composition

Let an internal node have quotient H on k vertices and child graphs G_1,...,G_k. Each quotient edge denotes all edges between the corresponding modules, and each quotient nonedge denotes none. Given X, write s_i=|X intersect V_i|, p_i=pc(X intersect V_i).

For nonnegative counts r_i, let W_H(r) be the minimum number of words partitioning a multiset with r_i copies of symbol i, where each consecutive pair in a word is an edge of H. Define W_H(0)=0. Then

    pc(X) = F_H(s,p) = min { W_H(r) : p_i <= r_i <= s_i for all i }.

Proof: cut every path of a minimum cover at each intermodule edge. The resulting maximal same-module segments give child covers with counts r_i and corresponding quotient words. Conversely any child minimum cover can be split one edge at a time to achieve every count from p_i to s_i. Assign the resulting segments bijectively to the occurrences of their symbols in a minimum word cover, orient each segment arbitrarily, and concatenate using the complete intermodule adjacency. This proves equality and in particular coordinatewise monotonicity in p at fixed s.

All W values for 0 <= r_i <= |V_i| can be computed by multiset-order DP: for nonzero r, let L(r,j) be the minimum number of words over all orderings of the multiset ending with symbol j, with a break whenever consecutive symbols are nonadjacent. Initialise L(e_j,j)=1. Recurrence for larger r and r_j>0:

    L(r,j) = min_l [L(r-e_j,l) + 1_{lj not an edge of H}].
    W(r) = min_j L(r,j).

Infeasible states are infinity. The recurrence follows by deleting the final symbol. Concatenating the words of any optimum cover yields an ordering whose number of breaks plus one is at most that cover's size; conversely splitting an ordering at its nonedges yields a feasible cover. Thus no optimum is lost. For fixed H and all possible profiles F can be tabulated by taking minima over the indicated integer boxes. Direct enumeration suffices.

For a binary union, F=p_1+p_2. For a binary complete join and s_1+s_2>0,

    F = max(1,p_1-s_2,p_2-s_1).

Indeed alternating words on two symbols have optimum max(1,r_1-r_2,r_2-r_1). Minimising over r_i intervals yields the displayed formula. F(0,0)=0. These path-cover recurrences are classical; the next sections give the new exchange algorithm.

## 2. A single-set exchange obstruction

For S of size t-1, define E(S)={v outside S: pc(S+v)=1}. Then B_t fails basis exchange iff there exist S and a t-element set B satisfying

    E(S) nonempty,  pc(B)=1,  B intersect E(S)=empty.

If these hold, choose x in E(S) and let A=S+x. Then A,B are bases, x in A minus B, and no y in B minus A replaces x. Conversely a failed exchange A,B,x gives S=A-x and x in E(S); E(S) is disjoint from B because any member of E(S) in B would be a replacement.

Adding one vertex changes pc by -1, 0, or +1. Adding a singleton to a minimum cover proves the upper bound; deleting the new vertex from a minimum cover splits at most one path and proves the lower bound. This bounded delta is the key to propagating extension predicates through the tree.

## 3. Bottom-up dynamic program

For node v with vertex set V_v, context U any subset of {-1,0,1}, and S subset of V_v, define

    E_U(S)={x in V_v minus S: pc(S+x)-pc(S) in U}.

For each state (s,p,b,U,e), where e in {0,1}, store the minimum pc(B) over all pairs S,B contained in V_v satisfying:

    |S|=s, pc(S)=p, |B|=b,
    B intersect E_U(S)=empty,
    e=1 iff E_U(S) is nonempty.

Sets S and B need not be disjoint. Infeasible state value is infinity. There are O(|V_v|^3) states since U has only eight possibilities and e only two. At a leaf the two possible choices of S and B can be enumerated: the only outside vertex has delta +1 when S is empty; if it is in E_U it must be excluded from B. All other leaf choices are allowed.

At an internal node choose feasible child profiles (s_i,p_i), set s=sum_i s_i and p=F_H(s_i,p_i). For each desired parent context U define the context of child j by

    U_j = { delta in {-1,0,1} :
      F_H(s_1,...,s_j+1,...;p_1,...,p_j+delta,...)-p in U }.

Ignore deltas outside the possible child cover range, and take U_j empty if the child has no outside vertex. The composition formula implies exactly

    E_U(S) = disjoint union of E_{U_j}(S intersect V_j).

Now choose child b_i and e_i with finite table values q_i=D_i(s_i,p_i,b_i,U_i,e_i). Update the parent state (s,p,sum b_i,U, OR e_i) with candidate F_H((b_i),(q_i)), taking the minimum.

Inductive proof: Every child minimiser realises the prescribed profile and extension-disjointness flag. Combining them preserves the constraints by the displayed disjoint union and gives the candidate value by Section 1. In the other direction, take any feasible parent witness S,B and restrict to the children. Its child profiles/flags occur among the choices. Each q_i is at most the corresponding pc(B intersect V_i), and monotonicity of F_H proves that the candidate is at most pc(B). These two inequalities establish exactness, not a relaxation. Backpointers preserve minimising child choices.

At the root, nonemptiness at rank t is exactly D(0,0,t,empty,0)=1. For a nonempty rank, only p in {0,1,2} can yield a nonempty E(S), by the delta bound (p=0 only for t=1). Apply the obstruction lemma with U={1-p}: nonmatroidality is exactly

    D(t-1,p,t,{1-p},1)=1 for at least one valid p.

Backtracking recovers S and B; any x in E(S) can be found by testing each outside vertex with the path-cover composition. A=S+x is the failing first basis. Thus one computation resolves all ranks including empty ones, not only a fixed t.

## 4. Complexity

At a node with k children of orders n_i, enumerating child profiles, b_i, flags and contexts costs O_k(product_i (n_i+1)^3) operations assuming F lookup. Tabulating W costs O_k(product_i (n_i+1)); direct box minimisation for all profile pairs costs O_k(product_i (n_i+1)^3). A table implementation can use dense indexing by integer profiles (the small diagnostic uses a map, incurring an extra lookup factor for general k). For k=2 the direct F formula is constant time. The DP tables and backpointers occupy O(sum_v |V_v|^3) = O(n^4); generic F tables cost O_k(product_i (n_i+1)^2) per node.

For fixed width w, product_i (n_i+1)^d <= 2^w product_i n_i^d for d=2,3. Expanding (sum n_i)^(dw)-sum n_i^(dw) includes a mixed monomial at least product_i n_i^d for 2<=k<=w, because all n_i>=1. Summing this bound telescopes over the decomposition tree, giving O_w(n^(3w)) total time and O_w(n^(2w)) total F storage. The stated space follows. In cographs unions/joins need only binary nodes and no generic F tables.

## 5. Variable length on unrestricted graphs

The recognition problem with t part of the input is coNP-hard even with B_t promised nonempty. For any n-vertex H (n>=3), take G=H disjoint union P_n and t=n. If H has no spanning path, B_t is the single support V(P_n), hence matroidal. If H has a spanning path, B_t consists of two disjoint n-sets, so basis exchange fails. This is a polynomial many-one reduction from the complement of Hamiltonian Path. It does NOT prove membership in coNP, or hardness for fixed t or connected graphs. The modular-width theorem therefore gives a meaningful positive complexity result rather than merely restating exchange tests.

## 6. Reproduction and limits

Standalone C++17: [modular_path_agent23.cpp](../sims/modular_path_agent23.cpp), build with g++ -std=c++17 -O3, run with argument 10 (default). It compares the profile DP against independent endpoint-subset path enumeration and exhaustive exchange queries.

- All 6,965 unlabeled cographs through order 10 (orders 1..10 counts 1,2,4,10,24,66,180,522,1532,4624): 66,037 ranks, 5,674,261 subset states and 5,768,428 exchange queries, PASS. The generator enumerates multisets of smaller connected cographs for disconnected ones, then takes canonical complements for connected ones. This is exhaustive by unique connected components and the defining cograph complement/union construction.
- 1,100 random modular substitutions of orders 2..12, quotient arities up to 5, fixed seed 23031202: 7,700 ranks, 817,700 subset states and 867,133 exchange queries, PASS. These are diagnostics, not exhaustive coverage of the general class.
- All finite cograph checks also satisfy even-rank persistence and two-consecutive-rank persistence. Those two general cograph assertions are NOT proved here. Odd-rank persistence does not hold for all cographs, as already follows from the join-of-matching-block characterization (e.g. K2 join (K2 disjoint K2 disjoint K1), good rank 3 and bad rank 5). 

Prior results and scope: the classical union/join path-cover rules occur e.g. in the path-cover and Hamiltonicity section of the work on (q,q-4)-graphs, and modular path partition is FPT by Gajarsky, Lampis and Ordyniak, *Parameterized Algorithms for Modular-Width*, IPEC 2013 (https://www.lamsade.dauphine.fr/~mlampis/papers/modular.pdf, Lemma 5). Neither computes basis exchange of families of path supports via a propagated three-delta extension context. A scoped search for matroidal path ideals on cographs/modular-width graphs found no matching theorem; independent priority and mathematical review remain pending. No new verified-original count. Source question remains Nasernejad–Khashyarmanesh–Qureshi arXiv:2105.05910v2, end of §2.
