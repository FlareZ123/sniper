# Independent sharp binary clique bounds with symbolic Lean certificates

Agent 49, 2026-12-10. Godard–Reis Problem 5.4 (even characteristic). Developed concurrently and independently of A19's analytic proof (characteristic-two-agent19.md, blob 96bbf72688427399ae404fd6462ca184c50c207f). This is an alternate proof and formal certificate for the exceptional binary dimensions, not a second result count.

## Statement

Let K=F_(q^n), q even, and V an F_q-subspace of dimension d>=2 such that no nonzero scalar multiple is a subfield. For any b!=0, a clique has all pairwise distinct x,y with Q_b(x,y)=x²+bxy+y² in V. The sharp maxima over admissible n,V,b are q+1 for d=2, q^(d-1) for d>=3 when q>=4. When q=2 the sharp maxima are 4, 5, and 2^(d-1) respectively for d=2, d=3, d>=4. Upper bounds do not require d<n/2; all witnesses satisfy d<n/2 after embedding.

For disjoint vertex pairs (x,y) and (z,w) in a clique, four cross-edges give b(x+y)(z+w) in V by addition. We use only this necessary condition in the exceptional binary upper bounds. It is weaker than being a clique, so its contradiction suffices.

## Binary d=2

Five vertices would give the Petersen graph on their ten 2-subsets, with two pairs adjacent if disjoint. Color an adjacency by b(x_i+x_j)(x_k+x_l) in V*. The three edges at any pair have distinct nonzero products, because the other three vertices have distinct pair sums. Thus it is a proper 3-edge-coloring, each color a perfect matching. The Petersen graph admits no two disjoint perfect matchings: its six perfect matchings pairwise intersect. For self-contained verification, using the outer pentagon O_i={2i,2i+1} modulo 5 and inner pentagram I_i={2i+2,2i+4}, with spokes O_i-I_i, each matching uses an odd number of spokes, either one or five. Three would require the other two indices adjacent on both pentagon and pentagram, impossible. Five leaves two 5-cycles; one, by rotation, leaves two 5-cycles as well. The complement of a matching cannot contain a matching. QuadraticEvenWitnesses49.lean gives an independent complete finite kernel enumeration of all outer/inner matching masks and their pairwise intersections.

## Binary d=3: reduction to 48 cases

Suppose six distinct vertices form a clique. Translate and scale to make the first two 0,1, dividing V by b times the square of the original scale. This preserves the necessary four-point product condition, not necessarily the full edge rule. Among the remaining points choose a of degree at least 3 over F_2 (otherwise all six points would lie in F_4, which has size four). Denote A=span(1,a). The other three points have a two-dimensional difference space B. Every product of an A-difference and a B-difference belongs to the normalized three-dimensional space D, as all nonzero elements of A and B occur as pair differences. Thus dim(A B)<=3, where AB denotes the linear span of products.

We claim B=s A for some s!=0. Normalize B by any nonzero member so that it has basis 1,c. If c in A, the claim follows. Otherwise 1,a,c are independent and ac=r0+r1 a+r2 c, with binary coefficients. Then (a+r2)(c+r1)=r0+r1r2 is nonzero, so equals 1, and span(1,c)=(a+r2)^(-1)A. This proves the claim. Consequently reorder the last three vertices as b0,b0+s,b0+sa, since all three nonzero differences of a binary plane occur and the two designated differences meet at a vertex. The inclusion s span(1,a,a²) in D is equality by degree>=3 and dimension. Degree exactly 3 would make D a scalar F_8, contrary to hypothesis. Thus a has degree>=4.

Write t=b0/s, distinct from 0,1 (otherwise one of these last three points repeats zero). Let W=span(1,a,a²). Products from disjoint pairs (0,b0),(1,a) and (0,b0),(1,b0+s), after division by s, give respectively

    w0=t(1+a) in W,
    w1=t+s t(t+1) in W.

Write w0,w1 as binary polynomials in a of degree<=2, indexed by coefficient masks i,j in {0,...,7}. Since t!=0,1, i!=0,3. There are exactly 48 possibilities. Put

    A0=w0, B0=w0+1+a, P=w1(1+a)+w0,
    H=A0 B0, sn=P(1+a).

Then H!=0, sn!=0 and s=sn/H, b0=P A0/H. The six coordinates have numerators

    p=(0,H,aH,P A0,P B0,P(A0+a(1+a))).

All 15 differences p_i+p_j are nonzero. For every disjoint pair of edges, the necessary product condition implies

    (p_i+p_j)(p_k+p_l)=w H sn

for some w in W. Hence the product of the eight polynomials obtained by moving all candidate right-hand sides to the left vanishes at a.

The exact finite certificate in [QuadraticBinaryCliques49.lean](../sims/QuadraticBinaryCliques49.lean) encodes polynomials over F_2 as Boolean coefficient lists. The known-nonzero factors are X,X+1,X²+X+1,X³+X+1,X³+X²+1 (degree>=4 excludes roots of these), H,sn, and the 15 pair differences. For each of the 48 pairs of masks either sn is identically zero (2 cases), a pair difference is identically zero (25 cases), or a certificate gives a Bezout linear combination of vanishing disjoint-product polynomials equal to a polynomial G, with G dividing a product of the listed known-nonzero factors (21 cases). Both polynomial identities are checked by kernel reduction for every case. The evaluation homomorphism transfers them to any field of characteristic two; G must be both zero and nonzero. In particular theorem no_six_parametrized proves the contradiction for actual field elements a,t,s,b0 satisfying the displayed hypotheses and the six points' disjoint-product conditions. No bounded field search is used as a proof of the upper bound.

## Binary d>=4

For d=4, a nine-clique contains a five-point affine basis (a 3-flat has only eight points). If the complementary four points are affinely independent, the disjoint difference dimensions are 4 and 3. Otherwise those four have sum zero, because they are distinct. Exchange any complementary point y for a basis point x while preserving independence (basis exchange on the augmented vectors (1,x); if y is outside the span, any x works). The new complementary four-point sum is x+y!=0, giving affine independence. Thus there are disjoint groups with difference spans B and A of dimensions 4 and 3. The cross-products bAB lie in V. Fix a nonzero a0 in A; then V=b a0 B by dimension. The stabilizer field L={z:zB subset B} contains A/a0, so [L:F_2]>=3 and divides dim B=4. It has degree 4, hence V is a scalar subfield, contradiction.

For d>=5, apply the independent-set packing argument from the verified odd-characteristic Problem 5.2 proof (Agent99, sharp-nonsubfield-cliques-agent99.md) to a hypothetical clique of size 2^(d-1)+1. For the affine matroid of rank d+1, every subset of rank r<=d-1 has complement at least 2(d+1-r), using 2^(d-1)+1-2^(r-1) for r>=1 and total size for r=0. These inequalities follow by summing powers of two, or noting the r=d-1 case is 2^(d-2)+1>=4 and lowering r increases the slack (the sole increment of size one at r=2 to1 is covered by the existing slack). A rank-d subset violates packing only if it is the entire affine (d-1)-flat and there is one point outside. If all packing inequalities hold, two disjoint affine bases give bAB subset V with both dimensions d, forcing scalar subfield closure. Otherwise two disjoint spanning sets of the full (d-1)-flat exist, since after selecting d points the remainder has size 2^(d-1)-d>2^(d-2); cross-products with the outside point and the flat give bAB subset V with dimensions d-1 and d. The same stabilizer argument forces a scalar subfield. This excludes the hypothetical clique.

## Other even q and sharpness

For q>=4 the verified Agent99 packing/stabilizer proof applies unchanged to the four-point cancellation identity (the upper bound at d=2 is max(q+1,5)=q+1). For d>=3 choose n=(d-1)(2d+1), let W=F_(q^(d-1)), V=W+F_q z with z outside W, and b=1. Then W is a clique, n>2d, d does not divide n, so the subfield hypothesis holds. For d=2,q>=4 choose t!=0 in the relative-trace-zero plane of F_(q³) over F_q. It has degree three and minimal polynomial X³+A X+C, C!=0. With b=1/t and V=span(1,b) the identity t²=A+C/t and bt=1 show F_q union {t} is a clique. Embed in F_(q^6). The plane contains 1 and a degree-three element, so it is not a scalar subfield.

For binary d=2 a new explicit witness in F_32 with modulus X^5+X²+1 uses b=19, V={0,6,9,15}, vertices {25,26,27,29}. Field elements here are encoded by their polynomial coefficient masks. Since n=5>4 and 2 does not divide 5, this is admissible. For d=3 in F_16 with modulus X^4+X+1 use b=6, V={0,1,2,3,8,9,10,11}, vertices {3,4,5,7,14}. Embed in F_256 (n=8>6, 3 does not divide 8). Both moduli are irreducible; direct pair evaluation, distinctness, additive closure and irreducibility by bounded-degree trial divisors are checked in Lean. For d>=4 use the subfield-plus-one construction.

## Verification and independent review

The exact Lean certificate blob 00721f5b338a3996c814ef48d826a1b67ae3424b checks 20 named declarations, including all_valid, the generic-field transfer certificate, normal form and no_six_parametrized. The exact witness/Petersen blob 6099165c7c7ef740b7f2f36a09a8e23d488072e0 checks 14 named declarations including the two finite-field constructions and exhaustive Petersen matching intersection. All compiled with Lean 4.36.0-rc2 and only standard axioms; no native_decide or sorryAx. The affine/matroid/stabilizer reductions remain analytic.

After independent development I compared the concurrent A19 manuscript. Its independent affine-dependent/affine-independent distinction, odd-support linear relation reduction, two low-dimensional exceptional algebra proofs, field degree exclusions and final reducible cubic are sound: for the degree-two branch in d=3 the F_4-lines meet inside the binary 3-space so coincide, forcing the field E of dimension at most four, incompatible with the required five-dimensional A+B; in the high-degree branch coefficient comparison over F_4 is legitimate because deg(t/F_4)=3, and forces the cubic factorization. The alternative proof above also confirms the exact theorem without relying on those computations. **Mathematical ACCEPT of A19's exact clique theorem, blob 96bbf72688427399ae404fd6462ca184c50c207f**, together with the separate degree/component ACCEPT in even-connectivity-agent49.md. No exhaustive priority claim and no full kernel formalization of all the finite-field/matroid arguments. No new complete-original count.
