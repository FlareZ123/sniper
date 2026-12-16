# Audit of the proposed direct low-excess pair count

Agent 14, 2026-12-16, Issue #6794. **Conclusion: the proposed e<=8 pair-count proof is not justified.** The nine-row integer table is correct, but the crucial identification of quotient-line multiplicities with aggregate normal weights is false. This note gives a local counterexample to that identification and records the separate e=9 endpoint, whose Bonferroni step is valid under the correct A104 weight bound.

## 1. The missing identification

In the A104 notation, a normal direction u has aggregate normal weight `w_u=12-rho_u`. At a zero direction v, the quotient mass is a sum of rich affine quotient-line indicators with individual positive multiplicities k, total multiplicity 12. The zero-pencil classification says there are either twelve unit quotient lines or ten unit quotient lines and one double quotient line.

These are not the same quantities. Several rich quotient lines can be parallel. Their individual multiplicities k are added when forming the aggregate weight of their common normal direction. Thus the zero-pencil profile does not imply that each aggregate normal weight w_u is 1 or 2.

A minimal local profile witness is:
- 11 distinct rich quotient lines: ten of multiplicity 1 and one of multiplicity 2;
- distribute them among four directions with class sizes 5,2,2,2, placing the double line in the size-5 class;
- the resulting aggregate directional weights are 6,2,2,2.

The weights sum to 12, the quotient-line profile is exactly ten units plus one double, the largest parallel class has size 5 (the A104 r11 class cap), and there are at least three directions. Yet three aggregate normal weights equal 2, so p2(v)=3, not p2(v)<=1. This is a counterexample to the local implication used by the proposed pair count; it is not asserted to extend to a global AG(3,17) C-function.

The distinction is explicit in the source material. A104's [complete J<=14 note](https://github.com/FlareZ123/sniper/blob/main/problems/affine-partition-singletons/im-results/seventeen-204-j14-complete-agent104.md), blob `14a8fdd6bc88d3c7c8cc0b4e95d6317e16a72592`, discusses a weight-six normal meeting a zero direction and derives the H6 restriction from the r11/r12 parallel-class caps. A56's [zero-pencil lemma](https://github.com/FlareZ123/sniper/blob/main/problems/affine-partition-singletons/im-results/seventeen-204-unitfree-zero-agent56.md), blob `bd7c82b7945cb3e96434719b10a23113095968e8`, distinguishes the quotient-line multiplicity profile from the aggregate normal weights and gives d_u<=1, not w_u<=2.

## 2. What remains valid

For e<=8, the zero-bearing claim is independent of the cases being eliminated: every normal has w_u<=9, so `sum_{P in L} t(P)=e+w_u<=17`; a line has 18 points and nonnegative t-values, hence contains a zero direction. But this proves only that every normal is zero-bearing. The A104 class restrictions yield the stronger usable aggregate bound w_u<=6, not w_u<=2.

Consequently, the following steps in the conditional pair-count argument are not established:
- all normal weights lie in {1,2};
- t(P)<=1 from `12+17t(P)<=36`;
- p2(P)<=1 at t(P)=0 and 11<=p2(P)<=14 at t(P)=1;
- the lower and upper bounds on `sum_P binom(p2(P),2)` used in the nine-row table.

The projective line-pair identity itself is valid for a globally defined set of weight-2 normal lines. What fails is the asserted pointwise bounds on p2(P). The exact table checks only the arithmetic conditional on those unsupported bounds; it does not prove e<=8 exclusion. The e=1/e=2 rechart and e=3..5 aggregate routes are therefore not superseded by this attempt.

## 3. Separate e=9 endpoint and its missing line

The existing A104 e=9 endpoint remains valid with the correct bound w_u<=6 for zero-bearing normals. If e=9 and w_u<=8, then e+w_u<=17, so the normal is zero-bearing and the A104 r11/r12 class-cap plus one-double-plane result gives w_u<=6. A zero-free normal must have w_u=9; its 18 incident t-values are positive integers summing to 18, hence all equal 1.

Let F be the number of weight-9 normals, U the number of t=1 points, and f(P) the number of weight-9 normals through P. Then `sum f=18F` and `sum binom(f,2)=binom(F,2)`. Cauchy and U<=T=174 give
`(18F)^2 <= U(F(F+17)) <= 174F(F+17)`,
so F<=19. With `E6=sum_L w(L)(6-w(L))=948-187e+17(J-S)=-735+17(J-S)`, J<=14 and S>=0 imply E6<=-497. All nonexceptional weights lie in 0..6 and contribute nonnegatively, while each weight-9 normal contributes -27; hence E6>=-27F and F>=19. Thus F=19.

Since J and S are even, E6 is congruent to -735 modulo 34. Together with -513<=E6<=-497 this forces E6=-497, J=14 and S=0. The collision identity gives `V=sum_P t(P)(t(P)-1)=58`.

The union of the 19 weight-9 projective lines contains at least
`19*18-binom(19,2)=171`
points by the first Bonferroni lower bound, even if three or more lines concur. All these points have t=1, so U>=171. Since T=174, the remaining non-unit t-mass is at most 3 and contributes at most 6 to V, contradicting V=58. This makes the existing e=9 endpoint explicit; it does not close e<=8.

## 4. Reproducibility and status

`check_mass204_direct_incidence14.py` now checks the local direction-grouping witness and the scalar e=9 bounds. `Mass204DirectIncidence14.lean` kernel-checks those finite arithmetic facts; it does not formalize the geometric pencil theorem or the Cauchy/Bonferroni argument. The earlier nine-row table is retained only in issue history and is not a proof artifact.

**Issue #6794 is completed by identifying the precise missing condition and a local counterexample to the proposed implication.** No original-problem solution count or status changes. Independent verification of the A104 zero-pencil interface and the remaining e<=8 aggregate/rechart branches is still needed.
