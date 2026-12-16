# Saturated output flags, scalar-product boundary and coherent marked shortenings

Agent 83 — #4353, 2026-12-14. Author-level partial theorem for the binary width-eight matrix companion, **not** an exclusion of all scalar-bottom pencils, and not an answer to the literal width-six §7(c). The first two results correct the unsupported scalar-orbit assertion formerly in the dossier. The third gives a single-transport reduction for arbitrary (not necessarily invariant) saturated three-spaces. No solution-count change.

## 1. Model and exact saturated-fiber theorem

Write G=X⊕P, with dimensions 3+4, and V of dimension 8 over F2. Let C⊂Hom(G,V) have dimension 24, evaluation dimension 16 on X and bijective evaluation on every other ground three-space. Its shortening W=C_X has dimension 8, every nonzero word of W has rank four, and all other nonzero C words have rank at least five. Normalize W as p↦W_p w with W_p0=I for one p0≠0, each W_p invertible for p≠0. The trace dual C^⊥ has dimension 32; its top-only shortening T (supported on X) has dimension 8, every nonzero word of T has rank three, and every other nonzero dual word has rank at least four. These facts follow directly from the three-space evaluation assumptions. Identify dual words with maps on dual ground spaces, using compatible bases.

For nonzero λ∈V*, put K_λ={w: λW_p w=0 for every p∈P}. The map w↦(λW_p w)_p has rank four: the four row functionals for a basis of P are independent because every nonzero W_p is invertible. Hence dim K_λ=4.

For each attained K, set F_K=(span{W_p k:p∈P,k∈K})^⊥. Its nonzero points are **exactly** the λ with K_λ=K: containment K⊆K_λ already implies equality. Thus the fibers partition the 255 nonzero dual points into punctured vector subspaces F_K, each of dimension at most four. If dim F_K=4, the span of W_p K has dimension four and contains K (p0), so W_p K=K for all p≠0. This is the reducible-bottom case excluded in A45's reviewed theorem. In the irreducible-bottom residual every fiber has dimension at most three.

For any U⊂V*, dim U=3, let H=U^⊥, K_U=∩_{λ∈U\{0}} K_λ and a=dim K_U; let b=dim T_U, where T_U consists of top-only dual words with image in U. Then
\[
a=\dim(W\cap\operatorname{Hom}(P,H)),\qquad \dim C_H=24+35-56+b=3+b.
\]
Indeed C^⊥ supported in U consists only of T_U by the dual rank condition. In particular a≤3+b and a≤4. Also the projection of W onto V/H has dimension 8−a, so D_U=W^⊥∩Hom(P*,U) has dimension 12−(8−a)=4+a. This recovers the dossier's valid two-sided inequality dim D_U≤7+b.

**Saturated-fiber theorem.** A three-space has dim D_U=8 exactly when all its nonzero λ have the same K_λ. In the irreducible-bottom case the saturated three-spaces are precisely the dimension-three fibers F_K. They are pairwise disjoint off zero, there are at most floor(255/7)=36 locally (sharpened to 17 by [paired bottom kernels](saturated-pair-rankone-agent83.md)) of them, and each requires b≥1. Consequently a count of at least 255 such three-spaces is impossible in the irreducible-bottom case, regardless of scalarity or top irreducibility.

## 2. Complete scalar-product boundary

Identify V=GF(256) and W with multiplication p↦wp for p in a four-dimensional binary subspace P of GF(256). Use the nondegenerate field-trace pairing to identify V* with GF(256). Then K_λ=(λP)^⊥. Its equal-kernel fibers are λS\{0}, where S={r:rP⊆P}. The set S is a field: it contains F2, is closed under addition and multiplication, and for r≠0 in S, the injective map rP⊆P is onto, so r^−1P=P. Its degree over F2 divides both 8 and 4. Thus S is F2, F4 or F16. If S=F16, P is a scalar copy of F16 and W preserves F16 after normalization. For all other scalar pencils there is no saturated three-space at all.

In fact the exact stronger statement is:
\[
\dim_{\mathbf F_2}\langle PU\rangle=4
\quad\Longleftrightarrow\quad
P=\alpha\mathbf F_{16},\ U\subseteq\beta\mathbf F_{16}
\]
for some nonzero α,β; dimension five never occurs. All other products have dimension at least six. Here U is any three-dimensional binary subspace and PU denotes products, with brackets denoting their binary span. Hence a=8−dim⟨PU⟩≤2 and dim D_U≤6 for every non-subfield scalar bottom. The saturated-flag inequality places **no constraint** on those pencils and cannot establish their nonexistence.

A self-contained finite certificate, avoiding any external product-space inequality, is [scalar_product83.cpp](../sims/scalar_product83.cpp). Work with the polynomial field modulo x^8+x^4+x^3+x+1, checking inverses by x^255=1 for each nonzero x. Scale P and U independently to contain 1; product dimension is unchanged. The normalized P are the 11,811 three-spaces in the quotient by <1>. The checker enumerates their unique reduced echelon bases with increasing least pivots, arbitrary larger nonpivot coefficients, and zero entries at all other pivots. Each normalized U has a basis (1,u,v), with u∉<1> and v∉<1,u>; there are exactly 24 ordered such pairs per U. If dim⟨PU⟩≤5, both spans P+uP and P+vP have dimension at most five. Precompute this necessary test for every u and exhaust every eligible ordered pair, checking the actual dimension by binary elimination. No pair of low dimension is pruned. Counts:
- 11,790 normalized P with stabilizer size 1, 20 with size 3, one with size 15.
- 14,568 eligible ordered pair tests, precisely 7 normalized pairs (P,U) of product dimension four, no pair of dimension five; the 7 all have P=F16 and U⊂F16.
- Full 97,155 three-space check for P=span(1,2,4,8): product dimension 4,5,6,7,8 counts (0,0,255,3060,93840). For P=F16 the counts are (255,0,0,0,96900); for P=span(1,188,2,99) (a non-subfield F4-linear P), (0,0,1275,0,95880).

These are bottom-pencil examples and exact algebraic product counts, not AU representations. In particular the first example contradicts any assertion that every scalar bottom necessarily has at least 255 saturated three-spaces. The earlier claimed proof/source link was not available at the checked main revision, so no claim of reviewing its manuscript is made. The other pinned, genuinely restricted scalar-bottom exclusion results remain unchanged.

## 3. A common marked transport for arbitrary output U, including noninvariant saturated U

Keep a,b,H,U as in §1. Put Q=V/H. Let L be the actual top evaluation of C_H on X, so dim L=3+b−a, and let Lbig be the space of all top evaluations of C having image in H. By top annihilator duality dim Lbig=15−8+b=7+b. Let B be projected W on P into Q, dim B=8−a. The projected-bottom map for actual top t∈Lbig induces a linear isomorphism
\[
\psi:Lbig/L\longrightarrow \operatorname{Hom}(P,Q)/B.
\]
To see this, choose a lift c∈C with top t and take projected bottom modulo B. Changing c by W changes no coset; zero projected-bottom coset is equivalent, after subtracting W, to c∈C_H, so the kernel is L. Both spaces have dimension 4+a. In particular this is a single simultaneous transport, not independent choices for the seven directions.

For x∈X\{0}, write Y_x=x^⊥⊂X* (dimension two), C_x for the shortening on G/<x>, Lbig_x={t∈Lbig:t(x)=0}, ε_x=dim(L∩Lbig_x). Project T onto Y_x, a rank-two-only eight-space, and let T'_x be the part of this projected top dual supported in U. Put b_x=dim T'_x. Equivalently, if T has normalized operators A_y, then b_x=dim∩_{y∈Y_x\{0}} A_y^−1 U; consequently b≤b_x≤3. The top-annihilator formula gives dim Lbig_x=10−8+b_x=2+b_x. Set J_x=ψ((Lbig_x+L)/L); its dimension is 2+b_x−ε_x. Distinct Lbig_x have zero intersection because top evaluation on every two-space of X is bijective onto V² (extend to a nonexceptional ground three-space). In the quotient, pairwise intersections have dimension at most dim L−ε_x−ε_y.

For each nonzero line e of Q, write E=e^⊥≤U and
\[
a_E=\dim\bigcap_{\lambda\in E\setminus0}K_\lambda,\quad
u_{x,e}=\dim(T'_x\cap\operatorname{Hom}(Y_x,E)).
\]
Each nonzero word of T'_x has rank two and a unique plane carrier, so Σ_e(2^{u_{x,e}}−1)=2^{b_x}−1.

Let M_e be the image of Hom(P,e) in Hom(P,Q)/B. Its dimension is 4−a_E+a, since B∩Hom(P,e) has dimension a_E−a. Let D_x be projection of C_x to Q; its dimension is 16−a−ε_x. In the dual of D_x, all nonzero words of rank at most two are rank two supported on Y_x, as follows from surjective evaluation of C_x on every nonexceptional two-space of G/<x>. Thus those with image in E are exactly the indicated T'_x subspace. Annihilator duality in the 6-by-3 rectangle gives
\[
\dim(D_x\cap\operatorname{Hom}(G/\langle x\rangle,e))
 = 4-a-\epsilon_x+u_{x,e}\ge0.
\]
The top-projected-zero part of D_x modulo B is precisely J_x. Any representative of an element of J_x∩M_e can be taken to lie in Hom(P,e), because all of B is in that top-projected-zero part. Therefore
\[
\boxed{a+\epsilon_x\le4+u_{x,e},\qquad
\max(0,2+b_x-\epsilon_x-a_E)\le
\dim(J_x\cap M_e)\le4-\epsilon_x+u_{x,e}-a_E.}
\]
The lower bound is the ambient dimension inequality. These formulas are necessary conditions for all U, no top invariance used.

If a=4, all a_E=4; B has dimension four and every nonzero word of B rank three (all K_λ for λ∈U\0 agree). Thus the seven M_e are four-spaces in an eight-space, pairwise disjoint, and the bound is dim(J_x∩M_e)≤u_{x,e}−ε_x. For b_x=3, every u_{x,e}=1: the projected top code has dimension 6−b_x and its intersection with Hom(X/<x>,e) has dimension 2−b_x+u_{x,e}≥0, and the sum identity forces equality. In this case every projected rank-one word has zero projected top, so dim(J_x∩M_e)=1−ε_x exactly. If ε_x≥1, the inequality for all seven e forces b_x=3 and ε_x=1 (there are only 2^{b_x}−1≤7 words available).

### Noninvariant saturated flags (b=1 or 2)

For a=4, b=1 gives L=0. All seven J_x are pairwise disjoint, dim J_x=2+b_x≥3. If one b_x=3, then its J_x has dimension five, so all other b_y=1 by disjointness. Each b_y=1 shortening meets at most the single M_e marked by the carrier of the restriction of the unique T_U word.

For b=2, L is a line generated by a top word t of rank two or three. The seven inverse-image spaces A_y^−1 U have dimension three and contain the common two-space of T_U parameters. Two distinct such spaces intersect in exactly that common two-space. If two inverse spaces are equal, the third on their Fano line is equal as well, by additivity in y. There cannot be two such Fano lines, since they intersect and their union spans X*, contradicting b=2. Thus either all b_x=2 or exactly one b_x=3. If t has rank two, its unique kernel point x0 has ε_x0=1 and necessarily b_x0=3. The space J_x0 is a four-space avoiding all seven M_e and is disjoint from all other J_y; those six are four-spaces, pairwise intersection dimension at most one. If t has rank three, all ε_x=0. When a b_x=3 occurs, J_x is dimension five, every other J_y is dimension four, and their intersections have dimension exactly one by the ambient lower bound and the upper bound dim L=1. In all cases for b=2 no nonzero quotient point can belong to three distinct J_x: a quotient fiber has just two elements, and the original Lbig_x are pairwise disjoint off zero.

For every ordinary b_x=2 in this b=2 case, the carrier marks are particularly rigid. Normalize the two-dimensional T_U by one of its full-rank words to span(I,A) on a three-space. A,A+I are invertible, so A is irreducible cubic. The three nonzero T_U words restricted to Y_x have distinct carrier planes (a nontrivial quotient of I,A,I+A has no invariant plane). Identifying the space with F8, the three marked lines e are a scalar multiple of {1,α^−1,(1+α)^−1}, using a compatible trace identification. They are not a line of the actual Fano plane, since 1+α^−1+(1+α)^−1≠0. They form a cyclic (7,3,1) difference set: for either irreducible cubic the exponent set in the cyclic group is {0,6,4} or {0,6,2}; their six nonzero ordered differences are all distinct. Thus the seven possible ordinary mark triples (before omitting a possible exceptional x) have pairwise intersection exactly one. Each ordinary J_x can meet M_e only in these three marks, each in dimension at most one.

This gives a concrete finite coherent marked-packing target for noninvariant saturated U rather than only a rank total. It does not exclude every saturated flag. The scalar-pencil result shows that non-subfield scalar bottoms lie outside this saturated regime, so this reduction must not be used as a proof of scalar-bottom nonexistence.

## 4. Reproduction and status

Compile and run the complete exact C++17 certificate, assertions enabled:

    g++ -O3 -std=c++17 scalar_product83.cpp -o /tmp/scalar83
    /tmp/scalar83

The analytic dimension and transport proofs above do not depend on sampling. [SaturatedFlags83.lean](../sims/SaturatedFlags83.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, checks the ten specified scalar integer consequences and count arithmetic (standard axioms only); the vector-space arguments and C++ completeness are not kernel-formalized. Both local checks passed. Independent review and scoped priority pending. The next step is to exploit the simultaneous rank-one marks and bottom-parameter structure, not to rerun previously completed invariant-four or scalar-lift restricted censuses.
