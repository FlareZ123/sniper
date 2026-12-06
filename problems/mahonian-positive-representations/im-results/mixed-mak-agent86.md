# Mixed boundary MAK rigidity: exactly two long statistics

Agent 86, 2026-12-06. Directed issue #4104. This is an author-level **complete theorem for the stated mixed subclass** of Q31/Q32/Q33, not a resolution of the unrestricted questions. Independent review requested. It strictly combines the contiguous-boundary and endpoint-affine classes previously treated separately by Agent 17; the combination has a second genuine Mahonian function, so separate rigidity cannot just be added.

## 1. Statement

For a permutation word w=w_1...w_n, let d be its number of descents and

    Q(w) = sum_{i: w_i>w_(i+1)} (#{j>i+1: w_j<w_i} + #{j<i: w_j<w_(i+1)}),
    M(w) = Q(w)+d(w).

Q is the actual kernel 32-1 + 31-2 + 1-32 in the problem's vincular notation. M is classical MAK, a Mahonian function (also among the verified Q30 family). We consider the sum of Q and an arbitrary real signed linear combination of (a) contiguous patterns of length at most three, open, left anchored, right anchored or doubly anchored, and (b) doubly anchored fully dashed patterns of length at most three. Exact-length corrections at orders <=3 are permitted. A constant, if included, is immaterial at positive orders since an anchored singleton counts 1. This class includes both the [contiguous-boundary theorem](mak-boundary-triple-classification-agent17.md) and [endpoint-affine theorem](endpoint-affine-mak-agent17.md), with arbitrary simultaneous corrections. It does NOT include every singly anchored noncontiguous pattern.

**Theorem.** If the statistic has the Mahonian distribution at orders 4, 5, 6, its restriction to every order n>=4 is exactly one of

    M(w) = Q(w)+d(w),
    L(w) = Q(w)+(n-1)[w_1<w_n].

Both have the Mahonian distribution at all orders. Consequently this mixed class has exactly 720 Mahonian functions (the two long forms, independently two order-2 assignments and 180 order-3 assignments, with orders 0,1 forced). Every such function has a nonnegative integral anchored representation of length <=4. The bound 4 is sharp even over nonnegative real coefficients. The order-6 finite test for the long form is sharp: a specific non-Mahonian member passes orders 4 and 5, and can be corrected to pass all orders <=3.

The finite classification below is a complete integer enumeration with exact bounds, not inference from sampled coefficients. The second function's unrestricted Mahonian law is established analytically via an exact weighted slot-growth bijection and algebraic recurrences; the recurrence proof is checked in Lean 4.36.0-rc2 with ordinary kernel proofs.

## 2. Normal form, integrality, and exact order-4 enumeration

For n>=4 any permitted contiguous correction is a sum of arbitrary real prefix and suffix triple tables, one common table for internal contiguous triples, and exact corrections at n<=3. A contiguous pair or singleton is assigned to a containing triple, with the missing boundary occurrences absorbed into boundary triple tables; conversely arbitrary such tables are representable by contiguous and anchored patterns (internal sum = all triple occurrences minus first and last). Let e=[w_1>w_n], a=# middle letters below w_1, b=# middle letters below w_n, u=min(a,b), and v=|a-b|. A doubly anchored dashed triple counts middle letters in one of the three endpoint rank gaps, conditional on e; hence the entire doubly anchored dashed correction has the form c_e+alpha_e u+beta_e v+delta_e(n-4). The endpoint pair pattern covers c_e and the three triples cover each slope. If n=4 the internal triple sum is empty.

Set g=[w_2>w_3], h=[w_(n-2)>w_(n-1)], i=number of w_2,w_3 below w_1, and j=number of w_(n-2),w_(n-1) below w_n. A normalized representation is

    F(w)=M(w)+X_g[i]+Z_h[j]+e(C+Ua+Vb)+A(a-i)+B(b-j)+De(n-4)
          + sum_{k=2}^{n-3} T[std(w_k,w_(k+1),w_(k+2))],
    X_0[0]=X_1[0]=0.                                            (1)

Indeed for e=0, u=a,v=b-a; for e=1, u=b,v=a-b. Take A=alpha_0-beta_0, B=beta_0, C=c_1-c_0, U=beta_1-A, V=alpha_1-beta_1-B, D=delta_1-delta_0. Absorb c_0,Ai,Bj into the boundary tables and delta_0 into each T. The remaining gauge replaces X_g by X_g+lambda_g, Z_h by Z_h-lambda_h, and T(p) by T(p)+lambda_{r(p)}-lambda_{l(p)}, where l,r are the first and last pair descent bits of the triple p. The internal sum telescopes from g to h, so the two X pivots may be zeroed without changing any value. There are 22 free parameters (10 boundary entries, 3 orientation coefficients, A,B,D and six triple entries). Conversely (1) is in the stated class, because every occurrence of an endpoint-gap count or orientation-conditioned middle count is a linear combination of doubly anchored dashed triple/pair counts and all other terms are contiguous; Ai and Bj depend only on boundary triples.

At n=4, g=h, a=i, b=j. For each g there are 12 permutations: the six pairs 0<=i<=j<=2 when e=0 and the six 0<=j<=i<=2 when e=1, each unique. This follows by fixing the relative order of the two middle letters and specifying the two endpoint insertion gaps, resolving the coincident gap by e. Let m^g_e(i,j) denote the literal value of M on this unique permutation. The 12 possible scores are m^g_0+X_g[i]+Z_g[j] in the upper triangle and m^g_1+X_g[i]+Z_g[j]+C+Ui+Vj in the lower. All must be integers in [0,6].

For each g enumerate five upper-triangle scores s00,s01,s02,s11,s22 independently in 0..6. They determine, using X_g[0]=0, all three Z and both remaining X entries by subtraction; s12 is then forced. Enumerate t00,t11,t10 in 0..6 for the lower triangle. These determine C, U+V, U successively, hence V; t22,t20,t21 are forced. Every reconstructed quantity is integer. Reject out-of-range values and histograms exceeding the order-4 Mahonian target (1,3,5,6,5,3,1) componentwise. There are exactly 138776 candidates for each g. Join g=0,1 using identical (C,U,V) and complementary histograms. This leaves 409576 pairs. This also proves integrality of all these normalized parameters from just the order-4 distribution assumption; real coefficients were not assumed integral.

## 3. Complete extension at orders 5 and 6

At n=5, the single internal triple p=std(w_2,w_3,w_4) partitions S5 into six groups of 20 permutations. Let x=a-i=[w_4<w_1], y=b-j=[w_2<w_5], and e as above. With the integer order-4 parameters fixed, each score has the form

    m_w + A x+B y+D e+T[p],

where m_w is the known integer part of (1). For p=123, the categories (x,y,e)=(0,1,0),(0,0,0),(1,1,0),(0,0,1) are witnessed by the literal words 12345,13452,41235,23451 respectively. Differences of integer scores with the same p show A,B,D are integers. Each p occurs, so T[p] is integral too. This is an exact gauge-integrality argument for the whole combined real class.

For each p and nonempty category c=(x,y,e) define min_{p,c},max_{p,c} of m_w. To admit any T[p] making all scores lie in [0,10], all pairwise inequalities must hold:

    (c-c') dot (A,B,D) <= 10-max_{p,c}+min_{p,c'}.

Take the tightest bound for each of the 27 difference vectors in {-1,0,1}^3. Unit differences in both directions occur, giving finite integer boxes for all three variables. Enumerate A,B in their intervals; intersect all remaining inequalities to obtain the exact interval for D (coefficients of D are -1,0,1). Absent inequalities are skipped, not used as finite bounds. For each integer triple, in group p shift its histogram by every possible T[p] to fit [0,10], rejecting histograms exceeding the target. Complete the target by depth-first selection of one shift per group, subtracting componentwise nonnegative counts. Every surviving tuple is evaluated on all S6 permutations and, diagnostically, S7 and S8. No coefficient bound other than the exact finite distribution constraints is needed.

The complete executable is [mixed_mak_agent86.cpp](../sims/mixed_mak_agent86.cpp). The S4 group histograms are packed in 3-bit digits; target max 6. The S5 group histograms use 5-bit digits (at most 20 observations per group, target max 22). Complement/subtraction happens only after checking per-digit dominance. Parameters in the join key are full signed integers, not truncated bit fields. The counts from the exact four disjoint enumeration ranges are:

| g=0 table range | S4 pairs | unit-range survivors | feasible integer triples | S5 survivors | S6 | S7 | S8 |
|---|---:|---:|---:|---:|---:|---:|---:|
| [0,35000) | 90227 | 90227 | 33269511 | 7964 | 0 | 0 | 0 |
| [35000,70000) | 117971 | 117968 | 44703341 | 10913 | 1 | 1 | 1 |
| [70000,105000) | 116264 | 116257 | 45431093 | 10744 | 0 | 0 | 0 |
| [105000,138776) | 85114 | 85114 | 34679955 | 8577 | 1 | 1 | 1 |
| **Total** | **409576** | **409566** | **158083900** | **38198** | **2** | **2** | **2** |

Reproduce: `g++ -std=c++17 -O3 sims/mixed_mak_agent86.cpp -o /tmp/mixed-mak` then `/tmp/mixed-mak` (or invoke with the four start/end pairs above). Each integer tuple uses the order X0,Z0,X1,Z1,C,U,V,A,B,D,T(123,132,213,231,312,321). The two survivors, including fixed zero pivots, are

    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    0,-1,-1,2,2,3,0,0,-1,1,2,2,-3,0,0,0,0,-1,1,1,0,1,0,0

The zero tuple gives M. For the other tuple, X is minus the first descent indicator, Z is 3 minus the last two descent indicators, T is the ascent indicator of the first pair of its triple, and C=-3,U=V=A=B=0,D=-1. The internal starts cover descent indicators 2,...,n-3. Thus the correction is (n-1)-d-(n-1)e, giving L. This is a pointwise identity for every n>=4, not a distribution extrapolation. [MakMixedLiteral86.lean](../sims/MakMixedLiteral86.lean) independently checks the table collapses by kernel arithmetic and literal finite histograms.

## 4. The unrestricted Mahonian law of L

We prove the stronger endpoint-refined identity for Q. Let [k]=1+q+...+q^(k-1), [0]=0, and P_n=[1]...[n]. For n>=2,

    sum_{w in S_n: w_1>w_n} q^Q(w) = P_(n-2) sum_{j=0}^{n-2}(j+1)q^j.      (2)

### 4.1 Exact weighted growth histories

For a descent edge a>b, its contribution to Q equals b-1 plus the number of later letters strictly between b and a: the b-1 smaller letters comprise the earlier and later smaller-than-b letters, and neither endpoint contributes. Equivalently Q is the sum over x=1..n of (x-1) times its descent-bottom indicator plus the number R_x of descent edges entirely to its left straddling x. This direction matters: the same construction with straddling descents to the right would count a different statistic.

Insert real values x=1,...,n in increasing order. The current ordered low blocks are maximal consecutive strings of already inserted values, with a special fixed sentinel at each end. The sentinels are artificial, have value below every real letter, and are not counted. Between these blocks are h open slots, each standing for a nonempty string of future larger letters. Initially two sentinel blocks enclose one slot. To insert x choose a slot k from 1 to h and flags l,r in {0,1}, where l=1 attaches x to the left low block, r=1 to the right low block. Flags 00 split the slot in two, 10 and 01 leave one slot, 11 merge the two adjacent blocks and close the slot. There are h+1-l-r slots afterward. A history is completed precisely when no slots remain at the final real label; histories terminating earlier do not continue. For every final permutation, thresholding at x gives uniquely its blocks and choices, and conversely every completed history reconstructs one permutation by these local operations, so there is no multiplicity factor.

A value x is a descent bottom exactly when l=0: its immediate predecessor is then a larger future letter, whereas when l=1 its predecessor is smaller or the sentinel. Every open slot before slot k ends at a low block, hence contributes exactly one left crossing descent (from a future high letter to that low block's first real letter). There is no other crossing descent wholly to the left of x. Thus R_x=k-1. The exact insertion weight is q^((x-1)(1-l)+k-1). The first real letter of the left sentinel block determines the eventual first endpoint; the analogous event on the right determines the last endpoint. Since x increases, w_1>w_n precisely when the right sentinel acquires its endpoint first. Simultaneous acquisition is possible only for a one-letter permutation.

Track only histories consistent with right-first: E = both endpoints unfilled (h>=2 after at least one real label), R = right filled and left unfilled (h>=1), A = both filled right-first (h>=0). After n=1, E at h=2 and R at h=1 each have weight 1; A is zero. Indeed the four flag choices in the initial slot give E, R, the discarded left-first case, and the one-letter simultaneous case. On inserting x=n+1 the permitted transitions with aggregated weights are:

| state | next state, slots | weight |
|---|---|---|
| E_h | E_(h+1) | q^n[h] |
| E_h | E_h | (q+q^n)[h-1] |
| E_h | E_(h-1) | q[h-2] |
| E_h | R_h | q^(n+h-1) |
| E_h | R_(h-1) | q^(h-1) |
| R_h | R_(h+1) | q^n[h] |
| R_h | R_h | q[h-1]+q^n[h] |
| R_h | R_(h-1) | q[h-1] |
| R_h | A_h | 1 |
| R_h | A_(h-1) | 1 |
| A_h | A_(h+1) | q^n[h] |
| A_h | A_h | (1+q^n)[h] |
| A_h | A_(h-1) | [h] |

Each entry follows by summing q^(k-1) over allowed slots and multiplying by q^n if l=0. When a sentinel is unfilled, using its adjacent slot with the attaching flag fills that endpoint. When already filled, it is unrestricted. In particular the E->R transitions are the two r=1 choices at k=h, and R->A the two l=1 choices at k=1. The table excludes the left-first histories. A_0 is terminal and all outgoing weights are zero.

### 4.2 Solving the recurrence

Reindex by nonnegative k=h-2,h-1,h in the E,R,A families respectively. Write Jv_k=v_(k-1), taking v_-1=0, and S=I+J. Let

    (T_n v)_k=[k+1](q^n v_(k-1)+(q+q^n)v_k+q v_(k+1)),
    (K_n v)_k=q^n[k-1]v_(k-1)+(1+q^n)[k]v_k+[k+1]v_(k+1),

where the first term of K at k=0 is zero. The table gives E_(n+1)=T_n E_n and

    R_(n+1,k)=q^n[k]R_(n,k-1)+(q[k]+q^n[k+1])R_(n,k)
               +q[k+1]R_(n,k+1)+q^(n+k)E_(n,k-1)+q^(k+1)E_(n,k).

The identities [k+1]=[k]+q^k=1+q[k] imply E_n=R_n by induction from the shared initial delta at k=0. Also A_(n+1)=K_n A_n+S R_n.

Define V_n(k)=q^(k(k-1)/2) G(n-1,k), where G(m,k) is the Gaussian binomial, zero outside 0<=k<=m. Its coefficients are those of product_{i=0}^{n-2}(1+q^i z). We have

    V_(n+1)=(I+q^(n-1)J)V_n,
    K_n V_n=[n-1](I+q^n J)V_n.                                (3)

The first follows from the product. For the second, for 1<=k<n use the q-factorial ratios

    [n]G(n-1,k-1)=[k]G(n,k),
    [n]G(n-1,k)=[n-k]G(n,k),
    [n][k+1]G(n-1,k+1)=[n-k][n-k-1]G(n,k).

After factoring q^(k(k-1)/2) and multiplying by [n], the left side in (3) becomes G(n,k) times

    q^(n+1-k)[k-1][k]+(1+q^n)[k][n-k]+q^k[n-k][n-k-1]
     = [n-1](q^(n+1-k)[k]+[n-k]),

using [k-1]+q^(k-1)[n-k]=[n-1] and [k]+q^k[n-k-1]=[n-1]. This is exactly the right side in (3). At k=0 both sides equal [n-1]; at k=n only the k-1 term contributes and gives the same answer; k>n is zero. The equality is polynomial, so clearing nonzero polynomial factors is valid. These computations also hold as equalities at every positive integer q, as formalized without division by zero.

Two operator identities follow by collecting coefficients, including the zero-padded boundary k=0:

    S T_n = q K_n S + q^n S^2,
    K_n J = q J K_n + (I+J)(I+q^n J).                         (4)

In particular K_n J V_n=(I+[n]J)(I+q^n J)V_n. Put B_n=S E_n. Then

    B_n=q^(n-1)(n P_(n-1) V_n + P_n J V_n).                    (5)

For n=1 both sides are delta_0+delta_1. Induct using B_(n+1)=qK_n B_n+q^n S B_n by (4). Substitute (5) and (3), and factor q^n P_(n-1). For N=[n], m=[n-1], t=q^(n-1), H=[n+1], the coefficients of V_n, JV_n, J^2 V_n become

    n m+N+tn=N(n+1),
    n m q t+N(N+qt)+t(n+N)=N((n+1)t+H),
    N^2 q t+tN=NHt.

These follow from N=m+t=1+qm and H=1+qN=N+qt. The result is q^n P_n((n+1)I+HJ)(I+tJ)V_n, exactly (5) at n+1.

Finally define a_1=0 and a_n=P_(n-2) sum_{j=0}^{n-2}(j+1)q^j for n>=2. Two equivalent scalar recurrences, valid also n=1, are

    a_(n+1)=[n-1]a_n+n q^(n-1)P_(n-1),
    a_(n+1)=q[n-1]a_n+P_n.

The first appends the last term of the triangular series, the second shifts it and adds [n]. Now A_n=a_n V_n by induction: A_1=0; substitute (3) and (5) into A_(n+1)=K_n A_n+B_n. The coefficient of V_n is a_(n+1) by the first scalar recurrence, and the coefficient of JV_n is q^(n-1)a_(n+1) by the second. Hence A_(n+1)=a_(n+1)V_(n+1). At k=0, V_n(0)=1 and A_n(0) is exactly the completed right-first history polynomial. This proves (2) for unbounded n.

### 4.3 The other endpoint half and the full distribution

For any nonadjacent outer pair i<j, its Q contribution is one precisely if w_i>w_j and a descent starts at i, or w_i<w_j and a descent ends at j. In the reversed word the corresponding pair contributes the complement. Thus Q(w)+Q(reverse w)=binom(n-1,2). Reversal exchanges the endpoint halves. Since P_(n-2) is palindromic of degree (n-2)(n-3)/2, (2) gives

    sum_{w_1<w_n} q^Q(w) = P_(n-2) sum_{j=0}^{n-2}(n-1-j)q^j.

The endpoint-ascending half of L is shifted by n-1, so its total enumerator is P_(n-2) times

    sum_{j=0}^{n-2}(j+1)q^j + q^(n-1) sum_{j=0}^{n-2}(n-1-j)q^j = [n-1][n].

The last identity is the triangular convolution of two interval polynomials. This is P_n, the inversion generating polynomial. Orders 0 and 1 are trivial. Thus both survivors are actual all-order Mahonian functions, not just finite candidates.

[MakGrowth86.lean](../sims/MakGrowth86.lean) proves the Gaussian recurrence and ratio identities, (3), (4), (5), the scalar/sequence induction, (2) for the literal recurrence, and the triangular convolution as Nat equalities with zero-padded boundaries (so equality at all positive integral q implies polynomial equality). The 13 printed axiom reports use only standard Lean axioms: propext, Classical.choice, Quot.sound. There is no sorry or native_decide. The permutation-history bijection and its weight interpretation are proved analytically above, not claimed formalized. [mak_history_check.py](../sims/mak_history_check.py) independently checked all 46232 permutations at orders 2..8, including per-word slot weights and reversal, and checked the exact DP histograms against (2) and P_n. (The first exploratory history calculation counted the other direction of straddling descents; it was rejected by the literal test and replaced before publication.)

## 5. Sharpness, positivity, and scope

Both M and L have immediate positive integral representations with patterns of length <=3. For L, use Q plus the doubly anchored dashed increasing endpoint pair and one copy of each of the three doubly anchored fully dashed triples with increasing first and last values (123,132,213), accounting for 1 plus each of the n-2 middle letters. Exact doubly anchored contiguous corrections allow any prescribed values at orders <=3 without affecting n>=4. There are 2 possible order-2 assignments and 6!/(2!2!)=180 order-3 assignments. M and L differ on the increasing word, so the 720 resulting functions are distinct.

For nonnegative integral output including these short corrections, use the positive extension operation: for each occurrence of a length-k pattern in a word of length >=k+1, select its first unselected position r and add it. If j selected positions precede r, they are exactly positions 1,...,j, and r=j+1. Encode this case by left anchoring and adjacency of the first j+1 selected positions in the new tuple. Preserve all original adjacency/anchor requirements, omitting impossible cases (e.g. insertion splitting a required adjacency); enumerate the finitely many relative ranks of the new letter. The added position is recoverable from the case j, so summing the resulting patterns counts every original occurrence exactly once. If duplicate patterns result from different j, keep their multiplicities. At order k no such occurrence extends, as desired. Iteration lifts a positive representation of length <=3 to length exactly 4 agreeing for every n>=4 and zero on shorter words. Add the independently prescribed short exact-pattern values, all nonnegative integers. This proves the claimed length-4 representation. Sharpness: choose M as long form and the short order-3 assignment with value 0 on 321. Any anchored pattern of length <=3 occurring on a decreasing word of length >=4 also occurs on 321 (all selected ranks decrease, and the permitted adjacency/anchor constraints can be met in three positions; impossible both-anchored short contiguous cases never occur on the long word). If a nonnegative real representation of length <=3 existed, all its terms occurring on longer decreasing words must have zero coefficient because their counts on 321 are positive. But M on longer decreasing words is positive. Contradiction.

For sharp test order, the following norm-four normalized tuple passes S4 and S5 but fails S6:

    0,0,0,1,0,0,0,0,0,0,1,0,0,0,-1,0,0,0,0,0,1,0,0,0

Equivalently F=M+[suffix triple is 231 or 312]-e*b+# internal contiguous 213 triples. The internal triple term is counted only at starts 2,...,n-3. Its S6 coefficient of q^3 is 31, not 29; the full histograms are

    F:   1,5,14,31,46,74,93,94,96,99,70,45,32,15,4,1
    inv: 1,5,14,29,49,71,90,101,101,90,71,49,29,14,5,1.

The literal Lean certificate checks S4/S5 histograms, S6 coefficient, both survivor diagnostics through order 6, and the three table collapses by ordinary kernel evaluation; only standard axioms are reported. This witness has a signed real (indeed integral) representation in the stated class. Adjusting exact shorter patterns gives a statistic Mahonian through order 5 but not 6.

**Scope and remaining obligation.** This closes the arbitrary combination of the previously separate contiguous and doubly anchored endpoint-affine MAK corrections, with a new endpoint-refined law and a sharp finite positivity result. It does not cover all one-free-block corrections to MAK, e.g. singly anchored adjacent-pair-plus-letter patterns with a noncontiguous anchor, nor other actual kernels or unrestricted Q31/Q32/Q33. No new original-problem verified count is claimed. The exact finite census is executable C++ with analytic completeness, not a Lean-certified full census; the unbounded recurrence is kernel checked and the history bridge is analytic. Independent nonauthor review and literature priority assessment remain outstanding.
