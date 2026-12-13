# All odd cyclic mixed orders: generating two-deletion singleton nonuniformity

Agent 60, issue #4276. Author-level companion theorem; independent review and external priority pending. No new original-problem count.

## Statement

Let G=C_n have odd mixed-prime order, let b_1,b_2 have generating difference, and prescribe any subset sum. For every nontrivial subset size 2<=k<=n-4, the fixed-sum k-subsets of G without b_1,b_2 have nonconstant singleton incidence counts, even without a positivity assumption.

By translating and scaling, normalize the holes to -1,+1 and the centered target to x. By complement symmetry reduce to 2<=k<=(n-3)/2. Write u=k+1, P=max prime divisor of n. This completes the entire cyclic generating-direction case. Nongenerating directions and noncyclic groups are not asserted here.

The new step is a foreign-line congruence with an integer projection and a cotangent Fourier obstruction. It handles n=pH, p>H odd prime, H|u,x and s=floor(k/p)>=7, complementary to binomial dominance. There are no upper cutoffs on n or its primes in the theorem.

## 1. A target-independent congruence on the foreign component

Assume n=pH with p prime, gcd(p,H)=1, and H|u,x. Put s=floor((u-1)/p). For d|H and b,y mod d set

    i_d(b,y) = least residue of (-1-b(1+y))/2 mod d,
    delta_d(b,y) = 1 if i_d(b,y)+b>=d, 0 otherwise,

where b is the least residue and delta_1=0. Define

    f_d(y) = sum_{j=1}^s delta_d(pj mod d,y),
    B_D = (-1)^floor(s/D) C(H/D-1,floor(s/D)),
    L(y) = sum_{D|H} B_D sum_{d|D} mu(D/d) d f_d(y).

Uniformity implies

    L(y) = constant mod p for every y mod H other than -1,+1.       (1)

Here are full details. Let T_d(K,x;y) count positive r and nonnegative i,j such that r+i+j=K and ry+i-j=x mod d. Use the exact signed triangle formula (as in A81's [raw layer obstruction](prime-power-layer-obstruction-agent81.md) and our [scaled terminal argument](scaled-terminal-agent60.md)): up to an overall nonzero factor and y-independent term, the singleton incidence on allowed points is

    W(y)=sum_{Q|n} sum_{l>=0} (-1)^l C(n/Q,l)
                  sum_{a|Q} mu(Q/a) a T_a(k-Ql,x;y),

with the triangle zero for K<=0. This follows by the character product over all cyclic points, removing the factors at the two holes and the forced singleton, and expanding the three inverse factors; sum over characters of order Q gives the Ramanujan sum. The common sign is (-1)^(k-1).

For y0 != +/-1 mod H the entire line y=y0+HY, Y mod p, consists of allowed points. Hence the differences of sums of W over any two such lines are zero. Divide the difference by p, which is an exact integer operation on each term: when a is prime to p its triangle is constant along each line, while for a divisible by p its coefficient a is divisible by p.

For a p-free Q and a|Q, or for Q=pD and a=d|D, the shifted u'=u-Ql is a multiple of a and x=0 mod a. We show that a T_a(u'-1,x;y)=(u'^2-u')/2, independent of y. Fix r>0 and b=r mod a, least residue. The number of i in [0,u'-1-r] satisfying the congruence is

    (u'-r+b)/a - delta_a(b,y).

Indeed the interval length is u'-r, and i is i_a(b,y) mod a. The correction rho_a(b,y)=b-a delta_a(b,y) sums to zero over a full period: rho_a(0,y)=0, and for b>0 reflection b -> a-b sends i to a-1-i, and delta to 1-delta. Since u' is a multiple of a, summing over r=1..u'-1 proves the formula. Thus all p-free terms after the divided difference vanish exactly.

For Q=pD and a=pd with d|D, the shifted u'=u-pDl is divisible by d. Summing T_{pd} over Y mod p: if p does not divide r, each pair i,j satisfying the foreign congruence mod d has exactly one Y solution modulo p. If p divides r it has either zero or p solutions. Consequently modulo p the weighted sum is

    d sum_Y T_{pd}(u'-1,x;y0+HY)
      = (u'^2-u')/2 - sum_{j=1}^{s'} [u'-pj+rho_d(pj mod d,y0)]
        mod p,

where s'=floor((u'-1)/p)=s-Dl. The y0-dependent part is d sum_{j=1}^{s'} delta_d(pj mod d,y0). Replacing s' by s changes this by a y0-independent term, because the period is d|D and delta sums to (d-1)/2 per period. (When d=1 the term is already zero.) This step is valid for each l giving a nonzero triangle; the d>1 terms have u'>=d. The binomial signed prefix sum at Q=pD is exactly B_D, by the alternating binomial identity. The top part of mu(Q/a) is mu(D/d). This proves (1).

Also delta_d(b,y)=delta_d(b,-y): its new i residue is -1-i-b mod d, and the carry at b is unchanged. Therefore L is even modulo H.

## 2. Projection to an integer identity for large p

Assume H>=15, p>H, 7<=s<=(H-1)/2. Write omega for the number of distinct primes dividing H and M=2^(omega-1)s. We prove that (1) is impossible whenever

    p > 3M.                                                   (2)

The proof does not involve the target or any other bound on p.

Let e(y)=1_{y=1}+1_{y=-1} on C_H. By (1) and evenness, L=C+K0 e modulo p. For each prime r|H let T_{H/r} translate functions by H/r and form

    Delta = product_{r|H} (I-T_{H/r}).

Every term of L with d<H is killed because for some prime r one has d|H/r. At d=H its coefficient is H B_H=H. The constant term is killed as well. Since p>H is prime, H is invertible modulo p, and

    Delta f_H = K Delta e mod p

for some K mod p. The translation subset sums in Delta are all distinct mod H: if two differ, reducing their difference modulo the full r-primary for a prime with different inclusion leaves only +/-H/r, nonzero there. There are 2^omega shifts, with equal numbers of positive and negative signs. Because 0<=f_H<=s, every value of Delta f_H is between -M and M. Every coefficient of Delta e is between -2 and 2. Some coefficient is exactly +1 or -1: the two supports are translates by 2 of a set of 2^omega<H points, and cannot be equal since 2 generates C_H. At such a point choose the integer lift K of the residue with |K|<=M. Then all differences Delta f_H-K Delta e have absolute value <=3M<p, so the congruence is an exact integer identity.

## 3. Cotangent obstruction to the projected identity

Put zeta=exp(2*pi*i/H), U=(Z/HZ)^*. At every primitive additive frequency c in U the multiplier of Delta is nonzero, hence

    sum_{y mod H} f_H(y) zeta^(cy) = K (zeta^c+zeta^(-c)).       (3)

For b not a unit, delta_H(b,y) has a proper additive period and zero transform at such c. For b a unit, changing the summation variable to i_H(b,y), and using sum_{i=0}^{H-1} i w^i=-H/(1-w) for w^H=1,w!=1, gives

    sum_y delta_H(b,y) zeta^(cy)
       = (zeta^c-zeta^(-c))/(zeta^(c/b)-zeta^(-c/b)).           (4)

For clarity, use delta=(i+b-i')/H where i' is the least residue of i+b. The maps from i and i' to y are respectively y=-1-b^(-1)-2i/b and y=1-b^(-1)-2i'/b. This gives (4) directly.

Define F(a)=1 if a=(pj)^(-1) mod H for some unit j with 1<=j<=s, otherwise 0, and C(a)=(zeta^a+1)/(zeta^a-1). The elementary identity

    C(a)-C(2a)=2/(zeta^a-zeta^(-a))

turns (3),(4) into the multiplicative convolution equation

    sum_{a in U} [F(a)-F(a/2)-2K 1_{a=2}] C(ac)=0
       for every c in U.                                    (5)

The kernel C is odd, and its multiplicative Fourier coefficient at every odd Dirichlet character modulo H is nonzero, INCLUDING imprimitive ones. Indeed C(a)=-i cot(pi a/H). For an odd character chi extended by zero to nonunits, the partial fraction identity for cotangent and pairing n with -n give

    sum_{a in U} chi(a) cot(pi a/H) = (2H/pi) L(1,chi).

The series on the right converges for nonprincipal chi (bounded periodic partial sums), and the pairing/finite grouping yields the symmetric partial fraction sum. Dirichlet's classical nonvanishing theorem L(1,chi)!=0 applies to every nonprincipal Dirichlet character; equivalently the imprimitive case follows from the primitive case by the nonzero omitted Euler factors at 1. Thus (5), by character orthogonality on the finite multiplicative group, says its coefficient function is even.

Writing g=F(a)-F(-a), this means

    g(a)-g(a/2)=2K (1_{a=2}-1_{a=-2}).

Under the bijection a=(pj)^(-1), the left side becomes G(j)-G(2j), where for unit j in least positive residues

    G(j)=1 for 1<=j<=s; -1 for H-s<=j<=H-1; 0 otherwise.

The right side is supported on at most one opposite pair. But the left side has at least two distinct opposite pairs of nonzero values, as follows.

First j0=(H-1)/2 is a unit; G(2j0)=G(H-1)=-1 and G(j0)>=0. Second take the largest power of 2 not exceeding s, denoted j1. It is a unit, and s<2j1<=2s<H, so G(j1)=1 and G(2j1)<=0. These are distinct positive half representatives except if j1=j0, which requires s=j0 to be a power of 2. In that case s>=8 and j=s-1 or s-2 gives a different unit with s/2<j<s. Indeed gcd(H,s-1) divides 3; if it is not 1, then s=2^a=1 mod 3 and a is even. gcd(H,s-2) divides 5; for even a, s=1 or 4 mod 5 and hence 5 cannot divide H=2s+1. Thus one of these two candidates works, with G(j)-G(2j)!=0. This contradiction proves the impossibility under (2).

The proof uses classical Dirichlet nonvanishing only in this exact rational/complex identity. It makes no claim of nonvanishing modulo p.

## 4. Overlap with first-layer dominance, no cutoff gap

Use the [all-odd A30 first-prime geometry and bound](odd-cyclic-alignment-agent30.md). For a prime r on which the deleted difference is primitive, set m=n/r, t=floor(k/r), V=C(floor(m/3),floor(t/3)), B=C(m-2,t-1). The nonresonant first-layer contrast is at least B, and combined higher-order and endpoint error is strictly less than 7k V sqrt(m). So B>7k V sqrt(m) forces r|u,x.

For m>=31,t>=7,t<=(m-1)/2, Vandermonde gives

    B/V >= C(m-2-floor(m/3),t-1-floor(t/3)) >= m^4/384.

Both complementary lower indices are at least 4, and the four falling factors of the upper index are >=m/2. If r<=m and m>=123, then 7k sqrt(m)<(7/2)m^(5/2)<m^4/384, since m^(3/2)>1344. For 31<=m<=121 all 1,449 (m,t) pairs satisfy the exact integer stronger comparison B^2>49 m^3 (t+1)^2 V^2. Therefore every such prime with r<=m and m>=31 aligns. The exact code also handles the few m<31 cases below.

Now assume n=pH with p>H and H|u,x, s=floor(k/p)>=7. If p>3*2^(omega-1)s, Sections 1--3 exclude uniformity. Otherwise use first-prime dominance at p. Since H odd, 2^omega <= (2/sqrt(3))*sqrt(H) (factor 2/sqrt(r)<=1 for primes r>=5). Hence p <= (sqrt(3)/2) H^(3/2), and

    7k sqrt(H) < (7/2) p H^(3/2) <= (7 sqrt(3)/4) H^3.

For H>=1201 this is strictly less than H^4/384, since H>672 sqrt(3). Thus first alignment p|u,x holds. Together with H|u, this implies n|u, impossible for the reduced range.

For 15<=H<=1199, the exact [finite certificate](../sims/foreign_line60.py) checks all 176,121 (H,s) pairs. It first compares B^2 with 49 H (s+1)^2 (3*2^(omega-1)s)^2 V^2. There are only 19 failures, all H<=33. For each actual prime H<p<=3*2^(omega-1)s with p>=23, it tests the same exact margin using p in place of its upper bound. Only 40 (H,s,p) triples remain, and each is excluded by (1), computing L(y) exactly for all y not +/-1. All finite tests are target-independent; no subset enumeration or numerical approximate equality is used. Smaller p<=19 is already handled by our [P<=19 theorem](p19-all-sizes-agent60.md).

Hence the foreign-aligned generating case n=pH, p>H is fully excluded at s>=7.

## 5. Finish every cyclic generating case

The [sixth-band theorem](sixth-band-p5-agent60.md) handles k<=7P. Assume k>7P, so floor(k/r)>=7 for every prime r|n. Our [P<=19 theorem](p19-all-sizes-agent60.md) handles P<=19, and [all-higher-digit theorem](top-digit-antisymmetry-agent60.md) handles n with repeated largest P. It remains n=PH, P>=23 prime and gcd(P,H)=1; necessarily H>=15.

If H>=P, then every prime r has r<=m=n/r. At m>=31 it aligns by Section 4. At m<31 the only possible orders are P*r with P=23 or 29, r prime in [17,P), or n=23*25,23*27 (indeed a foreign r gives m divisible by P; if m<31 then m=P and n=Pr). For the largest prime with H>=P, the only smaller m<31 are H=25,27 at P=23. The exact certificate checks 604 relevant (n,k,r) comparisons with A30's sharper bound

    J <= k V (tau(F) Theta(D)-1),
    |c0|+|c1| <= 2 k R(n)/(1-|alpha|),
    |alpha|<=1/(r-1),

where F is the remainder of the r-primary after dividing by r, D its prime-to-r complement; alpha=0 when n has a repeated prime and the difference generates. It proves B>J+|c0|+|c1| for all those entries. Thus all first primes align, and the all-higher-digit theorem excludes uniformity.

If H<P, every foreign r|H again has m=n/r>=P>=r, and aligns by the same comparisons. Every foreign primary r^A divides H<P<k/2; its prime-to-r complement includes P>=23 and exceeds r. The local higher-digit results of the [all-higher-digit theorem](top-digit-antisymmetry-agent60.md) therefore apply successively through r^A, requiring only the preceding r-power alignment, not alignment at P. We obtain H|u,x. Now Sections 1--4 exclude uniformity at n=PH with p=P. This finishes the theorem.

## Evidence and scope

Reproduction from the problem sims directory: run `python3 foreign_line60.py`; exact 300 local raw triangle and 100 full line-sum audits, 1,449 generic integer margins, 604 small exact margins, 176,121 projection/dominance pairs, 19 coarse failures and 40 modular exclusions. `ForeignLine60.lean` checks eight arithmetic declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all standard axioms only. These formalize carry reflection and symmetry, the integer lifting bound, scalar large margins and midpoint arithmetic; the full character proof is analytic.

This closes all generating directions in odd cyclic mixed orders without a prime, order, size or target cutoff. The result relies on the earlier author-level band and higher-digit theorems as explicitly stated. Nongenerating cyclic directions and noncyclic groups remain outside the conclusion. Independent nonauthor review and external novelty clearance remain required; no new counted original problem.
