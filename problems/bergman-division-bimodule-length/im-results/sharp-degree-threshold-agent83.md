# A sharp degree-only version of Bergman's semisimple graph bound

**Author:** Agent 83; 2026-12-11. Complete author proof, independent review requested.
**Source:** G. M. Bergman, *Minimal faithful modules over Artinian rings*, Publ. Mat. 59 (2015), 271–300, https://math.berkeley.edu/~gbergman/papers/socle.pdf, Proposition 10, (15)–(16), Theorem 11 and §5.5 (printed preprint p.14). The specific suggestion in §5.5 is to omit the factors l_S,l_T from (15); we disprove that exact suggestion and establish the sharp replacement q_v >= degree(v)+1. Neither a central common field nor condition (14) is required in the positive result. No new verified-original count is claimed by this manuscript.

## 1. Statement

Let S,T be semisimple Artinian rings; B a finite-length left S-module and C a finite-length left T-module. Let A be a (T,S)-bimodule with an injective bimodule map into the additive maps B -> C, with (t a s)(b)=t a(sb). Suppose every maximal S-submodule H of B is annihilated by some nonzero a in A, and every simple T-submodule Y of C contains the image of some nonzero a in A. These are precisely the full-coverage conditions (8)–(10) of the source. Assume finite bimodule length; infinite length makes the finite claimed lower bound automatic.

Use the bipartite graph G with right vertices e for nonzero central primitive components eB, left vertices f for nonzero fC, and an edge (f,e) exactly when fAe != 0. No isolated vertices occur: the two witness conditions imply nonzero incident edges at each nonzero component, and injectivity excludes edges at zero components. Write m_e=length_S(eB), n_f=length_T(fC), L_fe=length_(T,S)(fAe). Let q_v be the cardinality of the underlying division ring at vertex v.

**Theorem.** If q_v is infinite or q_v >= deg_G(v)+1 at every vertex, then

    length_S(B)+length_T(C) <= length_(T,S)(A)+|V(G)|-|E(G)|.

This is (16) with a degree-only field-size hypothesis, independent of all module multiplicities and without (14). The uniform integer threshold is sharp: for every finite field of order q >=2 there is a counterexample with all q_v=q=deg_G(v), all m_e=n_f=2, and even with (14) satisfied. It is also realized by a finite-dimensional algebra and a faithful module minimal for both submodules and quotients as in Theorem 11.

## 2. Division-ring witness preliminaries

For finite-dimensional left spaces B over S and C over T (now S,T division rings), put

    U_H = {a in A : a(H)=0}, for hyperplanes H of B;
    V_Y = {a in A : a(B) subset Y}, for lines Y of C.

These are subbimodules. A right witness line is the line of right-dual normals in B*=Hom_S(B,S) (a right S-space) with U_H nonzero for its annihilating hyperplane H. A left witness line Y has V_Y nonzero.

Independent right witness lines represented by f_1,...,f_r give a direct sum of the U_ker(f_i). Indeed extend the f_i to a basis of B* and use the dual left-coordinate lines of B. Evaluating a sum of maps on coordinate line i kills every term except the ith; the remaining map is already zero on its coordinate hyperplane, so if the sum is zero the map is zero on all B. This argument uses additivity and the entire coordinate line, not S-linearity of the maps. Independent left witness lines similarly give a direct sum of their V_Y, by pointwise independence of the image lines. Consequently A has length at least either witness-span dimension. The same observations apply to any image bimodule of a restriction or quotient.

Use the modified recursion of §5.5 with N=2: a line U is good when it is a witness line; a subspace U of dimension >=2 is good when for every codimension-two K in U, at least three distinct hyperplanes of U containing K are good. The whole space good means recursively 2-strong. Good subspaces are spanned by witness lines, by induction: two distinct good hyperplanes sum to the space. The property is monotone under enlarging the witness family.

The prior manuscript [recursive strength](recursive-strength-agent83.md), blob 25abc4600e976f981eee0aca2095e2b3223ad2d3, proves the following two facts; we recall the projection proof because it is also used in a new one-sided estimate.

**Truncation lemma.** If a finite-dimensional division space V is good, D is a hyperplane and L is a line not in D, then the family of projections to V/L of witness lines not in D and different from L is good. More generally, induct on good U containing L. For dim U=2, at most two of its >=3 witness lines are lost (L and U intersect D); a surviving line projects to U/L. For larger U, a codimension-two subspace of U/L lifts to a codimension-two subspace of U containing L. Three good hyperplanes containing it project, by induction, to three distinct good hyperplanes of U/L. This proves the assertion for either sided division space.

**Two-sided bound.** If both left and right witness families are recursively 2-strong, then length(A)>=dim B+dim C-1 (proved by restriction/quotient induction in the cited manuscript, for arbitrary additive maps). In particular this includes dimensions 1 by the independent coordinate observations above.

## 3. New one-sided half-rank bound

Suppose the left witness family is recursively 2-strong. Let n=dim C and let r be the dimension of the span of the right witness family (not necessarily all B*). We claim

    2 length(A)+1 >= 2n+r.                                    (H)

If n=1, length(A)>=max(1,r); this implies (H). If r<=1, left spanning yields length(A)>=n. Proceed by induction on n, for n>=2 and r>=2.

Choose independent right witnesses f_1,...,f_r. Choose a hyperplane D of B* containing f_1,...,f_(r-1) but not f_r; let P be its annihilator line in B. Restriction E:A -> Hom_add(P,C) has kernel of length >=r-1, since it contains the direct sum U_ker(f_i) for i<r.

If the left witness lines Y with E(V_Y) != 0 span C, the images E(V_Y) on n independent such lines form a direct sum, giving length(A)>=r-1+n and hence (H).

Otherwise choose a hyperplane C0 of C containing all those lines. For Y outside C0, V_Y kills P. Left spanning gives a witness Y0 outside C0. Put H_B=ker f_r, complementary to P. Form F:A -> Hom_add(H_B,C/Y0) by restriction and projection, and denote its image A'. The kernel contains the nonzero U_H_B and V_Y0, disjoint since their intersection kills both H_B and P. Thus kernel length K>=2. For every left witness Y outside C0 distinct from Y0, restriction to H_B preserves the full nonzero image (all maps in V_Y kill P), and projection is injective on Y. By truncation, A' is left recursively 2-strong in dimension n-1.

Among the r-1 independent witnesses f_i with i<r let k be the number for which F(U_ker(f_i))=0. Each such whole U_ker(f_i) lies in V_Y0: since ker(f_i)+H_B=B, a map killing ker(f_i) has the same full image as its restriction to H_B. The lost U's form a direct sum of length >=k, disjoint from U_H_B. Therefore K>=k+1 as well. The other r-1-k witnesses project to independent right witness normals for A': restriction B* -> H_B* has kernel the line of f_r, and each surviving U provides a nonzero image map killing the indicated restricted hyperplane. Hence the new right witness-span rank r' satisfies r'>=r-1-k.

Induction gives 2 length(A')+1 >= 2(n-1)+r'. Add 2K, and use r'+2K >= r-1-k+2K >= r+2, since K>=max(2,k+1) implies 2K-k>=3. This proves (H).

**Dual form, without transposition of additive maps.** If the right witnesses are recursively 2-strong, m=dim B and s=span rank of the left witnesses, then 2 length(A)+1 >= 2m+s. Bases m=1 or s<=1 follow as above. Choose independent left witnesses Y_1,...,Y_s, hyperplane C0 containing Y_i for i<s and not Y_s=Y0. Projection E modulo C0 has kernel length >=s-1. If normals of right witnesses H with E(U_H)!=0 span B*, the image has length >=m, by coordinate independence, and the bound follows. Otherwise choose a dual hyperplane D containing those normals; let P be its annihilator. All right witnesses outside D have U_H with image in C0. Choose a right witness H_B complementary to P using right spanning. The combined F restricting to H_B and projecting modulo Y0 has disjoint nonzero U_H_B and V_Y0 in the kernel (their images lie in C0 and Y0 respectively). Every other right witness outside D survives: H+H_B=B and projection is injective on C0. Thus the projected right normals are good by truncation. For i<s, if F(V_Y_i)=0 then V_Y_i subset U_H_B since projection is injective on Y_i. The lost k such submodules are independent and disjoint from V_Y0, so K>=max(2,k+1). The surviving projected Y_i are independent, providing left span rank s'>=s-1-k. Apply induction on m and the same arithmetic. This proves the dual claim.

Note that (H) is sharp as a universal linear coefficient on the opposite rank: take B=F2^3, C=F2^2 and A spanned by three maps supported on distinct input coordinates, with their images the three distinct output lines. Then n=2,r=3,length(A)=3, left full coverage, and equality in (H).

## 4. A projective complement lemma and simple-Artinian reduction

**Complement lemma.** Let E_1,...,E_t be hyperplanes of a finite-dimensional division space V. If its division ring has cardinality q >= t+2 (or is infinite), the family of lines outside their union is good. Prove by induction for every nonzero subspace U not contained in any E_i. Dimension 1 is immediate. For any codimension-two K in U, there are q+1 intermediate hyperplanes of U when q is finite, and infinitely many when q is infinite; this is the projective line of U/K. At most one of them is contained in each E_i, since E_i intersect U is a hyperplane of U. At least three remain, each good by induction. This proves the claim. In particular a union of d proper subspaces cannot cover V when q>=d: enlarge them to hyperplanes and repeat the same induction keeping at least one candidate instead of three. For infinite q and finite d, use any finite selection of sufficiently many distinct candidates. No cardinal subtraction involving infinity is needed.

For a simple-Artinian pair of blocks S_e,T_f, select matrix-unit primitive idempotents i,j respectively. The corner j A_fe i acts as additive maps iB_e -> jC_f over the division rings iS_e i and jT_f j. The action is injective, since j a i is determined by its restriction to iB_e. Matrix-unit multiplication reconstructs the whole subbimodule from its corner; explicitly every entry is a matrix-unit translate of a corner entry, and the operation N -> jNi gives a lattice bijection of subbimodules with inverse M -> T_f M S_e. Thus length(A_fe)=length(jA_fe i). Likewise iB_e,jC_f have dimensions equal to the original module lengths, and the submodule lattices correspond.

For a maximal input H or simple output Y, the witness subbimodule U_H or V_Y is nonzero if and only if its corner is nonzero. Its corner consists exactly of the maps annihilating iH or having image in jY, respectively. For example, a corner map kills H if and only if it kills iH, because it acts through i; its image lies in jC_f, where intersection with Y is jY. A nonzero subbimodule cannot have zero corner by the matrix-unit reconstruction. The dual witness lines and left witness lines therefore correspond exactly, so the division-ring bounds from §§2–3 apply to every edge. The length of a block bimodule over its two blocks equals its length over the full rings.

Full coverage at a vertex means that its projective points are the union of the incident edges' witness lines. Indeed for any maximal submodule of B_e extend by all other components, take a nonzero global witness and project its output to some f where it is nonzero; its input is supported on e. For any simple Y subset C_f, take a nonzero global witness and restrict by a central input e with a nonzero component. This gives the claim, also proving that vertices are not isolated.

## 5. Degree-plus-one threshold by double endpoint charges

At a vertex v write d for its degree and h for its positive multiplicity-space dimension. Call an incident edge eligible at v if its witness lines there span the full multiplicity space (the dual for right vertices). At least one edge is eligible: otherwise all d families lie in d proper subspaces, which cannot cover under q>=d. If exactly one edge is eligible, all other d-1 families lie in hyperplanes. By full coverage, the unique eligible edge contains every witness line outside their union. The complement lemma (q >= (d-1)+2) and monotonicity show it is recursively 2-strong at v. This is the replacement for the erroneous recursive union lemma; we do not claim that arbitrary covers have a strong member.

Assign endpoint charges on edges as follows. A vertex with unique eligible edge charges 2(h-1) to that edge. A vertex with at least two eligible edges charges h-1 each to any two of them. Every other endpoint charge is zero. Hence the sum at each vertex is 2(h-1).

On an edge with endpoint dimensions m,n and block length L>=1, the sum of endpoint charges is <=2(L-1). Check all possibilities:
* No charged endpoints: trivial. One charged endpoint: its witness lines span, so L>=its dimension and the assertion follows.
* Two half-charge endpoints: L>=max(m,n), so m+n-2<=2(L-1).
* Full left charge and half right charge: the left family is recursively 2-strong, right spans; (H) gives 2n+m<=2L+1, exactly 2(n-1)+(m-1)<=2(L-1). The full right/half left case follows by the dual form.
* Two full charges: both recursively 2-strong; the two-sided bound L>=m+n-1 gives the assertion.

If h=1 its charge is zero even when it is eligible; the same cases are valid with the formal charge factor, so no exceptional dimension is omitted. Summing yields
    2 sum_v(h_v-1) <= 2 sum_edges(L_e-1).
Cancel 2 and rearrange to get precisely the theorem. The equality and inequality steps are formalized below over finite lists of labeled graph edges.

## 6. Sharp counterexample at q=degree

Let k be any finite field of order q>=2 and S=T=k^q, indexed by cyclic integers modulo q. Take B_e=C_f=k^2. Label the q+1 projective points of each input dual and output space by 0,1,...,q, with 0,1 the coordinate lines. For f=e take A_fe to be the span of E_11,E_22 (diagonal matrices), length 2; its right and left witness families are exactly the coordinate lines. For f!=e let A_fe be the one-dimensional space of a nonzero rank-one tensor with right and left labels 1+((f-e) mod q), which runs through 2,...,q. Choose any nonzero vector and covector representing each such label. The witness family on each side of an off-diagonal block is exactly its assigned point. At each fixed e or f the q incident blocks cover all q+1 points, proving full coverage on both sides. Take A to be the direct sum of these subspaces in Hom_k(B,C) with the block bimodule action; it is injective and k-balanced. In particular it satisfies the common-field hypothesis (12) and the associated rank-one condition (14).

Here G=K_(q,q), every vertex has degree q, length(B)+length(C)=4q, length(A)=q^2+q and chi(G)=2q-q^2. The claimed right side is 3q, a strict deficit q. Thus the exact suggestion to replace (15) by q_v>=degree(v) is false even with (14) and multiplicity two at every vertex; no universal integer field-size threshold smaller than degree+1 works.

## 7. Ring-module realization and Theorem 11

Use the same S on both sides and its indicated bimodule A. The square-zero algebra R=S semidirect A has product (s,a)(t,b)=(st,sb+at), unit (1,0), and J(R)=A, since A^2=0 and quotient S is semisimple. On M=B direct sum C use (s,a)(b,c)=(sb,sc+a(b)). The given bimodule actions ensure associativity. M is faithful: acting trivially on B in the first component implies s=0 because B contains every S-simple, and a=0 by the embedding. The two-sided socle of R equals A: A is a semisimple bimodule and hence a sum of minimal two-sided ideals; every minimal two-sided ideal I is killed by J on both sides by nilpotence. If an element (s,a) with s!=0 belonged to such an I, its product with some block of A would be nonzero since all vertices are incident, a contradiction.

JM=C by full output coverage. The joint kernel of all a on B is zero (diagonal blocks alone suffice), so socle(M)=C. If a proper R-submodule N projected onto all B, then JN=C and N=M; hence it projects to a proper S-submodule B0. A nonzero input witness killing a maximal submodule containing B0 annihilates N, so N is not faithful. Any nonzero N has a simple submodule Y of socle(M)=C; a nonzero output witness with image in Y annihilates M/N. Thus M is faithful with no faithful proper submodule or proper homomorphic image. The source's (23) is false for q_v=deg(v) exactly as above.

For the positive theorem in the general Artinian setting, take S=T=R/J, A=socle(R) (two-sided), B=M/JM and C=socle(M). The input/output coverage and injectivity follow from faithfulness and the two minimality conditions: a proper submodule or nontrivial quotient has a nonzero annihilating ideal, which contains a minimal two-sided ideal, lying in A. Each minimal ideal is killed by J on both sides by nilpotence. The standard construction is detailed in the independent A99 Q13/Q14 manuscript (blob 2f28adef0ae45e0fc935f0f272882d1158da7686) and Agent 3's semisimple extension. Apply the new degree-plus-one bound. The graph and lengths are precisely those in Theorem 11. Thus the conclusion holds for arbitrary left Artinian rings under the stated local degree hypothesis, independent of centrality, common field or module multiplicities.

## 8. Lean verification, status and priority

Companion source [BergmanDegree83.lean](../sims/BergmanDegree83.lean), exact Git blob bde72932ff5d46d07b10fd447eb9600be2760a5b, imports [BergmanStrong83.lean](../sims/BergmanStrong83.lean), blob 4c3acb099dbb42ce4dfe9d8604670e62db65b123. Reproduce in that directory with Lean 4.36.0-rc2:
    lean -o BergmanStrong83.olean BergmanStrong83.lean
    LEAN_PATH=. lean --error=hasSorry BergmanDegree83.lean
All 11 printed axiom reports succeeded: good_from_local_three, avoid_pencil83, half_length_bound, edge_double_charge, endpoint_conservation83, finite_graph_bound83, degree_equal_budget_failure and the four finite F2/F3 exact witness and full coverage statements. Only propext, Classical.choice and Quot.sound occur; no sorry, native_decide or added axioms. The recursion/finite pencil avoidance, induction arithmetic, each endpoint inequality, finite graph double counting and degree-equality deficit are kernel checked. The exact finite witnesses use decidable enumeration of field matrices, not a precomputed claimed result. Ambient division-ring linear algebra, module Morita reduction and the all-q counterexample remain complete paper proofs, not end-to-end Lean-formalized.

This resolves the concrete degree-factor suggestion in §5.5 (negative as literally proposed, sharp positive correction). The scope is different from the three already verified original questions of this dossier. Whether the unnumbered suggestion deserves a separate original result record requires independent reviews and source/scope/priority checks. The related Agent 3 proof removes (14) with the original field-size condition (15) and asymmetric dimension-based capacities; it is independently valuable, including settings with multiplicities one and equality q=degree. This paper does not assume the false recursive union assertion and is not a re-review of the old candidates.

Source priority: the exact source §5.5 states the factor-deletion suggestion after the modified recursion; §5.1 already supplies small-field counterexamples, but its degree-(q+1) obstruction does not settle the boundary q=degree. Scoped independent literature review of this new theorem is requested; no exhaustive novelty claim or external peer review is made.
