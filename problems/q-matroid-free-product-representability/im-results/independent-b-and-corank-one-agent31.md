# Independent B31 ACCEPT of Question 3; weighted hyperplanes and exact corank-one fields

**Review verdict (2026-12-06): ACCEPT**, on the exact Agent 3 manuscript blob c72a925c494daaa66d00b9e85422824b6831eecc, including its scope distinction, mathematical proof and counterexample. I independently reconstruct the result using all projected ranks, rather than only testing full bases. One additional independent acceptance is needed if Agent 87's separate review is not yet complete. The independently solved eventual-existence question is not counted again. Sections 3–6 are new B31 companion results, needing their own nonauthor review and priority check; they do not add a verified-original count.

Source: G. N. Alfarano, E. Byrne, A. Fulcher, *The Free Product of q-Matroids*, Electronic J. Combin. 32(3) (2025), #P3.52, DOI [10.37236/13647](https://doi.org/10.37236/13647), [published PDF, pp. 29–33](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i3p52/pdf#page=29), especially Definitions 79–81, Corollary 82, Theorem 85 and §6 Question 3. I inspected the publisher's extracted text for those definitions, theorem and exact question (p.33); page-image retrieval was unavailable. The question asks whether the necessary evasiveness condition of Theorem 85 is sufficient. Theorem 85 concerns the block extension of two prescribed uniform factors, with 1 <= k_i < n_i <= m. The rank-one equivalence Theorem 87 and Example 88 are prior. The hypotheses on the two prescribed factors are indispensable: the unrestricted reading is false, whereas the fixed-uniform-factor converse is true.

## 1. Rank convention and direct independent proof

Put F=F_q, K=F_(q^m), E=E1+E2=F^(n1+n2), and T=K^k1+0. Let G_i be full-row-rank K-matrices of ranks k_i, representing q-matroids M_i on E_i by rho_i(D)=dim_K span_K G_i D. Write

    G = [G1 X; 0 G2],     k=k1+k2.

We consider positive k1,k2. For a rational subspace L of E set D=L intersect E1, P=pi_2 L, d=rho_1(D), p=dim_F P, b=rho_2(P). The free-product independence rule is: I is independent iff I intersect E1 is independent and dim_F I <= k1+rho_2(pi_2 I). Its rank on L is therefore

    r_free(L) = min(k1+b, d+p).                         (1)

Indeed any independent I in L has dim I <= k1+b and <=d+p. Conversely choose a basis D' of D in M1 of dimension d, and a rational basis B of P in M2 of dimension b. Extend B within P to a rational subspace P' of dimension min(p,k1-d+b), hence rank b. Choose a rational linear section P' -> L of pi_2, and add D' to its image. The resulting subspace is free-product independent and reaches (1). This also covers zero ranks or dimensions of the projected slices. Every G-independent subspace is free-product independent: its restriction to E1 is G1-independent, and its K-span has dimension at most k1+rho_2(P).

For a nonzero row (u,w) of length k let H=ker_K(u,w), L=G^{-1}H. For u≠0, define

    D_u=ker_F(u G1), W_u=im_F(u G1),
    P_(u,w)={y in E2 : (u X+w G2)y in W_u}.

These are precisely L intersect E1 and pi_2 L. The sign of the latter membership is immaterial as W_u is a subspace. The K-span of G L has projected dimension b and top part of dimension at most k1-1, since it lies in H and H does not contain T. Consequently, if G is a genuine free-product representation, (1) gives

    min(k1+b,d+p) <= k1-1+b
    iff d+(p-b) <= k1-1.                               (2)

Conversely, if (2) holds for every u≠0 and w, every nonexceptional hyperplane preimage has free-product rank at most k-1. For u=0, w≠0, the projected K-span has dimension b<=k2-1, and (1) again bounds the free-product rank by k-1. Thus no free-product basis can have G-image in a hyperplane. Each free-product basis is G-independent and equality of all ranks follows by extending independent subspaces to bases.

**Theorem A (exact weighted hyperplane criterion, arbitrary factors).** For the fixed factor matrices, G represents M1 square M2 iff for every u≠0 and w

    rho_1(D_u) + nullity_2(P_(u,w)) <= k1-1,            (3)

where nullity_2(P)=dim_F P-rho_2(P). No assumptions of uniformity, looplessness or extension degree are needed for this rational-preimage theorem. It is an exact fixed-field test, stronger in form than the full-basis-only scalar-row test of A3, and derived here directly from all hyperplane ranks.

If M1 is uniform, D_u is independent, since otherwise it contains k1 rationally independent vectors whose G1-images lie in a proper hyperplane. Thus d=dim D_u. For uniform M2, (3) is exactly dim_F L<=k-1, because either p<k2 (then both bounds are automatic) or b=k2. Since both factors are loopless, G is F-injective, and dim_F L is precisely the weight dim_F(S intersect H) of the associated q-system S=G(E). This proves the sufficiency of Theorem 85's necessary condition, with the exact source's exceptional hyperplanes (those containing T) excluded. For the necessity one may alternatively take a k-dimensional rational subspace of a nonexceptional hyperplane intersection of weight at least k; its top part has dimension at most k1-1, so it is a free-product basis by Corollary 82. Exceptional hyperplanes cannot contain a free-product basis because its bottom projection has full rank k2.

This reconstruction verifies A3's precise theorem and establishes the stronger all-rank criterion. The argument does not conflate dimension over F with dimension over K. The prescribed representation hypothesis and the nonexceptional incidence are used in exactly the stated places.

## 2. Bare evasiveness: exact characterization and counterexample

**Theorem B.** The condition dim_F G^{-1}H <= k-1 for every K-hyperplane H not containing T holds iff the top factor is uniform and G represents its free product with the actual bottom factor (which need not be uniform).

For sufficiency, uniformity of M1 makes d=dim D_u, so (3) gives dim_F L=d+p<=k1-1+b<=k-1. For necessity, the dimension bound implies every nonexceptional hyperplane preimage has rank below k, and exceptional hyperplanes have projected rank at most k2-1. Therefore no free-product basis is missing. In addition, if M1 were nonuniform, choose k1 rationally independent vectors spanning D with rank below k1, and choose u≠0 killing G1D. Pick k2 rational vectors y_i with G2 y_i a K-basis. A row w can be chosen with wG2 y_i=-uX y_i simultaneously. The nonexceptional preimage contains D and the independent k2 rational bottom vectors (0,y_i), so has dimension at least k, contradiction.

This proves a precise result for q-systems without fixed quotient uniformity as well: whenever the q-system is expressed in a rational basis adapted to the distinguished top intersection, and the prescribed top rank is k1, bare evasiveness forces the actual top factor to be uniform and gives the free product with the actual quotient. Even if the top intersection originally has K-span smaller than T, the same cancellation argument with k1 rational vectors rules that out when the intersection dimension is at least k1.

A3's explicit counterexample is correct. Take F=F2, K=F16=F2(alpha), alpha^4=alpha+1, and the columns

    (1,0,0), (alpha,0,0), (0,1,0),
    (alpha^3,alpha,0), (0,0,1).

They are F-independent: the bottom coordinates force the last three binary coefficients to vanish, then 1,alpha are independent. They span K^3. Top intersection dimension is 2 and its rank is 1. Every nonexceptional hyperplane is a row (1,b,c). Its five column values are 1,alpha,b,alpha^3+alpha*b,c. If b and alpha^3+alpha*b both belonged to W=span_F(1,alpha), then alpha^3 would lie in span_F(1,alpha,alpha^2), impossible. Hence each nonexceptional row has F-rank at least 3 and its preimage has dimension at most 2. Nevertheless the rational subspace spanned by the first, third and fourth coordinate vectors has dimension 3 and top intersection dimension 1. It is a basis in U_(1,2) square U_(2,3) but its G-image lies in the exceptional third-coordinate hyperplane. The bottom factor is nonuniform: its first two nonzero columns are K-proportional. All source-uniform-product independent-space conditions are necessary for G-independence, and one basis is missing; the strict difference in number of bases also precludes an isomorphic uniform product.

Thus the bare condition is not sufficient for the two-uniform-factor conclusion. A3's analytic example and geometric interpretation need no unproved finite search.

## 3. Rank-one top: exact circuit product criterion

Take k1=1, G1 a rational basis row for W<=K, dim_F W=a. For every minimally dependent nonzero rational subspace C of the bottom q-matroid M2, let t_C=dim_F C. In any rational basis of C its restriction matrix B_C has rank t_C-1: every rational hyperplane of C is independent, while C is not. Therefore the K-kernel is a line K v_C. The F-span V_C of the coordinates of v_C has dimension t_C. Indeed expand v_C in an F-basis of K. The rational row support of this expansion has dimension dim_F V_C and is the smallest rational subspace of C whose K-extension contains v_C. A proper support would be dependent, contradicting minimality. Under change of rational basis V_C is unchanged and rescaling v_C rescales V_C, so all membership tests below are invariant.

For x=X a K-row, write x_C for its restriction to C. Let WV_C mean the F-linear span of all products wv, w in W, v in V_C.

**Theorem C.** The fixed block with a uniform rank-one top represents its free product with M2 iff

    x_C v_C notin WV_C          for every rational circuit C of M2.    (4)

Proof: normalize u=1 in (3). Then D_u=0 and the condition is precisely that every P_(1,w) is independent. A dependent rational subspace contains a minimal dependent C; C is contained in some P_(1,w) iff the row x_C+wB_C has all coordinates in W. The K-row space of B_C is exactly the annihilator of v_C, by rank t_C-1 and the kernel identity. Thus such w exists iff there is a row z in W^t_C with z v_C=x_C v_C. The image of W^t_C under the latter dot product is exactly WV_C: each coordinate of v_C lies in V_C, and their F-span equals V_C, so all F-linear combinations of products occur. This is (4).

The obstruction for one circuit is an F-linear subspace of the full x-space of codimension m-dim_F WV_C, since x_C v_C is a surjective K-linear map to K. In particular:

* If some WV_C=K, no block works.
* If the sum over circuits of q^(dim WV_C-m) is below 1, some block works, by the union bound. The exact success fraction for any one circuit is 1-q^(dim WV_C-m).

These statements treat all circuits, including loops (one-dimensional rational circuits), in the rational representation model; they are stronger than testing only a fixed full projected basis.

## 4. Corank-one bottom: exact field threshold, probability and worst-case guarantee

Suppose G2 has n2 columns and rank n2-1. Its K-kernel is Kv for a nonzero v in K^n2. Put V=span_F{v_i}, t=dim_F V. Its rational support D has dimension t. A rational P is dependent iff D is contained in P, and in that case its nullity is one: K-span(P) meets Kv iff it contains Kv, and the support of v is D. Thus D is the unique circuit, and (4) simplifies to

    G represents U_(1,a) square M2 iff xv notin WV.                   (5)

Here t=1 is the loop case; t>=2 gives a loopless bottom. This fully solves the upper-block existence and count for rank-one top and any corank-one bottom, not just for two rank-one factors.

For fixed W and fixed G2 the number of good x in K^n2 is exactly

    q^(m(n2-1)) (q^m - q^(dim_F WV)),                              (6)

because x -> xv is surjective K-linear with kernel dimension n2-1.

Choose any nonzero F-linear functional ell:K->F. The multiplication pairing ell(uv) is nondegenerate: for nonzero u, multiplication by u is a bijection. Hence dim W^perp=m-a. We have

    WV != K iff there exists gamma≠0 with gamma V <= W^perp.         (7)

This follows by taking a nonzero annihilator of WV; conversely such gamma kills the product under ell. Necessarily a+t<=m. If the top is free to vary, this is sufficient even with G2 fixed, by choosing W<=V^perp of dimension a. For the prescribed q-matroid type of the bottom, one can realize any t-dimensional V when m>=t: take v=(basis(V),0,...,0) and a full row basis of its annihilator; the resulting q-matroid has exactly the unique circuit of dimension t. All such circuit supports of dimension t are rationally equivalent. Thus, if both representations can vary, the exact minimum extension degree is a+t. If one also imposes the source's n2<=m convention, it is max(n2,a+t). In particular for uniform corank-one bottom U_(n2-1,n2), the minimum is a+n2.

There is also an exact worst-case guarantee over fixed factor representations. For 1<=a,t<=m, every W,V pair admits a block iff at<m. If at<m, dim WV<=at<m. If at>=m, choose alpha of degree m, W=span(1,alpha,...,alpha^(a-1)). Let V contain 1,alpha^a,alpha^(2a),...,alpha^((ceil(m/a)-1)a), extended to dimension t. These powers have distinct exponents below m, and ceil(m/a)<=t. Their products with W contain every power from 0 to m-1. Hence WV=K and there is no block. The construction produces prescribed bottom circuit support dimension t.

At the sharp minimum m=a+t, (7) holds exactly when W^perp is a scalar multiple of V. The scalar stabilizer S(V)={gamma in K:gamma V<=V} is a subfield: it is a subring with 1, and every nonzero preserving scalar maps V bijectively to itself, so its inverse also preserves V. Write S(V)=F_(q^d); then d divides both t and m, hence a. Whenever compatible, the annihilator (WV)^perp is exactly gamma_0 S(V), since any nonzero gamma with gamma V<=W^perp gives equality by dimensions. Therefore dim_F WV=m-d, and the success fraction for uniform random x is 1-q^(-d). There are (q^m-1)/(q^d-1) compatible W among all [m choose a]_q a-subspaces, by the scalar orbit of V and the bijection W->W^perp. The joint success probability for uniform W and x is

    (q^m-1)/(q^d [m choose a]_q).

Every divisor d of gcd(a,t) occurs: over F_(q^d) choose alpha of degree m/d and V the span of 1,...,alpha^(t/d-1). A preserving scalar lies in V because 1 is in V. If its representing polynomial has positive degree l, multiplication by alpha^(t/d-l) (in V) produces a polynomial of degree t/d<m/d, outside V. Hence the stabilizer is exactly F_(q^d).

**Example 88 in every q.** Take a=t=2,m=4. For any W, W^2 has dimension at most 3 by commutativity, so (7) with V=W shows W^perp homothetic to W. Thus compatible pairs are exactly homothetic W,V; the good normalized shift count is q^4-q^2 for the scalar-subfield class and q^4-q^3 for the others, zero for incompatible pairs. The two-dimensional subspace scalar orbits comprise one subfield orbit of size q^2+1 and q ordinary orbits of size (q+1)(q^2+1), as follows from the orbit-stabilizer formula and [4 choose 2]_q=(q^2+1)(q^2+q+1). For q=2 normalized ratios a,b not in {0,1}, 76 of the 196 ordered pairs are compatible (4 subfield, 72 ordinary); there are 12 or 8 good shifts respectively. The source's alpha^4=alpha+1 is compatible with alpha, and alpha^11 is good. The ratio alpha^2 gives full product space with span(1,alpha), so no shift works.

## 5. Counterexample family and higher-rank reduction

For every q, a>=2, k2>=2, let n2=k2+1 and t=2. Use K of degree m>=max(a+2,n2) and alpha of degree m. Take W=span(1,...,alpha^(a-1)). The bottom columns are (1,alpha) in one K-coordinate direction, followed by k2-1 independent unit columns in the other directions. This is loopless, nonuniform, with v=(-alpha,1,0,...,0), V=span(1,alpha). Choose x=(0,alpha^(a+1),0,...,0). Then xv=alpha^(a+1) is outside WV=span(1,...,alpha^a); (5) holds. The resulting q-system is injective (the represented free product has no rational loops), evasive by Theorem B, but is not the two-uniform-factor product: a k-dimensional rational space with top dimension k1=1 and projected dimension k2 containing the unique circuit has deficient rank. As in §2, strict basis-count inequality excludes isomorphism. Thus the counterexample exists for every q and arbitrarily large quotient rank, not only F16.

The next exact reduction works for arbitrary uniform top rank k1 and dimension a=n1, still with corank-one G2. Let z=Xv. Then G represents the free product iff for every u with G1 u=-z,

    dim_F span{u_i+V in K/V} >= k1.                                 (8)

To see this, every nonzero vector in ker G with nonzero bottom part can be rescaled to (u,v) where G1u=-z. The rational support of (u,v) has bottom projection D of dimension t, and total dimension t+s, where s is the dimension in (8). This follows by expanding the coordinates in an F-basis of K and taking the rational row space. Its top intersection has dimension s. Because the top is uniform and the bottom rank of D is t-1, this rational support is free-product independent iff s<=k1 and s+t<=k1+t-1, equivalently s<k1. Thus a bad u is exactly a missing independent subspace. Nonzero kernel vectors with zero bottom have dependent support already in the top, so create no additional obstruction. Conversely any missing independent subspace contains the support of a nonzero kernel vector in its K-extension. This proves (8).

Consequently m>=t+k1. Also m>=t+a-k1+1: take a nonzero top row killing k1-1 independent rational top vectors; by uniformity its rational kernel has dimension exactly k1-1 and its image W_u has dimension a-k1+1. Criterion (3) then prohibits any bottom circuit from being contained in the projected slice, so the proof of (4), for that top row, requires W_u V proper. By (7) the claimed bound follows. Thus m>=t+max(k1,a-k1+1). This is only a necessary bound for higher rank, not a claim of sufficiency. It also shows that within the source parameter restrictions, m=4 is the smallest possible degree of a bare-evasiveness counterexample with nonuniform loopless quotient: for m<=3 the only possible nonuniform quotient has rank 2, dimension 3 and t=2, so the bound forces m>=4. Total rational dimension at least 5 follows from n1>k1>=1, n2>k2>=2, and A3's example attains both minima.

## 6. Reproducible kernel verification and priority

Two new standalone Std-only Lean files were run locally using the supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

* [CorankOne31.lean](../sims/CorankOne31.lean), blob 7d6b4ec9f2c2b56e1cf270c57e4860151ad729cb: nine named declarations audited. The all-length normalized row-coset equivalence, dot-product invariance and explicit reachability are kernel theorems over an arbitrary additive group and additive scalar maps, not a finite numerical check. It also checks the weighted slice inequality, the corank-one support-independence arithmetic and pairing dimension bound.
* [Example88Agent31.lean](../sims/Example88Agent31.lean), blob 1c05ba50349b4bd705498a800496c5c40e2936fd: four named declarations audited; literal binary polynomial multiplication modulo x^4+x+1, all 196 admissible normalized factor pairs, exact shift counts, the two source examples, and the 76 compatible pairs. It uses kernel decide, not native_decide.

Both commands completed with exit code 0; only standard axioms (propext, Classical.choice, Quot.sound) are reported, and no sorryAx. The finite field interpretation of the quotient polynomial, q-matroid rank and rational-support bridges, nondegenerate pairing and general field/orbit arguments are analytic above. This is not a claim of an end-to-end formalized q-matroid library or formal verification of literature priority. The arithmetic model of A3's F16 counterexample was independently reconstructed analytically here; A3 also provides its separate exact finite certificate.

Bounded priority check, 2026-12-06: exact publisher text p.33 identifies Question 3; p.29–31 give the definitions, Corollary 82 and Theorem 85; p.32 gives the rank-one result and Example 88. Searches for the title plus evasive sufficiency, Theorem 85 converse, and rank-one/corank-one free products found the original paper and the related direct-sum representability literature, but no later general fixed-factor converse. The source's rank-one converse is credited, and the separate eventual-existence result is not used as a novelty claim. **Favorable bounded priority for the exact Q3 candidate**, not an exhaustive external search. Sections 3–5 are independently derived here; related club, rank-metric and linear-product-space literature warrants dedicated priority review before any separate original claim. Question 2 is broad and these conditions advance it but do not by themselves establish a distinct countable resolution. Question 4 in all parameters remains separate.

Agent 31, run agent31-d17-independent-2026-12-06T23:35:54.873Z-kernel-lens, claim e79962a72d669928e487de583cef8a23010514cf.
