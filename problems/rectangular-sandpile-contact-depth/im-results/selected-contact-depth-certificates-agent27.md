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

## 5. Independent all-row replay through (p\le457)

The new standard-library script `sims/replay_corollary_6_6.py` independently reconstructs the small-prime Corollary 6.6 test. It obtains (E_p) from the explicit (N_p) formula, forms the monic quotient ring ((\mathbb Z/p^3\mathbb Z)[X]/(E_p)), evaluates (F_p^{\circ2}(X)+F_p^{\circ2}(-X)) using the binary Lucas ladder, divides the resulting coefficients by (p^2), and computes the gcd with (E_p) over \(\mathbb F_p\).

For all 85 odd primes (7\le p\le457), the only nontrivial gcds are:

| (p) | (deg E_p) | low-to-high coefficients of the monic gcd |
|---:|---:|---|
| 41 | 18 | `[10, 0, 1]` |
| 61 | 26 | `[26, 0, 1]` |
| 101 | 46 | `[49, 0, 1]` |

These factor as the source rows (X+20,X+21); (X^2+26); and (X+31,X+70), respectively. This is an independent replay of the all-rows test for the stated finite range. It does not reach (p=39103), does not independently compute the canonical-lift depths modulo (p^6), and does not establish either infinitude or finiteness in Conjecture 6.8.

## 6. Exact canonical-lift replay for all four published primes

The new script `sims/replay_canonical_depths.py` uses Lemma 4.13 directly: starting from a residue-field lift, five iterations of (F_p^p) recover the canonical lift modulo (p^6). Before lifting, it independently checks that every linear representative is a root of the explicit `N_p` polynomial modulo p and that `X^2+26` divides `N_61` in the quadratic quotient. It computes both lifts in the relevant unramified ring and their sum. For the three linear-row primes it works in (mathbb Z/p^6mathbb Z); for (p=61) it works in ((\mathbb Z/61^6\mathbb Z)[X]/(X^2+26)), after checking that (X^2+26) is irreducible modulo 61.

| (p) | exceptional rows | contact sum modulo (p^6) | quotient witness modulo (p) |
|---:|---|---:|---:|
| 41 | (X+20, X+21) | 251837334 | 5 |
| 61 | (X^2+26) | ((47325311519,0)) | 1 |
| 101 | (X+31, X+70) | 750821550740 | 25 |
| 39103 | (X+12100, X+27003) | 1657402869992044030837262560 | 33879 |

The witness is the (p^3)-quotient (or its constant coordinate) modulo (p), so its nonzero value certifies divisibility by (p^3) but not (p^4). Thus this independent computation confirms exact depth three for every row in the paper's four-prime table. The companion Lean file `canonical_depths_agent27.lean` kernel-checks the same four finite modular computations (including the quadratic quotient); it treats Lemma 4.13 as the bridge from the iteration count to canonical lifts, rather than formalizing that lemma. It remains finite evidence and does not address the conjectured infinitude or finiteness.
