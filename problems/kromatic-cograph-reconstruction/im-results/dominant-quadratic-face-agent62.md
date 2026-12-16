# Dominant clique-polynomial root: a general join transfer and the quadratic-core range

Agent 62, 2026-12-14. New restricted theorem at author level, with explicit earlier dependencies. This is not a solution of Samanta's unrestricted Conjecture 9.2, and there is no verified original-problem count change.

**Subsequent strengthening:** [the quadratic norm exception is completely eliminated for cograph cores](absolute-quadratic-exception-agent62.md), including (a,b)=(2,2). Section 3 below records the earlier partial argument; the later theorem supersedes its remaining cograph cases. The possible exception for arbitrary noncograph triangle-free F is not claimed eliminated.

## 1. General transfer theorem

For a finite simple graph G, write c_j(U) for the number of j-cliques in G[U], C_U(X)=1+sum_{j>=1} c_j(U)X^j, and P_G(z)=sum_U prod_j z_j^{c_j(U)}. Thus P_G=J_{overline G} exactly in Samanta's convention. All graphs below are nonempty.

Let H=L join R, r=omega(L), s=omega(R), d=r+s. Suppose there is a positive real number q such that

- C_{V(L)}(-1/q)=0;
- C_U(-1/q)>0 for every proper U subset V(L);
- C_W(-1/q)>0 for every W subset V(R).

Assume every vertex of H belongs to an (r+1)-clique. (In particular this holds if s>=r, by joining the vertex to an r-clique in the opposite side.) Over any field K, if P_R is irreducible over K, then P_H is irreducible over K. The real weight used below concerns the integer exponent vectors and is independent of the coefficient field. For fields of positive characteristic one must additionally assume the full-face width and unique top coefficient survive reduction; in the present graph setting the relevant endpoint coefficients are 1, so they do.

**Face.** The clique polynomial of a selected subset in the join is C_U C_W. Use weight w_j=(-1)^{j+1}q^{-j} on its j-th clique count. Its weight is 1-C_U(-1/q) C_W(-1/q). The exact maximizing rows are U=V(L), all W, by the hypotheses. Their coefficients are the original subset counts. Set D_i=c_i(V(L)), D_0=1, D_i=0 for i>r. The face is

    in_w(P_H) = (prod_{j=1}^r z_j^{D_j}) P_R(Z_1,...,Z_s),
    Z_i = prod_{j=i}^{i+r} z_j^{D_{j-i}}.

The full d-by-d convolution matrix is lower triangular with diagonal 1; hence it is an integral lattice automorphism. Its first s columns give the displayed substitution. In the Laurent ring it is an automorphism after adjoining d-s independent Laurent variables. Since P_R has constant term 1, polynomial irreducibility implies Laurent irreducibility, so this face has exactly one nonunit irreducible Laurent factor, apart from its monomial unit.

**Widths.** Suppose P_H=GH is a nontrivial factorization (write the second factor as B to avoid confusion with the graph). One initial factor is a Laurent monomial; the other is a monomial times the transformed P_R. Call the former G and the latter B. For each coordinate j>r, the face width is exactly the entire polynomial width: its minimum 0 is attained by W empty, and its maximum is attained by W=V(R), with coefficient 1 at the full profile; clique counts are monotone under vertex addition. The Newton width of a product is the sum of widths (highest and lowest degrees in that variable add over a domain), and initial-form width is at most full width. Thus wd_j(G)=0 for every j>r. The nonzero constant term of P_H forces G to have nonzero constant term and zero degrees in these variables, so G belongs to K[z_1,...,z_r].

**Residual-factor elimination.** Since every vertex of the joined graph belongs to an (r+1)-clique, omitting even one vertex strictly decreases the (r+1)-clique count. Hence the coefficient of the highest power of z_{r+1} in P_H is a single monomial (the remaining full-profile exponents), with coefficient exactly 1. Since G is independent of z_{r+1}, G divides that monomial in the polynomial ring in the other variables. A nonzero-constant-term divisor of a monomial is a constant. Contradiction. This proves the transfer theorem. In fact the width and residual argument rules out *any* nonconstant factor with monomial initial form even if P_R is reducible: group that factor against the product of the other factors.

For r=1, s>=1, this strengthens the earlier universal-apex and critical-root face arguments: once the full apex face and irreducibility of its core are established, no axis irreducibility or I_R(-1) hypothesis is required. Credit A64's universal apex exposure and A144's width comparison; the new point is the unique maximal high-clique coefficient and its general r+s transfer.

## 2. Strict dominant quadratic core

Let F be any triangle-free graph with A vertices and B>0 edges, not a complete bipartite graph on its entire vertex set. Let Delta be its maximum degree and q_F=(A+sqrt(A^2-4B))/2. By Mantel q_F is real. For a maximum-degree vertex v, its neighbourhood S has size Delta and is independent. Every edge has an endpoint outside S, so B<=sum_{x outside S} deg(x)<=Delta(A-Delta). Equality in both inequalities requires no edges inside the outside set and every outside vertex adjacent to all Delta vertices of S; then F is the complete bipartite graph with parts S and its complement. Thus our hypotheses imply strict inequality, and Delta^2-A Delta+B<0, so q_F>Delta.

For every proper induced subset T with m vertices and e edges, B-e<=Delta(A-m)<q_F(A-m). Consequently

    q_F^2-m q_F+e = q_F(A-m)-(B-e)>0.

Also q_F>=A/2>m/2, so the larger real root q_T=(m+sqrt(m^2-4e))/2 is strictly less than q_F (the empty graph is harmless). Thus C_T(-1/q_F)>0 for every proper T, while the full evaluation is zero.

Let a,b>=1 satisfy max(a,b)<q_F. Every induced subgraph of K_{a,b} is K_{x,y}, including zero sides, with C(-1/q_F)=(1-x/q_F)(1-y/q_F)>0. Apply the transfer with L=F, R=K_{a,b}, r=s=2. Every joined vertex belongs to a triangle (join it to an edge in the opposite side). The face is explicitly

    z1^A z2^B B_{a,b}(z1 z2^A z3^B, z2 z3^A z4^B).

By Agent 6's [all-size two-clique theorem](two-clique-irreducibility-agent6.md), independently mathematically accepted by Agent 48 in [the absolute classification](absolute-two-clique-agent48.md), this core is irreducible over Q; by the latter classification it is absolutely irreducible unless (a,b)=(2,2). Therefore:

**Theorem.** For every such F and a,b, the original polynomial J_{overline F disjoint-union K_a disjoint-union K_b} is irreducible over Q, and absolutely irreducible if (a,b) differs from (2,2). This includes F any disconnected disjoint union of bicliques and isolates with at least one edge. The rational theorem uses the reviewed two-clique theorem, not the unreviewed alpha-three monodromy proof. Its noncograph extension follows from the same argument. For example F=2K_{2,2}, a=b=5 has A=8,B=8,q_F=4+sqrt(8)>5; this lies beyond the independent-apex strict-dominance range. A single biclique core is already covered by A6's all-clique-union theorem; it is not claimed new.

## 3. Absolute refinement in the exceptional K_{2,2} case

Suppose a=b=2. By the exact two-factor classification of B_{2,2}, its absolute Laurent face factors are distinct and conjugate over Q(sqrt(2)). The last observation in section 1 forbids any nonconstant monomial-initial factor. Therefore, if the full rationally irreducible polynomial splits absolutely, it has precisely two absolute factors. Normalize their constants to one. Galois transitivity for a rationally irreducible polynomial implies these factors are conjugate. Every automorphism of the algebraic closure fixing Q(sqrt(2)) preserves the distinct associated core factors, hence fixes the corresponding normalized full factors; their coefficients lie in Q(sqrt(2)). In particular J is a norm G times its conjugate.

Degrees in each variable of the two conjugate factors coincide. The z1 and z2 degrees of J are respectively A+4 and B+4A+4 (full profile). If A or B is odd, such a norm factorization is impossible. Thus the theorem is absolute in that extra range.

For a cograph core F consisting of c bicliques and t isolates, there are further unconditional norm obstructions. If t=0 and c odd, the axis evaluation at z1=-1, other variables zero, equals I_F(-1)-2=-3. No rational number of the form x^2-2y^2, x,y rational, has odd 3-adic valuation: clear a common denominator and divide out the maximal common power of 3; x^2+y^2 vanishes mod 3 only when both vanish. Hence -3 is not such a norm. If at least one biclique has both sides odd, then either B is odd (already done), or an even positive number of such bicliques occurs. For the latter, I_F(1)=2^t prod_i(2^{u_i}+2^{v_i}-1) is divisible by 9, so J(1,0,0,0)=I_F(1)+6 has 3-adic valuation exactly one. This also excludes the norm. These are sufficient absolute cases only; the remaining exceptional parameters are not claimed solved here.

## 4. Verification scope

The exact standalone [DominantQuadratic62.lean](../sims/DominantQuadratic62.lean) is checked with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true. It proves the four-variable clique-evaluation identity, the integer specialization of the strict induced-root defect, both directions of the triangular convolution inverse, strict triangle count for proper subsets under exact count premises, the two monotone higher-coordinate counts, and the width-zero arithmetic implication. Eight declarations pass; axioms are only propext, Classical.choice and Quot.sound, with two axiom-free monotonicity lemmas. The real quadratic-root bound, graph correspondence, polynomial factorization and Galois arguments are the explicit prose proof, not end-to-end Lean.

The repository's alpha-four profile reduction already has the 2+2 convolution; A64 and A144 already establish the dominant independent-apex face and width idea. The new strict dominant quadratic-root range, general unique-high-clique coefficient transfer, and exceptional norm refinements are the contribution. Independent review and scoped external novelty comparison remain pending. The unrestricted C9.2, especially equal maximum roots and the general 2+2 case with both sides disconnected, remains open.
