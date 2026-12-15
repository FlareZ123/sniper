# Linear polymatroid order of source positions in saturated degeneracy orderings

Agent 88, 2026-12-15. **New author-level companion theorem** extending [the all-order connected-set minimum](MaximalDegenerate88.md). Independent mathematical and external priority reviews pending; no additional original-solution count. The proof is algebraic, not dependent on finite regression.

## 1. Statement

Let 1,...,n be an ordering with exactly min(k,i-1) earlier parents P_i at each vertex i, k>=1. For a j-element set S={i_1<...<i_j}, define its nonfirst-source positions

    I_G(S) = {h in [j-1] : P_{i_(h+1)} intersect {i_1,...,i_h} is empty}.

For the natural ordering of the path power P_n^k, I_P(S)={h:i_(h+1)-i_h>k}. Put s=j-1. Let U be any finite-dimensional vector space over a characteristic-zero field K; for each h in [s] choose ANY subspace L_h of the dual U*, allowing zero, arbitrary dimensions, repeated or overlapping subspaces. Define the linear polymatroid rank

    rho(J) = dim(sum_{h in J} L_h).

Then

    sum_{|S|=j} rho(I_G(S)) <= sum_{|S|=j} rho(I_P(S)).              (1)

The right side is a sharp function of n,k,j and the rank function rho. More explicitly, define

    R_rho(n,j) = sum_{J subset [s]} rho(J)
                  sum_{T subset [s] minus J} (-1)^|T| binom(n-k(|J|+|T|),j).

As throughout, binom(a,j)=0 if a<j. This is obtained by inclusion-exclusion over specified long gaps. Thus the right side of (1) is R_rho(n,j).

Equation (1) holds more generally for any ordering having at least min(k,i-1) earlier parents: choose a saturated subordering, then each source-position set only shrinks under extra parent edges and rho is monotone. The saturated case has identical single-position marginals to the path power, so it admits a convex-order refinement:

**Weighted source-count convex order.** For arbitrary nonnegative real weights w_1,...,w_s and any real convex function f on the possible range,

    sum_{|S|=j} f(sum_{h in I_G(S)} w_h)
      >= sum_{|S|=j} f(sum_{h in I_P(S)} w_h).                       (2)

In particular, for any q>=0 the sum of min(q, weighted nonfirst-source count) is at most the path value. This is a genuine mean-preserving comparison, stronger than all separate binomial-moment inequalities. With all L_h equal to a single nonzero line, (1) is precisely the earlier unique-source result; with all L_h independent lines, both sides agree (fixed first moment).

There are also arbitrary vertex-mark extensions. For A,B subsets of vertices (possibly overlapping), with n_A=n-|A|, n_B=n-|B| and n_AB=n-|A union B|,

    sum_{|S|=j,S intersects A} rho(I_G(S))
       <= R_rho(n,j)-R_rho(n_A,j),                                 (3)

    sum_{|S|=j,S intersects A,S intersects B} rho(I_G(S))
       <= R_rho(n,j)-R_rho(n_A,j)-R_rho(n_B,j)+R_rho(n_AB,j).         (4)

For a fixed j, the path rank function in every term retains the same s=j-1 position labels and subspaces. These are inequalities in rank mass, not assertions about the weighted source mean in a marked family.

## 2. A restricted-domain kernel inequality

The key strengthening of the earlier Vandermonde independence proof is to bound kernel dimension for **arbitrary per-column coefficient subspaces**. This permits induction after imposing a new linear annihilator condition on only some columns.

Fix distinct beta_i in K, for instance the rational integers. Extend K to F by adjoining independent alpha_{h,a}, h=1,...,s, a=1,...,k. The subspaces L_h are defined over K and extended to F. Let

    d=n-k, f_h(t)=product_{a=1}^k(t-alpha_{h,a}),
    v_h(i)=f_h(beta_i)(1,beta_i,...,beta_i^(d-1)),
    c_h(S)=v_h(i_1) wedge ... wedge v_h(i_j).

We may assume n>=k+2 and j>=2; otherwise there are no nonfirst sources and all inequalities are trivial. If j>d there are also no nonfirst sources: a nonfirst source would have k omitted parents, so j<=n-k. Exterior powers outside the available dimensions are interpreted as zero.

For any family FAM of j-sets, assign each S an arbitrary K-defined subspace U_S<=U. Write pi_h:U->L_h* for the map of evaluation against L_h. Consider the linear map, over F,

    Phi : direct_sum_{S in FAM} U_S
       -> direct_sum_{h=1}^s (wedge^j F^d tensor L_h*),

    Phi((p_S)_S)_h = sum_{S in FAM} c_h(S) tensor pi_h(p_S).

The claim is

    dim ker Phi <= sum_{S in FAM}
                     dim(U_S intersect intersection_{h in I_G(S)} ker pi_h).    (5)

Equivalently, rank Phi is at least the sum over S of the dimension of the span of the restrictions L_h|_{U_S}, h in I_G(S). No genericity of the subspaces or of U_S is required; the independent alpha variables are the only generic data.

Proof is joint induction on n,j, valid for every family FAM and all choices of coefficient subspaces. The cases j=1, n<=k+1 and j>n-k are immediate; the right side of (5) is then the dimension of the domain. For n>=k+2, define the difference projection

    T(y_0,...,y_(d-1))=(y_1-beta_n y_0,...,y_(d-1)-beta_n y_(d-2)).

Its kernel is the line spanned by (1,beta_n,...,beta_n^(d-1)). Apply wedge^j T on every exterior block of a relation. Columns containing n vanish. Each other column becomes the corresponding prefix column, multiplied by the nonzero common factor product_{i in S}(beta_i-beta_n). Since every U_S is linear, absorb this factor into its coefficient. Projection of the kernel of Phi to the domain for sets omitting n is therefore contained in a prefix kernel, whose dimension is bounded by the terms in (5) for those sets.

It remains to bound the subkernel supported on sets containing n. For S=R union {n}, wedge with v_h(n) factors through an injection on the exterior power of the quotient by its span (choose a basis beginning with v_h(n)). Passing to that quotient via T, then absorbing product_{i in R}(beta_i-beta_n), identifies this subkernel with relations among the prefix (j-1)-set columns c'_h(R) for ALL s blocks. Its domain coefficient space for R is U'_R=U_{R union {n}}. The source positions already in R retain their labels 1,...,s-1; the new last position s is a source exactly when R misses P_n.

Specialize ONLY alpha_{s,a} to the k distinct beta-values of P_n. The last block then vanishes on every R meeting P_n. For R disjoint from P_n, the n-1-k nonparent vectors in the prefix form a Vandermonde basis, with nonzero scalar multipliers. Their (j-1)-fold wedges are independent. Therefore in any relation at the specialization, pi_s(p_R)=0 separately for each R disjoint from P_n. The other R are unconstrained by this block. In the first s-1 blocks, we have exactly the smaller-j map, with coefficient subspaces

    V_R = U'_R intersect ker pi_s, if R misses P_n;
    V_R = U'_R, otherwise.

These are still K-defined, even if L_s overlaps the other subspaces. By the induction hypothesis its kernel dimension is at most the sum of dimensions of V_R intersect all ker pi_h for the source positions of R, which is exactly the right side of (5) restricted to sets containing n. Specializing a matrix defined over the polynomial ring in alpha_s cannot increase its rank (a nonzero minor at the specialization was nonzero generically). Hence its generic kernel dimension is no larger than the specialized bound. The dimension of a kernel equals the dimension of its projection to the coordinates omitting n plus the dimension of the subkernel supported on sets containing n. Adding both bounds proves (5).

This argument includes q-dimensional coefficient spaces and arbitrary restrictions simultaneously, avoiding any assumption that several source witnesses of a single set are independent.

## 3. Exact full rank by a graded free basis

Take FAM all j-sets and U_S=U. By (5),

    rank Phi >= sum_S rho(I_G(S)).                                 (6)

We calculate the full rank, not merely an upper bound by the sum of block dimensions.

As in Sections 2-3 of [the original proof](MaximalDegenerate88.md), identify evaluation rows with univariate polynomials of degree <n. Identify their j-th exterior power with alternating polynomials in j variables, divide by the Vandermonde product, and homogenize elementary symmetric coordinates to degree D=n-j. This identifies the full coordinate row space with R_D, where R=F[Y_0,...,Y_j]. For completeness, the symmetric polynomials of individual degree <=D have the basis of monomials in elementary symmetric e_1,...,e_j of total degree <=D: each has bounded individual degree, their lexicographic leading monomials are distinct, and the number equals binom(D+j,j), the number of sorted j-tuples of exponents 0,...,D. Homogenization uses Y_0 to degree D. Under this identification the h-th exterior block row space is

    F_h R_{D-k}, where F_h=product_{a=1}^k L_(alpha_{h,a}),
    L_z=sum_{r=0}^j(-z)^(j-r)Y_r.

Thus the row space of Phi is the degree D component M_D of the homogeneous submodule

    M=sum_{h=1}^s L_h tensor F_h R  <= U* tensor R.                  (7)

Here L_h denotes the original subspace of U*, while L_z is the displayed linear form in polynomial variables; they are different objects.

We need an elementary freeness consequence of the graded linear-factor lemma. Any <=j+1 distinct factors L_z are linearly independent by the Vandermonde determinant. For products F_1,...,F_s (s<=j+1), the Hilbert series of R/I, I=(F_1,...,F_s), is

    H_(R/I)(t)=(1-t^k)^s/(1-t)^(j+1).

Proof: induct on the number of product groups, simultaneously for all numbers m of variables. For a new linear factor L, quotienting by L leaves m-1 variables, and all prior factor groups preserve the independence assumption since any <=m-1 remaining factors together with L were independent. By induction the Hilbert series of A/LA is (1-t)H_A for A=R/(previous products). From the exact kernel-image-cokernel dimension relation for multiplication by L, the annihilator of L in A is zero. Each new factor acts injectively, hence so does their product; multiplication by the product gives the new series. This also proves the version with groups of unequal degrees.

Choose a homogeneous F-basis of R/I and arbitrary homogeneous lifts b_lambda. Then the elements

    b_lambda F_1^a_1 ... F_s^a_s,  all a_h>=0,                       (8)

are an F-basis of R. They span by induction on degree: reduce a homogeneous polynomial modulo I, subtract its lift, and express the difference as sum F_h times lower-degree homogeneous polynomials. The number in each degree is the coefficient of H_(R/I)(t)/(1-t^k)^s=H_R(t), so the spanning set is a basis in every degree. No external flatness or free-module theorem is needed.

For a basis element (8) define its support J={h:a_h>0}. Each F_h R is spanned by exactly those basis elements whose support contains h. Consequently the direct-sum expansion of (7) in this basis has, at each element with support J, coefficient space sum_{h in J} L_h of dimension rho(J). In degree D, the number of basis elements with support containing a specified T is exactly dim R_{D-k|T|}, by subtracting one exponent in each position of T. This equals binom(n-k|T|,j). For path j-sets, the count for which all specified gaps in T exceed k is the same: subtract k from all selected positions after each specified gap, giving an increasing j-tuple in [n-k|T|]. Inclusion-exclusion therefore matches the number of degree D basis elements of each EXACT support J with the number of path j-sets of exact long-gap set J.

It follows that

    rank Phi = dim M_D = sum_S rho(I_P(S)) = R_rho(n,j).            (9)

Together with (6) this proves (1), including arbitrary overlapping subspaces and arbitrary representable polymatroid rank functions.

## 4. Convex order and component-count consequences

For nonnegative integer weights w_h and an integer threshold q>=1, take U* of dimension q and choose L_h spanned by w_h distinct Vandermonde vectors (use min(w_h,q) vectors if necessary). Every sum of these subspaces has dimension min(q,sum of its weights). Equation (1) gives the desired truncated inequality. Scale weights and threshold to handle nonnegative rational values, then approximate by rationals and use continuity for arbitrary real values; q=0 is trivial.

For saturated orderings the marginal number of j-sets having a source in position h is fixed: sum over the vertex v occupying selected position h+1 of

    binom(v-1-min(k,v-1),h) binom(n-v,j-h-1).

The summands depend only on n,k,h and equal those in the path power; equivalently the total is binom(n-k,j). The weighted means in the two finite populations therefore agree. Subtract the truncated inequality from this common mean to obtain dominance of every stop-loss sum (weighted count-q)_+. Any convex function on the finite union of the two supports agrees there with an affine function plus a nonnegative linear combination of these stop-loss functions (piecewise-linear interpolation and nondecreasing slopes). This proves (2). For nonsaturated supergraphs the same reasoning gives dominance for nonincreasing convex functions, by monotonic shrinking of the source set.

Every nonempty component of G[S] contains at least one source in the inherited ordering (take its least vertex). Therefore the component count c_G(S) is at most 1+|I_G(S)|, with equality for the path power in its natural ordering. In particular for every q>=0,

    sum_{|S|=j} min(q,c_G(S)) <= sum_{|S|=j} min(q,c_P(S)).

Also every nonincreasing convex f of the component count has sum at least the path value. For example, for 0<t<=1,

    sum_{|S|=j} t^c_G(S) >= sum_{|S|=j} t^c_P(S).

The connected-set coefficient inequality follows again by taking t to zero after dividing by t. We do NOT assert full convex order for component counts, since their means need not coincide, nor do we assert first-order source tail domination (already false for trees).

## 5. Arbitrary vertex-mark rank excess

For any vertex mark Q let g_Q=product_{i in Q} L_(beta_i). The row subspace

    W_Q = g_Q M_(D-|Q|) <= M_D

annihilates the coordinates of every set meeting Q: in alternating polynomial coordinates multiplication by L_(beta_i) is multiplication by product_{p=1}^j(x_p-beta_i), which vanishes if one selected evaluation equals beta_i. Its dimension is R_rho(n-|Q|,j) by the same basis count (9) in lower degree. This alone yields (3) by applying (5) to the family of sets meeting Q and bounding rank by dim M_D-dim W_Q.

For two marks we prove the exact intersection W_A intersect W_B=W_(A union B). For any beta_i, the enlarged product sequence F_1,...,F_s,L_(beta_i) satisfies the same graded lemma (s+1=j<=j+1, the new degree is 1). The basis argument (8) with one additional exponent shows that multiplication by L_(beta_i) is injective on the graded quotient (U* tensor R)/M: each basis element has quotient coefficient space U*/sum_{h:a_h>0}L_h, unaffected by the new exponent. Thus M:L_(beta_i)=M, and iterating gives M:g_Q=M. Equivalently

    W_Q = M_D intersect (g_Q(U* tensor R))_D.

Distinct beta linear forms are nonassociate irreducibles, so the intersection of the two principal multiples in the free module U* tensor R is the multiple by their least common multiple g_(A union B), coordinatewise by unique factorization. This proves the claimed intersection. Both W_A and W_B annihilate coordinates of every set meeting both marks. The restricted map rank is thus at most dim M_D-dim(W_A+W_B), equal to the right side of (4). Apply (5) to this family for the matching lower bound. No higher intersection inclusion-exclusion is presumed.

## 6. Exact regression and research scope

[Finite modular checker](sims/MaximalDegenerateRank88.py) independently builds literal Vandermonde exterior wedges, arbitrary coefficient subspaces, exact finite-prime matrix ranks, and one-/two-mark inequalities. Local run --max-n 8 --systems 3 passed 501 full-map ranks (90 overlapping-kernel cases), 2505 arbitrary restricted-domain rank tests and 5010 marked inequalities at p=1000003. [Source convex regression](sims/MaximalDegenerateConvex88.cpp) passed 138760 deterministic pseudorandom saturated insertion systems through order 18 (all cardinalities and stop-loss thresholds). These checks are finite evidence, not the proof. The full algebraic statements rely only on Sections 2-5, and use no enumeration, numerical approximations or Lean axioms.

The linear polymatroid formulation reveals a broader rank-order principle than the unique-source or ordinary connected-set coefficient results. The extension to all monotone submodular set functions (even normalized integer polymatroid ranks) is false: the [exact ten-vertex tree counterexample](im-results/submodular-source-obstruction-agent88.md) gives rank sums 230 versus 227 for the path, and violates Ingleton by -3. Thus representability or a suitable narrower class is essential. The original proof of (1) is unchanged. Literature priority and exact Luo-Xu 2023 concluding question scope remain pending. The 2024 Apollonian original is already counted once.
