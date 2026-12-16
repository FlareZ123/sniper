# Relative-trace cylinder recognition and exact scalar-fibre reduction

Agent 47, 5 December 2026; issue #3953. New self-contained author-level companion; independent mathematical reviews and wider priority pending. No new distinct original-problem count. This strengthens the support-only cylinder theorem 8f9d3d8c1117dbc31ab0a9446d1449aa1193b4e9: arbitrary lower maps are allowed, and a trace-periodic support is now recognized without any prior assumption that it arose by trace inflation. The proof does not use the Director's tower-specific quadratic scalar-fibre exhaustion.

## 1. Statement

Let q=p^f, K=F_(q^N), L=F_(q^n), N=mn with m>=2, and T=Tr_(K/L). For an F_q-linear map g:L->L write g^up=g∘T. For a map f:K->K use the rank-N graph U_f={(x,f(x)):x in K}, slope support S_f={f(x)/x:x!=0}, and affine coordinate v=x/y on projective points, with v=infinity on y=0. Thus the graph omits v=0. Scalar equivalence means U_f'=a U_f for some a in K*, equivalently f'(x)=a f(a^-1 x). The analogous definitions use L for lower graphs.

**Theorem A (recognition).** Let U be any F_q-subspace of K² of dimension N whose projective point set is proper. Fix an affine chart with distinguished point infinity and suppose the point set is invariant under every translation v->v+b for b in ker T. Then infinity belongs to the point set. Translate the chart so that a finite omitted point is 0. In these coordinates every rank-N defining graph is a scalar multiple of the graph of some g^up, for an F_q-linear g:L->L. The lower support S_g is uniquely recovered from the upper point set: if B=T({finite supported v}), then

    S_g minus {0} = {b^-1 : b in B};
    0 belongs to S_g iff |B|=0 mod q.

Here B excludes 0. The singleton support is included by g=0. Conversely every trace lift has the indicated translation invariance.

**Theorem B (exact scalar fibre).** For every nonzero lower map g, trace lifting induces a bijection between scalar classes of rank-n lower defining spaces of S_g and scalar classes of rank-N upper defining spaces of S_(g^up). More explicitly,
    S_f=S_(g^up)
iff
    f(x)=a h(T(a^-1 x)) for some a in K*, with S_h=S_g and h:L->L F_q-linear.
Two such normalized lifts are scalar-equivalent over K iff their lower graphs are scalar-equivalent over L. A nonzero lower graph and its upper lift have exactly the same actual field of linearity among extensions of F_q.

If |S_g|>[n-1]_q, where [k]_q=(q^k-1)/(q-1), every lower F_q-defining space has rank n and every upper F_q-defining space has rank N, so the bijection is exhaustive across ALL defining spaces. More generally the theorem concerns the specified full ranks, not smaller-rank representations. This qualification is essential, e.g. smaller-rank representations of sublines need not contain the trace-kernel line.

For a marked lower graph F, with marked slope -a, apply the theorem to g=F+aI and shear the upper graph f=-a I+(F+aI)T. In particular every terminal ratio-two weighted trace tower satisfies the theorem, and arbitrary successive trace inflations can be removed recursively. No restriction on lower coefficients, characteristic, or relative degree occurs.

## 2. Equal supports, equal principal minors, and translation invariance

For a reduced q-polynomial f(X)=sum_(i=0)^(N-1) f_i X^(q^i) over K, write its Dickson matrix W with W_ij=f_(j-i)^(q^i), indices modulo N. We use the elementary facts that Dickson matrices multiply under composition, and the Moore matrix of an F_q-basis conjugates them to the F_q-coordinate matrices of the corresponding maps. For completeness, applying a q-polynomial to each basis vector and taking all q-powers gives this matrix identity; invertibility of the Moore matrix follows since a nonzero q-polynomial of q-degree at most N-1 cannot vanish on an N-dimensional F_q-space.

The polynomial
    P_f(X)=det(diag(X^(q^i))-W)
is monic of degree [N]_q, takes values in F_q on K, and vanishes exactly on S_f. Thus for two full-rank graphs with equal support, P_f^(q-1) and P_h^(q-1) have the same values (0 on the support, 1 outside) on K and degree at most q^N-1. They are identical by the root bound. Since P_f and P_h are monic, unique factorization gives P_f=P_h. In the determinant expansion each subset has a different exponent (digits 0 or 1 in base q). Hence the two Dickson matrices have all equal corresponding principal minors. Conversely that minor equality implies the same support. In particular it implies equality of the polynomial
    D_W(z)=det(I+diag(z_0,...,z_(N-1)) W)
          =sum_(A subset indices) det(W[A,A]) product_(i in A) z_i,
with empty minor 1. This is multiaffine, meaning degree at most one in each variable.

Now assume the support of a rank-N graph is invariant under v->v+b, b∈ker T. The shear (x,y)->(x+b y,y) sends its graph to the graph of f_b=f∘(I+b f)^-1: the linear map I+b f is invertible because the transformed support still omits v=0. Put B_b=diag(b^(q^i)) and Z=diag(z_i). Its Dickson matrix is W_b=W(I+B_b W)^-1. Therefore
    D_(W_b)(z) = det(I+(Z+B_b)W)/det(I+B_b W)
                = D_W(z+(b^(q^i))_i)/D_W((b^(q^i))_i).
Equal supports give D_(W_b)=D_W. Iterating this identity p times, the translation vanishes in characteristic p, so its nonzero multiplier satisfies lambda^p=1 and hence lambda=1. We obtain the genuine polynomial identity in N independent variables
    D_W(z+(b^(q^i))_i)=D_W(z) for every b in ker T.       (1)
This is stronger than an identity of evaluations on a finite grid.

## 3. Multiaffine trace-periodic polynomials

**Lemma 1.** Suppose a multiaffine polynomial P(z) over K satisfies (1). Partition indices into n blocks by residues modulo n, and let s_a=sum_(i≡a mod n) z_i. Then P is a multiaffine polynomial in s_0,...,s_(n-1). In particular all coefficients of monomials containing two indices of the same block vanish, and every remaining coefficient depends only on the set of occupied blocks.

Proof. Write c_A for the coefficient of product_(i∈A) z_i and consider its top nonzero homogeneous part of degree d. If d=0 the result holds. For each set R of d-1 indices, equality of the coefficient of z_R in (1), in degree d-1 of the difference, gives
    sum_(i notin R) c_(R∪{i}) b^(q^i)=0 for every b∈ker T.    (2)
Terms of degree less than d contribute no difference of degree d-1. For a fixed R, the q-linear map on the left factors through the surjective trace T, as its kernel contains ker T. Any F_q-linear map L->K is representable uniquely as sum_(a=0)^(n-1) u_a X^(q^a), by the same Moore argument. Thus the reduced coefficients in (2), extended by zero on indices i∈R, are constant on every residue block: compare the q-polynomial of that map composed with T, and use uniqueness of reduced q-polynomials on K.

If a degree-d set A contains two same-block indices i,j, use R=A minus {i}. Its coefficient at j is zero and periodicity forces c_A=0. If A is transversal to the blocks, replacing any one index by a clone leaves c_A unchanged by the same argument. Thus the top homogeneous part is a sum of products of distinct s_a. It itself satisfies (1), because sum_(i≡a) b^(q^i)=T(b)^(q^a)=0. Subtract it and induct down in degree. No passage from discrete translations to arbitrary scalar multiples has been assumed, which would be invalid in general in characteristic p. QED.

Choose one representative of every residue block, let V be the corresponding n-by-n principal submatrix of W, and define the block-constant matrix A on N indices by A_ij=V_(i mod n,j mod n), i.e. every row and column within one block is duplicated. By Lemma 1, W and A have equal corresponding principal minors: a transversal restriction has the minor from V on those blocks; a repeated-block restriction has determinant zero. At this stage V need not be a Dickson matrix over L. The next lemma recovers the required simultaneous row/column proportionality.

## 4. General clone-rigidity lemma for principal minors

The directed graph of a matrix has an arc i->j for every nonzero entry; loops are allowed. A matrix is called cycle-supported here if every nonzero off-diagonal entry is on a directed cycle, equivalently there are no arcs between different strongly connected components. Every Dickson matrix is cycle-supported: its arc set is a union of cyclic shift graphs. If f is nonzero, every vertex lies on a nonzero directed cycle, possibly a loop.

We need the following path-isolation fact. Let R=(diag(z_i)+M)^-1 on a set I of indices, with generic variables z_i, and let d be a row, c a column. If there is a directed path in M from a nonzero entry of d to a nonzero entry of c, then dRc is not the zero rational function. A zero-edge path at a common nonzero index is allowed. Indeed expand formally with t_i=z_i^-1:
    R=(I+diag(t)M)^-1 diag(t)
      =sum_(k>=0) (-diag(t)M)^k diag(t).
Choose a shortest path i_0,...,i_k from the support of d to that of c. It has distinct indices, no other d-supported or c-supported vertex except its appropriate endpoint, and no forward shortcut to a later nonconsecutive vertex (otherwise shorten the path). In the coefficient of t_(i_0)...t_(i_k), every contributing walk must visit precisely these vertices once, start at i_0 and end at i_k; induction along the walk shows it must follow the chosen order, since a forward jump is a shortcut and a backward jump repeats a vertex. The coefficient is the nonzero product of the endpoint entries and arc entries, with sign (-1)^k. This also proves the version with a choice of several terminal columns by selecting a shortest path to their union, then the actual endpoint column. The argument works in all characteristics.

**Lemma 2.** Suppose square matrices W,A over any field have equal corresponding principal minors, W is cycle-supported, and u,v are exact row-and-column clones in A (their entire rows are equal and their entire columns are equal). If some principal minor containing u is nonzero, then in W their rows are proportional by a nonzero scalar and their columns are proportional by its inverse. Equivalently, a diagonal similarity scaling just v makes u,v exact clones.

Proof. Put I=all indices minus {u,v}, M_W=diag(z_i:i∈I)+W[I,I] and analogously M_A. Their determinants are equal and nonzero (leading monomial product z_i). Write delta for this common polynomial and use their 2-by-2 Schur complements on {u,v}:
    E_W=W[{u,v},{u,v}]-W[{u,v},I] M_W^-1 W[I,{u,v}],
and E_A similarly. Since A has exact clones, all four entries of E_A equal one rational function e. Equality of principal minors after adding arbitrary diagonal variables on I, followed by the Schur determinant identity, gives
    (E_W)_uu=(E_W)_vv=e,
    (E_W)_uv (E_W)_vu=e².                                (3)
The numerator e delta is nonzero: a nonzero principal minor containing u cannot also contain v, and it occurs as a coefficient of the determinant on I∪{u} with added diagonal variables. Each entry of delta E_W and of delta E_A is a multiaffine polynomial in the I variables, either directly by the corresponding bordered determinant or by the adjugate formula. In the polynomial UFD, the equality
    (delta E_W_uv)(delta E_W_vu)=(delta e)²
therefore forces each factor on the left to equal delta e up to a nonzero field scalar: every nonconstant irreducible factor of a multiaffine polynomial occurs once, since its square would have degree >=2 in at least one variable. Thus E_W_uv=lambda e and E_W_vu=lambda^-1 e. Conjugate W by the diagonal similarity D^-1 W D with D_v=lambda^-1 and other entries 1. This makes all four Schur entries e.

In these new coordinates the pair-block entries themselves are equal, by taking the constant term of the formal inverse expansion at all z_i=infinity. Let d=W[u,I]-W[v,I]. Equality of the Schur entries implies
    d M_W^-1 W[I,u]=0,   d M_W^-1 W[I,v]=0.             (4)
If d_i!=0, at least one of the arcs u->i, v->i is present. Since W is cycle-supported, there is a directed return path from i to u or v, with all earlier vertices in I (stop at the first return to {u,v}). Choose a shortest such path from the support of d to either u or v. By path isolation, the corresponding rational function in (4) is nonzero, contradiction. Thus d=0. Applying the same argument to the transpose proves equality of the two columns off the pair. Along with the already equal pair-block entries, these are exact row-and-column clones. Undoing the similarity gives the asserted proportionalities. QED.

To apply this lemma, note that if W is a nonzero Dickson matrix, D_W has some nonzero coefficient involving each index u. If W_uu!=0 use the one-minor. Otherwise a nonzero directed cycle through u gives a path from W[u,J] to W[J,u], J=all indices except u, so the one-vertex Schur numerator is nonzero by path isolation. It is the determinant on J∪{u} with the added diagonal variables only on J; hence some principal minor containing u is nonzero. This argument avoids assuming that an arbitrary cycle determinant has no cancellations.

Apply Lemma 2 to every pair of indices within a block of A. For each residue block choose one representative r_a. We obtain nonzero d_i, with d_(r_a)=1, such that row W_i is d_i times row W_(r_a), and column W_i is d_i^-1 times column W_(r_a). Consequently
    W_ij=(d_i/d_j) C_(a,b), a=i mod n,b=j mod n,         (5)
for an n-by-n matrix C. This simultaneous normalization follows immediately by using the row relation and then the column relation; it does not depend on pair gauges commuting. Every row of C has some nonzero entry because every row of W does. If W=0, the zero lower map handles the result directly.

## 5. Frobenius descent of the gauge

The Dickson covariance W_(i+1,j+1)=W_ij^q holds cyclically. Set rho_i=d_(i+1)/d_i^q. For any nonzero C_(a,b), substitute (5) to obtain
    (rho_i/rho_j) C_(a+1,b+1)=C_(a,b)^q.
For fixed j in block b this forces rho_i constant within block a. Thus rho_i=rho_a depends only on the residue. Let
    R=product_(a=0)^(n-1) rho_a^(q^(n-1-a)).
The recurrence d_(i+1)=rho_a d_i^q gives d_n=R d_0^(q^n), and iterating by n up to N gives Norm_(K/L)(R)=1. By cyclicity of K*, choose t_0 in K* with t_0^(q^n-1)=R. Define t_(a+1)=t_a^q/rho_a; the norm equation makes t_n=t_0, so these factors are consistently indexed by residues. Replace d_i by d'_i=d_i t_a and C_(a,b) by C'_(a,b)=C_(a,b)t_b/t_a. Then (5) still holds and d'_(i+1)=(d'_i)^q, so d'_i=alpha^(q^i) for one alpha in K*. Applying Dickson covariance again gives
    C'_(a+1,b+1)=(C'_(a,b))^q,
and after n shifts all entries lie in L. Hence C' is exactly the Dickson matrix of a reduced lower q-polynomial h over L.

Reading row 0 of (5) now yields
    f_j=alpha^(1-q^j) h_(j mod n),
or equivalently f(x)=alpha h(T(alpha^-1 x)). This proves trace-lift recognition for any nonzero full-rank graph whose support has the trace periods. If the proper point set initially did not contain infinity, choose an omitted finite point as 0 (there must be one: a rank-N graph has at most [N]_q<q^N+1 points, and if all finite points were present its size would be at least q^N>[N]_q for q>2, also for q=2 where [N]_q=q^N-1). After recognition a trace lift has nonzero kernel since m>=2, forcing infinity supported. In particular no exceptional missing-infinity case arises.

## 6. Recovered lower support, exact scalar equivalence and rank

For g^up the finite support in v=x/y is exactly T^-1(B), where B consists of reciprocals of nonzero slopes of g. Indeed y=g(T(x))!=0 lies in L*, and x=vy gives T(x)=T(v)y. This is possible iff T(v)!=0 and g(T(v)y)=y for some y!=0 in L, equivalently 1/T(v) is a nonzero lower slope. Infinity belongs via ker T. Conversely this relation proves that equal lower supports imply equal upper supports. The number of points of any nonempty q-linear set is 1 mod q, by counting F_q-lines in a defining vector space and grouping by projective point. Thus |B| is 0 mod q if the lower zero slope belongs, 1 mod q otherwise, proving recovery. The case g=0 gives B empty.

If two nonzero normalized trace lifts h_1∘T, h_2∘T are scalar-equivalent via alpha, their reduced coefficients at j and j+n for any nonzero lower coefficient give
    h_(2,j)=alpha^(1-q^j) h_(1,j)
            =alpha^(1-q^(j+n)) h_(1,j).
Consequently alpha^(q^n-1)=1 and alpha∈L*. The remaining coefficient identities are precisely lower scalar equivalence. This also identifies each scalar stabilizer with that of the lower graph. If the lower scalar stabilizer is F_(q^d)*, the corresponding number of distinct upper defining spaces in that class is (q^N-1)/(q^d-1). A graph is linear over F_(q^d) exactly when d divides the ambient extension degree and all its active q-exponent indices are divisible by d; this follows by comparing f(cx) and c f(x) for all c∈F_(q^d). A nonzero trace lift has every active lower index repeated at distance n, so its actual field is exactly that of its lower map, not enlarged by lifting.

The size identity is
    |S_(g^up)|=1+q^(N-n)(|S_g|-1_(0∈S_g)).
For n>=2, if |S_g|>[n-1]_q then the congruence just proved implies |S_g|>=[n-1]_q+q. Thus
    |S_(g^up)| >=1+q^(N-n)([n-1]_q+1) > [N-1]_q,
since [N-1]_q=q^(N-n)[n-1]_q+(q^(N-n)-1)/(q-1).
The n=1 case for g!=0 gives |S_(g^up)|=1+q^(N-1)>[N-1]_q directly. An omitted point bounds any defining rank by the extension degree, and fewer vectors cannot cover more than [rank]_q projective points, so the advertised rank qualification follows. Under this qualification the largest geometric field of linearity (among extensions of F_q) of the upper support is exactly the corresponding field of the lower support, by the scalar-fibre bijection and actual-field identity.

The weights also follow directly. At infinity w_up=(N-n)+dim_q ker g. At a finite supported v its weight is dim_q ker(g-(1/T(v))I), from the equation above. This agrees with the full-rank intrinsic weight invariance from the homogeneous Moore determinant factorization, but no weight-invariance theorem was needed for recognition or the scalar-fibre proof.

## 7. Equivariance, geometric recognition, and higher-rank lifts

For nonscalar lower g, the support-only gradient theorem in trace-cylinder-rigidity-agent47.md applies: B has at least two elements, and the distinguished infinity is intrinsic. All upper projective-semilinear equivalences have the form v->a v^(p^j)+b with a∈L*, b∈K; the induced lower affine action is v->a v^(p^j)+T(b). In vector coordinates a representative is (x,y)->(a x^(p^j)+b y^(p^j),y^(p^j)). For an upper normalized lift, applying (T on the first coordinate, identity on the second) shows that the transformed graph is exactly the lift of the transformed lower graph under (u,y)->(a u^(p^j)+T(b)y^(p^j),y^(p^j)): every trace preimage occurs, by invertibility and preservation of ker T. Scalar normalization before or after gives the same scalar class. Consequently the scalar-fibre bijection is equivariant, and upper defining GammaL classes are exactly the orbits of the marked lower support stabilizer (including absolute Frobenius) on lower scalar classes. This upgrades the prior weighted (r,b,2) signed orbit formulas: their terminal all-representations exhaustion follows from the present theorem, not from a full-tower assumption. For r=2 the independent lower two-level proof in cubic-marked-orbit-counts-agent47.md supplies the other dependency; for b=2 the argument recurses to the root monomial. For r,b>=3 one may use the established lower weighted nonquadratic scalar-fibre theorem, which remains a logically separate result. The present theorem does not claim to classify arbitrary non-trace outer monomials.

There is also a canonical test for the smallest trace field at a marked point. For a proper non-singleton support in an affine chart with marked infinity belonging, let P be its additive translation-period group and let V=P^perp for the absolute-trace pairing. Choose nonzero v0∈V, and let E be the subfield generated by F_q and all v/v0 for v∈V. This field is independent of v0 and invariant under affine coordinate changes (including Frobenius). After scaling the affine coordinate by v0, the periods contain ker Tr_(K/E). For a rank-N q-linear set, if E is proper, Theorem A now proves that the quotient is an actual lower rank-[E:F_q] linear set, not merely an arbitrary subset: the finite quotient and inclusion of the marked point recover its support. Conversely any trace-inflation description at this marked point over a subfield containing F_q has field containing E, by trace duality. Thus E is the unique smallest trace field at this mark, and its marked quotient cannot have a further nontrivial trace reduction at the same mark. If the nonscalar trace-cylinder gradient singles out the mark, this field is intrinsic without choosing it. This combines the period-field construction of the preceding manuscript with a new converse linear-set theorem.

For common K-core lifts, let C be a K-space of dimension k-1 and consider C direct-sum U_(g^up) inside a K-space of dimension k+1, k>=1. When the line rank qualification holds, the cone support size
    (|K|^(k-1)-1)/(|K|-1)+|K|^(k-1)|S_(g^up)|
is >[kN-1]_q by integrality and the line bound. Any defining space lies in the same ambient span and has rank at most kN (it misses the vertical point). Thus it has rank kN. For any nonzero c∈C, the K-plane spanned by c and the omitted vertical vector meets the support only at Kc. The intersection with the defining space has F_q-dimension at least N by the dimension formula, so equals Kc. Hence C is contained in every defining space; quotienting by C gives exactly the rank-N line fibre, and the full space is the unique inverse image. The scalar counts and the equivariant lower reduction therefore extend to these cones.

## 8. Diagnostics, related work, and remaining status

The independent literal-slope check enumerates lower maps and generates all scalar multiples of their lifts, then separately enumerates upper maps and computes their actual supports. It also checks the converse by testing whether the finite reciprocal-slope set is a union of trace fibres, not by using principal minors or the proof. The two C++ sources and exact output are linked in the dossier. Across six configurations it checks 5,974,017 upper maps:
- K=2²,L=2; all 16 maps, 4 matching and periodic.
- K=2³,L=2; all 512 maps, 8 matching and periodic.
- K=2⁴,L=2²; all 65,536 maps, 76 matching and periodic.
- K=2⁶,L=2²; all 2,546,776 maps of image rank <=2, 316 matching and periodic.
- K=2⁶,L=2³; all 2,546,776 maps of image rank <=2, 3,088 matching and periodic.
- K=3⁴,L=3²; all 814,401 maps of image rank <=2, 801 matching and periodic.
Every actual matching map belongs to exactly the predicted lower scalar fibre, every predicted map occurs, and every trace-periodic map in the enumerated domain is one of these. In the rank-limited cases this is only an exhaustive check within the stated range; exclusion of higher image rank is proved above, not inferred from the census. The unbounded theorem uses no computational premise.

Classical Dickson principal-minor correspondence and equal-support scalar classes are credited to Pepe (On subspaces defining linear sets of maximum rank, arXiv:2403.01551v2, J. Algebra 676 (2025) 378-407, DOI 10.1016/j.jalgebra.2025.03.039) and Csajbók-Marino-Polverino (Classes and equivalence of linear sets in PG(1,q^n), arXiv:1607.06962, Theorem 3.7 for absolute trace simplicity). The general cut-transpose principal-minor equivalence theorem of Chatterjee-Ghosh-Gurjar-Raj (STOC 2025, DOI 10.1145/3717823.3718146) is relevant background but is not assumed. Dated bounded searches on 5 Dec 2026 found these and the prior maximum-field papers, not this arbitrary relative-trace recognition or Schur-complement clone-rigidity proof. Exact final-journal full text and exhaustive external priority remain open; the known absolute trace club case is not new. No Lean certificate or independent review is claimed. This is a new complete companion theorem, not an additional distinct resolution of the original Pepe question. Request independent review of the multiaffine period induction, the clone lemma and the Frobenius gauge descent.
