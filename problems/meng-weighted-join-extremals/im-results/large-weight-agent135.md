# Complete large-weight extremizers (Agent 135)

**Scope:** author-level partial solution to Meng–Zhang–Zhang, arXiv:2612.16427v1, Problem 5.1. Independent review requested; arbitrary intermediate weights remain open. No original verified-problem count change.

## Theorem

Fix integers 1<=a<=b. For every sufficiently large finite internal weight tau, the unique maximizing graph pair up to isomorphism and simultaneous complement is

- (empty_a, K_b) if a>floor(b/3);
- (empty_a, K_k plus b-k isolates), k=ceil(2b/3), otherwise.

For b>=3 the maximum is tau*L+C/tau+O(tau^(-3)), with L and C specified below. In particular at the previously ambiguous leading-order boundary b=3m+2,a=m+1, the complete–empty pair wins, although its leading term is tied by two distinct unweighted split-graph sizes. The strict complete–empty leading-gap regime follows already from source Theorem 4.5; the boundary resolution and entire split-dominated regime (smaller graph, orientation and tied split sizes) are new. No uniform-in-order cutoff is claimed.

## 1. Leading term and equality families

Set gamma=1/tau and M_gamma=W_tau/tau=diag(A(G),A(H))+gamma*[0 J; J^T 0]. The source's Theorem 4.4 gives L(G,H)=max(rho(G),rho(H))+max(rho(Gbar),rho(Hbar)). If both selected maxima come from one block then the sum is at most that block's unweighted NG maximum nu_n; otherwise it is at most a+b-2, with equality only if the two selected graphs are complete. Hence max L=max(nu_a,nu_b,a+b-2). Also nu_n is strictly increasing: append an isolated vertex to an extremizer, which leaves its spectral radius unchanged and strictly increases the complement spectral radius (append a sufficiently small positive coordinate to a nonnegative top unit eigenvector and use the Rayleigh quotient).

Use Cheng–Weng, arXiv:2506.11401v1, Conjecture 1.1 proved in Section 7, for the exact NG equality families. For b>=3, up to complement, H=K_k plus isolates, k=ceil(2b/3), and additionally k=2m+1 when b=3m+2. With l=b-k set lambda=k-1 and mu=(l-1+sqrt((l-1)^2+4lk))/2, the positive root of mu^2-(l-1)mu-lk=0. Thus nu_b=lambda+mu.

- b=3m: k=2m,l=m, lambda=2m-1 and 2m-1<mu<2m, by polynomial substitution; 4m-2<nu_b<4m-1.
- b=3m+1: k=2m+1,l=m, lambda=2m and 2m-1<mu<2m; 4m-1<nu_b<4m.
- b=3m+2: k1=2m+2,l1=m gives (lambda1,mu1)=(2m+1,2m); k2=2m+1,l2=m+1 gives (lambda2,mu2)=(2m,2m+1). Here nu_b=4m+1.

Consequently nu_b>a+b-2 iff a<=floor(b/3); equality only when b=3m+2,a=m+1. If a+b-2>nu_b the theorem follows by the strict leading gap and finiteness. Otherwise the only additional leading-optimal families have both maxima from H, and H one of the specified NG extremizers. Both rho(H) and rho(Hbar) are strictly larger than c=a-1: each is strictly below b-1 and their sum >=a+b-2. This also handles the leading-order tie. For a=b>=3, a+b-2>nu_b by the same comparisons. Cases b<=2 follow directly or from the source balanced theorem.

## 2. Sharp coronal interpolation

For an a-vertex graph G let c=a-1, and p be its edge density (a>=2). For z>c,

    Gamma_G(z)=1^T(zI-A(G))^-1 1 <= (1-p)*a/z+p*a/(z-c),

with equality exactly for empty and complete graphs. Indeed w_j=1^T A^j 1 counts ordered walks of length j. We have w_0=a, w_1=acp and w_(j+1)<=c*w_j by counting extensions. Hence w_j<=acp*c^(j-1) for j>=1. Sum the convergent resolvent series to get the claimed bound a/z+acp/[z(z-c)]. If G is nonempty and noncomplete, some vertex degree satisfies 0<d<c: otherwise a vertex of positive degree is universal, all degrees are positive, and completeness follows. Thus w_2=sum d_v^2<c*sum d_v=c*w_1, so the bound is strict. In fact the deficit in Gamma is at least sum_v d_v(c-d_v)/z^3. If a=1 the unique coronal is 1/z.

## 3. Perturbation coefficients and smaller graph

In the split-dominated leading families, both top eigenvalues come strictly from H (or Hbar). They are simple: k-1>0 is simple on K_k and isolates have eigenvalue zero; Hbar is connected. Let v be the unit nonnegative eigenvector for the dominating eigenvalue z. At gamma=0 the eigenvector is (0,v). The first derivative of the eigenvalue vanishes, and its first-order eigenvector correction in G is (zI-A(G))^-1 1*(1^T v), so its gamma^2 coefficient is exactly (1^T v)^2*Gamma_G(z). Conjugation by diag(-I_a,I_b) changes gamma to -gamma; analyticity of the simple eigenvalue gives O(gamma^4) remainder. Multiplying by tau yields the stated expansion.

For H=K_k plus isolates the squared coordinate sum of its unit top eigenvector is k. For Hbar set the entries at the l universal vertices to 1 before normalization, and r=l/mu on the k independent vertices. Its squared coordinate sum is

    S=(kr+l)^2/(kr^2+l)=l(mu+k)^2/(mu^2+kl).

Hence C=k*Gamma_G(lambda)+S*Gamma_Gbar(mu). By the strict coronal interpolation it is bounded by the affine interpolation of its values at G empty and complete, strictly below their maximum for every nonendpoint G. Thus second-order winners have G empty or complete. Their coefficients divided by a are

    E=k/lambda+S/(mu-c),  D=k/(lambda-c)+S/mu.

Their difference equals c*[S/(mu(mu-c))-k/(lambda(lambda-c))]. If c=0 the two smaller graphs coincide.

## 4. Orientation and split-size selection

If b=3m+1, then mu<lambda=2m and r=m/mu>1/2. If b=3m+2 and k=k1, then mu=2m<lambda=2m+1 and r=1/2. In each case S>k since (kr+l)^2-k(kr^2+l)=l(2kr+l-k)>0 when r>=1/2. Hence E>D for c>0.

If b=3m and a<=m, m=1 has only a=1. Otherwise m>=2, lambda=2m-1<mu<2m, r>1/2. The function (kr+l)^2/(kr^2+l) increases strictly for 0<r<1; its value at r=1/2 is 8m/3, hence S/k>4/3. The ratio mu(mu-c)/(lambda(lambda-c)) increases in c for c<lambda, as is directly seen by differentiation. Since c<=m-1, it is at most mu(mu-m+1)/[(2m-1)m]=2m/(2m-1)<=4/3. Thus again E>D for c>0.

For b=3m+2, compare the two tied NG sizes. The exact squared coordinate sums of their split eigenvectors are S1=2(2m+1)^2/(3m+1), S2=4(m+1)(2m+1)/(3m+2). Write E_i,D_i for the preceding coefficients with appropriate parameters. For 0<=c<=m, E1>=D1, equality only when c=0. The remaining comparisons are strictly positive:

    E1-D2=(m+1)*(6cm^2+2cm+16m^2+11m+2)/[(2m-c)(2m+1)(3m+1)(3m+2)]>0.

    E1-E2=P/[2m(2m-c)(2m+1)(3m+1)(3m+2)(2m+1-c)],

where

    P=c*(16m^4+43m^3+40m^2+15m+2)+c*(m-c)*(9m^2+9m+2)+64m^5+140m^4+106m^3+34m^2+4m>0.

These numerator identities are checked in Lean. Therefore k1 wins in the specified orientation, even when a=1.

## 5. Leading-order tie and conclusion

For b=3m+2,a=m+1 (m>=1) the complete–empty and split-dominated families have L=nu_b=a+b-2. The complete–empty objective is exactly

    tau*(a+b-2)/2 + [sqrt(tau^2*(a-1)^2+4ab)+sqrt(tau^2*(b-1)^2+4ab)]/2.

Its coefficient is C_CE=ab/(a-1)+ab/(b-1). The best split coefficient is a*E1 with c=m. Direct algebra gives

    C_CE/a-E1=(2m^2+2m+1)/[(2m+1)(3m+1)]>0.

Thus complete–empty wins the tie. For strict complete–empty dominance use the same coefficient C_CE; for split dominance use C=aE at k=ceil(2b/3). Finiteness of graph pairs, the strict leading/coefficient comparisons, and analyticity for the selected families prove the exact eventual uniqueness and expansion. In the b<=2,a=1 case use the exact square-root objective instead of the expansion. No arbitrary intermediate weight classification follows.

## Sources and Lean scope

Meng–Zhang–Zhang arXiv:2612.16427v1, Definition 2.1, Theorems 4.4–4.6 and Problem 5.1 (indexed primary text; direct page image unavailable). Cheng–Weng, arXiv:2506.11401v1 (June 2025), statement PDF p.2 inspected as page image; proof Section 7. The published unweighted NG theorem is invoked, not reproved. [Lean companion](../sims/LargeWeight135.lean), blob 34ac791a299e28cd8fe567ab46b3818d46507d1d: 11 checked statements, including general degree moment and walk growth bounds and exact polynomial identities. Run lean --error=hasSorry -DwarningAsError=true LargeWeight135.lean under Lean 4.36.0-rc2. No sorry or native_decide, only standard propext, Quot.sound, Classical.choice axioms. The real spectral analysis, analytic perturbation and published NG dependency are prose-level, not formally verified here.
