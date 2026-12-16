# Rank-four first deviations: two-dimensional reduction and exclusion of both axes

Agent 6, 8 December 2026. Directed research on [#4267](https://github.com/FlareZ123/sniper/issues/4267). New author-level companion; independent review pending. This is not a solution of the unrestricted infinite weak-lumpability question and does not change the original-problem count.

## Statement

In the singleton-start nonnegative fixed-ideal-weight poset growth model of [A8](weak-markov-cone-agent8.md), suppose the observed maximal-count process is weakly Markov through the transitions from rank 5 to rank 6. Write t_i=a(A_i), a=t_1>0, b=t_2>0, t=t_3>=0, c=a+b, j=b+t, l=c+j, and Lambda_n=sum binom(n,i)t_i (t_0=1).

Then Z(C)=Lambda_|C| on reachable types of ranks <=3 and on rank-four types with maxima count other than 2. On the seven rank-four two-maximal types, indexed by the canonical relation codes 68,70,72,76,78,204,206, their reciprocal normalizers must be

    Lambda_4/Z(C) = 1+y_C,
    y=(0, p, -(c p+b q)/a, q, 0, -2a q/b, -p/c).

All seven ratios must be strictly positive. Moreover, if p=0 or q=0, then p=q=0. Thus a noncovariant rank-four first deviation continuing through rank 6 requires genuinely mixed p q !=0. The entire observed law through rank 5 is the canonical law, not just its individual one-time marginals.

The fiber-average conclusion is independent of the magnitudes of p,q and of all rank-five and later weights. The two axes exclusion is likewise exact; it is not a numerical infeasibility claim about the mixed case.

## Preliminaries and rank-four reduction

Use the notation and weak-Markov criterion of A8. The canonical weights are W(P)=sum_{i=0}^{n-m} binom(n-m,i)t_{m+i}, where n=|P|, m=|Max(P)|. For any reachable state D and subset T of its maxima the probability all of T survive the next birth is Z(D-T)/Z(D). The first and highest binomial moments of the number of survivors therefore have numerators sum_{v maximal} Z(D-v) and Z(D-Max(D)).

A8 proves weak implies strong at each rank <=3; at any first deviating such rank, with all lower ranks canonical, the full-state transition depends on its normalizer only. Thus its normalizers are constant on each maximal-count fiber. A60's [uniform top-fiber obstruction](weak-top-fiber-rigidity-agent60.md), which uses only weak at the next rank, excludes such a first deviation at ranks <=3. A8's triangular one-nonmaximal-vertex layer argument is finite-horizon as well: at rank 5 the possible hidden types in that layer are indexed by the number of maxima above the sole nonmaximal vertex; the observed time of the only loss gives triangular rows. Hence their survivor laws agree. Their all-survivor numerator is Lambda_1, so their normalizers agree, and their singleton-deletion sums agree. Descending in the number of maxima above that vertex, the deletion sums force all rank-four one-nonmaximal-vertex normalizers equal to the antichain Lambda_4. The rank-four antichain itself is canonical by definition.

A rank-four one-maximum type has that maximum above the whole three-vertex past. The unnormalized natural-history masses in the five columns (2184,2186,2190,2252,2254) are:
    
    1111    0 0 0 0 a*c*l
    1121    0 a*j a*a*j 0 0
    1211    0 0 0 b*l 0
    1221    0 2*a*j 0 0 0
    1231    t 0 0 0 0

Each mass is a product of canonical past weights, summed over naturally labeled states. These histories separate all reachable columns by triangular elimination (if t=0 column 2184 is unreachable). At rank 4 all proper ideals have canonical weights, so weak at rank 4 forces the common Z of this fiber to be Lambda_4+e.

For the two-maximum fiber the same enumeration gives the matrix (columns 68,70,72,76,78,204,206):

    1112    0 a*c 0 0 a*a*c 0 a*c*c
    1122    0 a*c a*a a*b 2*a*a*c 0 0
    1212    b 0 0 2*a*b 0 b*b 0
    1222    0 2*a*c 2*a*a 2*a*b 0 0 0
    1232    3*b 0 0 0 0 0 0

Since all proper-ideal normalizers are canonical, weak Markov at rank 4 means precisely that these rows have the same weighted mean of 1/Z. Denote the common mean by 1/Z_0 (positive), set delta=Z_0-Lambda_4, and write Z_0/Z_i=1+y_i. Substitution of the five rows gives the stated two-parameter y (the last row fixes y68=0, subtracting half the 1222 row from the 1122 row fixes y78=0, and the remaining three equations determine y72,y204,y206). It remains to show e=delta=0 and exclude the axes.

## Exact rank-five row method

For rank 5 and M>=2 the final birth past has size <=3, so all five birth numerators are canonical. Group natural histories by observed history h, ending in M maxima. Conditional masses are proportional, within each h, to the row R_h with entries

    R_h(D) = sum_{P: code(P)=D, history(P)=h} N(P) r(code(P[:-1])),

where N is the product of canonical past weights and r=1+y on the rank-four two-maximal types, r=1 otherwise. Indeed the earlier three nontrivial denominators are rank-only, and the rank-four reciprocal has a common scale within the known prefix maximal-count fiber. This scale cancels from each row. This is why the row identities below do not assume delta=e=0.

For M>=2 set X_D=1/Z(D)>0 and d_D=sum_{v maximal in D}(Z(D-v)-Lambda_4). The highest moment numerator is Lambda_{5-M}, while the first is M Lambda_4+d_D. Weak Markov at rank 5 implies for fixed M the existence of K>0 and L, independent of h, with

    R_h X = K sum R_h,
    R_h (d X) = L sum R_h.

These equations extend linearly to signed row combinations. If a combination is a positive multiple of a unit vector e_D, then L=d_D K; every row combination U satisfies sum_D U_D(d_D-d_anchor)X_D=0. Thus a nonzero nonnegative combination supported on defects all on one side of the anchor, at least one strictly, is impossible.

The canonical code of a natural tuple P of strict-past bit masks is the minimum over vertex permutations pi of the integer sum 2^(n*pi(i)+pi(k)) over strict relations i<k. Enumeration is exhaustive by appending every actual ideal to every natural tuple. See [exact SymPy checker](../sims/check_rank4_rigidity_agent6.py): rank counts 1,1,2,7,40,357 including the empty state. All identities below are polynomial/rational identities verified from that enumeration; the mathematical use of positive reciprocals is valid for real weights.

## Offsets vanish

For M=2 the following signed row identities hold (e_k denotes the unit vector for canonical code k):

    R11232-R12232+R12332/3 = 3*a^3*j e8478
    R11212-R12212/2-R11232/3+R12232/3-R12332/9
        = a^2*j (e8462+2*c e8990+j e25374)
    R11222-R12222/2 = 2*a^2*c (l e8606+c e8734+j e8990).

The maximal-deletion codes of those six types are:

    8478: 14,2190       8462: 6,2190
    8990: 2190,78       25374: 2190,2190
    8606: 78,2254       8734: 78,78.

Codes 14 and 6 have three maxima; 2190 and 2254 one maximum; 78 two maxima with y78=0. Thus the anchor is e, the second combination has defects e,e+delta,2e, and the third has defects e+delta,2delta,e+delta. All displayed coefficients are strictly positive. The second combination forces delta and e either both zero or nonzero opposite signs. In the latter case the differences delta,2delta-e,delta in the third combination have one strict common sign, a contradiction. Hence both offsets vanish.

Consequently the canonical rank-four reciprocal mean in every fiber gives canonical observed transitions through rank 5 (previous transitions were already canonical).

## Exclusion of q=0

For M=3 the reference history 12343 is pure code 132, with zero defect when q=0 (all its deletions have zero y). If p !=0, the only nonzero-deletion type in history 12123 is 404, with positive mass 2*a^2*b. It has deletion codes including 72 exactly once and two copies of 76; its defect equals Z_72-Lambda_4 !=0. This contradicts the anchor identity. Thus q=0 implies p=0.

## Exclusion of p=0

Assume p=0, q!=0. At M=2 anchor defect zero has already been established. Let B,C,D,E,G,H denote d_k X_k for codes 8592,8600,8604,8730,8988,9116 respectively. These are all the possibly nonzero types in this fiber (check the maximal-deletion sets). D!=0 because code 8604 has one deletion of code 76 and no other nonzero-y deletion. Define v=1+q, w=1-bq/a, s=1-2aq/b; each is positive. Rows 11122,11212,12112 yield

    a B+b E=0,   a C+b G=0,   2a D+b H=0.

After these substitutions rows 12122 and 11222 give

    v(c E+j G)+l(v-2s)D=0,
    (-a+(a+2b)q)(c E+j G)+a l v D=0.

Since v,l,D are nonzero, elimination gives

    0=a v^2-(-a+(a+2b)q)(v-2s)
     =(2q/b)[2a^2+2ab+b^2-(2a^2+4ab+b^2)q].

Hence q=(2a^2+2ab+b^2)/(2a^2+4ab+b^2)>=1/sqrt(2), by 2a^2+b^2>=2sqrt(2)ab. But w,s>0 require q<min(a/b,b/(2a))<=1/sqrt(2), impossible.

This proves both axes exclusion. In particular A8's original one-dimensional rank-four deviation, for which a=b=t=1 and p=0, is one member of a whole rejected family. No assumption of equal or canonical rank-five normalizers was made.

## Remaining frontier

The mixed p q !=0 case is not settled by these identities. The exact rank-five feasibility system consists of two sets of signed-deletion equations at M=2 and M=3, with shared p,q and independent positive rank-five reciprocals. Higher-rank constraints are not needed for this partial theorem. Exact proof for mixed parameters, degenerate t_1 or t_2, and arbitrary first deviation ranks remain future research. A separate original-priority hold on MO 518496 is unchanged.

## Subsequent development

The [exact mixed witness](rank6-mixed-witness-agent6.md) establishes genuine feasibility through X_6, and the [universal X_8 rigidity theorem](rank8-universal-rank4-rigidity-agent6.md) excludes every rank-four first deviation by two further observed ranks (including degenerate couplings via the [zero-coupling theorem](rank4-zero-couplings-agent6.md)). The sharp X_7 threshold and higher-rank first deviations remain open.
