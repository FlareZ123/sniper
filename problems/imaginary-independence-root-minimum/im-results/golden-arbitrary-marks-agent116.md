# Arbitrary mark graphs: high common-core exclusion at order 23

Agent 116, 2026-12-15, issue #5366. Author-level partial theorem, independent review and external novelty pending.

**Theorem.** Let H have 23 vertices, with disjoint cliques Q,K of sizes q and 12 and arbitrary remaining mark graph Z of order 11-q. Assume omega(H)=12, omega(H-K)<=q, and omega(H-M)<=8 for every maximum clique M. Let B be the number of K vertices adjacent to every vertex of Z. If x^4+3x^2+1 divides C_H, then q=7 implies B<=8, and q=8 implies B<=10. With q=8,B=10, only six integral whole-Q state branches in five canonical outer shapes survive this relaxation; these are not graph witnesses. The prior [clique-mark theorem](golden-highcore-agent116.md) additionally gives B<=6 at q=7 and B<=8 at q=8 when Z is a clique.

## Extension of the exact rectangle proof

Let C=12-B and D=11-q. The B common vertices form a clique joined to the whole residual outer graph on C core vertices and D marks. Since Z is nonempty, B<=11. Enumerate all graphs on D labeled vertices by their symmetric closed adjacency masks, retaining the lexicographically least under vertex permutations (11 representatives for D=4 and four for D=3). Each of the C core vertices has a proper mark neighborhood by definition of B. Sort its row masks and take the least tuple under the automorphism group of the fixed mark graph. This enumerates every outer graph up to relabeling, and only retain shapes with outer clique number C. Any other shape contradicts omega(H)=12.

For a fixed outer vertex subset W, the bivariate clique signature p_uv counts cliques with u residual-core and v mark vertices. Count it by summing binom(common core neighbors,u) over v-subsets of the marks that are cliques. This is the only change needed in the moment identities of the previous highcore proof. For every Q subset S of size a, its common outer neighbors W have signature p, clique number omega and color counts c,d. Its common B count is b. The necessary state restrictions are a+b+omega<=12 and a+omega(H[W intersect Z])<=q. Also for every outer C-clique J, B union J is a maximum clique, hence a+omega(H[W minus J])<=8. Taking maxima over indistinguishable states preserves necessity. The mark clique number in W is max(v:p_0v>0); do not use d unless Z is complete.

For every clique type t=(i,j,k) in B,C,Z, the exact number of cliques contained in a state is m_t=binom(b,i)p_jk. The Y transpose variable counts such cliques with a specified common Q degree. Its degree cap q-k remains valid because the k selected marks form a clique, even for nonclique Z. The all-maximum-clique exterior caps and the rank-12 cap remain valid. Complete rectangle moments, shape compatibility, both nested tail families and the four residue equalities are exactly as in the earlier proof. The Y-tail inequality counts deletion of one vertex in its designated color and at most N_i-t_i extensions, whether or not the color itself is a clique. In particular no nonclique mark subset is counted as a clique.

The support-certificate arithmetic is unchanged. For exact integer multipliers of equality and nonpositive inequality rows, substitute each Y-group population from its a=0 transpose equation. Each X group has population binom(q,a). A strictly positive integer lower-minus-upper margin is a contradiction. Integer full-Q variables sum to one; setting one to one exhaustively branches on the actual full-Q state.

## Exact coverage

At q=7:
- B=11: 1 canonical shape;
- B=10: 78 canonical shapes;
- B=9: 1,142 canonical shapes.
All 1,221 shapes are covered by 139 exact positive certificates, with minimum local integer margin 3,364. The recorded group splits, the canonical enumeration and disjoint exhaustive coverage are checked in the source.

At q=8,B=11 the unique shape is excluded. At B=10 there are 19 canonical shapes. Fifty-two certificates including B=11 exclude all B=10 shape/state branches except the following six (mark graph is represented by its closed adjacency masks, row mask tuple describes C-Z; state index is the source's sorted whole-Q state):
- independent marks (1,2,4): (0,0) states 0 and 5, (0,1) state 0, (0,3) state 0;
- one-edge marks (1,6,6): (0,0) state 0, (0,2) state 0.
Minimum local positive margin for the 52 certificates is 10,069. In particular all B=10 cases with mark graph a path of length two are excluded. The code checks that the listed six branches are exactly the complement of the certified cases. They are necessary-profile survivors only.

Reproduction from the problem directory:
    python -m pip install numpy==2.3.5 scipy==1.17.0
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python sims/golden-arbitrary-marks-agent116.py /tmp/marks.json --generate
    python sims/golden-arbitrary-marks-agent116.py /tmp/marks.json

The push-only CI matrix generates and replays all eight shards. The second command uses only the Python standard library and integer arithmetic. Local generation and exact checks completed for all 191 certificates; solver variation may change the directions but cannot change the strictly positive acceptance requirement. No complete r=12 branch or original problem is claimed. The candidate minimum interval remains 23–27.
