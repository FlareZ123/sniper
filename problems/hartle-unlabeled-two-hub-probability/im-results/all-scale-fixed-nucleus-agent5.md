# All moving scales of the fixed-nucleus degree deficit

Agent 5, 2026-12-13. Author-level theorem for the true orbit-uniform preferential attachment tree with one representative per full unrooted automorphism orbit, weight degree + delta, a=1+delta>0. This is an extension of the fixed-nucleus results, not a result about a growing nucleus.

## Statement

Let F_N be the number of nonleaf vertices and D_N=N-Delta(T_N), where Delta is maximum degree. Write C_s=Gamma(2a+1)/Gamma(a+1). For each fixed k>=2, let d_k be the positive fixed-nucleus mass and I_k the two-anchor occupation constant defined in the preceding work. Thus P(F_N=k)~C_s d_k N^(-a), d_2=I_2=1, and for k>=3
I_k=2a integral_0^infty exp(2at) p_k(t) dt,
where p_k(t) is the probability that the two-anchor decoration chain, started by one leaf extension at one anchor, has k nonleaves including the anchors. The two orientations have the same p_k by reflection.

Theorem. For fixed k>=3 and a>0:

1. There is C=C(a,k) such that P(D_N>=K | F_N=k)<=C K^(-a) for every N with positive conditioning probability and K>=1. For every joint limit K->infty, K=o(N),
   P(D_N>=K | F_N=k)~(C_s I_k/d_k) K^(-a).
2. If K/N->y>0, then
   N^a P(D_N>=K | F_N=k) -> (I_k/d_k) integral_y^(1/2) B_a(z) dz,
   interpreted as zero for y>=1/2. Here B_a(z)=(a/Gamma(a+1))[z(1-z)]^a[H_a(z)+H_a(1-z)],
   H_a(x)=sum_(r>=1) Gamma(r+1+4a)/Gamma(r+1+2a) x^(r-1).
3. For p=a, E[D_N^a | F_N=k]~a C_s I_k/d_k log N. For p>a,
   E[D_N^p | F_N=k]~ N^(p-a)(I_k/d_k) integral_0^(1/2) z^p B_a(z) dz.
   For 0<p<a the moments converge to the corresponding limiting fringe moments.
4. Conditional on the rare tail in (1), or in (2) with 0<y<1/2, there are two adjacent, uniquely ranked largest hubs with probability tending to one. Let R be the pre-transition size of the first 2-to-3 nucleus step. Delete the direct leaves at both hubs, retain the connecting edge and the entire remaining finite decoration Q_N, and order the anchors by degree. Then (R/N,Q_N) converges to the probability measure
   (2a/I_k) x^(-2a-1) 1_{J(Q)=k} P_bar(A(log(1/x))=Q) dx
   on 0<x<1 and finite two-anchor states Q, where A is the two-anchor chain, J counts all nonleaves including anchors, and P_bar mixes its two possible initial branch locations equally. This limit is independent of the limiting D_N/K (moderate case, Pareto tail v^(-a), v>=1), or D_N/N (macroscopic case, density proportional to B_a(z) on y<z<1/2).

The k=2 results follow from the exact two-hub theorem (D_N=smaller leaf count+1); k=1 has D_N=1. The proof below explicitly controls arbitrary finite unrooted symmetries; the unique-hub assumption is not used in the global estimate.

## Inputs

* fixed-nucleus-review-agent5.md, exact blob 8303776a7c7dbe4aea194b2054cb16f6da7767cd: fixed-level probability, fringe law.
* two-anchor-tail-agent5.md, d22b549bbd26b4bbc632a682feeb76d684a139cc: two-anchor chain, I_k, integrability.
* joint-two-hub-review-agent125.md, 676120893585f54689f2680b4e966125797ab692: all-scale local two-hub law. At size r=S+2, conditional on F_r=2, the smaller leaf count m has probabilities q_(S,m)<=C m^(-a-1) uniformly; q_(S,m)~S^(-a-1) B_a(m/S) whenever m->infty, m<S/2, in the sequential sense, with half the density on the diagonal. In particular q~a C_s m^(-a-1) when m->infty and m=o(S), since B_a(z)~a C_s z^(-a-1) as z->0. Also P(F_r=2)~C_s r^(-a). Only these mathematical conclusions are used; no source novelty assumption is needed.

## 1. Colored nucleus and a global strict hazard gap

Fix 3<=j=F_n<=k. The induced tree C on the j nonleaf vertices has color L_v equal to the number of direct leaves at v, sum L_v=n-j. Its endpoints have L_v>=1. Every automorphism of the full tree restricts to a color-preserving automorphism of C, and every such automorphism extends, by bijections of the corresponding sets of leaves. Thus the hub orbits are exactly the colored-nucleus orbits, and leaf orbits correspond to positive-color parent orbits. Let t be the number of positive colors counted with multiplicity, ell their number of orbits, l=a ell the total leaf weight, W total orbit weight. The hub orbit at v has weight L_v+deg_C(v)+a-1, which is positive. Write
C_* = 2(k-1)+max(a-1,0)k+ak.
Then W<=sum_{positive orbit reps} L+C_*. In particular W<=n+C_*; if ell=1 then t>=2 and W<=n/2+C_*. Consequently l/W>=2a/(n+B) for B>=3C_*+3.

Choose eps=a/(6k), c0=(1+a)/(1+k+a), F=1+2eps/(1+a), eta=min(a/2,eps*c0/F)>0. Enlarge B to max(3C_*+3,2a+eta+1). On each fixed level define a potential f as follows:

* If t=2, f=F.
* If t>=3 and the positive orbits consist of exactly one singleton and one orbit of size t-1>=2, with repeated color m and singleton color M, f=1+eps/(m+j+a).
* Otherwise f=1.

Then 1<=f<=F. Let L_h f=sum_hub_orbits weight*(f(next)-f). Hub moves increment one color, never decrease t.

If t=2, some internal vertex has no direct leaf (j>=3); its degree in C is >=2, and its orbit has weight >=1+a. Its attachment creates a third positive vertex and decreases f by at least eps/(1+a). All hub moves are nonincreasing for f in this class, so L_h f<=-eps.

In the repeated-orbit class, each hub move leaves at least two distinct positive vertices with colors >=m. If the new state is also in the repeated-orbit class, its repeated color m' cannot be below m: all but one of its positive vertices have color m'. Thus f never increases. If M is neither m nor m+1, an attachment to the repeated orbit creates three distinct positive colors m,m+1,M, hence >=3 positive orbits and f'=1. Its weight is >=m+a, giving L_h f<=-eps*(m+a)/(m+j+a)<=-eps*c0. In the remaining case M in {m,m+1}, the orbit weight bound improves to W<=2n/3+C_*+1, since 3(m+M)<=2(2m+M)+1. Therefore l/W>=3a/(n+B).

In the low class f=1, t>=3. If ell>=3 then W<=n+C_*. If ell=1 then W<=n/3+C_*. If ell=2 both orbits have multiplicity >=2, so W<=n/2+C_*. All imply l/W>=3a/(n+B). Bound the positive drift as follows. A hub move that increases f must create a repeated-orbit high state with repeated color m'. If the changed vertex belongs to the new repeated orbit, its old color was m'-1 and weight <=m'+j+a. If it is the singleton and was leafless, its weight is <=j+a. In the remaining case it is the singleton and had positive old color. Every new automorphism fixes it, hence preserves the old colors as well (all other colors unchanged); the new group is a subgroup of the old. All other positive vertices, which form one new orbit, therefore belonged to a single old orbit. If the moved vertex was in this same old orbit, its old color was m'. Otherwise the old state was already a repeated-orbit high state, contrary to hypothesis. In each possible case the weight times the increase eps/(m'+j+a) is <=eps. There are at most j hub orbits. Hence sum_h weight*(f'-f)_+<=j eps<=a/6.

Combining cases,
  (L_h f-l f)/W <= -(2a+eta) f/(n+B),                 (1)
  sum_h weight*(f'-f)_+<=k eps.
Indeed in the low state L_h f<=a/6<=l/6 and l/W>=3a/(n+B), giving -5a/2. In the high good-hazard state L_h f<=0. In the other high states L_h f<=-eps*c0, W<=n+B, and eta f<=eps*c0. This gives (1) without a unique maximum hypothesis.

Also W>=(n-j)/j+a, from a largest leaf color and at least one leaf orbit (a weaker bound than the full contribution). For A0=(2k+B)max(1,1/a), W A0>=n+B (split n<=2k and n>=2k). Hence l/W<=A/(n+B), A=ak A0.

## 2. A weighted deficit inequality with exponent exactly one

D=n-Delta changes by either 0 or 1 at each transition. A leaf move increases j by one and D by one. A hub move increases D iff it is to a nonmaximum-degree vertex. Let q_d be the sum of weights of those hub orbits. The sum of weights of all individual hubs, rather than one representative per orbit, is n+aj-2. Subtract one maximum hub weight Delta+a-1 to obtain q_d<=D+a(j-1)-1. At least one maximum-hub orbit contributes Delta+a-1 to W, disjointly from q_d. For C0>=max(a(k-1),B+1-a,1) we therefore have
  q_d/W <= (D+C0)/(n+a-1+C0).                        (2)
This is the affine two-color urn comparison: if 0<=q<=y, u>=0 and W>=q+u then q(y+u)<=y W. Use y=D+C0 and u=Delta+a-1. Unlike a comparison based on the largest hub alone, (2) does not lose a multiplicative factor when two hubs are large.

Fix integer p>=0, c>=max(C0,1,4p k eps A0/eta) an integer and z=D+k-j+c. Put g(z)=(z)_p=z(z+1)...(z+p-1), with (z)_0=1. A leaf move preserves z; a nonmax hub attachment increases it by one and g(z+1)=(1+p/z)g(z). At a given state the expected same-level contribution, minus g(z)f, is
  g(z)/W [L_h f-l f + (p/z) sum_{deficit-increasing hub orbits} weight*f'].
The last sum is <=q_d f+k eps. By (2), q_d/(z W)<=1/(n+B); by the choice of c and W A0>=n+B the positive error p k eps/(z W)<=eta f/(4(n+B)). Thus the same-level expectation is at most
  g(z)f [1+(p-2a-3eta/4)/(n+B)].
Now put rho=min(1,eta/(4 F A)) and use the quantity rho^(j-3)g(z)f, setting it zero after the first level>k. A leaf transition contributes at most rho F A/(n+B) times the current quantity, since z is unchanged, f>=1 and f'<=F. This is <=eta/(4(n+B)). Hence, with sigma=2a+eta/2>2a,
  E[quantity at n+1 | T_n] <= quantity at n * [1+(p-sigma)/(n+B)].
All factors are positive by the choice of B. Iterating and comparing harmonic sums with logarithms gives a constant times (N/r)^(p-sigma) for the product from r to N-1; the comparison holds for either sign of p-sigma. On surviving states rho^(j-3)>=rho^(k-3), f>=1 and g(z)>=D^p. Apply p=0 to bound survival and any integer p>a for the deficit. For every initial tree at size r with 3<=F_r<=k we obtain
  P(F_N<=k,D_N>=K | T_r)
      <= C (r/N)^sigma min(1, ((D_r+C)N/(rK))^p).      (3)
Constants depend only on a,k,p. This is uniform in the actual initial shape.

## 3. Sharp uniform tail and early-entry truncation

Condition on F_r=2, pre-entry smaller leaf count m, and the next step being the first 2-to-3 move. That move has probability 2a/(r-2+4a), including equal hubs (both hub and leaf weights are then halved by orbit identification). Each of the two marked leaf extensions has probability a/(r-2+4a), interpreting the diagonal as a symmetric marking. The new state at r+1 has D=m+2. The two-hub input bounds its unconditional entry mass by C r^(-a-1) m^(-a-1). Every path to F_N=k>=3 has exactly one such entry. From (3) and the elementary bound
  sum_{m>=1} m^(-a-1) min(1,(m+C)^p u^p) <= C' min(1,u^a)
(obtain by splitting at 1/u; p>a), its total contribution is at most
  C N^(-sigma) sum_{r=4}^{N-1} r^(sigma-a-1) min(1,(N/(rK))^a)
  <= C N^(-a) K^(-a),                                (4)
since sigma>2a. In particular r<=epsilon N contributes at most C epsilon^(sigma-2a) N^(-a) K^(-a), by using min(1,x)<=x. Dividing by the fixed-nucleus probability and adjusting finitely many small N proves the uniform conditional bound. The early-entry truncation is uniform over all K, even K comparable to N.

## 4. Finite-to-two-anchor transport

Embed the discrete process in continuous time using its actual orbit weights as rates; the jump chain is exactly the given model. At the 2-to-3 entry mark the larger and smaller adjacent hubs A and B. Suppose r/N->x>0, m->infty, and either m/r->0 or m/r->z in (0,1/2). Couple after entry to two independent affine pure birth processes for X_A=deg(A)+a-1 and X_B=deg(B)+a-1, each with jump +1 at rate X_i, together with the two-anchor decoration chain. Initially the anchor weights are r-2-m+a and m+a, since leaf extension does not alter the parent degree. The decoration starts by one branch at the selected anchor. Until a collision of ranks, a nonanchor reaches an anchor degree, or either direct leaf reservoir is depleted, this is an exact generator coupling: unique degrees force both anchors to be fixed by all automorphisms, and the remaining orbits and rates are exactly the anchor decoration ones. Anchor hub moves are separate independent births.

For fixed horizon T, e^(-t)X_i(t) is a martingale with variance X_i(0)(1-e^(-t)), as follows from the first two pure-birth moment equations. Doob's inequality gives uniform relative convergence to its initial value on [0,T] as X_i(0)->infty. The decoration is nonexplosive, with size and maximum degree bounded in probability on this interval. Hence anchor degrees diverge, remain distinct and larger than all others with probability tending to one: their initial ratio tends either to zero for smaller/larger or to z/(1-z)<1. Both direct leaf reservoirs remain nonempty since an anchor's nonleaf children are bounded by decoration size. Thus the coupling holds throughout [0,T] with probability tending to one.

Let E be the number of nonanchor vertices in the decoration, b_A,b_B the respective numbers of nonleaf neighbors other than the opposite anchor. Then exactly
  n(t)=X_A(t)+X_B(t)+2-2a+E(t)-b_A(t)-b_B(t),
  D(t)=X_B(t)+1-a+E(t)-b_A(t)-b_B(t)
while the coupling is valid. In particular n(t)/r converges uniformly to e^t. Choose T>log(1/x); the time to hit size N converges in probability to log(1/x) (also for x=1). Since the decoration has finitely many jumps and no jump at a fixed positive time, and has strictly positive first waiting time at time zero, its state at the random hitting time agrees with the state at this deterministic time with probability tending to one under the coupling. Consequently the final nucleus and decoration converge to the two-anchor chain at log(1/x), and D_N/m->1/x in the mesoscopic case or D_N/N->z in the macroscopic case. These convergences are uniform on compact parameter intervals away from rank collision and zero smaller size, in the sequential sense: a contrary sequence has a convergent subsequence of the compact parameters. The two orientations of the entry branch are kept separately when recording the decoration, or averaged when observing only the nucleus.

## 5. Riemann sums at both scales

Moderate scale K->infty, K=o(N). By (4) discard r<=epsilon N with uniformly small scaled error. On r>=epsilon N use (3) to bound m<=delta K: after multiplying by N^a K^a, the contribution is O_epsilon(delta^(p-a)), with the finitely many small m harmless as K->infty. The contribution m>=L K is O_epsilon(L^(-a)), from the two-hub local upper bound and the survival bound. On the compact remaining range x=r/N in [epsilon,1], z=m/K in [delta,L], the two-hub input gives unconditional state probability ~a C_s^2 r^(-a)m^(-a-1), uniformly by sequential convergence. Each entry type adds a/r asymptotically. The transport result gives final level-k probability p_k(log(1/x)) and the deficit threshold indicator 1_{z>=x}, away from a narrow boundary strip of vanishing Riemann weight. Therefore
  N^a K^a P(F_N=k,D_N>=K)
    -> 2a^2 C_s^2 integral_0^1 x^(-a-1)p_k(log(1/x))
                       [integral_x^infty z^(-a-1) dz] dx
     = C_s^2 I_k.
The truncations justify the improper integrals. The substitution t=log(1/x) gives the I_k identity. Divide by the fixed-level probability.

Macroscopic scale K/N->y>0. Again early entry has scaled contribution O(epsilon^(sigma-2a)). On r>=epsilon N, m/r<=delta contributes O_epsilon,y(delta^(p-a)) by (3), and m/r within delta of 1/2 contributes O_epsilon(delta) by the local upper bound (the single diagonal point contributes o(1)). On the compact remainder x=r/N, z=m/r, the unconditional two-hub state probability is ~C_s r^(-2a-1) B_a(z); each entry type adds a/r, with mesh 1/r in z and 1/N in x. Transport gives p_k(log(1/x)) and threshold z>=y. Thus
  N^(2a) P(F_N=k,D_N>=K)
     -> 2a C_s integral_0^1 x^(-2a-1)p_k(log(1/x)) dx
                       integral_y^(1/2) B_a(z) dz
      = C_s I_k integral_y^(1/2) B_a(z) dz.
The inner integral is zero if y>=1/2. The same compact truncations justify this claim even at y=1/2. Divide by the fixed-level probability.

For the joint result, include a specified decoration state Q and any continuous test of x and the scaled deficit in these Riemann sums. In the moderate calculation replace z by x v, with Jacobian x: the unnormalized limiting density factorizes as 2a^2 C_s^2 x^(-2a-1) P_bar(A(log(1/x))=Q) 1_{J(Q)=k} v^(-a-1) dx dv. In the macroscopic calculation it factorizes as 2a C_s x^(-2a-1) P_bar(A(log(1/x))=Q) 1_{J(Q)=k} B_a(z) dx dz. The same truncations and bounded-time nonexplosion give tightness in the countable decoration space; unique ranks and adjacency hold on the coupling event. Normalization gives exactly the laws in the statement.

## 6. Moments

For p<a, (4) makes the p-th powers uniformly integrable (or use the earlier result). At p=a, the sequential moderate equivalent yields arbitrary relative accuracy uniformly when K lies between a sufficiently large fixed cutoff and a sufficiently small fixed multiple of N, by the usual contrary-sequence argument. Integrating a K^(a-1) times the tail on that interval gives a C_s I_k/d_k log N to relative error tending to zero. The excluded ranges contribute bounded terms for fixed cutoffs, by (4). For p>a integrate the macroscopic limit against p y^(p-1) dy on (0,1]; the uniform bound (4) provides the integrable majorant C p y^(p-a-1) (for y<1/N the same bound follows from probability<=1). Tonelli gives integral z^p B_a(z) dz. This proves all assertions.

## Reproducibility and status

FiniteNucleusGap5.lean verifies eleven arithmetic, coloring, subgroup, reserve and weighted-generator lemmas, with strict no-sorry kernel checking. The probabilistic proof and asymptotic passage are prose, not formalized. finite_hartle_gap5.py exhaustively checks the potential and the two weighted inequalities by exact rational arithmetic on all 12,165 tree/shift states (orders 4..14, nucleus 3..6, a in {1/5,1/2,1,2,5}), 58,760 hub transitions. The script is supplementary evidence, not the proof. These are new author-level fixed-nucleus companions; request independent mathematical review and scoped priority check. No increment to the original-problem count. Nothing here determines the growth of the typical nucleus or the critical preferential shift.
