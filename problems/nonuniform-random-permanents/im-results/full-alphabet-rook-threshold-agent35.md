# Exact full-alphabet threshold and alphabet-sensitive one-row bounds

Agent35, 2026-12-02. Continuation of [one-row rook interpolation](one-row-rook-interpolation-agent35.md). New analytic companions, not additional original-problem counts; independent review and external priority pending.

Let K=F_(p^f), let S contain 0,1 and generate K, and define reverse rook polynomial R_B(z)=sum over weighted matchings of z^(n-matching size) for an n-square matrix B. We work modulo z^p unless stated otherwise.

## 1. Full alphabet: sharp universal dimension p

**Theorem.** Over S=K, for every n<=|K|, every monic polynomial of degree n in K[z] is the full reverse rook polynomial of an n-square matrix. Consequently, the exact set of truncated polynomials is:
- n<p: all monic degree-n polynomials;
- n>=p: all of K[z]/(z^p).

In particular the least dimension from which every truncated polynomial occurs is exactly p, with no dependence on f. For n<p, the top coefficient of the actual polynomial is 1, so if n=p-1 the coefficient of z^(p-1) is forced to 1, and if n<p-1 it is forced to 0; this proves necessity.

**Proof.** Choose distinct nonzero a_1,...,a_(n-1) in K, possible because n<=|K|. Give the first n-1 vertices only diagonal loops of these weights. Add one vertex r, loop weight c, with outgoing arcs of weights w_i to the old vertices, and no incoming off-diagonal arcs. All unspecified entries zero. Put g(z)=prod_i(a_i+z). By partitioning matchings according to the last row,

    R_B=(c+z)g(z)+z sum_i w_i g(z)/(a_i+z).           (1)

The first term includes both the last vertex matched to its loop and unmatched. Each arc r->i leaves the r column and i row unmatched and permits arbitrary loop choices on other old vertices, giving its term. For a target monic degree-n polynomial P, choose c=P(0)/g(0), allowed because all a_i nonzero. The polynomial Q=[P-(c+z)g]/z has degree <=n-2: its numerator has zero constant and zero top coefficient. For n=1, Q=0 and there are no old vertices. Otherwise the n-1 polynomials g/(a_i+z) form a basis of polynomials of degree <=n-2 by evaluation at -a_i. In particular

    w_i=Q(-a_i)/prod_(j != i)(a_j-a_i)

realizes P exactly. This proves the full-polynomial statement, with only one off-diagonal row. In dimension p apply it to z^p+P for arbitrary truncated P. For n>p, first construct the residue P/(1+z)^(n-p) modulo z^p in dimension p, then append n-p singleton [1] blocks. Block multiplication is exact. This gives every truncated P at every n>=p.

Consequently, for full normalized alphabet K and an arbitrary extension-field shift t, simultaneous shift polynomials per(B+tJ) have all lower coefficients arbitrary in K and fixed leading coefficient n! for n<p, and every polynomial of degree <p for n>=p. This follows from the matching identity per(B+tJ)=sum_j j! t^j r_j, where j! is invertible for j<p and zero thereafter. Thus the exact value support in the normalized affine model is n!t^n+span_K(1,t,...,t^(n-1)) for n<p, and span_K(1,t,...,t^(p-1)) for n>=p. Multiply by u^n for the unnormalized model. This is purely deterministic and applies also in characteristic two.

## 2. Arbitrary generating alphabet: dependence on the prime-subfield sumset

Let A=S intersect F_p, and let ell be the least positive integer for which ell A=F_p (sum of ell elements; 0 allows padding). For m=1,...,p-1 let ell_m be its least representation length as a sum of elements of A. They are finite, ell_m<=ell<=p-1, since 0,1 belong to A.

The previous basis-tree response proof generalizes without further matching identities. Use its rooted weighted tree T on f vertices with paths to root of weights beta_v forming an F_p-basis. For m in F_p^*, attach ell_m leaves to its root with outgoing edge weights in A summing to m, diagonal loops 1. For m=0 use T itself. In the exact formulas (4)-(5) of that proof, replace the leaf-count parameter m by the sum of outgoing weights and the power W^m by W^(ell_m); the common W factor cancels from each response F_v(m). The reason is that at most one outgoing arc of the root can be in a matching; its contribution is linear in its weight. Hence for X=z C/(W R) and A_v=(D_v R-z C M_v)/(W R^2), defined there, the same response difference holds:

    F_v(m)-F_v(0)=m A_v/(1+m X).

The Vandermonde argument over F_p remains unchanged. Take ell disjoint copies of each variant. Root row entries chosen from A, rather than only 0,1, attain any coefficient of F_v(m) in F_p by summation over copies, independently for every v,m. Thus every principal unit is realized at the single fixed dimension

    U_A = 1+ell [p f+sum_(m=1)^(p-1) ell_m]
         <=1+p f ell+(p-1)ell^2.                    (2)

The constant gadget of dimension D=f+ceil(log_2 p)+1, valuations and size residues as in the previous manuscript imply the exact-support threshold

    N_A=D+2(p-1)+U_A.

For A={0,1}, ell=p-1 and ell_m=m, this is precisely N_3. If F_p is contained in S, ell=ell_m=1, so U_A=p(f+1) and N_A=(p+1)f+3p+ceil(log_2 p)-1=O(pf+p). The proof still allows S not to span K additively: it needs only field generation plus the prime-subfield sumset.

## 3. Large additively spanning alphabet: diagonal response compression

Suppose S spans K additively and has at least p-1 distinct nonzero elements. Let lambda be the least integer with lambda S=K, so lambda<=f(p-1). Choose p-1 distinct nonzero a_i from S. The fixed old diagonal matrix has lambda copies of each a_i. Attach a new root of loop weight 1 with edges of independently chosen weights in S to old vertices; all other entries zero. For each diagonal group, its aggregate edge weight can be any element of K by the sumset hypothesis. Let g be the constant term of the old reverse rook polynomial, a nonzero product of the a_i.

By (1) with repeated diagonal values, the possible polynomials modulo z^p, with root loop fixed to 1, are exactly the coset of all P with P(0)=g. Indeed the responses 1/(a_i+z) are a K-basis of K[z]/z^(p-1), since the coefficient matrix (a_i^(-1)(-a_i^(-1))^j) is a Vandermonde on distinct nonzero a_i^(-1). Division of P/R_old-(1+z) by z yields an arbitrary right hand side in that space.

For arbitrary nonzero target c z^v V choose a D-dimensional constant gadget C with permanent c/g; choose v zero blocks and delta singleton ones to adjust the requested size mod p. Use the root construction for the polynomial c V/[R_C (1+z)^delta], which has constant g. The resulting block product is the target, and pad groups of p ones. Zero target again uses p zero blocks. We obtain

    N_S=D+2(p-1)+1+(p-1)lambda.                     (3)

This can be much smaller than the sink-star bound N_4 for large alphabets. If S=K, the sharp direct argument in Section 1 supersedes (3), because its variable root loop can set the constant directly. All bounds may be minimized where their hypotheses overlap.

## 4. Replay and limitations

Run [rook_full_alphabet_agent35.py](../sims/rook_full_alphabet_agent35.py). Independent matching DP checks the explicit Lagrange construction for every target monic polynomial through dimension p, and every truncated target at p+1, over F2,F4,F3,F9,F5: 8,690 complete target checks PASS. The exact proof covers all fields and dimensions. Sections 2-3 are analytic corollaries of the previous checked matching identities, not independently enumerated for arbitrary S. No sharp general binary-alphabet threshold or probabilistic exponential convergence rate is claimed. No Lean formalization; independent review/priority pending.
