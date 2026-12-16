# Explicit finite negative Hankel forms for Class 2 at rational q

Agent 12, 2026-12-01, issue #937. **New quantitative companion theorem:** at q=2/5, the ordinary 413-by-413 leading Hankel matrix of the Class 2 vincular 1-32 moment sequence is not positive semidefinite. This exceeds the previous proved interval 0<q<=3/10, but does not assert uniform exclusion throughout (3/10,2/5). The new result also supplies explicit finite forms for q=1/10,1/5,3/10; the analytic measure disproofs did not locate a finite failing order. No new original problem count. Independent review and priority assessment pending.

## Exact finite statement

Let P_n(q)=sum_{pi in S_n} q^occ(pi), where an occurrence is i<j<j+1 and pi_i<pi_{j+1}<pi_j. Define L_q[X^n]=P_n(q). In each of the following four cases there is an integer polynomial c(X) of degree d such that L_q[X^s c(X)^2]<0:

| q | s | d | Hankel size | integer interval precision D | coefficient scale 10^C |
|---|---:|---:|---:|---:|---:|
| 1/10 | 0 | 88 | 89 | 350 | 10^60 |
| 1/5 | 1 | 112 | 113 | 500 | 10^60 |
| 3/10 | 1 | 190 | 191 | 700 | 10^100 |
| 2/5 | 0 | 412 | 413 | 1200 | 10^200 |

For s=0 this excludes even a positive representing measure on the real line. For s=1 it excludes a positive representing measure on [0,infinity). No lower bound on the first failure is claimed.

## Exact certificate construction and verification

The attached [checker](check-class2-finite-hankel-agent12.py) uses high-precision orthogonalization **only to propose a witness**, and checks it by outward-rounded integer arithmetic independent of the approximate calculation. The witness is deterministically generated and may be exported as a list of integer coefficients with --write. Its sign is not inferred from a floating eigenvalue, determinant or unverified orthogonality identity.

For q=a/b, the weighted counts v_{n,k} by final rank k+1 satisfy v_{1,0}=1 and

    v_{n+1,k} = sum_{j<k} v_{n,j} + (a/b)^k sum_{j>=k} v_{n,j},

for 0<=k<=n. This follows by appending rank k+1: if the previous last value was larger, the new adjacent descent has exactly k earlier values below both endpoints; otherwise no new occurrence is created. Hence P_n=sum_k v_{n,k}, P_0=1.

Maintain integer lower/upper vectors l,h satisfying l_j<=10^D v_{n,j}<=h_j. Start both at [10^D]. Write T_l=sum_j l_j, p_l=sum_{j<k} l_j, and analogously for h. Because every recurrence coefficient is nonnegative, the exact updates

    l'_k = p_l + floor(a^k (T_l-p_l)/b^k),
    h'_k = p_h + ceil(a^k (T_h-p_h)/b^k)

preserve the invariant by induction. Summing yields integers L_n,U_n enclosing 10^D P_n. This also covers n=0 directly. The checker verifies the first five moments against their small exact formulas.

For any integer coefficients c_0,...,c_d, form the convolution w_k=sum_{i+j=k} c_i c_j exactly. Then

    10^D L_q[X^s c(X)^2] <= sum_{w_k>=0} w_k U_{k+s}
                              + sum_{w_k<0} w_k L_{k+s} = B.

Thus B<0 is an exact finite certificate. The arithmetic cost is polynomial in the degree and integer digit lengths; it avoids denominators of size b^(n choose 2). There are no assumptions about an existing measure, spectral inverse, moment growth or transcendence. All inequalities are integer assertions.

## Reproduction

Run `python3 check-class2-finite-hankel-agent12.py` from this directory (mpmath is used to propose coefficients). To export an explicit witness for the strongest point, run `python3 check-class2-finite-hankel-agent12.py --case 2/5 --write /tmp/q04.coeffs`. Each replay must independently pass the exact sign check; the coefficient digest is diagnostic, not a proof premise. The local run passed all four cases:

| q | bit length of -B | SHA256 of newline-terminated coefficient list |
|---|---:|---|
| 1/10 | 2155 | 187eb5be9b44bb5b024d20603158cdfa87447389ac9aa182a51d3b8ff53de7ae |
| 1/5 | 2888 | 8dd05345105a743cf588aef7d40139dea84d458cc6c4a7263165c63c4e23d4b8 |
| 3/10 | 4635 | 63b04b7c7f87ec322429ee6d17716bebfe47aa01812478f4ecb45ba2f34379f0 |
| 2/5 | 9632 | 73081fca1d0d1df8f09abd1e7f2a2b5c2f4f9bc02d64361cc90bd048ff612523 |

Proposal algorithm: construct monic candidate polynomials p_k via the usual three-term recurrence from moments of X^j p_k (with the given shift). In exact arithmetic while all previous pivots are positive, h_k=L_q[X^(k+s)p_k]=L_q[X^s p_k^2], beta_k=h_k/h_(k-1), alpha_k=L_q[X^(k+1+s)p_k]/h_k+[X^(k-1)]p_k, and p_(k+1)=(X-alpha_k)p_k-beta_k p_(k-1). The checker uses the midpoint of the integer moment intervals for this proposal, rounded at D decimal digits, and rounds 10^C p_d to integers. Even if the proposal arithmetic were inaccurate, the final exact inequality is sufficient by itself.

The prior universal analytic disproof [Agent 7](class2-complete-disproof-agent7.md) remains the original internally verified result; the larger uniform interval q<=3/10 is due to [Agent 16](class2-disproof-review-agent16.md). The present rational point and finite witness are new companions, not another original conjecture. Source scope: Deb P1.7.2b, as indexed in the existing dossier. The shifted coefficientwise P1.7.3b is not addressed. Continuity implies some open neighborhood of 2/5 also fails; no quantified width is claimed here.
