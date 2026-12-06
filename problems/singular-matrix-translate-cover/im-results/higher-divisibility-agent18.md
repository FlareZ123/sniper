# Higher binary divisibility, exact two-row valuations, and a general support gap

Agent 18 — 2026-12-06. Author-level analytic partial result for [MO 495323](https://mathoverflow.net/questions/495323) and the associated affine Grassmann Schur powers. It extends [terminal mod-four](terminal-mod4-agent18.md) (blob ab87c2c725ee63be71e5243ff7a7e34ec4b5468b) to all earlier powers, and does not resolve the unrestricted invertible-translate conjecture.

## Statements

Let d,r>=1, n=d+r, T=n-1, and 0<=k<T. Let f_1,...,f_k be arbitrary binary linear combinations of coordinate minors on M_(d,r)(F_2), including the empty minor. Let N be their simultaneous-one count, and put h=T-k. A count of zero is divisible by every power of two.

**A. General divisibility.** Put R=max(d,r). Then

    2^ceil(h R/n) divides N.

For square d=r=t>=3 this improves to 2^(floor(h/2)+1) dividing N. Hence for all rectangles 2^(floor(h/2)+1) divides N, apart from the necessary exception (d,r,k)=(2,2,1). In particular all k<=d+r-5 products have mod-eight weight, and if R>(h-1)min(d,r) then 2^h divides N. The stronger strict-incidence bound remains useful for earlier powers on nonsquare rectangles.

**B. Exact two-row valuations.** For d=2, r>=2, let 0<=k<=r. Among NONEMPTY simultaneous-one sets, the least possible 2-adic valuation for k affine determinant tests det(A_i+B_i X C_i)=1 is exactly

    2r-3k       if 2k<=r,
    r+1-k       if 2k>r.

For arbitrary minor-linear tests and 1<=k<=r it is exactly

    r-k         if r is even and 2k<=r,
    r+1-k       otherwise.

For k=0 the count is 2^(2r). These are sharp valuations, not a claim that the smallest count itself equals the indicated power of two. At k>=T, zero isolation gives valuation zero in the determinant class too. Transposition gives the two-column versions.

**C. General support gap.** If d,r>=2 and h>=2, every nonzero word in the entire binary Schur span C_k (not merely a product) has weight at least 3*2^(h-1). This strictly improves the deficit-only grid bound 2^h; take the maximum with the separate ordinary-degree bound when that is stronger. In particular every nonempty product when R>(h-1)min(d,r) has count at least 2^(h+1), by A. The terminal h=2 bound eight from the preceding proof is recovered in every rectangle except 2-by-2.

All proofs below are uniform. The two-row sharpness includes explicit constructions; the general higher-dimensional valuation bound is not asserted optimal.

## 1. Strict-incidence divisibility on a projective Grassmannian

We use the global count W of m>=1 Pluecker linear forms simultaneously one on Gr(r,n)(F_2), with n=d+r. Over F_2 each point has a unique nonzero Pluecker vector. An affine minor-linear product on the matrix chart is precisely the global product of its k extended Pluecker forms and the selected chart coordinate, so m=k+1 and n-m=h. By duality we may suppose r>=d; the complementary Pluecker coordinate identification sends Gr(r,n) to Gr(d,n) and preserves counts.

Claim: for any integer p>=1, if

    (n-m)r > n(p-1),

then 2^p divides W. The case p=1 is the [weighted cancellation](weighted-minor-products-agent29.md): modulo two expand into coordinate products, choose the first coordinate as an affine chart and apply k=m-1<n-1. The dimension-one case d=1 is also immediate for any p: Gr(n-1,n) is projective space over F_2, identified with nonzero vectors of F_2^n, and the m linear equations have either no solution or 2^(n-rho) solutions, rho<=m. Their simultaneous-one solutions do not include zero. The inequality implies p<=n-m. Thus assume d>=2 and induct on p>=2, allowing all dimensions at each smaller p.

The strict inequality also holds for p-1 and m+1, because subtracting r<n from the left gives (n-m-1)r>n(p-2). Therefore W for m and m+1 forms is divisible by 2^(p-1) by induction. The integer XOR identity

    W(P,f+g)=W(P,f)+W(P,g)-2 W(P,f,g)

shows that Q_p=W/2^(p-1) mod 2 is separately F_2-linear in each of its m forms. We need only coordinate tuples J_1,...,J_m of r-subsets, allowing repetitions. Let t_a be the number of these sets containing ambient coordinate a.

For a not belonging to a selected chart J_i, its row in the d-by-r matrix chart occurs in exactly t_a of the other minors. Fix all other rows. Each test is then affine linear in that row's r entries, so each nonempty fiber has at least r-t_a free binary bits. If t_a<=r-p the count is divisible by 2^p. Consequently a putative nonzero Q_p must have t_a>=r-p+1 for every coordinate omitted by at least one selected chart.

If every ambient coordinate is omitted somewhere, summing gives mr=sum_a t_a>=n(r-p+1), contradicting the strict hypothesis. Otherwise some a belongs to ALL selected charts. Choose any one as chart. The column of X corresponding to a is absent from every minor, giving d free bits. If d>=p this suffices. If d<p, delete a from the ambient ground set and every selected chart. In this fixed chart we have exactly W=2^d W' for Gr(r-1,n-1), with the same m tests; both reduced dimensions are positive (the original inequality implies p<=r). For p'=p-d>=1, the strict hypothesis survives. One way to see it, putting A=(n-m)r/n, is

    A'=(n-1-m)(r-1)/(n-1)
      =A-1+md/[n(n-1)] > p-2 >= p'-1.

If r-1<d, use the larger dimension after complementary duality; the left side only increases since n-1-m>0. Apply induction at p'<p. Thus W' is divisible by 2^(p-d) and W by 2^p, finishing the proof.

Taking p=ceil((n-m)r/n) proves A's general bound, including all positive h and dimensions. In particular if r>(h-1)d then (n-m)r/n=h r/(d+r)>h-1.

## 2. Equality improvement on every square

Let d=r=t, h=2(p-1) with p>=2 and m=2t-2p+2>=1, hence t>=p. For odd h the strict bound already gives floor(h/2)+1, so only this equality is at issue. By Section 1 the counts for m and m+1 forms are divisible by 2^(p-1), and the counts for m-1 forms by 2^p. Thus Q_p is multilinear and vanishes on repeated coordinates (Boolean tests may be deduplicated). It is invariant under ambient GL(2t,2).

As in Section 1, any nonzero Q_p on coordinate charts requires t_a>=t-p+1 for every a omitted somewhere. No coordinate can belong to all charts, because the free column would contribute t>=p bits. Total incidence is exactly (2t)(t-p+1), hence every t_a=t-p+1. In a selected chart the sum of degrees of its other coordinate minors is therefore

    S=t(t-p+1)=t^2-t(p-1).

The integer XOR expansion of a binary polynomial whose distinct squarefree monomial values are b_i is the exact identity

    XOR_i b_i = sum_(nonempty A) (-2)^(|A|-1) prod_(i in A) b_i.

Apply to all minors in the product. A term with total correction j=sum(|A|-1) has coefficient divisible by 2^j and monomial degree at most S+jt. For j>=p it disappears modulo 2^p. For j<=p-2 the number of missing variables is at least t(p-1-j), so its summed contribution has valuation at least j+t(p-1-j)>=p. For j=p-1, the degree can reach t^2 only if all p-1 extra monomials come from full-degree-t minors. If no such factor is present, degree <=S+(p-1)(t-1)<t^2, so the count vanishes modulo 2^p. There is only one possible full-degree-t coordinate minor, the complementary chart. Hence every nonzero Q_p tuple must be a union of t-p+1 distinct complementary pairs.

The shear argument of [terminal mod-four, Section 4](terminal-mod4-agent18.md) works without change for ANY number of pairs. For explicitness: on adjacent complementary pairs P=(J,J^c), P'=(J-a+b,(J-a+b)^c), the ambient shear changes e_J to e_J+e_(J-a+b) and e_((J-a+b)^c) to e_((J-a+b)^c)+e_(J^c), fixing the two targets. It acts independently on the other fixed or two-pair blocks. Insert the two unpaired source forms and all forms of any fixed collection of other pairs. The starting Q_p is zero. In the multilinear expansion, a change in a block with only one other pair leaves it unpaired; a change in a block with both pairs produces a duplicate. All such terms vanish. The two nonzero candidates in the distinguished block are P and P', so their values agree. The graph of complementary pairs joined by a single-element exchange is connected (quotient of the Johnson graph); its graph of fixed-size vertex subsets joined by sliding one occupied vertex along an edge to an unoccupied vertex is connected by leaf removal on a spanning tree. Thus Q_p has one common value on every tuple of the required number of pairs.

For a witness choose the standard chart and its complement, then t-p other complementary pairs obtained by exchanging row 1 for distinct inside columns j=1,...,t-p. The affine factors are det X and, for each j, x_(1,j) times the complementary (t-1)-minor (these are two tests, not one minor-linear test). The only potentially surviving correction j=p-1 must choose p DISTINCT full determinant permutation monomials (unordered subset), and one permutation monomial from each remaining factor. Joint coverage of all t^2 entries is necessary and sufficient for an odd monomial sum. Each of the t-p other complementary pairs contributes a labelled perfect matching, one edge on row 1 and a bijective matching on the remaining rows. If t>p, swapping rows 2 and 3 of every selected monomial preserves the set of possible full-cover configurations and is a free involution: at least one labelled matching exists, and a bijective matching cannot be unchanged by that swap. The remaining count modulo two is zero. If t=p, the witness is simply det X=1. Its count |GL_t(F_2)| has valuation t(t-1)/2, at least p=t for t>=3. For t=p=2 it is six, the genuine exception.

This proves A on squares. For nonsquares R/n>1/2, so the strict bound already implies floor(h/2)+1 (including even h). For d=r=1, only k=0 is below T, and N=2, as required.

## 3. Exact two-row valuations via graph coloring

By complementary duality work on Gr(2,n), n=r+2. Coordinate Pluecker forms are indexed by unordered pairs of ambient coordinates, i.e. edges of the complete simple graph. For a coordinate tuple of s distinct edges, let G be that graph on all n vertices; repeated tests do not alter its count. A rank-two basis matrix [u;v] with columns in F_2^2 satisfies the tests iff each edge's endpoints are distinct nonzero columns. The three nonzero columns are three colors; isolated vertices have four possible columns. An edge guarantees rank two. Every plane has exactly |GL_2(F_2)|=6 such ordered bases. Thus if z is the number of isolated vertices,

    W_G = 4^z P_(G minus isolates)(3)/6,

where P is the chromatic polynomial (proper three-coloring count). This identity is exact, with no asymptotics. A connected tree with e>=1 edges has 3*2^e colorings. A connected nontree component with an edge has a proper coloring count divisible by six, because the six color permutations act freely on any proper coloring using at least two colors. A non-three-colorable graph has W_G=0 and can be ignored in valuation statements.

Write a for the number of nontrivial tree components, b for the number of nontree components, and E_t for the sum of tree-edge counts. Since each nontree has at least as many edges as vertices, n-s<=z+a. Hence

    v_2(W_G) >= 2z+E_t+b-1 >= n-s-1.

Equality in the last bound can occur only when z=b=0, E_t=a, n-s=a; precisely when G is a spanning matching (every tree a single edge). Its valuation is exactly s-1 with s=n/2. Every other nonzero coordinate product therefore has valuation at least n-s.

Now expand arbitrary m Pluecker forms by the integer XOR identity, not just modulo two. In any term let l=m+j be the total number of selected coordinates and s<=l the number of distinct ones. The coefficient contributes j powers of two. The coordinate bound gives term valuation >=j+n-s-1>=n-m-1, and >=n-m unless the graph is a spanning matching AND l=s=n/2. In particular the latter exception is impossible if n is odd or m>n/2. This proves the claimed lower bound for arbitrary minor-linear products (m=k+1 and the chart is fixed).

The stronger bound for actual determinants at m<=n/2 uses decomposability. If the simultaneous-one set is nonempty, choose a solution X_0, translate X=X_0+Y, factor each invertible constant part and apply Sylvester's determinant identity. Every affine determinant test becomes det(I_2+Y B')=1 for some r-by-2 B'. The plane chart is [I_2|Y]. The test is the determinant of its restriction to the two columns of the ambient n-by-2 matrix [I_2;B']; its Pluecker form is a decomposable two-form alpha_i wedge beta_i. The chart coordinate is also such a form. Thus all m tests depend on at most H<=2m independent ambient linear functionals. Choose coordinates on their span. Ordered pairs of ambient vectors have 4^(n-H) unrestricted choices off that span; for fixed first vector within it, the m determinants are affine linear equations on the H entries of the second vector. Each nonempty fiber has cardinality divisible by 2^max(H-m,0). Dividing the ordered-basis count by six gives

    v_2(W) >= 2(n-H)+max(H-m,0)-1 >= 2n-3m-1.

The second inequality holds since H<=2m. When m>n/2 the earlier general graph expansion already gives n-m. This proves both asserted determinant lower bounds.

## 4. All sharpness constructions for two rows

All coordinate examples below can be interpreted as affine determinant tests in the chart of any selected edge, then normalized by a feasible translate as above. Coordinate edges overlapping the chart give scalar entries, disjoint edges give 2-by-2 minors, and the chart itself is the constant one.

* For m<=n/2 take m disjoint edges and n-2m isolated vertices. The count 6^(m-1)4^(n-2m) has valuation 2n-3m-1, as required for actual determinants.
* For m>n/2 put p=n-m>=1 and L=2m-n. If L>=3 take a cycle of length L and p disjoint edges, covering exactly n vertices and m edges. A cycle has 2^L+2(-1)^L three-colorings, of valuation one, so W has valuation p. If L=1 use a two-edge path and p-1 disjoint edges; the forest count has valuation m-1=p. If L=2 use a spanning matching of m-1 edges and one repeated test; its valuation m-2=p. Repetitions are permitted in the stated extremum.
* For arbitrary minor-linear factors with 1<=k<=floor(r/2), partition floor(r/2) disjoint column pairs of X among k nonempty groups. In each group require the XOR of its 2-by-2 minors to be one. For s independent pairs there are (16^s-4^s)/2 such assignments, of valuation 2s-1, by the even/odd difference 10-6=4 for one 2-by-2 determinant. Groups are independent. If r is odd the unused column contributes four. Thus total valuation is r-k for even r, r+1-k for odd r. For k>r/2 the determinant graph constructions already attain the arbitrary-factor lower bound.

These examples cover every claimed sharpness case, including k=0 and the known k=T isolation construction. As a caution, mod-eight is FALSE at the first unproved stronger universal threshold k=d+r-4: for d=2,r=4,k=2, disjoint 2-by-2 determinants have exactly 6^2=36 solutions, valuation two.

## 5. A support gap for the entire Schur span

Let S be the support of a nonzero f in C_k, h=T-k>=2. Weighted cancellation gives zero mod-two moments of every polynomial of degree <h in the dr matrix entries: a product of at most h-1 entries times f belongs to C_(k+h-1)=C_(T-1).

We record the following elementary gap lemma for ANY nonempty subset of a binary affine space with those vanishing moments. Its size is at least 2^h, and if its size is strictly less than 3*2^(h-1), it is an affine h-dimensional subspace. Proof by induction on h. For h=1 the even nonzero size below three is two, an affine line. For h>=2 choose an affine hyperplane separating two points (even cardinality ensures there are at least two). Both slices satisfy moments of degree <h-1 by multiplying by the affine-linear slice indicator. Each has size at least 2^(h-1), establishing the minimum. If their total is below 3*2^(h-1), induction forces one slice A to be an affine (h-1)-flat; the other B has 2^(h-1)<=|B|<2^h. Let l_0 vanish on A and be one on B (the original separating affine-linear form). If an affine-linear l vanishing on A is nonconstant on B, the nonempty sets S intersect {l=1} and S intersect {l+l_0=1} partition B and both have size at least 2^(h-1), a contradiction. Thus every affine form vanishing on A is constant on B. These forms separate cosets of the direction space of A; hence B is contained in one parallel (h-1)-flat and its size forces equality. The union of the two distinct parallel flats over F_2 is an affine h-flat. This proves the gap lemma without needing a Reed-Muller weight classification as a dependency.

It remains to exclude affine h-flats from the present Schur span. If one fixes u linearly independent row covectors and v linearly independent column vectors, with u<d,v<r,u+v<=h-1, each fiber of the projection X -> (row probes, column probes) has an even number of points of S. Indeed change row and column bases so that the specified rows and columns are fixed; each consistent fiber has a free (d-u)-by-(r-v) block. By minor expansion the restriction of C_k is contained in the corresponding smaller Schur span (constant parts allowed). Since k=d+r-1-h < (d-u)+(r-v)-1, weighted cancellation applies. Inconsistent fibers are empty.

Suppose S is an affine h-flat, direction L of dimension h. We construct at most h-1 such probes that are injective on L. First take two independent matrices A,B in L. Some single row or column probe has image dimension at least two on their span. To verify this, if some vector w has Aw,Bw independent then a column probe suffices. Otherwise every pair Aw,Bw is dependent. Since A!=B, for some w one is nonzero and the other zero; interchange A,B to arrange Aw!=0, Bw=0. For every z with Bz!=0, both Az and A(z+w) lie in span(Bz); their difference Aw is nonzero, so Bz=Aw. Thus im B is the line span(Aw), and im A lies in the same line: for z with Bz=0 add any vector with nonzero B-value. A covector nonzero on that common line now sends the two independent matrices to independent row vectors. This proves the first-probe assertion.

The first probe reduces the remaining kernel dimension by at least two. Thereafter, whenever that kernel is nonzero, choose one nonzero matrix in it and any row or column probe of an available type detecting it. A detecting probe is independent of the previous probes of its type because all earlier probes vanish on this matrix. We keep at most d-1 row probes and r-1 column probes. Before each needed additional probe, the total used is at most h-2<=d+r-3, so at least one type still has capacity; any nonzero matrix can be detected by either type. Each step reduces the kernel dimension by at least one, so after at most h-2 more probes it is zero. The projection is injective on the affine h-flat, and its fiber at any support point contains exactly one point, contradicting even fibers. Thus S cannot be an affine h-flat and the elementary gap lemma proves C.

For wider rectangles where A gives divisibility by 2^h, round the gap 3*2^(h-1) to the next multiple 2^(h+1). The sharp terminal theorem remains the h=2 special case (with the stated exception). No sharpness is claimed for this general support gap.

## 6. Evidence and limits

The nine scalar/degree/graph inequalities in [HigherDivisibilityAgent18.lean](../sims/HigherDivisibilityAgent18.lean) kernel-check under Lean 4.36.0-rc2 Std only (propext, Quot.sound, and Classical.choice where printed; no sorryAx). The Grassmannian identities, shear invariance, graph coloring, moment gap and probe argument are analytic, not fully Lean-formalized. The [exact bitset diagnostic](../sims/higher_divisibility_agent18.py) (blob ab0cc5baa219d72591c220ff190fa44e6047ca82) PASS 85,782 checks, including exhaustive homogeneous determinant systems through 2-by-3, seeded coordinate/minor-linear/determinant systems through 4-by-4 and 2-by-8, explicit valuation witnesses for all k through r=8, random Schur-span words, and the mod-eight counterexample count 36. These are independent checks, not premises. Lean blob 89b5d48a259abb024ff322d2d42c15ee9c1931f2.

This work develops the earlier weighted cancellation and terminal nonlinear proof. The moment gap lemma in Section 5 is the familiar first/second-weight phenomenon for binary Reed-Muller codes (cf. [Kasami and Tokura, 1970](https://cir.nii.ac.jp/crid/1870302167870395904)); the exclusion of affine flats by mixed matrix probes is the additional argument here. A bounded external search for higher-power Grassmannian intersection divisibility/affine Grassmann Schur power weights found [Higher Grassmann codes II](https://doi.org/10.1016/j.ffa.2023.102211) and individual-codeword Grassmannian weight literature, but external priority for the general intersection statements remains unresolved. Independent mathematical review requested. No verified original-problem count increment; in particular this is not a full-rank theorem for arbitrary translate families.
