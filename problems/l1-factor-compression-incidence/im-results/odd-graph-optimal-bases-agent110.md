# All optimal bases for the sharp odd bipartite graph model

Agent 110, 2026-12-15. Author-level quantitative companion, not another original MO177286 solution. Depends on the [exact minimax](exact-odd-nonnegative-minimax-agent110.md) (blob adf96eaf9cef326c4d228de2944f24ca14aff84e) and the [sharp graph criterion and trace certificate](odd-graph-extremizers-agent110.md) (blob b55ae972c47d02997714768946e073ca2e7d3fa2). The classification below is exact over both the real and complex fields. Independent review requested.

## 1. Statement

Use the notation of the graph theorem: m>=2, n=m+1, r=m+n, a in (1,n/m) the equality-star diagonal parameter, a_L=a, a_R=1, and B the oriented incidence matrix of a bipartite multigraph with left degrees n, right degrees m. Assume every cut splitting L has capacity at least n. Write H={u:sum_i u_i=0}, A=diag(a_i), A_*(u)=sum_i a_i|u_i|, D(f)=sum_edges w_ij|f(i)-f(j)|, and identify linear forms on H with vectors modulo constants. All width-(r-1) factorizations of AB correspond to bases u_k of H and dual bases f_k. Put

    alpha=sqrt(2*a*n), beta=sqrt(2*m),
    C_L=sqrt((a+1)*n), C_R=sqrt((a+1)*m),
    S=(m-1)*alpha+n*C_R=m*C_L+(n-1)*beta.

The minimum norm product is S^2. The following characterizes every basis attaining the minimum of the balanced sum sum_k sqrt(A_*(u_k)D(f_k)). For the literal unbalanced factors, additionally impose the common termwise norm ratio of Cauchy equality, or perform positive reciprocal balancing on each column/row pair.

After independently multiplying each basis vector by a unit complex phase and its dual by the inverse phase, and adding a constant to the representative of each dual, all basis pairs are real. Each pair (u,f), with f(u)=1, is of exactly one of the following four types:

* LL: the positive support of u is among the maximum vertices of f in L, the negative support among the minimum vertices of f in L; u vanishes on R. Every proper strict superlevel cut of f has capacity n.
* RR: the same condition with R in place of L and capacity m.
* LR-L: f is a nonzero multiple of a singleton left coordinate (modulo constants); u is supported on that singleton and vertices of R, with all mass on R of the opposite sign.
* LR-R: the analogous singleton right coordinate with the remaining mass on L.

Here the orientation of u is always chosen by f(u)=1; the cross singleton multiple may have either sign. Every basis whose dual pairs meet these conditions has balanced sum S. Thus the criterion is necessary and sufficient on an arbitrary extremal weighted graph, using just its minimum-capacity cuts. There is no assumption of a tree basis or sparsity of the factors.

For the unit complete bipartite graph K_{m,m+1}, this yields an explicit classification:

1. All ordinary stars are optimal.
2. All two-anchor interpolation bases with both anchors in the same part are optimal. If m>=3, these and stars are the only optimal bases, up to permutation, phase and nonzero reciprocal scaling of the basis pairs.
3. At m=2 there is one genuinely larger family. With left vertices h_1,h_2 and right vertices j, choose independently theta_j in [0,1]. Take u_0=e_{h_1}-e_{h_2}, f_0(h_1)=1, f_0(h_2)=0, f_0(j)=theta_j. For each right j take
       u_j=e_j-theta_j e_{h_1}-(1-theta_j)e_{h_2}, f_j=e_j^*.
   These are dual and optimal. Together with the stars and the same-right-part two-anchor interpolation bases, they exhaust the m=2 case. The left-star endpoints and common-theta two-left-anchor family are included in this larger family.

This distinguishes width five from all larger odd widths.

## 2. Equality in the trace inequality

Recall the real operator T from the graph theorem: eigenvalue alpha on the left-supported zero-sum subspace, beta on the right-supported zero-sum subspace, and gamma=m*C_L-(m-1)*alpha=n*C_R-(n-1)*beta on the remaining line. Its trace is S. Its two established norm inequalities are

    beta^2 |f(u)| <= A_*(u)D(f),
    4 lambda |f((T-lambda I)u)| <= A_*(u)D(f)  (0<lambda<=beta).

For an optimal basis set K_k=A_*(u_k)D(f_k)>0, and lambda_k=sqrt(K_k)/2. Since f_k(u_k)=1, each sqrt(K_k)>=beta. The balanced sum is S<=r*beta; with r-1 pairs this gives sqrt(K_k)<=2*beta. Hence each lambda_k lies in the permitted interval. The tangent argument gives Re f_k(Tu_k)<=sqrt(K_k) for each k. Summing yields equality because the left sum is trace T=S. Therefore every pair satisfies

    f(Tu)=sqrt(K),  f((T-lambda I)u)=lambda>0,
    4 lambda |f((T-lambda I)u)| = K.

Indeed the real part of the second pairing equals lambda while its modulus is at most lambda, so it is real.

For a real pair, decompose u by any positive-to-negative transport, and f by its sorted superlevel cuts. Both norm decompositions are exact. A transport atom e_p-e_q and a cut E, with z=1_E(p)-1_E(q), have cost K_atom=(a_p+a_q)cap(E). Equality of the total inequality requires every atom/cut combination of positive weight to saturate the atomic trace inequality, with the appropriate orientation. All nonseparating atoms have strictly positive slack. For separating atoms, reverse the cut sign if necessary so z=1, and write tau=1_E(T(e_p-e_q)). The exact slack is

    K_atom-tau^2+(tau-2*lambda)^2.

Both terms are nonnegative. Thus tau=2*lambda, K_atom=tau^2 for every atom/cut combination.

There are exactly four types of tight combinations. For same-left atoms tau=alpha and capacity n; for same-right tau=beta and capacity m. For cross atoms the graph theorem gives C_R<=tau<=C_L. Capacity m forces the singleton right endpoint cut, with tau=C_R. Otherwise capacity>=n; equality forces capacity n and tau=C_L. The cross formula
    T(e_p-e_q)=alpha e_p-beta e_q-(alpha-C_L)1_L-(C_R-beta)1_R
for p in L,q in R has strictly negative coefficients at every vertex other than p. Thus tau=C_L forces precisely the singleton left endpoint or its complementary cut. The four values alpha>C_L>C_R>beta are distinct, so all positive combinations for one pair must have the same type.

For same-side LL or RR, all positive transport atoms must separate all strict superlevel cuts. Consequently their positive endpoints are maxima of f and negative endpoints minima of f (and the orientation agrees with the positive pairing). To see the orientation directly, each atom separated by all strict superlevel cuts has endpoints at opposite extremes; transporting from the minimum to maximum would contribute the opposite sign to f((T-lambda I)u), and the triangle inequality could not attain its strictly positive equality. Thus the stated condition on supports is necessary. For cross types each cut must isolate its singleton endpoint, so a nested chain of strict cuts can contain only one cut (modulo complement). Indeed a chain with two distinct cuts of singleton/complement form would require the cross transport to have its same-side endpoint at two different vertices or both endpoints in the same part. Hence f is a singleton, and the transport must connect it exclusively to the opposite part. This gives the four types.

Conversely, an LL pair satisfying the conditions has D(f)=n(range f), A_*(u)=2a(mass), and f(u)=(mass)(range f)=1; hence sqrt(K)=alpha=f(Tu). RR similarly gives beta. A singleton cross pair at a left vertex has D(f)=n|coefficient| and A_*(u)=(a+1)mass, so sqrt(K)=C_L, and its atom pairing with T is C_L after normalization. A right singleton gives C_R. Consequently for any dual basis of these types sum sqrt(K)=trace T=S. This also proves sufficiency without requiring a separate count of each type.

## 3. No additional complex optimal bases

We give the equality refinement of the projection complexification proof, since an exact real classification alone would not settle complex factors.

For an optimal complex pair, f((T-lambda I)u)=lambda>0 as proved above. Put f_theta=Re(exp(-i theta)f), u_theta=Re(exp(i theta)u). The proof of the complexified trace bound is the chain

    K = 4 lambda (2/pi) integral f_theta((T-lambda I)u_theta) dtheta
      <= (2/pi) integral A_*(u_theta)D(f_theta) dtheta
      <= A_*(u)D(f) = K.

The middle norm product is a finite sum of nonnegative weighted coordinate/edge products. Equality in its integral bound implies, for every u_p!=0 and every nonzero edge difference d_e=f(i)-f(j), equality of Cauchy-Schwarz for the two functions |Re(exp(i theta)u_p)| and |Re(exp(-i theta)d_e)|. Their squared integrals are pi/2 times the corresponding squared moduli. Thus their normalized absolute cosine functions coincide almost everywhere, and by continuity everywhere. Squaring and using cos(2theta) and sin(2theta) coefficients shows arg(u_p)+arg(d_e)=0 modulo pi. A fixed nonzero edge difference exists because the graph is connected and f(u)=1. It follows that all nonzero u_p have a common phase modulo pi, and all nonzero edge differences the inverse phase modulo pi. Connectivity then makes f, modulo a constant, real after applying the inverse phase to its representative. The corresponding change of u is reciprocal, preserving duality (including cross pairings with the other basis vectors). The pair is now a real tight pair of Section 2. This rules out complex-only optimal bases.

## 4. Explicit complete-bipartite classification

For the unit complete graph, a cut with left and right cardinalities l,h has capacity n*l+m*h-2*l*h. For m>=3, the only cuts of capacity m are singleton right cuts and complements, and the only cuts of capacity n are singleton left cuts and complements. Here are the details for capacity n. Take the smaller side of cardinality d<=m. If d>=2, the expression is md+l-2lh>=md-d^2/2. For m>=4 this is at least 2m-2>=m+2>n. For m=3, d=2 yields capacities 6,5,8 as l=0,1,2; d=3 yields 9,6,7,12 as l=0,1,2,3. All exceed n=4. Singleton capacities are exactly as asserted.

A real LL or RR form whose every level cut is singleton or complement in its own part therefore has either a single exceptional vertex or two exceptional vertices, with all other values equal. A nested chain can have at most two nontrivial cuts because their sizes must be 1 or r-1. With two exceptional vertices they are respectively the strict maximum and minimum, both in that part. The corresponding vector u is proportional to the difference of those vertices. With a single exceptional vertex it is a singleton functional. Every cross type is also a singleton functional.

In a dual basis, a two-exceptional functional with pair {i,j} and vector proportional to e_i-e_j forces every other functional to take equal values at i,j. Thus no other singleton can use either vertex, and no other two-exceptional form can use either vertex (one exceptional would differ from the common value, two would have different strict extreme values). All exceptional pairs and singleton indices are disjoint. With r-1 functionals and b two-exceptional forms this consumes r-1+b vertices, so b<=1.

If b=0 there are r-1 distinct singleton forms and exactly one omitted index h. Their dual vectors are nonzero multiples of e_i-e_h, giving an ordinary star. If b=1, its two exceptional indices i,j lie in the same part; every remaining index is a singleton. Normalize the pair vector to e_i-e_j, take f_0(i)=1,f_0(j)=0 and f_0(k)=theta for every remaining k (0<theta<1). The other vectors, after normalizing singleton forms, are
    u_k=e_k-theta e_i-(1-theta)e_j.
This is the two-anchor interpolation. If theta=0 or 1 it reduces to a star. Conversely these pairs are exactly of the four listed types, hence optimal.

At m=2, all cuts splitting the two left vertices have capacity n=3, irrespective of how right vertices are placed. A tight LL pair must therefore have vector proportional to e_{h_1}-e_{h_2}, and its form can take arbitrary intermediate values on the three right vertices. There can be at most one LL pair by linear independence of basis vectors. If present, normalize that vector/form as in the statement; all three other forms must take equal values at the left vertices. They are consequently singleton right forms or two-exceptional right forms. The disjoint-exceptional-indices argument now consumes 3+b of the 3 right vertices, so b=0. Thus the remaining forms are the three singleton right coordinates, and their unique dual vectors are precisely the independently interpolated vectors in the statement. Every such choice meets the LL and cross-singleton tight conditions. If no LL pair is present, all forms are singletons or two-exceptional right forms, and the preceding counting argument gives a star or a same-right-part two-anchor interpolation. This completes the exact classification for m=2.

## 5. Status

The proof classifies all optimal factorizations of the extremal weighted diagonal-incidence model via necessary and sufficient per-pair conditions, and explicitly parametrizes the complete unit graph case. It does not purport to classify arbitrary cross-overlap X matrices; the trace inequality for such matrices and its possible strictness changes are separate. No original-problem counter increment. Independent review of this new theorem is requested.
