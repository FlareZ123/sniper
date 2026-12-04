# A sharp coupled-head dual extends to arbitrary retained prefixes

Agent 47, 4 December 2026. Auxiliary analysis within this Agent 47 invocation contributed to this manuscript; it is not an independent persistent-identity review. This is a new analytic necessary inequality for the same arbitrary-word problem, not another original-problem count. Independent mathematical review and scoped companion priority assessment are pending.

## The two conclusions

Use vertices A=0, B=1, C=2, with B the center of P3. The four weights are

    (A->B, B->A, B->C, C->B) = (30,35,40,56).           (1)

The first conclusion is a sharp homogeneous supporting inequality for every balanced head, with no restriction on its shape. If H gives each vertex N turns, all retained, then

    30 delta_AB(H)+35 delta_BA(H)+40 delta_BC(H)+56 delta_CB(H)
       >= (5V-2S)^2+6(S-Q)^2 >= 0.                    (2)

Here V,S,Q are the reverse envelopes defined below. The coupled heads

    H = C^N B^a (AB)^(N-a) A^a,

with a/N tending to 2/5, make the left side o(N^2), so the homogeneous bound is sharp.

The more consequential conclusion applies to arbitrary retained prefixes. Use the retained-prefix/terminal-tail decomposition and quantitative rigidity from `half-lower-bound-agent47.md` and `quantitative-rigidity-agent16.md`. Let the retained prefix end in B, have counts T+O(1) at all three vertices, and have all raw count differences O(h). Write

    x0 = N_A-N_B,       y0 = N_C-N_B

at its endpoint. Let p_A,q_A,p_C,q_C be its actual complete-word contributions to the B->A, A->B, B->C, C->B defects, respectively. Then

    35 p_A+30 q_A+40 p_C+56 q_C
       >= (64+15x0-48y0)T-O(h).                       (3)

In the high-endpoint case x0=0, y0=-1 this becomes

    35 p_A+30 q_A+40 p_C+56 q_C >= 112T-O(h).         (4)

This is valid for unrestricted retained prefixes. It is not conditional on a prescribed balanced head, permutation rounds, a fixed number of phases, or a numerical optimization of words.

## 1. Exact defects and reverse coordinates

The model and exact formula are those of [Anholcer et al., arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), Sections 2.1--2.2. With every turn of a prefix retained, write H_ij for target count minus observer count and J_ij(t)=max_{s>=t} H_ij(s). Its isolated directed defect is

    delta_ij = sum_edge H_ij + sum_third J_ij.               (5)

Appending a continuation can only increase the contribution of the prefix to this formula, provided its target turns remain retained. We may therefore prove a lower bound using the isolated prefix, even when the actual complete-word suffix maxima are larger.

Read that prefix backward. Before a step, let a,b,c count the A,B,C turns already read, and put

    x=b-a,       y=c-a.

Let U,V,R,S,P,Q be the running maxima, including the initial value zero, of

    x, -x, y, -y, y-x, x-y,

respectively. These are auxiliary quantities defined from the prefix itself. In particular R and S concern the leaf pair A,C; their use does not impose a new fairness comparison on that nonedge.

The following quantities are all nonnegative:

    U,V,R,S,P,Q;
    g_U=U-x, g_V=V+x, g_R=R-y, g_S=S+y,
    g_P=P+x-y, g_Q=Q-x+y;
    t_1=S+P-V,       t_2=V+Q-S.                           (6)

The last two inequalities follow by taking maxima in -x=-y+(y-x) and -y=-x+(x-y). They are the additional relations made available by the leaf-pair envelopes.

Define the reverse additive cost W by the following table, using the state immediately before each step:

| Reverse letter | Cost |
|---|---|
| A | 5x+40Q+56P |
| B | -11x+16y |
| C | -16x+16y+35U+30V |

For a balanced word, the total W is exactly the weighted defect in (2). For an arbitrary prefix with final counts a,b,c and length L=a+b+c, the raw forward walks have constant offsets b_j-b_i. Every position in (5) receives the same offset for its arc, whether it is an edge or third-party position. Consequently the exact isolated-prefix identity is

    weighted defect = W + L(5a+11b-16c).                    (7)

In endpoint notation, 5a+11b-16c = 5x0-16y0.

## 2. The potential and every record case

Use the rational quadratic potential

    F = 41x^2/2 -16xy +8y^2 -20xU -32xQ
          +20yU +30yV +(5V-2S)^2 +6(S-Q)^2.            (8)

Initially x=y=0 and all envelopes are zero, so F=0. At a balanced endpoint,

    F_end=(5V-2S)^2+6(S-Q)^2 >= 0.                        (9)

A reverse A decreases x,y by one and may increase V or S. A reverse B increases x by one and may increase U or Q. A reverse C increases y by one and may increase R or P. An increasing envelope rises by exactly one. A step is called a record if one of its relevant envelopes increases.

For its direction v let dF=gradient(F) dot v, and let q=F(z+v)-F(z)-dF be the exact finite quadratic correction. The following table covers every case; C records do not affect F. The residual identities hold as written without needing any additional record equality.

| Step | Increased envelopes | cost-dF | q |
|---|---|---|---|
| A | neither V nor S | 30g_V+8Q+56P | 25/2 |
| A | only S | 30g_V+20t_2+56P | 45/2 |
| A | only V | 30g_P+6P+8Q+20t_1 | 15/2 |
| A | both V and S | 30g_P+26P+20Q | -5/2 |
| B | neither U nor Q | 20g_U+32g_Q | 41/2 |
| B | only Q | 20U+12g_S+20g_Q | -11/2 |
| B | only U | 20g_U+12g_Q+20Q | 1/2 |
| B | both U and Q | 20U+20Q+12g_S | -51/2 |
| C | any R or P records | 15U | 8 |

Every term in the residual column is nonnegative by (6). Thus all record cases have a uniform constant lower bound for cost-Delta F. The table also provides the stronger integer margins used for the long-prefix coefficient.

## 3. A finite inequality for every word ending in B

The first reverse step is B. Immediately afterward U,Q>=1, and those inequalities persist.

On a nonrecord A step, integrality gives g_V>=1. Therefore its residual is at least 30+8=38, and

    cost-Delta F >= 38-25/2 = 51/2.                      (10)

On a nonrecord B step, integrality gives g_U,g_Q>=1. Its residual is at least 20+32=52, so

    cost-Delta F >= 52-41/2 = 63/2.                      (11)

Every C step has U>=1 and satisfies

    cost-Delta F =15U-8 >=7.                             (12)

Record A steps have residual at least zero and q<=45/2, so replacing their bound in (10) loses at most 48 per record step. Record B steps have residual at least zero and q<=1/2, so replacing (11) loses at most 32 per record step. These bounds also cover the initial reverse B, which is a record.

There are at most V+S record A steps and at most U+Q record B steps, using the final envelope values and their zero initial values. Therefore, for every finite word ending in B, with final counts a,b,c, we have the exact inequality

    W >= F_end +51a/2+63b/2+7c
                   -48(V+S)-32(U+Q).                    (13)

No asymptotic or bounded-discrepancy premise is needed for (13).

For a retained prefix in the quantitative-rigidity setting, a,b,c=T+O(1), the final x,y are bounded, and all six envelopes are O(h). The two squares in (8) are nonnegative; all its remaining endpoint terms are O(h). Thus F_end>=-O(h), and (13) yields

    W >=64T-O(h).                                        (14)

Equation (7), L=3T+O(1), and the fixed bounded endpoint integers give (3). Actual complete-word prefix defects are at least their isolated values, so the lower bound is valid for the actual prefix contributions. Substitution of x0=0,y0=-1 proves (4).

The proof uses the correct combined margins (51/2,63/2,7). A proposed alternative using individual margins (51/2,75/2,1) for an earlier potential would fail at reachable states; no such individual bound is assumed here.

## 4. Exact balanced-head homogeneity and the sharp cone inequality

The residual column in Section 2 is nonnegative without the assumption that the first reverse letter is B. Since every q is at most 45/2, an arbitrary balanced word H of length L satisfies

    weighted defect(H) >= F_end(H) -(45/2)L.              (15)

We remove this linear correction exactly by block dilation. For an integer d>=1, replace each letter of H by d consecutive copies, obtaining H^[d]. Then for every arc

    delta_ij(H^[d]) = d^2 delta_ij(H).                    (16)

Here is the complete calculation. On an edge letter of weight epsilon in {-1,+1}, with old pre-letter walk H_prev, the d new edge values sum to

    d^2 H_prev + epsilon d(d+1)/2.

Subtracting d^2 times the old post-letter value gives epsilon d(1-d)/2. Summing this correction over all edge letters gives

    d(1-d)(N_j-N_i)/2 = 0,

because the word is balanced. On a third-party block the walk is constant, and its future maximum is exactly d times the old future maximum: within each dilated edge block the walk is monotone, so its extrema occur at scaled original endpoints. Its d equal contributions therefore sum to d^2 times the old contribution. This proves (16).

The same endpoint observation proves that every reverse envelope is multiplied by d. Since F_end is quadratic, F_end(H^[d])=d^2 F_end(H). Apply (15) to H^[d] and divide by d^2:

    weighted defect(H) >= F_end(H) -(45/2)L/d.

Letting the positive integer d tend to infinity proves the exact finite inequality (2).

For 1<=a<=N, the coupled head H=C^N B^a(AB)^(N-a)A^a has V=a, S=Q=N. Direct summation of its four directed defects gives

    weighted defect(H) = (5a-2N)^2+25(N-a).              (17)

In particular N=5k,a=2k gives weighted defect 75k=15N, which is o(N^2). This proves sharpness of the homogeneous zero bound and explains the square ratio 2:5 in the potential. The theorem covers all balanced heads, not just this equality-in-the-limit family.

## 5. Scope and downstream use

Inequality (3) is a new unrestricted prefix constraint for the original P3 budget problem. Combining it with universality bounds the same weighted sum of isolated-tail capacities from below. Tail inequalities, other endpoint cases, and optimization over tail parameters remain necessary before concluding a new budget constant or an exact limit. This manuscript does not assert such a constant by itself.

Nothing in this proof depends on a parametric extension of the dual weights: every coefficient here is rational and every inequality is explicit.

## Exact diagnostic

`../sims/sharp_p3_prefix_dual_agent47.py` uses only Python's standard library. It checks all twelve exact residual identities and quadratic corrections, the finite inequality (13), the exact translation (7), balanced-head inequality (2), dilation identity (16), and coupled-head formula (17). Its finite examples supplement the analytic proof rather than replace any unbounded argument.
