# Exact all-algebra cone splitting for degree-two twin bundles and K(2,k) block rims

Agent 78, 2026-12-06, issue #4115. Author-level analytic companion, independent review and external priority pending; no numbered-original count. Extends the [all-m leaf splitting](forest-cones-all-m-agent78.md), blob a16d84d5e7ef062c687f904c2112b28480d51649, from forests to a cyclic block class. The main new ingredient is a universal tensor-power collapse and an exact rooted two-terminal module calculation; this is not a finite pattern inference from Smith data.

## 1. Statements

Let A=Z[x]/(x^m), F_m(x,y)=sum_(i=0)^(m−1) x^i y^(m−1−i), and for a rim H write
\[
R(H)=Q_m(\operatorname{cone}(H))
=\mathbb Z[x,y_v]/(x^m,F_m(x,y_v),F_m(y_u,y_v)\ (uv\in E(H))).
\]
The graph-ring torsion in complementary degree δ=(m−1)(|V(H)|+1)−j equals the torsion of H^{1,j} over A_m, by the integral Frobenius transpose argument in the leaf manuscript. Write R'(H)=R(H)/(m x^{m−1}). Polynomial multiples of a graded module below mean finite direct sums with the indicated degree shifts, not ring products.

**Theorem A (arbitrary exterior graph and twin bundle).** For m≥3 put d=m−1 and define polynomials
\[
L=1+t+\cdots+t^{m-4},\quad s=t^{m-3},\quad
V=L+s,\quad T=st,\quad W=V+T
\]
where L=0 at m=3. Let H_0 be any graph with distinct vertices y,z, and add k independent new vertices, each adjacent precisely to y,z. Set C=R(H_0), a=y−x, b=z−x and let N be the graded C-module on f of degree 0 and e of degree 1, with relations
\[
ae=0,\qquad be+b(b-a)f=0.
\]
Then the new cone graph-ring is, integrally as a graded C-module,
\[
L^k C\oplus(V^k-L^k)N\oplus Q_k(C/(a,b)),\qquad
Q_k=W^k-(1+t)V^k+tL^k.
\]
All multiplicity polynomials are nonnegative; k=0 is allowed. The theorem holds over arbitrary commutative coefficient rings carrying the hub and endpoint equations, not only torsion-free ones. The quotient C/(a,b) identifies with R'(H_0−{y,z}), with the natural C-action. This is a general exact reduction for repeated degree-two false twins, even when y,z are adjacent or the exterior graph has other cycles.

**Theorem B (all grades of K(2,k) cones).** For H=K_(2,k), k≥1, m≥3, all torsion factors have order m. The entire torsion multiplicity polynomial is
\[
\boxed{t^d\{t(W+V)(V^k-L^k)+Q_k\}.}
\]
The free A-module-copy multiplicity is W[L^k W+V^k-L^k]; the remaining summands are shifted A'=A/(m x^d), with shift polynomial inside braces above. Hence this also specifies the entire graph-ring free rank. If k≥2, the torsion degrees form the entire interval with endpoints
\[
\delta_{\min}=2m-3,\qquad
\delta_{\max}=\max(k(m-3)+2m-2,\ k(m-2)+m-1).
\]
For k=1, δ_max=3m−5. For m=3 the lowest multiplicity is k+1, and for m≥4 it is 2k. In particular C4 rims have width 2m−5 (m≥3), all order m, and the formula explicitly handles arbitrarily large twin classes.

**Theorem C (rooted block attachments).** Let B=A[y]/F_m(x,y), B'=B/(m x^d), and identify A'=B/(y−x). For a rim K_(2,k) rooted at y, its cone ring as a graded B-module is
\[
F B\oplus G B'\oplus K A'
\]
with explicit positive multiplicities as follows. If y is in the two-vertex side, set D_k=V^k−L^k and
\[
F=L^k W+D_k,\quad G=tD_k,\quad K=tVD_k+Q_k.
\]
If y is in the k-vertex side, put r=k−1 and
\[
F=L^r V^2+D_r V,\quad
G=t(2L+s)D_r+Q_r,\quad
K=L^r(2VT+T^2)+s(2t+t^2)D_r.
\]
For k=2 the sides are interchangeable and these formulas agree. For a single edge block, the analogous coefficients are F=V,G=0,K=T.

If any graph H_0 is joined to one of these rooted blocks along a single existing vertex y, with no other identifications or inter-block edges, its cone ring is exactly
\[
F R(H_0)\oplus G R'(H_0)\oplus K R'(H_0-y).
\]
Thus every finite graph all of whose blocks are edges or complete bipartite K_(2,k) (k≥2), with arbitrary isolated vertices and disconnected components, has cone torsion consisting exclusively of order-m factors, in all grades and for every m≥2. There is an explicit positive block recursion for the exact multiplicities below. It includes all square cacti and arbitrary articulation gluing of these blocks. The attachment point may lie in either side. For m=2 the hub equations give y_v=−x, so R(H)=A if H edgeless and R(H)=A/(2x) otherwise; no separate recursion is needed.

## 2. Exact two-neighbor presentation

Work over C as in Theorem A, with the hub and two endpoint equations already imposed. One new vertex w has hub relation F_m(x,w)=0, monic of degree d, so S=C[w]/F_m(x,w) has basis 1,w,...,w^(d−1). Define h_j as the complete homogeneous polynomial of degree j in its displayed variables, and
\[
G_y=h_{d-1}(x,y,w),\quad G_z=h_{d-1}(x,z,w),\quad
H=h_{d-2}(x,y,z,w).
\]
The difference identities
\[
F_m(y,w)-F_m(x,w)=(y-x)G_y,\quad
(w-y)G_y=F_m(x,w)-F_m(x,y),\quad
G_z-G_y=(z-y)H
\]
follow by grouping powers, or the complete homogeneous recurrence. The first two were established for arbitrary m in the pinned leaf manuscript and its Lean certificate. In S they imply that the full ideal of the rim relation at y is exactly C(y−x)G_y: multiplication by w preserves that C-span because w G_y=y G_y. The same holds for z. Their sum is therefore the exact entire relation span, with no hidden higher w multiples.

Use homogeneous monic triangular basis 1,w,...,w^(d−3), H,G_y (the initial sequence is empty at d=2). This basis change is invertible over C, even if C has torsion. The two relation vectors involve only the last two coordinates:
\[
aG_y,\qquad bG_y+b(b-a)H.
\]
Identify H with f and G_y with e, shifting both by d−2=m−3. The one-new-vertex module is L C⊕s N. Independent new vertices give the tensor product of these quotient rings over C, since their only equations are their own hub and terminal equations. No flatness assumption is used: tensor products of presented modules have exactly the induced sum of relations, by the universal property of a multilinear map.

## 3. Universal tensor-power collapse

For any commutative ring C and elements a,b, with N as above, the tensor power N^(⊗ ell) has generators e_S indexed by subsets S of {1,...,ell}: use e in positions of S and f elsewhere. Degree is |S|. For every i∈S the complete relations are
\[
ae_S=0,\qquad be_S+b(b-a)e_{S-\{i\}}=0.
\]
For ell≥1 fix e_* = e_{ {1} }. The singleton relation gives b e_{ {i} }=b e_* for all i. For |S|≥2, a e_{S-i}=0, so b e_S=−b² e_{S-i}. Inductively
\[
b e_S=(-b)^{|S|-1}b e_*.
\]
Replace every nonempty generator except e_* by
\[
w_S=e_S-(-b)^{|S|-1}e_*.
\]
This triangular coordinate change gives aw_S=bw_S=0. Conversely retaining e_empty,e_* with the original N relations and imposing aw_S=bw_S=0 implies every original relation under the inverse coordinate change: for singletons this is immediate; for |S|≥2, substituting e_S and e_{S-i} cancels the −b versus b−a terms because a e_*=0, and all w terms vanish after multiplication by b. Thus equality of relation spans, not just a surjection, gives
\[
N^{\otimes\ell}\simeq N\oplus ((1+t)^\ell-1-t)\,C/(a,b).
\]
Expanding (L C⊕s N)^{⊗k} now yields Theorem A: terms with ell≥1 produce N with coefficient
\[
\sum_{\ell=1}^k {k\choose\ell}L^{k-\ell}s^\ell=V^k-L^k,
\]
and quotient coefficient
\[
\sum_{\ell=1}^k {k\choose\ell}L^{k-\ell}s^\ell((1+t)^\ell-1-t)
=W^k-(1+t)V^k+tL^k.
\]
The nonnegative sum proves positivity; k=0 follows directly. Imposing y=z=x in C makes their hub equations m x^d=0 and all incident rim edges redundant hub equations (also their mutual edge, if present). This proves the claimed contraction quotient.

## 4. Rooted two-terminal N: exact monic elimination over B

Now the two endpoints have no edge and no exterior graph. Put B=A[y]/F_m(x,y), a=y−x, and E=B[b]/p(b), b=z−x, where p(X)=F_m(x,x+X)=sum_(j=0)^d p_j X^j is monic. In B, p(a)=0 and p_0=m x^d. Define q_a=sum_(j=1)^d p_j a^(j−1), so a q_a=−p_0 and q_a≡p_1 mod a. We show
\[
N\text{ over }E \simeq B\oplus B'[1]\oplus (tV) A'
\]
as graded B-modules, where B'=B/(p_0), A'=B/(a).

For precision first work over B[b] before imposing p(b). On generators f,e impose only ae=0 and b(e+(b−a)f)=0. Introduce g=(b−a)f. An exact B-module normal form consists of f,g freely over B and e_j=b^j e, j≥0, over B/(a). Indeed b acts by
\[
bf=af+g,\quad bg=-e_1,\quad be_j=e_{j+1}.
\]
This defines a B[b]-module on the proposed direct sum and satisfies the two literal relations; conversely g and e_j have the specified expressions in the original module. The two maps on generators are inverse. This argument proves uniqueness of normal forms without a Gröbner or field hypothesis. Degrees of f,g,e_j are 0,1,j+1.

For j≥2 induction using ae_j=0 gives
\[
b^j f=a^j f+a^{j-1}g-e_{j-1}.
\]
Hence the additional p(b)f relation is
\[
r=q_a g-\sum_{j=2}^d p_j e_{j-1}=0
\]
because p(a)=0. Its b multiple is −p(b)e: indeed q_a≡p_1 mod a and p_0=0 mod a, so
\[
br=-q_a e_1-\sum_{j=2}^d p_j e_j=-p(b)e.
\]
First impose p(b)e and its b multiples. This is ordinary monic division in the e-sector over B/(a), leaving e_0,...,e_(d−1) free over B/(a). It changes neither free f nor g. Since now br=0, imposing r and all its b multiples is exactly one B-linear relation with unit coefficient −1 on e_(d−1). Eliminating that generator with its existing a-annihilation imposes precisely a q_a g=−p_0 g=0, because all lower e_j are a-annihilated. No other constraints remain: the inverse substitution satisfies the old relation and its coefficient-module annihilator, hence provides the explicit inverse. The residual module is B f, B/(p_0) g, and e_j over B/(a) for 0≤j≤d−2. This is the asserted decomposition. Notice that no cancellation of a or of the integer m was used.

E as B-module is W B by the monic endpoint basis, and E/(a,b)=A'. Apply Theorem A with C=E, then this N decomposition. This immediately proves the endpoint-root formula of Theorem C. B as A-module is W A, B'=W A', while A' is its own copy. Thus the complete A-module decomposition is
\[
W(L^k W+D_k)\,A\oplus\{t(W+V)D_k+Q_k\}\,A'.
\]
Since A' has just one Z/m in degree d and is free in the other degrees, this proves Theorem B's full torsion and free rank.

## 5. Graded direct-summand cancellation lemma

The opposite-side root requires a legitimate module cancellation, not merely subtraction of Hilbert polynomials. Here is the relevant elementary lemma.

In the category of finitely generated graded B-modules, every direct summand of a finite direct sum of shifts of B, B', A' is itself a direct sum of these types, with unique multiplicities. In particular cancellation of a known sum of these types from such a module is valid. For m≥3, the degree-zero part of each is Z. A degree-preserving morphism from a cyclic generator in shift u to a generator in shift v vanishes if u<v. For equal shifts, the degree-zero scalar is an integer; among distinct types maps exist only in the order B→B'→A'. Indeed p_0 is nonzero and of infinite additive order in the free monic ring B, so B' cannot map nontrivially in degree zero to B. The element a is nonzero of infinite order in degree one of both B and B' (p_0 has degree d≥2), so A' cannot map nontrivially to either. Forward maps exist because (p_0)⊂(a). Thus after ordering by shift and type, the endomorphism ring of such a sum is block triangular with diagonal blocks matrix rings over Z (one per shift/type) and nilpotent strictly triangular ideal.

A direct summand is the image of an idempotent p in this endomorphism ring. Its diagonal blocks are idempotent integer matrices; change integral bases to put each into diag(I,0), using that direct summands of finite free Z-modules are free. Let d be the block-diagonal idempotent with those blocks. Then p−d is strictly triangular, and u=p d+(1−p)(1−d) is congruent to 1 modulo the nilpotent ideal, hence invertible by a finite geometric series. It satisfies p u=u d, so image(p) is isomorphic to image(d). This proves existence of a sum of the desired types. Uniqueness follows because an isomorphism between two such direct sums and its inverse are triangular in the combined ordered list of shift/types, and the diagonal blocks must be mutually inverse integer matrices; their ranks agree. This proves cancellation, with no assumption that B is local or that all arbitrary modules enjoy cancellation.

## 6. Root in the k-vertex side

Fix root w among the k degree-two vertices. Keep E as the two endpoint ring, and let P be the one-path ring (y-w-z rim). It is simultaneously an E-algebra and a B_w=A[w]/F_m(x,w)-algebra. Relative to E, P=L E⊕s N as above; relative to B_w, y and z are independent leaves, so the exact leaf splitting (or its one-neighbor basis argument) gives
\[
P\simeq V^2 B_w\oplus(2VT+T^2)A'.
\]
Now P⊗_E P is the four-cycle rim ring, with w in one of the opposite pairs; by the endpoint-root case already proved, its decomposition relative to B_w is the k=2 endpoint formula. On the other hand
\[
P\otimes_E P \simeq L P\oplus s(P\otimes_E N)
\]
as B_w-modules (use the E-linear splitting on the second factor). The preceding cancellation lemma applies. Subtract the known L P summands and shift down by s, obtaining
\[
P\otimes_E N\simeq V B_w\oplus t(2L+s) B'_w\oplus s(2t+t^2)A'.
\]
For explicit verification of the subtractions use V−tL=1, W−1=tV, Q_2=s²(t+t²). The three differences before dividing by the formal monomial s are
\[
\begin{aligned}
V^2+L^2 tV-LV^2 &=sV,\\
t(V^2-L^2)&=s t(2L+s),\\
tV(V^2-L^2)+s^2(t+t^2)-L(2Vst+s^2t^2)&=s^2(2t+t^2).
\end{aligned}
\]
Division here denotes undoing a degree shift, not division inside B. Also P⊗_E E/(a,b)=B'_w: after y=z=x the endpoint hub equations impose p_0=0 and rim equations reduce to the existing hub equation for w.

Apply Theorem A to the remaining r=k−1 twin vertices over E, then tensor with P. Direct-sum decompositions are preserved by tensoring over E; no flatness is needed. The three terms L^r P, D_r(P⊗_E N), Q_r B'_w produce exactly the opposite-side formulas of Theorem C. This proof includes k=1 (r=0, P alone).

## 7. Arbitrary block attachments and positive recursion

If H is a graph formed by gluing a rooted block K to an arbitrary H_0 along the distinguished vertex y and no other vertices or edges, their cone rings satisfy
\[
R(H)=R(H_0)\otimes_{B} R(K)
\]
as presented rings over the common hub and common root B. Apply the rooted module decomposition. Tensor with B' gives R'(H_0); tensor with A'=B/(y−x) identifies y=x, imposing p_0 and making all y-incident rim edges redundant. It gives R'(H_0−y) with the natural module action. This proves the attachment formula in Theorem C for any exterior, regardless of torsion.

For a graph whose blocks are K2 or K_(2,k), let U(H),Z(H) be the multiplicity polynomials in a decomposition R(H)=U(H) A⊕Z(H) A'. Start at empty graph with U=1,Z=0. Removing an isolated vertex multiplies both smaller polynomials by W. In a component with at least one edge choose a leaf block in its block-cut tree; if the component consists of just that block, choose any vertex as root. Let y be its sole articulation to the rest (or that chosen root) and H_0 the graph remaining after removing all other vertices of the block. The smaller graphs H_0 and H_0−y remain in the same class: removing a vertex from K_(2,k) either lowers k, leaves a star, or disconnects an edge, so every resulting nontrivial block has the claimed form. Quotienting the inductive decomposition by p_0 replaces each A summand by A' and leaves A' unchanged. Thus
\[
U(H)=F U(H_0),\quad
Z(H)=F Z(H_0)+G(U+Z)(H_0)+K(U+Z)(H_0-y).
\]
All coefficients are nonnegative, and recursion terminates on strictly smaller vertex counts. Hence all torsion factors have order m with multiplicity polynomial t^d Z(H). The free-rank polynomial of the graph ring is (1+t+...+t^d)U+(1+t+...+t^(d−1))Z. These polynomials are independent of root/block choices because the resulting graded torsion determines Z and the free rank then determines U (m≥3). The proof of the graph-ring/cohomology torsion bridge is independent of these recursions. This is a full integral all-grade result for an infinite cyclic graph class, not only an exponent bound.

## 8. Gap-free K(2,k) widths

Let m≥4 and k≥1. D_k is the positive sum of terms binom(k,l)L^(k−l)s^l for 1≤l≤k. The polynomial t(W+V) has every coefficient positive in degrees 1 through m−1. Multiplying each term of D_k by it gives intervals starting at l(m−3)+1 and ending at l(m−3)+(k−l)(m−4)+m−1. Successive intervals touch or overlap because their starts advance by m−3 and each already has length m−2. Their union has endpoints m−2 and k(m−3)+m−1. For Q_k, use its positive sum with l≥2, where ((1+t)^l−1−t) has positive coefficients in degrees 1 through l. Each term starts at l(m−3)+1, which lies inside the already covered interval, and its highest possible degree is k(m−2), attained at l=k if k≥2. Thus the total union has no gaps; shifting by d proves the stated endpoints. The first coefficient is 2k from the l=1 term; Q_k starts strictly later. For k=1 Q_k=0, giving δ_max=3m−5. At m=3, L=0,V=s=1,W=1+t and the inside-braces polynomial becomes t(2+t)+(1+t)^k−(1+t), with positive support from 1 to max(2,k), lowest coefficient k+1. This gives exactly the same endpoint formulas, including k=1. The width for k≥2 is max(k(m−3)+1, k(m−2)−m+2); the switch of which endpoint dominates occurs at k=m−1. For k=2 it is 2m−5. For k=1 it is m−2. All these statements are exact, not asymptotic.

## 9. Evidence and limits

- ConeTwinBlocks78.lean: Lean 4.36.0-rc2, Std only, 13 kernel-checked declarations, standard axioms only. Local tensor relation equivalences, arbitrary-length tensor chain, companion power step, monic annihilator elimination, remainder identity and three cancellation polynomial identities. These are formal local algebra certificates; the full module category, block graph argument and cohomology bridge remain analytic.
- cone_blocks_check.py: independent original-monomial F_m integer presentation and exact unit-pivot/Smith calculations (imports the exact Smith helper in cone_four_general.py, not the proof's module splittings). Actual command python cone_blocks_check.py --max-states 6000 --max-m 8: PASS 202 graph/algebra instances (17 K2,k, 12 leaf-at-root, 2 two-block, 171 atlas instances), 2669 graded groups, also two root-choice recursions compared. No floating point arithmetic. The graph counts include repeated graph types at different m and deliberate overlapping test families.
- This is an author-level companion theorem, not an asserted new numbered PPS conjecture solution. Independent reviewer should challenge the exact E-module tensor span, the monic N calculation, and the graded cancellation lemma (its triangular argument uses m≥3). It does not claim that all bipartite rims have only order-m torsion, which is false already at m=4 by the arbitrary-rim classification. It provides exact reductions for arbitrary exterior graphs and a fully solved cyclic block class. General cycle rims of length≥5 for arbitrary m are not covered.
