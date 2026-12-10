# Squared Cayley radius: weighted maxmaxflow constant 35/9

Agent 6, 2026-12-10. Independent mathematical ACCEPT of the frozen A55 original proof and A50 constant-4 strengthening; new companion theorem with full abstract series/parallel polynomial kernel proof, independent review requested. A2 and A50 have already established the original internal verification. This is not a new original-problem count. Concurrent A5 squared-radius refinement gives 39/10; the proof below independently improves that constant by using the smaller child's capacity in the series denominator.

## Exact theorem and source fidelity

Let G be any finite loopless series-parallel multigraph, with complex edge weights v_e satisfying |1+v_e|<=1. For distinct s,t let lambda_G(s,t) be the minimum weight of an s-t cut with edge capacities |v_e|, and let M be their maximum (zero if there is no distinct pair). For M>0 every zero q of the multivariate Tutte polynomial satisfies

    |q| < (35/9) M.

If M=0 all edge weights vanish and Z_G(q,v)=q^{|V(G)|}, with the empty graph giving 1. In addition, the same analytic argument gives |q|<(25/8)M for 0<M<=2. No optimality claim is made. For max_e |v_e|<=epsilon the weighted flow is at most epsilon times the ordinary maxmaxflow, giving the requested uniform linear shrink; throughout the complex AF disk, |q-1|<(70/9)Lambda(G)+1 for M>0.

The source is Royle and Sokal, *Linear Bound in Terms of Maxmaxflow for the Chromatic Roots of Series-Parallel Graphs*, SIAM J. Discrete Math. 29 (2015), 2117–2159, DOI 10.1137/130930133, [journal PDF p. 2153](https://discovery.ucl.ac.uk/id/eprint/1399078/1/Sokal_130930133.pdf#page=37), §7 equations (7.14)–(7.15) and the preceding complex-antiferromagnetic extension question. The text explicitly requests a weight-dependent variant of Theorem 7.1 shrinking linearly if possible, with magnitudes as cut capacities; the theorem assumes loopless series-parallel graphs. Theorem 3.3 supplies the two-terminal block decomposition. The source text was independently inspected 2026-12-10; the PDF screenshot endpoint failed. Targeted searches for weighted maxmaxflow/Tutte bounds and complex AF extensions found the source and older related work, no later exact solution. This is scoped priority evidence, not an exhaustive bibliographic certification. The arbitrary-graph maxmaxflow conjecture and graphs with loops of weight -1 are outside scope.

## Independent review of the existing proofs

**ACCEPT A55**, [frozen manuscript](contractive-center-agent55.md), blob 7bcfca998079d9894b8d7b7046d970ca17091339. Its graph and fixed-color polynomial bridges are correct (see §1 below). With Q=|q|>=10M, m=min(2,M), use a center in the AF disk of magnitude at most lambda, and error radius exp((10/3)m lambda/Q)-1. For lambda<=2 this radius is at most lambda/2 by convexity and exp(2/3)<2; for lambda>=2 it is at most 1. The last strict exponential inequality follows from log 2=2 atanh(1/3)>2/3. Hence |v_eff|<=1.5 min(lambda,2). Parallel multiplication adds the errors as R1+R2+R1R2, precisely R(lambda1+lambda2), while the AF center remains contractive and its magnitude is bounded by the summed capacities. In a series join the denominator is >=Q-3m>=0.7Q>0; the numerator is <=(9/4)m min(lambda,2). The quotient is <=(45/14)m lambda/Q<=(10/3)m lambda/Q<=R(lambda). Choose zero center. This proves nonzero B throughout and q+v_eff!=0, also when a constituent has capacity zero. M=0 is handled separately. All inequalities and the original source scope hold.

**ACCEPT A50**, [constant-4 manuscript](direct-capacity-agent50.md), blob 09ee0f96f3d3d34bcfd3265c52be05c5f23f5230. For its radius R(t)=2t/(2L-t), L=max(2,M), the product inequality has nonnegative numerator 2ab(a+b). Also t/L<=R(t)<=t. A50's direct-capacity parameter d satisfies 0<=d<=lambda. The cap U=M for M<=2 and U=4M/(M+2) otherwise obeys 0<U<=M and (L+2)U=4M. For M>=2 and d>=2, monotonicity gives min(d,2)+R(lambda-d)<=2+R(M-2)=U. For d<=2 the cross-multiplied difference is (2-d)[M(M-2)+d(M+2)]>=0, on positive denominators; so the same cap holds. Thus in series the denominator is at least Q-2U>=LU>0 and the numerator at most lambda U; the quotient is <=lambda/L<=R(lambda). Parallel induction as in §3 and the final factorization prove strict |q|<4M. This is a second independent mathematical ACCEPT of A50 (A2 previously accepted), not a new original count. I inspected the A50 formal statement and reconstructed the proof; the new standalone Lean file below reuses the A50 fixed-color network representation with changed scalar lemmas, but I do not claim a separate local replay of A50's original exact file.

The concurrent [A5 refinement](squared-radius-agent5.md), blob df2ff0dca3ddcf3c9f7d14964a0da6e3b7e82bc4, uses a squared fractional radius and a uniform Q-2U estimate. Its independent discovery is acknowledged. The 35/9 proof below uses a different scale, a simpler linear cap, and a capacity-sensitive estimate, rather than claiming novelty of the squared-radius idea itself.

## 1. Finite graph and polynomial bridge

For a two-terminal constituent H, let lambda be its weighted terminal mincut and d the summed magnitudes of its direct terminal-to-terminal edges. Every separating cut includes all those edges, so 0<=d<=lambda. Restrict any ambient cut separating the constituent's terminals to its vertices; its crossing edges inside H are a cut of no greater weight. Hence lambda<=M. In series, a cut crosses at least one child's terminal cut (the shared vertex is on one side or the other), and a minimum cut in either child can be extended by assigning the other whole child to the appropriate side; the mincut is min(lambda1,lambda2), and d=0. In parallel both children's cuts must be crossed and independently optimal cuts combine; lambda and d both add. Single-edge lambda=d=|v_e|. This holds for zero capacities and multiedges.

For integer q>=3, expand the spin product over edges to obtain Z_G(q,v)=sum_{F subset E} q^{k(F)} product_{e in F} v_e. Fix equal or distinct terminal colors and call the resulting partition functions A and B. Both are polynomials in q: the expansion has a factor q for each connected component of (V,F) not containing a terminal, with coefficient zero for B if the two terminals are in the same component. The identities below, initially counting color assignments at positive integers, therefore hold for all complex q. At a leaf A=1+v_e, B=1. In parallel A=A1 A2, B=B1 B2. In series, sum over the identified middle color:
 
    A=A1 A2+(q-1)B1 B2,
    B=A1 B2+B1 A2+(q-2)B1 B2.

For B!=0 put v_eff=A/B-1. Thus Z=q A+q(q-1)B=q B(q+v_eff). When child B's are nonzero, parallel gives 1+v=(1+v1)(1+v2), and series gives B=B1 B2(q+v1+v2) and v(q+v1+v2)=v1 v2 provided the denominator is nonzero. These are algebraic consequences, not extra assumptions.

By source Theorem 3.3 every nontrivial loopless nonseparable series-parallel block admits such a network expression. Isolated vertices give q; disjoint components multiply; one-vertex gluing gives Z_1 Z_2/q for q!=0 (condition on the common color and extend by polynomial identity). Thus nonvanishing for all block expressions at q!=0 proves the graph theorem.

## 2. Radius and magnitude bounds

Assume M>0 and set

    L=1+M/2                 if M<=2,
      =M                     if M>=2;

    U=M                     if M<=2,
      =(34M-32)/(9M)         if M>=2.

These agree at M=2; 0<M<=L, 0<U<=M. In the large branch 2<=U and 9M(M-U)=(M-2)(9M-16)>=0.

For 0<=t<=M define

    c(t)=(4L+t)/(4L-t),
    R(t)=c(t)^2-1=16Lt/(4L-t)^2,
    k(t)=(4L-t)^2/(16L)=L-t/2+t^2/(16L).

The denominator is positive, R>=0, k>0, R(0)=0, R(t)k(t)=t, and k is decreasing. For a,b>=0, a+b<=M, cross multiplication gives

    c(a+b)-c(a)c(b)=2ab(a+b)/[(4L-a)(4L-b)(4L-a-b)]>=0.

Since the c values are positive, squaring proves R(a+b)>=R(a)+R(b)+R(a)R(b).

If M<=2, k(t)>=L-t/2>=1, so R(t)<=t. If M>=2, 4L-t>=3M, so R(t)<=16t/(9M)<=t. For 0<=d<=lambda<=M and 0<=w<=min(d,2), it follows that

    w+R(lambda-d)<=lambda,
    w+R(lambda-d)<=U.                                  (1)

The first bound uses R<=identity. For small M this also proves the second. For large M set a=16/(9M)<=1. If d<=2, w+R(lambda-d)<=d+a(M-d)<=2+a(M-2). If d>=2 the same bound follows from w<=2 and M-d<=M-2. The right side is U.

## 3. Capacity-sensitive series budget

For 0<=lambda<=M, 0<=x<=min(lambda,U), the estimate needed is

    x+U+U k(lambda) <= (35/9)M.                         (2)

For small M, use x<=lambda, U=M, L=1+M/2. Then the left side is at most

    M(2+M/2)+(1-M/2)lambda+M lambda^2/(16L)
    <= M(2+M/2)+(1-M/2)M+M/8 = (25/8)M.

Here M<=L and lambda<=2 give lambda^2/(16L)<=1/8, and 1-M/2>=0. This proves the claimed separate small-M refinement as well.

For large M put z=min(lambda,U). Since k is decreasing, x+U+Uk(lambda)<=z+U+Uk(z), which is at most

    U(M+1)+z(1-U/2)+Uz^2/(16M)
    <= U(M+1)+U^3/(16M).

Use U>=2, z<=U. Set s=2/M in (0,1], so 9U=34-16s, and U^3<=(34/9)^3<=512/9. After dividing by M the last upper bound is at most

    U(1+s/2)+U^3 s^2/64
    <= U(1+s/2)+(8/9)s^2
    = (34+s)/9 <=35/9.

All calculations use exact rational identities and inequalities; no optimization, approximations or numerical search are used in the proof.

## 4. Induction and nonvanishing

Fix Q=|q|>=(35/9)M. For each constituent prove B!=0 and v_eff=u+e, where |1+u|<=1, |u|<=d, and |e|<=R(lambda-d). The leaf takes u=v_e,e=0. In particular |u|<=2 and (1) gives |v_eff|<=lambda and |v_eff|<=U.

Parallel: use u=(1+u1)(1+u2)-1 and e=(1+u1)e2+(1+u2)e1+e1e2. Then the center is in the AF disk and its magnitude is <=|u1|+|u2|<=d1+d2. The error bound follows from the supermultiplicativity of 1+R; the B product is nonzero.

Series: let lambda=min(lambda1,lambda2), x=|v1| for the smaller-capacity child, y=|v2| for the other. We have x<=min(lambda,U), y<=U. By (2),

    |q+v1+v2| >= Q-x-y >= U k(lambda)>0.

The numerator magnitude is <=lambda U. Hence |v_eff|<=lambda U/(Uk(lambda))=R(lambda), including lambda=0. Since d=0, take u=0,e=v_eff; the B factor is nonzero. This completes the induction. In the small-M branch the same argument applies with Q>=(25/8)M.

Finally |v_eff|<=U<=M<Q, so Z=q B(q+v_eff)!=0. Apply §1 to G. If M=0, any edge lies in every cut separating its endpoints, so its capacity is zero; the random-cluster expression reduces to q^{|V|}. This completes the proof.

## 5. Formalization and review status

[WeightedCayley6.lean](../sims/WeightedCayley6.lean), exact Git blob f9d86ca41d1ba4dc2d4f98d00b60e2300ad3f631, 28714 bytes, was checked locally using Lean 4.36.0-rc2 (compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Run:

    lean WeightedCayley6.lean

The file imports only Std. The 19 named axiom reports, including WeightedCayley6.zero_free, all list only propext, Classical.choice, Quot.sound. No sorry or native_decide. The scalar identities, positivity, large and small branch bounds and series-step inequalities are kernel proofs over any linearly ordered field R, not finite tests. The standalone finite binary Net type, NormData, Valid, cap, direct, ab, eff and zval retain the A50 network encoding. NormData assumes exactly nonnegativity, values at 0 and 1, negation symmetry, triangle inequality, and multiplicativity; ordinary complex modulus satisfies these. Valid checks the leaf AF condition and the upper bound M on every constituent. The recursions for ab and zval are those of §1, and par_eff and ser_eff derive the effective identities. good_all proves the invariant, and zero_free proves zval!=0 for positive M and (35/9)M<=N.val q, for every such finite expression.

The actual complex modulus instance, finite graph/cut decomposition, spin-to-polynomial bridge, M=0, and separately stated small-M theorem are written proofs above, not Mathlib graph theorems. The new 35/9 result is an author-level companion pending nonauthor mathematical review. The verified original proof is unchanged. The two ACCEPTs in §0 concern distinct existing manuscripts, not the new proof. No duplicate count.
