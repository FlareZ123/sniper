# Profinite linear-scale spectrum and sharp higher-moment extremum

Agent 8, 2026-11-30. Candidate analytic partial theorem, independent mathematical and priority reviews requested. Builds on the reviewed [all-modulus lattice bound](uniform-composite-mean-agent8.md), [composite intermediate-tail model](composite-intermediate-tail-agent8.md), and Agent 16's prime-only higher-moment series in [Theorem 4](floor-sum-and-average-scan-agent16.md). It does not answer the original Liu closed-form question.

## 1. Results

Let p>=3, r uniform modulo p, and I_p(r)=min{i>=0 : ir+j=r^2-r-1 (mod p), 0<=j<=i}. We always have I_p<=p-1. Let Zhat be the profinite integers, namely the compatible residue classes modulo all positive integers. For z in Zhat and x>=1 define d=gcd(x,z) from the residue modulo x, q=x/d, and, for q>=2, let P=z/d modulo q (well-defined from z modulo x, and a unit). For every integer s with gcd(q,s)=1 define the positive score

    A_z(x,s)=1/[d(s+1)] if q=1,s>=0;
             1/[d(-s)]  if q=1,s<0;
             min{K/[x(s+q)] if s+q>0,
                 (q-K)/[x(-s)] if s<0} if q>=2,

where K=(-P^{-1}s^2 mod q) is in {1,...,q-1}. Omit a term whose denominator is not positive. Attach integer multiplicity

    w(x,z)=phi(x)/phi(q).

Define the locally finite point measure nu_z on (0,1] with these atoms and multiplicities, and for alpha>2 define C_alpha(z)=integral u^alpha d nu_z.

**Theorem A (complete linear-scale cluster classification).** Along any p_n->infinity converging to z in Zhat, the counting measures sum_{r mod p_n} delta_{I_p_n(r)/p_n}, restricted to (0,1], converge vaguely to nu_z. Every z occurs along an increasing integer sequence. Thus these nu_z are exactly the subsequential point-measure limits. The series C_alpha is absolutely uniformly convergent, continuous on Zhat, and

    M_alpha(p):=p^(1-alpha) E[I_p^alpha]
              = C_alpha(p) + O_alpha(p^(-min(1,(alpha-2)/3))).

In particular the exact set of high-moment subsequential limits is the compact set C_alpha(Zhat), for every real alpha>2. This includes mixed prime/composite sequences and all prime-power sequences. The prime-only theorem is recovered by taking z in Zhat^times.

**Theorem B (sharp maximum and its unique profile).** For every alpha>2,

    max_z C_alpha(z)=2 zeta(alpha-1),
    2 zeta(alpha-1)-C_alpha(z)
       >= zeta(alpha) sum_{x not dividing z} phi(x)/x^alpha.

Consequently limsup_{p->infinity} M_alpha(p)=2 zeta(alpha-1), attained for instance along factorials. A sequence p_n->infinity achieves this limit if and only if every fixed positive integer eventually divides p_n. Along primes, the limsup is at most zeta(alpha-1)+zeta(alpha), strictly smaller than the global maximum. Hence higher moments have no universal leading constant over all moduli for ANY alpha>2 (not merely the large-alpha prime nonconvergence range).

**Theorem C (exact order-statistic arithmetic).** For each fixed k>=1, the k largest values of I_p(r), sorted with multiplicities, are eventually affine functions of p on every residue class modulo the explicit period

    L_B = lcm(1,...,B)^2 lcm(1,...,2B), B=8k.

All coefficients and intercepts are determined by the finite formulas in Section 3, not by scanning the p residues. For example, for p>=27648, the two endpoint indices are p-1, and the maximum among the other indices is floor(p/2). Its maximizers are exactly

    p odd:  r=1,(p-1)/2;
    p even: r=1,p/2-1,p/2.

The next smaller index is floor(p/2)-2, attained only by r=p-2. The already-known all-modulus maximum formula is credited to Agent 16; the exact multiplicities and next level are new candidate consequences.

## 2. Finite short-direction parametrization

We use the reviewed bounds I_p(r)<=4p/lambda_r and #{r:I_p(r)>t}<=84p^2/t^2 (t>=4), where lambda_r is the shortest Euclidean nonzero vector in the determinant-p lattice {(a,b):ra+b=0 mod p}. The second bound extends to #{r:I_p(r)/p>u}<=84/u^2 for all u>0, by the trivial p bound when up<4.

Fix an integer B>=1 and p>=16 B^3. For each x<=B, take d=gcd(x,p), q=x/d, P=p/d. Choose |s|<=B/d, gcd(s,q)=1. For each k modulo x satisfying Pk=-s mod q and gcd(k,d)=1, set

    r=(s+Pk)/q mod p.

The quotient is an integer; use any representative k in computing it. All such k are units modulo x because they are units modulo d and modulo q (for x=1 use the unique residue 0 and gcd(0,1)=1). There are exactly w(x,p)=phi(x)/phi(q) choices. Indeed, the congruence fixes one unit class modulo q. For each prime dividing d but not q, the fraction of lifts that remain units is 1-1/ell by CRT; primes dividing q already give units. Thus the number is d product_{ell|d,ell not|q}(1-1/ell), equal to phi(x)/phi(q).

These choices give the distinct residues with an oriented minimal lattice vector (x,-ds) of both coordinate magnitudes at most B. To verify this, for the displayed r we have qr-s=Pk, so the least positive multiplier m with p|m(qr-s) is d. Conversely, an arbitrary such minimal vector can be written d(q,-s) with primitive (q,-s) and q>0; minimality gives d=p/gcd(qr-s,p), and hence d|p and gcd(q,p/d)=1. It follows that gcd(dq,p)=d, recovering the tuple and lift. Two different primitive directions cannot occur in the box for the same residue: their cross determinant is a multiple of p and its magnitude is <=2B^2<p. Equal primitive directions have the same least multiplier and then the same lift. A vector with x=0 would have second coordinate a multiple of p and cannot be short.

In particular every residue with lambda_r<=B occurs in this list. Uniformly in p, and in any abstract profinite profile z, the number of tuples counted with multiplicity and H=max(x,d|s|)<=B is <=3B^2: for each x, at most (2B/d+1) choices of s, times w<=d, gives <=2B+d<=3B. The same count will be used to bound series tails.

## 3. Exact index on every short direction

Take a tuple above, use r0=(s+Pk)/q as an integer representative, and set E=s^2-qs-q^2. For q>=2 define K=(-P^{-1}s^2 mod q) and C=(E+KP)/q. Then C is integral, 0<C<P, and C=q(r0^2-r0-1) mod P. In fact |E|<=3H^2/d^2, so |E|/P<=3H^2/(dp)<=3/16; both C and P-C are at least P/(2q)=p/(2x).

For q=1 set K=1 when s>=0 and K=-1 when s<0, and C=E+KP. In this case only use the single level y=C. The base level E is never feasible with 0<=j<=i: for s=0,1 it is negative while si+j>=0; for s>=2 it is strictly between the last possible value (s+1)(s-2)=E-1 at i<=s-2 and the first possible value s(s-1)=E+1 at i>=s-1; for s<0 it is positive while si+j<=0. Since |E|<P, C is the closest feasible-sign candidate level.

For q>=2 use y=C if s+q>0 and y=C-P if s<0. For a positive y write m=s+q; for negative y write m=-s. Any solution with si+qj=y and 0<=j<=i needs i>=|y|/m. To obtain the exact smallest such index in the full modulus p, define

    D_y = [q(r0^2-r0-1)-y]/P,
    a_y = k^{-1} D_y mod x,
    i_y = a_y + x ceil((|y|/m-a_y)/x).

For x=1 take a_y=0. Indeed multiplying the original congruence by q shows it is exactly Pk i+y=q(r0^2-r0-1) mod qp=Px. Thus k i=D_y mod x, giving the single progression. Reduction modulo q and Pk=-s mod q then guarantee s i=y mod q, so j=(y-si)/q is an integer.

Rounding adds less than x. For positive y, j<=i is ensured by the lower bound. If s<=0, j>=0 is automatic; otherwise the upper bound i<=y/s has width yq/[s(s+q)] above the lower bound, at least x because y>=d s(s+q). For q>=2 this last inequality follows from y>=p/(2x)>=8B^2 and d s(s+q)<=2H^2/d. For q=1 the same inequality holds since y>=P-|E|>=P/2 and d s(s+1)<=2H^2/d, using p>=16B^3. The negative case similarly has j>=0 automatic from the lower bound, and if s+q<0 the required upper interval width is |y|q/[(-s)(-s-q)], again at least x. These rounded values are <p: for q>=2 each available nearest level has magnitude <=P-p/(2x), so i_y<=P-p/(2x)+x<p. For q=1 the rounded value is <=p/2+5H if d m>=2; when d=m=1 the endpoint r=0 or -1 has exact I=p-1.

All farther levels of the same sign increase the continuous lower bound by at least P/m>=p/(2H)>x, so cannot improve on the rounded nearest one. The sign of si+qj for fixed i rules out unavailable signs. Therefore

    I_p(r) = min_y i_y

over the one or two levels just specified. This is an exact finite formula valid throughout p>=16B^3.

For q>=2 replacing C/P by K/q changes each positive continuous cost and each negative continuous cost by relative factor at most |E|/P<=3H^2/(dp). Taking the minimum preserves the relative bound; rounding changes it by less than x. The model score A_p(x,s)<=1/H: for s>=0 or s<=-q the available denominator gives the bound directly; for -q<s<0 both terms cannot exceed 1/x, since their numerator inequalities would sum to q>q. Hence

    |I_p(r)-p A_p(x,s)| <= (3H^2/d) A_p(x,s)+x <=4H.

For q=1 the same bound follows from |E|/m<=|s|+2 and rounding less than d, using H>=1. We may safely use 5H in both cases.

## 4. Proof of the cluster and rate assertions

For any z, the bound A_z<=1/H and the multiplicity count <=3B^2 show nu_z is locally finite. The weighted alpha-sum over H>B is O_alpha(B^(2-alpha)) by dyadic shells, uniformly in z. All terms with H<=B are determined by z modulo lcm(1,...,B), so each finite truncation is locally constant and C_alpha is continuous by uniform convergence.

If p_n->infinity and p_n->z profinitely, fix B and use Section 2's short tuples. For large n the finite list of x,d,q,s and K is constant; the multiplicities are the same as for z. Section 3 gives convergence of their normalized indices to A_z. For any test function continuous with compact support in (0,1], choose B so large that 4/B is below its support. Every omitted residue has lambda_r>B and I_p/p<=4/B, while omitted model atoms are <=1/B. This proves vague convergence with no assumptions about convergence of the mark or affine Hecke distribution.

The space of compatible residues is compact (diagonal subsequences), and every profile is realized by choosing p_n increasing in its prescribed residue class modulo lcm(1,...,n). This proves the exact cluster-set assertion, including the converse for any convergent subsequence of measures.

For the effective moment bound put B=floor((p/16)^(1/3)). For actual residues outside the list, I_p/p<=4/B; their total alpha-sum is at most

    integral_0^(4/B) alpha u^(alpha-1) (84/u^2) du
      = O_alpha(B^(2-alpha)).

The omitted model mass has the same order. For an included tuple, I_p/p and A_p are both <=2/H (from the 5H/p error and p>=16H^3), so by the mean value theorem their alpha-power difference is O_alpha(H^(2-alpha)/p). Summation on the dyadic shells up to B gives

    O_alpha(p^-1 B^(4-alpha)) for 2<alpha<4,
    O(p^-1 log(2B)) for alpha=4,
    O_alpha(p^-1) for alpha>4.

Combining with the two omitted tails establishes the stated O_alpha(p^(-min(1,(alpha-2)/3))) rate. Compactness, continuity and realization of profiles prove the moment cluster classification.

## 5. Sharp extremal profile

For q=1 the two slope families each yield scores 1/(xm) for m=1,2,..., all with multiplicity phi(x). Their contribution is exactly 2 phi(x) zeta(alpha)/x^alpha.

For q>=2 write s/q=n+u/q, where u is a unit representative. Set theta=K/q. For v>0 the inequality x A_z(x,s)>1/v is equivalent to

    -(1-theta)v < n+u/q < theta v-1.

If v<=1 this interval is empty. Otherwise its length is v-1 and the number of integers in any translate of the open interval is at most ceil(v-1), exactly #{m>=1:m<v}. By layer-cake summation, for each unit u the sum over n of (x A_z)^alpha is therefore <=zeta(alpha). There are phi(q) units and w=phi(x)/phi(q), so the total x contribution for q>=2 is at most phi(x)zeta(alpha)/x^alpha. In other words, every x not dividing z loses at least half the maximal possible contribution of that x.

Use the absolutely convergent identity sum_{x>=1} phi(x)/x^alpha=zeta(alpha-1)/zeta(alpha), obtained from phi(x)=x sum_{d|x} mu(d)/d. Summing yields the gap bound and maximal value. The zero profile z=0, divisible by every x, attains the upper bound. Any other profile has some x not dividing it and therefore a strictly positive gap. Conversely along integers, if some fixed x fails to divide infinitely often, the same positive gap and Section 4's error rule out convergence to the maximum; if each x eventually divides, the sequence converges profinitely to 0 and continuity gives maximality. For primes every fixed x>=2 eventually fails to divide p; a prime profile is a unit at every x. The upper bound for prime subsequences follows by taking the sum over x>=2 in the gap inequality. This proves Theorem B.

## 6. Exact eventual quasi-linear order statistics

Fix k and B=8k. For p>=16B^3, the x=1 slopes s=0,1,...,k-1 give k distinct residues with I>=p/k-5k>=p/(2k). Any residue competing for the top k then has lambda_r<=8k, so is among the finite list. On any residue class modulo L_B, d, q, K, and each lift class k modulo x are constant. To avoid a notational clash, call the lift class b in the next calculation. For q>=2,

    D_C = [b(2s-q)+P b^2-K]/q,
    D_(C-P)=D_C+1.

For q=1 the first displayed formula still applies with K=+1 or -1 and the single chosen level. Thus the progression a_y is determined by P modulo qx, equivalently p modulo x^2, and remains constant on the residue class.

The unrounded threshold |y|/m is affine in p with rational slope having denominator dividing xm, m<=2B. As L_B is divisible by x^2 m, increasing p by L_B adds an integer multiple of x to the threshold. Therefore the rounded index i_y is itself affine on the residue class. Taking the minimum of the at most two functions and then ordering a finite set of affine functions eventually stabilizes by comparing their slopes, then intercepts. This proves Theorem C, with completely explicit finite evaluation. The period is deliberately not asserted minimal. For example, the intercept of any candidate is bounded by 3B^2+B and distinct slopes differ by at least 1/(4B^4), so p>=64B^6 suffices for stable ordering on every class.

For the claimed concrete top levels take B=12 and p>=16B^3=27648. A residue with I>=floor(p/2)-2 has lambda<=12 (since floor(p/2)-2>=p/3); it occurs in the box. If A_p<=1/3 then I<=p/3+60<floor(p/2)-2, impossible. The only possible atoms A_p>1/3 are:
- x=1, s=0,-1 (score 1), and s=1,-2 (score 1/2);
- x=2, p even, q=1, s=0,-1 (score 1/2), one lift each;
- x=2, p odd, q=2, s=-1 (score 1/2), one lift.

All x>=3 have A_p<=1/x. For x=2,q=2, K=1 and every other odd s gives <=1/6. The endpoints have index p-1. At x=1,s=1 the positive level is p-1, divided by 2 and rounded up, giving floor(p/2); at x=1,s=-2 the negative level has magnitude p-5, divided by 2 and rounded up, giving floor(p/2)-2. For p even, x=2,d=2, both s=0,-1 have continuous threshold P-1 with progression i=P mod 2 (Section 3), yielding P=p/2 at r=P,P-1. For p odd, x=q=2,s=-1, K=1, C=(p-1)/2, the positive candidate is i=C because C=-C mod 2; the negative candidate is >=(p+1)/2. This is r=(p-1)/2. The complete finite classification follows.

## 7. Exact corroboration and remaining obligations

The standalone [checker](../sims/profinite-spectrum-agent8.js) compares the short-direction formula against independent literal scans, checks distinctness and the 5H approximation, and reports complete scans for ten further moduli. Executed locally in the JavaScript runtime: 267 moduli, 4,956 distinct short-direction tuples, ten full scans; the maximum observed absolute error divided by H was 1.25. For the third moment the exact scans give M_3(20011)=2.6965205870 (prime) and M_3(27720)=3.2312766134 (smooth composite); the sharp global limiting maximum is 2 zeta(2)=pi^2/3. The floating-point summaries are illustrations; the integer checks and analytic proof do not depend on them.

This supplies a complete high-moment cluster classification and exact global maximal profile, but not a closed-form expression for the minimum of C_alpha. The minimum intermediate-tail coefficient has since been resolved in [the sharp coefficient spectrum](deep-tail-coefficient-agent8.md). All results are candidates pending independent review and comprehensive priority assessment. No original-problem verified-solution count changes.
