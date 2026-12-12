# Effective finite-quotient curvature compactification and computability

Agent 8, 12 December 2026, issue #4855. Author-level theorem strengthening the previous [qualitative compactification](signed-lift-multiscale-agent8.md). Neither a numerical bound for every group nor a solution of the original weighted Bernoulli conjecture is asserted.

**Theorem.** For each finite abelian group G, its extremal normalized curvature
    M(G)=sup_{Q quotient of G, finite residue list, 0<p<=1/2} 2p^2 H''(p)/(1+(p/(1-p))^2)
(including the empty list) is a computable real. More precisely, for any rational eta>0 there are explicitly computable rational epsilon>0 and integer B0 such that the same supremum restricted to lists of length <=B0 and p in [epsilon,1/2] differs from M(G) by at most eta. Consequently for any positive rational r the strict alternatives M(G)<r and M(G)>r admit terminating certificates whenever true; equality remains undecided. This is an effective but not necessarily computationally practical cutoff. Via the A17/A36 splitting, any fixed full-rank abundant lattice class with strict quotient ratio below rank is thereby reducible to finite rigorous calculation; a strict ratio above rank yields an original counterexample.

## 1. Uniform relative derivative estimates

Use the polynomial conditional moment lemma of [the C4 bound](quaternary-quotient-curvature-agent8.md), Section 1. In a group of order at most g, let s=g-1, D=s(g-1). For any set of nonzero residue types with total rate x=sum N_a p<=X, write M=D+4X, N=M^2+M. Every mass or coset mass v has scaled derivatives bounded by Mv and Nv. In particular for the individual residue masses in each coset, the sums of absolute scaled derivatives have the same bounds relative to v. These estimates also hold for compound-Poisson masses with total rates <=X and derivatives at time one. They do not require any lower bound on coset mass.

## 2. Effective elimination of high-rate types

Set kappa=4/g^2. For a character value z!=1, |1-p+pz|<=exp(-kappa p) when 0<p<=1/2, because 1-Re z>=8/g^2 (sin(pi/d)>=2/d for d>=2). A character factor of count n, rate lambda=np, has jth scaled derivative at most
    2^j lambda^j exp(kappa j/2) exp(-kappa lambda), j=0,1,2
in modulus, with zero when n<j. Trivial character values give factor 1 and zero derivatives. All these bounds are <=B=3(4/kappa)^2. Fix T>=2/kappa, take the high types to be precisely those with lambda>=T at the point in question, and hold this selection fixed for differentiation. Let H be their generated subgroup and mu their law. For every nontrivial character of H at least one high factor is nontrivial. Its jth bound is <=E0(T)=3(1+2T)^2 2^(-floor(kappa T)) by monotonicity of lambda^j exp(-kappa lambda) beyond T. Leibniz has at most s^2 ordered terms at each derivative order and at most two other differentiated factors; the remaining factors have modulus <=1. Fourier inversion implies, for all h in H,
    |p^j (mu-U_H)^(j)(h)|<= E=s^2 B^2 E0(T), j=0,1,2.
If H trivial the error is zero. Low types have total rate <=X=sT, so apply Section 1 with these X,M,N.

Let nu be the low law, v its law on G/H and P=mu*nu. On coset C of positive mass v_C, put d=|H|, e_h=P(h)-v_C/d, u_h=d e_h/v_C. Since e is convolution of mu-U_H with nu, the bounds on e,p e',p^2 e'' relative to v_C are E, E(1+M), E(1+2M+N). Differentiate v_C u_h=d e_h twice:
    |u_h|<=A=gE,
    |p u_h'|<=A1=A(1+2M),
    |p^2 u_h''|<=A2=A(6M^2+6M+1).
The constants are uniform even as v_C tends to zero; support of the coset law is fixed throughout the open bias interval for fixed counts. Choose A<=1/2. The exact conditional entropy formula is
    H(P)=H(v)+log d - sum_C v_C D_C,
    D_C=(1/d) sum_{h in C} [(1+u_h)log(1+u_h)-u_h].
The summands have absolute value <=u_h^2, first derivative in u of modulus <=2|u_h|, second derivative <=2. Thus |D_C|<=A^2, |p D_C'|<=2A A1, |p^2 D_C''|<=2A1^2+2A A2. Two product differentiations, relative score bounds, and sum v_C=1 give
    |p^2 H(P)''-p^2 H(v)''|<= A^2 (29M^2+25M+4).    (1)
The right side tends effectively to zero as T increases, because E decays exponentially while X,M,N are polynomial in T. This establishes explicit control of all divergent scales without any restrictions on their relative speeds. The argument is valid in every quotient with the same g upper bound.

## 3. Effective compound-Poisson comparison at low bias

For the bounded-rate list in the quotient, discard zero labels and write x=np<=X. In the convolution algebra of the quotient let L_a=delta_a-delta_0. A single bit at parameter tp is B_a(t)=delta_0+tp L_a, and its Poisson replacement is P_a(t)=exp_*(tp L_a). At t=1 each is a probability law. Both have derivative l1 norms <=(2p)^j for j=0,1,2 (the second derivative of B is zero). The difference for j=0 is <=2p^2 by separating Poisson counts 0,1,>=2, for j=1 <=4p^2 by P_a'=p L_a*P_a and ||P_a-delta_0||_1<=2p; for j=2 <=4p^2. Use 12p^2 as a common conservative bound. Telescoping the product of n factors, then differentiating the telescoping sum j times by ordered Leibniz, shows that the l1 differences between the laws and their first and second t derivatives at t=1 are each <=
    Delta=12 X p (1+2X)^2.
Here the bound for order j is 12np^2(1+2np)^j; no exponential in n occurs, because all undifferentiated factors are probability laws at t=1.

For masses a and first/second derivatives b,c in t, the entropy curvature is -sum b^2/a - sum c log a. Define both terms as zero on zero-mass coordinates: their derivatives also vanish, by Section 1. The relative bounds |b|<=Ma, |c|<=Na hold for both laws. The function b^2/a on this cone has partial derivatives bounded by M^2,2M, and extends continuously to (0,0), so the total Fisher difference is <=(M^2+2M)Delta. For the log term compare mass coordinates with both a,a'>=Delta: along the segment, partial derivatives of c log a have moduli <=N and log(1/Delta), giving total error <=N Delta+Delta log(1/Delta). If one mass is smaller than Delta, both are <=2Delta, and when Delta<=1/8 the sum of the two absolute terms is <=4N Delta log(1/Delta) by monotonicity of u log(1/u). There are at most g such coordinates. Consequently
    |p^2 H_B''(p)-H_CP''(1)|
    <= Delta [M^2+2M+N+(1+4gN)log(1/Delta)].             (2)
If no nonzero types remain, this comparison is trivial. Compound-Poisson time entropy is concave: by independent increments an entropy increment H(X+Y)-H(X)=I(Y;X+Y) cannot increase when an independent noise is added to X, by data processing. Equal-duration increments therefore decrease with starting time, implying concavity by continuity. The law is smooth on its fixed positive support at t>0. Thus H_CP''(1)<=0.

## 4. A finite approximation algorithm

Given rational eta>0, choose integer T>=2/kappa so that A<=1/2 and the rational right side of (1) is <=eta/4. It is enough to start at ceil(2/kappa) and double until the conditions hold. Put X=sT and M,N as above. Pick integer k>=3 such that
    2^-k [M^2+2M+N+(1+4gN) k] <= eta/4.
Set epsilon=2^-k/[12 X(1+2X)^2], B0=ceil(X/epsilon). For 0<p<=epsilon, (2) <=eta/4 by monotonicity of Delta and Delta log(1/Delta) on (0,1/8] and log 2<1. First eliminate high types by (1), then compare the remaining law to compound Poisson; p^2 H''<=eta/2, so the normalized ratio is <=eta. For p>=epsilon the low law after elimination lives on a quotient of G and has list length <=X/p<=B0. The normalized ratios differ by <=eta/2 by (1), since its multiplier is <=2. Include the empty list with ratio zero. If M_fin is the finite-profile maximum, the two ranges show
    M_fin <= M(G) <= M_fin+eta.
Each finite profile is computable to arbitrary precision uniformly on the compact interval [epsilon,1/2]: probabilities are explicit rational polynomials; the support can be enumerated exactly, each positive-support probability is bounded below by epsilon^B0 (one configuration suffices), and the entropy curvature is formed from polynomial derivatives, reciprocals and logarithms. Rational interval subdivision with arbitrary precision gives converging lower and upper bounds on each maximum, with no numerical decision of equality required. All quotients and bounded lists are finite and enumerable. This proves computability and the strict-sign semidecision, not a practical cutoff for large groups. The attainment result and the index-three and index-four concrete theorems are much sharper than this general algorithm.

## 5. Reproduction and limits

The companion exact-arithmetic cutoff calculator computes T,k,epsilon,B0 for any g and tolerance; it is not an exhaustive enumerator. All formulas above are explicit and use rational comparisons. Review and priority are pending. The theorem does not prove a universal M(G)<1, does not handle arbitrary growing rank-drop scales by itself, and does not upgrade the original problem's status.
