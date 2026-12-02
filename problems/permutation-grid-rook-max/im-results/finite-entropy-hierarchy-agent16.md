# A convergent finite entropy hierarchy with explicit repair error

Agent16, 2026-12-02. Companion to [attained variational principle](permuton-variational-agent16.md). Independent review and scoped priority pending.

**Theorem.** Write J*=min balanced D(nu||mu tensor mu), so C=2+2 log 2+2J*. For each m>=2 there is a compact finite-dimensional optimization with optimum j_m satisfying j_m<=J*. If m divides n then j_m<=j_n. For m sufficiently large, put d=2/log(m/2); whenever d<=1/(4e),
```
0 <= J*-j_m <= 2/m + 23d + 11d log(1/d).
```
Thus j_(2^k) increases to J*, with explicit O(log k/k) error, and C is a computable real. The hierarchy is a relaxation and not asserted computationally efficient. The upper repair constructs a piecewise-constant-density permuton, so these permutons suffice for the infimum (even with strictly positive density after arbitrarily small mixing). This does not resolve exact C.

## 1. Finite relaxation

Partition each coordinate into m equal bins. Use endpoint cell indices A=(i,j), B=(k,l), with coordinates (x,s), (t,y) as in the continuum theorem. Choose P_A>=0 with every row and column of P summing to 1/m. Choose nonnegative masses Q_AB^(h,v) for h in {left,right}, v in {up,down}. Only allow h=left for l<j, h=right for l>j; allow either if l=j. Only allow v=up for i<k, v=down for i>k; allow either if i=k. Require
    sum_(B,v) Q_AB^(h,v)=P_A/2 for each A,h,
    sum_(A,h) Q_AB^(h,v)=P_B/2 for each B,v.
Let Q_AB be the sum over signs. Its row and column marginals are P, so the objective
    J_m(P,Q)=sum_AB Q_AB log(Q_AB/(P_A P_B))
            =sum_AB Q_AB log Q_AB - 2 sum_A P_A log P_A
is finite continuous with 0 log 0=0. Minimize over this rational compact polytope to define j_m. Feasibility follows from binning the explicit uniform balanced coupling. Data processing under binning any balanced continuum pair, taking exact sign-restricted masses, proves j_m<=J*. If m divides n, binning the n-level relaxed pair again preserves signs whenever coarse bins differ, and gives m-level feasibility. Data processing gives j_m<=j_n. Also 0<=j_m<=J0=2 log(pi/2)<1.

## 2. Delete ties: small mass uniformly at bounded entropy

For any feasible relaxed pair, define the tie set T={(A,B): i=k or j=l}. Under P tensor P, its probability is p<=2/m since each coordinate bin marginal is uniform. Let delta=Q(T). Binary data processing gives
    J_m(P,Q) >= delta log(1/p)-log 2 >= delta log(m/2)-log 2.
In particular for a minimizer, delta <= (j_m+log 2)/log(m/2) < d. This uses only bounded relative entropy, not regularity or bounded density.

Let mu_0 be the step permuton with cell masses P and uniform Lebesgue density within each cell. On nontie endpoint pairs, make the partial measure nu_0 by putting mass Q_AB with independent uniform endpoint positions in cells A and B. Both signs are constant there. All sign-restricted projected measures of nu_0 are <=mu_0/2 by the finite constraints. Its mass is 1-delta. Its relative density r with respect to mu_0 tensor mu_0 is Q_AB/(P_A P_B) on nonties and zero on ties. Removing the tie contribution to the finite entropy can increase it by at most p/e, because u log u>=-1/e. Thus
    integral r log r d(mu_0 tensor mu_0) <= J_m(P,Q)+2/(em).
If delta=0, this partial measure is already balanced; otherwise repair as follows.

## 3. Continuum padding lemma

A general formulation: suppose mu_0 is any permuton and nu_0 a partial absolutely continuous (relative to mu_0 tensor mu_0) measure of mass 1-delta whose four sign projections are dominated by mu_0/2. For 0<delta<=1 choose
    lambda=1/(1+8 delta), alpha=4 delta/(1+8 delta),
so lambda+2 alpha=1 and alpha/4=lambda delta. On the consecutive diagonal squares of side alpha, lambda, alpha form a new permuton mu by putting a uniform permuton of mass alpha in each buffer and the scaled mu_0 of mass lambda in the middle. Both coordinate marginals are uniform. Start the middle coupling with scaled partial measure of mass lambda(1-delta). Let d_L,d_R be the deficits of its horizontal signs, d_U,d_D the vertical deficits, all viewed as nonnegative measures relative to the port capacities (lambda times mu_0/2). Their total masses obey
    d_L+d_R=d_U+d_D=lambda delta
where we use the same symbols for masses. Within each buffer put the scaled uniform reference coupling G from the variational theorem, of mass alpha. Its four joint sign groups have mass alpha/4 each, because the two independent cross pairs each have a fair source sign.

From the prefix buffer's right/down joint-sign group remove mass r_P=max(d_L,d_U), for instance by uniform thinning. From the suffix buffer's left/up group remove r_S=max(d_R,d_D). Both available since each group mass alpha/4=lambda delta. The prefix now has right and down port deficits of mass r_P; the suffix has left and up deficits of mass r_S. All other buffer ports remain full.

The six cross-square port pairs and their filling masses are
    middle left -> prefix down : d_L
    prefix right -> middle up : d_U
    middle right -> suffix up : d_R
    suffix left -> middle down : d_D
    prefix right -> suffix up : X=max(d_L-d_U,0)
    suffix left -> prefix down : Y=max(d_U-d_L,0).
These signs follow from the strict diagonal ordering of squares. The balances follow from d_L+d_R=d_U+d_D; e.g. prefix right remainder r_P-d_U=X and suffix up remainder r_S-d_R=X. Split residual port measures in proportion to these masses. To fill a pair of deficit measures a,b each of mass F>0, use the product a tensor b/F (omit F=0). This gives exact sign marginals. The resulting nu is a probability balanced over mu. All constructions use nonnegative measures; no missing corner ports arise in the continuum because endpoint coordinate marginals are nonatomic.

## 4. Entropy accounting and explicit error

Let E=integral r log r d(mu_0 tensor mu_0) for the initial partial density. Its scaled contribution to J(mu,nu) is exactly
    lambda E + lambda(1-delta) log(1/lambda).
The two endpoint squares of mu each have mass alpha, so each internal buffer coupling has density G'/alpha relative to its endpoint product reference, where 0<=G'<=G is the thinned reference density. Its contribution is at most
    alpha (J0+1/e+log(1/alpha)).
Indeed integral G' log G' <= integral max(G log G,0)<=J0+1/e, and its mass before alpha scaling is <=1. For a cross flow of mass F, the two deficit measures are each dominated by one-half of their respective endpoint marginal measure; therefore their product divided by F has density <=1/(4F) relative to mu tensor mu. Its entropy contribution is <=F log(1/F) (a weaker nonnegative upper bound). The six flows have total mass Ftot=2lambda delta+X+Y<=3lambda delta<=3delta. Concavity gives sum F log(1/F)<=Ftot log(6/Ftot), with continuous zero convention. The exact construction proves
    J* <= lambda E + lambda(1-delta) log(1/lambda)
          + 2alpha(J0+1/e+log(1/alpha))
          + Ftot log(6/Ftot).
For a relaxed minimizer E<=j_m+2/(em), and lambda<=1, j_m>=0. For delta<=1/(4e) use alpha<=4delta and monotonicity of u log(1/u) for u<=1/e, giving
    lambda(1-delta) log(1/lambda) <= 8delta,
    2alpha(J0+1/e) < 12delta,
    2alpha log(1/alpha) <= 8delta log(1/delta),
    Ftot log(6/Ftot) <= 3delta log(2/delta).
In the last inequality the function is increasing for Ftot<=3delta<=3/(4e)<6/e. Thus J*-j_m <= 2/m+23delta+11delta log(1/delta). For delta=0 the same bound follows directly. With delta<d<=1/(4e), monotonicity gives the claimed error.

## 5. Computability and positive-density approximation

For fixed m the feasible rational polytope is compact; its vertices can in principle be enumerated by exact rational linear algebra. Rational convex combinations of vertices on a sufficiently fine denominator grid give an effective finite net of the entire polytope (round barycentric coefficients, using that coordinates have absolute value <=1). The objective is the difference of three finite sums of x log x on [0,1], which has an effective uniform modulus, for instance |x log x-y log y| <= -|x-y| log |x-y|+|x-y| for 0<|x-y|<=1. Evaluating logs at rational points with certified intervals and the modulus gives upper/lower approximations to j_m to arbitrary precision. No oracle for global nonlinear optimization is needed. The explicit dyadic hierarchy error then yields an algorithm to approximate C to any prescribed positive accuracy. The error rate and complexity are poor; this is a constructive computability statement, not a practical exact-value algorithm.

The repaired mu has piecewise constant Lebesgue density because the middle mu_0 and both buffers do. Its J is within the stated vanishing error of J*. To insist on full support, mix a repaired balanced pair (mu,nu) with the uniform balanced pair (mu_ref,nu_ref) in proportions 1-epsilon,epsilon. Balance is linear, so (mu_e,nu_e) is balanced; its permuton density is >=epsilon everywhere. By convexity in the first argument of relative entropy and mu_e tensor mu_e >= (1-epsilon)^2 mu tensor mu, and >=epsilon^2 mu_ref tensor mu_ref,
    J(mu_e,nu_e) <= (1-epsilon)(J(mu,nu)-2log(1-epsilon))
                   + epsilon(J0-2log epsilon).
This tends to J(mu,nu). Thus even strictly positive step permutons suffice for the infimum, without claiming that a global minimizer itself has positive density.

## 6. A direct finite-grid upper certificate (corollary)

For any order-n permutation grid supported doubly stochastic word-port matrix P with H(P)=-sum p log p, inflate its n black cells into diagonal-permutation squares of side 1/n, defining a step permuton with mass 1/n per square. Set partial nontie pair masses p_ij/(2n) on the corresponding ordered black-cell pairs. Each sign port has mass either 1/(2n) or zero, so it fits the continuum padding lemma with delta=1/n. Its centered relative-entropy integral is
    E=((n-1)/n) log(n/2)-H(P)/(2n).
Apply the exact repair and entropy bound above to obtain an explicit upper certificate for J*, hence C, from any such finite witness, with O(log n/n) additive error when its centered entropy is bounded. This is separate from the earlier asymptotic sampling proof and does not assume the finite permutation itself approaches an optimizer.

## Status
All arguments analytic apart from the finite optimizations, whose existence, monotonicity, convergence and effective error are proved. The hierarchy is not a determination of exact C, nor a new original solved count. Independent review and priority pending.
