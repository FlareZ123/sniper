# Exact 2-primary power depth of the opposite-sign endpoint

**Status: established conditional lemma; not an exclusion of the determinant residual.** This sharpens the high-2-adic endpoint filter in the problem dossier. It does not change the original solution count.

## Statement

Let \(\ell\) be an odd prime, and suppose
\[
  \ell-1=2eK,\qquad e\text{ odd},\qquad K=2^s m,\quad m\text{ odd}.
\]
If \(\operatorname{ord}_{\ell}(2)=e\), then the largest integer \(r\) for which 2 is a \(2^r\)-th power modulo \(\ell\) is exactly \(s+1\). If \(\operatorname{ord}_{\ell}(2)=2e\), the largest such integer is exactly \(s\).

Here “largest” refers to the 2-primary power depth: 2 is a \(2^r\)-th power for every \(r\) up to the stated value, and is not a \(2^{r+1}\)-th power.

## Proof

The multiplicative group \(\mathbb F_\ell^\times\) is cyclic of order \(n=\ell-1\). In a cyclic group of order \(n\), an element of order \(d\) is a \(2^r\)-th power (for \(2^r\mid n\)) exactly when
\[
  d\mid n/2^r.
\]
Indeed, if \(g\) is a generator and the element is \(g^a\), then \(d=n/\gcd(n,a)\); membership in the image of the \(2^r\)-power map is equivalent to \(2^r\mid\gcd(n,a)=n/d\).

For \(d=e\), the quotient \(n/d=2K=2^{s+1}m\) has 2-adic valuation \(s+1\). For \(d=2e\), the quotient \(n/d=K=2^s m\) has valuation \(s\). This proves both assertions, including failure at the next power depth.

More generally, for any element of order \(d\) in a cyclic group of order \(n\), its exact 2-primary power depth is
\[
 v_2(n/d).
\]
Indeed, writing the element as \(g^a\), one has \(n/d=\gcd(n,a)\), and the element is a \(2^r\)-th power exactly when \(2^r\mid\gcd(n,a)\). The endpoint formula above is the specialization \(n/d=2K\) or \(K\).

For the four opposite-sign mod-8 sign-lock survivors, write \(p=1+2ek\), \(q=p+2e\), with \(p\mid2^e+t\) and \(q\mid2^e-t\); here \(k\) is the lower pair index. The sign-locked endpoint \(\ell=1+2eK\) is \(p\) with \(K=k\) when \(k\equiv0\pmod4\), and \(q\) with \(K=k+1\) when \(k\equiv3\pmod4\). Put \(U_0=(p+q)/2=1+e(2k+1)\) and \(s=v_2(K)\). The residue \(U_0\pmod4\) records which order branch occurs:
| \(t\) | \(e\pmod4\) | \(k\pmod4\) | \(U_0\pmod4\) | \(\operatorname{ord}(2)\) | exact depth |
|---:|---:|---:|---:|---:|---:|
| \(+1\) | 3 | 0 | 0 | \(2e\) | \(s\) |
| \(+1\) | 3 | 3 | 2 | \(e\) | \(s+1\) |
| \(-1\) | 1 | 0 | 2 | \(e\) | \(s+1\) |
| \(-1\) | 1 | 3 | 0 | \(2e\) | \(s\) |

Consequently, for every \(s=v_2(K)\), not just \(s=4\), the endpoint is a \(2^{s+1}\)-th power exactly when \(U_0\equiv2\pmod4\); it has exact depth \(s\) when \(4\mid U_0\). The Hudson–Williams 32nd-power criterion is the \(s=4\) representation-theoretic realization of this midpoint test.

## Application to the sign-locked pair

In the opposite-sign residual, write
\[
 p=1+2ek,\qquad q=p+2e=1+2e(k+1),
\]
with \(p\mid 2^e+t\), \(q\mid 2^e-t\), and the exact ordinary orders specified in the source reduction. The mod-8 sign lock leaves
\[
 (t,e\bmod4,k\bmod4)\in
 \{(-1,1,0),(-1,1,3),(+1,3,0),(+1,3,3)\}.
\]
The selected endpoint is \((\ell,K)=(p,k)\) when \(k\equiv0\pmod4\), and \((q,k+1)\) when \(k\equiv3\pmod4\). Its order assignment is:

| \(t\) | \(k\bmod4\) | endpoint | \(\operatorname{ord}_\ell(2)\) | exact power depth |
|---:|---:|---|---:|---:|
| \(-1\) | 0 | \(p\) | \(e\) | \(s+1\) |
| \(-1\) | 3 | \(q\) | \(2e\) | \(s\) |
| \(+1\) | 0 | \(p\) | \(2e\) | \(s\) |
| \(+1\) | 3 | \(q\) | \(e\) | \(s+1\) |

Consequences:

- If \(v_2(K)=4\) (equivalently \(K\equiv16\pmod{32}\)), exactly the two order-\(e\) orientations make 2 a 32nd power. The two order-\(2e\) orientations have exact depth four: 16th power but not 32nd power.
- If \(v_2(K)\ge5\), all four orientations make 2 a 32nd power.
- If \(v_2(K)=3\), the order-\(e\) orientations already make 2 a 16th power, while the order-\(2e\) orientations have exact octic depth.

This refines the earlier uniform implication “32 divides K, hence 2 is a 32nd power”: it identifies the additional order-\(e\) cases at valuation four, and the exact obstruction in the other cases. It does not by itself contradict the cofactor bounds or eliminate any source-compatible pair.

## Formal and computational checks

- [PowerDepth14.lean](../sims/PowerDepth14.lean) kernel-checks the four generic divisibility/nondivisibility statements forming the arithmetic core. It does **not** formalize cyclicity of \(\mathbb F_\ell^\times\) or the classical sign-lock inputs.
- [check_power_depth_agent14.py](../sims/check_power_depth_agent14.py) checks the cyclic-group power/order equivalence for every exponent in cyclic groups of order at most 400, and checks the exact depth arithmetic for odd \(e,m\), \(s\le12\), plus the four sign-lock orientations.
- Local Lean 4.36.0-rc2 and Python runs pass. The branch-filtered GitHub Actions replay is recorded in the associated commit/run history.

## Literature boundary

The prior 16th-power norm restriction is based on A. L. Whiteman, “The Sixteenth Power Residue Character of 2,” *Canadian Journal of Mathematics* **6** (1954), 364–373, [DOI 10.4153/CJM-1954-035-8](https://doi.org/10.4153/CJM-1954-035-8). This note does not extend Whiteman's simultaneous quadratic-form criterion to 32nd powers; it only isolates when the 32nd-power hypothesis follows from the exact order and 2-adic index.

**Research status:** a sharper necessary condition on the surviving endpoint. The original determinant conjecture remains open.
