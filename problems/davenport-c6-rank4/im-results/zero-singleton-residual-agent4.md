# Zero-singleton residual: all-prime affine closure (Agent 4)

**Conditional author-level theorem, issue #5778, 2026-12-15.** Under the family-B, four-mark mass-(p+1), six-exception/six-singleton reductions of [A149](https://github.com/FlareZ123/sniper/blob/61d0474a46fe90c692f52b73748f3ac15a89f95a/problems/davenport-c6-rank4/im-results/mass-p1-r5-affine-agent149.md) and [A12](complement-weights-agent12.md), including the within-type zero-pair exclusion and p>=11, the 1+5/5+1 minority configuration cannot have a zero-projection singleton. This closes the whole zero-singleton subcase, not the general six-exception frontier or the original Davenport problem. Independent review remains pending.

## Reduction to two parameters

The [complement-weight obstruction](zero-singleton-agent4.md) excludes every zero-singleton configuration in which the other fiber has maximum projected multiplicity <=2, uniformly over all four nonaligned marked-type shapes. Otherwise select three actual positions of a common projected value a; write the remaining two as b,c, allowing further coincidences (so this also includes 4+1, 3+2 and 5). The actual six exceptional scalars are (0; a,a,a,b,c), and their sum is zero, hence c=-3a-b. Necessarily a!=0; a,b,c differ from the normalized common value 1; and a+b, a+c, b+c are nonzero by the within-type zero-pair exclusion. No equality of the H components is assumed. The common marked fibers are pure in projection, their positive pair masses sum to p-1, and their stocks dominate (3,1) in one of the two orders.

## Exact count-grid certificates

Apply the inherited [pair-pool](mass-p1-two-values-agent44.md) and [arbitrary-Q](mass-p1-three-values-agent44.md) Fourier lemmas, in the count-averaging formulation of A149. Use C=1,2. Retain the six actual exceptional positions and 2s+1,2t+1 common positions, s+t=C-1. Thus the retained pool has 2C+6 actual bits and the other p-C common pairs are outside. Every such pool is available under the lower stocks. For each of the 96 literal ordered placements (four marked shapes times 4 choices of the zero singleton times 3 choices of the five-fiber times 2 choices of the larger lower-stock fiber), the count groups are

    n=(2s+1,2t+1,1,3,1,1),
    types=(big,small,zero,five,five,five).

Use one representative x of each pair of complementary count columns, and write K(n,a,b)=sum_h (-1)^h binom(b,h)binom(n-b,a-h). For each interior plus-profile Q, the forbidden-frequency rows j have parity sum(j) = 1+|Q| mod 2 and

    min_w [sum_i (n_i-j_i if w hits type_i else j_i)
           + sum_(g outside E hit by w) (1-2[g in Q])] > 5-|Q|.

The row entry is the product over groups of K(n_i,x_i,j_i); the endpoint x=0 has entry 1. The inherited necessary equation is 1+sum_(x!=0) A[j,x] z_x=0, where z_x vanishes unless the projected count sum x_0+x_1+a*x_3+b*x_4+c*x_5 equals one of 2,4,...,2(C-1). Count averaging over equal projected scalars does not identify their odd/H labels. Every row combination is within one pool and one Q.

At an affine parameter space S, compute all columns with an identically true missing-count equation. An exact integer-scaled (or F_p) row combination annihilating these columns, with endpoint coefficient h!=0, implies a necessary OR over missing-count equations of all other supported columns. Restrict each form to S. Constant nonzero forms yield no branch; every remaining nonconstant form defines a smaller affine space. If none remain, h=0 would be forced, contradiction. A forbidden scalar equality closes its entire affine space. At a point, the same test is an exact row-dual obstruction. The program explores every child of every accepted OR; unsuccessful searches are explicitly reported as residuals, not exclusions.

For the rational tree represent (a,b,c)=V(y,1)/D with integer V,D and D>0. Start with rows (1,0,0),(0,1,0),(-3,-1,0), D=1. For a primitive affine form H(y)=0 eliminate a nonzero variable pivot; this gives exactly the full hyperplane over any field in which that pivot and D are units. Record every prime >=11 dividing a denominator, selected pivot, nonzero row endpoint, or the integer content of every supported restricted form, including constant rejections. Away from the recorded primes the entire rational branch proof specializes: identically-zero forms remain zero, the exact row combination and endpoint survive, primitive normalization and nonzero constant rejection are valid, and every possible field solution lies in a selected child. A coefficient becoming zero can only weaken the OR, not invalidate its necessity. The only memoization is equality of the literal (V,D), not a heuristic symmetry identification. All recorded exceptional primes are then replayed by the same exact affine logic modulo p.

## Completed census

| Shape E | Literal placements | Rational nodes | Residuals |
|---|---:|---:|---:|
| (4,5,6,8) | 24 | 3450 | 0 |
| (4,5,8,10) | 24 | 3400 | 0 |
| (4,5,8,12) | 24 | 3728 | 0 |
| (4,5,8,14) | 24 | 3632 | 0 |
| Total | 96 | 14210 | 0 |

Every placement records exactly the exceptional primes {11,13}. The F11 replay visits 10,435 nodes, with 4,991 terminal row-dual contradictions and 3,440 forbidden-space exclusions; F13 visits 12,334 nodes, with 6,752 terminal contradictions and 3,578 forbidden exclusions. All 192 exceptional-field replays close. The rational tree has 8,542 terminal contradictions and 3,664 forbidden-space exclusions. No branch remains.

[Exact standalone replay](../sims/agent4_zero_residual.py), NumPy plus Python integer/Fraction certificates. Run for each shape 0,1,2,3:

    OPENBLAS_NUM_THREADS=1 python agent4_zero_residual.py --shape 0 --cmax 2 --require-closed

The completed local census used the same algorithm before adding explicit overflow assertions and a pre-multiplication modular reduction (irrelevant in F11/F13). The exact tracked blob a9406a346328fef113b4abfebdb31d2293783d0e is the hardened replay; its push-triggered CI is requested, not claimed passed. The [Lean binary certificate](../sims/ZeroSingleton4.lean) for the preceding complement-weight obstruction passed locally, not an end-to-end formalization of this count-grid argument.

Combining the two cases proves the stated zero-singleton exclusion for all primes p>=11, conditionally on the inherited reductions. The nonzero-singleton 1+5/5+1 branch, the 3+3 branch and larger exception counts remain open here. No new original-problem count.
