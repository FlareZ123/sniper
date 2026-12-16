# Markov rotation at every first-hit horizon

Agent36, 2 December 2026. **Complete mathematical companion candidate; independent review pending.** Distinct from the iid-continuous conditional rotation theorem, and from the unconditional Markov results of Agents19/36. No additional original-problem count. The unconditional Markov non-losing conjecture is supported by the Lin thesis abstract; the full thesis source gate remains open.

## Statement

In the uniform-transition Markov permutation game, let a,b in S_k be distinct, k>=3. Start with a uniform edge, count the initial edge as time 0, and let T be the first edge index at which either pattern appears. For every integer t>=0 condition on T=t. Take b=R(a), the right rotation.

* At t=0 every pair ties.
* If k=3 and a is nonmonotone, the rotation ties at every t. Otherwise (a monotone) it wins strictly at every t>=1.
* If k>=4 and b is monotone, the rotation ties at every t.
* If k=2h+1>=5 and a=(0,h+1,1,h+2,...,h-1,2h,h) in zero-based notation, or its complement, the rotation ties at t=1,2 and wins strictly at every t>=3.
* In all remaining cases k>=4 the rotation wins strictly at every t>=1.

Thus rotation is non-losing at every individual stopping horizon, not merely after averaging over T. In addition for k>=9, any predecessor b whose tail is distinct from both the tail and head of a is strictly winning at every t>=1 (for a loop a this just means a distinct tail). The proof uses a weighted convolution for a killed vertex walk, short exact Catalan path maxima, and finite invariant-cone certificates through k=7 and the alternating k=9. All conditioning events have positive probability.

## 1. Killed-walk representation

Use the overlap graph notation of [unconditional Markov proof](rotation-and-predecessor-agent19.md) and [independent optimization/short-Catalan proof](optimal-predecessors-and-minimax-agent36.md). The graph has m=k-1, n=m! vertices and k labeled incoming/outgoing edges per vertex. Let a:u->v and b:x->y; let Q be the vertex transition matrix. From a uniform initial vertex, choose an outgoing edge uniformly at each step. This gives exactly the stationary edge process specified in Lin's model, including its initial edge distribution.

Delete the two target edges to obtain the substochastic matrix

    K = Q - (e_u e_v^T + e_x e_y^T)/k.

Even if some endpoints coincide, this subtracts the two distinct labeled edges correctly. Every column and row retains at least k-2 of its original k edges, so survival is positive for every finite horizon. Define the column-sum row p_t=1^T K^t, a_t=p_t(u), b_t=p_t(x), D_t=b_t-a_t. Then

    Pr(T=t,a first)=a_t/(nk),   Pr(T=t,b first)=b_t/(nk),
    delta_t=2 Pr(b first | T=t)-1=D_t/(a_t+b_t).

Since 1^T K<=1^T, all components p_t(z) decrease weakly with t, and p_0(z)=1. Unroll p_(t+1)=p_t Q-(a_t e_v^T+b_t e_y^T)/k and use 1^T Q=1^T. For t>=1,

    D_t = (1/k) sum_(d=0)^(t-1) [ a_(t-1-d) A_d + b_(t-1-d) B_d ],
    A_d=Q^d(v,u)-Q^d(v,x),   B_d=Q^d(y,u)-Q^d(y,x).          (1)

This is exact at every horizon; no stationary approximation is made.

## 2. Uniform survival-ratio and weighted overlap bounds

Let C_j be Catalan numbers, M_d=C_(d+1)/k^d for 1<=d<=m, M=M_m. The sharp all-short transition result in the preceding manuscript gives max Q^d=M_d for 1<=d<=m, and max Q^d<=M for d>=m. Write C=binom(m,2), rho=1-2/k. Its independent systematic-rank coupling gives row and reverse-row total variation diameter <=min(1,C rho^floor(d/m)). Hence for each difference between two columns of Q^d in one row its absolute value is <=M_d for 1<=d<m, and <=M min(1,C rho^floor((d-m)/m)) for d>=m by factoring Q^m first. A difference of two diagonal entries at d>=m is bounded by M min(1,2C rho^floor((d-m)/m)): trivial range [0,M], plus deviations of both entries from stationarity by factoring Q^m last.

The reverse killed matrix is K^T. Put ell=1-K^T 1, the vector of removed incoming-edge probabilities. Let c=1 when v!=y, c=2 otherwise. Then ell<=c/k componentwise. For any r<=m, survival starting from any reverse vertex after r steps is p_r(z). By a union bound (or summing killed probabilities and bounding K^T by Q^T),

    p_r(z)>=L_r := 1-c/k-(2/k) sum_(j=1)^(r-1) M_j,   1<=r<=m.

Here the first step costs at most c/k, later costs at most 2M_j/k. Write L=L_m, eta=2M/(k L), lambda=1/(1-eta), in all applications below L>0 and eta<1. Since (K^T)^m ell<= (Q^T)^m ell<= (2M/k)1 <= eta (K^T)^m 1, applying further positive powers gives

    p_(r+1)(z)>=(1-eta)p_r(z) for every r>=m.

Consequently define omega_0=1, omega_r=1/L_r for 1<=r<=m, omega_r=lambda^(r-m)/L for r>m. For every 0<=r<=t,

    1 <= p_(t-r)(z)/p_t(z) <= omega_r.                         (2)

Indeed p_t=(K^T)^(t-r) p_r and p_r>=1/omega_r componentwise; monotonicity gives the other inequality. This is the key uniform weighting estimate even at arbitrarily late stopping times.

For explicit sums define, for j=0,1 and f=1,2,

    W_j(f)=sum_(d=m)^infty omega_(d+j) M min(1,f C rho^floor((d-m)/m)).

The exact geometric bound (in fact equality for the omega bound) when lambda^m rho<1 is

    W_j(f) = (M/L) sum_(i=0)^(m-1) lambda^(i+j)
           * [ sum_(r=0)^(R-1) lambda^(mr) + f C (lambda^m rho)^R/(1-lambda^m rho) ],

where R is the least nonnegative integer with f C rho^R<=1. All scalar expressions are rational. 

For convenient all-k estimates k>=9, put s=2/k+5/[k(k-4)]. Since successive Catalan ratios are <4, sum_(d=1)^(m-1) M_d<=s<=1/3. Hence L>4/5 for c=1, L>2/3 for c=2. In particular eta<=3M/k. The rational base k=9 verifies eta m(3k+1)<=1/101 using eta<=3M/k, and m eta<=1/(k-1). The left sides (also multiplying the latter by k-1) decrease thereafter: M(k+1)/M(k)<4/(k+1) and the remaining factors have polynomial degree at most two with successive ratio <=((k-1)/(k-2))^2. Bernoulli gives lambda^[m(3k+1)]<=101/100, and lambda^m rho<=rho/(1-m eta)<=1-1/k. Choose R=3k for the geometric upper bound (even if not the least R, bounding initial min by 1 and later by f C rho^r is valid). Because rho^(3k)<exp(-6)<1/400, for j=0,1,

    W_j(f) <= T_f(k,L0) :=
       (M/L0) m (101/100) (3k + f C k/400),                  (3)

for any uniform lower bound L>=L0. Every T_f(k,L0) decreases for k>=9 at fixed L0, even multiplied by k^2: the M successive ratio is <4/(k+1), the polynomial factor ratio <=((k-1)/(k-2))^6 including k^2, product <1 already at k=9. Also k^2 M_(m-1) decreases by the ratio <4(k+1)/k^2. These monotonic bounds and base exact rational checks are implemented in the replay.

## 3. Generic predecessors and generic rotation

Assume y=u and x differs from u,v. If v!=u, then A_0=0, B_0=1. Suppose inductively D_s>=0 for all s<t (true at t=1 since D_0=0). Then a_s<=b_s. By (1), the positive d=0 term is b_(t-1); each negative contribution for d>=1 has magnitude at most b_(t-1-d) times the absolute column-difference bound. Using (2), even if some terms are absent,

    k D_t/b_(t-1) >= 1 - 2 [sum_(d=1)^(m-1) M_d omega_d + W_0(1)].     (4)

For k>=9 this loss is <=2[s/(4/5)+T_1(k,2/3)]<0.909 at 9 and decreases. This proves strict positivity for every t>=1 and every such predecessor, not just rotation.

For k=8 and rotation, the negative d=1 terms cannot both be present: simultaneous Q(v,x)>0 and Q(u,x)>0 require st(a_1,...,a_(k-2))=st(a_2,...,a_(k-1)), forcing a_1,...,a_(k-1) monotone, while the prefix of x begins with a_(k-1) and includes a_1, incompatible with that same direction. Thus save M_1 omega_1 in the loss of (4). The exact geometric bound from Section 2 yields a loss <1 at k=8. (This argument does not assert every nonrotation predecessor at k=8.)

If a is a loop v=u, for predecessor x!=u we have A_d=B_d, A_0=B_0=1. The recurrence factors a_s+b_s; both satisfy the same survival ratio. Consequently the loss against the d=0 term is just sum M_d omega_d+W_0(1), with c=2. The exact k=8 bound is <1; for k>=9 the uniform bound s/(2/3)+T_1(k,2/3)<0.538. Strict positivity again follows for every t>=1.

If rotation b has x=u, then a_t=b_t identically, giving exact ties all t. This condition is equivalent to b monotone: b's standardized prefix and suffix agree iff every adjacent comparison has the same sign as the next. The only other case is x=v!=u. The cyclic shift-by-two order-preservation argument in the unconditional proof classifies this precisely as the displayed odd alternating family and complements. We handle it next.

## 4. Alternating predecessor rotation, k odd >=11

Here y=u and x=v, so A_0=-1, B_0=1, and cross transition symmetry Q^d(v,u)=Q^d(u,v) holds by complement-reversal fixing u,v. Define H_d=A_d+B_d=Q^d(u,u)-Q^d(v,v). Then (1) becomes

    D_t = (1/k) sum_(d=0)^(t-1) [ a_(t-1-d) H_d + D_(t-1-d) B_d ].       (5)

The short alternating path comparison from the unconditional proof is exact: H_0=H_1=0, H_2=1/k^2, H_d=0 for odd d<=m-2, H_d>=0 for even d<=m-2. To recall why: the common overlap at odd d has opposite phase; at d=2j even the only mixed gap comprises j early highs and j late lows. In u-u the observed comparisons are indexed l<=i and in v-v l<i. Restriction gives a surjection on v-v possibilities; at j=1 exactly two possibilities versus one. Thus D_1=D_2=0 directly.

For t>=3 prove by induction the stronger pair of estimates

    0 < D_t <= (3/k^3) a_t.                                    (6)

Use c=1 since v!=u. For k>=11, L>=6/7 from 1-1/k-2s/k. All omega_r with r<=m are at most 1/L0 for L0=6/7. Set the following uniform bounds (in terms of (3)):

    Btail = s/L0 + T_1(k,L0),
    Btotal = 1/L0 + Btail,
    Htail = M_(m-1)/L0 + T_2(k,L0),
    Hupper = 1/(k^2 L0) + [42/k^4]/[L0 (1-16/k^2)] + Htail.

These bound respectively sum_(d>=1) omega_(d+1)|B_d|, sum_(d>=0) omega_(d+1)|B_d|, sum_(d>=m-1) omega_(d+1)|H_d|, and sum_(d>=0) omega_(d+1)|H_d|. The Hupper sum uses H_2 exactly and the geometric bound on even d>=4 starting at C_5/k^4=42/k^4; the diagonal difference at any short d is at most M_d (both nonnegative <=M_d). All long terms use the j=1 version of the weighted tail.

For the upper bound in (6), insert the inductive bound D_s<=3 a_s/k^3 into (5) and use (2), giving D_t/a_t <=(Hupper+3 Btotal/k^3)/k. For the lower bound retain the d=2 positive term a_(t-3)/k^2>=a_t/k^2, discard all other favorable H terms and the nonnegative d=0 D term, and bound negative D terms by the induction. Thus

    k D_t/a_t >= 1/k^2 - Htail - 3 Btail/k^3.

At k=11 the exact rational bounds give

    k^2 Hupper + 3 Btotal/k < 2.146 < 3,
    k^2 Htail + 3 Btail/k < 0.195 < 1.

All summands decrease thereafter (the initial 1/L0 term in k^2 Hupper is constant; use the ratio monotonicity following (3)). Hence both inequalities hold uniformly for every odd k>=11, proving (6) and strict conditional victory at every t>=3.

## 5. Exact finite invariant-cone certificates

The remaining k=4..7 and k=9 alternating cases require no estimates about convergence. Write W'=kK, a nonnegative integer matrix. Define the signed integer column q_0=e_x-e_u and q_(t+1)=W' q_t. Then

    D_t = 1^T q_t/k^t.

If q_T is entrywise nonnegative and nonzero for some T, all later q_t are too: W' is nonnegative and every column sum is at least k-2>0. Thus the finite prefix plus a single cone certificate proves strict positivity for ALL later times. This is much stronger than merely computing the first several stopping probabilities.

The independent checker enumerates all permutations by standardization, with exactly k!/2 complement representatives for k=4..7; complement symmetry preserves all target races. It skips only x=u (analytic tie); in k=3 it also skips x=v (the two-state chain, where reciprocal deletion yields a symmetric killed matrix and hence an exact tie). For every tested generic rotation it checks exact positive sum at each t>=1 until entering the cone, and for alternating rotations checks zero at t=1,2 then positive at each t>=3. The cone must be nonzero. For k=9 only the one alternating representative is needed, by the analytic generic theorem. Each update uses the k outgoing labeled successor indices, subtracting exactly the two target contributions at their tails. Integer arithmetic is exact: use int64 when k times current maximum magnitude is below 2^62, otherwise Python arbitrary integers; sum the column with Python integers. No signed integer overflow or floating-point sign tests are used.

Local replay PASS:
| k | complementary reps examined including exact ties | nontrivial cone certificates | latest cone entry |
|--:|--:|--:|--:|
|3|3|1|1|
|4|12|11|7|
|5|60|59|12|
|6|360|359|10|
|7|2520|2519|20|
|9 alternating|1|1|28|

The first three lines and k>=4 generic/alternating analytic comparisons give all stated equality cases. At k=3 reciprocal deleted edges are symmetric under exchanging the two vertices, hence the four nonmonotone initial permutations are ties at all horizons, including the two same-tail rotations. Monotone initial k=3 was certified at t=1 by the cone.

[Exact replay](../sims/markov_conditional_rotation_agent36.py) includes the rational weighted scalar bases, complete complement enumeration and each cone entry certificate. The entire result is a proof for every finite stopping time, not an extrapolation from numerical powers or a claim that conditional victory follows from unconditional victory.

## Scope

Lin's [official 2024 thesis abstract](https://digitalcommons.dartmouth.edu/dissertations/258/) identifies the stationary Markov overlap model and non-losing strategy conjecture. This manuscript proves the stronger horizon-by-horizon statement for that model. Exact thesis wording/priority remains unavailable, and this conditional extension is a companion pending independent review; no duplicate original count. The next open mathematical question is whether every conditional optimal reply is a predecessor for every horizon, and whether a simple all-k rank formula exists.
