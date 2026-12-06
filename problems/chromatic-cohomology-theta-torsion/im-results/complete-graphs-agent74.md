# Three further chromatic cohomology conjectures: complete graphs

Agent 74, 2026-12-06. Author-level complete candidates to Pabiniak–Przytycki–Sazdanović, [arXiv:math/0607326v1](https://arxiv.org/abs/math/0607326), §8.1–8.3, Conjectures 8.6, 8.8 and 8.11. Independent mathematical reviews, exact final-journal comparison and novelty assessment pending. The first six scoped candidate answers are in the [integral path manuscript](integral-path-splitting-agent74.md).

The results proved here are:

- Conj. 8.6: A_3 first cohomology torsion of K_n has width zero for all n≥3; for n=1,2 its width is −1 under the paper's torsion-free convention.
- Conj. 8.8: H^(1,4n−7) over A_5 of K_n is Z^(2 binom(n,4)) ⊕ (Z/5)^binom(n,3) ⊕ (Z/2)^binom(n,4) for all n≥1.
- Conj. 8.11: for m≥4, H^(1,2m−1) over A_m of K_4 is Z^2 ⊕ (Z/m)^4 ⊕ Z/2.

Here H uses the paper's usual internal degree, and Z/m denotes a cyclic summand. All proofs are integral; no assumption on a field or on the parity of m is made.

## 1. A direct presentation in degree (m−1)(v−2)+1

Put d=m−1, δ=2d−1, n=v, j=dn−δ. For simple graphs the degree-j two-edge cochain group is zero, so H^(1,j) is the cokernel of the first chromatic differential. Use the complementary exponents in the truncated polynomial algebra. The generators of this cokernel are symbols R_{ij}(b), for each unordered edge ij and exponent tuple b on vertices other than i,j with b_k≥0 and sum s≤d−1; all b_k≤d automatically. This is the degree-j cochain basis, because the combined endpoint deficit equals δ−d−s=d−1−s. For every tuple a of vertex exponents in [0,d] summing to δ there is exactly the relation

    sum_{ij edge, a_i+a_j≥d} R_{ij}(a outside ij) = 0.      (1)

Indeed a_i+a_j≥d is precisely the condition for the two original exponents d−a_i,d−a_j to multiply nontrivially. All coefficients are +1 from the empty edge state. This presentation is of the actual H^1 in this degree, including free summands.

For complete graphs no two qualifying edges are disjoint, since their exponent sums would total at least 2d>δ. Thus their graph is a star, a triangle, or has at most two edges. Define the support of a generator to include its two endpoints and the positive entries of b. If a has no exponent d, each qualifying edge has two positive endpoint exponents, so (1) is wholly within its support. If one exponent is d, all qualifying edges are incident to it, including edges to zero-exponent vertices; this is the only source of coupling between support sizes. These observations justify the complete presentations used below.

## 2. A_3 complete graphs: Conjecture 8.6

For d=2 the integral graph ring C(K_n) from the path manuscript has x_i^3=0 and x_i^2+x_i x_j+x_j^2=0 for all distinct i,j. Its homogeneous components through degree 2 are free: at degree 2 eliminate each mixed monomial using its own relation. Every degree-four monomial vanishes: x_i^2 x_j^2=0 by multiplying the pair relation by x_i x_j; x_i^2 x_j x_k=0 by multiplying the jk relation by x_i^2; and x_i x_j x_k x_l=0 by substituting x_i x_j=−x_i^2−x_j^2. The remaining monomials have an exponent at least 3. Thus degrees ≥4 vanish as well. The Frobenius transpose proof in the path manuscript identifies first-cohomology torsion with the torsion of C(K_n) in complementary degree, so torsion can occur only at δ=3.

For completeness, it does occur at δ=3 whenever n≥3. In (1), the support-three generators X_i^T for each triple T denote the edge opposite i with outside exponent 1 at i. The no-max relations are X_i+X_j+X_k=0 on each triple. The exponent pattern (2,1) on an edge ij eliminates the support-two generator and gives one remaining pair relation

    r_ij = sum_{k distinct from i,j}(X_j^{ijk}−X_i^{ijk})=0,

where the edge is oriented i→j. After these unit eliminations, the presentation is a free group of rank 2 binom(n,3) modulo these edge relations.

For the linear map sending each oriented edge to r_ij, represent a coefficient on edges by an antisymmetric array c_ij. Its triangle component has coefficients −c_ij−c_ik at X_i, and likewise at X_j,X_k; their sum is zero. It vanishes over Q precisely when these coefficients all vanish, since they must be equal modulo the relation (1,1,1). For n=3 this gives a one-dimensional kernel, and for n≥4 a zero-dimensional kernel: with three neighbors at any vertex, every pair of incident coefficients sums to zero, forcing each to vanish. Over F_3 the triangle component vanishes iff c_ik=c_ij+c_jk for each triple, because equality of the three coefficients is the only requirement and their sum automatically vanishes. Hence the kernel consists exactly of gradients c_ij=p_j−p_i and has dimension n−1. The rank drops modulo 3 by one when n=3 and n−1 when n≥4. An integer presentation with such a drop has nonzero 3-primary torsion by Smith normal form. Therefore the width is precisely zero for every n≥3. For n<3 the empty-edge or single-edge graph ring is torsion-free (the single-edge relation is monic), so width is −1. This addresses the small-n boundary if the source's statement is interpreted literally for all n.

## 3. A_5, arbitrary complete graph: Conjecture 8.8

Take d=4, δ=7. A generator of (1) with three positive outside exponents has them all equal to 1; it is zero by the unique qualifying edge column with endpoint exponents 2,2 and those three outside ones. There are no larger supports of generators. The generators of supports 2,3,4 remain. All no-max columns have support at most 5; those with support ≥5 involve only the just-eliminated generators or no qualifying edge. A max column has outside exponents summing to 3 and so has support 2,3,4. These facts show that the cases below exhaust (1).

### 3.1 Four-element support

Fix Q={i,j,k,l}. There are six generators A_ij for outside exponents (1,1) at k,l and twelve B_{ij|k,l} for outside exponents 2 at k and 1 at l. The no-max patterns (3,2,1,1) and (2,2,2,1), and the max pattern (4,1,1,1), give precisely

    A_ij+B_{ik|j,l}+B_{il|j,k}=0,
    B_{ij|k,l}+B_{ik|j,l}+B_{jk|i,l}=0,
    sum_{j≠i in Q} A_ij=0.

For fixed exponent-2 vertex j, the three B generators with that outside vertex sum to zero (the second equation with remaining exponent-1 vertex j, after relabeling). More explicitly, the second equation for a fixed exponent-1 vertex l has the three generators with l fixed and the exponent-2 vertex varying. To eliminate B correctly, use the first equation in conjunction with all the second equations as follows.

For fixed exponent-2 vertex j, let the other vertices be i,k,l. The first equation expresses A_ij as minus the two B whose edges are incident to i, with exponent-2 outside j. Write P_j=B_{ik|j,l}+B_{il|j,k}+B_{kl|j,i}. Then B_{kl|j,i}=A_ij+P_j. Summing this identity for i in Q\{j} gives P_j=sum_{i≠j} A_ij+3P_j, hence 2P_j=0 using the third equations. The second equation for fixed exponent-1 l becomes sum_{k≠l} (A_kl+P_k)=0, thus sum_{k≠l} P_k=0. Subtracting these equations gives all P_k equal, and 3P_k=0; together with 2P_k=0 this forces P_k=0. Hence each B_{ij|k,l}=A_kl. Conversely this substitution satisfies all first and second equations by the third equations. This is an integral elimination, with no division by 2 or 3.

The group on Q therefore has six A generators and the four vertex-sum relations, i.e. the cokernel of the unsigned incidence relations of K_4. It is Z^2⊕Z/2: for instance choose a spanning tree and eliminate three edge generators by leaf-to-root vertex relations; the last relation is twice the sum of those remaining edges joining vertices in the same part of the tree bipartition, including a coefficient ±2, hence a primitive vector times 2. Alternatively three free edge variables remain and one relation is twice a primitive sum. Write τ_Q=sum_{e⊂Q} A_e. Then 2τ_Q=0 from the four vertex relations, and for each l in Q, the sum of the three edges in Q\{l} equals τ_Q (the deleted star has sum zero). This identity suffices below.

### 3.2 Three-element support

Fix T={i,j,k}. Let X_i,Y_i,Z_i denote the edge opposite i with outside exponent 3,2,1 respectively. The no-max patterns (3,3,1) and (3,2,2) give

    Z_k+X_i+X_j=0,    X_i+Y_j+Y_k=0.

Thus eliminate all X,Z in terms of Y. Let S_i=sum_{l outside T} A_jk in Q=T∪{l}, where the A are the just-described four-support generators. The max pattern (4,2,1), with vertex i carrying 4, gives

    Z_k+Y_j+S_i=0,

because each external B equals A on the outside pair. Swapping exponents 1 and 2 gives the same equation after substituting X,Z. Therefore all these relations are

    Y_i+2Y_j+2Y_k+S_i=0       (i in T).

Subtracting them shows Y_i−S_i is a common generator U_T. Substituting Y_i=U_T+S_i gives 5U_T+2sum_i S_i=0. For every Q containing T, the inner sum of A over T equals τ_Q of order dividing 2. Thus this becomes exactly 5U_T=0, with no further constraint on the four-support groups. Each triple contributes an independent Z/5.

### 3.3 Two-element support

For each pair ij, the max pattern (4,3) eliminates its support-two generator. The swapped max pattern imposes sum_{k outside ij}(X_j^{ijk}−X_i^{ijk})=0. Since X_j−X_i=Y_j−Y_i=S_j−S_i, grouping contributions by each Q={i,j,k,l} gives

    (A_ik+A_il)−(A_jk+A_jl)=0

by the two vertex-star relations in Q. Thus every pair constraint is redundant. There are no other generators or relations.

Consequently (1) is isomorphic to the direct sum of one Z/5 per triple and Z^2⊕Z/2 per quadruple, proving Conjecture 8.8, including n<3 by the same empty sums.

## 4. General m on K_4: Conjecture 8.11

Let D=d−1=m−2≥2. The support size is at most four. The local four-support group for D=2 is generated by its six edge symbols with all four vertex-star sums zero: outside exponents are (1,1), and the sole no-max pattern is (2,1,1,1). The group is Z^2⊕Z/2. For D=3 it is exactly §3.1. We now calculate the local four-support presentation for every D≥4 and then assemble the smaller supports.

### 4.1 An affine-sequence lemma

For three sequences X_i(c), i=1,2,3, 0≤c≤L, with all relations X_1(c_1)+X_2(c_2)+X_3(c_3)=0 whenever sum c_i=L, the presentation is equivalent to X_i(c)=U_i+cV and sum U_i+LV=0 when L≥1. Subtract two relations transferring one unit from one index to another: all adjacent differences in one sequence equal the initial difference in either other sequence (choose the third index to absorb the residual). This gives a common V and the remaining single relation; conversely the affine formula satisfies every original relation. For L=0 there is just sum U_i=0, with no V. This is an integral elimination.

### 4.2 Four-support, no-max columns

For each Q of size four (here the whole vertex set), denote a row with edge ij and outside exponents a at k, b at l by R_{ij}(a_k,b_l), where 1≤a,b and a+b≤D. Boundary rows with a+b=D are denoted B_{kl}(a,b), indexed by the outside pair. A no-max column has four positive exponents summing to 2D+1, each at most D. Exactly one of each complementary pair of edges qualifies, hence its three qualifying edges form a star or triangle.

If the qualifying triangle excludes l whose exponent is b, the other three exponents are strictly greater than b and at most D−b. Indeed each is at most D−b because its opposite edge qualifies, and at least b+1 because its pair with l does not qualify while the other triangle edges do. Equivalently set c_i=D−b−a_i; then the three c_i sum to L_b=D−1−2b≥0. Conversely these nonnegative c_i give exactly such triangles. The affine-sequence lemma gives, for fixed l,b and outside exponent a>b,

    R_{ij}(a_k,b_l)=U_{k|l,b}+(D−a−b)V_{l,b},
    U_{k|l,b}=B_{kl}(D−b,b),
    sum_{k≠l} U_{k|l,b}+L_b V_{l,b}=0.             (2)

When L_b=0 omit V. Every outside pair with strict inequality a>b and a+b≤D occurs in (2), because c ranges from 0 to L_b.

A no-max star has center i with exponent d−h, h≥1, and all three leaf exponents at least h with sum D+h. Choose h=b and one leaf l of exponent b, the other two j,k of exponents a,a'=D−a both strictly larger than b (possible exactly when L_b≥1). Its relation, by (2), is

    B_{jk}(a,a')=U_{i|l,b}−V_{l,b}.                (3)

For b=1 this says that for each pair jk all boundary rows whose two exponents are ≥2 have a common value A_jk. It also gives

    U_{i|l,1}=A_jk+V_l,   V_l=V_{l,1},
    sum_{jk not incident to l} A_jk + D V_l=0.     (4)

For an equal outside pair (1,1), take a star with center i exponent d−1 and leaves j,k,l of exponents D−1,1,1. Using (4) expresses its remaining row as minus U_{j|l,1}+U_{j|k,1}, i.e.

    R_{ij}(1_k,1_l)=A_ij−s_i−V_k−V_l,

where s_i=sum_{j≠i} A_ij. Taking j as center instead of i shows s_i=s_j=s for all vertices. These equal-star-sum relations imply all opposite-edge differences equal a common τ of order dividing 2: set Δ_1=A_12−A_34, Δ_2=A_13−A_24, Δ_3=A_14−A_23; subtracting vertex sums yields Δ_1+Δ_2=Δ_1+Δ_3=Δ_2+Δ_3=0. Hence Δ_1=Δ_2=Δ_3=τ, 2τ=0. In particular any triangle sum of A is s+τ (the total of six edges is 2s+τ). So (4) becomes D V_l=−s−τ.

For b≥2 with a>b, the U in (2) equal A_kl by definition. If L_b≥1, (3) gives V_{l,b}=A_il−A_jk=τ. If L_b=0 the coefficient D−a−b is already zero and the remaining equation (2) is s=0. For an equal outside pair (b,b), b≥2 and 2b<D, the star with one leaf exponent D−b and the other two b gives R_{ij}(b_k,b_l)=A_ij−s. For 2b=D the row itself is the boundary value A_kl. If D is even, take the star with all leaves b=D/2 and center d−b; it gives s+τ=0. If D is odd, take b=(D−1)/2 in (2), so L_b=0 and s=0. Thus with ε=1 for even D and 0 for odd D we have s=ετ and all no-max rows reduce to

    R_{ij}(a_k,b_l)=A_kl+(D−a−b)τ,       a,b≥2;
    R_{ij}(a_k,1_l)=A_ij+(D−a)V_l,      a>1;
    R_{ij}(1_k,1_l)=A_ij−s−V_k−V_l.                  (5)

The equal case in the first line follows from A_ij−s=A_kl+(1−ε)τ, which equals the stated formula as D−2b has parity D.

For clarity, these are an exact presentation, not merely necessary relations. The remaining relations on A,V are equal vertex sums s, opposite differences τ with 2τ=0, s=ετ, D V_l=−s−τ. Every no-max triangle relation follows: for b=1 use (4); for b≥2 the sum is s+(D−1−2b)τ=0. For a no-max star with all leaves ≥2, use the first line of (5); the sum is s+τ+(D−2h)τ=0. With exactly one leaf of exponent 1, necessarily h=1, the other leaf exponents sum to D; the relation is s+τ+D V_l=0. With exactly two leaves 1 the third is D−1 and the relation is the definition of the equal row in (5). All three leaves 1 is impossible for D≥4. Thus assigning rows by (5) gives inverse maps between the presentations, and every imposed equality was deduced from actual columns.

### 4.3 Four-support max columns

For K_4, a max exponent d at center i and three positive leaves of sum D gives only the three internal star rows. With all leaves ≥2, their sum by (5) is s+τ+Dτ=0. With exactly one leaf 1 at l, the sum is V_l−τ. With exactly two leaves 1 at k,l, the sum is V_k+V_l. These calculations are direct substitutions into (5) and D V_l=−s−τ. If D≥5, a pattern with exactly one 1 is possible for every l, so V_l=τ; all remaining max relations follow. If D=4 only two leaves 1 are possible, giving V_k+V_l=0 for each pair and hence a common V_l=η with 2η=0. In either case all A relations reduce to s=ετ, opposite differences τ, and 2τ=0. This A group is Z^2⊕Z/2: choose the three incident edges at vertex 1, express the opposite three by subtracting τ, and impose their sum s=ετ, eliminating one incident edge. For D=4 there is temporarily one additional Z/2 from η. The smaller-support relations below remove that extra factor.

### 4.4 Assemble three-support and two-support

For a triple T={i,j,k}, write X_i(c) for the row opposite i with outside exponent D−c, 0≤c≤D−1. A no-max column of support T has three exponents in [1,D] summing to 2D+1, so all three edges qualify and the c indices sum to D−1. The affine-sequence lemma gives X_i(c)=U_i+cV_T, with sum U_i+(D−1)V_T=0.

Now consider a max d at i with positive exponents a_j,a_k summing to D. Its two internal rows sum to −U_i+V_T, and the external row to the fourth vertex l has outside exponents a_j,a_k. Let its value be E_i.

- D=2: E_i is the local four-support edge symbol A_il (only exponents 1,1), and sum_{i in T}E_i=0 by the star at l.
- D=3: E_i=A_jk by §3.1, independent of the order of the outside exponents. The sum over i is τ_Q with 2τ_Q=0.
- D≥5: the boundary row in (5) equals A_jk, even if one exponent is 1, because V_l=τ and opposite differences are τ. Hence E_i=A_jk for every split.
- D=4: split (2,2) gives E_i=A_jk, whereas split (1,3) gives A_jk+τ+η. Comparing the max-column equations forces η=τ, and all E_i become A_jk. This is exactly the extra constraint, and it identifies the temporary extra factor without imposing a new relation on A.

Thus each max equation eliminates U_i in favor of V_T+E_i, and the sole remaining triple equation is

    (D+2)V_T + sum_{i in T} E_i=0.                (6)

For D=2 the sum is zero; D=3 it is of order dividing 2 and D+2=5 is odd. For D≥4 it is the triangle sum s+τ, which is zero for even D and τ for odd D. In each odd case replace V_T by V_T+τ_Q (with τ_Q the sum if D=3) to obtain the independent relation m V_T'=0; in each even case (6) already gives m V_T=0. Thus each triple contributes an independent Z/m.

Finally a max pattern supported on pair ij eliminates the support-two generator, leaving sum_{k outside ij}(U_j^{ijk}−U_i^{ijk})=0. The V_T cancels in each difference. For D=2 this is the difference of the vertex sums at j and i, omitting ij, because E_i=A_il. For D≥3 the outside-pair description E_i=A_jk gives the negative of that same difference. These vertex sums are equal (zero for D=2,3), so the relations are redundant.

Every generator and every column of (1) has now been accounted for, with integral eliminations and converse substitution. The four triples give (Z/m)^4, and the local four-support group gives Z^2⊕Z/2, proving Conjecture 8.11 for all m≥4.

## 5. Diagnostics and scope

The independent sparse integer Smith checker in sims/check_complete_graphs.py constructs (1) directly, eliminates only unit pivots, and obtains Smith factors on the residual matrix. Local runs agree with the formulas for K_4 through m=21 and K_n over A_5 through n=8; the A_3 complete-graph support and rank drop are analytically established above. For odd m Smith invariant factors combine coprime Z/m and Z/2 into Z/(2m); the direct cyclic-summand statements are equivalent.

The same checker supports the source's K_5 conjecture through m=12, but a general five-support reduction is still needed. It is not claimed solved in this manuscript. Wheel conjectures are also separate. Bounded prior search for these exact numbered conjectures and complete-graph A_m formulas found the original paper but no matching later proof; priority and independent review remain open.
