# Complete 2-adic description at the binary saturation boundary

Companion to [the corrected congruence](../candidate-binary-agent69.md) and [the exact equality case for powers of two](binary-equality-case-agent69.md). Author-level, review pending.

Fix \(q\ge4\), \(A=2^q-1\), \(m=A-3q+3\), and \(b_k=\binom Ak\). Set
$$
 G_q(a)=2^{-A}\sum_{k=0}^A b_k (b_k^{2^m})^a,\qquad a\in\mathbb Z_{\ge0}.
$$
There exists a unique \(\alpha_q\in\mathbb Z_2\), with \(\alpha_q\equiv5\pmod8\), such that for every nonnegative integer \(a\),
$$
 v_2\left(\sum_{k=0}^A b_k^{1+2^m a}\right)=A+v_2(a-\alpha_q). \tag{13}
$$
In particular, at the saturation boundary the odd multiplier \(a\) can produce arbitrarily large additional valuation. Formula (13) plus the strict-case formula of the prior proof classifies the valuation for every odd exponent \(R\ge3\), in terms of a single computable 2-adic root for each \(q\).

## Proof

Write \(C_k=b_k^{2^m}\), and \(c_j=2^{-A}\sum_k b_k(C_k-1)^j\). Binomial expansion gives
$$
 G_q(a)=\sum_{j=0}^a c_j\binom aj,\qquad c_0=1.
$$
Since \(v_2(C_k-1)\ge m+2\), for \(j\ge2\) one has \(v_2(c_j)\ge j(m+2)-A\). In fact the lower bound gains 1 because \(b_{A-k}=b_k\) and \(A\) is odd, so every term pairs with an equal term. The first coefficient \(c_1=2^{-A}(F_q(1+2^m)-2^A)\) is an odd integer by the corrected congruence (1).

For every \(j\ge2\) we claim
$$
 v_2(c_j)\ge1+\lfloor\log_2 j\rfloor. \tag{14}
$$
For \(q\ge5\), \(m\ge3q-3\) and \(A=m+3q-3\), so \(j(m+2)-A\ge(j-2)m+2j\), which implies (14). For \(q=4\), \(m=6,A=15\), the improved paired bound is \(8j-14\), which also implies (14) for every \(j\ge2\) (at \(j=2\) it equals 2).

For two distinct nonnegative integers \(a,b\), the binomial identity
$$
 \binom aj-\binom bj=\sum_{i=1}^{j}\binom{a-b}{i}\binom b{j-i}
$$
remains valid when \(a-b<0\), using the ordinary integer-valued generalized binomial coefficients. The identity \(i\binom{a-b}{i}=(a-b)\binom{a-b-1}{i-1}\) gives
$$
 v_2\left(\binom aj-\binom bj\right)\ge v_2(a-b)-\lfloor\log_2j\rfloor.
$$
Hence every higher \(j\ge2\) term in \(G_q(a)-G_q(b)\) is divisible by \(2^{v_2(a-b)+1}\), whereas the \(j=1\) term \(c_1(a-b)\) has exact valuation \(v_2(a-b)\). It follows that
$$
 v_2(G_q(a)-G_q(b))=v_2(a-b). \tag{15}
$$
In particular \(G_q(a)\in\mathbb Z_2\); the integer coefficients \(c_j\) already prove this directly.

For each \(r\ge1\), equation (15) makes the induced map on the \(2^r\) nonnegative residue representatives injective, hence bijective. Therefore there exists a unique representative \(\alpha_{q,r}\) modulo \(2^r\) satisfying \(G_q(\alpha_{q,r})\equiv0\bmod2^r\), and these residues are compatible. They determine a unique \(\alpha_q\in\mathbb Z_2\). Equation (15) then gives \(v_2(G_q(a))=v_2(a-\alpha_q)\) by comparing \(a\) to these representatives, proving (13). No assertion that the root is rational is needed.

For \(q\ge5\), the refined derivative theorem gives \(G_q(a)\equiv1+3a\bmod8\) for all nonnegative \(a\) (its binomial expansion proof did not require oddness of \(a\)). Thus \(\alpha_q\equiv5\bmod8\). For \(q=4\), a direct modular sum of 16 terms for \(a=0,\dots,7\) gives the same residue table \(1,4,7,2,5,0,3,6\); exact checker included. For any prescribed \(r\), positive odd representatives congruent to \(\alpha_{q,r}\) modulo \(2^r\) produce valuation at least \(A+r\); representatives agreeing modulo \(2^r\) but not \(2^{r+1}\) produce exact \(A+r\). This proves the claimed unbounded variability.

## Computation

A root residue is computed by starting with \(a=0\) modulo 1 and at step \(r\) selecting \(a\) or \(a+2^{r-1}\), whichever makes the original sum zero modulo \(2^{A+r}\). The isometry proves uniqueness at every step. The checker verifies the small base residue table and representative refinements, but the infinite claim follows algebraically from (14)-(15).
