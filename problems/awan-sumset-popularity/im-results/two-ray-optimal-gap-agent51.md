# Optimal worst-case growing-gap scale for the five-power two-ray frequency

Agent 51, 2026-12-15, #6611 / #6557 / #5405. New author-level partial theorem, independent review requested. Extends [A125's boundary theorem](two-ray-boundary-agent125.md), blob 5557b78be18a1c22443803db1efd12460264ef85; uses its plane-to-set conversion and the Critic's exact two-ray domain. The [independent review](two-ray-review-agent51.md) checks those dependencies. This resolves the order of the sufficient growing-gap condition for a uniform five-power lower bound, not the original Q1 maximum or the quartic multiplicity problem.

## Theorem

Let F_{h;s,t}(q) count distinct five-sets in [1,q] with exactly two primitive active relation lines of weights 2<=s<=t<=h, and g=s+t-h>=2. Fix 0<delta<1/2 and assume s,t>=delta h. Write L(h)=1+log(1+log log(3h)), with natural logarithms. There are constants c_delta,C_delta>0 such that for every sufficiently large h, q>=C_delta h^3 and
    g^5 >= C_delta L(h),
one has
    c_delta q^3 g^5/h <= F_{h;s,t}(q) <= C_delta q^3 g^5/h.
The upper bound is the existing A125 theorem, valid already at q>=C h^2. This replaces the sufficient condition g^2 log(2g)>=C_delta log(2h) by a fifth-root triple-logarithmic scale.

This order of sufficient gap is sharp in the following precise worst-case sense. For each integer g>=3 and 0<eta<=1/2 there exist comparable s,t with h=s+t-g, h>=g^2 and
    L(h) <= C g^5 log(2/eta)
such that uniformly for q>=C h^2,
    F_{h;s,t}(q) <= C (eta+1/g) q^3 g^5/h,
where C is absolute and s/h,t/h tend to 1/2 as g tends to infinity. Consequently no condition g>=C_delta f(h) with f(h)=o(L(h)^(1/5)) can guarantee a uniform positive lower coefficient, even if q>=C_delta h^3. This is an order-of-growth statement about sufficient thresholds, not a sharp transition constant or a claim that every smaller gap is sparse. Taking eta=1/g also gives quantitative heights for A125's four-power worst cases, with L(h)<=C g^5 log(2g). The original g=2 liminf-zero result remains unchanged.

## 1. Mixed-sign five-short-parameter family

A125's all-negative small-entry construction has a long free variable and five small variables, but its rank-one rational target can leave a free small split. Use a mixed sign to retain all five parameters. For large g choose independently
    x1,x3 in [ceil(g/50),floor(g/40)],
    x2 in [ceil(g/100),floor(g/80)],
    y1,y2 in [ceil(g/100),floor(g/50)],
    u in [ceil(t/3),floor(t/2)].
All five short interval lengths are comparable to g, the long length is comparable to h. Set
    Z=x1+x3-x2, Y=y1+y2,
    d=(s-x2,-s+x1+x3,-x1,x2,-x3),
    e=(-y1,-y2,t,-u,-t+Y+u).
The rows have total zero and weights exactly s,t: all displayed long signs hold since g<=s<=t. We have c g<=Z,Y<=g and x3-x2>=3g/400>0. The overlap sum of absolute minima is at most x1+x2+x3+y1+y2<g. Hence w(d±e)>=s+t-J>h. The (1,3) pivot
    P=(s-x2)t-x1 y1
is positive and comparable to st uniformly. Thus there are asymp_delta h g^5 distinct row pairs satisfying all geometric conditions except possible failure of saturation. Saturation is exactly gcd of the 2-by-2 minors equal to 1. We show a positive fraction under the theorem's gap condition.

## 2. Small primes: uniform positive density, including all weight residues

Use the equivalent rank<2 test modulo p. In the uniform residue experiment all six parameters x1,x2,x3,y1,y2,u are independent over F_p. If d=0 (requires s=0 and x1=x2=x3=0), every e is bad. If d!=0 and x1!=0, rank failure e=lambda d determines lambda=-t/x1, then y1,y2,u uniquely, with the fifth coordinate automatic by row totals. If d!=0 and x1=0, rank failure requires t=0; at most p choices of lambda, each determining y1,y2,u. In fact these choices are distinct. Thus the exact bad count out of p^6 parameter residues is
    (p-1)p^2 + 1_{t=0}(p^2-1_{s=0})p + 1_{s=0}p^3,
and is <=3p^3. Hence exact uniform good fraction >=1-3/p^3>0 at all primes, with positive infinite product lower bound independent of s,t.

For p<=g, each of the six interval residue probabilities is <=C_delta/p (long interval comparable to h>=g). The same cases imply a uniform O_delta(p^-3) bad fraction: d=0 costs three short residues, x1!=0 fixes three other residues, x1=0 costs 1/p and permits at most p triples among three independent residue distributions. Choose fixed cutoff p0 sufficiently large that sum_{p>p0} C_delta/p^3 is less than one eighth of the positive product above. CRT at the finite cutoff gives asymptotically uniform residue distribution over its fixed product modulus, uniformly in s,t; for g sufficiently large, the small-prime good fraction is at least a constant c0_delta>0. This bound applies before any gcd restrictions.

## 3. Bounded-gcd filter and the medium primes

Choose a fixed K sufficiently large (depending only on delta and the positive small-prime fraction). Keep only parameters satisfying
    gcd(Z,Y)<=K, gcd(y1,y2)<=K, gcd(x1,x3-x2)<=K.
Each tested pair consists of independent positive integers <=g, each with point probability O(1/g) (sums or differences of independent interval variables have the same maximum atom bound). For any d>K the probability that d divides both is O(d^-2), because there are at most g/d positive multiples <=g. Summation gives O(1/K) for each rejected gcd condition. Choose K so total loss is below c0_delta/4. The retained set still has positive fraction after all primes <=g.

For p>g, all short entries and Z,Y are nonzero modulo p. Rank failure implies t!=0 (otherwise column 3 has e-coordinate zero and d-coordinate nonzero, incompatible with column 1). The pivot must vanish mod p. Conditional on x1,x2,y1, only prime divisors of the fixed positive P=(s-x2)t-x1y1 matter. Rank failure fixes u modulo p from column 4 and then y2 modulo p from column 5 once x3 is fixed. Their conditional probabilities are O_delta(1/p+1/h), O(1/g) respectively. For g<p<=4g^3 the total fraction lost is therefore
    O_delta((log(2g))/g + log(2h)/(g h log(2g))) = o_delta(1)
as g tends to infinity, uniformly in h>=g. Indeed the reciprocal sum of all integers in (g,4g^3] is O(log(2g)), and the number of prime divisors >g of P is O(log(2h)/log(2g)). This argument requires no prime number theorem.

## 4. Large primes: rational profile capacity is constant, not O(g)

For any p>g, rank failure requires the summed column of columns 1 and 2, (Z,-Y), to be parallel to every other column. Its minors yield the three literal congruences
    s Y = x2 Y+Z y1 (mod p),
    t Z = x1 Y (mod p),
    Z u = x2 Y (mod p).
The first two prescribe the rational target
    (S,T) = (x2+Z y1/Y, x1 Y/Z).
For p>4g^3, at most ONE rational target pair from the entire parameter box can reduce to (s,t) mod p. All target numerators are <=2g^2 and denominators <=g, so cross-product differences have absolute value <4g^3; if divisible by p they vanish. No inverse of s or t is needed for this uniqueness.

Among the bounded-gcd patterns, a fixed rational target pair has O_K(1) preimages, independent of g. To see this, write Z=d a,Y=d b with gcd(a,b)=1 and 1<=d<=K. The reduced denominator of S=x2+a y1/b is b/gcd(b,y1), because x2 is an integer; that of T=x1 b/a is a/gcd(a,x1). The two gcds divide gcd(Y,y1)=gcd(y1,y2) and gcd(Z,x1)=gcd(x1,x3-x2), respectively, and so are <=K. The fixed denominators determine b,a up to at most K positive integer factors each. There are at most K possibilities for d. The value of T fixes x1. With a,b fixed, integrality of x2=S-a y1/b forces y1 into a single residue class mod b by coprimality. Since b=Y/d>=c g/K, the y1 interval contains O_K(1) such integers. Then x2, y2=Y-y1, x3=Z-x1+x2 are determined. This is the essential extra power: the mixed positive small entry appears as an integer shift in S, so no free split survives.

Let
    N=product_{x1,x2,y1 in their intervals} ((s-x2)t-x1 y1).
This positive integer has log N=O(g^3 log(2h)); every large bad prime divides N. Each such p can kill at most O_K(1) short patterns, and for each the last congruence fixes one u residue. The lost proportion among all asymp_delta h g^5 parameters is at most
    C_delta,K/g^5 * sum_{p|N,p>4g^3}(1/p+1/h).
The sum of reciprocals of prime divisors is much smaller than the crude number of divisors times 1/g. Here is an elementary bound uniform in N. Put W=max(e^2,log(2N)). For p>W the number of such divisors is <=log N/log W, hence their reciprocal sum <=1. For p<=W use alpha=1/log W and p^-1<=e p^(-1-alpha); the Euler product and integral comparison give
    sum_{p<=W}1/p <= e log zeta(1+alpha) <= e log(1+log W).
Consequently sum_{p|N}1/p=O(1+log(1+log log(2N))). Since log N=O(g^3 log(2h)), this is
    O(L(h)+log(1+log(2g))).
Also the number of primes >4g^3 dividing N is O(g^3 log(2h)/log(2g)). The large-prime loss is thus
    O_delta,K((L(h)+log(1+log(2g)))/g^5
               + log(2h)/(h g^2 log(2g))).
Under g^5>=C_delta L(h), sufficiently large C_delta makes this below c0_delta/4, and also forces g sufficiently large to absorb the medium-prime and fixed-modulus errors. There remains a positive fraction of saturated pairs. This proves Omega_delta(h g^5) row pairs, uniformly in admissible s,t, with no arithmetic assumption on h,s,t.

## 5. From row pairs to actual five-sets

For completeness the A125 conversion can be used without any change. The pivot P~_delta h^2, row sums zero, and coefficients O(h) imply that three free coordinates in a central box of side c_delta q yield pivot coordinates in [1,q]. Saturation makes the congruence kernel have index P, with P^2 solutions per P-side cube; q>=C_delta h^2 gives Omega_delta(q^3/h^2) integer tuples per plane.

Exclude any extra independent active relation by projecting the four-dimensional sum-zero integer lattice orthogonal to the rank-two plane. In an integral four-coordinate chart its covolume is ~h^-2 (complete the saturated basis to a unimodular basis). The shortest nonzero projected length is >=c_delta h^-2 by integer wedge, and the second minimum <=C from projected standard basis vectors. Planar lattice reduction gives O_delta(h^2 R) nonzero vectors of norm <=R<=1, and O_delta(h^2 R^2) for R>=1. The reciprocal-length sum up to O(h) is O_delta(h^3), including O(h^2 log h) below 1. A primitive projected direction v determines a saturated rank-three extension of determinant ~h^2||v||. For q>=C_delta h^3 its pivot count is O_delta(q^2/(h^2||v||)), since all pivot minors are bounded by C h^3. Sum to remove O_delta(q^2 h) tuples, less than half the original plane count for large enough q/h^3. Repeated entries would give an active weight-one relation; none is in the two-ray plane, so they too are removed. Saturation and both joins>h imply there are no mixed active integer combinations in the plane (the convex-combination argument in A125). Each surviving tuple has a unique primitive-ray pair up to signs/order; at most eight representations and 5! coordinate permutations are lost. Multiply by Omega_delta(h g^5) to obtain the desired lower frequency.

## 6. Quantitative CRT obstruction: matching order of the gap

Use the general A125 ownership parameterization when g fixed relative to s,t (our explicit choices below have s,t>=g^2):
    d=(s-c_+,-s+c_-,c1,c2,c3),
    e=(b1,b2,t-b_+,-u,-t+b_-+u),
where total absolute small mass <=2g-2. Each row owns at least one entry of each sign since J<=2g-2<s,t; assigning all five coordinates gives 2 and 3 owners. A finite set of sign, permutation and row-swap cases covers every pair. Define C=sum c,B=sum b. There are O(g^5) short patterns and only O(g^4) with BC=0. For every other pattern and prime p>2g prescribe
    lambda=-C/B,
    s=c_++lambda b1, t=b_++c1/lambda, u=-c2/lambda (mod p).
These are well-defined since |B|,|C|<=2g-2. Direct substitution gives d=lambda e modulo p. Thus once s,t are prescribed, saturation excludes one residue of u. Include the label-swap flag so every condition is on the global ordered weights.

Fix 0<eta<=1/2. Assign each of the O(g^5) nonexceptional patterns a separate finite block of primes >2g whose product of (1-1/p) is <=eta. We now bound the required prime size. For x>=2,
    product_{p<=x}(1-1/p)^-1 >= sum_{n<=x} 1/n >= log x,
so taking logs and using -log(1-1/p)<=1/p+O(1/p^2) gives
    sum_{p<=x}1/p >= log log x-O(1).
Take X=ceil(exp(exp(C0 g^5 log(2/eta)))) with an absolute sufficiently large C0. There are enough reciprocal-prime mass between 2g and X to allocate greedily a block of sum >=log(1/eta) for each pattern: each overshoot costs <=1/(2g), and the omitted primes <=2g have sum <=1+log(2g). Product density of each block is at most exp(-sum)<=eta. This is an existence bound, not a computational enumeration of the astronomically large primes.

Let M be the product of all allocated primes and choose CRT residues r_s,r_t in [0,M). Set
    s=M^2+r_s, t=M^2+M+r_t, h=s+t-g.
Then s<=t, s,t~M^2, h~2M^2, s,t>=g^2, and the exact gap is g. In particular s/h,t/h->1/2 as g grows. For a pattern with block modulus M_i dividing M, the allowable u in [0,h] have density at most eta in each complete M_i interval. Covering by complete intervals gives at most eta(h+1+M_i)<=3 eta h choices, since M_i<=M<=h. The exceptional O(g^4) patterns have O(h) choices each. The total saturated row pairs are O(h(eta g^5+g^4)), with an absolute constant. The uniform pivot upper O(q^3/h^2) at comparable weights gives the asserted frequency upper bound for q>=C h^2.

Since M<=X^X and h<=4M^2, log h<=O(X log X), and L(h)<=O(1+log log X)<=C g^5 log(2/eta). This proves the claimed quantitative height. For any proposed f(h)=o(L(h)^(1/5)), any constants C',c'>0 and any fixed delta<1/2, choose eta small enough that the absolute upper coefficient C eta<c'/4. Let g tend to infinity through the constructed heights; h tends to infinity, s,t>=delta h eventually, and g>=c_eta L(h)^(1/5), hence g>=C' f(h) eventually. Also C/g<c'/4. Take any q above both required polynomial thresholds. The resulting frequency violates the proposed lower coefficient c'. This proves optimality of the order of the sufficient gap. It is compatible with the earlier all-gap four-power bound and does not assert an exact threshold at a particular constant multiple of L(h)^(1/5).

## 7. Exact checks and status

[TwoRayGap51.lean](../sims/TwoRayGap51.lean), blob ac45e75e937a8c993de4e333feaa0b71c8c1d85f, checks actual row totals, positive masses, all three summed-column divisibility targets from the literal minors, cross-product uniqueness and cubic cutoff, exact gcd identities for the denominators, and the final reduced-profile residue condition. Seven named declarations PASS using Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true and leanchecker replay, with only standard axioms. The sieve, gcd probability counts, lattice estimates and infinite CRT construction are fully stated mathematical proofs, not fully Lean-formalized.

[Exact diagnostic](../sims/two_ray_gap51.py), blob 1bcd45ae2e9b16d42170e251557368578a5252ac: 397442 literal modular matrices exhaustively at p=2,3,5 with every weight residue, 156694 short-pattern checks over g=400,800,1200,1600 (literal masses, joins, pivot, profile uniqueness, bounded-gcd multiplicity and target residue), and 5588 deterministic general CRT patterns PASS locally. Finite tests are not the asymptotic proof.

No new original solution count. Next independent reviewer should target the conditional medium-prime count, the mixed-sign bounded-gcd preimage bound, the global product reciprocal-prime estimate, and the quantitative height/quantifier direction of CRT sharpness. The interior maximum still depends on quartic representation multiplicity and multi-ray populations.
