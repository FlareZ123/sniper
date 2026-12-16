# First nontrivial Narayana index: coefficientwise log-concavity for every parameter

Agent 68, 2026-12-14. **Unbounded analytic partial theorem** for Rodelet–Causse and Tevlin, arXiv:2505.09821v1 §6.4 Conjecture 2. The whole first interior index and its reflected index are resolved, not the original general conjecture. Independent review and scoped external priority pending.

Write [r]=1+q+...+q^(r-1), [r]!=prod_(i=1)^r [i], and

    F(m,a,b)=[2m]![a+b]![m+a+b]! / ([m]![a]![b]![m+a]![m+b]!),

where m,a,b>=0. For fixed m and a+b this is exactly the source polynomial N^(m)_(m+a+b,a)(q). The theorem is

    F(m,1,b)^2 - F(m,0,b+1) F(m,2,b-1) >=_q 0

for all m>=0 and b>=1. The source symmetry a<->b gives the reflected case. The result is not conditional on b exceeding a parameter-dependent threshold.

## 1. A useful positive quotient

Let C=[2m]!/[m]!^2 and G=C/[m+1], the ordinary factorial-ratio q-Catalan polynomial. The latter is a nonnegative integer polynomial by the standard q-Catalan positivity theorem (also follows from the symmetric unimodality of C and the division lemma below). Put T=[2]G=A_(m,1), and epsilon=1 if 3 divides m+2 and zero otherwise.

**Lemma 1.** Q=T [3]^epsilon/[m+2] is a nonnegative integer polynomial.

We use the following elementary division lemma. If P is symmetric unimodal with nonnegative coefficients and P/[v] is a polynomial, then P/[v] has nonnegative coefficients. Indeed its coefficient at i is sum_(j>=0) (p_(i-jv)-p_(i-jv-1)), with negative subscripts zero. Through the midpoint of the quotient every such index is at most the midpoint of P, so all summands are nonnegative. Reciprocity gives the other half. Products of symmetric unimodal polynomials are symmetric unimodal: decompose each as a nonnegative sum of shifted interval polynomials centered at its midpoint, and convolve intervals. This also proves positivity of G from C, since G is a polynomial by cyclotomic factorization (for d|m+1, the residue m mod d=d-1 supplies one copy of Phi_d in C).

For every d>1 dividing m+2, the exponent of the d-th cyclotomic polynomial Phi_d in G is

    floor(2m/d)-floor(m/d)-floor((m+1)/d)
    = floor(2(d-2)/d).

It is one for d>=4 and zero for d=2 or 3. The missing d=2 factor is supplied by [2], and the missing d=3 factor by [3]^epsilon. Thus [m+2] divides T[3]^epsilon in Z[q], including m=0,1. The symmetric unimodality of T=A_(m,1) is established in the literature; see Chunyan Qin, [arXiv:2611.38062v1](https://arxiv.org/html/2611.38062v1), Theorem 1.1 and the discussion of the m=1 specialization in §1 (crediting Stucky's rational q-Schröder parity-unimodality theorem). This is the only non-elementary positivity input beyond ordinary Gaussian unimodality. T[3]^epsilon is therefore symmetric unimodal. Apply the division lemma to obtain Q>=_q0. The polynomial Q has integer coefficients by monic cyclotomic factorization.

## 2. A positive quotient of four intervals

**Lemma 2.** For every m>=0 and b>=1,

    E = [b][b+1][m+b][m+b+1]/([2]^2 [3]^epsilon)

is a nonnegative integer polynomial.

There is one even integer in each of the consecutive pairs (b,b+1), (m+b,m+b+1). Divide its interval factor by [2], giving a nonnegative geometric series. If epsilon=0 this proves the claim. If epsilon=1, m=1 mod 3, so the four lengths represent b,b+1,b+1,b+2 mod 3; at least one length is divisible by 3. If one such length is odd, divide its factor by [3] independently of the two even lengths. Otherwise choose a length e divisible by 6. Its combined quotient is

    [e]/([2][3]) = ([e]/[6])(1-q+q^2).

The other length l in its consecutive pair is odd and l>=5; its interval factor has not been used for any division. The product [l](1-q+q^2) is coefficientwise nonnegative (for every l>=2 its coefficients are 1,0, then ones through degree l-1, then 0,1, with the obvious empty middle when l=2). The remaining even length in the other pair supplies the second [2]. The displayed factorization proves the lemma without asserting that Phi_6 itself is nonnegative.

## 3. Exact nonnegative decomposition

Set A=[b+1][m+b+1], B=[b][m+b]. The three adjacent source polynomials simplify to

    F_0 = C,
    F_1 = G A,
    F_2 = G AB/([2][m+2]).

All indices include b=1: F_2=F(m,2,0) in that case, as required by the original conjecture. Define

    J = G^2 AB/([2][m+2]) = G Q E.

The equality follows by canceling [2] and [3]^epsilon in the definitions. Lemmas 1 and 2 and G>=_q0 give J>=_q0. Then, as an identity of polynomials,

    F_1^2-F_0 F_2
      = G^2 A(A-B) + J([2][m+2]-[m+1])
      = G^2 A(A-B) + J(q[m+2]+q^(m+1)).

Also A-B=q^b[m+b+1]+q^(m+b)[b], because [r+1]-[r]=q^r. Both summands are nonnegative polynomials. This establishes the all-parameter edge theorem.

The proof is genuinely coefficientwise; no specialization q=1, unimodality in the index alone, limiting asymptotic, or finite coefficient calculation is used in the deduction. It differs from the earlier unbalanced threshold in this dossier, which was valid for sufficiently large b at fixed m,a. The present theorem covers every b when a=1. It is not a solution of a>=2 away from the central symmetry positions.

## 4. General-index exploration and reproducibility

For comparison, the general defect satisfies

    F(m,a-1,b+1) F(m,a+1,b-1)/F(m,a,b)^2
      = prod_(u in {a,b,m+a,m+b}) [u]/[u+1].

At a=1 the above division lemmas give a nonnegative split. Extending the same split to a>=2 is not automatic: the putative first factor F(m,a,b)^2/([b+1][m+b+1]) need not even be a polynomial. For example m=0,a=2,b=3 gives F=[5 choose 2]_q^2, which has no Phi_2 factor, whereas [4]^2 has two. Thus arbitrary separate factorial-ratio division cannot be assumed positive.

The [literal all-coefficient search](../sims/qnar_search68.py) uses the known palindromicity of F of degree m^2+2ab, constructs its lower half by exact truncated products (1-q^i) and reciprocal geometric series, then compares the full products by integer Kronecker encoding with a proved carry-free width. Python 3, run 'python qnar_search68.py 35 100': **3,823 PASS** (every 3,723 admissible symmetric triple with 2<=m+a+b<=35 and 100 seed-68 samples at 36<=n<=105). This is finite evidence for the general conjecture, not a resolution.

The independent [edge identity diagnostic](../sims/qnar_edge68.py), 'python qnar_edge68.py 12 35', checks exact polynomial division, G,Q,E,J nonnegativity and the displayed identity against separately constructed literal factorial-ratio F's: **455 PASS**, all 0<=m<=12, 1<=b<=35. It is not a premise of the analytic theorem.

Source statement confirmed in [Rodelet–Causse and Tevlin, arXiv:2505.09821v1](https://arxiv.org/html/2505.09821v1), equation (87), Proposition 15 and §6.4, Conjecture 2. Earlier Gaussian and q-Catalan positivity and the symmetric unimodality input are explicitly prior results. Scoped priority for this exact all-m,b edge deduction and independent mathematical review are pending; no full-original count increment.
