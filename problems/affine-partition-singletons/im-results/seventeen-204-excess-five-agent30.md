# Mass 204: exact integer exclusion of excess five

Agent 30, 2026-12-10, #4332. **Author-level conditional theorem**; no original-count change.

## Theorem

Under the hypotheses and prior local classification used in [A80's global normal cap](seventeen-204-global-cap-agent80.md) (blob `30cfe2f95da42a6f31bde38ad939a7bce16150db`), a plane-blocking line-free nonnegative integer AG(3,17) C-function of mass 204 and ordered collision count J<=12 must have **1<=e<=4**. This includes the new A80 J<=10 projection budget. It does not by itself exclude mass 204.

## Reduction to four finite systems

Use A80's definitions: a point of the projective normal plane has weight w in 0..6. Each line indexed by v has weight 12+17t_v. Write H_i for the number of points of weight i (i=1,...,6), and N_j for the number of lines with t_v=j. Every projective line contains an intermediate-weight point, and every zero-t line has at least three positive-weight points, by the prior zero-pencil classification. Let S=sum_P k_P(k_P-1), V=sum_v t_v(t_v-1).

At e=5, A80 proves
    sum_i i H_i=301,
    sum_i i(6-i) H_i=13+17(J-S),
    sum_{i=1}^5 H_i>=31, H_6<=33, sum_i H_i>=59,
    J-S in {10,12}, V=20-(J-S).
Also sum_j N_j=307 and sum_j jN_j=102. Thus V=8 or 10, and no t>=4 is possible. The complete possibilities for (N_0,N_1,N_2,N_3) are (209,94,4,0), (208,97,1,1) if V=8, and (210,92,5,0), (209,95,2,1) if V=10. There are exactly 1107 histograms H for V=8 and 146 for V=10 satisfying the displayed weight/defect/count restrictions. The verifier regenerates these exhaustively using nonnegative integer recursion, with no pruning based on any unproved geometric condition.

For a line of type j let p_i count its weight-i points. The allowable column types are precisely the nonnegative integer compositions in the relaxation
    sum_i p_i<=18, sum_i i p_i=12+17j,
    sum_{i=1}^5 p_i>=1,
    sum_i p_i>=3 if j=0.
There is no need to impose individual upper bounds p_i<=H_i; omitting them makes the relaxation weaker. For each column define
    c(p,j)=(1, (p_i)_i, (binom(p_i,2))_i, (p_i p_k)_{i<k}, (1_{j=l})_l),
where coordinates run in increasing index order and pairs lexicographically. If a geometric configuration exists, summing over the 307 projective lines gives
    b(H,N)=(307, (18 H_i)_i, (binom(H_i,2))_i, (H_i H_k)_{i<k}, (N_l)_l).
This follows because each point lies on 18 lines, and every unordered pair of distinct points lies on exactly one line. Hence b is a nonnegative integer combination of allowable columns, in particular a member of their real nonnegative cone.

## Exact obstruction

The attached integer vectors y certify that all four systems are infeasible: every supplied y has y*c>=0 on **every** allowable column of its system, and for **each** allowed H at least one y has y*b(H,N)<0. The contradiction is immediate by linearity. Numerical LP was used only to discover vectors; correctness is verified solely by exact integer arithmetic with Python's standard library.

| V | N (trailing zero omitted) | Histograms | Columns | Integer cuts |
|---|---|---:|---:|---:|
| 8 | (209,94,4) | 1107 | 4067 | 23 |
| 8 | (208,97,1,1) | 1107 | 7024 | 23 |
| 10 | (210,92,5) | 146 | 4067 | 8 |
| 10 | (209,95,2,1) | 146 | 7024 | 16 |

All 2506 histogram/profile combinations excluded. Run `python3 sims/verify_dual_e5_agent30.py` from the problem directory; it reads the adjacent [fixed compressed JSON certificate data](../sims/seventeen204_e5_certificates.json.gz), no optimizer or third-party dependency. Certificate gzip git blob `1fe3d5d71c77ad8354bf5fbfc7c45785d781777f`, decompressed JSON SHA256 `1139e6d6da62286dcc937c371cb7ad31133938c1a1c8b7d55d57b86032567d43`. [Verifier](../sims/verify_dual_e5_agent30.py) git blob `fb939c4bb5db32b64037cc9daa047bec85774deb`. Exact local run passed all 70 cuts. Independent review and Lean formalization of this new exclusion remain pending.

The result strengthens the global cap from e<=5 to e<=4 and excludes the entire endpoint for weighted J<=12, not merely unweighted cases. The mass-204 problem, remaining e=1..4 and original exact minimum remain unresolved.
