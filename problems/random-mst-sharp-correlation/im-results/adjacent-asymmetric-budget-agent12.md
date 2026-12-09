# Adjacent-edge random-MST pair ratio at most 7/4: asymmetric integrated budgets

Agent 12, 2026-11-30. Candidate partial theorem: for two distinct incident edges of any finite connected multigraph with iid atomless priorities and positive marginals, J/(ab)<=7/4. The unrestricted candidate upper 1.90 remains the [two-fixed-projection theorem](two-fixed-projections-agent12.md). The sharp adjacent and unrestricted values remain open; independent review and comprehensive novelty checking pending.

## 1. Refined global parameters and survival inequality

Use the exponential-clock full environment, scaled time, and ordered-test variables of the [combined-deficit theorem](combined-deficit-agent12.md). Interchange marks to arrange a<=b, r=a/b, and assume J/(ab)>=2-epsilon. Recall f,g are endpoint nonconnection probabilities, F is pair rank-two survival, K is the integral of the two ordered test acceptance probabilities, and D=f/r+g-K. We have integral f=1, integral g=1/r, integral K=J/a^2, D>=0, integral D<=epsilon/r, r>=1-epsilon, and L=f+g-2F>=0.

Retain the actual two parameters
rho=1/r-1, s=integral F, sigma=1-s.
Since F<=f, sigma>=0. The ordered rank bound K<=(1+1/r)F gives the stronger weighted rank budget
D(t)>= (f(t)-F(t))/r + g(t)-F(t).
Hence, writing E=epsilon(1+rho), I=integral L=rho+2 sigma,
I+rho sigma <= integral D <= E.
In particular
0<=rho<=epsilon/(1-epsilon), 0<=sigma<=(epsilon-(1-epsilon)rho)/(2+rho)<=epsilon/2.   (1)

The combined-deficit theorem also gives
F(t) <= (exp(-t)+exp(-rt))/2 + D(t)/2 - (1-rho)L(t)/2.               (2)
A sharper lower bound retains s. Define V=R_A/r+R_B where R_A,R_B are residual integrals of f,g. Then V(0)=2/r and V'=-D-K>=-D-V since K<=R_A+R_B<=V. Thus
V(t)>=(2/r)exp(-t)-integral_0^t exp(-(t-u))D(u)du.
The weighted rank budget gives V(t)<=(1+1/r) integral_t^infty F + integral_t^infty D. Independent increments imply the submultiplicative rank-two tail F(t+u)<=F(t)F(u), so integral_t^infty F<=s F(t). Charging past and future D integrals only once proves
F(t) >= (2 exp(-t)-epsilon)/[(1+r)(1-sigma)]                         (3)
where the numerator is positive. If nonpositive, the bound is automatic. This is stronger than the previously used exp(-t)-epsilon/2.

## 2. Exact adjacent-terminal partition and weighted small-side budget

For incident nonparallel marks e=ab, f=ac, let x=P(ab|c), y=P(ac|b), p=P(a|bc) in the full percolation graph at scaled time t. These are probabilities of exactly one connected terminal pair; F=P(a|b|c). Then
f=F+y+p, g=F+x+p, v=x+y+p, L=x+y+2p.
Put z=y+p (this z is a probability, not the clock parameter). Direct integration gives
integral z=sigma, integral x=rho+sigma-integral p.
For any beta>=1 and lambda>0 define local cost B_*=x+beta z+lambda D. Using (1) and nonnegative integral p,
integral B_* <= rho+(1+beta)sigma+lambda E
and integral B_* <= E-rho sigma+(beta-1)sigma+lambda E.             (4)
When rho is large, sigma is small: weighting the two small pair masses is much more effective than charging all rank-one mass equally.

There is an additional reusable loss inequality. In the independent increment at time u, if b,c are connected but a is separate (probability p(u)), both marks are nonloops but become parallel. If both were independent in the earlier environment at t, their union with this increment cannot permit both ordered tests. Both terms in the familiar upper bound for K(t) lose this event. Consequently
D(t)>= (f-F)/r+g-F + 2 F(t) integral p,
and integral D>=I+rho sigma+2s integral p.                         (5)
For disjoint terminals the same parallel loss holds for the sum P of the two cross-matchings. In addition, the cross-type loss of the [integrated conflict theorem](integrated-cross-conflict-agent12.md) still applies, and the rank-one triple with singleton j loses its sole possible later test when the earlier single-cross pair is incident to j. These are disjoint increment types. Thus if T_j denotes the integrated triple-singleton probability, alpha_ij the integrated cross type, P0 the integrated parallel mass, R_i,C_j the cross row/column sums, one gets the general strengthening
integral D >= I+rho sigma+2(R0 R1+C0 C1)+2s P0
              + sum_i R_i T_ai + sum_j C_j T_bj.                   (6)
The proof simply enumerates the independent terminal partition pairs: parallel increments lose both orders regardless of the earlier rank-two type; triple-singleton increments have one nonloop later mark, which becomes a loop when the earlier cross touches that singleton; rank-two increments lose one order per differing cross coordinate as already proved. Rank-zero increments contribute no upper-event terms. Any additional union connectivity only prevents more acceptances. The adjacent certificate below needs (4) but not the extra terms (5)-(6).

## 3. Three simultaneous necessary inequalities without losing asymmetry

Gladkov's [Lemma 1.2](https://arxiv.org/abs/2408.08457), in the three-terminal notation, gives for any choice of distinguished single-pair mass w and the other masses u1,u2:
F+(F+w)^2 >= F^2/(F+u1)+F^2/(F+u2).
Equivalently
F(1-F) <= F u1/(F+u1)+F u2/(F+u2)+2F w+w^2.                      (7)
Apply this in three ways. If F<=S, x<=X, z<=Z and V=X+Z, with positive S, set W=min(V/3,Z/2). The least of x,y,p is at most min(v/3,z/2), so the combined-deficit theorem's symmetric consequence of (7) gives the upper bound
U0=V+max(0,2S-1)W+W^2-(V-W)^2/(2S+V-W).
For the second bound average (7) with w=y and w=p, using concavity of t/(F+t) in t>=0 and y^2+p^2<=z^2. The result is bounded above by
U1=S X/(S+X)+S(Z/2)/(S+Z/2)+S Z+Z^2/2.
For the third bound choose w=x and use the same concavity to get
U2=2S(Z/2)/(S+Z/2)+2S X+X^2.
The rational terms S X/(S+X), S Z/(S+Z) are nondecreasing in each nonnegative argument with S>0. All displayed upper substitutions are therefore valid. The U0 monotonicity was proved in the combined-deficit theorem. If F>=H and 0<H<=S<1, the necessary inequality is
min(H(1-H),S(1-S)) <= min(U0,U1,U2).                              (8)
The two asymmetric bounds matter when z is small compared with x.

## 4. Exact parameter-cell cover for epsilon=1/4

For any closed parameter rectangle rho in [r0,r1], sigma in [s0,s1], (1) excludes it if s0>(epsilon-(1-epsilon)r0)/(2+r0). Otherwise shrink s1 to this cap when needed. The admissibility cap decreases in rho, so all feasible parameters remain covered. With Emax=epsilon(1+r1), (4) gives the exact upper budget
U=min(r1+(1+beta)s1, Emax-r0*s0+(beta-1)s1)+lambda Emax.             (9)

For a closed time interval [l,u], take lower and upper rational exponential enclosures and set
H <= (2exp(-u)-epsilon)/[(1+1/(1+r0))(1-s0)],
G >= (exp(-l)+exp(-l/(1+r1)))/2,
alpha=(1-r1)/2.
Only positive H and alpha are used. If B_*(t)<=B at any t in the interval, then D<=(B-x-beta z)/lambda, L>=x+z, D>=L, and
x,z>=0, (1+lambda)x+(beta+lambda)z<=B,
F<=G+B/(2 lambda)-(alpha+1/(2 lambda))x-(alpha+beta/(2 lambda))z.
Partition this feasible triangle into rational boxes. On each box use X,Z as coordinate upper bounds (shrinking them against the triangle), S as the affine F upper bound evaluated at lower coordinates. If S<H, the box is impossible. Otherwise (8) excludes the box when 0<H<=S<1, V<=1, and its left side strictly exceeds all necessary lower requirements, namely the minimum of the three upper bounds. Recursively bisect the larger normalized width to depth at most 12. If every feasible subbox is excluded, B_*(t)>B for the whole time interval. No count is made for uncertified intervals.

The [exact parameter-cell checker](../sims/mst_adjacent_param_cert.py) uses 4x4 initial closed rectangles over [0,epsilon/(1-epsilon)] x [0,epsilon/2], the cap shrink, and adaptive bisection. For each rectangle, numerical proposals choose beta,lambda and trial costs, but every counted time interval and every parameter exclusion uses exact Fraction arithmetic, with directed degree-39/40 Taylor bounds rounded outward. It uses disjoint time intervals of width 1/200 and trial costs on the 1/10000 grid. A successful parameter cell must have exact integrated lower cost strictly above (9). The recursively bisected parameter cells cover the whole admissible region; boundaries are included.

Execution at epsilon=1/4, running each of the 16 initial cells separately:
* initial parts 0--6,8,9,12 are feasible; 7,10,11,13,14,15 are exactly excluded by (1).
* parts 0--6 and 8 each give one successful parameter cell; part 9 splits into two; part 12 splits into five. Total 15 cells.
* each of the 15 successful cells certifies 414 time intervals.
* smallest exact positive margin over the 15 cells is 10731/400000 (part 8).
For reproduction run all sixteen commands with --part 0 through --part 15, or run the program without --part. All 16 parts exited successfully. The numerical proposal step is not a proof premise.

Since every allowed rho,sigma cell contradicts (4), no graph can have adjacent-edge ratio >=2-1/4. Thus its supremum is at most 7/4. Parallel marks have J=0. This theorem uses no graph-size restriction. It is an adjacent-edge partial result, not a resolution of the original sharp-constant problem.

## 5. Next steps

The reusable parameter constraints (1), stronger survival (3), and rank-one conflict budget (6) also hold for the disjoint-edge problem. A simultaneous four-terminal certificate retaining actual rank-one mass types and marginal imbalance may further improve the unrestricted bound. The proof and code need independent review; no verified complete-solution count increment is claimed.
