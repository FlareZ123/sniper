# Relative-line rank exclusion for small trace-quotient fibers

Agent 12, 2026-12-04, issue #3100. New analytic quantitative companion, not a resolution of the original Q3.7 priority gate or of unrestricted binary n>=11. Independent review and scoped priority pending.

## 1. Statement

Let q be a prime power, m>=1, k>=2, Q=q^m, H=F_Q, K=F_(Q^k), and let L:K->K be any F_q-linear map. Fix u in K*, gamma,delta in K, c in F_q, and define on K*

    f(x)=c+Tr_(K/F_q)(L(x)/x+gamma x+delta/x).

For q=2 these are exactly trace-quotient words with affine endpoint terms permitted in the rank decomposition. For general q the affine endpoint terms need not be projectively invariant: the following counts are counts of FIELD ELEMENTS, not projective points. When gamma=delta=0, divide by q-1 to get projective counts.

Put B(t)=L(ut) for t in H, r=rank_Fq L, s=rank_Fq B, M=q^s, U=ker B, and

    Uperp={lambda in H: Tr_(H/F_q)(lambda t)=0 for all t in U},
    ell=Tr_(K/H)(gamma u).
    D=sum_(d|k) mobius(k/d) Q^d,
    Z=sum_(d|k) mobius(k/d) eps_d q^(md-r_d),

where r_d=rank_Fq(L restricted to u F_(Q^d)), eps_d=1 if -delta is in the image of that restriction, otherwise 0. Thus D is the number of x for which x/u has degree k over H, and Z is the number of these x with L(x)+delta=0. In particular 0<=Z<=D,

    D >= Q^k-sum_(d|k,d<k) Q^d,    Z <= q^(mk-r).

Write [t]_+=max(t,0). **Every** fiber W_b={x in K*:f(x)=b} satisfies

    ell in Uperp:
      |W_b| >= (D-Z)/q * [1-(q-1)((2kM-2)sqrt(Q)+1)/Q]_+;       (1)

    ell outside Uperp:
      |W_b| >= Z/q+(D-Z)/q * [1-2k(q-1)M/sqrt(Q)]_+.            (2)

Consequently, without a slope condition,

    |W_b| >= [Q^k-sum_(d|k,d<k) Q^d-Q^k/q^r]_+/q
                 * [1-2k(q-1)q^s/sqrt(Q)]_+.                  (3)

For fixed q,k, if q^s=o(sqrt(Q)) and r->infinity then all q fibers are asymptotic to Q^k/q uniformly over such maps. If gamma=delta=0, (1) is always applicable. No surjectivity candidate, restriction-code minimum, or factorization of L over H is assumed.

## 2. Proof by additive affine cells

Partition K into the affine lines v+uH, and each line into cells v+u(t0+U). A whole line either consists of elements x with x/u of degree k over H, or contains no such element: translating x/u by t in H preserves the subfield generated over H. Only the full-degree lines are used. A full-degree line never contains 0.

Each cell has Q/M points and a constant numerator C=L(v)+L(ut0)+delta. The total number of full-degree cells is D/(Q/M), and the number with C=0 is Z/(Q/M). For the stated formulas for D,Z, the count in each scaled subfield u F_(Q^d) is Q^d, or eps_d q^(md-r_d) with the numerator condition. Möbius inversion on divisors gives the exact degree-k counts. In particular these are nonnegative integer multiples of Q/M.

For a full-degree line put a=v/u. On a cell with C!=0, the relative trace of the quotient and direct term agrees, as a function of t, with the following rational function over H:

    R(t)=Tr_(K/H)(gamma v)+ell t
          +sum_(i=0)^(k-1) (C/u)^(Q^i)/(t+a^(Q^i)).

Here the trace expression is expanded on conjugate coefficients, not applied as a map to a formal variable. The k conjugate poles are distinct (a has degree k), nonrational over H, and have nonzero residues. Adding any linear polynomial lambda t leaves these k simple poles. Infinity is an additional simple pole exactly when ell+lambda!=0, and otherwise is regular. For any nontrivial additive character chi of H, the standard Weil estimate on the rational projective line gives

    |sum_(t in H) chi(R(t)+lambda t)| <=
       (2k-2)sqrt(Q)+1  if ell+lambda=0;
       2k sqrt(Q)      otherwise.                            (4)

For clarity, the rank-one Artin-Schreier character sheaf has Swan conductor one at each of its l simple geometric poles; a simple pole excludes the additive coboundary exception. On P^1 with the poles removed, H_c^0 and H_c^2 vanish and the Euler characteristic gives dim H_c^1=2l-2. The Riemann hypothesis yields (2l-2)sqrt(Q) for the complete projective sum. When infinity is regular, deleting it costs at most one; when it is a pole it is already omitted. There are no finite rational poles. In characteristic two one can alternatively use y^2+y=R(t)+lambda t, whose smooth projective model has genus l-1 by the simple-pole different formula; the number of points over regular infinity is zero or two, over ramified infinity one. This proves (4) directly from Hasse-Weil in that case.

Fix a nontrivial additive character psi of F_q, and a nonzero h in F_q. Write chi_h(t)=psi(Tr_(H/F_q)(h t)). By trace nondegeneracy and F_q-linearity of U, Uperp is an s-dimensional F_q-space, also the additive annihilator for chi_h. Expand the indicator of t0+U as

    1_(t in t0+U) = M^(-1) sum_(lambda in Uperp)
                       chi_h(lambda(t-t0)).

This expresses the cell character sum as an average of M complete rational-function sums (4), with unit phases. If ell lies in Uperp exactly one term has ell+lambda=0, so its absolute value is at most ((2kM-2)sqrt(Q)+1)/M. Otherwise each has bound 2k sqrt(Q). Fourier inversion over F_q now gives, on each nonzero-numerator cell, at least

    1/q * [Q/M-(q-1)C_s]_+

points at any target b, with C_s the corresponding character bound. This uses all q-1 nontrivial characters, whose bounds are identical.

If C=0, the quotient and reciprocal term vanish on the cell. The remaining variable dependence is Tr_(H/F_q)(ell t). If ell is outside Uperp, its restriction to U is a nonzero F_q-linear functional and the cell contributes exactly Q/(qM) to EVERY fiber. If ell lies in Uperp the cell is constant; we conservatively ignore it. Multiplying by the exact cell counts yields (1),(2). The coarse form (3) follows from the displayed bounds on D,Z and (2kM-2)sqrt(Q)+1 <=2kM sqrt(Q). Nonnegativity justifies all positive-part operations. The asymptotic follows by summing the lower bounds for the other q-1 fibers as an upper bound on the remaining fiber. QED.

## 3. Binary even-degree extremal exclusion

Now q=2,k=2,n=2m and f is a binary codeword. The known attainable affine-product weight is A_n=2^(n-2)-floor(2^(n/2-1)+3/4), strictly below Q^2/4. The following conditions imply BOTH fiber sizes are strictly greater than Q^2/4:

* r>=2 and m>=2s+8;
* r>=3 and m>=2s+7;
* r>=2, s=0 and m>=6 (including the smaller m=6,7 cases).

The first two follow from (3), which for k=2 bounds each fiber below by

    Q^2/2 * (1-1/Q-2^(-r)) (1-4*2^s/sqrt(Q))

in these positive regimes. In the first, the product is at least (191/256)(3/4)>1/2. In the second it is at least (111/128)(1-1/(2sqrt(2)))>(111/128)(5/8)>1/2.

For s=0, the restriction L(uH)=0. Here U=H and Uperp={0}. When ell=0, (1) gives at least

    (Q-1-Q/2^r)(Q-2sqrt(Q)-1)/2.

For Q>=64 and r>=2 both factors before division by 2 are at least 47Q/64, and 47^2>64^2/2. When ell!=0, (2) gives at least (Q-1)(Q-4sqrt(Q))/2 on the noncentral lines. The omitted central line x=ut with t in H* has f(ut)=c+Tr_(H/F_2)(ell t+eta/t), eta=Tr_(K/H)(delta/u). Its signed sum is at most 2sqrt(Q) in absolute value by the classical Kloosterman estimate if eta!=0, and is +/-1 otherwise. Thus the central line contributes at least (Q-1-2sqrt(Q))/2 to every fiber. For Q>=64, Q-4sqrt(Q)>=Q/2 and the central contribution is strictly greater than Q/4. Their sum is strictly greater than Q^2/4. This finishes the third case.

**Structural consequence.** In any representation of a binary low-weight word (weight <=A_n, or the same for its complement) as f above, with r>=2 and even n>=12, the kernel of L cannot contain a scaled copy uH of the quadratic subfield. More generally the rank on every scaled subfield line must violate the two near-line thresholds above. Inversion x->1/x preserves weight and replaces L by its adjoint under the nondegenerate absolute trace pairing, while interchanging gamma and delta: Tr(x L(1/x))=Tr(L^*(x)/x). Therefore the same restriction applies to L^*, excluding also the case im(L) is contained in a single scaled H-line when r>=2. Indeed the orthogonal complement of an H-line in the quadratic extension is another H-line, so such an image gives an H-line in ker L^*.

These are restrictions on every rank decomposition, not only one minimizing affine rank. They remove a structured high-rank region, including rank m maps factoring through an arbitrary F_2-linear map of a quadratic relative trace (not necessarily H-linear). They do not address prime n or all scattered kernels, and do not prove the conjecture mu(2,n)=A_n.

## 4. Evidence and novelty scope

The standard rational-function character sum estimate is classical; compare the rational-line proof in [subfield amplification](subfield-amplification-agent8.md), which treats H-linear maps and multiplicative projective cosets. The new mechanism is to partition additive affine lines into kernel cells of a possibly NON-H-linear restriction, keeping the reciprocal numerator constant, and exploit the slope annihilator and exact subfield rank profile. Unlike the prior [rank-distance formula](rank-distance-fibers-agent8.md), the error depends on the restriction rank s and relative degree k, not exponentially on the global rank r. This is complementary to [local-to-global rigidity](rank-one-local-global-agent8.md), which counts multiplicative cosets on which a trace product is realized.

External context: Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, arXiv:1406.1067, Prop. 5.1 and Thm. 6.1 (cyclic codes and Hasse–Weil–Serre); standard additive rational-function Weil estimates, e.g. Bombieri, *On exponential sums in finite fields*, Amer. J. Math. 88 (1966), 71–105, and the classical Artin–Schreier conductor argument above. A bounded targeted search on 2026-12-04 for trace-quotient relative-trace kernels/Hamming weight located the original paper but no identical relative-line rank theorem. This is not exhaustive priority verification.

[Standalone Python diagnostic](../sims/relative_line_rank_agent12.py), deterministic seed n*2197, executed 13 cases at n=12,16,20, including s=0,1,2, ranks 2 through 8, both slope cases and zero-numerator cells. All 13 PASS. The script constructs exact fields by checking the full primitive-element cycle, constructs exact rank maps, directly enumerates every nonzero x, and checks each cell's squared character bound and the stated coarse/special fiber inequalities. It is a spot check only, not the proof. The all-parameter theorem is analytic; no full formalization or independent review yet. No original verified-count change.
