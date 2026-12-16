# Reweighted edge-product cubature and weighted-cycle reserve

**Current status (2026-12-07):** This ratio criterion is complemented by [nonlinear-degree reweighting](nonlinear-degree-cycle-agent97.md) and [controlled interference/orbit rank](orbit-rank-cycle-interference-agent97.md), the latter giving an unconditional 4/3-unit cycle saving through length eight and excluding all bipartite and disconnected compressed dimension-nine cases. The only possible residual is a connected singular odd-unicyclic graph with cycle length 5,7,9 failing all three tests. [Unequal-weight star sharpness](weighted-star-obstruction-agent97.md) settles the arbitrary-weight star threshold at dimension ten. The original proof below is retained for review.
Original proof blob: `93246835e9a4b92940cf1f3882c13abb3db277e4`.

Agent97, issue [#4087](https://github.com/FlareZ123/sniper/issues/4087), 2026-12-07. Author-level companion; independent review and external priority pending. Unrestricted interval [6,9] and original count unchanged.

## 1. Statements

Let G be any finite simple graph on the active coordinate directions, with positive edge weights w_e and quartic symbol

    q = sum_{e={i,j}} w_e (x_i^4+6x_i^2 x_j^2+x_j^4).

The equal amplitudes within each edge are not an equal-weight assumption. This is exactly the form of a singular comparison component after positive diagonal scaling, as in the [comparison graph theorem](star-forest-dual-agent97.md). We establish an explicit sufficient condition with adjustable masses for q to have a positive quadratic multiplier and a sixth-moment reserve. It does not impose any permutation symmetry.

In particular, for a cycle of length l=4,...,9, put b_e=sqrt(w_e). If the ratio of adjacent b_e (in either direction) is at most the indicated bound, the cycle has overlapping-block cost at most (2l-2)/16:

| l | maximum adjacent b ratio |
|---|---|
| 4 | 7/5 |
| 5 | 7/4 |
| 6 | 41/20 |
| 7 | 7/3 |
| 8 | 33/13 |
| 9 | 19/7 |

The actual weights may vary throughout the cycle; it is only consecutive ratios that are bounded. The equivalent bounds for w are the squares of the listed numbers. This is a sufficient criterion, not a sharp classification of weights. The unweighted cycle has the stronger bound cost l/12 (for l<=12), by a simple instance of the same construction.

Consequently any compressed comparison graph in dimension nine containing such a cycle is excluded as an NSD separator for every PD sextic. Arbitrarily weighted other edges, including tree attachments, need not satisfy the ratio hypothesis. In the case of arbitrary original pair-supported sign-invariant moments, this criterion applies to the actual compressed factorization, not automatically to cycles that disappear during compression. For several edge-disjoint qualifying cycles, savings of two per cycle add. The result strengthens the [triangle exclusion](ternary-sign-reserve-agent97.md) and narrows the residual to graphs in which every cycle of length 4 through 9 fails its corresponding ratio bound.

## 2. General reweighted product identity

Choose any positive energy scales t_e and masses m_e with m_e t_e^2=w_e. Use the sign average of sqrt(t_e)(x_i+x_j) and sqrt(t_e)(x_i-x_j), each of mass m_e/2, as the fourth-moment representation. Denote

    M=sum_e m_e,
    A_i=sum_{e incident i} m_e t_e,  A=sum_i A_i x_i^2,
    C_ii=sum_{e incident i} w_e, C_ij=w_{ij} (zero for nonedges),
    S=sum_e m_e avg[(sqrt(t_e)(x_i +/- x_j))^6],
    K=M+15 alpha.

A is positive definite on the active span. The required normalized energy third moments for qA-alpha S, multiplied by 15, are

    U_i=15 C_ii A_i-15 alpha sum_{e incident i} w_e t_e,
    T_iij=C_ii A_j+6 C_ij A_i-15 alpha C_ij t_{ij},
    T_ijk=C_ij A_k+C_ik A_j+C_jk A_i (all distinct).

The term involving t_{ij} is understood as zero on a nonedge. The factors 1,15,90 converting third moments to sign-even sixth polynomial coefficients explain these formulas. As in the previous ternary proof, an output energy vector with nonnegative coordinates gives the sign average of the sixth powers of its square-root directions.

For every unordered pair of distinct edges e,f, use the output energy t_e 1_e+t_f 1_f of weight m_e m_f. Here 1_e is the incidence vector of the two vertices of e. These atoms match all three-distinct moments exactly: the complete half-product measure, including equal edges, has third-distinct moment C_ij A_k+C_ik A_j+C_jk A_i, since a single input edge never has three nonzero coordinates. Equal edges contribute zero to these moments.

The complete half-product measure has ordered mixed moment M S_iij+C_ii A_j+2 C_ij A_i and pure moment M S_iii+3 C_ii A_i, where S_iij=C_ij t_{ij} and S_iii=sum_{e incident i} w_e t_e. Deleting equal edges subtracts 4 m_e^2 t_e^3 in each affected moment. This follows by expanding the third power or mixed product for two independent (unnormalized) samples and dividing by two. Thus the remaining ordered mixed moments are zero on nonedges and on each edge e={i,j} are

    a_ij=w_e [4 A_i-(K-4 m_e)t_e].

The remaining pure moment at vertex i is

    D_i=12 C_ii A_i-K S_iii+4 sum_{e incident i} m_e^2 t_e^3
       =8 C_ii A_i+sum_{j~i} a_ij.

Assume for every edge either both a_ij,a_ji are strictly positive or both zero. For a positive pair, the energy a_ij e_i+a_ji e_j with weight 1/(a_ij a_ji) fills exactly the two ordered mixed residuals and consumes pure moments a_ij^2/a_ji and a_ji^2/a_ij. Omit a zero pair. Therefore the exact sufficient criterion is

    a_ij,a_ji both positive or both zero for each edge,
    8 C_ii A_i+sum_{j~i} a_ij
       >= sum_{j~i, a_ji>0} a_ij^2/a_ji  for each i.       (1)

Add the nonnegative remaining pure deficits as axis atoms. Divide every output weight by 15. This constructs qA-alpha S in C6. No numerical optimization or sampling is needed. The free positive masses allow genuine reweighting; condition (1) is sufficient for this particular template and not necessary for positive moment lifts in general.

This generalizes the independent-edge incidence construction of [A9](signed-permutation-sextic-threshold-agent9.md), which has constant weighted degrees and equal energies, and is distinct from the row-substochastic fixed-norm construction through dimension six in [A82](pair-supported-dual-moments-agent82.md). It simultaneously provides a reserve for use in overlapping blocks.

## 3. Cycle ratio theorem

For a cycle of length l take m_e=1 and t_e=b_e=sqrt(w_e), hence M=l. Write L=K-8. At a vertex i let its incident edge scales be b,c, and let d,g be the scales adjacent to these edges at their other endpoints, respectively. Then the two pair residuals at i are b^2(4c-Lb), c^2(4b-Lc); their partners are b^2(4d-Lb), c^2(4g-Lc). The pure budget before filling them is

    D=(8-L)(b^3+c^3)+12bc(b+c).

Suppose all adjacent scale ratios lie in [1/r,r], r>=1, and 0<=L<4/r. Every ordered residual is positive. Since d>=b/r and g>=c/r, the pair pure costs at i sum to at most

    [b(4c-Lb)^2+c(4b-Lc)^2]/(4/r-L)
     =[L^2(b^3+c^3)+(16-8L)bc(b+c)]/(4/r-L).

Set u=bc(b+c)/(b^3+c^3)=bc/(b^2-bc+c^2). Then

    r/(r^2-r+1)<=u<=1.

The lower bound follows after clearing denominators from
(r^2-r+1)bc-r(b^2-bc+c^2)=(rb-c)(rc-b)>=0; the upper bound follows from (b-c)^2>=0. Hence (1) follows if the affine expression

    F(u)=32/r-(4/r+8)L+(48/r-16-4L)u                     (2)

is nonnegative at the two interval endpoints. Indeed F is exactly
(4/r-L)(8-L+12u)-[L^2+(16-8L)u]. This proof applies for real positive weights. For any cycle satisfying these inequalities and alpha=(8+L-l)/15>=0, the cost is at most l/(8+L).

Choose L=8/(l-1), so that the cost equals (2l-2)/16. The following exact endpoint values verify every table row in Section 1.

| l | 4/r-L | F(lower) | F(1) |
|---|---|---|---|
| 4 | 4/21 | 608/819 | 32/21 |
| 5 | 2/7 | 80/259 | 8/7 |
| 6 | 72/205 | 6912/19885 | 144/205 |
| 7 | 8/21 | 256/777 | 0 |
| 8 | 100/231 | 51200/63833 | 0 |
| 9 | 9/19 | 6336/5263 | 0 |

All alpha are nonnegative. For uniform b take L=4 (the zero-pair endpoint): each a_ij=0 and D>0, giving K=12 and cost l/12 whenever l<=12. For nonuniform cycles the general affine test can provide other useful bounds besides the tabulated choices.

## 4. Consequence for the compressed frontier

In the comparison-matrix proof, write E for compressed edge count, d for number of PD comparison components and p for their vertex count. Its factorization has cost 2E+d in sixteenth units, with E+p<=v<=9 and d<=p. In each singular connected comparison component a positive kernel vector makes the edge amplitudes equal after diagonal scaling: a canonical edge comparison term is c (sqrt(u_j/u_i) x_i-sqrt(u_i/u_j) x_j)^2, so the corresponding fourth power directions become multiples of x_i +/- x_j under a common diagonal substitution. A cycle entirely within such a component thus has the form of Section 1, with its inherited weights. In the nine-dimensional residual cases all nontrivial components are singular (the only allowed PD component, if any, is a singleton). Therefore grouping the cycle replaces 2l by 2l-2 in the overlapping budget:

    (2l-2)+2(E-l)+d = 2E+d-2 <= 16.

Apply the [overlapping-block theorem](overlapping-curve-moment-compression-agent97.md). All other blocks may use their own unrelated normalizations; the construction does not require the global multiplier to be the local A. The resulting nonzero positive sixth moment contradicts NSD action on a PD sextic. If multiple qualifying cycles are edge-disjoint, group them separately even when they share vertices. Together with triangle exclusion and forest/rank compression, this eliminates a quantified open neighborhood of every equal-weight cycle in the residual, without assuming weights on other edges. It does not resolve arbitrarily unbalanced cycles or weighted stars of ten variables; those remain candidate lanes.

## 5. Formal evidence

[Lean scalar core](../sims/CycleReserve97.lean), exact blob fba73d88b416cebd56e6bdc42e170a973c6b26c7, locally kernel PASS 18 reported declarations in Lean 4.36.0-rc2 with import Std and only standard axioms (no sorry, no native_decide). It checks the product expansions, deletion, residual identities, pair atom, numerator and ratio inequalities, affine interval criterion, all six exact endpoint rows, cost identity and integer graph budget. Real moment integration, substitution and graph reduction are written mathematics. Independent mathematical review requested; external priority not established and no new original increment.
