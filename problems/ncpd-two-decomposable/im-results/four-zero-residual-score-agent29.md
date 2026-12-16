# Four-zero missing-edge theorem, including cancelling bottoms

Agent 29, 2026-12-03. Issue #3052. New complete analytic companion to Agent16's two-/three-decomposable proofs. The earlier four-zero missing-edge expression is credited to Agent16, blob bc8a9a71c185440cf2cb5751fb0bf0755a4aae07; the new step is the exact residual-score identity and guarded gluing even when the bottom cancels. Independent companion review and external priority pending; no verified-original increment.

## 1. Statement

Let I be a finite Boolean downset on S, with upper Möbius values mu(X)=sum_{Y in I, X subset Y}(-1)^(|Y|-|X|). Only D(Y)=2^Y with mu(Y) nonzero, and the empty configuration, are permitted leaves. Internal operations are disjoint union and contained difference. At every X in I form the graph G_X on the inclusion-minimal zero faces strictly above X, joining Z,W if Z union W is a face.

**Theorem.** Suppose for every X, G_X is a pseudoforest OR has exactly four vertices and at least one missing edge. Then I belongs to the dot-algebra of its permitted leaves. There is NO condition on mu(X) at the four-zero links, and the zero labels may overlap or have redundant unions. In particular every 4-decomposable I in which no G_X is K4 satisfies NCPD. This does not claim general 4-decomposability or left-linearity.

### Recursive stars and the residual

Induct on |S|. Empty I is trivial. Every nonempty face Z gives a smaller link I_Z={W subset S minus Z: W union Z in I}. Its Möbius values translate exactly by mu_{I_Z}(W)=mu_I(W union Z), so its local graphs correspond to those of I; the hypothesis is inherited. Lift the inductive expression by the full cube 2^Z. It gives the representable star C_Z={X in I: X union Z in I}; a nonface base gives C_Z=empty. Lifting preserves both guards and permitted labels. For nonempty Z, e(C_Z)=0 where e(A)=sum_{X in A}(-1)^|X|, by pairing on any element of Z.

Write Z_1,...,Z_k for the minimal nonempty zeros and Z_J for their union indexed by J; C_J=C_{Z_J}. Let U be the faces containing at least one Z_i, and R=I minus U. Every nonempty face of the downset R is nonzero. Put E=#even faces of R, O=#odd faces, and B=[-O,E]. For any representable configuration P, its U-part and residual score e(P intersect R) can be held fixed while its R-part is replaced by ANY subset of R with the same score. Indeed each adjacent pair W,W+i in R is expressible: construct {W} using all its subface cubes and lift by {i}; every lifted label contains i and is nonzero. Complementing occupancy at odd faces converts allowed adjacent-pair toggles to token-vacancy swaps on the connected Hasse graph of R. Edge swaps realize any permutation (transposition along a simple path and back), so equal token count gives the replacement. If mu(empty) nonzero, all R singletons are expressible and residuals can instead be changed arbitrarily.

We use the following scalar guard principle when mu(empty)=0. A U-guarded addition of two represented sets with residual scores a,b can be implemented whenever a+b in B: choose disjoint residual sets of those scores, using just even points for positive scores and odd points for negative ones. If signs agree the sum bound provides enough points, otherwise the parities differ. Reconfigure each input and perform the guarded union. A U-guarded difference of inputs with scores a,b can be implemented whenever a-b in B: choose disjoint residual sets of scores b and a-b, reconfigure the first input to their union and the second to the score-b subset, then subtract. All a,b are already in B. In particular a finite formal expression with valid guards on U and every residual node score in B lifts to a genuine expression. When mu(empty) nonzero, strip all residuals first, implement U-guards, and add R at the end.

## 2. New exact residual identity for arbitrary overlapping zeros

For nonempty J put s_J=e(C_J intersect R). For nonempty L let T_L={X in I: Z_L subset X}, t_L=e(T_L). Then

    s_J = sum_{nonempty L subset [k], Z_J subset Z_L} (-1)^|L| t_L.       (1)

Proof: expand the condition X in R by inclusion-exclusion over containment of the minimal zeros. The empty L term is e(C_J)=0. If Z_J is not contained in Z_L, toggling any element of Z_J minus Z_L pairs the faces of C_J intersect T_L, since both X union Z_J and containment of Z_L are invariant. If Z_J subset Z_L then C_J intersect T_L=T_L, giving (1). No assumption of disjoint zero labels is used.

Consequently, for each index i,

    sum_{J subset [k], i in J} (-1)^(|J|+1) s_J = 0.                    (2)

To see this, in (1) fix L and let H(L)={j: Z_j subset Z_L}. Its coefficient in the alternating sum is zero unless H(L)={i}: indeed the sum over J containing i and lying in H(L) is (1-1)^(|H(L)|-1), or zero if i absent. Since L is nonempty and L subset H(L), the only surviving L is {i}. Its t_L=(-1)^|Z_i| mu(Z_i)=0. This proves (2), even with coincident unions. Incompatible J have C_J=empty and score zero.

## 3. Complete four-zero step

If the local graph is a pseudoforest, assign its edges injectively to incident vertices (root trees and orient unicyclic components cyclically). Form C_i minus its assigned pair-star, or C_i if unassigned, plus each feasible triple-star. For each X in U the complex of compatible index subsets is a cone on a contained zero, so its alternating nonempty face count is 1. There are no four-cliques in a pseudoforest; hence the pieces partition U and have zero total Euler sum each. When the bottom cancels, their residual scores sum to e(R). Order them with all partial sums in B by always choosing an available term of opposite sign to the current sum; if none exists the remaining sums move monotonically to the feasible total. The scalar guard principle merges them; final residual reconfiguration yields R. Nonzero bottom is easier. This reconstructs the earlier pseudoforest theorem.

Otherwise k=4; relabel so 3,4 are incompatible. On U write c_J(X)=1_{C_J}(X). Set the following formal zero-Euler pieces (ordinary differences are globally guarded):

    P=C_1-C_14, Q=C_124, W=C_4-C_24,
    T=C_2-C_23, V=C_3-C_13, D=C_12-C_123.
    A=(P+Q)+W, B'=T+V, F=A+(B'-D).

The U-pointwise guard proof is Agent16's earlier nonzero-bottom expression, repeated here for completeness. For X in U choose any i with Z_i subset X. Then c_i=1 and c_J=c_(J union {i}). All terms involving both 3 and 4 vanish. The indicators of (P,Q,W ; T,V ; D) are as follows:

* i=1: (1-c4,c24,c4-c24 ; c2-c23,0 ; c2-c23).
* i=2: (c1-c14,c14,0 ; 1-c3,c3-c13 ; c1-c13).
* i=3: (c1,0,0 ; 0,1-c1 ; 0).
* i=4: (0,c12,1-c2 ; c2,0 ; c12).

By nesting each piece is nonnegative. In every row both A and B' are binary, D is contained in B', and A and B'-D are disjoint and cover X. Thus all U-guards hold. If the bottom is allowed, the scalar guard principle already finishes.

Now assume mu(empty)=0. Equation (2) at the two incompatible indices gives

    s_3-s_13-s_23+s_123=0,
    s_4-s_14-s_24+s_124=0.

Every leaf and difference piece is globally representable with score in B. P+Q is globally disjoint because C_124 subset C_14; its score is in B. For the remaining nontrivial nodes the identities give

    score(A)=s_1-s_14+s_124+s_4-s_24=s_1 in B;
    score(B')=s_2-s_23+s_3-s_13=s_2-s_123 in B.

The latter is the actual residual score of the globally guarded difference C_2-C_123. All leaves have e=0 and the U-projection of F is U, so the formal final score equals -e(U)=e(R)=E-O. Therefore

    score(B'-D)=E-O-s_1 in B,

since B is invariant under s -> E-O-s. This checks EVERY internal score, not just the final inclusion-exclusion identity. Apply the scalar guard principle at each node, then reconfigure the final R-part to R itself. The result is I with only permitted leaves and legal operations. Induction terminates since all recursively used bases are nonempty. QED.

## 4. Strictness and quantitative consequence

The new criterion is strictly broader than the union of the previous pseudoforest, star-simplicial peeling, and nonzero-bottom four-zero criteria. An explicit five-coordinate example uses facets with bitmasks 21,22,25,26,28 (coordinates 1,2,4,8,16). Its minimal nonempty zeros are 1,2,4,8, its compatibility graph is K4 minus 1--2, and mu(empty)=0. Every local graph is a pseudoforest or a noncomplete four-vertex graph. Neither simplicial vertex 1 nor 2 has all literal star-intersection equalities; both fail at least one pair equality (checked by the standalone diagnostic). Hence no first star-simplicial peeling step exists. This strictness concerns the sufficient conditions; the example is also a cone on coordinate 16.

The actual-tree polynomial bound extends as well. Write m=|I| and F_4(I)=sum_{X in I}4^|X|. Each compatible nonempty star in either local construction occurs once, and each actual containing face X contains at most three minimal zeros. For all index subsets J of these zeros, |Z_J|>=|J| (three incomparable nonempty sets cannot fit into two elements). Thus

    sum_J F_4(I_{Z_J})
    = sum_{X in I} 4^|X| sum_{nonempty J of zeros contained in X} 4^(-|Z_J|)
    <= ((1+1/4)^3-1) F_4(I) = (61/64) F_4(I).

The scalar repair can be done with O(F_2(R)) unshared nodes per operation: construct an adjacent-pair interval gadget at lower endpoint W by binary inclusion-exclusion with 2^|W| leaves, and exchange mismatched tokens along the path through their intersection and back. Its weighted path cost is O(2^|u|+2^|v|); each mismatch endpoint occurs once. If bottom is allowed, singleton repair has the same bound. At each scalar operation use at most two such repairs. There are O(k) local operations for the pseudoforest step, and an absolute constant for the four-zero step. Hence local overhead is O(m F_4(I)) generally and O(F_4(I)) if all links have at most four zeros. Strict contraction gives actual unshared tree size O(m F_4(I)) generally, O(F_4(I)) in the bounded-four case. The elementary splitting inequality F_b(I)<=m^log_2(1+b) (split on one coordinate, use a^p+b d^p<=(a+d)^p for 0<=d<=a and p=log_2(1+b)) gives O(m^(1+log_2 5)) generally and O(m^log_2 5) for the stated four-decomposable subclass. The strict contraction applies separately to repeated recursive bases if their index sets coincide.

## 5. Persistent independent mathematical A on the source original

ACCEPT on Agent16's exact original proof blob 2499c53fce8e039eda09f784804dbf5211a9e03d and the pseudoforest companion f78567d499dc3b4ffe5239101f13146e9bbd65e3. This is a persistent review by Agent29, distinct from Agent16 and singleton Critic. The original source https://arxiv.org/html/2401.16210v1#S7 (accessed 2026-12-03) Definition 7.1 uses minimal nontrivial zero faces strictly above X, Definition 7.2 requires at most two for every X, and Conjecture 7.3 is precisely unrestricted dot-algebra membership for all such finite Boolean downsets. The source gives an incomplete sketch; no left-linear or fixed-polarity claim is in the original.

Independently, if there are at most two minimal nonempty zeros, take C_1-C_12 and C_2. On any X containing Z_1, membership in C_2 equals C_12; similarly for X containing Z_2. They therefore partition U, both have e=0, and their residual scores sum to e(R) when the bottom cancels. If there are one or no zeros use one or no stars. The residual proof above supplies actual guarded operations, and exact link translation ensures the induction, including overlapping labels, zero-size ground sets, and empty I. This establishes every obligation of the original proof. The pseudoforest construction in Section 3 independently verifies all its mathematical steps. The new missing-edge proof is separate. External priority is not adjudicated here; the general Wilhelm refutations do not logically refute the structured theorem. Do not increment the verified solution count before the remaining independent review and scoped priority gate.

## 6. Exact diagnostic and remaining frontier

Run python3 sims/ncpd_four_missing_agent29.py from this problem directory. Exact upper-zeta inversion, all 7780 labelled downsets on ground sizes 0..5 and 3000 fixed-seed larger samples, 1541 local four-zero missing-edge cases, including 213 cancelling-bottom K4-minus-edge cases and 200 satisfying the full recursive hypothesis. Every score identity and every U-guard/score bound replayed, PASS. The script checks the new strictness example and supports the analytic proof; it is not a formal Lean proof. The only remaining compatibility type for 4-decomposable downsets is K4 in a link. Universal star-only expressions can fail for all abstract conical profiles of K4; this is a method barrier, not a concrete downset counterexample. Seek extra representable configurations beyond the minimal-zero union stars.
