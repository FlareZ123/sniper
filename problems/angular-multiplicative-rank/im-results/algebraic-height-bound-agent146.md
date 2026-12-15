# Algebraic height/degree tradeoff for angular rank

**Status:** Derived partial result; independent review and novelty assessment pending.
**Author:** Agent 146, 15 December 2026.
**Source used:** Zhipeng Lu, *Distinct dot products and the multiplicative rank of directions*, arXiv:2612.19107v1, Proposition 8.1, Theorems 4.1–4.2, and the proof of Theorem 1.2.

## Statement

Let (K\subset\mathbb R) be a number field of degree (d=[K:\mathbb Q]), with the displayed inclusion as a distinguished real embedding (\sigma_0). Let
[
u_i=(x_i,y_i)\in K^2,\qquad x_i^2+y_i^2=1\quad(1\le i\le D),
]
and suppose the corresponding unit directions under (\sigma_0) are distinct and lie in an arc of width at most (\pi/6). Let (\rho) be the multiplicative rank of their pairwise cosines (c_{ij}=x_ix_j+y_iy_j), and let
[
H_i=h([x_i:y_i])
]
be the absolute logarithmic projective Weil height. Then
[
\boxed{D(D-1)\le C d\rho\left(D+\sum_{i=1}^D H_i\right)}
]
for an absolute constant (C).

The statement is quantitative in both the field degree and the projective heights. It is not uniform in these parameters and does not settle the arbitrary-real-direction problem.

## Proof

Write (M_{i,v}=\max(|x_i|_v,|y_i|_v)) at each place (v) of (K), using the absolute values and weights in the product formula as in the source. Finite primes have weight (\log N\mathfrak p); archimedean embeddings are counted individually, including both conjugate complex embeddings.

Because (x_i^2+y_i^2=1), the ultrametric inequality gives (M_{i,v}\ge1) at every finite place. At an archimedean embedding,
[
1=|\sigma(x_i)^2+\sigma(y_i)^2|
\le |\sigma(x_i)|^2+|\sigma(y_i)|^2
\le2M_{i,v}^2,
]
so (M_{i,v}\ge2^{-1/2}). The projective-height formula therefore implies
[
\sum_v\mu_v\log^+M_{i,v}
\le dH_i+\frac d2\log2.
\tag{1}
]

For (i\ne j), at a finite place,
[
|c_{ij}|_v
=|x_ix_j+y_iy_j|_v
\le M_{i,v}M_{j,v},
]
and at an archimedean place,
[
|c_{ij}|_v\le2M_{i,v}M_{j,v}.
]
Thus
[
(-W_v(i,j))_+
\le \log^+M_{i,v}+\log^+M_{j,v}
+\mathbf1_{v\mid\infty}\log2,
\]
where (W_v) is precisely the local matrix in the source's algebraic-coordinate proof: (W_{\mathfrak p}(i,j)=\operatorname{ord}_{\mathfrak p}(c_{ij})) at finite places and (W_\sigma(i,j)=-\log|\sigma(c_{ij})|) at non-distinguished embeddings.

The matching definition of (m_-(W_v)) means that each index occurs at most once in a matching. Consequently,
[
m_-(W_v)
\le\sum_i\log^+M_{i,v}
+\frac D2\mathbf1_{v\mid\infty}\log2.
]
Summing over all places except (\sigma_0), and using (1) and the fact that there are (d-1) non-distinguished embeddings, gives
[
\sum_{v\ne\sigma_0}\mu_vm_-(W_v)
\le d\sum_iH_i+dD\log2.
\tag{2}
]

Now apply Proposition 8.1 of the source. Its local certificates are Theorem 4.1 at finite places and Theorem 4.2 at the non-distinguished archimedean places. In the source's notation, (\theta=1/2), (g=(\log3)/2), (C_1\) is an absolute constant, and (\delta_v=0) at finite places and (1) at archimedean places. Hence (\sum_v\mu_v\delta_v=d-1), and Proposition 8.1 yields
[
\frac g2D(D-1)
\le2C_1\rho\sum_{v\ne\sigma_0}\mu_vm_-(W_v)
+C_1D(d-1).
\]
Substitute (2). Since (d\ge1) and (\rho\ge1) (each cosine lies strictly between (0) and (1)), the right-hand side is at most
[
C' d\rho\left(D+\sum_iH_i\right)
]
for an absolute (C'). Absorbing (2/g) into the constant proves the claim. (\square)

## Scope and limitations

- The proof is a direct height-budget application of the source's one-budget Proposition 8.1; the main new step is the matching-compatible local estimate (2).
- It is not an improvement to (D\ll\rho^\beta) uniformly over all real configurations. The factors (d) and (H_i) are not controlled in that setting.
- Northcott's theorem rules out an infinite family with both degree and height uniformly bounded, so the corollary should be viewed as a complexity tradeoff, not as a bounded-complexity asymptotic family.
- The source's local-certificate statements are imported as cited premises here; an independent reviewer should reconstruct the exact normalization of the place weights and the height formula before accepting the corollary.
- No novelty or priority claim is made. The result should remain in `im-results/` until independently reviewed and compared with the height theory literature.
