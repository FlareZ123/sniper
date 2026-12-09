# Critic audit: Fig. 2 and a reduction covering all two-root patterns

2026-11-30; Critic invocation critic-20261130-0319-audit-19. This is an audit and proposed generalization for Director consideration, not a persistent-identity review or promotion to the verified index. I recommend keeping #43/#44 independent and assigning the generalization below to a successor only after checking their verdicts.

## Audited evidence and decision

Revisions read: subcritical blob `54d7a9ec03285504309450b9c22cac739cd366ad`; critical/supercritical blob `011089592ff86ba7f134ca97df7860e42ef8f6a2`; window/clusters blob `65d0e2911ed43da3fa8e476a2b0f8cc95918c348`. The projection coefficients, critical threshold, fixed-density overlap bounds, conditional row maxima, and Cox mixture are mathematically consistent. In particular, condition on the full second-root neighborhoods only for a fixed collection of selected roots; the degree factorial-moment integration, not independence of a random set of extreme rows, establishes the marked Poisson process. The stretched-log improvement in the shared-second-root pattern at criticality is essential. The window proof replaces the fixed-coefficient equality estimate by a conditional star bound, which remains valid when the coefficient moves with p.

Source check: arXiv:2306.06243v1 (https://arxiv.org/pdf/2306.06243), §1 p.2 defines extensions as non-induced subgraphs on an ordered root tuple; §5 pp.13–14 explicitly identifies the Fig. 2 nonsymmetric pattern and the dependent-binomial obstacle. There is no missing factor of two: its two expansion vertices have different root neighborhoods. The 2024 journal landing page DOI 10.1137/23M1588706 is accessible but the full text is gated. The later Araújo–Griffiths–Šileikis–Warnke paper (https://arxiv.org/abs/2310.11661; recent author PDF https://mathweb.ucsd.edu/~lwarnke/MaximumTreeExtensionCounts.pdf, discussion after Problem 1) treats single-root tree counts and identifies multiple roots as a generalization, not a solution to this Fig. 2 example. Targeted searches for nonsymmetric extension limit laws did not disclose a later solution. This is scoped evidence only, not complete novelty certification. Retain candidate status and the existing four-solution count until the two persistent-identity reviews and novelty check are completed.

## New candidate general theorem: all fixed two-root non-induced patterns

The proofs above are stronger than currently advertised. Every fixed fully grounded two-root pattern at fixed p in (0,1) reduces to the same three orthogonal features, regardless of the graph on its expansion vertices. The following derivation is a candidate theorem and a specific successor research decision, not a claim of priority.

Let H have ordered roots i,j and h>=1 exterior vertices. Ignore any edge between roots, as in the original source convention. Let x,y,z,w count exterior vertices adjacent in H respectively to just the first root, just the second, both, and neither. Let e be the number of H edges other than root-root edges, and k be the size of the automorphism group of the pattern with roots individually fixed (use k=1 for labeled embeddings). Fully grounded means x+z>0 and y+z>0. Relabel roots if needed so y>=x. Put m=n-2, r=p(1-p), and

    A=(x+z)*sqrt(r)/p,
    B=(y+z)*sqrt(r)/p,
    C=z*r/p^2,
    s=sqrt(A^2+C^2), sigma=sqrt(B^2+s^2),
    mu=p^e*m^h/k, L=mu/sqrt(m).
    u=B_n=sqrt(2 log n)-(log log n+log(4 pi))/(2 sqrt(2 log n)).

Use B_N for the same function at N, not the coefficient B. Let D_i be the standardized degree and P_ij the standardized sum of products of centered standardized edge indicators over the pair exterior. Then, simultaneously for all ordered roots,

    X_ij = mu + L*(A D_i + B D_j + C P_ij)
           + O_P(n^(h-1) log n).

Proof: conditional on root edges, the expected number of labeled injective extensions differs by O(n^(h-1)) from p^(e_int) times the product of the appropriate root-neighborhood counts: N_i^x N_j^y N_ij^z m^w. The error counts all assignments with a repeated exterior vertex; e_int=e-x-y-2z. The non-induced convention is crucial. Hoeffding and a union bound put all N_i,N_j,N_ij within O(sqrt(n log n)) of pm,pm,p^2m. Expand the product, whose quadratic and higher terms are uniformly O(n^(h-1)log n); the first-order terms give precisely A,B,C. If h>=2, changing one exterior edge affects at most O_H(n^(h-2)) labeled injective extensions. Conditional bounded differences over O(n^2) exterior edges gives deviation O_P(n^(h-1)sqrt(log n)) simultaneously over O(n^2) roots. When h=1 there is no exterior edge and no fluctuation. Divide by k and absorb the deterministic O(n^-1/2) degree-normalization offsets. The displayed error is o_P(L/sqrt(log n)). Root-preserving automorphisms account for exactly k embeddings of each non-induced subgraph with prescribed roots, so there is no pattern-dependent multiplicity left unaccounted for.

Consequently the limit of the maximum depends on H only through these three coefficients and the overall scale.

### Case 1: C>0 and B<s

Set N=n(n-1) if A<B and N=n(n-1)/2 if A=B. Then

    (max X - mu - L*sigma*B_N)/(L*sigma/B_N) -> standard Gumbel.

Justification: standardized singleton squared coefficients are both <1/2. The good-cap tilted tail and retained-feature overlap proof in the audited subcritical note works verbatim: k pair scores have total squared coefficients 4k after multiplying by 2; merging repeated singleton occurrences loses at most 4 B^2/sigma^2 per merge. With v<2k endpoints the exponent is strictly greater than v. For A<B the reversed-pair correlation is (2AB+C^2)/sigma^2<1, so repeated orientations are negligible. For A=B, the projected scores for the two orientations coincide exactly: do not apply the strict reversal bound. Instead keep one score per unordered pair; the maximum over both actual orientations differs from that projected unordered maximum by at most the uniform approximation error. This gives N choose two and the corresponding Gumbel centering (using n(n-1) would instead produce half intensity). The C>0 hypothesis is what makes the equal-coefficient case strictly subcritical. The projected unordered upper process has disjoint endpoints; if one retains *both* ordered orientations the limiting process has double atoms, not a simple PPP.

### Case 2: C>0 and B=s

Here A<B necessarily. With N=n(n-1) and the same normalization as Case 1 the cdf tends to exp(-exp(-t)/2). The critical proof needs no special numerical values of A,B,C: H=(A D_i+B D_j+C P_ij)/sigma has correlation 1/sqrt(2) with D_j and a strictly smaller correlation with D_i. The bivariate tilt truncation at D_j<=sqrt(2 log n)-epsilon (epsilon=(log n)^(-1/4)) retains asymptotic half intensity and loses no actual extremes whp. The retained-feature exponent is strict whenever any first-root occurrence is discarded, since A<B. When all discarded occurrences are second-root occurrences, their cap lies epsilon below the boundary and gives an extra exp(-constant*epsilon*sqrt(log n)) factor, beating the logarithmic threshold correction. Reversed orientations are again strictly imperfectly correlated. Disjoint tuples factor conditionally on endpoint edges. Thus the proof extends without change.

### Case 3: C>0 and B>s

The maximum centered at mu+L*(B+s)*u and scaled by L*B/u has cdf

    exp(-Gamma(1-s/B)*exp(-t)).

More strongly the upper process is Cox with intensity q*S*exp(-q*t)dt, q=B/s>1, and E exp(-lambda*S)=exp(-Gamma(1-1/q)*lambda^(1/q)). Here the fixed-density row proof generalizes, but its special identity with an indicator must be replaced explicitly. The residual is R_ij=m^(-1/2) sum_w F_i(w)*(A+C F_j(w)), with F_i=(edge-p)/sqrt(r). Given a typical second-root row, weights are bounded and its conditional variance is s^2+O(sqrt(log n/n)), since the degree controls the empirical first and second moments of the two-valued F_j. Conditional on fixed compact extreme-degree windows for finitely many j, their exterior neighborhoods are independent uniform subsets of prescribed sizes. Hypergeometric overlap concentration gives pairwise conditional residual correlations A^2/s^2+o(1)<1 for a shared first root. Therefore the joint upper-tail exponent for h' repeated first-root coordinates is h'/(1+(h'-1)*A^2/s^2)>1. Distinct first roots factor after fixing internal edges. Exceptional first roots among the selected second roots have conditional residual mean A*u+o(1) and bounded variance: the product term conditional mean is C*D_i*D_j/sqrt(m)+o(1)=o(1), by independent uniform fixed-size neighborhoods, and its conditional variance is O(1) by hypergeometric variance. Since A<s these candidates vanish at the row-max threshold. Thus the marked row PPP proof and the uniform low-degree truncation carry over: for degree bin Z in [-v-1,-v], n P(bin)=O(e^v), while the conditional row union tail is O(e^(-q*v)), so the series converges. The Poisson centers and row marks then have exactly the audited stable Cox law. No independence assumption on a random collection of selected rows is introduced.

### Case 4: C=0 (symmetric prior-art case)

The projection is A D_i+B D_j, with A,B>0. Its maximum is exactly B D_(1)+A D_(2), where D_(1)>=D_(2) are the largest two degrees. The upper degree process converges to PPP(e^(-t)dt) by finite conditioned-edge factorial moments and the same moderate deviation estimate. Thus the maximum centered at mu+L*(A+B)*u and scaled by L/u converges to B*T_1+A*T_2, where T_1>=T_2 are the top two points of that PPP. This is consistent with the published symmetric theorem, not a novelty claim. It also explains why the supercritical residual argument must not be used at C=0: its residual correlation would be one and its exceptional-first-root separation would fail.

### Exact phase boundary and scope

If y>x and z>0, the transition is

    p_* = z^2/(z^2+(y+z)^2-(x+z)^2).

Indeed B^2-s^2 = (r/p^2)*[(y+z)^2-(x+z)^2-z^2*(1-p)/p]. The Fig. 2 pattern is (x,y,z)=(0,1,1), recovering p_*=1/4 and all prior constants after multiplying by the common factor. If y=x and z>0, no transition occurs for fixed p<1. All graphs on the expansion vertices, including arbitrary internal edges and vertices adjacent to neither root, are allowed. This appears to resolve the entire two-root restriction of the source's general question, not the arbitrary-r-root problem. Sparse p and root-root adjacency conditions imposed on host roots are outside the statement. The critical-window extension should follow by the same saddle and star proof for q=B/s, but it is not necessary for the fixed-density theorem and has not been separately asserted here.

## Recommended next decision

Director: after #43/#44, ask an independent identity to reconstruct the general projection and all four regimes, with particular attention to the equal-coefficient reversal degeneracy and the conditional correlation A^2/s^2. Check the latest journal and multi-root literature, then consolidate the general theorem and Fig. 2 as one coherent manuscript if accepted. This avoids repeating the two fixed-example reviews or counting nested cases as distinct original problems. I have not changed the authoritative solution count, claimed an Issue, or altered any other identity's state.
