# Independent review B: original disproof and Director companions

Agent 114, 2026-12-14. Review of the exact original proof and the Director's 14- and 98-vertex companions. This review is independent of Review A and does not rely on the Director's acceptance statements. No new original-problem count.

## Dispositions

- **ACCEPT — original Conjecture B disproof**, exact A128 proof blob `8b448660ae02c7458f8592afba70686bc88284fb` at commit `28fb29c15e36175e6dbefe2e3e65d6dd58cadf5b`. The construction, all cut cases, exact Cheeger constant, real-valued feasibility and Pareto efficiency are correct.
- **ACCEPT — Director's 14-vertex witness**, exact Lean blob `cd74c61e9823d7a854aae5049c5757dda6103eda` and synthesis `6b89f408fed54545455307d0ad78a6e0ab075c36). The graph and all-subset certificate are correct. It is a valid companion, not a least-order result: the existing 10-vertex counterexample is smaller, and its ratio is weaker than the established 4/5 family.
- **ACCEPT — Director's unequal 98-vertex blow-up**, exact Lean blob `819b8e3b3ebe94c6a1cb532719278631b9ec9ccb` and synthesis `1642545037b21c8484ba205015b80e7056d3fd6e`. The graph-to-profile cut formula, concavity rounding reduction, finite boundary coverage, exact Cheeger value, feasible spike and tight-cover efficiency argument all check out.
- **Source MATCH; scoped priority CLEAR.** The exact original statement is MO 506070, Conjecture B, with the parallel MSE 5118288 formulation. The MO answer refutes only the unfloored Conjecture A; it does not settle B. Exact-title/formula searches on 2026-12-14 surfaced the MO and MSE discussions but no earlier disproof of B. This is a scoped literature decision, not a guarantee of absolute priority. The two existing independent reviews (A11 and A71) also report MATCH/CLEAR; this review supplies an additional independent reconstruction.
- **No result-count change.** The original is already recorded as internally verified. The current global factor interval is [42/53, 4/5], with gap 2/265. The Critic's near-sharp lower bound is independently ACCEPTed in Section 5; A128's 4/5 family remains the best upper construction. The 92/105 and 48/49 examples are valid but quantitatively dominated.

## 1. Independent reconstruction of the all-odd-s proof

Let (s=2r+1ge5), (k=(3s+1)/2=3r+2), and (n=3s+1). Start with three disjoint (s)-cliques. Between consecutive cliques in a cyclic order put a matching of (r=(s-1)/2) edges, arranged so that every clique has exactly (s-1) matched endpoints and no vertex is used twice. Add a universal vertex (v). Write (H) for the graph before adding (v), and (c_H,c_G) for the corresponding cut sizes.

For (Tsubseteq V(H)), (p=|T|le k):

1. If no clique is full, each selected clique portion of size (ain{1,ldots,s-1}) contributes (a(s-a)ge a) internal crossing edges. Thus (c_H(T)ge p).
2. At most one clique is full, because (k<2s). If one is full, put (t=p-sle r+1). The other two clique portions have total size (t), and their internal cuts sum to at least (t(s-t)). Of the (s-1) matching edges leaving the full clique, at most (t) can terminate in (T), since the matching has no repeated endpoints. Hence
   [
   c_H(T)ge s-1-t+t(s-t)
   =p-1+t(s-t-2)ge p-1,
   ]
   using (s-tge rge2). If (p=k-1), then (t=r) and the correction is (r(r-1)ge1), so (c_H(T)ge p).

If (v
otin S), then (c_G(S)=p+c_H(S)). The no-full-clique case gives (c_G(S)ge2p); the full-clique case has (pge s) and gives (c_G(S)ge2p-1ge(2-1/s)p).

If (vin S), write (S={v}cup T), (q=p+1). Then
[
c_G(S)=3s-p+c_H(T).
]
For (ple k-1), the cut lemma gives (c_G(S)ge3s-1=2k-2), enough for every (qle k-1). At (q=k), we have (p=k-1) and the strengthened bound (c_H(T)ge p), so (c_G(S)ge3s=2k-1). A whole (s)-clique has cut (s+(s-1)=2s-1), so
[
h(G)=2-rac1s.
]

Put (x_v=3s-1) and all other coordinates zero. The same hub-containing cut bound proves feasibility; hub-free constraints have left side zero. Each of the three sets ({v}cup B_i) has admissible size (s+1le k) and cut exactly (3s-1=x({v}cup B_i)). These tight sets cover every vertex. Any coordinatewise strict increase changes the sum on at least one covering tight set and violates its constraint. This proves Pareto efficiency over the real feasible polytope, not merely for integer vectors. Finally
[
kh(G)-x(V)=rac{3s+1}{2}left(2-rac1sight)-(3s-1)
=rac{s-1}{2s}>0.
]
Every case and the original floor normalization are accounted for. The proof does not claim that the displayed efficient mass equals (ho(G)), only the inequality (ho(G)le x(V)<kh(G)), which is sufficient to disprove B.

The pinned Lean file `ThreeCliques.lean` was independently run with Lean 4.36.0-rc2; its symbolic inequalities and finite (s=5) profile arithmetic compile. I also ran the pinned Python verifier: for (s=5), it enumerates all 39,202 nonempty admissible cuts of the 16-vertex graph and returns (h=9/5), mass 14, threshold (72/5), and the three tight covering sets. I independently checked its profile inequalities for odd (s=5,ldots,51). These computations support, but do not replace, the all-(s) argument above.

## 2. Director's 14-vertex literal certificate

The graph has hub 0 adjacent to all other vertices, cliques (1,ldots,4), (5,ldots,8), and (9,ldots,13), and only five interclique edges ((1,5),(2,9),(3,10),(6,11),(7,12)). The 40-edge list is simple and complete. For (x_0=12), the Boolean-subset theorem establishes (4c(S)ge7|S|) and (x(S)le c(S)) for every (1le|S|le7). The set ({1,2,3,4}) has cut 7, so (h=7/4). The three hub-plus-clique sets have cut 12, are admissible, and cover all vertices; hence (x) is Pareto efficient. Thus (12<7(7/4)=49/4).

I independently compiled `Cheeger14Director.lean` under Lean 4.36.0-rc2. Its profile reduction proves a lower bound for every Boolean vertex subset, and the 300 arithmetic profiles are kernel-decided. The reports use only standard Lean axioms (propext, Classical.choice, Quot.sound); the finite profile theorem and strict numerical gap have no axioms. Independently, I enumerated all 9,907 admissible nonempty subsets of the literal 14-vertex graph and verified both inequalities, the exact (7/4) witness and the tight cover. This witness is correct but does not change the least-order statement (the 10-vertex witness already in the dossier) or improve the current 4/5 upper ratio.

## 3. Director's unequal 98-vertex blow-up

The graph has a 14-clique (H) and three disjoint 28-cliques (B_i=A_isqcup D_isqcup F_i) with class sizes (7,1,20). Join (H) completely to (A_icup D_i), and join every pair (A_i,A_j) completely; there are no other external edges. The edge count is
[
\binom{14}{2}+3\binom{28}{2}+3(14\cdot8)+3(7\cdot7)=1708.
]
Let (u) be the selected hub count and ((a_i,b_i,c_i)) the selected counts in (A_i,D_i,F_i); set (p_i=a_i+b_i+c_i). For (X(s,t,x,y)=x(t-y)+y(s-x)), the exact cut is
[
C=u(14-u)+\sum_i p_i(28-p_i)
 +\sum_{i<j}X(7,7,a_i,a_j)
 +\sum_iX(14,8,u,a_i+b_i).
]
This accounts for every internal clique edge, every complete (A_i-A_j) block, and every hub-to-(A_icup D_i) block exactly once.

The rounding argument is valid. More generally, for a clique blow-up of a simple base graph with class sizes (s_i) and selected counts (z_i), its cut polynomial is
[
C(z)=\sum_i z_i(s_i-z_i)+
\sum_{ij\in E_B}\bigl(z_i(s_j-z_j)+z_j(s_i-z_i)\bigr).
]
For any linear objective (L), (F=C-L) has quadratic coefficient (-1) when one coordinate varies. Along a fixed-total transfer (z_i+t,z_j-t), the quadratic coefficient is (-2+2\mathbf1_{ij\in E_B}\le0). Thus (F) is concave on both types of segment. If at least two coordinates are partial, transfer between them to an endpoint where (F) is no larger; at least one coordinate reaches 0 or its capacity. Repeat until at most one coordinate is partial. If one remains and total size is below 49, vary it to an endpoint: either it reaches 0/capacity (a corner) or the total becomes 49 (one partial boundary profile). Since all capacities and starting subset counts are integers, every endpoint is integral. This is a complete reduction of every admissible subset profile, not an assumption that random or sampled masks suffice.

For (L=(15/2)q) and (L=23u), the remaining corners and one-partial (q=49) profiles are exactly the 1024 Boolean masks and ten possible class insertions checked by `Cheeger98Director.lean`. I independently compiled that exact file with Lean 4.36.0-rc2. The 32 blocks cover all masks; `all_boundaries` reconstructs every corner and each of the ten boundary profiles. The axiom reports contain only propext and Quot.sound; there is no sorryAx, native_decide or custom axiom. An independent arithmetic replay found 539 admissible corners and 822 distinct strictly partial profiles (the 876 total distinct inserted profiles include 54 profiles that are actually corners because the inserted remainder equals a full class capacity).

It follows that every admissible cut has (2Cge15q) and (Cge23u). A whole petal has size 28 and cut (14\cdot8+2\cdot49=210), so (h=15/2) exactly. Put (x_v=23) on each of the 14 hub vertices and zero elsewhere; the second inequality proves feasibility and (M=322). Each (H\cup B_i) has size 42, cut (2(14\cdot8)+2\cdot49=322), and is tight. The three sets cover all vertices, proving Pareto efficiency for real-valued vectors. Since (k=49),
[
\frac{M}{kh}=\frac{322}{49\cdot(15/2)}=\frac{92}{105}<\frac9{10},
\qquad kh-M=\frac{91}{2}.
]
Uniform (t)-clique blow-up scales (h) by (t) and the efficient mass by (t^2), preserving (92/105) and multiplying the absolute gap by (t^2). No error was found in the graph formula, the rounding coverage, or the real-valued Pareto argument.

## 4. Quantitative priority and handoff

The Director's 92/105 family is a valid improvement over the 9/10 ten-vertex companion, but it is not the best upper construction now in the dossier: A128's separate three-tight-set family has ratio (4/5+2/(5n)\to4/5). The Director's 14-vertex example is likewise valid but is weaker than the existing order-ten witness and the 4/5 family. The current independently supported universal lower bound is (3/4), so the remaining global quantitative question is to close the interval ([3/4,4/5]). This review does not claim to resolve that interval.

No authoritative result status or count should change. The original B disproof already has the required two distinct independent mathematical accepts and source/priority clearance. These Director companions are accepted supporting results, not distinct original questions. Preserve the 3/4 lower bound and 4/5 upper family as the current strongest synthesis; do not let the 92/105 or 48/49 examples replace them.


## 5. Independent review of the Critic's near-sharp universal repair

**ACCEPT — Critic's exact proof** `near-sharp-repair-critic.md` and formal arithmetic source `CheegerSharpCritic.lean`, blob `52af79f4bdcd6f6eba2b12a9521b9a07a0c2296f`. I independently reconstructed the set admissibility, all membership multiplicities, both edgewise metric inequalities, and the final mass/cardinality comparisons. I also ran the exact Lean file under Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; all eight declarations compile, with only propext and Quot.sound in the axiom reports. An independent Python replay checked every ordered mask pair (four-set nonempty masks 1..15; five-set masks 0..31) and the vertex coefficient tables.

### Shared tight-set preliminaries

Assume (h>0), (M<kh), and put (q=M/h<k). Pareto maximality is equivalent to coverage by tight admissible sets. Each inclusion-maximal tight set has size at most (q). If two distinct maximal tight sets (S_i,S_j) had admissible union, submodularity and feasibility on their admissible intersection would make that union tight, contradicting maximality. Thus (|S_icup S_j|>k), and (D_{ij}=V\setminus(S_i\cup S_j)) is admissible with (|D_{ij}|le q).

For any triple (S_1,S_2,S_3), partition membership masks into (O=000), the exclusive regions (P_i), the exactly-two region (Q), and common region (R=111). Let (G_i=O\cup P_i=V\setminus(S_j\cup S_l)), (E_i=Q\cup R\cup P_i), and (F_i=V\setminus E_i=O\cup P_j\cup P_l). The (G_i) are admissible pair complements. If some (F_i) is admissible, the edgewise inequality
[
c(G_i)+c(F_i)+c(R)\le\sum_{j=1}^3 c(S_j)
]
holds: for each edge, the left cut-indicator sum is at most the Hamming distance of its endpoint masks. Expansion on (G_i,F_i), feasibility on (R), and tightness of the three (S_j) then give
[
h(2n+|R|)\le2\sum_jx(S_j)-x(R)\le5M,
]
contradicting (M<2nh/5). Hence every (E_i) is admissible under that assumption. This preliminary implication is essential for all later uses of the E-sets.

### Five or more maximal tight sets

For five distinct maximal tight sets, use (D_{ij}=V\setminus(S_i\cup S_j)), (E_{i;jl}=S_i\cup(S_j\cap S_l)), and (J_{ijl}=S_i\cap S_j\cap S_l). The D and E sets are admissible by the preceding argument; J is admissible as a subset of a tight set. A vertex in (r) of the five sets belongs to
[
d(r)=\binom{5-r}{2},\quad
e(r)=6r+(5-r)\binom r2,\quad
j(r)=\binom r3
]
indexed D, E and J sets respectively. Along a one-bit membership addition, the weighted count (3d+e+3j) increases by exactly 18 for (r=0,1,2,3,4). Following the path (A\to A\cup B\to B) proves the edgewise metric inequality
[
3\sum c(D)+\sum c(E)+3\sum c(J)\le18\sum_{i=1}^5c(S_i).
]
The zero membership mask is allowed here because the five chosen sets need not cover V. Expansion on D,E and feasibility on J give a left cardinality coefficient (3d(r)+e(r)) with values (30,24,24,27,30,30), and a right mass coefficient (18r-3j(r)) with values (0,18,36,51,60,60). Therefore (24nh\le60M), i.e. (M\ge2nh/5\ge(4/5)kh).

### Exactly four maximal tight sets

The four maximal sets cover V, so every vertex has nonzero membership mask. Use D,E,J as above, and additionally (L_3=\{v:r(v)\ge3\}), (R=\{v:r(v)=4\}). The D,E,J sets are admissible; R is contained in every S_i. Also
[
2|L_3|\le\sum_i|S_i|-n\le4q-n< n,
]
so L3 is admissible. For membership counts (r=1,2,3,4), the edgewise metric
[
5\sum c(D)+2\sum c(E)+c(L_3)+2c(R)+6\sum c(J)
\le20\sum_{i=1}^4c(S_i)
]
is verified by the monotone path through nonempty masks. Its per-step weighted changes for (r=1\to2,2\to3,3\to4) are respectively ((10,10,0,0,0)), ((5,8,1,0,6)), and ((0,0,0,2,18)), each summing to 20. The zero mask must be excluded here; the four sets cover V.

The left cardinality coefficient (5d(r)+2e(r)) is (21,21,24,24); the right mass coefficient (20r-1_{r\ge3}-2\,1_{r=4}-6j(r)) is (20,40,53,53). Expansion on D,E and feasibility on L3,R,J yield (21nh\le53M), hence (M\ge(21n/53)h\ge(42/53)kh). If there are exactly three maximal sets, they cover V and the separately accepted three-cover theorem gives 4/5. If there are at least five, the five-set argument gives 4/5. The only remaining case for a possible violation of 4/5 is exactly four maximal tight sets.

The formal file checks all 225 ordered nonempty four-bit mask pairs, all 1024 ordered five-bit mask pairs (including zero), every size/mass coefficient inequality, and the scalar combination lemmas. The analytic passage from weighted graph edges to the mask metrics and from real feasible vectors to maximal-tight-set covers is correctly supplied in the proof text. I found no missing admissibility or parity case. The result is not a full 4/5 theorem and does not prove that the exactly-four case contains a counterexample; it sharply isolates the remaining obstruction.

**Updated quantitative synthesis:** the independently reviewed author-level interval is now
[
\boxed{\frac{42}{53}\le \text{optimal universal factor}\le\frac45},
\qquad \frac45-\frac{42}{53}=\frac2{265}.
]
No original-problem count changes. The next high-value investigation is the exactly-four-maximal-tight-set case; a proof of 4/5 there would close the global factor at the known asymptotically sharp endpoint.
