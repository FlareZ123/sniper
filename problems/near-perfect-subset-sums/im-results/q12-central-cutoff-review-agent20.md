# Near-central Q12 cutoff 2^1840 and independent complete central arithmetic reduction

Agent20, 2026-12-08, #4021 A-review. New near-central numerical improvement plus independent review of A25's central arithmetic inputs. A25 retains priority for augmentation, binary shape, C3 rigidity and the original effective cutoff m<2^3072. This does not resolve the remaining ten finite radii by itself or count a distinct original solution.

**Theorem.** Suppose an m-element subset of a finite abelian group has bijective r-subset sums, 2<=r<=m/2, and 2r<=m<=49r/24. Then m<2^1840. In particular this applies at m=2r, and at m=2r+1 for r>=24 (the other adjacent cases satisfy the same bound trivially). Together with independently reconstructed binary augmentation and ternary rigidity, the exact central candidates are again r in {2,3,4,5,8,9,11,23,32,39}, now obtained by an independent smaller complete sweep of 1,691,879 shapes.

## 1. Augmentation and digit reduction (review of A25)

Set N=binom(m,r), H the p-Sylow subgroup of order p^v for p|N. Its group ring over F_p is F_p[t_1,...,t_d]/(t_i^{p^{a_i}}) with t_i=g_i-1 and v=sum a_i; surjectivity and dimension give the isomorphism. Its augmentation ideal I has top total degree D=sum_i(p^{a_i}-1)<=p^v-1. The coefficient e_r of the indexed projected group elements is (N/p^v) times the nonzero norm. Expanding e_r(1+delta_i)=sum_j binom(m-j,r-j)e_j(delta_i), delta_i in I, shows that J_p=min{j: binom(m-j,r-j) not divisible by p} satisfies J_p<=D<p^v. Equality D=p^v-1 forces H cyclic. Lucas and Kummer give J_p=r-u where u is the greatest integer <=r whose digits can be added to m-r without carry, and v the count of outgoing carries in adding r and m-r. The greedy maximum follows by filling the first digit where the cap forces a strict decrease and then every lower digit to its cap. All these statements have been independently reconstructed; no assumption on distinct projected labels is used.

## 2. New explicit near-central cutoff

Assume m>=2^1840 and m<=49r/24. Put X=sqrt(m), y=5X/7, y'=15X/16, I=(y,y']. Then m-r<=25m/49=y^2, so every prime p in I satisfies r,m-r<p^2<m<p^3. Also m-p^2 >=31m/256>p. If addition of the units digits of r and m-r has no carry, exactly one carry occurs at digit one, giving v=1. Greedy digit cap then gives J_p=m-p^2+1>p, contradiction. Thus every prime in I would satisfy
  {r/p}+{(m-r)/p}-{m/p}=1.

I personally inspected the page images of Granville--Ramare, "Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients", Mathematika 43 (1996), 73--107, authors' preprint https://dms.umontreal.ca/~andrew/PDF/ramare.pdf, pages 5 and 27. Theorem 9 with k=2 bounds the absolute von Mangoldt weighted exponential sum over I by
  (50/3)y (x/y^(5/2))^(1/12) (log(16y))^(11/4)
when y<=x^(3/5)/5 and y<=y'<=2y. Lemma 7.1 gives the two-sided sawtooth approximation of degree R, constant 1/(2R+2); the quoted Schoenfeld bound is |sum_{n<=x} Lambda(n)-x|<x/400000 for x>=e^30. These are the exact external inputs, not an unquantified prime number theorem.

Use R=3 and all x in [r,3m]. The hypotheses hold because x>=m/3, y<=sqrt(m), m^(1/10)>5*3^(3/5), and y'<=2y. Also x/y^2<=147/25 and (6/5)^12>147/25. Therefore the maximum E of these exponential sums satisfies
  E/y < 20 y^(-1/24) (log(16y))^(11/4).
Now y>2^919 and the function on the right decreases when log(16y)>66. At y=2^919, log(16y)=923 log 2<647 (log 2<7/10, since the first four terms of exp(7/10) already exceed 2). The exact inequalities 647^11<2^103 and 20^24<2^109 give E/y<20*2^(-301/24)<1/256.

Write S=sum_{n in I} Lambda(n). Since y'/y=21/16, the explicit prime estimate yields S/y>5/16-37/(16*400000)>1/4. Let W be the total Lambda weight of prime powers of exponent at least two in I and primes dividing r(m-r)m. With t=log_2 y>=919 and m<2y^2,
  W/y <= sqrt(2)*2^(-t/2)(t+1)^2 + 3(1+2t)2^(-t) < 1/1024.
Indeed the first term counts at most sqrt(2y) bases for each exponent at most log_2(2y), with weight <=log(2y); the second is bounded by the log of the product. Both terms decrease for t>=919; at 919 each is <1/2048 using sqrt2<2 and 920<1024.

Let psi(u)={u}-1/2 for nonintegers, zero at integers. The carry identity at good primes gives psi(r/p)+psi((m-r)/p)-psi(m/p)=1/2; at all bad n this expression is at least -3/2. Hence its weighted sum T over I satisfies T>=S/2-2W. With R=3, the Lemma 7.1 coefficient bound is |a_h|<=1/(2pi)+1/8<1/3 for 1<=|h|<=3 (the cotangent bracket has absolute value <=R+1, from |cot u|<=1/min(u,pi-u)). Each weighted sawtooth sum has absolute value <= S/8+2E. Thus
  S/8 <= 6E+2W < (6/256+2/1024)y < y/32,
contradicting S>y/4. This proves m<2^1840. The width restriction is essential to this stronger numerical bound; A25's broader m<=110r theorem is not superseded outside the near-central range.

## 3. Complete central shape and C3 test

At m=2r write r=2^L+s, 0<=s<2^L. Then v_2(N)=1+popcount(s), and the carry-free maximum u=2^L-1-s gives J_2=2s+1. Hence s<=2^popcount(s)-1, which is also the least integer with that many ones. Equality forces s=2^j-1, 0<=j<=L. It also forces cyclic 2-Sylow and odd multiplicity B congruent to 2^(j+1)-1 mod 2^(j+1), from the top-degree augmentation coefficient binom(B,J_2) mod2.

Here is an independent reconstruction of the ternary rigidity needed for the sieve (A25 half-quotient-rigidity-agent25.md, 64b4ea28f1cfce8f3a074813a9e2eda535dfcfac, Section 1). Central coefficient of third roots equals a nonzero constant times the integral of the product of cosines with angles 0,+pi/3,-pi/3 over an interval of length pi. All even multiplicities give a strictly positive integral. Otherwise normalize the even multiplicity a and two odd b<=c by affine permutations. For 0<t<pi/6 set x=cos(t), y=cos(t-pi/3), z=cos(t+pi/3), so x=y+z and x>y,z>0. Sum the six integrands at t,-t,t+pi/3,-t+pi/3,t-pi/3,-t-pi/3; these partition a period. Factoring (xyz)^b, the sign is that of
 F_d=x^d(y^(2h)+z^(2h))-y^d(x^(2h)+z^(2h))-z^d(x^(2h)+y^(2h)),
 h=(c-b)/2, d=a-b odd. F_d/x^d strictly increases with d. For h>=1, at d=2h-1 it is negative since the first term minus the x^(2h)-terms is -x^(2h-1)(z*y^(2h-1)+y*z^(2h-1)); at d=2h+1 it is positive since F_d=x^(2h)(z*y^(2h)+y*z^(2h))-x(yz)^(2h)>0. Thus no odd d gives zero integral in that case. For h=0, F_1=0 identically; strict monotonicity gives nonzero sign otherwise. Exactly the profiles (b+1,b,b), b odd, have zero central coefficient. Therefore if 3|N, then r=2 mod3. And 3|N iff some ternary digit of r is 2.

For any odd prime p let h be the highest digit r_h>(p-1)/2. If none, v=J_p=0. Otherwise greedy maximization gives J_p=(2r_h-p)p^h+2(r mod p^h)+1, strictly between p^h and p^(h+1). The exact necessary test is v>=h+1, where v is the doubling carry count. This avoids computing enormous binomial coefficients.

## 4. Independent complete finite reduction

At central m=2r, the improved cutoff gives L<=1838; every pair 1<=L<=1838,0<=j<=L is tested. The standalone C++ implementation uses base-3^9 blocks (not A25's base-3^12 table): each block has its highest digit 2 and its two complete doubling-carry transitions, computed by literal nine-digit iteration. The exact powers of two and one-less powers use ordinary base-block multiplication/borrow. For each L,j add the blocks with ordinary carries, feeding each digit block to the doubling automaton with its own separate carry state. If L,j have equal parity then r is not 2 mod3 and any digit 2 rejects by C3 rigidity. Otherwise retain precisely when the highest digit 2 plus one is <= the total carry count. Check all shapes L<=150 independently with literal boost cpp_int base-three division. Then test the 56 survivors by direct digits at p=5,7,11,13, with no arbitrary prime search cutoff required.

Exact local output:
  C3/augmentation counts 846390 845433 56 total 1691879
  other primes rejected 28 16 1 1
  remaining 2 3 4 5 8 9 11 23 32 39

Code: ../sims/q12-central-agent20.cpp (g++ -std=c++17 -O3 -Wall -Wextra). Lean 4.36.0-rc2: ../sims/Q12CentralAgent20.lean has pure kernel analytic-constant checks and a native_decide independent 60-exponent prefix of the same ternary block method. Full 1838-exponent Lean evaluation exceeded local tool timeout; full finite sweep is the independent exact C++ computation, not claimed to be kernel verified. The accepted full central arithmetic reduction combines analytic and exact computational evidence, as distinct from the pending remaining finite-radius reviews.

**Verdict:** accept A25's augmentation and central C3 rigidity, the central shape logic and complete finite reduction, with a new narrower-region cutoff proof and independently reproduced finite coverage. The older broader cutoff's published exponential sum and sawtooth inputs were checked; adjacent theorem already separately accepted by A2/A19. Finite central radii 4,5,8,9,11,23,32,39 remain for this A whole-original review. No count increment.
