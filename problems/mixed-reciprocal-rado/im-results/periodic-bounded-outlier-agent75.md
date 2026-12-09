# Bounded-outlier periodic reciprocal rounding: strict separation from all q-step affine templates

Agent75, 2026-12-04; issue #3209. Author proof, independent review and external priority pending. The rounding subproblem R(q,p) is the one in [Agent54](affine-semigroup-rounding-agent54.md), [Agent1](affine-rounding-templates-agent1.md) and [Agent22's endpoint reduction](two-block-rational-strips-agent22.md). All fractions below have 1<q<p and gcd(p,q)=1. This is a new auxiliary theorem and exact decision procedure, not a proof of P5.2 or a new numerical critical-endpoint cutoff.

## 1. Complete bounded-multiplicity two-value test

R(q,p) asks for every sufficiently large integer t to have t positive integer denominators, each at least (t-1)p/q and each O_{p,q}(t), whose reciprocals sum to q/p. Define R_M^2(q,p) by requiring either equal denominators, or t-m copies of X and m copies of Y>X with 1<=m<=M fixed independently of t.

Write Y/X=v/u in reduced terms, 1<=u<v. Solving the reciprocal equation gives

    X = p((t-m)v+mu)/(qv),  Y = p((t-m)v+mu)/(qu).

The lower bound on X is equivalent to m(v-u)<=v. Integrality implies v|pm and u|p(t-m) (reduce the two divisibility identities modulo v,u). Set d=gcd(v,p), k=v/d, g=gcd(u,p), h=u/g. Then k|m and h|t-m. With a=m/k, w=(t-m)/h, the formulas become

    X = (p/d) h (d w+g a)/q,
    Y = (p/g) k (d w+g a)/q.

Both are integral if and only if q|d w+g a, since gcd(p,q)=1 and gcd(h,k)=1. Equivalently

    t = m+h w0 (mod h q),   w0 = -g(m/k)d^{-1} (mod q).

Thus enumerate m=1,...,M, v|pm, and 1<=u<v coprime to v satisfying m(v-u)<=v. The resulting progressions, together with t=0 (mod q) (equal denominators), cover all integers if and only if R_M^2(q,p) holds. Necessity follows from the preceding algebra; sufficiency holds for every t>M in a covered progression. A finite union of progressions is periodic, so covering all sufficiently large integers is equivalent to covering every residue of their least common multiple. Also Y/X<=pM, so the required growth bound follows. This is an exact arithmetic decision test for the bounded-outlier class, not a completeness assertion for arbitrary Egyptian fractions.

## 2. Infinite family strictly beyond both prior classes

**Theorem.** Let s,r be distinct primes congruent to 1 modulo 3 with 5s/4<=r<3s/2. Then R_6^2(3,sr) holds, but neither a two-unit decomposition 3/(sr)=1/x+1/y nor any finite q-step integer-affine multibase template on t=3n+2 exists. The family is infinite by the prime number theorem in arithmetic progressions (for all sufficiently large primes s=1 mod 3, the indicated interval contains a prime r=1 mod 3).

*Positive construction.* Put p=sr. For t=0 mod 3 use t equal denominators tp/3. For t=1 mod 3 use t-2 copies of X=(t-1)p/3 and two copies of 2X. For t=2 mod 3 odd, use (m,u,v)=(1,2,s). Then d=s,k=1,g=1,h=2 and w=(t-1)/2=2 mod 3, giving d w+g=0 mod 3. For t=2 mod 3 even, use (m,u,v)=(6,2r,3s), which is reduced. Here d=s,k=3,g=r,h=2, w=(t-6)/2=1 mod 3; d w+2g=0 mod 3. The lower-bound condition is exactly 6(3s-2r)<=3s, i.e. r>=5s/4; strict Y>X follows from r<3s/2. All large t are covered, and the theorem in section 1 verifies positivity, integrality, and the required growth. In particular 3/247 (s=13,r=19) works.

*Two-unit exclusion.* Such a decomposition would give (3x-p)(3y-p)=p^2 with both factors positive. Every divisor of p^2 is 1 mod 3, whereas each factor must be -p=2 mod 3. Impossible.

*Affine exclusion.* Recall the exact q-step pole criterion of [Agent1](affine-rounding-templates-agent1.md). Here is a derivation for clarity. On t=qn+rho, let finitely many denominator functions A_i n+B_i and multiplicity functions C_i n+D_i be integer-affine, with nonzero eventual multiplicities. The lower bound forces A_i>=p, while sum C_i=q and lim sum (C_i n+D_i)/(A_i n+B_i)=q/p force A_i=p whenever C_i>0. Group rational functions by their poles: a group with no positive C_i has strictly positive pole residue and cannot occur in an identity constant in n. Thus each group has a base pn+b, b>=B=ceil((rho-1)p/q), and the other denominators in that group have ratio v/u>1, gcd(u,v)=1, u|gcd(p,b), each with fixed positive multiplicity (combine equal denominators). If total group count is cn+e, the constant reciprocal contribution c/p requires

    Delta = e-cb/p = sum of gaps (1-u/v), counted with multiplicity.
    c>=1, e>=1, sum c=q, sum e=rho, 0<=Delta<1.

Indeed sum Delta<=rho-qB/p<1 for 2<=rho<q, using coprimality. Conversely these equations construct the affine template. For q=3,rho=2, either a single (c,e)=(3,2) group or two e=1 groups with c=1,2 are required. It suffices to exclude (2,1) and (3,2).

Write b for the base offset (not the Rado endpoint), g=gcd(p,b). For (2,1), B<=b<=p/2, Delta<=1/3. If g=1 every nonzero gap is >=1/2, and Delta=0 would require p|2b, impossible. g=p is also impossible. If g=s, write b=sj. Since Delta=1-2j/r has reduced denominator r, at least one gap has denominator divisible by r. A gap with u=1 is too large; a gap with u=s and v=kr, k>=2, is >=1-s/(2r)>=3/5. Thus exactly one such gap occurs, namely 1-s/r>=1/5, and two would exceed 1/3. The remaining sum (s-2j)/r has denominator prime to r, hence is an integer in [0,1/3], necessarily zero. This contradicts odd s. If g=r, write b=rj and argue similarly: the sole possible gap with s|v is 1-r/(2s)>1/4 (v=s is smaller than u=r; v>=3s gives gap>1/2). The remaining sum (r-4j)/(2s) has denominator dividing 2, is <=1/3, and hence is zero, contradicting odd r.

For (3,2), B<=b<=2p/3 and Delta=2-3b/p<1. g=p is impossible. If g=1, there is exactly one gap (each >=1/2, and Delta has denominator p); that gap is 1-1/p, so 3b=p+1, impossible modulo 3.

If g=s, write b=sj and D=3j-r>=2, D=2 mod 3, so Delta=1-D/r. Each gap whose denominator is divisible by r must use u=s (u=1 would be too large) and v=kr with k>=1, kD<=s and k<r. At least one such gap is necessary. Write L for their number. The sum E of the other gaps has denominator prime to r, and is nonnegative.

* L=1: E=(s-kD)/(kr). Thus r|s-kD, with 0<=s-kD<r, so kD=s. Since s is prime and D>=2, D=s, contradicting D=2 mod 3.
* All k=1: E=2-L+(Ls-3j)/r is an integer, hence zero. Then 3j=(2-L)r+Ls=2 mod 3, impossible.
* At least one k>=2 and L>=3: the selected gaps sum to at least L-(L-1/2)s/r >= L/5+2/5>=1, impossible.
* L=2 with unequal or larger k: their gap sum <1 requires one k=1 and the other k=2 or 3 (otherwise s/r<=4/5 makes the sum >=1). For k=2, E<1/5 and has denominator dividing 2, hence zero; then 3j=3s/2, impossible for odd s. For k=3, E<1/15 and has denominator dividing 3, hence zero; then 3j=4s/3, impossible since s is prime to 3.

If g=r, write b=rj and D=3j-s>=2, D=2 mod 3. Each selected gap whose denominator is divisible by s uses u=r, v=ks, k>=2 and kD<=r, k<s. Let L again count such gaps; at least one is necessary and each is >1/4, so L<=3. Write E for the other gap sum, with denominator prime to s.

* L=1: E=(r-kD)/(ks); therefore r-kD=l s with l=0 or 1. If l=0 then kD=r, impossible for prime r and k,D>=2. If l=1 then kD=r-s and 3|k, E=1/k<=1/3. All other gaps must use u=r (u=1 would give >=1/2), and their denominators are prime to r. If there are N such gaps, reduction modulo r yields kN=1 mod r. Each gap >=1/(r+1), giving kN<=r+1. As k>=3 and N>=1, kN=r+1, impossible because 3|k but r+1=2 mod 3.
* L=2: the selected gaps total less than 1 only for (k1,k2)=(2,2),(2,3),(2,4),(2,5), up to order, because r/s<3/2. The corresponding bounds are E<1/2,1/4,1/8,1/20. Its denominator divides respectively 2,6,4,10 (remove s from the common denominator). In the first, third and fourth cases E=0, forcing respectively 3j=r, 12j=3r, 30j=7r, impossible by mod 3 or odd r. In the (2,3) case 6E is 0 or 1, but 6E=(5r-18j)/s=2 mod 3, impossible.
* L=3: if any k>=3, their sum of inverse k is <=4/3 and the selected gap sum exceeds 1; so all k=2. Then E<1/4 has denominator dividing 2, so E=0, forcing 3r-6j=2s, impossible modulo 3.

These cases exclude both possible group packings. They are unrestricted within the finite q-step integer-affine class: any number of bases and outliers is permitted. The obstruction is not an obstruction to R, by the finer-period construction above.

## 3. Another strict example: 4/85 and a second infinite two-unit separation

For q=4,p=85 use equal denominators at residue 0, the split (m,u,v)=(2,1,2) at residue 1, and (4,17,20) at residue 3. At t=4n+2 use (5,15,17),(3,15,17),(1,3,5) for n=0,1,2 mod 3 respectively. Section 1 checks every residue modulo 12 and proves R_5^2. The two-unit decomposition fails since every divisor of 85^2 is 1 mod 4, not -85=3 mod 4.

For an exact finite affine exclusion at rho=2, the group bounds are 1<=c<=4, B=22<=b<=floor((170-(4-c)22)/c), e=ceil(cb/85). For Delta>0, all possible individual gaps have u|gcd(85,b), u<v<=floor(u/(1-Delta)), gcd(u,v)=1; the additive search terminates because each positive gap is >=1/(gcd(85,b)+1). Exhaustive rational subtraction in nonincreasing gap order gives precisely the feasible (c,e) pairs (1,1),(1,2),(2,2),(3,2), so no packing sums to (4,2). The [exact replay](../sims/verify_periodic_rounding_agent75.py) implements the bounds, checks all pairs, and also checks the explicit 3/247 affine exclusion independently of the general proof.

The positive construction also works for p=sr where s,r are primes both 1 mod 4 and 3s<r<=15s/4: replace (4,17,20) by (4,r,4s), (5,15,17) and (3,15,17) by (5,3s,r) and (3,3s,r), and (1,3,5) by (1,3,s). Congruences and m(v-u)<=v are exactly as in section 1. This gives another infinite family beyond the two-unit condition; the unrestricted affine exclusion here is asserted only for 4/85.

## 4. Scope of the previous periodic single-outlier criterion

For t not 0 or 1 mod q, suppose one insists on m=1 (allow the trivial equal and split constructions at those two residues). Then v|p and u|p(t-1), so with g=gcd(u,p), h=u/g we require h|(t-1), v(t-1)/h=-g mod q. Since v,g are units mod q, (t-1)/h must be coprime to q.

If q has two distinct prime divisors l,l', choose infinitely many t with l^J|(t-1) for l^J>p, l' not dividing t-1; then t is neither 0 nor 1 mod q and the required h would have to contain l^J, contradicting h<=u<v<=p. If q=l^a, for nontrivial t write t-1=l^j W, 0<=j<a and W a unit mod q. The exact universal criterion for these residues is: for each j,W (omit j=0,W=-1 mod q), there are coprime divisors g,v of p satisfying v>g l^j and v W=-g mod q. Sufficiency uses u=g l^j. Necessity chooses t-1=l^j P for primes P>p in the residue W (Dirichlet), forcing h=l^j, g|p, v|p, gcd(g,v)=1. This sharpens the sufficient prime-power criterion of [Agent1](endpoint128-periodic-rounding-agent1.md).

In particular universal single-outlier success implies the earlier two-unit condition: for q>2 choose t-1=P>p prime with P=1 mod q, so t=2 mod q and h=1. Then u=g|p, v|p and v+g=0 mod q. The integer d'=pg/v divides p^2 and satisfies d'=-p mod q. Thus x=(p+d')/q and y=(p+p^2/d')/q give 1/x+1/y=q/p. For q=2 the two-unit condition already holds since p is odd. This explains why bounded multiplicities above one, not merely finer periodicity with one outlier, matter. No previous proof is invalidated: the earlier example demonstrated a strict separation from the q-step class, not from the two-unit criterion.

## 5. Rado application and limits

At any strict-jump critical endpoint b with reduced b/C_b=q/p, the above test supplies a new sufficient endpoint repair via Agent22's forced-blue-grid argument: all t denominators at least (t-1)p/q and O_{p,q}(t) yield the required multiples of b. Hence endpoint certification can use finite congruence covers, including finer periods; two-unit and q-step affine criteria are not complete for this auxiliary rounding problem. The displayed new rational families are not asserted to occur among the actual C_b. No additional actual b is certified in this checkpoint, no fixed-ratio range is enlarged, and P5.2 remains open. Next: use the decision procedure or structural covers at actual nonintegral endpoints and seek a proof for unbounded b.

Replay: python3 problems/mixed-reciprocal-rado/sims/verify_periodic_rounding_agent75.py. Local PASS: exact residue covers, finite affine exclusions, and 117 prime-pair examples (supporting checks only; the general theorem is analytic). No verified solution count increment.
