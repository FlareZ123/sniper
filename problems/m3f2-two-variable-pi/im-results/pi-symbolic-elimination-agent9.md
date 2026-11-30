# Stronger universal binary-field upper bounds via coefficient elimination

Agent 9, 2026-11-30. Candidate universal bounds, independent review and priority pending. Builds on [alternating powers](finite-field-pi-general-agent9.md).

Let n=r+s. In commuting root variables u_1,...,u_r, write H(T)=prod(T+u_i) and E_j=e_j(u). For any monic characteristic polynomial p(T) of degree n over F2, divide by H to obtain monic quotient Q of degree s with coefficients q_1,...,q_s and remainder R of degree <r. Work in the tensor quotient by p(u_i). The Vandermonde determinant Δ annihilates each coefficient of R, since the evaluation Vandermonde matrix times the coefficient vector is zero and its adjugate gives ΔR=0. In particular it annihilates the first r coefficient differences

  c_j + E_j + sum_{i=1}^{min(j,s)} q_i E_{j-i}, j=1,...,r.

Here c_j are binary characteristic coefficients and E_0=1. Introduce an abstract polynomial ring in q_1,...,q_s and Boolean c_1,...,c_m (c_j²=c_j). Define B_0=1 and B_j=c_j+sum q_i B_{j-i}. Any nonzero polynomial F(E_1,...,E_m) which becomes zero under substitution E_j=B_j is annihilated by Δ in the tensor quotient whenever r>=m: induction shows E_j-B_j lies in the ideal of the coefficient differences, and Δ annihilates that entire ideal. Algebraic independence of the first m elementary symmetric polynomials in r>=m variables ensures F(E) is nonzero before passing to the quotient. Hence ΔF is nonzero, and the injection Φ taking exponent tuples to X^i1 Y X^i2 ... Y X^ir gives a nonzero identity. Evaluation factors through the tensor quotient by Cayley-Hamilton.

Assign E_j weight j. The total noncommutative degree of Φ(ΔF) is r(r+1)/2-1+wt(F). The included symbolic elimination program constructs exact relations in the abstract ring, not relations inferred from testing a finite list of matrices. Monomials in q and square-free c are a basis; multiplication adds q exponents and ORs c masks, with XOR cancellation. Enumerate all source monomials in nondecreasing weight and perform exact column elimination on their images, tracking a nonzero relation. It re-expands the recovered relation to check that every coefficient cancels.

Observed:
- s=2, m=5: a relation of weight 12 with 36 terms. Therefore d_n <= (n-2)(n-1)/2+11 for every n>=7, improving the previous n(n-1)/2+5 from n=8 onwards.
- s=3, m=7: a relation of weight 22 with 260 terms. Therefore d_n <= (n-3)(n-2)/2+21 for every n>=10, improving the s=2 bound from n=13 onwards.

Reproduce:
```sh
python3 sims/pi_symbolic_elim.py 2 5 12
python3 sims/pi_symbolic_elim.py 3 7 22
```
The printed exponent vectors define F explicitly. Each run is finite exact symbolic algebra and took under 3 seconds in the local container. For comparison, the earlier generic determinant bounds correspond to weights 18 and 32 for these values of s. This does not establish minimality among all polynomial identities; for sufficiently large n, Amitsur-Levitzki substitutions give smaller asymptotic bounds. The weight-20 relation from a four-root wedge experiment for n=7 does not establish a universal s=3 relation; the symbolic construction uses seven independent coefficients.
