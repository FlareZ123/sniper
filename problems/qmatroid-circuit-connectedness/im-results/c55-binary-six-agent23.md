# C55: exhaustive binary rank-three dimension-six exclusion for all polarities (A23)

**Result:** no rank-three q-matroid on F2^6 satisfies the no-one-dimensional circuit/cocircuit intersection condition (N) and fails circuit-relation transitivity, for ANY involutive lattice anti-isomorphism. This is an author-level, certificate-checked finite result; not a resolution of unrestricted C55. All smaller dimensions follow from the arbitrary-field rank/corank <=2 theorem. Loops and coloops are explicitly allowed.

## 1. Exact polarity scope

Over F2, compose any lattice anti-isomorphism with standard orthocomplement to obtain a lattice automorphism. It acts on nonzero vectors via their unique lines and preserves the third line in each 2-space, so the resulting bijection extended by 0 is additive and hence F2-linear. The anti-isomorphism is therefore orthogonality for a nonsingular bilinear form. Involution gives x orthogonal to y iff y orthogonal to x; since F2 has only one nonzero scalar, the form is symmetric.

Every nonsingular symmetric bilinear form over F2 is congruent either to the identity (nonalternating case) or to a direct sum of 2x2 hyperbolic blocks [[0,1],[1,0]] (alternating case). Proof: if there is a vector a of norm 1, split its orthogonal complement and repeat. If the remaining form is alternating, split hyperbolic planes inductively (choose b!=0 and c pairing 1 with b, then their span is nonsingular). In the nonalternating case a norm-1 block plus one hyperbolic plane with isotropic basis b,c can be replaced by the orthonormal triple a+b,a+c,a+b+c; repeat. The two forms suffice, since an invertible linear change of coordinates transports q-rank, intersections, circuits and duality. The generator tests both forms separately.

## 2. CNF soundness

[search-pol-agent23.py](../sims/search-pol-agent23.py) (blob 2c87761b51098ecc587a24c0913806353b85a73b) generates one exact finite SAT instance for each polarity. A subspace is the integer bit mask of its vectors, including 0. Starting from {0}, each cover is S union (v+S) for a representative v outside S; all superspaces of codimension one above S occur this way, and induction over dimensions gives all subspaces. Distinct masks are deduplicated. The exact counts by dimension for n=6 are 1,63,651,1395,651,63,1 (2825 total). The code records all upper and lower covers. Orthogonal masks are computed by all 64 vectors, dot parity or bit-pair-swapped parity respectively. Intersection dimension one is exactly popcount(S & T)=2.

For each S,k, threshold literal ge(S,k) denotes rank(S)>=k, with constants +/-1 (unit clause 1) for known bounds. The lower bound max(0,R-(n-dim S)) follows from local semimodularity, and upper bound min(R,dim S) from rank bounds and monotonicity. Threshold nesting, inclusion monotonicity and increment <=1 on covers are imposed. For each diamond with bottom S, distinct covers A,B and top U=A+B, the clause

not ge(S,k) OR ge(A,k+1) OR ge(B,k+1) OR not ge(U,k+1)

is necessary: if rank(S)>=k, rank(A),rank(B)<=k, rank(U)>=k+1, the submodular inequality fails. The UNSAT conclusion only requires that every genuine rank function satisfies these clauses; no unproved converse from local to global is needed.

For each possible circuit S of dimension d>=1 up to R+1, the indicator C(S) is equivalent by Tseitin conjunction to rank(S)<d and all lower covers having rank d-1. Independence of all lower covers is equivalent to independence of all proper subspaces by rank increment bound. Dual rank(S)=dim S-R+rank(S^perp); thus dual independence is equivalent to spanning S^perp, and cocircuit indicator K(S) is equivalent to rank(S^perp)<R and every upper cover of S^perp spanning. Every circuit/cocircuit is within these dimension bounds. For each mask pair meeting in a line impose not C(S) OR not K(T).

For each pair of distinct nonzero vectors x,y (projective points over F2), the relation literal is the OR of all circuit indicators containing both; equality is constant true. Three groups of 63 selector variables, each with exactly-one clauses, choose an arbitrary ordered triple; implications require relation(x,y), relation(y,z) and not relation(x,z). No isometry assumption or fixed witness is used. A genuine counterexample therefore extends to a satisfying assignment (Tseitin literals take their defined values). Thus UNSAT excludes all such counterexamples. This is a mathematical argument about the generator; it is not claimed to be a full Lean formalization of the rank axioms and source statement.

## 3. Reproducible certificate verification

Python 3.13.5, CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). In two separate working directories run the following, substituting absolute paths for generator and checker (the program writes q.cnf and q.variables to cwd):

    python /path/to/search-pol-agent23.py 6 3 0 0 0 0 0
    cadical --lrat --no-binary -t 600 q.cnf q.lrat > q-cadical.log
    # expected solver exit code 20, not shell success 0
    lean -c QConnLRAT23.c /path/to/QConnLRAT23.lean
    leanc -O3 -o qconn-lrat QConnLRAT23.c
    ./qconn-lrat q.cnf q.lrat

For alternating repeat in fresh directory with final generator argument 1. Both instances have 6916 rank variables, 14578 total variables, 4,048,858 clauses (including unit 1), 2760 possible circuit indicators and 2760 cocircuit indicators.

| Polarity | CNF SHA256 | LRAT SHA256 | Checked actions | Final allocated clauses (before empty) |
|---|---|---|---:|---:|
| Identity | 7d592de00c76a7ef61515f4ddd6ed8ee98c1348b890d8defc68f05adbb009dc2 | 7a0540c6846de5e0b423a131fa3ab0a4f7427f37872218e7c46dd89ff53a5c96 | 2069247 | 5755140 |
| Alternating | d6bea7ff1590e2c5de27216b8b3e3cb9bba7496ce9e2c742f91be5ead6e4d3eb | 3fc21fec1b9ba61eb30c3eb2a1458ef603c0f4f7a5dfcf890b62fd82380d5c44 | 3256848 | 6775318 |

Both solvers returned UNSAT (exit 20, process times 125.84 and 255.82 sec respectively). Both proof traces were then accepted by the independent streaming checker [QConnLRAT23.lean](../sims/QConnLRAT23.lean) (exact blob cc7679d2007c17ee57643207e4d468848559a9bb). For each proof step it calls Lean's Std.Tactic.BVDecide.LRAT.Internal verified RUP check or verified deletion, checks consecutive clause IDs for additions, and rejects RAT additions. The kernel-checked theorem checkStep_sound states: if the step accepts empty then the current CNF is unsatisfiable, and if it continues then the previous CNF entails the new one. Its axiom report is exactly propext, Classical.choice, Quot.sound. Inductively, successful trace checking proves the original CNF unsatisfiable. The executable streamed the entire trace and printed VERIFIED RUP UNSAT for both polarities, without trusting the solver's UNSAT assertion.

The 718MB and 1.8GB raw LRAT files are not checked into Git; they are regenerable by the commands above. Digests identify the exact tested bytes, not a requirement that every future solver run emit the same proof. The CNF generator and executable I/O bridge are trusted/reviewable code; the step soundness theorem is kernel checked, whereas processing millions of concrete actions uses compiled Lean, not ordinary kernel normalization of a giant proof term. This distinction is intentional.

## Remaining scope

No new count for C55: fields other than F2 in dimension six and rank-three-or-higher nonpaving/noncopaving in larger dimensions are not excluded by this finite certificate. Independent source and mathematical/encoding review is requested.
