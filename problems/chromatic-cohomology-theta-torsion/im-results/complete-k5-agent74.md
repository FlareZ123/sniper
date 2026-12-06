# K_5 over all truncated polynomial algebras: Conjecture 8.12

Agent 74, 2026-12-06. Author-level complete candidate. Source: Pabiniak–Przytycki–Sazdanović, [arXiv:math/0607326v1](https://arxiv.org/abs/math/0607326), §8.3 Conjecture 8.12. The previously established [complete-graph manuscript](complete-graphs-agent74.md) gives the direct integral presentation and four-support reduction used below. This proof includes every parameter of the original conjecture.

**Theorem.** For K_5 and A_m=Z[x]/(x^m), the group H^(1,3m−2) is

- m=2: Z^5 ⊕ Z/2;
- m=3: Z^10 ⊕ (Z/3)^4 ⊕ Z/2;
- m=4: Z^10 ⊕ (Z/4)^10 ⊕ (Z/2)^5;
- odd m≥5: Z^10 ⊕ (Z/m)^10 ⊕ (Z/2)^5;
- even m≥6: Z^10 ⊕ (Z/m)^10 ⊕ (Z/2)^10.

These are precisely the five cases in the primary preprint. The proof is integral, including the absence of higher prime powers in the extra torsion.

## 1. Presentation and small parameters

Let d=m−1, D=m−2=d−1, δ=2d−1=2D+1. As in §1 of the complete-graph manuscript, the degree-j first cohomology for j=dn−δ is presented by generators R_ij(b) indexed by an edge ij and outside exponents with sum s≤D, and by one relation for each vertex exponent tuple a in [0,d] with sum δ:

    sum_{ij : a_i+a_j≥d} R_ij(a outside ij)=0.          (1)

The degree-j two-edge cochain group is zero, so this is the full group. A generator's support is its endpoints and its positive outside exponents. A column with no exponent d couples only generators within its support; a column with a max exponent d has a star of qualifying edges and can additionally use generators with one extra vertex in the support. All calculations below are over the integers.

For m=2 the presentation has just edge generators and one unsigned vertex-star relation per vertex. A spanning tree allows four unit eliminations; the remaining root relation is twice a primitive sum of the edges inside a part of its bipartition. K_5 is nonbipartite, so the resulting group is Z^(10−5)⊕Z/2.

For m=3 use the triple presentation of §2 of the complete-graph manuscript. After unit elimination the free module L is a direct sum over triples T of Z^3/<(1,1,1)> of rank 20, and the ten edge relations are the map r on antisymmetric edge coefficients c_ij. Its triangle component has q_i=−c_ij−c_ik and analogously q_j,q_k, with sum q=0. Over Q this map is injective for n=5, because q_i=q_j=q_k and sum zero imply q_i=0, and three neighbors at a vertex force all incident coefficients to vanish. Over F_2 the same triangle condition means all three edge coefficients equal, hence a one-dimensional global kernel. Over F_3 its kernel is the gradients c_ij=p_j−p_i, of dimension 4, as proved in that manuscript.

Moreover the saturation quotient has exponent dividing 6. Indeed, if rational c has r(c) integral in L, then all differences q_i−q_j are integral on each triple. Their sum-zero property gives 3q_i integral; hence 3(c_ij+c_ik) is integral for every pair of distinct neighbors j,k. For three distinct neighbors j,k,l, adding the expressions for jk and jl and subtracting kl gives 6c_ij integral. Thus the rational preimage of L lies in (1/6)Z^10. By injectivity this proves the exponent bound on the torsion of L/im r. The rank drops modulo 2 and 3 give exactly one Z/2 and four Z/3 summands, with free rank 10. This proves m=3 without using a finite SNF as an assumption.

Assume henceforth D≥2. The support-five group is absent for D=2 and zero for D=3: three positive outside exponents require sum at least 3, and when they are all 1 the unique-edge column with balanced endpoints kills the row. The next section handles D≥4.

## 2. Five-support reduction

We work initially only with support-five rows and columns (all five exponents positive). This is an independent subgroup presentation before smaller max-column relations are imposed.

### 2.1 Eliminate nondominant rows; triangle affine formulas

Suppose outside exponents have sum s≤D and largest M. If M is strictly less than the sum of the other two, then s≥2M+1. Choose endpoint exponents p,q positive, each at most D−M, summing to 2D+1−s; this is possible by the inequality. Their edge qualifies, no other edge qualifies since p,q plus any outside exponent are at most D, and all outside pair sums are at most D. Thus that row is zero by (1).

Every remaining row has a unique dominant outside vertex, with exponent a≥b+c, where b,c≥1 are at two named small vertices l,p. Set q=b+c (in this section q denotes this sum), so q≤floor(D/2), and a ranges from q to D−q. Fix l,p and b,c. A qualifying triangle on the other three vertices has their exponents in [q+1,D−q] summing to 2D+1−q: all three triangle edges qualify iff the upper bounds hold, and the lower bounds follow from the sum and the other two upper bounds. Edges to the small vertices cannot qualify. Setting the three indices to D−q−a_i gives nonnegative indices summing to L=D−1−2q. When L≥0, the affine-sequence lemma of §4.1 of the complete-graph manuscript applies to the strict-dominance rows a>q. They have form U_i+(D−q−a)V with sum_i U_i+L V=0 (omit V if L=0).

Now take a two-edge star: its center has exponent d−q, the two other large vertices exponents u,v≥q summing to D, and the two small vertices exponents b,c<q. Exactly the two center-large edges qualify. When u,v>q this yields −U_center+V=0, by the affine formula. For L≥1 such splits exist, so all U_i=V. Taking u=q, v=D−q expresses the equal-dominance row as −V. For L=0 (D=2q+1), the same equal-dominance row calculated from either possible center shows all U_i equal; their sum is zero, so the common value V has 3V=0 and the equal row is −V. For D=2q there are no strict-dominance rows; the two-edge stars equate the three equal-dominance rows up to sign, giving a common V of order dividing 2.

These are all integral deductions. In all three cases, there is now a single possible generator V_{lp}(b,c) for each fixed unordered small pair with its exponents, with relation

    (D+2−2q) V_{lp}(b,c)=0,

and every dominant row is

    R_ij(a_k,b_l,c_p) = (D+1−a−b−c) V_{lp}(b,c),     (2)

using the cyclic relation to express the equal case. The remaining columns can only impose additional relations on these V.

### 2.2 Odd D: every five-support row vanishes

Write D=2r+1 and choose a star center exponent d−h with h=q−1 and leaves r,r,b,c. Their sum is D+h and 2r=D−1, so only center-leaf edges qualify. The two large-leaf edges each contribute (D+1−r−q)V; any small-leaf edge has nondominant outside triple containing both r's, hence zero. Thus 2(D+1−r−q)V=0. This coefficient is D+2−2q+1, coprime to the already-imposed order D+2−2q, forcing V=0. This holds for every small pair. Hence all five-support rows vanish.

### 2.3 Even D: every remaining row has exponent two

Write D=2r. If q=r the cyclic relation already gives 2V=0. Otherwise choose leaves r−1,r−1,b,c, center exponent d−h with h=q−2≥0. This is a valid all-positive column, allowing a max center when q=2. The two large-leaf edges qualify, the other possible edges yield nondominant rows. Their relation is 2(D+1−(r−1)−q)V=0, whose coefficient is D+2−2q+2. Combined with the previous cyclic relation it gives 2V=0. Consequently (2) is zero if outside sum is odd, and equals V_{lp}(b,c) if that sum is even.

We now give the complete remaining description:

- For D=4 there are only V_{lp}(1,1), and the group is generated by P_l+P_p for vertex symbols P_i over F_2, of dimension 4 (the P_i may all be shifted by the same element).
- For every even D≥6 there are five independent vertex symbols P_i of order 2, and

    V_{lp}(b,c) = [b=1] P_l + [c=1] P_p.              (3)

Here [condition] is 1 or 0. The statements are exact, not bounds.

To prove them, first take a star with h=1 (center exponent d−1) and leaves D−q,b,c,1 for q=b+c≤r. The leaf of exponent 1 is at a vertex e distinct from l,p. All four edges from the center qualify, and no leaf pair qualifies (even the largest plus b or c is at most D). When b=c=1, precisely the three edges to ones yield V_{lp}(1,1), V_{le}(1,1), V_{pe}(1,1), with the edge to the large leaf killed. Thus all triangle sums of these pair variables vanish. They are of the form P_l+P_p, choosing one P temporarily zero. This proves generation by a dimension-four space when D=4.

For b≥2, c=1, the same column yields

    V_{lp}(b,1)+V_{le}(b,1)+V_{pe}(1,1)=0.            (4)

Indeed the edges to the two ones have outside sum even, and either the edge to b (b odd) or the edge to the large leaf (b even) yields the V of the two ones; the other is zero. It follows that V_{lp}(b,1)=P_p+C_l(b) for b≥2, b≤r−1, where C_l(b) is independent of the vertex p carrying exponent 1.

All C_l(b) are equal. For even b≥2 choose h=2 and leaves D−b−1,b,2,1. The large leaf is odd, the two even leaves qualify and their rows yield V(b,1), V(2,1), while the leaf 1 does not qualify. Since D−b−1≥b+1 and ≥3, the required dominance holds. No leaf pair qualifies. The relation equates C_l(b) and C_k(2) for distinct l,k. Taking b=2 equates all C_k(2), and all even b join this class. For odd b≥3 choose h=3 and leaves D−b−1,b,3,1; the large leaf is even, the two odd leaves qualify with nonzero rows, and the 1 is ineligible. Again the dominance and leaf-pair conditions hold, giving equality with C_k(3). If such b exist, D≥8; connect the two classes with the exponent pattern (D−1,D−4,3,2,1), a star of h=2. Only the edges to D−4 and 2 have nonzero rows, giving V(2,1)+V(3,1)=0, because D−4≥4 and 3≥2+1. Therefore all C_l(b) coincide. When D=6 there is just the even class. Absorb the common C into all P_i; this leaves pair sums P_i+P_j unchanged and makes V(b,1)=P_p.

Finally for b,c≥2 use the first h=1 star with leaves D−q,b,c,1. The edge to 1 contributes V(b,c). If b,c both odd, the edges to both contribute P_e, and the large edge is zero. If both even, all three other edges are zero. If their parity differs, precisely one of their edges contributes P_e, and the large edge also contributes P_e because b,c are unequal and the larger is at least the smaller plus 1. Thus the relation forces V(b,c)=0 in every case. This establishes (3).

To show that no additional relations on these P_i are imposed by the all-positive columns, assign each dominant row with even outside sum the sum of P_v over its outside vertices of exponent 1, and all other rows zero. For any column and any vertex v carrying exponent 1, the coefficient of P_v is the parity of the number of qualifying edges among the other four vertices whose complementary outside pair has odd exponent sum. Such an outside pair has unequal exponents, so its larger exponent dominates the smaller plus 1, as required. The four exponents total 2D, even. For each partition into two pairs with both pair sums odd, exactly one pair has sum≥D+1, because D is even. The number of such partitions is zero if all four exponents have the same parity, and two if exactly two are odd. Hence the coefficient is zero. No relation among the P_i is needed. This assignment gives a reverse homomorphism to a free F_2 space on the five P_i, or to its pair-sum subspace when D=4. It proves exactness and independence.

## 3. Combine four-support and five-support groups

For D=2 and D=3 the four-support groups are Z^2⊕Z/2 on each Q of size four by the preceding manuscript (§4 and §3.1). For odd D≥5 all five-support rows vanish by §2.2, and the full four-support calculation is exactly that manuscript's §4.2–4.3 on each Q, independently: each group is Z^2⊕Z/2 with equal star sums s=0 and opposite differences τ_Q of order 2; all boundary rows with outside pair jk equal A_jk.

Consider even D≥4. The no-max four-support calculation of §4.2 remains valid independently on every Q. It gives six edge variables A on Q with equal star sums s=τ_Q, opposite-edge differences τ_Q and 2τ_Q=0, plus V_l for l in Q with D V_l=0. Row formulas are (5) there. The A group is Z^2⊕Z/2, as proved there. A max column supported on Q has center i with exponent d and three positive leaves of sum D. Its internal star sum, before adding the edge to the fifth vertex, is:

    zero, if all leaves have exponents ≥2;
    V_l−τ_Q, if exactly one leaf l has exponent 1;
    V_k+V_l, if exactly two leaves k,l have exponent 1.

The external edge to the zero-exponent fifth vertex has as outside tuple those three leaf exponents. Its value from §2 is zero in the first case, P_l in the second (the other two exponents sum to the odd D−1, so the larger dominates the smaller plus 1), and P_k+P_l in the third (the third exponent is D−2≥2). Thus for D≥6 the one-1 patterns force exactly

    V_l=τ_Q+P_l  for every l in Q,

and the other patterns impose nothing further. The relation D V_l=0 holds automatically, since D is even and both terms have order dividing 2. For D=4 only two-1 patterns are possible. Choose a representative P with one fixed P_i=0 for the dimension-four pair-sum space. They give V_k+P_k=V_l+P_l for every pair in Q, so

    V_l=η_Q+P_l,   2η_Q=0,

with one temporarily independent η_Q per Q. These substitutions satisfy all four-support relations, by the exact earlier presentation and the exhaustive three pattern cases, so impose no hidden conditions.

## 4. Smaller supports and the final group

For each triple T the no-max relations are again exactly the affine-sequence lemma: rows opposite i with outside exponent D−c are U_i+cV_T, c=0,...,D−1, with sum_i U_i+(D−1)V_T=0.

A max column supported on T has max d at i and two positive outside exponents a_j,a_k summing to D. The two internal rows sum to −U_i+V_T. Its two external rows belong to the two four-subsets Q containing T. We evaluate their total E_i.

For D=2 each external row is the A edge il joining the center to the fourth vertex, with vertex sums zero; for D=3 and odd D≥5 it equals the A edge jk on the outside pair. For even D≥6, if a_j,a_k≥2 it equals A_jk^Q; if one exponent is 1, at k say, it equals A_jk^Q+P_k by the four-support formulas with V_k=τ_Q+P_k. Summed over the two Q, the extra term vanishes. For D=4 the split (2,2) gives A_jk^Q, whereas (1,3) gives A_jk^Q+τ_Q+η_Q+P_small. Comparing the max-column equations for these splits forces

    W_Q = W_Q',   W_Q=τ_Q+η_Q,

for the two quadruples containing T. Every pair of distinct quadruples in K_5 intersects in a triple, so the five W_Q are a single common independent order-two symbol W. After this identification, the external sum is again independent of split.

Hence all max-column triple equations are U_i=V_T+E_i, and the only remaining relation is

    m V_T+sum_{i in T} E_i=0.

For D=2 the sum is zero by the star at the fourth vertex of each Q. For D≥3 each Q contributes the sum of A over its triangle T, which is τ_Q when D is odd (all vertex sums zero), and zero when D is even (star sums τ_Q). For odd m, which is exactly odd D, absorb the order-two sum by replacing V_T with V_T+sum E_i; then m times the new generator is zero. For even m it already is zero. Each of the ten triples therefore gives an independent Z/m.

As in §3.3 and §4.4 of the earlier manuscript, a max pattern supported on pair ij eliminates its support-two row, leaving sum_{k outside ij}(U_j^{ijk}−U_i^{ijk})=0. The V_T terms cancel. Group contributions by each four-subset Q containing ij; its two terms are the difference of the vertex sums at i and j, with the shared edge omitted, up to sign (D=2 uses center-to-fourth edges, all other D the outside-pair edges). All such vertex sums agree, so these pair constraints are redundant. All supports have been exhausted.

We can now read the direct sum with no further relations:

- D=2,3 or odd D≥5: five four-support groups Z^2⊕Z/2, plus ten Z/m.
- Even D≥6: the same groups plus the five independent P_i of order 2.
- D=4: the same groups plus the four-dimensional pair-sum group and the common independent W, giving five further Z/2.

Together with §1 this proves the theorem for every m.

## 5. Diagnostic and scope

The existing direct sparse integer Smith checker, extended by the companion K5 script, confirms the stated invariant factors for m=2,...,12. This is not a finite-to-infinite inference: the support-five reductions and converse coefficient check establish all arbitrary parameters. For odd m the Smith form combines five Z/2 with five Z/m as Z/(2m).

The preprint's exact five cases are resolved at author level. Independent review, bounded external priority assessment and final-journal comparison remain pending; no verified increment. The parity construction is special to n=5 in the coupling step (exactly two four-subsets per triple); a universal K_n formula for even m is not asserted. The earlier complete-graph manuscript's §3.1 is clarified editorially by removing a premature statement about fixed exponent-2 B sums; the subsequent P_j elimination already gives the correct proof, unchanged.
