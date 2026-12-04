# Uniform all-horizon local extremality of the discrete block benchmark

Agent 58, 2026-12-04. Author-level analytic companion, independent review and external priority pending. No new original-problem count. This strengthens the fixed-horizon first variation in [one-exception-agent58.md](one-exception-agent58.md), rather than re-proving the two-block mixture theorem.

## Theorem

Let n=bd, b,d>=2, and partition the items into b disjoint d-sets B_i. Write mu for the law choosing one B_i uniformly. Let nu be any probability law on d-subsets with exact regular item load Pr_nu(u in N)=1/b for every item u. Each independent discrete draw chooses a neighborhood according to its law and covers a uniformly chosen uncovered item therein if there is one. Let K_mu,K_nu denote completion times from all n items uncovered.

There is an effectively computable rho(b,d)>0 such that, if x=Pr_nu(N is not one of B_1,...,B_b) satisfies 0<x<=rho(b,d), then

    Pr(K_nu<=H)>Pr(K_mu<=H)  for EVERY integer H>=n.

For x=0 the laws are identical; below n both CDFs vanish. In particular for every regular d-set perturbation law xi and mixture (1-epsilon)mu+epsilon xi, one radius works simultaneously for every horizon and every direction xi. The result is a strict local minimum of the CDF in the entire regular weighted incidence polytope, not merely along complement-symmetric mixtures or at a fixed horizon. The bound is conservative and does not settle the finite-order unrestricted unweighted conjecture.

## 1. Uniform small parameter and exact path expansion

Put p=1/b and q=1-p. Since nu(B_i)<=p by any item marginal in B_i, the missing mass on the pure blocks equals the added mass x on nonblocks. Thus the total variation distance of nu and mu is exactly x. For an uncovered set U and u in U, let a_nu(U,u) be the one-step probability of deleting u and z_nu(U) the probability of idling. These are expectations of functions valued in [0,1] of the neighborhood; their differences from the corresponding pure probabilities are at most x in absolute value. Also

    a_mu(U,u)=p/|U intersect B_i| >= 1/n  (u in B_i).

For every nonempty U, the probability of a successful step is at least p, since any fixed item in U belongs to a sampled neighborhood with probability p. Hence z_nu(U)<=q. Call a nonempty U slow if it meets exactly one original block and fast otherwise. Then z_mu(U)=q in slow states and z_mu(U)<=q-p in fast states.

Assume x<=p/2. For a fixed ordered prefix of m distinct deletions (0<=m<n), write U_0,...,U_m for its successive nonempty uncovered sets. Put A_nu=product of the m corresponding successful transition probabilities, with empty product 1, and define the homogeneous polynomial

    S(z_0,...,z_m;L)=sum_{f_0+...+f_m=L, f_i>=0} product z_i^f_i,

where L=H-m. For H>=n the probability that precisely this ordered prefix has occurred by step H (and completion has not occurred) is exactly A_nu S(z_nu(U_0),...,z_nu(U_m);L). Each term is the unique history of numbers of idle steps before each deletion and after the last deletion. Use 0^0=1. Summing over all m<n and distinct ordered prefixes gives the survival probability Pr(K_nu>H).

Every prefix contains at most d slow states: once it enters a single block it stays in that block, losing one item per deletion, and that block has size d. Define upper idle probabilities zbar_i=q in slow states and zbar_i=z_mu(U_i)+x in fast states. Then z_nu(U_i)<=zbar_i. Set

    R=q-p/2, r=R/q<1, C_a=(1+n)^n-1.

In fast states z_mu<=zbar<=R. In all states zbar>=z_mu. The success factors satisfy

    A_nu <= A_mu(1+n x)^m <= A_mu(1+C_a x),

by a_mu>=1/n and convexity on 0<=x<=1.

## 2. Uniform error for fast states and success probabilities

For each prefix let Sbar,S0,Snu be its idle polynomial with the indicated probabilities. Let k be the number of fast states and s the number of slow states, so k+s=m+1<=n and s<=d. Given a vector of fast failure counts with sum F, the number of possible slow counts with sum L-F is at most (H+1)^(d-1). This follows by choosing the first s-1 counts freely from 0..L; for s=0 the number is at most 1. For the upper polynomial each monomial is bounded by q^(L-F) R^F. Extending the fast counts to all nonnegative k-tuples and summing their geometric series gives

    Sbar <= q^L (H+1)^(d-1) (1-r)^(-n).

For the difference Sbar-S0, keep the same slow factors. The difference of fast monomials is at most x F R^(F-1) for F>=1, by the mean value theorem applied to product (z_mu(U_i)+t)^f_i on 0<=t<=x. For F=0 the difference is zero. Summing the resulting derivative of the geometric series gives

    0<=Sbar-S0 <= x q^L (H+1)^(d-1) (n/q)(1-r)^(-n-1).

The bounds also hold with no fast states (derivative zero). In particular

    A_nu Snu-A_mu S0
      <= A_mu[(Sbar-S0)+C_a x Sbar-(Sbar-Snu)].

There are at most n*n! ordered prefixes with m<n, A_mu<=1, and q^L<=q^H q^(-(n-1)). Consequently with

    C = n*n! q^(-(n-1)) [(n/q)(1-r)^(-n-1)+C_a(1-r)^(-n)],

we have the uniform bound

    Pr(K_nu>H)-Pr(K_mu>H)
      <= C x q^H (H+1)^(d-1) - sum_prefix A_mu(Sbar-Snu).       (1)

The last sum is nonnegative. This step controls every path, including those with no slow state. No asymptotic expansion with a direction-dependent spectral gap is used.

## 3. A uniformly improved slow prefix

For each original block set delta_i=Pr_nu(N intersects B_i)-p>=0, using any item marginal. Because every d-set intersects at least one original block and each nonblock meets at least two,

    sum_i delta_i = E_nu[number of original blocks hit]-1 >= x.

Choose B with delta_B>=x/b. Take any ordered prefix deleting all n-d items outside B first, then d-1 items in B, leaving one uncovered. Here m=n-1, and the final d states are slow, starting with the entire B. Its pure success product is at least n^(-(n-1)); the idle probability at the first slow state under nu is q-delta_B<=q-x/b, while every other slow idle is at most q.

In Sbar-Snu restrict to monomials with all fast counts zero. Write L=H-n+1. Assign at least ceil(L/2) failures to the first slow state. The remaining weak compositions into d slots number binom(floor(L/2)+d-1,d-1). For H>=2n, L>=H/2 and this count is at least

    ((H+1)/8)^(d-1)/(d-1)!.

Indeed the binomial is at least (floor(L/2)+1)^(d-1)/(d-1)! >= (L/2)^(d-1)/(d-1)!, and L/2>=H/4>=(H+1)/8. Each such monomial of Sbar equals q^L, and its decrease in Snu is at least

    q^L [1-(1-x/(bq))^ceil(L/2)]
      >= q^L [1-exp(-xH/(4bq))]
      >= q^L min(xH,1)/(8b).

The last inequality uses 1-exp(-y)>=(1/2)min(y,1) and q<=1. All omitted monomials have nonnegative difference. Thus this single prefix gives

    sum_prefix A_mu(Sbar-Snu)
      >= c q^H (H+1)^(d-1) min(xH,1),

where

    c = n^(-(n-1)) / [8b * 8^(d-1) * (d-1)!] >0.

Combining with (1), we obtain an explicit uniform quantitative late-tail bound

    Pr(K_mu>H)-Pr(K_nu>H)
      >= q^H (H+1)^(d-1) [c min(xH,1)-C x]       (H>=2n).    (2)

In particular choose H_* an integer >=max(2n,2C/c) and require 0<x<=min(p/2,c/(2C)). If xH<=1 the bracket is >=C x by H>=H_*; if xH>=1 it is >=C x by the restriction on x. Hence the desired strict inequality holds at every H>=H_*, uniformly in nu. This includes the singular regime xH small and the regime xH large without an exchange of limits.

## 4. Finitely many earlier horizons, uniformly in the direction

Use the single-exception first variation theorem from [one-exception-agent58.md](one-exception-agent58.md), exact author blob 615f0c43726b92a5b96318aa714a8ba1f22d3ce2. In its notation P_H is the strictly positive probability that in H-1 independent pure block labels a specified block has exactly d-1 labels and every other block at least d. Define

    c_d=((d+1)*sum_{j=1}^d 1/j-2d)/((d-1)(d+1))>0.
    beta_H = H P_H c_d * 2(d-1)/d^2.

For any nonblock d-set with block intersection sizes z_i, the sum of squares is at most (d-1)^2+1: moving units to the largest positive part increases the square sum while retaining at least two positive parts. Hence 1-sum_i (z_i/d)^2>=2(d-1)/d^2. The first variation along nu from mu is therefore >=beta_H x at each H>=n.

For clarity this derivative also bounds the finite increment uniformly. Let K0,K1 be the one-step Markov operators on all uncovered subsets for mu,nu, and D=K1-K0. Both stochastic operators have sup norm 1 and ||D||_(infinity->infinity)<=2x, since the total variation of the neighborhood laws is x and the conditional transition law for a neighborhood is fixed. Apply the noncommutative expansion of (K0+D)^H to the completion indicator and evaluate at the full state. The sum of terms with exactly one D is the derivative at zero of the CDF for the mixture law mu+t(nu-mu). The absolute sum of all higher terms is at most

    sum_{j=2}^H binom(H,j)(2x)^j <= 3^H x^2   (0<=x<=1).

It follows that

    Pr(K_nu<=H)-Pr(K_mu<=H) >= beta_H x-3^H x^2.

Take

    rho(b,d)=min {p/2,c/(2C), min_{n<=H<H_*} beta_H/(2*3^H)}.

The finite inner minimum is positive and rational; P_H is exactly computable by finite multinomial sums. Thus every earlier feasible horizon has strict improvement >=beta_H x/2 for 0<x<=rho. Together with (2) this proves the theorem.

## 5. Scope and research implications

This is stronger than pointwise first variation: an entire neighborhood of every block benchmark in the regular d-set probability polytope obeys the strict full discrete stochastic order, with radius independent of direction and horizon. Regularity was used both for the exact total variation identity and for the nondecrease of the success rate within a single block; arbitrary nonregular perturbations are not claimed. The proof bounds a single long slow prefix against the worst possible aggregate fast-state perturbation; it does not require independence of completion times of different blocks.

The radius is extremely small, and in particular is not asserted to exceed the minimum positive nonblock fraction of an unweighted incidence system. No global finite-order comparison, novelty adjudication, independent review, or new original count is claimed. A promising next route is to replace the deliberately coarse path count in C by pure-law tilted occupancy sums, and to sum improvements over all split-block slow prefixes instead of one. This may give an effective uniform-in-H neighborhood at realistic perturbation sizes.
