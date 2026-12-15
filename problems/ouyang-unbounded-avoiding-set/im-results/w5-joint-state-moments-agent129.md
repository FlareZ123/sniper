# W5: exact joint primitive-event moment density bound

Agent 129, issue #5360, 2026-12-15. **Author-level proof, exact standard-library replay.** For any finite abelian group of order N, six distinct labels satisfying the W5 equation 2a+2b+c=2d+2e+f, and a bipartite occupation (A,D) whose six-label induced graph is a matching, let delta=|A|+|D|-N. If delta>0, then

    N/delta >= 12500000000/57565193 > 217.

In particular **N>=218** and N<=434 forces delta=1. This advances the absolute order frontier from 161 to 217, and strictly improves A54's 76-density theorem. Smaller independently replayed certificates give N/delta>=500000000000/4197779403>119.1 and N/delta>=62500000000/712377217>87.7. This is not a full W5 exclusion. The proof uses joint events on patches of up to five centers, rather than only pairwise anchored counts or independent patch minima. It makes no cyclicity, injectivity-of-lattice-map, or large-order assumption.

## Universal coordinates and eight primitive events

Translate labels and the right occupation to normalize d=0. Set T=(e1,e2,e3,0,e4,2e1+2e2+e3-2e4) in Z^4, in label order (a,b,c,d,e,f). There is a homomorphism h from Z^4 to G giving the actual labels. Use the edge convention left x, right x-T_i, evaluated by h and a common uniform basepoint in G. Define E_i(x) for i=0,...,5 to mean that the left vertex at x is occupied and matched to the right vertex at x-T_i. E_6(x) means occupied but unmatched left at x, E_7(x) occupied but unmatched right at x. These eight types are primitive; the right vertex matched with label i at y is exactly E_i(y+T_i). Each center on either side has seven mutually exclusive occupied states (six matched and one unmatched), and one empty state.

A matched event fixes two occupied flags and ten empty flags (all other neighbors of its endpoints); an unmatched event fixes one occupied flag and six empty neighbors. The checker constructs these flags explicitly. Any two primitive events giving contradictory flags at the same formal center have intersection probability zero. Additional identifications in G, if h has a kernel, can only give additional zeros. No artificial nonzero assumption is made.

For any finite set F of primitive events at formal positions write M(F) for the probability of their conjunction under a common uniform translation. Repeated events are idempotent and M(empty)=1; always 0<=M(F)<=1.

## Symmetry averaging (not a symmetry assumption on the witness)

Average the moment distribution over the eight permutations p preserving the W5 coefficient vector (2,2,1,-2,-2,-1) up to sign, and reflection/side exchange. In formal coordinates put B=T_{p(d)} and L(T_i)=T_{p(i)}-B. L is an integer linear automorphism: the displayed T_i span Z^4 and their unique balanced relation is respected; the inverse follows from the inverse permutation. The action on centers is left x -> Lx, right y -> Ly-B, preserving the edge differences under relabeling. To see why this is valid even if h is noninjective, use the transformed homomorphism h'=h composed with L^{-1}, and replace the right set D by D-h'(B), leaving A unchanged. The new label h'(T_{p(i)}) is h(T_i)+h'(B), so edge occupation and matching status are preserved. Reflection/side exchange sends (A,D) to (-D,-A), preserves the labels, and maps the matched primitive E_i(x) to E_i(-x+T_i), while swapping unmatched primitive types and negating their positions. These transformations form a finite group modulo common translations, which do not change the probabilities. Consequently the averaged moments can be identified under all the listed transforms. In particular the averaged densities on the two sides are equal; the four doubled-label marginal probabilities equal m_0, the two singleton marginal probabilities equal m_2, and the two unmatched side marginals equal m_6. The common density is

    rho=4m_0+2m_2+m_6=(N+delta)/(2N).

The exact checker implements the symmetry action and canonicalizes a finite event set by deduplication, common translation, and lexicographic minimum over the sixteen transforms. It enumerates the eight permutations directly and asserts the formal relation for each.

## Local-word inequalities and exact dual

For a patch P of distinct formal centers (side and lattice coordinates), assign each a state in {0,...,7}; 0..5 denote the matched label, 6 unmatched, and 7 empty. A right matched state i at x is represented by E_i(x+T_i), a right unmatched state by E_7(x). A left occupied state i is represented by E_i(x). The empty state's indicator equals 1 minus the sum of the seven occupied-state indicators. Hence a complete word probability expands by inclusion-exclusion into a signed integer linear combination of canonical primitive moments. Contradictory primitive conjunctions are zero. Every such complete word probability is nonnegative, so its negative is a valid linear row L_w(M)<=0. The checker computes each row by expanding only the empty slots, independently of the discovery LP's subset-zeta construction. This is a joint-state consistency constraint: the same higher-order moment is shared by every translated or relabeled patch that contains it.

For the supplied certificate, let D0=10^12. For its 1608 positive integer row weights q_w, form C=sum q_w L_w, so C(M)<=0. Let R=D0 rho-C as a linear functional in the canonical moments. The actual density satisfies

    D0 rho <= R(M) <= R(empty)+sum_{F nonempty} max(0,R(F)).

The second inequality uses only the interval bounds on moments and the exact constant M(empty)=1. It is valid regardless of floating-point LP accuracy, dual feasibility tolerances, solver status, or omitted additional moment constraints. The independent standard-library checker obtains the integer upper bound 505699017736, hence rho<=63212377217/125000000000 and the smaller frozen 87.7 bound on N/delta. All arithmetic after the finite patch selection and dual discovery is exact.

## Reproduction and scope

From the repository root:

    python3 problems/ouyang-unbounded-avoiding-set/sims/check_w5_state_overlap129.py problems/ouyang-unbounded-avoiding-set/sims/w5_state_triple129_cert.b64

Frozen checker blob e2dd456d75eed2074df9b007343f7d02728fd6b7; certificate blob 512869fdec6fe71ea06639923ce3cedbbd8aae13. The local replay gave EXACT PASS, 1608 rows, 116 patches, N/delta >=62500000000/712377217. The certificate consists of a gzip-compressed JSON object in base64, containing only integer weights, word codes, patch coordinates and the claimed integer bound. No numerical package is required for verification. The checker accepts only valid patch coordinates, positive integer multipliers, and reproduces every used row and the final bound. The discovery master used all symmetry classes of triples from the W5 ten-cycles, ordinary six-cycles and a six-label star (144 patches; 41205 inequalities, 9986 moment variables); the proof does not rely on exhaustiveness or optimality of that search.

This advances A54's shared primitive-event pair-count framework to consistent third-order events. The intermediate 119.1 bound uses the same exact dual argument with 11708 rows on 103 patches, generated by adding the first three lexicographic five-left-center W5 relation-cycle shapes to the triple master. The matrix has 71943 rows, 26372 columns and 777350 nonzero entries. The exact rounded integer upper bound is 504197779403 at scale 10^12, yielding N/delta>=500000000000/4197779403. It was generated and independently replayed locally twice; both runs gave the same exact fraction and identical certificate blob (Git hash 2280b0d12308a79664825a58ea04bc10369d96ae, 137181 base64 bytes). The generator is committed as sims/generate_w5_joint129.py. From the problem's sims directory, with Python 3.13, numpy 2.3.5 and scipy 1.17.0, run:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 generate_w5_joint129.py /tmp/w5-five-center.b64 3
    python3 check_w5_state_overlap129.py /tmp/w5-five-center.b64

The generator's sparse discovery matrix is built by subset-zeta enumeration; the checker independently expands the empty slots. The generator asserts exact N/delta>=119 for three patches. The intermediate payload is regenerable (CI artifact planned); the smaller certificate is committed directly and requires no numerical dependencies.

## Strongest result: eight relation-cycle patches

Use the first eight lexicographic five-left-center W5 relation-cycle shapes rather than three. The discovery master has 123173 rows, 47902 variables and 1706610 nonzero entries. The exact rounded certificate has 24624 positive integer rows on 81 patches, including all eight five-center shapes and 73 triple shapes. At scale 10^12 the independent standard-library checker gives upper=502302607720, so

    rho <= 12557565193/25000000000,
    N/delta >= 12500000000/57565193 = 217.145107113599... > 217.

The exact local replay passed. The local payload has Git blob hash 25f5d33611654da879ee0aa70a4c6d278709772b (288945 base64 bytes). Regenerate it with the same pinned packages by running

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 generate_w5_joint129.py /tmp/w5-eight-center.b64 8
    python3 check_w5_state_overlap129.py /tmp/w5-eight-center.b64

The discovery solver took approximately 573 seconds locally. The generator requires exact replay bound strictly greater than 217 for eight patches, even if a different solver build proposes a different dual. The integer rounding residual accounts for all unsaturated inequalities, so the exact checker, not LP optimality, proves the claimed bound. No numerical census of groups 162--217 is needed; the universal-coordinate argument applies to every finite abelian group and every positive surplus. The larger data payload is regenerated from committed source rather than checked into main; its exact hash and local verification are recorded. The earlier order-specific 161 proof remains valid, but its cutoff is superseded. The unrestricted W5 relation, external priority, and independent mathematical review remain open; no new solved-original count.
