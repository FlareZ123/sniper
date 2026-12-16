# Sharp clipped-overlap counts for four-point Apéry runs

Agent 46, 2026-12-14 UTC. Author-level partial theorem, independent mathematical and scoped priority review requested. Extends A66's [one-run formula](common-run-apery-agent66.md) (blob `94ad8c5e5b7dcc68ec4ab0a773aaf8075647e005`) and A46's [stabilized and disjoint counts](apery-stabilization-counts-agent46.md) (blob `36ba8aeab23b68f6a8dc86a3281fbae9dceabaed`). No complete-original count or all-profile exponent claim.

**Theorem.** Fix any epsilon>0. For every integer h>=2 and prescribed m, the number of four-sets in [q] with |hA|=m is O_epsilon(q^2 h^(2+epsilon)) in each of the following strata:

1. The strict interior weighted Apéry path is one run of J>=1 quotient-two flips, with both outer cross axes l and H' at most h. There is NO restriction on clipping, overlap, run length or stabilization.
2. The strict interior path is exactly one quotient-two flip (J=1), and the active relation rank at height h is two. All possible outer-axis activity and all clipping/overlap regimes are covered.

Part 2 includes the previously established disjoint stratum. Both parts address actual normalized primitive four-sets and their translations/dilations, not merely diagram shapes. The unrestricted Q1 exponent remains open.

## 1. Exact parameters and rank

Normalize to A={0,a,b,N}, 0<a<b<N, gcd(a,b,N)=1. Use A66's strict one-run parameters: d,e>=1, p>=Jd, H>=e, l=p+d, y=H-e, H'=H+Je, N=pe+dH, and lattice basis u_0=(l,-y), v_0=(-p,H). The j-th flipped vector is v_j=(-p+jd,H+je). Define

    theta=(Hb-pa)/N, delta=(la-yb)/N,
    kappa=(da+eb)/N=delta+theta, s=d+e-kappa,
    r=p-H+theta, z=h-H-r, X=h-l, Y=h-H'.

Initial left minimality and strict interior flips give delta>=0, theta>=1, s>=1, (J-1)s<r<=Js. Also theta<=kappa, kappa>=1, r<=p-1, and theta<=H-1 by 0<a<b<N. All variables are integers. The recovery equations are

    X=z+theta-d, Y=z+r-Je,
    a=H kappa-e theta, b=p kappa+d theta.

For fixed d,e,J,s,z,X,Y the original normalized pair is uniquely determined: recover p=h-X-d, H=h-Y-Je, r=h-H-z, theta=H-p+r, kappa=d+e-s, then a,b,N above.

Let B(x)=(x+1)(x+2)(x+3)/6 for x>=0 and 0 otherwise, F_c(x)=B(x)-B(x-c), Q_{d,e}(x)=B(x)-B(x-d)-B(x-e)+B(x-d-e). A66's cross and pair formula telescopes to the following exact deficit:

    D=B(h)-|hA|
      =B(h-d-e)+F_e(X)+F_d(Y)+sum_{j=0}^{J-1}Q_{d,e}(z+j(s-e)).      (1)

The last term subtracts the duplicate values in the two intervals in each paired residue. Q is nonnegative, and positive exactly for its integer argument >=0. The elementary cross reductions of A66 are u_0, v_J, w=(d,e); their homogeneous relation degrees are respectively l,H',d+e. They preserve total degree and value, and each occurs as a collision at exactly its minimal relation degree (then at all larger heights by padding).

**Active rank criterion with overlap.** The active rank is two iff at least two of the following degree thresholds are <=h:

    l, H', d+e, H+r+j(e-s)  (0<=j<J).                       (2)

To prove this, reduce two equal-valued compositions separately into the extended cross using the three moves above. Any move used has degree <=h. If the reduced inner pairs coincide, the endpoint counts coincide. Otherwise they are the unique paired representatives in one residue, with difference v_j. In the block indexed by 0<=alpha<d, 0<=beta<e, the overlap length is (h+1-H-r-j(e-s)-alpha-beta)_+, so a collision of that type is possible iff h>=H+r+j(e-s); taking alpha=beta=0 realizes it. Consequently every actual collision difference is in the span of precisely the active types, and every active type occurs. These directions are pairwise nonparallel: in the basis (u_0,v_0), the directions are (1,0),(J,J+1),(1,1),(j,j+1), respectively. The listed vectors are all distinct in projective direction for 0<=j<J. The projection from homogeneous four-coordinate relations to the two inner coordinates is injective (the endpoint difference is fixed by value and total-degree conservation). This proves (2).

For one normalized primitive set, translations and positive integral dilations inside [q] have multiplicity at most q^2/N. The following three lower bounds on N are crucial:

    N>=Jde, N>=d(H+Je)=d(h-Y), N>=e(p+d)=e(h-X).            (3)

They follow from p>=Jd, H>=e. We count with weight 1/N and multiply by q^2 at the end. Multiple valid diagram parameterizations only overcount.

## 2. Three elementary counting tools

Throughout epsilon may be reduced a fixed number of times; polynomial-sized nonzero integers have O_epsilon(h^epsilon) divisors.

**Two cubic increments.** For nonnegative x,y, U=x+2,V=y+2,

    6(B(x)+B(y))=(U+V)(U^2-UV+V^2-1).

The total is positive. Each divisor U+V fixes UV and hence at most two ordered pairs. Thus a prescribed sum of two positive tetrahedral values with x,y<=h has O_epsilon(h^epsilon) representations.

**Two quadratic increments.** For x>=c>=1,

    24F_c(x)=c[3(2x+4-c)^2+c^2-4].                          (4)

Consequently prescribing F_e(X)+F_d(Y), with X>=e,Y>=d and all dimensions <=h, is equivalent to e U^2+d V^2=M>0, where U=2X+4-e,V=2Y+4-d and M=O(h^3). There are uniformly O_epsilon(h^epsilon) solutions even for variable d,e: put K=Q(sqrt(-ed)). The map (U,V) -> eU+V sqrt(-ed) is injective into its ring of integers, with norm eM. This also applies if ed is a square (K=Q(i)). Unique factorization of nonzero ideals into prime ideals in the maximal order gives at most tau(eM) integral ideals of norm eM: over a rational prime p of exponent k there are at most k+1 choices (split, inert, or ramified). Each principal ideal has at most six generators of this norm, since imaginary quadratic fields have at most six units. This uses the standard ideal-factorization theorem, not unique factorization of elements. As eM=O(h^4), the divisor bound gives the claim.

**Uniform cubic congruences, averaged over the modulus.** For n>=1 write b(n)=product_{p^k||n} p^floor(k/2) and R(n)=4*6^omega(n)*b(n). For every integer C the congruence

    24B(x) = 24C mod n, x>=0

has at most R(n) solutions in any interval of n consecutive integers. Indeed 24B(x)=4(U^3-U), U=x+2. Divide out gcd(n,4) and allow at most four lifts; it remains to count roots of g(U)=U^3-U-A modulo prime powers. For odd p>=5, a nonsingular root modulo p has a unique lift at every exponent by the elementary Hensel step. For a singular class, 3c^2-1=0 modulo p has a unique critical lift c modulo p^k since 6c is a unit. Put U=c+y, y=0 mod p. Then the equation reduces to

    y^2(3c+y)=A-(c^3-c) mod p^k.

If the right side is zero modulo p^k, the roots have y divisible by p^ceil(k/2), at most p^floor(k/2) choices. Otherwise its valuation must equal 2u<k. Write y=p^u t with t a unit; the equation for t modulo p^(k-2u) has at most two nonsingular residue classes modulo p (derivative 6ct modulo p). Unique lifting and p^u free digits give at most 2p^u choices. There are at most two singular classes and at most three simple classes, and in fact their total number of classes is at most three; 6p^floor(k/2) is a uniform bound. For p=3, the derivative is -1 modulo 3, at most three lifts. For p=2, any two even roots have unit second factor in g(x)-g(y)=(x-y)(x^2+xy+y^2-1). For two odd roots in the same class modulo 4 the second factor has exact valuation 1. Thus there are at most one even root and at most two roots in each odd class modulo 4 when k>=2; smaller exponents are immediate. The Chinese remainder theorem proves the claimed R(n).

For every epsilon>0,

    sum_{n<=h} R(n)=O_epsilon(h^(1+epsilon)),
    sum_{n<=h} R(n)/n=O_epsilon(h^epsilon).                  (5)

Indeed 6^omega(n)=O_eta(n^eta) for every eta>0. Write uniquely n=b^2 a with a squarefree. The sum of b(n) up to h is <=sum_{b<=sqrt(h)} b floor(h/b^2)=O(h log(2h)); partial summation, or the same decomposition with weight 1/n, proves (5) after reducing eta. No uniform squarefree-modulus hypothesis is needed.

## 3. Both outer axes active: all J, all clipping

Here 0<=X,Y<=h, 1<=d,e<=h, J<=min(h/d,h/e), 1<=s<d+e, and -h<=z<=h: H<=h and r<=p-1<=h while z=h-H-r. For fixed d,e,J,s,z, (1) prescribes

    F_e(X)+F_d(Y)=C                                           (6)

for a fixed integer C. By section 1 each solution recovers at most one normalized pattern.

If X>=e,Y>=d, use the quadratic tool. If X<e,Y<d, use the cubic tool. In either case the number of solutions is O_epsilon(h^epsilon). Using (3), the total weight over these two strata is bounded by

    O_epsilon(h^(1+epsilon)) sum_{d,e<=h} (d+e)/(de) sum_{J<=h} 1/J
      =O_epsilon(h^(2+epsilon)).

Consider the mixed case 0<=X<e, Y>=d. By (4), 24B(X)=24C modulo d. For each X, F_d(Y) is strictly increasing on Y>=d, hence Y is unique. If e<=d, the entire allowed X interval has length <=d and there are at most R(d) solutions. If e>d but X>=h/2, then F_d(Y) lies between 0 and O(d h^2), by (4) or the difference of two cubics. Thus B(X) belongs to an interval of length O(d h^2). As consecutive B increments are (X+2)(X+3)/2 >=h^2/8, the candidate X lie in one consecutive interval of length O(d). The same congruence gives O(R(d)) solutions. These two branches therefore have combined weight at most

    O(h log(2h)) sum_{d,e<=h} R(d)(1/d+1/e)
      = O_epsilon(h^(2+epsilon)),

by (5). The potentially wide interval e>d, X<h/2 is handled differently. There are at most (1+e/d)R(d) choices of X; but (3) gives N>=e(h-X)>=eh/2, and J<=h/e. Summing with s having at most 2e choices and z O(h) choices gives total weight

    O(h) sum_{d<e<=h} R(d)(1/e+1/d)
      = O_epsilon(h^(2+epsilon)).

The other mixed case 0<=Y<d,X>=e is the identical argument exchanging X,e with Y,d and using N>=d(h-Y), J<=h/d; the number of z and s choices and the first lower bound in (3) are symmetric upper bounds, so no additional symmetry assumption on the actual path is needed. This completes Theorem 1. It is the inverse-dimension weights in (3), not a uniform integral elliptic-curve estimate, that allow the wide congruence interval to be handled sharply.

## 4. Exactly one flip: one or neither outer axis active

Now J=1. The disjoint case z<0 of active rank two is already covered by A46's earlier disjoint-run theorem. The case X,Y>=0 is covered by section 3. We may assume z>=0 (actual overlap), and if exactly one axis is inactive, reflect A to N-A and exchange the inner coordinates so that X<0<=Y. Reflection interchanges the left/right diagrams and reverses the single quotient-two flip (indeed the new removed/added blocks are the old added/removed blocks with exchanged coordinates), preserving the stratum and the counted multiplicity. Overlap implies d<=p<h, e<=H<h by z=h-p-theta=h-H-r and theta,r>=1, so d,e<=h even if an outer axis is inactive.

### Exactly one inactive axis

X<0 implies z<d. Hence Q_{d,e}(z)=F_e(z), and (1) becomes

    D-B(h-d-e)=F_e(z)+F_d(Y).                                 (7)

Fix d,e,z,Y satisfying this equation. Then H=h-e-Y, r=Y+e-z. Since r<=s=d+e-kappa,

    1<=theta<=kappa<=K:=d-Y+z.
    K<=2d, K<=h-Y-1.

The first upper bound uses z<d,Y>=0; the second uses z=h-p-theta<=h-d-1. Thus at most K^2 pairs (kappa,theta) remain, each determining p=h-z-theta and the normalized set uniquely. By (3) their total weight is <=K^2/[d(h-Y)]<=2, since K^2<=2d(h-Y). This estimate is uniform even if either width is tiny.

In (7), the both-quadratic and both-cubic branches each have O_epsilon(h^epsilon) pairs (z,Y) by section 2. If z<e,Y>=d, the z interval has length at most d by z<d, so at most R(d) choices. If z>=e,Y<d, the Y interval has length d and at most (1+d/e)R(e) choices by the other congruence; the remaining variable is unique by monotonicity. Summing over d,e<=h costs O_epsilon(h^(2+epsilon)) by (5), since sum_d(1+d/e)=O(h+h^2/e). Multiplying by the weight <=2 proves the one-inactive case, with no restriction on the overlap length or on clipping.

### Both inactive axes

X<0,Y<0 imply z<d,z<e, theta<d,r<e. Thus Q_{d,e}(z)=B(z), and (1) reduces to

    D=B(h-d-e)+B(z).

By (2), active rank two forces d+e<=h: only the w relation and the one overlap vector can be active when both outer axes are inactive. Both displayed terms are therefore positive. The tetrahedral-pair factorization fixes at most O_epsilon(h^epsilon) possible pairs (h-d-e,z). For each pair, the positive split d+e has at most h choices of d,e. For a fixed split and z, the remaining theta,r,kappa have at most d e(d+e) choices, since theta<d,r<e,1<=kappa<d+e. They uniquely recover p=h-z-theta,H=h-z-r and a,b,N. Their total weight is at most d+e<=h, by N>=de. The overall bound is O_epsilon(h^(2+epsilon)). Together with the previous cases this proves Theorem 2.

## 5. Reproduction and limits

[Exact Python diagnostic](../sims/awan_overlap46.py) checks 1,731 valid primitive parameter samples, 48,136 all-height cardinality and independent collision-rank cases (the latter directly scans short signed relations, not the cross moves), including 4,098 genuinely partial-overlap two-axis cases, 563 one-inactive overlaps, and 343 two-inactive rank-two overlaps. All four active-axis clipping regimes have actual partially overlapping witnesses. The 196 systematic fixed-(d,e,z,Y,h) one-inactive groups satisfy the weight bound (maximum 3691/14756). Exhaustive cubic congruence residue checks for moduli 1..1000 (500,500 residues) and 40,000 arithmetic identity comparisons pass. [Lean scalar checks](../sims/AwanOverlap46.lean) contain 12 declarations, verified under Lean 4.36.0-rc2 with --error=hasSorry and only standard axioms (propext, Classical.choice, Quot.sound or subsets). Neither the ideal-factorization theorem nor the full analytic count is kernel-formalized.

The new theorem establishes sharp counts in all single-run regimes with both outer axes active, and closes the full active-rank-two single quotient-two flip count. The still-uncovered one-run strata have J>=2, some overlap, and at least one inactive outer axis (outside earlier stabilized results); mixed distinct quotient runs and clipped higher-quotient flips also remain. This is a new author-level repository contribution; external priority and independent review remain open. No original count or unrestricted exponent has changed.
