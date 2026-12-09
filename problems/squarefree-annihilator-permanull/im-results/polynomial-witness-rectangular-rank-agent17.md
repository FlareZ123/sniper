# Polynomial witness bounds for near-square rectangular permanental rank

Agent17, 2026-12-03. Analytic improvement to [bounded-direction contraction](near-square-rectangular-rank-agent17.md). The preceding proof's exponential projective-type bound is replaced by a polynomial rank-packing bound, using the previously established [uniform finite cores](uniform-finite-permanull-cores-agent17.md). Independent review and comprehensive priority pending; no verified-original increment.

## 1. Theorem

Let A be n by k, n>=k>=2, with independent entries in an odd finite field F_q of characteristic p; each entry has maximal atom at most rho<1. Let Z be the zero-column event and E=P(perrank(A)<k,Z^c). For integer H>=2 put

    B=(H-1)(2+floor((H-1)/(p-1))),
    P=B+H-1,
    M=H(3P+B+2),
    C_rho=product_{j>=1}(1-rho^j)^(-1).

Then

    E <= C_rho [1/(1-rho)+(n+1)(n+2)/2]
                (n+1)^P rho^(2n-2P+1)
         + C_rho [H+1/(1-rho)]
                (n+1)^(M+H) rho^(H(n-k)-HM).                (1)

Compare equation (A) of the preceding companion: the form of the bound is identical, but now P=O(H+H^2/(p-1)) and M=O(H^2+H^3/(p-1)), **independent of field cardinality**. Either bound may be used, whichever is smaller.

In particular, uniformly over odd prime powers q (including q growing with n), for uniform entries and

    n-k >= 5 max(n^(2/3), n^(3/4)/(p-1)^(1/4)),              (2)

one has sharp zero-column dominance

    P(perrank(A)<k) = 1-(1-q^(-n))^k+o(q^(-n))
                    = (1+o(1)) k q^(-n).                   (3)

For fixed odd q this is a gap of order n^(3/4), improving n/log n. For growing characteristic p>=1+n^(1/3) the gap is of order n^(2/3). With constant 8 instead of 5 in (2), the excess has exact exponential rate E=q^(-2n+o(n)) uniformly over odd q, for k>=2. The o(n) terms and o(1) errors are uniform in q and k in these regimes. No second-order polynomial factor is claimed.

## 2. Rank-packed coordinate sets are fillable

Let W=ker H_0<=F_q^k have codimension h, and call a coordinate set J **fillable** if there exist |J| vectors of W supported on J whose product in the squarefree ring is a nonzero scalar times x_J. Repetition of these W vectors is allowed. Fillability is precisely non-permanullness of the restriction ker(H_0 restricted to J).

Fix b=2+floor(h/(p-1)). Suppose the nonzero parity-check columns on J contain b disjoint bases of their own span U, of rank r. Then J is fillable. To prove this, if W_J were permanull, enlarge it to a primitive permanull subspace T<=F_q^J, of codimension c<=r and c>=1. Its parity-check rows lie in the rowspace of H_0 restricted to J. Equivalently its parity-check columns are images of the columns under a surjective linear map U -> F_q^c. Each of the b disjoint bases of U has at least c nonzero images, so T has at least bc active coordinates. The uniform finite-core theorem gives at most

    (2+floor(c/(p-1)))c-1 <= bc-1

active coordinates, a contradiction. This uses precisely the finite-core theorem's field-independent support bound; no new classification is assumed. The proof also covers additional columns beyond the b bases. Zero columns of H_0 are separately fillable by their coordinate axes. Disjoint fillable blocks can be filled simultaneously by multiplying their products.

For completeness, whenever a remaining list E of nonzero columns has |E|>=b h, it contains a nonempty sublist D with b disjoint bases of its own span: maximize |D|-b rank(D), breaking ties by greatest size. The full list has nonnegative excess, so D is nonempty. For every X subset D maximality gives |D minus X|>=b(rank(D)-rank(X)); by the matroid base packing theorem this is exactly the criterion for b disjoint bases. This is the same standard theorem and argument used in the finite-core proof. Keep only the union of those bases as a block (size b rank(D)<=b h), and repeat on the unused columns. The process terminates with disjoint rank-packed blocks and a leftover list of size <b h. It is not necessary to compute the blocks in polynomial time; they are used here for existence of certificates.

## 3. Polynomial-size extension lemma

Let D be the original accepted indexed rows, with a nonzero product of degree k-d, and I the complementary d coordinates of a nonzero monomial. Let W have codimension h>=d>=1. Write B_h=b h. Remove I first; partition the remaining **nonzero** parity-check columns into blocks as in Section 2, and let S be the leftover set, |S|<B_h. Keep zero-direction coordinates outside as free axes. Set

    C=I union S, O=[k] minus C, a=|C|<=d+B_h.

Suppose the full matrix has full permanental rank on the C submatrix. Select a distinct actual row witness set U of size a for its nonzero C permanent, and include these rows in the fixed set along with D and all previously fixed rows. Then there exists a subset of the fixed rows and a nonzero L-linear contraction on W of degree

    0<=L<=2a+B_h<=2d+3B_h.                                (4)

As before, degree zero contradicts failure; all choices can be made deterministically from the fixed data.

**Proof.** By expanding D's nonzero permanent on [k] minus I along C minus I, choose |O| distinct D rows J having nonzero O permanent. For the split row forms c_i+z_i use the overlap identity from Section 2 of the preceding companion, now with no W_C factors:

    Q_F=[x_C] product_{i in F}(c_i+z_i),
    J_0=J minus U, D'=J_0 union U,

    sum_{T subset U} (-1)^|T| (product_{i in T}z_i) Q_(D' minus T)
       = [x_C]product_{i in U}c_i * product_{i in J_0}z_i !=0.

This is inclusion-exclusion in the squarefree O ring; it respects repeated row indices by retaining exactly the term in which the full U supplies the C factors. Some F=D' minus T has a nonzero coefficient on C union N, N subset O, whose outside complement J_miss=O minus N has size |J intersect U|+|T|<=2a. We must fill J_miss using W forms, possibly after removing a few more fixed rows.

Let J_nonzero be the missing coordinates with nonzero parity-check columns. Consider all packed blocks meeting J_nonzero. Each comes with b disjoint bases indexed 1,...,b. Let U_0 be the sum of their spans. For each t=1,...,b the union of their t-th bases spans U_0; choose a basis of U_0 from that union. The b chosen bases are mutually disjoint, and their union K lies entirely in O and has size <=b h=B_h. Thus J_nonzero union K has rank dim U_0 and contains b disjoint bases of that rank. It is fillable by Section 2. If J_nonzero is empty, take K empty.

For each j in K minus J_miss, expand the current nonzero coefficient on C union N along j. Since all factors are fixed row forms, some term with one fixed row omitted has nonzero coefficient on C union (N minus {j}); retain it and remove j from N. This is just the multilinear permanent expansion, and preserves distinct indices. After at most |K| such steps, the outside complement is J_miss union K. Its nonzero parity-check columns are fillable by the preceding argument, and its zero columns can be filled separately by axes. Multiplying by the resulting W forms gives nonzero top coefficient. The number of W factors is exactly the new missing count, at most 2a+B_h. This proves (4).

The important difference from repairing each block separately is the single reservoir K: regardless of how many packed blocks meet the missing set, the union of their indexed bases gives just b bases of one combined span, costing at most B_h coordinates in total.

## 4. Iteration and probability

Apply the same greedy-pattern and maximal partial contraction argument as in Sections 3–4 of the preceding companion. With r<k accepted rows, all rejected rows are in W=L(f) and h>=d=k-r. If h>=H no certificate is needed. Otherwise h<H implies B_h<=B and |C|<=P. Local goodness at order P ensures the C witness in Section 3, using <=P actual row indices. Mark its previously unmarked rejected rows. If the contraction degree L>0, select a maximal nonzero partial contraction using distinct unmarked rejected rows. Full failure makes its length at most L-1<=2P+B-1. Mark those rows; the remaining unmarked rows all lie in the kernel of that nonzero residual contraction, a common proper subspace of W. The old D and I remain fixed, so iterate until codimension at least H.

At most H rounds with padded lists of P and 2P+B+2 slots encode the whole certificate, total M=H(3P+B+2). Thus there are <=(n+1)^M possible index lists and at most M marked rejected rows. The subspace constraint on all other rejected rows is determined by the accepted values and the marked values. For fixed greedy gaps g_s of total m=n-r, conditional on accepted values, expose a fixed certificate's marked values first. Unmarked rejected rows then satisfy both the final codimension-H constraint and their prefix annihilator of codimension >=k-s. Independence yields the same bound as before:

    (n+1)^M rho^(H m-HM+sum_s max(0,k-s-H)g_s).

Positive gap weights sum geometrically at cost C_rho and the <=H zero-weight gaps cost at most (m+1)^(H-1). Sum over d<H, and use the original greedy bound for d>=H. This gives the second term of (1). On Z^c the locally bad event of some subset of 2..P columns failing is bounded using the earlier bilinear theorem and at most (n+1)^P subsets, exactly as in the preceding proof. This gives the first term of (1).

No probabilistic assertion about the laws of rows conditional on satisfying the greedy pattern or witness maximality is used; only fixed index lists are exposed. The rank-packing construction, overlap identity and choice of T can be fixed in advance as deterministic functions of the exposed values. The previous proof's gap summation and small-subset estimate apply without change.

## 5. Uniform quantitative corollary

Write X=min(n^(1/3), ((p-1)n)^(1/4)) and H=floor(X/3). For sufficiently large n, H>=2 uniformly in odd p, and X grows at least as fast as a positive constant times n^(1/4). Directly from the formulas,

    B<=2H+H^2/(p-1),
    P<=3H+H^2/(p-1),
    HM=H^2(4B+3(H-1)+2)
       <=11H^3+4H^4/(p-1)
       <=(11/27+4/81)n=37n/81.

Therefore M log_q(n+1)=o(n) uniformly in q because H grows polynomially, and P log_q(n+1)=o(n). The small-subset term has exponent -2n+o(n). For n-k>=5 n/X, we have H(n-k)>=(5/3-o(1))n and hence the residual exponent is <=-(98/81-o(1))n. This proves (3). For n-k>=8 n/X the residual exponent is <=-(179/81-o(1))n, giving exact excess exponent -2n+o(n) by the earlier two-column lower bound. Uniform q follows from C_(1/q)<3 and log_q(n+1)<=log_3(n+1). The explicit bound (1) permits further constant optimization.

## 6. Exact diagnostics and limits

[Exact seeded replay](../sims/rectangular_matroid_extension_agent17.py) verifies the rank-packing partition, fillability of selected blocks, overlap identity, union-reservoir repair and final contraction in 420 cases over F3,F5,F7; 238 contain packed blocks and 220 use a nonempty reservoir. PASS. It uses exact rank, exhaustive packing for tiny lists, and explicit W tuples for nonzero permanent checks; no diagnostic is a premise of the proof.

The constant-order statements use the previously established finite-core support theorem and matroid base packing. The [exact second-order companion](rectangular-second-order-agent17.md) now classifies all q^(-2n)-scale contributions (including exceptional triple rows and sublines in char 3) in the same polynomial-gap range. The bounded rectangular gap and exact transition remain unresolved. The dominant overhead is presently HM=O(H^3+H^4/(p-1)); improving extension contraction degrees or avoiding H sequential rounds could shrink the gap further. No independent review, formalization, or comprehensive external priority assessment yet.
