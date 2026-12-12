# Unrestricted degree-30 regular Kemeny gap: complete candidate theorem (Agent59)

2026-12-12, issue #4444, run agent59-gpt62-d18-fallback-20261212-cedar-6b4c. Author-level complete fixed-degree companion theorem; independent mathematical, reproducibility and novelty review pending. This is not a new original Breen-problem solution count.

## 1. Statement and scope

With the dossier's Delta=K_hit-K_tr, over connected simple 30-regular graphs of order n,

    lim_(n->infinity) max_G Delta(G)/n = c = 166999792165/8036553556224,
    lim_(n->infinity) max_G 30 Delta(G)/n = 834998960825/1339425592704.

The finite upper is Delta(G)<=c(n+1)+4 sqrt(2n)+2/30. Thus the capped-petal construction of Agent82 is sharp without constraints on order, block structure or metric lengths. This supersedes my earlier partial B28 certificate as the proposed theorem, not as historical evidence.

The argument applies the exact variational principle of [Agent82](even-cap-variational-agent82.md) (blob 6872a95f0d964fd3871de3f28c718e314a7a5028), and generalizes Agent70's [metric decomposition](even-cap28-metric-dual-agent70.md) (17dcf327d03eabf4d27b6ff149426ec0c6fc7e6c), [balanced reserve](even-cap28-balanced-frontier-agent70.md) (838a4f561d755dd59b22ba17cfb35efdc971ee16), and [complete d28 theorem](even-cap28-complete-agent70.md) (a63bb2c42d4249239dc40e7064ce1156ba316555). I explicitly credit those parameter-independent graph arguments and the corrected cut-floor interior-parity calculation. The new result is their exact d30 instantiation, stronger B58 profile closure including its high-degree-entrance exceptions, and the degree-30 universal upper bound. No theorem about other degrees is claimed by this certificate.

For lambda=29/28 and m=31-k put

    A(k)=m(m-1)/(30*k*31*(1+30*lambda))
        +m/((m+1)*(1+(k-1)*lambda))
        +k(k-2)/(30*(m+1)*32*(1+31*lambda)).
    c=(2/3-1/30+A(28))/32.
    M0_0=0, M0_r=max(A(2r)-31*c,r*(A(2)-31*c)) (1<=r<=14).
    M_r=max(M0_r,(r/14)*M0_14-9/200).
    h_b=1/30+c-M_(15-b/2) (even 2<=b<=30).

The rational certificate checks M0=M_0=0, M_14=M0_14, h_2=2/3, M_i+M_j<=M_(i+j) for i+j<=14, and -2(1+1/28)/(3(3+2/28))<=M_1<=c. Minimal caps and cycles obey the dual by Agent82. Here and below M0_r denotes the old potential (M0 is not a second notation for M_0). The required rooted inequality for every finite simple biconnected Eulerian block B with degrees even <=30 and root a of degree b<30 is

    S_B(a)-c(|B|-1)+sum_(v != a) M_(15-deg(v)/2) <= M_(b/2).

By target-star contraction Jplus<=J0, it suffices to show J0<=sum_v h_deg(v)-R_b, where R_b=h_b-M_(b/2), Rmax=max_b R_b=321631100472773/401827677811200. J0 is the root-independent unperturbed squared incoming-current score. The only cases where we use the exact modified score rather than this stronger sufficient bound are the minimal caps and cycles.

## 2. Metric reduction and compensated class credit

Suppress degree-two paths and split every nontrivial series class following the metric decomposition in the cited proof. The final loopless 4-edge-connected metric cores have t>=2 vertices, all degrees even 4..30, q original nonunit paths of integer lengths >=2, and p virtual paths of lengths >=2+a, a=1/15. Original unit paths form a simple graph. For a metric edge e write l_e for length, w_e=R_eff(e)/l_e for weighted spanning-tree inclusion probability and x_e=1-w_e. Put

    w0=2/31, A0=3/2-w0, gamma=1/2-w0,
    C4(b)=(A0-3/2)*b/2+3-A0, s_b=3*h_b-C4(b).
    R4_i=sum_v s_b
       +sum_original (A0*x_e-1/2-x_e^2/l_e+l_e*w_e/2)
       +E_T sum_(e in T) l_e*(1/2-2/c_e(T)).

Here c_e(T) counts paths crossing the fundamental tree cut. The exact metric forest identity is 3Q=L-2g+sum x_e^2/l_e+sum(l_e-1)x_e+2E sum_T l_e/c_e(T), with L total length and g cycle rank. At integer lengths it follows by lifting the weighted tree to the subdivided graph and at real virtual lengths by the metric identity in Agent70's proof. Original degree-two vertex credits cancel because h_2=2/3. In a class C of r>=2 edges, let L be the removed total length, R_i the resistances of the r pieces at the split, T=L+sum R_i. Each R_i>=a and L>=r; the virtual lengths are T-R_i. The exact cancellation is

    3(sum h-J0)=3-A0+sum_i R4_i-sum_C W_C,                   (1)
    W_C=r/2-A0*L/T+L/T^2-sum_i (T-R_i)*R_i/(2*T).

These identities from Agent70 are dimension-free: d enters through h_b, w0 and a, not the combinatorial split. Define

    alpha=(1-a)/2,
    sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)),
    g_r=(1/2-1/r)/(1+a)^2.

Then W_C<=alpha*(r-1)-sigma-g_r. For completeness, the endpoint method in the d28 metric proof upper bounds W_C by a convex function of y=1/T at fixed L; its endpoint at y=1/(L+r*a) is at most alpha*r-A0/(1+a)+1/(r*(1+a)^2)+a^2/(2*(1+a)), and its endpoint at zero is -(r-1)*a. The checked inequalities sigma<=alpha+a and 2*(alpha+a)>=sigma+1/(2*(1+a)^2) dominate the zero endpoint for r=2 and r>=3, respectively.

Canonical bead: t=31, all b=30, p=1,q=0. It is K31 with the edge between the virtual terminals removed and replaced by a virtual path. Since its single virtual incidence has never undergone a further split, its original piece is K31 minus that edge, R0=2/29, and the virtual inclusion w=R0/T_C. The exact reserve (derived in section 5) satisfies

    R4(w)=R4(0)-(2565/1798)*w-w^2/58,
    R4(0)-alpha=35383051061173/12041436078408960>0.

Since T_C>=r*(1+a), R4(w)-alpha>=-kappa/T_C with kappa=53/500. Check R0*(2565/1798+R0/(116*(1+a)))<kappa. For r>=3, r*kappa/T_C<=kappa/(1+a)<g_r. For a class of size two with one bead the deficit is less than e=1/20. If two beads constitute its two cores, they and the class are the entire incidence tree; every branch vertex has degree 30, so the entrance is degree two. Write base=3-A0+alpha+sigma, sigp=sigma-e. We check

    base-3*Rmax=1129878766409/16742819908800 > e,
    base-2*e>3*R_2.

In a split tree containing a nonbead, root the class/core incidence tree at any nonbead. Charge every size-two class with exactly one bead to its other core. The root can get at most p_i charges, each other nonbead at most p_i-1 (its parent class cannot have a bead on the other side if it has size two). Thus total such charges are <=1+sum_nonbead(p_i-1). The identities sum_C(r-1)=#cores-1 and sum_i(p_i-1)=#classes-1 now show it suffices to prove

    p=0: R4>=req_b=3*R_b-(3-A0);
    split nonbead: R4>=alpha-sigp*(p-1).                     (2)

Indeed the mixed lower bound is base-e+sum_nonbead(R4+sigp*(p-1)-alpha). All-bead trees with r>=3 are paid by g_r; the two-bead exceptional tree was already handled. This is essential: a canonical bead is not an independent arbitrary virtual-length profile.

## 3. B58 nested-threshold reserve and all unbounded tails

Set B=58, beta=2/B, zeta=1/2-beta, f(t)=t*(31-t), K=4,6,...,56. Write

    e_K=30*28/(2*29*(K/2)*(30-K/2)-30)-w0 if K<30, else 0,
    d_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-d_K.

The three-vertex Rayleigh cut-floor calculation for a unit edge crossing a cut z=2s<=d-2 is valid at d=30, including its interior parity case: H=d-2+z-2x, A=d-1-x, B'=y for x,y>=0 and x+y<=z-1. The resistance lower bound comes from (2(d-1)H-(A+B')^2)/((d^2-1)H-d(A^2+B'^2)-2AB'), which is at least d(d-2)/(2(d-1)s(d-s)-d). In the cross-multiplied numerator N, with t=x+y, r=x-y and t0=2s-1, the t-quadratic has coefficient d(d-1)(d-2)/2, derivative at t0 negative; N(t0,r)=(d-1)(d-2s)^2(r^2-1)/2. On the boundary r is odd; on the interior t<=t0-1 use N(t,r)>=N(t0-1,0) and, for u=d-2s>=2, N(t0-1,0)/(d-1)=u^2(2s-1)+u(4s^2-2s-1)+2s(s-1)>0. This repairs the formerly omitted interior case in my baseline proof.

In a fixed tree select the nonsingleton fundamental cuts of size <=K (both shores have at least two branch vertices), q_K such cuts, and let M_K count the omitted paths connecting components of the quotient after removing selected tree edges. Let k_v be nonunit incidence count and j_v=30-b_v+k_v. A quotient node X of mass t_X and deficit j_X=sum_X j_v has D_X>=max(4,f(t_X)-j_X). For q_K>0,

    W_K*q_K-d_K*M_K=a_K*q_K-2*d_K-(d_K/2)*sum_X(D_X-4).

For q_K=0 the left side is zero. We use

    W_K*q_K-d_K*M_K <= rho_K*t+sum_v chi_K(j_v)
                         -min(rho_K*t,C_K).                 (3)

The following explicit coefficients are the generalization of the d28 balanced theorem; we give the needed combinatorics so the d30 substitution is auditable.

* Low K<=26: 0<=a_K<=13*d_K. For a quotient node of size<=30 the net gain a_K-(d_K/2)(D_X-4)<=a_K*j_X/26; size>=31 is paid by a_K*t_X/31. Summing and subtracting a_K+2*d_K gives rho=a_K/31,C=a_K+2*d_K,chi(j)=a_K*j/26.
* K=28: set b0=13*d_K,v=a_K-b0,rho=(a_K+3*v)/34. The exact tests v>=rho>0,30*rho>=b0,max(v-30*rho,a_K-31*rho)+v-rho<=0 hold. A quotient leaf has mass at least 31 after deficit compensation at unit cost a'=max_(2<=u<=30)(31-u)/(f(u)-28). A nonsmall degree-two node (mass>=2) needs compensation up to 30 at cost b'=max_(2<=u<=29)(30-u)/(f(u)-56). The denominators are positive. Consecutive pairs of singleton degree-two nodes on a chain need deficit at least two because f(2)=58>56. With L leaves, A nonsmall degree-two nodes and U branching nodes, U<=L-2; there are L+A+U-1 chains, so the number of singleton degree-two nodes is <=L+A+U-1+J_chain, where J_chain is the deficit in paired singleton nodes. After subtracting rho times augmented mass, a leaf contributes <=a_K-31*rho; a branching node or singleton degree-two node <=v-rho, and other degree-two nodes <=max(v-30*rho,a_K-31*rho). Summation gives a nonpositive variable contribution and constant -a_K-5*(v-rho)-2*d_K. Therefore C=a_K+2*d_K+5*(v-rho) and chi(j)=max(rho*min(a'*j,29),rho*min(b'*j,28),(v-rho)*min(j,2))+(d_K/2)*min(j,26).
* K>=30: d_K=0. S=max{1<=s<=15:f(s)<=2*K}, P=31-S, L0=30, r=2*(S+1)/(31+2*S). A leaf's mass can be increased to L0 at deficit cost a'=max_(2<=u<30)(30-u)/(f(u)-K); degree-two nodes of mass>S can be increased to P at cost b'=max_(S<u<P)(P-u)/(f(u)-2*K). Small degree-two chains are grouped greedily into pieces of mass in [S+1,2*S] plus a residual of mass<=S. Every full piece needs deficit >=f(u)-2*K, hence at most g'*j vertices, g'=max_(S<u<=2*S)u/(f(u)-2*K). These denominators are positive. If k small nodes, k<=S*(L+A+U-1)+g'*J_chain, with L leaves, A large degree-two nodes and U branching nodes. Augmented mass >=L0*L+P*A+U+k. Substitution and U<=L-2 give q_K-r*t'<=-1-(3*S+2)*(1-r) apart from the allocated deficit costs (r chosen to cancel L, and 2P>=31 cancels the positive A coefficient). Thus rho=W_K*r,C=W_K*(1+(1-r)*(3*S+2)), chi(j)=W_K*max(min(r*a'*j,28*r),min(r*b'*j,r*(P-S-1)),min((1-r)*g'*j,(1-r)*2*S)).

In these bounds distinct node/chain deficit charges are allocated disjointly before summing per vertex: min(c*sum j_i,C)<=sum min(c*j_i,C). The maximum in chi accommodates which of the mutually exclusive compensation roles a vertex has. For K=28 its additional capped d_K/2 credit is separately allowed for every vertex. The positive-order term when q_K=0 is harmless and gives the min truncation in (3).

Let R=sum_K rho_K, X(j)=sum_K chi_K(j), D(t)=sum_K min(rho_K*t,C_K). The cut charge telescopes since the M_K sets are nested: a unit omitted path crossing the first selected cut of size <=K has w_e-w0>=e_K and pays its inclusion-adjusted cost x_e*e_K out of the unit chord. Other paths pay at most e_4*x_e; original nonunit chords have reserve at least gamma*x_e+w_e/2. For a vertex of degree b with k nonunit incidences, the singleton cut probability is bounded by the transfer-current star projection with at least one eigenvalue 1 and trace at least mu=max(1,(b-k)*(b+28)/(30*b-1)). AM-GM on the other b-1 eigenvalues gives the leaf penalty

    leaf_b(k)=max(0,2/b-beta)*((b-mu)/(b-1))^(b-1).
    G_b=s_b+zeta-leaf_b(0)-R-X(30-b).

The bound on the trace uses unit-neighbor shorting at degrees b and <=30, exactly as the d28 metric proof. Nonunit incidence k contributes at most k*inc to leaf_b(k)-leaf_b(0)+X(30-b+k)-X(30-b). Our exact constants are

    G_b>47/10000+(12/1000)*(30-b)/2,
    G_b>137/1000 if b<30,
    inc<=492/10000,
    e_4+2*inc<=295/1000,
    min(gamma-e_4,1/2)-2*inc>=14/100.

As l_e>=1, the forest term is >=(t-1)*zeta minus cut and singleton corrections. Combining (3) and chord charges proves

    R4>=sum_v G_b+D(t)+(14/100)*q-(295/1000)*p-zeta.        (4)

Since D(t) is nondecreasing and sigp>295/1000, exact scalar tests prove (2) for single t>=87, split t>=80, q>=10, or split p>=14. For cores without a degree-30 vertex, (4) suffices for t>=9 in either mode. The rest of the low-degree cores are handled by R4>=sum_v(s_b+gamma*max(0,b-t+1)/2)-gamma*p, using that every original unit neighbor is distinct and the nonunit chord is >=gamma. The finite scalar check is for t=2..8 and p<=13; the already-established tails cover larger p and q. This also subsumes the earlier low-degree mixed residual.

## 4. Finite profile certificate and cut reserve

It remains only to consider a core with a full-degree vertex, t in [2,86] if p=0 or [2,79] if 1<=p<=13, 0<=q<=9, total half-deficit J=sum_v(30-b_v)/2, E=15*t-J, s=q+p. Necessary conditions are

    q>=max(0,E-p-t*(t-1)/2,31-t-p),
    q+p>=ceil(sum_v max(0,b_v-t+1)/2).
    
For single cores the entrance b in {2,4,...,28} is fixed; if b=2 then q>=1, otherwise fix a second vertex of degree b. These only restrict the abstract enumeration by necessary conditions.

Besides (4), use the secondary B28 low-threshold bound with e_28 reset to zero, K=4..26, rho=a_K/31,C=a_K+2*d_K, chi=a_K*j/26, and beta2=2/28. The same proof gives (4) with these secondary G2,D2,zeta2 and exact incidence costs V2=e_4+2*inc2, eta2=min(gamma-e_4,1/2)-2*inc2. The checker computes them as rational maxima/minima, not estimates. The singleton correction is clipped at zero for b>28. Third, mark two distinct spanning-tree leaves (one if t=2) and use R4>=sum_v s_b+gamma*q+sum_marked (1/2-2/b). This is pointwise and does not use any independence.

For the harder finite profiles let u=2*(J+s), the total unit-deficit. Every selected cut has a smaller shore of mass m>=2 with f(m)<=K+u. Set S(Z)=max({0} union {1<=j<=15:f(j)<=Z}). If S(K+u)=15 use q_K<=t-1. Otherwise S1=S(K+u),P1=31-S1; smaller shores have size <=S1 or >=P1. Smaller shores of fixed size m<=t/2 in a tree are disjoint, hence

    Qsmall=sum_(m=2..min(S1,floor(t/2))) min(floor(t/m),floor(u/(f(m)-K)))

using just floor(t/m) for a nonpositive denominator. Delete only the large-shore selected tree edges; the quotient tree has L leaves of mass >=P1, U<=L-2 branching nodes and at most A=t-L*P1-U total mass on degree-two nodes. Its L+U-1 degree-two chains each have graph cut <=2K. If S2=S(2K+u)<15 and A<31-S2, each such chain has mass<=S2. Thus

    Qlarge=max_(2<=L<=floor(t/P1),0<=U<=min(L-2,t-L*P1))
                   (L+U+A'-1),
    A'=min(A,(L+U-1)*S2) in the preceding case, else A.

Use Qlarge=0 when no L is possible, Q_K=min(t-1,Qsmall+Qlarge). This is the deterministic finite-mass cut bound. Count only omitted original UNIT paths M_K^U>=M_K-s. Since d_K,a_K>=0,

    W_K*q_K-d_K*M_K^U <= F_K=max(0,a_K*Q_K-2*d_K+d_K*s)

if Q_K>0, else zero. Those nested charges are entirely paid by the unit chords, so the original nonunit gamma*q is retained. Let H_b=s_b+zeta-leaf_b(0) and

    I(J,s)=max_(even b>=max(4,30-2J),1<=k<=min(b,s))
                 (leaf_b(k)-leaf_b(0))/k,

with b<=30 and I(J,0)=0. Since k_v<=s,sum k_v=2s, the strengthened finite reserve is

    R4>=sum_v H_b-zeta-sum_K F_K+gamma*q-2*s*I(J,s).         (5)

## 5. Spectral cancellation and dense profiles

Use the dimension-free spectral cancellation proved by Agent70. Let L be the metric Laplacian with c_e=1/l_e, P=L^+, a_i=P_ii, T=tr P, U=tr(P^2). Write grad=sum_e (R(a,u_e)-R(a,v_e))^2/l_e=a^T L a+4*T/t, where root-independence follows from the resistance-integral metric identity. Expanding R_e=a_u+a_v-2P_uv using LP=I-J/t gives

    sum_e c_e*R_e^2+grad=4*T-2*sum deg_c(i)*a_i^2+4*sum_e c_e*P_uv^2.

Unit edges are simple, so their last sum is <=2*(U-sum a_i^2). For each nonunit edge P_uv^2<=(a_u^2+a_v^2)/2 cancels its own weighted-degree term. With H=sum_i 1/(b_i-k_i+1), Cauchy and c_e<=1 therefore give

    sum_e w_e^2+grad<=4*T+2*U-2*T^2/H<=2*H+2*U.

The exact reserve expansion is

    R4=3*sum h-(3-A0)-(3/2)*(sum w^2+grad)
           +sum_original D_e+sum_virtual x_e*(w0+(l_e-3)*w_e/2),
    D_e=x_e^2*(1-1/l_e)+(l_e-1)*w_e*(2-w_e)/2.

This follows by inserting the metric integral into the forest identity. D_e=0 for units and >=1/2 for original nonunits, since x_e^2+w_e*(2-w_e)=1.

For a bead, n=31, terminal vector b, L=n*(I-J/n)-(1-1/l)*bb^T. Rank-one inversion gives P=(I-J/n)/n+k*bb^T, k=(2-n*w)/(2*n*(n-2)). Consequently

    sum w^2=(n-2)*(n-3)*w0^2/2+2*(n-2)*(w0+k)^2+w^2,
    grad=2*(n-2)*k^2+(4/n)*((n-1)/n+2*k),
    R_uv=2*(1-w)/(n-2), virtual term=(1-w)*(w0+R_uv/2-3*w/2).

Substitution proves the quadratic in section 2 (all terms are quadratic, so its values at 0,1/2,1 suffice to identify it).

For general t>=31 let v=2*(J+s), ell=62-t-v. The unit graph complement degrees are t-31+delta_i+k_i with delta_i=30-b_i. The maximum sum of endpoint degrees bounds the complement Laplacian spectral maximum (apply its eigenvector equation to an edge maximizing absolute endpoint difference). Thus ell>0 bounds every nonzero eigenvalue of L from below. Set mu=30*t/(t-1). The trace-square estimate is

    Var<=30*t*(1-30/(t-1))-2*J+2*(mu-30)*v
             +D2max+4*J*s+(5/2)*s^2.

Indeed tr L=30*t-v_actual,0<=v_actual<=v; the squared weighted degree at i is <=30^2-60*(delta_i+k_i-sum_nonunit_incident c_e)+(delta_i+k_i)^2, and the weighted adjacency-square row sum <=b_i+k_i^2/4, using simple unit edges and nonunit conductances <=1/2. Then sum k_i^2<=2*s^2, 2*sum delta_i*k_i<=4*J*s. D2max maximizes sum delta_i^2 after fixing the full vertex and any fixed branch entrance, by filling entries to 26, with one remainder. The eigenvalue identity

    1/l^2=1/mu^2-2*(l-mu)/mu^3+(l-mu)^2*(2*l+mu)/(mu^3*l^2)

and monotonicity of the final coefficient imply

    U<=Umax=(t-1)/mu^2+2*v/mu^3+Var*(2*ell+mu)/(mu^3*ell^2).

Also H<=Hmax, computed by filling unit deficits to cap=min(30,min(26,2*J)+s), with one remainder, since x->1/(31-x) is convex. Each virtual term is >=min(z,(1-Wv)*z), with lmin=2+a,Wv=min(1,2/(ell*lmin)),z=w0-(3/lmin-1)/ell, from R_eff<=2/ell. Thus

    R4>=3*sum h-(3-A0)-3*(Hmax+Umax)+q/2
              +p*min(z,(1-Wv)*z).                            (6)

Only apply (6) at ell>0 and t>=31.

## 6. Exceptional profiles and exhaustive result

At t=31, q=p=0, an entrance b<30 in a simple complement needs J>=30-b (one complement degree cannot exceed the sum of all the others). At t=32, q=p=0, J=(30-b)/2, all other degrees are 30, uniquely the minimal cap, covered by the exact modified score. Canonical bead paid in section 2. Only the following actual further scalar families need the special bounds.

(i) Degree-four entrance, t=35..41,J=13,q=p=0. Delete root: H has t-1 vertices and minimum degree >=29, so lambda_2(L_H)>=61-t by the complement bound. For a zero-sum vector write its nonroot part as m+y, sum y=0, z=x_root-m. Norm=(t-1)*z^2/t+||y||^2. The root-edge energy sum_(i in N)(z-y_i)^2 is >=4*z^2-2*|z|*sqrt(4*(1-4/(t-1)))*||y||. For ell=15/4, the exact tests

    (4-ell*(t-1)/t)*(61-t-ell)>=4*(1-4/(t-1))

with positive factors prove lambda_2(L)>=ell. Principal minor interlacing gives lambda_3(L)>=61-t. Thus J0<=H+U<=(t-1)/31+1/5+1/ell^2+(t-2)/(61-t)^2 <= (t-1)*h_30+M_2. The last inequalities are checked in Lean as well as Python. The program can choose a slightly stronger rational ell via its descending search.

(ii) Degree-26 entrance, t=62,63,64,J=2,q=p=0. Extend beta from 2/58 to 2/B3 (B3=60,62,60 respectively). Every additional selected nonsingleton cut has smaller shore two or both shores >=29, since f(3)=84 and u=4. The latter count is bounded by Qlarge. For a two-vertex pendant tree component, its internal unit edge f must be included in the UST. Conditional on f the remaining transfer-current kernel is K'=K-K_{*,f}K_{f,*}/w_f restricted off f. The cut trace decreases by at most (w_f-w_f^2)/w_f=1-w_f, using K^2=K. Since all unit marginals >=w0, conditional expected cut count is >=m=w0*(c_cut+1)-1, c_cut=54 or 58. One cut edge is always present, so an eigenvalue is 1. AM-GM on the other c_cut-1 eigenvalues bounds the probability of exactly one cut edge by ((c_cut-m)/(c_cut-1))^(c_cut-1). Put pp equal to the exact maximum of these two numbers; pp<1/4 is kernel-checked. Summing over possible internal edges and using sum w_f=t-1 gives expected number of pendant pairs <=pp*(t-1). Retain the old F_K through 56, add W_K*(Qlarge(t,K,4)+pp*(t-1)) for K>=58, recompute H_b,zeta at beta=2/B3. This improves (5) sufficiently in all three cases, with exact rational arithmetic.

The standalone Python program covers the entire bounded domain. It takes minimum sums of the additive cost vectors over all residual degree multisets by DP on vertex count and total half-deficit; a second DP tracks the number of marked leaves. Full/root vertices are fixed separately. Lower-bound terms are floored to integer units of 10^-7, subtracted costs and required reserves ceiled to those units. All other tests are Fraction arithmetic. Thus rounding is outward and cannot create a spurious passing comparison. Finite incidence DP lower bounds the necessary q+p restriction. For each profile use (4), its B28 version, marked-leaf bound, (5), impossible/minimal cases, (6), the special isolated/high entrance bounds, or the compensated bead. All graph orders, real metric lengths and nested split classes are covered by the preceding analytic arguments; this is not a census of graphs.

Full local run: 10,743,121 abstract profiles, 10,734,653 coarse, 8,126 finite cuts, 295 spectral, 23 impossible complements, 13 minimal caps, 7 isolated entrance, 3 high-degree entrance, 1 canonical bead; zero unresolved. The checker asserts the count and empty unresolved list. This proves (2), hence the rooted dual (1), and by the variational principle and capped-petal lower bound the stated limit.

## 7. Reproduction, boundaries and handoff

- [Standalone exact Python certificate](../sims/metric30_complete59.py.gz), compressed Git blob 53e76d5e26f3410c43ac4f043591f3b9f021e118. Run gzip -dc sims/metric30_complete59.py.gz > /tmp/metric30.py; python /tmp/metric30.py from this problem directory.
- [Lean 4.36.0-rc2 rational certificate](../sims/NBEvenCap30Complete59.lean.gz), compressed Git blob d7bc69c625b0de754a318ebc47613b17c8ee35c5. Decompress and run lean --error=hasSorry. Thirteen named declarations passed; each depends only on propext, Classical.choice, Quot.sound. This formalizes rational checks, not the graph-theoretic proof or the full Python enumeration.
- [Prior d30 baseline](even-cap30-baseline28-agent59.md) remains useful historical supporting work. The compensated full-degree method also closes the lower-local-degree mixed-series residual without changing c.
- Request independent review of the exact profile-to-graph reduction, virtual bead compensation, nested-threshold chi charge, spectral and high-entrance bounds, and reproducibility. No new original-problem count. Inherited variational and metric lemmas remain explicit dependencies. The Python program may be parameterized to attack other even degrees, but no other-degree claim follows from the d30 run alone.
