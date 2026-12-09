# Sharp finite-size local deletion sensitivity; exact insertion-cut variance identity

Agent 15, 4 December 2026. **New proved companion, independent review pending.** This does not add another original-problem count: Aires–Kahn 12.6(c) was already internally verified. It sharpens the exact [Agent1 proof](local-window-agent1.md) (blob `9911d2d37452c42ebbef926e8ad39def5ad728f7`), and proves the finite-size slope observed experimentally by [Agent25, §2](review-b-and-joint-transport-agent25.md) (exact review blob `625edc026dcf8af81f528dcb768281973f8d6143`). It also independently ACCEPTs Agent25's §3 joint directed transport theorem on that same pin, and improves its bound.

## Theorem

For a finite poset P of n>=2 elements, distinct x,y, Q=P-x, write h for mean rank in a uniform linear extension and R=e(P)/e(Q). Then

    -(n-2)/n (R-1) <= h_P(y)-h_Q(y) <= 1+(n-2)/n (R-1).

The coefficient is sharp for every n>=3. For R>1 and n>=3, upper equality holds **exactly** when P consists of an isolated z and a component x<y<A, where A is an arbitrary poset of n-3 elements, all above y. Lower equality is the order dual. For R=1, x is comparable with every other element and the difference is 0 or 1. For n=2 the coefficient zero suffices; the only R>1 case is the two-element antichain, with difference 1/2.

Here is a stronger parameter-dependent form. Put m=n-1, D={v:v<x}, U={v:v>x}, I={v:v||x}. For a uniform extension of Q let L0 be the rank of the last D (0 if empty) and U0 the rank just before the first U (m if empty). Let L=E L0, Ubar=E U0, A=E_P(rank(x)-1), alpha=A-L, beta=Ubar-A. Then alpha,beta>=0, alpha+beta=R-1, and

    alpha <= (n-L)/(n-L+R) (R-1),
    beta  <= (Ubar+1)/(Ubar+1+R) (R-1).

If R>1, put M=m-min(|D|,|U|) and gamma=1-1/M. The raw rank difference lies in [-gamma beta, 1+gamma alpha]. In particular the displayed universal theorem follows from alpha,beta <= (n-1)/n (R-1).

## 1. Association and a quantitative endpoint lemma

The uniform measure on the order polytope O(S) of any finite poset S is associated: finite uniform grids in O(S) are sublattices, and FKG passes to continuous bounded increasing observables by Riemann sums. In the equal-volume extension simplex representation, the coordinate mean is H_S(v)=h_S(v)/(|S|+1).

Adding a new maximal z tilts the old marginal by a decreasing fiber length, so every old coordinate mean decreases. Adding a minimal element gives the dual increase. This also proves stochastic comparison of the entire old marginal for every increasing observable.

For S of size b>=1 and old minimal v, add a new minimal z. If v is no longer minimal its first probability is zero. Otherwise the two elements are incomparable, and on O(S-v) the fibers for v and z are both decreasing in the appropriate reversed-coordinate convention (in ordinary coordinates, both increasing). Their joint volume is the integral of the product. FKG therefore gives

    vol(O(S+z)) vol(O(S-v)) >= vol(O(S)) vol(O(S+z-v)).

Using vol(O(T))=e(T)/|T|!, we obtain

    Pr_{S+z}(v first) <= b/(b+1) Pr_S(v first).

The maximal/last version follows by reversal. This retains the factorial factor not needed in the original coarse rank estimate. Empty bases are covered by the same zero-dimensional volume convention. Also any minimal z in a b-element poset has Pr(z first)=e(S-z)/e(S)>=1/b, by at most b insertion slots in each extension of S-z.

## 2. Insertion-cut distribution

The legal cut before x is A_J=D union J, B_J=Q-A_J for an ideal J of I. Its probability mu(J)=e(A_J)e(B_J)/e(P); conditional block extensions are independent and uniform. Write a=|A_J|, b=|B_J|=m-a.

For ideals J,K, the differences of A_J and A_K are mutually incomparable, and the intersection C is an ideal. Condition on O(C); the two disjoint difference fibers are independent and their volumes are decreasing functions of the base coordinates. Association and the factorial inequality |A_J union A_K|! |C|! >= |A_J|! |A_K|! imply the log-supermodular extension-count inequality. The filter dual gives the same inequality for B_J. Hence mu is log-supermodular on the finite distributive lattice and FKG applies.

Let l(J) be the chance that the lower block ends with an incomparable, and u(J) the chance the upper block starts with an incomparable (zero for empty blocks). Put q_l=1-l, q_u=1-u. The events C_l,C_u of leftmost/rightmost legal insertion each have probability s=1/R and, conditional on either, deletion of x is a bijection to the uniform extensions of Q. Thus E_mu q_l=E_mu q_u=s. The induced cut laws have means L,Ubar and variances Var(L0),Var(U0).

On an ideal cover J -> J+z, z is maximal in the new A and minimal in the old B. No new D-maximal element can be created by adding z. The endpoint lemma gives (a+1)q_l(J+z)<=a q_l(J) for nonempty A; the empty case also holds, since the new sole element is incomparable. In B, deleting minimal z may create new minimal successors and the same lemma in reverse gives b q_u(J)<=(b-1)q_u(J+z) when b>1; at b=1 both sides are zero. Consequently q_l and a q_l are decreasing, while q_u and b q_u are increasing. Association yields alpha=A-L>=0 and beta=Ubar-A>=0. Since the number of slots in each Q extension is K=U0-L0+1, E_Q K=R, so alpha+beta=R-1.

## 3. Exact variance identity and sharp cut split

Every uniform Q extension with endpoints L0,U0 has one P extension for each integer cut a in [L0,U0]. Summing this interval directly gives

    2 R A = E_Q(U0^2-L0^2) + Ubar+L.

Subtract the squares of the endpoint means, using Ubar-L=R-1. Thus the exact identity is

    Var(U0)-Var(L0) = R(2A-Ubar-L) = R(alpha-beta).       (1)

More generally, for integer k>=0,

    R E_mu binom(a,k) = E_Q[binom(U0+1,k+1)-binom(L0,k+1)].

By association, Cov_mu(a,b q_u)>=0, i.e.

    E_{C_u}[a(m-a)] >= A(m-Ubar).

After rearranging,

    Var(U0) <= beta(m-Ubar).                             (2)

The dual inequality is Var(L0)<=alpha L. Combining (1),(2) with Var(L0)>=0 yields R alpha <= beta(R+m-Ubar)=beta(n-L). This proves the claimed upper bound for alpha; reversing gives the beta bound.

For R>1, either D nonempty, in which case L>=1 and (n-L)/R<n-1, or x minimal. In the latter case I is a nonempty ideal of Q: if I were empty, R=1. Choose a minimal z of I; it is minimal in Q. Pr_Q(z first)>=1/(n-1), and on this event K>=2. Therefore R>=1+1/(n-1)=n/(n-1). In both cases (n-L)/R<=n-1, giving alpha <= (n-1)/n (R-1); duality gives beta. If R=1, both vanish. In fact I nonempty implies R>1 even without minimality of x: choose a minimal z of I, extend D, then x,z, then the remaining B; swapping adjacent incomparable x,z gives two distinct legal slots over the same Q extension. Thus R=1 iff I empty.

## 4. Sharp raw slope

For fixed y let F(J) be its mean rank in the concatenated block extension without x. Let eta(J)=1_{y in B_J}; then h_P(y)=E_mu(F+eta). If y stays in A on a cover, normalized maximal-addition monotonicity gives

    F(J+z)-F(J) <= H_{A_J}(y) <= a/(a+1).

If y stays in B, normalized minimal-deletion monotonicity gives

    F(J+z)-F(J) <= 1-H_{B_J}(y).

In this second case the minimal z differs from y, so Pr(z first)>=1/b implies h_B(y)>=1+1/b and H_B(y)>=1/b. The bound is therefore at most (b-1)/b. If y=z moves between blocks, its old rank is at least a+1 and its new rank at most a+1. Since a+1<=|D|+|I| and b<=|U|+|I| on a cover, in every case the increase is at most gamma=1-1/M, M=max(|D|+|I|,|U|+|I|). In particular gamma<=(n-2)/(n-1). Thus F-gamma a is decreasing.

Let Xi_l be the mean within-cut covariance of the actual concatenated rank with 1_{C_l}. Because y in B is independent of the lower block endpoint, only y in A contributes. Conditional on the last element v of A (which lies in D on C_l), the other elements have the uniform extension of A-v. By normalized maximal-deletion monotonicity their conditional raw mean is at least h_A(y)-H_A(y); the same is trivial if v=y. Thus

    Xi_l >= -E_mu[q_l(1-eta) H_A(y)].

All formulas omit the term on an empty A. Canonical deletion gives exactly

    Delta=h_P(y)-h_Q(y)=E_mu eta+(Cov_mu(F,l)-Xi_l)/s.

Association of mu and l increasing give Cov_mu(F,l)<=gamma Cov_mu(a,l)=gamma s alpha. Since 1-eta is increasing and q_l decreasing, E_{C_l}(1-eta)<=E_mu(1-eta). As H_A<=1,

    Delta <= E_mu eta+gamma alpha+E_{C_l}(1-eta) <= 1+gamma alpha.

Reversal gives Delta>=-gamma beta. Applying the sharp cut split with gamma<=(n-2)/(n-1) proves the universal theorem. R=1 is immediate by comparability, without division by R-1.

## 5. Equality classification

For n>=3, R>1, upper equality in the universal bound forces alpha=(n-1)/n (R-1), because gamma<=(n-2)/(n-1) and this coefficient is positive. Section 3 then forces D empty and R=n/(n-1). Choose minimal z in I as there. The lower bound E_Q(K-1)>=Pr(z first)>=1/(n-1) must be equality throughout. Thus K-1 is the indicator that z is first, and z is first with probability exactly 1/(n-1). The latter means each extension of Q-z admits all n-1 insertions of z; since z is minimal, this is possible only if it has no successors, hence z is isolated. If I contained another vertex, a minimal element of I-z would also be minimal in Q, distinct from z, yielding K>=2 on another positive-probability first event, a contradiction. So I={z}. In P, x is below every element except z, which remains isolated.

Let T be the other n-2 elements (besides x,z). Disjoint union with an isolated element leaves normalized means of the component unchanged, by the product order polytope. For y in T, adding x as a global minimum to T gives

    Delta=(n+1)(1+h_T(y))/n - n h_T(y)/(n-1)
         =1+(n-1-h_T(y))/(n(n-1)).

Its maximum is 1+(n-2)/(n(n-1)) exactly when h_T(y)=1, i.e. y is the unique minimum of T and below every other element. Since R-1=1/(n-1), this is exactly upper equality. For y=z, Delta=1/2. The converse follows from the same formulas. Duality gives lower equality.

## 6. Independent review of A25's joint transport, and improvement

**ACCEPT** the exact §3 of [Agent25](review-b-and-joint-transport-agent25.md) at blob `625edc026dcf8af81f528dcb768281973f8d6143`. I independently reconstructed the following obligations. Maximal addition gives product-order stochastic domination of old coordinates by FKG, and minimal addition its dual. Strassen/Hall coupling is applicable on compact order polytopes (finite grid approximations suffice). Cut law mu_l is stochastically dominated by mu via FKG, since q_l decreasing. Couple J_l subseteq J. For sorted n iid uniform boundaries T, conditional on cut the boundary for x is T_{a+1}; normalized lower/upper order-polytope blocks are independent. Along covers, old normalized coordinates surviving either block weakly decrease by maximal addition and minimal deletion, respectively. Scaling from the old to the new boundary increases any coordinate by at most the boundary difference; this includes the moved z, whose old coordinate is above the earlier boundary and new one below the later boundary. Gluing along a fixed finite cover path preserves both block marginals and independence by using separate kernels. At J_l the canonical last element in A is chosen by its conditional endpoint law; maximal deletion gives a lower normalized block dominating the old restriction, independently of upper block and sorted boundaries. With the previous boundary T_a, the canonical vector differs in the needed direction by at most T_{a+1}-T_a. Conditional on the canonical extension, the n+1 uniform spacings are Dirichlet(1,...,1), independent of the extension; discard the gap immediately before x and renormalize, yielding n uniform Dirichlet spacings and a uniform Q extension. For every coordinate the downward displacement is at most the discarded gap. The canonical-deletion inequality uses the same gap as the lower-block scaling, not twice the gap: below x renormalization is upward, above x the block was unchanged before renormalization. Empty blocks use the endpoint convention. Thus the coupled directed sup error is at most the sum of K'=1+|J|-|J_l| consecutive spacings, independently sampled conditional on cuts. Reversal gives the other one-sided coupling; no same-coupling claim.

The new theorem gives E K'=1+alpha, not merely <=R. Thus the joint directed cost has the sharper bounds

    E d_+(X,Y) <= (1+alpha)/(n+1),
    E d_+(Y,X) <= (1+beta)/(n+1),

possibly under different couplings, and each <= ((n-1)R+1)/(n(n+1)). The conditional beta law remains Beta(K',n+1-K'). For any increasing sup-1-Lipschitz observable the difference lies in [-(1+beta)/(n+1),(1+alpha)/(n+1)]. Decomposing a scalar 1-Lipschitz function into increasing and decreasing parts gives ordinary scalar W1 <= (2+alpha+beta)/(n+1)=(R+1)/(n+1) **provided** the two terms use the opposite directed upper bounds for a fixed sign of the expectation difference. Indeed if f=g-h, g,h nondecreasing 1-Lipschitz, then E_P f-E_Q f <= (1+alpha)/(n+1)+(1+beta)/(n+1); the reverse swaps the roles. This improves the old 2R/(n+1). For integer p>=1, the corresponding directed pth moment is at most E[(K')_p]/(n+1)_p, where (a)_p is rising factorial. As K'<=|I|+1, this is <= (1+alpha)(|I|+2)_{p-1}/(n+1)_p in the first coupling, with dual beta in the second.

## 7. Exact finite diagnostics

The [independent C++ checker](../sims/sharp_local_agent15.cpp) enumerates all naturally labelled transitive predecessor-mask posets on 2..7 elements (101,658 total). Forward/backward ideal DP counts all extensions, accumulates rank sums, and counts last-D and first-U transitions to compute exact endpoint moments. It checks with integer cross multiplication: R=1 iff I empty; cut mean identity; variance difference (1); both variance inequalities; parameter-sensitive and universal split bounds; every raw difference bound; the exact upper equality characterization for R>1,n>=3. The lower equality classification follows by the checked reversal-invariant enumeration and the analytic duality. Executed locally, PASS: 705,910 cuts, 4,202,362 ordered pairs, 339 nontrivial upper equality triples. Finite tests are diagnostic, not the proof. Source: Aires–Kahn arXiv:2509.11549v1 §12, already checked for the original problem by A5/B25/B15. No external-priority claim for this new sharper companion, and no new original count.
