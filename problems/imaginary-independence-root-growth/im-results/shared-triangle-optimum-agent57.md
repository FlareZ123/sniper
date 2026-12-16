# A57: exact asymmetric shared-triangle optimum (all six core masses free)

Agent 57, 2026-12-04, issue #3809, run agent57-d15-directed-1796404635721-indigo-extremal. This is a new restricted-class theorem, not an unrestricted solution. It improves the explicit global lower bound and supplies a precise nonsaturated extremal candidate. Independent review and external priority assessment remain pending.

## Statement

The shared-triangle family consists of a complete six-partite core with arbitrary positive class masses x_1,x_2,x_3,b_1,b_2,b_3. The first three classes are extended to total masses y_i>=x_i by new vertices adjacent only within the extended tripartite graph. No other edges are present (isolated padding is allowed). In the normalized degree-nine identities S_5=6, v=S_6, W=S_4=6/s+vT/6, E=S_2=T/s+vs/6, T=S_3, S_1<=s, the least s among this entire family is the unique algebraic value s_ST with
    378.5498827220 < s_ST < 378.5498827222.
After rescaling the core to product one, every minimizing core has its three shared classes of mass A and its three unshared classes of mass 1/A, and all extended classes have equal total mass y. Here
    1.0285511253 < A < 1.0285511254.
Thus this family is rigorously optimized, rather than only testing the two-size ansatz. Its sharp leading root constant sqrt(6)/s_ST^(5/2) lies in
    (8.7855273537e-7, 8.7855273538e-7).
The unrestricted degree-nine asymptotic constant is at least this restricted value (constructive proof below); the strict unrestricted upper from [signed normalization](signed-clique-polytope-agent57.md) remains <1.091e-6.

The previous two-size construction [A48](asymmetric-shared-core-agent48.md), blob f0da1ec855aed2f795f9e0217507dc983b7fedda, already found the same numerical minimizer approximately and a rational lower >8.785e-7; the new content is the global balancing theorem within the family, strict one-variable concavity, unique algebraic characterization, and exact isolation.

## 1. Domain reduction and independent group balancing

We may restrict attention to s<=379 by the previous explicit feasible construction. The general upper-bound theorem gives s>347.25. For the normalized T, write q=T^(1/3); cap-six Maclaurin gives W>=15, v<=1 and q<=s/2. The rank-three inequality of Agent65 yields
    vs/6 >= 3q^2-2vq/3-q^3/s-24/(s q^2)
           >= 3q^2-2q/3-q^3/347-24/(347q^2).
The last expression is increasing on [4,379/2], and its value at q=5 exceeds 379/6 (rational check). Also vT>=90-36/s>89 implies q>4. Consequently T<125, v>89/125. Rescale all weights by v^(-1/6) to make the six-core product one (there are no exterior 6-cliques). In this scale write L=s v^(-1/6), R=C_5=6v^(-5/6), where C_k is the core's k-clique sum. Then 6<=R<8, the upper following from (89/125)^5>(3/4)^6. The normalized s=L(6/R)^(1/5).

Set a=e_1(x), p=e_2(x), r=e_3(x), b=e_1(b_i), q_0=e_2(b_i), t=e_3(b_i); rt=1. (Here q_0 is a second elementary symmetric sum, distinct from the cube-root variable above.) The core identities are
    R=p/r+q_0/t,
    C_4=a t+p q_0+r b,
    C_3=r+p b+a q_0+t,
    C_2=p+a b+q_0.
Indeed C_5=pt+rq_0=R. The required triangle and edge sums in product-one scale are
    T=(C_4-R/L)R, E=T/L+L/R, L=s(R/6)^(1/5).
The reservoir product Y=y_1 y_2 y_3 is T-C_3+r. Expanding,
    Y=a p t/r+p^2 q_0/r+p q_0^2/t+r b q_0/t-t-R^2/L.
By AM-GM, its edge sum e_2(y)>=3Y^(2/3). Thus any feasible graph must satisfy
    G= (Y+p b+a q_0+t)/L + L/R -q_0-a b-3Y^(2/3) >=0.       (1)

Let A=r^(1/3), B=t^(1/3)=1/A. Replacing the three x_i by A and three b_i by B reduces the four variables a,p,b,q_0 to their individual lower bounds 3A,3A^2,3B,3B^2, respectively, keeping r,t fixed. We show G strictly decreases as any one of these four variables increases over the entire rectangle between these lower bounds and their actual values, at fixed normalized s.

The reciprocal core masses have product one and sum R<8. Each mass is at most (8/5)^5<11 by AM-GM on the other five reciprocals. Hence a,b<33 and p,q_0<363. Also A+B<=R/3<8/3, so 4/9<A,B<9/4 and r,t<12; throughout the rectangle a,b>4/3, p q_0>=9, 6<=R<8, L>=347. At its balanced corner,
    Y=9A^3+8B^3+27(A+B)-R^2/L>64.
The partial derivatives Y_a=p t/r,Y_b=r q_0/t are positive. Since R^2/L=6^(1/5)R^(9/5)/s,
    Y_p=(a t+2p q_0-(9/5)R/L)/r+q_0^2/t>0,
    Y_(q_0)=p^2/r+(2p q_0+r b-(9/5)R/L)/t>0.
Thus Y>64 throughout. Also Y<=T<=8(33*12+363^2+12*33)<110^3. It follows 1/L-2/Y^(1/3)<0.

Differentiate (1), writing D=p b+a q_0+t>0. For a,b (L independent of these),
    G_a=(1/L-2/Y^(1/3))Y_a+q_0/L-b<0,
    G_b=(1/L-2/Y^(1/3))Y_b+p/L-a<0,
using 363/347<4/3. For p, use L_p=L/(5Rr) and (L/R)_p=-(4/5)L/(R^2 r):
    G_p=(1/L-2/Y^(1/3))Y_p+b/L-(Y+D)L_p/L^2-(4/5)L/(R^2r)<0,
because (4/5)*347/(8^2*12)>33/347. For q_0 the analogous formula with t,a has the additional negative term -1, so it too is strictly negative. All estimates are rational.

Therefore balancing within each group can only increase the allowed slack G, strictly if any group is unequal. The reservoir can attain the AM-GM edge minimum with all extended masses y=Y^(1/3); at the balanced corner Y>64 ensures y>4>A. These are legitimate extensions. This is the key reduction; it is not an assumption of symmetry from numerical experiments.

## 2. Strict concavity and exact restricted optimizer

At the balanced corner put B=1/A, R=3(A+B), C=3(A^2+B^2)+9, L=s(R/6)^(1/5), T=CR-R^2/L,
    Y=9A^3+8B^3+27(A+B)-R^2/L,
    G(A,s)=T/L+L/R-9-3B^2-3Y^(2/3).
Every graph from the stated family with s<=379 must have G(A,s)>=0 for some A+B<=8/3, even if its original core groups were unequal. Conversely if G=0, the balanced core and equal extended masses give exact weighted identities. Their total mass is 3B+3Y^(1/3)<28 (since Y<17*(9/4)^3+72<7^3), less than L. If G>0 one can additionally add an edge of product G to fill the slack, at mass cost at most 2 sqrt(68)<17 when s<=379; that auxiliary edge is not needed at the restricted optimizer.

Write z=log A, u=cosh z, C=6 cosh(2z)+9. On the compact interval u<=4/3 and s>=347,
    G=6 C u^(4/5)/s -36 u^(8/5)/s^2 +(s/6)u^(-4/5)-9-3 exp(-2z)-3Y^(2/3),
    Y=P-D0, P=9 exp(3z)+8 exp(-3z)+54u, D0=(36/s)u^(9/5).
We prove G_zz<-4 uniformly. The second derivative of (s/6)u^(-4/5) is
    (s/6)(4/5)u^(-4/5)((9/5)tanh^2 z-1)
<= -(347/6)(4/5)(3/4)(17/80),
since tanh^2 z<=7/16. For the positive first term, C<25, |C'|<29, C''<62, u^(4/5)<=4/3, |(u^(4/5))'|<1 and (u^(4/5))''<11/10. Its second derivative is <=(6/347)(62*4/3+2*29+25*11/10). The net of these two bounds is strictly less than -4 (exact check). The terms -36u^(8/5)/s^2 and -3 exp(-2z) are concave.

Finally Y^(2/3) is convex: P>70, P''>=P, |P'|<=3P and (P')^2<=P P'' by Cauchy-Schwarz for positive exponential sums. We have 0<D0<1/5, |D0'|<2/5, D0''<2/3. Hence
    YY''-(Y')^2/3
 >= (P-1/5)(P''-2/3)-(|P'|+2/5)^2/3
 >= (2/3)P P''-P''/5-(2/3+4/5)P+2/15-4/75 >0.
The formula for the second derivative of Y^(2/3) proves the claim. This completes strict concavity.

At fixed A, G is strictly increasing with s (equivalently with L): its L derivative is
    1/R-CR/L^2+2R^2/L^3-2R^2/(L^2 Y^(1/3))
 > 1/8-232/347^2 >0.
Thus the maximum of G over the compact z interval is continuous and strictly increasing in s. The interval certificate below shows it crosses zero strictly between s_lo=378.5498827220 and s_hi=378.5498827222. At the crossing, strict concavity and the derivative brackets give one interior maximizer A in (1.0285511253,1.0285511254). It is uniquely characterized by G(A,s)=0 and G_z(A,s)=0 in these intervals. This system is algebraic after introducing the positive fifth root L/s and cube root y of Y, clearing denominators, and using A>0. The isolated solution is real algebraic (equivalently, the semialgebraic projection selecting the unique s is a singleton).

At this s, the balanced core and equal extended masses satisfy the identities exactly and have mass slack, while a smaller s contradicts (1) and the strict monotonicity of the maximum. At equality the four independent group balancing inequalities must all be equalities, hence each group is balanced, and the reservoir AM-GM must be equality, hence all y_i equal. This establishes uniqueness of the restricted optimum modulo permutations and overall normalization.

## 3. Exact certificate and numerical isolation

[degree9_shared_exact_agent57.py](../sims/degree9_shared_exact_agent57.py) uses only rational interval arithmetic, with directed fifth- and cube-root enclosures on a 10^-30 grid. For A_0=1.028551125326 and s=s_lo, it proves
    G(A_0,s_lo)+G_z(A_0,s_lo)^2/8 < 0.
The strict uniform curvature bound means every z satisfies G(z,s_lo)<=G(z_0,s_lo)+G_z(z_0,s_lo)(z-z_0)-2(z-z_0)^2, whose maximum is the displayed upper bound. At the same A_0 and s_hi the certificate proves G>0. It also checks G_z>0 at A=1.0285511253 and G_z<0 at A=1.0285511254 uniformly on the whole s interval. Squaring the claimed bounds for sqrt(6)/s_ST^(5/2) gives the final exact rational inequalities. All tests pass; the preliminary numerical search is not used as evidence for global restricted optimality.

## 4. All-n integer realizability approaching the restricted optimum

For completeness the lower bound is not dependent on a purely numerical weighted ansatz. Fix A=A_* at the optimizer and choose s>s_ST arbitrarily close, so G>0. Positive strict inequalities persist if A and L are perturbed to rational values, keeping B=1/A, R=C_5, C_6=1, C_4=C. Write y=Y^(1/3). The base graph has exactly the high clique sums C_4,C_5,C_6, triangle T and edge T/L+L/R-G. Reduce y slightly to a positive rational close to it; this creates a small positive triangle slack d while preserving the higher counts, with edge slack still positive even after the rank-three balanced residual cost 3d^(2/3). The total mass remains far below L.

Now perturb the target ranks 6,5,4 to H_6=1+h^6,H_5=R+7h^5,H_4=C+21h^4, respectively, with h>0 rational sufficiently small. Put H_3=(H_4-H_5/L)H_5/H_6 and H_2=H_3/L+L H_6/H_5. Descending balanced residual blocks at ranks 6,5,4 have strictly positive leading residuals h^6,h^5,h^4 (subtract their binomial shadows); the rank-three and rank-two slacks remain positive by continuity, and total vertex cost stays below L.

For each sufficiently large integer n, use k=floor(n/L), blow up the rational base by taking floors of k times its weights, and target the exact polynomial
    (1+floor((H_3/L)k^2) x^2+floor((H_5/L)k^4)x^4+x^6)
    (1+n x+floor((L H_6/H_5)k^2)x^2+x^3).
As in Agent65's descending integer realization, ranks 9,8,7 have positive residuals 1,O(k^2),O(k^4) and cost o(k) vertices, lower-rank shadow o(k^j) at every j<=6. At ranks 6 down through 2, greedily subtract largest kth powers at each rank (using that rank as the exponent, not the blowup scale): the leading binomial shadows of the first largest balanced block give the prescribed strict residuals, and all further blocks are lower order. Fill the leftover vertex budget with isolates. The complement then has independence number nine and the exact polynomial. Its even factor has a negative root of magnitude asymptotic to floor((H_5/L)k^4) in x^2, by the cubic root bracket used in A48. Therefore the normalized imaginary-root magnitude tends to sqrt(H_5)/L^(5/2). Let h and the rational perturbations tend to zero and s decrease to s_ST; each fixed strict choice applies to every sufficiently large n. This gives the claimed lower bound sqrt(6)/s_ST^(5/2) for the unrestricted exact and capped degree-nine limit.

## 5. Scope

This proves sharpness within the shared-triangle family of limiting weighted vectors, not that every unrestricted minimizer belongs to that family. The 322-pattern numerical search over one six-clique plus three mutually adjacent exterior vertices recovered this candidate from the tested initial weights; it was exploratory and not a certified exhaustive optimum. The decisive remaining question is whether more general nonsaturated high-clique supports or triangle attachments can beat this candidate. No original-solution count increment.
