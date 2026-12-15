# Product-group Fourier projection at level 1861

**Status: proposed extension; exact coefficient computation pending CI.** This is a research route, not an established theorem or a solution-count change.

## Constants and periodic function

Use the level (L=1861) recurrence with
[
C=193707721,qquad R=761838257287,qquad M=CR=2^{67}-1,
]
and period (P=2M). The existing exact recurrence proves that (T_L(t)\pmod 4) is (P)-periodic for (t\ge12). Hence for odd (t\ge13), the Deuring scalar
[
U_L(t)=\frac{2^t-2+T_L(1)-T_L(t)+2[(-7/L)=1]}2
]
is determined modulo (2) by (t\bmod P).

For every ((x,y)\in(\mathbb Z/C\mathbb Z)^\times\times(\mathbb Z/R\mathbb Z)^\times), let (f(x,y)) be this parity at the unique odd representative (t\bmod 2CR) satisfying (t\equiv x\pmod C), (t\equiv y\pmod R), chosen at least 13.

The two multiplicative coordinates are important: the earlier projection only sampled (t\equiv0\pmod C), so it did not use the full period group.

## Proposed sparse Fourier witness

The factorizations are
[
C-1=2^3\,3^3\,5\,67\,2677,qquad
R-1=2m,quad m=3^2\,29\,67\,2551\,8539.
]
Set
[
q_C=5\cdot2677=13385,qquad q_R=m=380919128643.
]
These character orders are coprime. Let (X,Y) be generators of the two cyclic group algebras over (\mathbb F_2), and define
[
\Pi_C=(1+X^{(C-1)/5})(1+X^{(C-1)/2677}),qquad
\Pi_R=\prod_{q\in\{3,29,67,2551,8539\}}(1+Y^{(R-1)/q}).
]
The product projection has (4\cdot32=128) terms. A nonzero coefficient of (\Pi_C\Pi_R f) certifies a nonzero component whose C-coordinate has a primitive (q_C)-part and whose R-coordinate has the full primitive odd part (m). Since (\gcd(q_C,m)=1), the resulting component has a nontrivial character component of order divisible by (q_Cm). Both projections annihilate constants.

The exact search is implemented in `sims/check_product_group_fourier_agent40.py`; push CI is wired by `.github/workflows/agent40-product-group-fourier.yml` on `ci/agent40`. Run 496674 tests an earlier 256-term variant; the latest source now tests the 128-term coprime-component projection and will have its own push run. Do not rely on the proposed extension unless the latest exact run passes and the component argument is independently checked.

## Conditional consequence if the witness is nonzero

If (\Pi_C\Pi_R f\ne0), define
[
K_C=\{p:p^{(C-1)/q_C}\equiv1\pmod C\},\qquad
K_R=\{p:p^{(R-1)/m}\equiv1\pmod R\}=\{p:p\equiv\pm1\pmod R\}.
]
For every odd (n) coprime to (CR) such that **each prime divisor (p\mid n) lies outside (K_C\cap K_R)**, the prime-difference factor (1-[p]^{-1}) is a unit on the certified product character component: at least one of its coprime (q_C)- or (m)-primary character values is nontrivial. Thus the product of all exact-order Möbius difference operators preserves a nonzero component. Because the projection annihilates constants, the exact-order parity function is nonconstant on the quotient by (K_C\cap K_R).

Choose an auxiliary residue (a\notin K_C\cap K_R) where that function changes, and then a prime (s\equiv a\pmod{CR}), (s\equiv3\pmod8). Dirichlet's theorem supplies arbitrarily large such (s). With a fixed (3)-power padding in (N=n3^e), (N/\operatorname{rad}(N)\ge13), so every (t/d) in the Möbius sum lies in the periodic range. The resulting exact-order sum is odd, hence contains an order with odd ring class number. The established genus and old-field-lift argument then forces a new prime fundamental discriminant (D) with (n\mid h(-D)).

This would complement the existing R-only criterion: it can handle arbitrarily many prime factors in the old (p\equiv\pm1\pmod R) exceptional classes, provided each is outside the C-kernel. More generally, the only excluded prime factors are those simultaneously in both explicit kernels. It does not claim to handle primes dividing (CR).

## Exact next proof obligations

1. Obtain a passing exact run for the 128-term product coefficient; the script tests a fixed finite set of positions.
2. Write the group-algebra decomposition carefully, including why the nonzero projected component contains both coprime primary characters.
3. Verify that every prime outside (K_C\cap K_R) acts by a unit on that component.
4. Recheck the padding, Dirichlet progression, odd ring-class extraction, and old-field lift in the full manuscript before promoting any consequence.

The order-two sign-factor identity and its full power formula are kernel-checked in `formal/SignFactor.lean` using the local Lean 4.36.0-rc2 toolchain. This formalizes the separate mod-4 sign-factor algebra but does not verify the product Fourier witness.
