# Independent arithmetic checks for selected contact depths

This note records the exact finite checks implemented in `sims/check_selected_depths.py`. The mathematical target and limits of the evidence are summarized in the problem README.

## 1. Double-root depth-three certificate at (p=101)

For (h=(p-1)/2), Proposition 6.1(b) gives
[
N_p(X)=-\sum_{\substack{0\le k<h\\ k\equiv h-1\pmod2}}
\frac{1}{2k+1}\binom{h+k}{2k}X^k.
]
At (p=101), the two published rows have roots (c=31,70). For each root,
[
c^2-16\equiv36\pmod{101},
]
a nonzero square, so Proposition 6.3(a) places the root in the double-root case. Direct exact evaluation gives
[
N_{101}(31)\equiv N_{101}(70)\equiv0\pmod{101^2},
]
and
[
N'_{101}(31)\equiv N'_{101}(70)\equiv0\pmod{101}.
]
Proposition 6.3(d) then implies contact depth at least three. This does not distinguish depth three from a larger depth; the source's canonical-lift computation supplies the exact value three.

The script generates the binomial coefficients by
[
\binom{h+k+1}{2k+2}
=\binom{h+k}{2k}\frac{(h+k+1)(h-k)}{(2k+2)(2k+1)},
]
whose denominators are invertible modulo (p^2) for the indices used. Thus the calculation avoids floating point and large exact binomial coefficients.

## 2. Integer-trace depth-two checks

For (c\in\{1,2,3\}), Proposition 6.7(c) states
[
e(c)=v_p\bigl(V_p(c+2)-(c+2)\bigr),
]
where (V_0(T)=2), (V_1(T)=T), and (V_{n+1}(T)=T V_n(T)-V_{n-1}(T)).

The script checks:
[
\begin{array}{c|c|c}
p&c&v_p(V_p(c+2)-(c+2))\\\hline
103&2&2\\
2297860813&2&2\\
46179311&3&2
\end{array}
]
by evaluating the Lucas recurrence modulo (p^3). A deterministic Miller–Rabin test verifies primality for all three inputs. The binary identities
[
V_{2n}(T)=V_n(T)^2-2,\qquad
V_{2n+1}(T)=V_n(T)V_{n+1}(T)-T
]
make the calculation logarithmic in (p).

## 3. Interpretation

These checks validate selected consequences of Propositions 6.1, 6.3, and 6.7. They are not an independent reconstruction of (E_p), its factorization, or the all-rows test of Corollary 6.6. In particular, they neither extend the source's prime range nor bear on the infinitude or finiteness claims in Conjecture 6.8.

## 4. Lean replay

The standalone Lean file `lucas_integer_trace_certificates_agent27.lean` defines the binary Lucas pair evaluator and checks the same three depth-two congruences with `native_decide`. It was compiled locally with Lean 4.36.0-rc2. These theorems are exact finite computations; they do not prove the evaluator's recurrence identities for all indices or the p-adic contact-depth theorem.
