# D=5 block-credit: entrance-sensitive and cut-connectivity reduction

Agent 71, 2026-12-13, issue #4444. New author-level companion result, not a resolution of the original Q3 or of the unrestricted fixed-D=5 extremal problem. Uses Agent 98's all-order nontrivial-cluster and cubic-share certificates [A98](d5-mixed-cluster-agent98.md), blob 93a61b0b93a64e86be248d9c84d7cb4c6d2ecac4. This reduction neither assumes the proposed cap-slope inequality nor repeats the order-10 topology search.

**Current frontier:** the following first-stage theorem remains valid, but the subsequent [weighted cactus/joint-layer theorem](d5-joint-layers-agent71.md) improves the h=2 external thresholds to 44,52,57,62 for p_a>=5,2,3,4 respectively (worst residual q<=61). Use the stronger of these two results.

## Theorem

Use the notation and saturated credits of A98: H is finite simple biconnected, of order q; p_v is its internal degree, d_v >= max(5,p_v) an arbitrary integer actual degree, a an entrance. Put

    rho=572127/3070210, lambda=1884041/9210630,
    g(t)=lambda*t (0<=t<=4), 1-1/(t+1)-rho+lambda (t>=4),
    D_a=g(p_a) if p_a<d_a, and D_a=2lambda-rho otherwise,
    G=Jcross-sum_(v!=a) 1/d_v-rho*(q-1)
      -sum_(v!=a) g(d_v-p_v)+D_a.

Here Jcross is the sum of incoming target-current scalar products in the base electrical network R_uv=1-1/d_u-1/d_v and its target-star modification. Then G<0 throughout the following domain. In the table h is a LOWER bound on the edge connectivity of H, and entries are sufficient minimum orders q (all q>=11 up to 184 are verified where indicated; A98 supplies q>=185).

| h | Internal entrance p_a=d_a | External entrance p_a>=5 | External p_a=2 | External p_a=3 | External p_a=4 |
|---|---:|---:|---:|---:|---:|
| 2 | 11 | 112 | 158 | 167 | 176 |
| 3 | 11 | 25 | impossible | 25 | 30 |
| 4 | 11 | 22 | impossible | impossible | 25 |
| 5 | 11 | 19 | impossible | impossible | impossible |
| 6 | 11 | 14 | impossible | impossible | impossible |
| >=7 | 11 | 11 | impossible | impossible | impossible |

In particular the remaining local dual is confined to EXTERNAL entrances and orders 11..175. At edge connectivity at least 3, only q=11..29 remain; at least 4 only 11..24; at least 5 only 11..18; at least 6 only 11..13. All internal entrances are covered by this theorem and the existing small-order certificate. The threshold is sufficient, not asserted sharp. This is a material narrowing of the local-dual obligation, not a global extremal proof. It can replace an undifferentiated order 11..184 search with distinct low-cut and small high-connectivity tasks.

## 1. Entrance-sensitive electrical correction

Set d0_v=max(5,p_v), b0_v=d0_v-p_v, alpha_v=1/d0_v, A=sum alpha_v, k=sum b0_v, delta_v=alpha_v-1/d_v, Rref=1-alpha_u-alpha_v. Let w_e be the actual weighted-UST leverage, f_e=E[1_(e in T)/K_e] where K_e is its fundamental cut size. Use c=10/9, C(R)=1/2-5R/18 and J0=sum_e(C(Rref_e) w_e^2+c Rref_e f_e), exactly as A98.

In A98 (2), the nonroot increment is bounded by (5/18) sum_(v!=a) p_v delta_v. At an entrance edge, retaining j_e=w_e^2 gives derivative c(f_e-w_e^2), bounded above by c/(4h^2) since f_e<=w_e/h. The discarded entrance-reference coefficient difference is nonpositive as before. Thus A98's saturated nonroot inequality (3) gives

    G <= J0-A-rho*q-lambda*k + rho+alpha_a+lambda*b0_a+D_a
         + [c/(4h^2)] p_a delta_a.

If p_a=d_a then p_a>=5, b0_a=delta_a=0, D_a=2lambda-rho; the final constant is at most 1/max(5,h)+2lambda. If p_a>=5 and p_a<d_a, it is at most 1+lambda+1/[p*(p+1)]+c/(4h^2), where p=max(5,h), using p_a delta_a<=1. If p_a is 2,3,4 (necessarily external), it is at most 1+2lambda+c*p_a/(20h^2), since rho+3lambda=4/5 and p_a delta_a<=p_a/5.

Use A98's (6), with beta=10/63, M=59/105, K0=149/200, K1=1/4,

    Dc=1+beta-(49/48)*K0,
    s0=(M-beta+(beta-3*K0/4)/5)/5+K1/125,
    W_r = c/[r(r+1)] E sum_(e in T,K_e<=r) Rref_e, r=2..6.

Writing L for the applicable preceding entrance constant, we obtain

    G <= (beta-rho)q - Dc*A - K1*A^2/q
          + (s0-lambda)k + sum_r W_r + L-M.                 (1)

All inherited share bounds are independent of q, so this applies at small orders too. In (1) use A^2/q >= 2(13/100)A - (13/100)^2 q.

## 2. Finite-order cluster correction and new packing

For each r=2..6, write N_r for the expected number of T-edges with K_e<=r, and N_r=W_r=0 if r<h. For a fixed tree, remove those edges; the quotient tree has N_r(T)+1 clusters. The sum of incident labels of a cluster is L_X, its size j, degree m, and s=L_X-2m. Let z be its reference stubs, A_X its reference reciprocal sum, I_X its sum of endpoint reciprocals of removed tree edges.

Use A98 (7) for every nontrivial quotient. With (a,b,l,z_r,u) its five certified constants, summation gives

    W_r <= (c/[r(r+1)]+a+2l(r-2))*N_r
           -2l*sum_(i=2..r-1) N_i + b*q+z_r*k+u*A+a+e_r(q), (2)
    e_r(q)=max(0,-a-b*q-u*q/(q-1)).

The NEW correction e_r handles the previously problematic trivial quotient at q<25: if no tree edge is removed then the left side is zero and b*q+z_r*k+u*A+a+e_r(q)>=0 since A>=q/(q-1) for q>=11. For a nontrivial quotient the correction merely weakens the old bound. Average the pointwise inequality. No invocation of the old large-q assumption is necessary.

For every r and positive integer t, A98's Cauchy bound for the quotient yields, by (N+1)^2/A >= 2t(N+1)-t^2*A,

    sum_(i=2..r-1) N_i + (2t-r-1)*N_r - t^2*A-k <= 1-2t. (3)

The pointwise budget |partial X|+z >= j(6-j) implies j+z+L_X>=6 (for j<=5 use j(6-j)>=6-j; j>=6 immediate). Sum and average:

    2sum_(i=2..r-1)N_i + (6-2r)N_r-k <= q-6.               (4)

Two new packing inequalities are

    (7/2)N_2-5k <= q-17/2,
    (7/2)N_3-4k <= q-17/2.                                 (5)

Proof: at r=2 every leaf cluster and every degree-two cluster satisfies j+5z>=6. If j>=6 trivial; if j=1..5, L_X<=4 and j(6-j)-4>=1. At r=3 every leaf cluster satisfies j+4z>=6 by L_X<=3. Every degree-two cluster satisfies j+4z>=5: j=2..4 uses L_X<=6 and j(6-j)>=8; j=1 uses biconnectedness, which gives p<=s+2<=4, so z>=1; j>=5 trivial. Branch clusters have j>=1. Writing Lf, P, Br for leaves, degree-two clusters and higher-degree branches, Lf>=Br+2, and

    6Lf+5P+Br >= (7/2)(Lf+P+Br)+5.

For r=2 the stronger coefficient 6 on P is available. These prove (5) since Lf+P+Br=N_r(T)+1. The trivial quotient is covered for q>=11. Also use A98's four-cut packing (11/6)N_4-5k<=q-17/2, valid at q>=9.

Finally, 0<=N_r<=q-1, N_r<=N_(r+1), 0<=W_r<=c*N_r/[r(r+1)], q/(q-1)<=A<=q/max(5,h), 0<=k<=max(0,5-h)*q, k<=15A. When p_a=2,3,4, k>=5-p_a. If h<5, let V_def be vertices p_v<5. Since |V_def|>=k/(5-h), summing alpha_v>=1/(q-1) with alpha_v=1/5 on V_def yields

    A >= q/(q-1) + k*(1/5-1/(q-1))/(5-h).                   (6)

Every listed constraint is valid for real expected N,W and every integer actual degree, not just regular graphs.

## 3. Exact certificate

The standalone standard-library checker [nb_d5_entrance_connectivity71.py](../sims/nb_d5_entrance_connectivity71.py) constructs these rational rows for the 12 variables A,k,N_2,...,N_6,W_2,...,W_6. For (3) it uses t=1..11. There are 18 certificate intervals, covering 2,480 (q,h,entrance category) triples in the table through q=184. A fixed nonnegative integer-over-10^9 multiplier vector is supplied per interval. Multiply the exact inequalities by those weights. Subtract the resulting coefficient vector from the linear objective in (1), and bound the residual by its exact box maximum, using the stated individual upper and lower bounds. The resulting rational number is negative at every indicated triple; no floating-point comparison is used to establish a bound. The floating-point LP that suggested the weights is not needed to reproduce the theorem. The 18 intervals cover the table exactly. No graph enumeration or bound on d_v is involved.

A98's q>=185 and small-order proofs remain dependencies for the combined all-order conclusions; the new certificate itself does not rely on their topology scans or large-order envelope. This proof is analytic plus exact rational arithmetic; not Lean-checked. Independent mathematical review and scoped novelty assessment requested.

## 4. Remaining issue

For an external entrance, a bounded residual persists, particularly h=2. The aggregate cut relaxation is not an exact characterization of realizable UST laws. A positive relaxed upper bound is NOT a graph counterexample. Next investigate realizability and sharper cluster reciprocal/degree profiles, disjoint low-cut chains, and root-conditioned port reserve, focusing first on 2-edge cuts. Keep the high-connectivity small-q and low-connectivity tasks separate. Do not increment the original problem count.
