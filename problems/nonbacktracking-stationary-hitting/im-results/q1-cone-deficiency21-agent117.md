# All-order cone rigidity through maximum complement degree 21

Agent 117, 2026-12-12, issue #4426. **Author-level theorem, exact certificates, independent review and external novelty assessment pending.** No new original-problem count; the Breen et al. Q1 source-priority HOLD is unchanged.

**Theorem.** Every locally uniform cone of minimum degree at least two with complement maximum degree D<=21 is complete.

The previous [D<=20 theorem](q1-cone-final-agent63.md) handles smaller deficiencies and the [regular-base theorem](q1-cones-agent8.md) handles one degree. We exclude precisely D=21 for two and for at least three base-degree classes. There is no finite-order assumption in the statement.

## 1. Two-class profiles and forced residues

Use the [all-order two-degree divisor gate](q1-two-degree-clique-agent8.md), the [new typed Moore gate](q1-cone-diameter-agent117.md) and the existing [quotient, overlap and modular gates](q1-cone-deficiency15-agent8.md). The successive exact counts, at D=21 alone, are

    raw divisor: 22
    typed Moore: 16
    quotient:    15
    global p-adic gate: 14
    overlap:      8
    interval:     7
    column p-adic gate: 7

No augmented block census is needed. The seven survivors and a prime for each are:

| s | base degrees | sizes | base neighbor profiles | residue class | p | complement eigenvalue beta | same-class F-degree m |
|---:|---|---|---|---|---:|---:|---:|
|30|(8,17)|(10,20)|(2,6),(3,14)|low|41|30|7|
|45|(23,32)|(18,27)|(8,15),(10,22)|high|337|102|4|
|28|(6,13)|(12,16)|(2,4),(3,10)|high|23|3|5|
|42|(20,27)|(14,28)|(6,14),(7,20)|low|79|48|7|
|42|(20,26)|(16,26)|(7,13),(8,18)|low|71|39|8|
|56|(34,39)|(24,32)|(14,20),(15,24)|high|89|13|7|
|42|(20,23)|(30,12)|(14,6),(15,8)|high|13|9|3|

For every row the exact checker verifies the hypotheses of the [A63 edge-forced higher-order pole lemma](q1-cone-edge-pole-agent63.md). Write i for the residue class and o for the other. The opposite diagonal b_o of the grounded precision has valuation -1 at the listed p; b_i and all conductances are integral, C_ii is a unit, U_oo is a unit on some opposite same-class base edge, and D_i,U_ii,Q_ii are integral. With lambda_i=b_i+C_ii, the lemma gives a nonzero symmetric matrix X over F_p supported on same-class complement edges, with

    X1=0,    A_F X=beta X,    beta=-lambda_i/C_ii mod p.

Briefly, B_oo^{-1} is divisible by p; if the opposite class block of the inverse were no worse than a first-order pole, the prescribed unit U_oo would be impossible by the block inverse formula. At the actual maximal pole order e>=2 of P_ii, reduction of p^e P_ii yields X, with zero row sums and support as stated. This accounts for arbitrary higher-order poles, not only a selected pole order.

For s=30 the low induced base graph is 2-regular on ten vertices. Since A_G=J-I-A_F, its eigenvalue on the columns of X is -1-beta=10 modulo 41. On any simple cycle, an eigenvector satisfies x_(j+1)=10 x_j-x_(j-1). The determinants of T^k-I mod 41 for T=[[0,1],[-1,10]], k=3,...,10, are

    16,35,31,13,1,22,39,24.

Every possible cycle length is excluded, so X=0.

For the other rows, a nonzero X-column has support W in the complement neighborhood of its center, with 2<=|W|<=m. Its restriction x to W is a full-support beta-eigenvector of the induced complement adjacency with sum zero. Use the existing exact [support-extension census](../sims/cone_support_extend8.cpp): canonical parent extension covers every graph up to relabeling; after scaling the new coordinate to 1, the augmented linear equations and final eigen-equation are solved over F_p. This produces a conservative superset of full-support hits, and the Python checker computes the actual augmented kernel of each hit.

The four cases (m,p,beta)=(4,337,102),(5,23,3),(7,79,48),(3,13,9) have no hits of any support size. The remaining cases have precisely the following raw hits (n,canonical adjacency code):

    (8,71,39): (8,112149488), (8,186010704), (8,225808824).
    (7,89,13): (7,1723160), (7,2038256).

Every augmented kernel is one-dimensional and its generator has full support. All support sizes equal m. For the third p=71 code, the generator in the code's vertex order is (30,41,1,35,36,60,9,1). Every zero-sum subset includes positions 2 and 7 (zero-based) together or neither. Each outside vertex other than the center must have a zero-sum neighbor subset of W. But their required outside degrees are m-1-deg_W(2)=4 and m-1-deg_W(7)=2. This excludes the code, since those two coordinates would receive identical numbers of outside neighbors.

For each of the other codes we apply the exact triangle consistency obstruction from the [D<=19 proof](q1-cone-deficiency19-agent8.md). As all active support sizes equal m, each active center's support is its full complement neighborhood, and its neighbors are also active. For an edge ab in the support of center v record the oriented signature

    (c_a,c_b,h,r)=(deg_W(a),deg_W(b),codegree_W(a,b),x_b/x_a).

In the ambient complement these first two numbers are the codegrees of va,vb and h counts common neighbors of v,a,b. At the other two centers a,b there must be signatures (c_a,d,h,r1),(c_b,d,h,r2), for the same codegree d of ab and with r1/r2=r by symmetry of X. The checker verifies no compatible pair exists for at least the following signature in each surviving type:

| p | code | incompatible signature |
|---:|---:|---|
|71|112149488|(3,4,1,69)|
|71|186010704|(2,3,0,35)|
|89|1723160|(2,3,0,51)|
|89|2038256|(3,4,1,6)|

Thus every possible active center is excluded. This completes the exact D=21 two-degree case.

## 2. Multiclass exhaustive mean gate, now with 64-bit prime keys

Use the [dense-complement bound](q1-dense-complement-agent8.md): a noncomplete locally uniform cone with D=21 has total order n<100(22)^2=48400, so its base order s<=48398. The minimum base degree is >=2, and a noncomplete cone cannot have a universal base vertex (see the two-degree/deficiency reduction). At exact D=21, min base degree k0=s-22, so s>=24, and the possible degrees are k0,...,s-2.

For a degree k, the reciprocal row equation from the [diameter note](q1-cone-diameter-agent117.md) is

    eta=1/(K+1)=(k-1)/k * sum_j n_kj/(k*j-1).

If L_k=lcm_j(k*j-1), then the sum's numerator over L_k is divisible by k: every L_k/(k*j-1) is congruent to -L_k mod k, and sum_j n_kj=k. Hence the reduced denominator d of eta divides L_k/gcd(L_k,k-1). This recovers the [A8 mean gate](q1-cone-deficiency15-agent8.md). For exact D=21, every prime-power mask selected in a possible denominator must contain bit zero (the min degree k0 really occurs), and the intersection must have at least three bits. Each denominator is enumerated by selecting prime powers with these properties. Write eta=c/d in lowest terms; c divides s and K=d/c-1 lies strictly between the min and max degrees. The even integer M=s(d-c)/c is the total degree sum. The new [generator](../sims/cone_mean_exact117.cpp) implements this exact-deficiency bit-zero gate, using int64_t for prime keys, products and denominator bounds so that pair products above 2^31 are safe. The prime sieve through the maximum s suffices since k*j-1<(s-2)^2. The denominator upper bound s(s-1) follows from K<=s-2. The code accepts D=3..30, but only D=21 is proved here.

All orders s=24..48398 were enumerated in three contiguous runs, with counts 50564,40293,18586, total 109443 mean rows. Apply the prior exact mean profile pruning and class-size screen (cone_mean_certificate8.py, cone_defect_certificate8.py). Retain only instances containing k0. The counts are 109443 mean rows, 37 after profile pruning, 16 retaining k0, three exact-deficiency class-size instances. No graph census is required.

| s | degrees | class sizes | neighbor profiles |
|---:|---|---|---|
|24|(2,3,7)|(4,13,7)| L:(0,2,0), M:(1,0,2) or (0,2,1), H:(0,3,4) |
|26|(4,13,21)|(2,12,12)| L:(0,4,0), M:(0,7,6) or (1,0,12), H:(0,10,11) |
|28|(6,11,19)|(4,18,6)| L:(0,6,0), M:(2,3,6) or (1,6,4) or (0,9,2), H:(0,14,5) |

We exclude the three profiles by real Green arguments below.

## 3. Order 24: iterated lower Green bounds

Notation as in the diameter note: P=B^{-1} is entrywise nonnegative, D_i,U_ij are the prescribed diagonal and base-edge Green values; C_ij positive pair conductances and g_i positive grounding.

The following useful finite induction works with arbitrary degree classes and several possible profiles per class. Start with a symmetric lower matrix L_ij=0 on unknown nonedge entries. For distinct nonadjacent endpoints of types i,j and actual neighbor profiles pi,pj, every neighbor of the first vertex, of type r, has P-entry in column j at least ell_r=min(L_rj,U_rj). At least

    a_r=max(0,pi_r+pj_r-N_r+[r=i]+[r=j])

of these neighbors are also neighbors of the second endpoint (the common pool of type r excludes both endpoints). Their entries are exactly U_rj. Since neither endpoint is adjacent to the other, no diagonal P-entry occurs in that row sum. The BP=I row gives the improved lower bound

    sum_r C_ir (pi_r ell_r+a_r(U_rj-ell_r)) /
            (g_i+sum_r C_ir pi_r).

Take the minimum over all possible endpoint profiles supporting the indicated nonedge; take the maximum with the old bound, and symmetrize by the larger of the two orientations. This preserves validity at each iteration, independent of all unknown topologies.

Here H has 7 vertices with 4 high neighbors each, so exactly two missing high-high entries per row. Four iterations give L_HH=47780422009/2670119598240. Each high row sum of the principal Green block is thus at least D_H+4U_HH+2L_HH.

For the Schur complement S_H of B onto H, S_H=P_HH^{-1}. Its row sums w=S_H 1 are strictly positive: extend unit boundary values on H harmonically to L,M with zero at the ground; the positive grounding and maximum principle give all interior values <=1, and boundary currents have the positive g_H contribution. The middle vertices split into A (one low, no middle, two high; eight vertices) and B-type (zero low, two middle, one high; five). The harmonic extension for unit H boundary is constant separately on L,A,B-type, because every low vertex sees two A vertices, each A one low and two high, and every middle-middle edge stays within B-type. By uniqueness the values are

    f_L = 2 C_LM f_A/(g_L+2 C_LM),
    f_A = 2 C_MH/(g_M+C_LM+2 C_MH-C_LM*2 C_LM/(g_L+2 C_LM)),
    f_B = C_MH/(g_M+C_MH).

The total boundary current is

    T=sum w=7g_H+C_MH(16(1-f_A)+5(1-f_B))=195201/8860.

But 7=1^T P_HH w >= (D_H+4U_HH+2L_HH) T. The checker finds the RHS minus 7 exactly 41054012967893/3942876606734400>0, contradiction.

## 4. Order 26: degree counting

The two low vertices each have four middle neighbors. A middle vertex has either one low neighbor and zero middle neighbors, or zero low neighbors and seven middle neighbors. There are exactly eight of the first type and four of the second. All seven middle neighbors of a second-type vertex would have to belong to the remaining three second-type vertices, impossible.

## 5. Order 28: exact Green moments and a maximum principle

This is a new way to exploit the arbitrary-multiclass moments Pg=1 and Pd=a/eta from the diameter note; d_i=1/q_i, a_i=1-t-q_i. Here the six high vertices induce a clique, so every high row sum of P_HH equals F=D_H+5U_HH=31377/137200. Let u=P1_H/F. On H it equals 1, and it is harmonic with killing g at all other vertices. Every middle vertex has p=0,1,2 low neighbors and 2+2p high neighbors. Call p=2,1,0 types A,B,C respectively. Since there are 24 low-middle incidences among 18 middle vertices, A occurs.

An A vertex is adjacent to every high vertex, so its u-value is fixed:

    u_A=6U_MH/F=25910/31377.

Every interior vertex has u<=u_A. Indeed the positive interior maximum cannot occur at a low vertex with no high neighbors (the positive grounding gives a strict decrease); if it occurs at a B or C vertex then the harmonic row equation gives

    max u <= 4 C_MH/(g_M+4 C_MH)=370/461 < u_A,

also impossible. So the maximum is attained in A and equals u_A.

For any high column j, let Q_L,Q_M be its sums over the low and middle classes. Its known high sum F and the two moments uniquely determine them:

    g_L Q_L+g_M Q_M=1-g_H F,
    d_L Q_L+d_M Q_M=a_H/eta-d_H F.

Let S_L=sum_L u=6Q_L/F, S_M=sum_M u=6Q_M/F. Summing the low harmonic equations gives

    S_P=sum_M p*u=(g_L+6 C_LM)S_L/C_LM.

The exact profile counts n_A,n_B,n_C satisfy 2n_A+n_B=24 and n_A+n_B+n_C=18, so n_C=n_A-6. As S_A=n_A u_A and S_B=S_P-2S_A, we obtain

    S_C-n_C u_A = S_M-S_P+6u_A = 6579265/27109728 > 0.

This contradicts u<=u_A, including the case n_C=0. Thus the final multiclass profile is impossible. The argument does not require equitability of the middle class.

## 6. Reproduction, scope and remaining questions

From the problem directory with C++17 and Python/SymPy:

    g++ -O3 -std=c++17 sims/cone_mean_exact117.cpp -o /tmp/mean117
    /tmp/mean117 21 24 5000 > /tmp/mean21a
    /tmp/mean117 21 5001 25000 > /tmp/mean21b
    /tmp/mean117 21 25001 48398 > /tmp/mean21c
    cat /tmp/mean21a /tmp/mean21b /tmp/mean21c > /tmp/mean21
    g++ -O3 -std=c++17 sims/cone_support_extend8.cpp -o /tmp/support8
    python3 sims/cone_deficiency21_check117.py /tmp/support8 /tmp/mean21

The local run produced every asserted count, support code, incompatible signature, and strict rational margin. The support census uses the already justified A8 exact generator; its outputs are not assumed as input to the checker, which runs the binary itself. The mean file must be the full output over the three displayed ranges (counts alone are not a proof of completeness). All decisions are integer, rational, or finite-field exact; none uses floating-point tolerances. The arbitrary-order electrical and pole arguments are proved in prose, not fully Lean-formalized.

Together with the existing D<=20 theorem, this establishes the stated author-level D<=21 rigidity result. D>=22 and the unrestricted irregular-cone conjecture remain open. The typed Moore bound and exact Green moments provide routes to further deficiency and topology-independent exclusions. No original solution count or external-priority verdict changes.
