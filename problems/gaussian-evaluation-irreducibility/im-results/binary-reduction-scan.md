# Exact scan of binary reductions through exponent 500

**Classification:** reproducible finite computational evidence, not an infinite theorem.

## Scope and method

For every integer \(1\leq m\leq500\), construct
\[
P_m(x)=x(x^2+1)^m+1\in\mathbb F_2[x]
\]
and test it with Rabin's exact irreducibility criterion. Polynomial arithmetic is performed with integer bitsets; no floating-point arithmetic or probabilistic test is used.

The scan is reproducible with:

```bash
python3 problems/gaussian-evaluation-irreducibility/sims/search_binary_reductions.py --max-m 500
```

The implementation is [search_binary_reductions.py](../sims/search_binary_reductions.py), using the exact arithmetic and Rabin checker in [verify_binary_reductions.py](../sims/verify_binary_reductions.py).

## Result

The irreducible binary reductions found in this finite range are exactly
\[
m\in\{3,4,7,31,63,76\}.
\]

The scan says nothing about \(m>500\).

## Arithmetic significance

For prime \(m\in\{3,7,31\}\), any \(\gcd(m,k)>1\) forces \(k\geq m\), and then \(p^k\geq3^m>2^m\), a range already covered by the source paper's Perron criterion. For \(m=4\), the only case with \(\gcd(m,k)>1\) and \(p^k\leq2^m\) is \((p,k)=(3,2)\), which the source explicitly handles.

The two genuinely additional exponent slices in this scan are therefore \(m=63\) and \(m=76\). Examples outside the source's listed general criteria are \((p,m,k)=(3,63,3)\) and \((3,76,2)\).

This is a finite search result supporting the choice of subfamilies. It is not evidence that no other irreducible reductions occur beyond 500, and it does not resolve Conjecture 9.1.
