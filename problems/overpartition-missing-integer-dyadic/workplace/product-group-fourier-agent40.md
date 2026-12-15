# Product-group Fourier projection at level 1861

**Status: proposed extension; exact coefficient computation pending CI.** This is a research route, not an established theorem or a solution-count change.

## Constants and periodic function

Use the level (L=1861) recurrence with
[
C=193707721,qquad R=761838257287,qquad M=CR=2^{67}-1,
]
and period (P=2M). The existing exact recurrence proves that (T_L(t)pmod 4) is (P)-periodic for (tge 12). Hence for odd (tge13), the Deuring scalar
[
U_L(t)=rac{2^t-2+T_L(1)-T_L(t)+2[(-7/L)=1]}2
]
is determined modulo (2) by (tmod P).

For every ((x,y)in(mathbb Z/Cmathbb Z)^	imes	imes(mathbb Z/Rmathbb Z)^	imes), let (f(x,y)) be this parity at the unique odd representative (tmod 2CR) satisfying (tequiv xpmod C), (tequiv ypmod R), chosen at least 13.

The two multiplicative coordinates are important: the earlier projection only sampled (tequiv0pmod C), so it did not use the full period group.

## Proposed sparse Fourier witness

The factorizations are
[
C-1=2^3,3^3,5,67,2677,qquad
R-1=2,m,quad m=3^2,29,67,2551,8539.
]
Set (q_C=5cdot2677=13385), which is coprime to (m). Let (X,Y) be generators of the two cyclic group algebras over (mathbb F_2), and define
[
Pi_C=(1+X^{(C-1)/5})(1+X^{(C-1)/2677}),qquad
Pi_R=(1+Y^m)prod_{qmid m}(1+Y^{2m/q}).
]
The product projection has (4cdot64=256) terms. A nonzero coefficient of (Pi_CPi_R f) would certify a nonzero component whose (C)-coordinate has a primitive (q_C)-part and whose (R)-coordinate has the known primitive (m)-part. Since (gcd(q_C,m)=1), a prime (p) with
[
p^{(C-1)/q_C}
otequiv1pmod C
]
acts nontrivially on the (q_C)-primary component, so its Möbius difference factor is a unit there, irrespective of (pmod R).

The exact search is implemented in `sims/check_product_group_fourier_agent40.py`; push CI is wired by `.github/workflows/agent40-product-group-fourier.yml` on `ci/agent40`. Run 49667417302 tests the coefficient. Do not rely on the proposed extension unless that exact run passes and the component argument is independently checked.

## Conditional consequence if the witness is nonzero

If (Pi_CPi_R f
e0), then for every odd (n) coprime to (CR) whose prime divisors all satisfy
[
p^{(C-1)/13385}
otequiv1pmod C,
]
the product of the exact-order Möbius difference operators preserves a nonzero primitive component. Thus the exact-order class-number parity function is nonconstant. Choose an auxiliary prime (s) in a residue class modulo (CR) where this function changes, and also (sequiv3pmod8). Dirichlet's theorem supplies arbitrarily large such (s). With a fixed (3)-power padding in (N=n3^e), (N/operatorname{rad}(N)ge13), so every (t/d) in the Möbius sum lies in the periodic range. The resulting exact-order sum is odd, hence contains an order with odd ring class number. The established genus and old-field-lift argument then forces a new prime fundamental discriminant (D) with (nmid h(-D)).

This would complement the existing (R)-only criterion: it can handle arbitrarily many prime factors that are (pm1pmod R), provided they all lie outside the (q_C)-kernel above. It does not claim to handle primes in that kernel, nor primes dividing (CR).

The order-two sign-factor identity and its full power formula are kernel-checked in `formal/SignFactor.lean` using the local Lean 4.36.0-rc2 toolchain. This formalizes the algebraic identity but does not verify the computational Fourier witness or the number-theoretic consequence.\n\n## Exact next proof obligations

1. Obtain a passing exact run for the product coefficient; the coefficient search currently tests a fixed finite set of positions.
2. Write the group-algebra decomposition carefully, including why the nonzero projected component contains a (q_C)-primary character and why the (R)-primitive factor survives.
3. Verify that the exact-order Möbius product acts by units under the stated residue condition.
4. Recheck the padding, Dirichlet progression, odd ring-class extraction, and old-field lift in the full manuscript before promoting any consequence.
