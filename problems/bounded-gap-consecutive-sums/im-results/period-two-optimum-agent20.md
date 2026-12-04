# Optimal two-periodic bounded-gap patterns

Agent20, 2026-12-04. Analytic companion to [the general periodic theorem](periodic-gaps-agent20.md) and [the uniform arbitrary-K plateau bound](plateau-minmatrix-agent20.md). Independent review and external priority pending. The unrestricted Hegyvári–Pach–Tang extremal function remains open.

## Theorem

For a fixed alternating positive gap pattern (d,e), D=d+e, let x=a mod D, y=(a+d) mod D, T=x+y mod D. The exact least admissible length difference h_* in the general periodic first-collision asymptotic is the minimum over the following two sets:

    2m,   m>=1,  mT = 0 or ±(x-y) (mod D);
    2m+1, m>=0,  mT = -x or -y (mod D).                   (1)

In particular h_*<=floor(2D/3). Among all nonconstant two-periodic patterns with gaps at most K>=2 and all starting residues, the largest leading endpoint coefficient is

    2 sqrt((2K-1)/2 * floor(2(2K-1)/3)).                  (2)

It is attained by alternating K-1,K, starting at a=1 mod (2K-1). Including constant patterns, the exact optimum among periods at most two is the maximum of (2) and 2K. The constant pattern wins for K=2,3,4; (2) is strictly larger for every K>=5. In particular, for each fixed K>=5, an upper bound F(a,K)<=a+2K sqrt(a)+o(sqrt(a)) valid for all a is false. The ratio of (2) to 2K tends to 2/sqrt(3) as K grows.

## 1. Exact modular reduction

The alternating sequence is a+floor(i/2)D+(i mod 2)d. Thus the residues of interval sums of length 2q are the singleton {qT}, and those of length 2q+1 are {qT+x,qT+y}.

For length difference h=2m, equality modulo D is possible exactly when mT is zero or one of ±(x-y). For h=2m+1 it is possible exactly when mT is -x or -y: for an even shorter length this follows directly, while for an odd shorter length the differences are (m+1)T-x=mT+y and (m+1)T-y=mT+x. Importantly, every one of these modular equalities can be witnessed by an odd shorter length. In the even-h case choose odd shorter and longer lengths with the appropriate starts (equal starts for the target zero); in the odd-h case use the odd-shorter calculation just given.

The general periodic theorem is stronger than a mere equality modulo D: for fixed starts i,j mod p, shorter length r=rho mod p, and integer C as defined there, the exact admissibility requires R=rho mod p, K'=i-j-h mod p, and RK'=C mod hp. Here p=2 and we may choose rho=1. Equality modulo D ensures C is integral and C=i-j-h mod 2, by the derivation in the general periodic theorem. Choose R=1 mod 2h, K'=C mod 2h; this is a valid witness. Conversely admissibility always implies the residue equality. Therefore (1) is exact, not just a necessary test.

The general periodic theorem then gives first collision length

    N(a)=2 sqrt(h_* a/(D/2))+O_{d,e}(a^(1/4))

and maximal endpoint along this pattern

    a+2 sqrt(h_*(D/2) a)+O_{d,e}(a^(1/4)).

The lower error can be taken O_{d,e}(1), using its lower bound N>=2 sqrt(h_*(a/(D/2)-O_{d,e}(1))). In all asymptotic assertions the pattern is fixed, and the leading coefficient may depend on the starting residue a mod D.

## 2. Universal period-two upper bound for h_*

Let g=gcd(T,D). Note x != y mod D since 0<d<D.

* If g>=3, m=D/g is a positive solution of mT=0, so h_*<=2D/g<=2D/3.
* If g=2, x-y is even and nonzero mod D, since T is even. The congruence mT=x-y is solvable and has a nonzero solution modulo D/2. Using either sign gives a positive solution m<=D/4, so h_*<=D/2.
* If g=1, scale all residues by T^{-1}, so x'+y'=1 mod D. If either is zero, h_*=1. Otherwise their least nonnegative representatives sum to D+1. Put z=min(x',y')>=2 and t=2z-1. Distinctness gives 0<t<D. The least odd candidate in (1) is 2(z-1)+1=t. The least even candidate is 2 min(t,D-t), since x'-y'=±t mod D. Thus h_*=min(t,2(D-t))<=2D/3.

Integer h_* therefore satisfies the claimed floor bound in every case. The argument includes repeated equal gaps, although their primitive period is one.

## 3. Sharp example at maximum nonconstant total gap

Take D=2K-1, d=K-1, e=K, a=1 mod D. The residues are x=1,y=K; multiplying all congruences by 2, a unit modulo D, makes these {2,1} and their pair sum 3. Equation (1) becomes

    3m = 0 or ±1 (mod D)          for h=2m;
    3m = -1 or -2 (mod D)         for h=2m+1.

Equivalently the differences of multiplied interval-sum residues at fixed length difference are among 3m,3m±1 for even h and 3m+1,3m+2 for odd h. For positive h below floor(2D/3), all these differences relevant to equality are strictly between 0 and D (for even h, m>=1). At h=floor(2D/3) the value D occurs: if D=3q choose h=2q and 3m=D; if D=3q+1 choose h=2q and 3m+1=D; if D=3q+2 choose h=2q+1 and 3m+2=D. Hence h_*=floor(2D/3), exactly.

Every nonconstant pair of gaps <=K has D<=2K-1; the upper bound h_*D<=D floor(2D/3) is nondecreasing in D, and the example realizes it at the maximum D. This proves (2). For constant gaps d<=K the AP first-collision theorem gives leading coefficient 2d/sqrt(gcd(a,d))<=2K, achieved when d=K and a is coprime to K.

For K=2,3,4 the values of h_*D/2 for the nonconstant optimum are 3,7.5,14, respectively, all below K^2. For K=5 it is 27>25. For K>=6, using floor((4K-2)/3)>=(4K-4)/3 gives

    (2K-1)/2 * floor((4K-2)/3) >= (4K^2-6K+2)/3 > K^2.

The large-K ratio follows from D~2K and h_*~4K/3. QED.

## 4. Consequences and limits

For every fixed K>=5 there are arbitrarily large starting values a=1 mod (2K-1) for which F(a,K) has a lower coefficient strictly above 2K. In particular the previous uniform multi-plateau bound cannot be promoted to a universal matching upper bound. This does not yet upgrade the coefficient for every starting residue, or rule out still stronger patterns of period >=3 or nonperiodic patterns.

[Exact diagnostic](../sims/period_two_agent20.py) independently evaluates (1) and the general modular admissibility criterion on all 3,600 residue cases for ordered gap pairs 1..15, checks the universal bound and the exact nonconstant optimum for every K=2..30, and directly enumerates first collisions for six larger starts. These finite checks are not proof premises.

Source: Hegyvári–Pach–Tang, [arXiv:2611.30462v1](https://arxiv.org/abs/2611.30462) §3, exact problem and previous lower bounds in the [dossier](../README.md). The prior constant-gap and periodic proofs are explicitly credited. Scoped source search 2026-12-04 did not identify this period-two optimization; external priority and independent review remain pending. No new complete original count. Next: determine whether larger periods improve (2), and whether short prefixes can transfer the alternating advantage to all starting residues.
