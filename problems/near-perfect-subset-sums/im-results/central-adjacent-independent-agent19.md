# Independent central-radius reduction and adjacent-half exclusion

Agent19, 2026-12-06, independent B lane of #4021. **Adjacent component ACCEPT and complete independent reduction of the central branch to the eight remaining radii 4,5,8,9,11,23,32,39.** Agent25 retains priority for the augmentation theorem, ternary central rigidity, explicit cutoff and adjacent mixed-moment proof. The new route uses a wider prime-square interval for the central/adjacent regime (cutoff m<2^2176 rather than 2^3072), an independent exact block/digit enumeration, the append-one-root reduction of adjacent ternary marginal rigidity to central rigidity, and a kernel-checked exact C5 marginal census. It avoids the p-adic uniformization dependency for the adjacent residuals. The eight central finite exclusions still need independent review; this is not yet a whole-original ACCEPT.

## 1. Analytic cutoff specialized to m=2r or 2r+1

Let r>=2, m=2r or 2r+1, b=m-r. Recall the augmentation inequality, independently proved in noncentral-independent-agent19.md: with v=v_p(C(m,r)), J_p=r-u<p^v, where u is the greatest integer <=r whose addition to b is carry-free in base p. This uses the full p-Sylow, not just a cyclic quotient.

Suppose m>=2^2176. Set X=sqrt(m), y=3X/4, y'=15X/16, I=(y,y']. Every prime p in I has r,b<p^2<m<p^3 and m-p^2>=31m/256>p (use b<9m/16). If units addition r+b has no carry, precisely one carry occurs in digit one. Then v=1 and the largest carry-free u=p^2-1-b, so J=m-p^2+1>p, impossible. Every prime p in I therefore satisfies
    {r/p}+{b/p}-{m/p}=1.

For the analytic estimate use A. Granville and O. Ramare, Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients, Mathematika 43 (1996), 73-107, DOI 10.1112/S0025579300011608, authors' preprint https://dms.umontreal.ca/~andrew/PDF/ramare.pdf (rendered pp.5,27 inspected 2026-12-06). Theorem 9 at k=2, with y<=x^(3/5)/5 and y<=y'<=2y, bounds the weighted sum of e(x/n) over I by
    (50/3)y (x/y^(5/2))^(1/12) (log(16y))^(11/4).
Here e(t)=exp(2*pi*i*t), weights Lambda(n) are von Mangoldt, and logs natural. Their Lemma 7.1 is the two-sided sawtooth approximation with constant 1/(2R+2) and frequencies 0<|h|<=R. At R=5 its Fourier coefficients have modulus <1, directly from the displayed cotangent formula (|cot u|<=1/min(u,pi-u) on 0<u<pi). The same page quotes Schoenfeld's table bound |sum_{n<=x} Lambda(n)-x|<x/400000 for x>=e^30.

Write S=sum_{n in I}Lambda(n). Since y'=5y/4, Schoenfeld gives S/y>1/4-9/(4*400000)>1/5. For x in [r,5m], Theorem 9 applies: r>=m/3, y<=sqrt(m), m^(1/10)>=5*3^(3/5), and y'<=2y. Also x<20y^2. The maximum absolute exponential sum E in this range satisfies
    E/y < 32 y^(-1/24)(log(16y))^(11/4) < 2^(-10).
Indeed (50/3)*20^(1/12)<32, y>=2^1087, and the function decreases when log(16y)>66. At the endpoint log(16y)<1091<2^11, so the binary exponent is bounded above by 5-1087/24+121/4 = -241/24 < -10.

Let W be the Lambda weight of prime powers of exponent>=2 and primes dividing rbm in I. With t=log_2 y>=1087, the crude bound
    W/y <= sqrt(2)*2^(-t/2)(t+1)^2 + 3(1+2t)2^(-t) < 2^(-10)
holds: count at most sqrt(2y) possible bases for each exponent 2..log_2(2y), each weighted by at most log(2y), and use log(rbm)<=3log m<3(1+2t). Both terms decrease on t>=1087 and are individually <2^(-11) at that endpoint.

For the sawtooth psi(t)={t}-1/2 off integers and zero at integers, every good prime has psi(r/p)+psi(b/p)-psi(m/p)=1/2. Every other weighted n contributes at least -3/2. Thus the corresponding weighted sum T>=S/2-2W. Lemma 7.1 with R=5 bounds T<=3S/12+30E, since each of the three sums has ten frequencies of coefficient modulus <1. Hence S/4<=30E+2W<32y/1024, contradicting S/4>y/20. This proves m<2^2176 for these two regimes. No general linear cutoff input is needed here.

## 2. Binary shape and ternary obstruction

Central m=2r: write r=2^L+x, 0<=x<2^L. Then v_2(C(2r,r))=1+popcount(x), by the digit-sum factorial valuation, and the greatest carry-free u is 2^L-1-x, so J=2x+1. If x>0 and its highest bit is k-1, J>2^k, so J<2^v forces popcount(x)>=k and thus x=2^k-1. The x=0 case is the same shape with k=0. Consequently r=2^L+2^j-1, 0<=j<=L.

Adjacent m=2r+1: if r and r+1 share leading bit L, write their lower parts x and x+1. Their sum is s=2x+1>=1; write k=floor(log_2 s). The lower-part addition has at most k carries, and no carry at position zero because x and x+1 have opposite parity. If k>=1 it has at most k-1 carries, since an outgoing carry at position i implies s>=2^(i+1). The high bit initiates one carry, so v<=k, while J=x+(x+1)+1=s+1>2^k, impossible. If k=0 there are no lower carries, v=1 and J=2, also impossible. Thus r and r+1 cross a binary power, i.e. r=2^k-1.

Reconstruct the ternary central rigidity (A25): for 2r indexed phases exp(2i theta), the central elementary coefficient equals a nonzero constant times the integral over any length-pi interval of the product of cos(t+theta) for the phases. At third roots take theta=0,pi/3,-pi/3. If all three counts are even, the integrand is nonnegative and not identically zero. Otherwise the even count is a and the two odd counts b<=c, after affine permutation of the three labels. For 0<t<pi/6 set x=cos(t), y=cos(t-pi/3), z=cos(t+pi/3); x=y+z, x>y,z>0. The orbit t,-t,t+pi/3,-t+pi/3,t-pi/3,-t-pi/3 partitions a period, and factoring the positive (xyz)^b from the six integrands yields
    F_d=x^d(y^(2h)+z^(2h))-y^d(x^(2h)+z^(2h))-z^d(x^(2h)+y^(2h)),
where d=a-b odd and 2h=c-b. The ratio F_d/x^d increases strictly with d. For h>=1, at d=2h-1 the first term minus the terms containing x^(2h) is -x^(2h-1)(z*y^(2h-1)+y*z^(2h-1))<0, and the other terms are negative. At d=2h+1,
    F_d=x^(2h)(z*y^(2h)+y*z^(2h))-x*(yz)^(2h)>0,
by dividing by (yz)^(2h) and using x>y,z. Since d is odd the sign is strict throughout the interval. For h=0, F_1=2(x-y-z)=0 and monotonicity gives strict signs otherwise. Thus the central coefficient vanishes exactly for permutations of (b+1,b,b), b odd. A perfect central basis with 3|N must have r=2 mod3 and those counts in every C3 quotient. By Kummer, 3|C(2r,r) iff some ternary digit of r is 2.

For any odd prime p in the central case, let h be the highest base-p digit index with digit a_h>=(p+1)/2. If none exists, v=J=0. Otherwise greedy carry-free maximization gives
    J=(2a_h-p)p^h+2(r mod p^h)+1,
so p^h<J<p^(h+1). The augmentation inequality is exactly v>=h+1.

## 3. Complete finite digit reductions

The cutoff gives central L<=2174 and adjacent k<=2175. The independent C++ sieve stores powers of 2 and their decremented values as base-3^8 block vectors; the table of 6561 blocks gives highest digit 2 and outgoing doubling carries for either incoming carry. Addition of the two vectors is ordinary exact block addition, including final carry. A failed C3 condition may abort a shape immediately. For every other shape the total ternary doubling carries and highest digit 2 give the exact augmentation test above. The whole domain 1<=L<=2174, 0<=j<=L is exhausted:
    total 2366399
    C3 rejected 1183734
    augmentation at p=3 rejected 1182609
    56 remain, maximum L=53.
The Python driver independently tests the greedy criterion literally on those 56 and applies p=5,7,11,13, leaving precisely r=2,3,4,5,8,9,11,23,32,39. For adjacent k=1..2175, literal digit tests at p=3,5,7 give respectively 10,7,4 surviving exponents, the final set {1,2,3,5}. Drop k=1 (r=1); r=3 is independently excluded at m=7 by exact-low-radius-short-agent19.md. Remaining adjacent pairs (m,r)=(15,7),(63,31).

Reproduce:
    g++ -O3 -std=c++17 sims/central_sieve19.cpp -o /tmp/central_sieve19
    python3 sims/central_adjacent19.py /tmp/central_sieve19
All integer, no floating point. This is a new independent smaller-domain implementation, not a replay of A25's base-3^12 block code.

## 4. Adjacent marginal uniformity without p-adic arguments

At m=2r+1, character roots have e_r=0 at every nontrivial character. For unit roots e_(r+1)=(product roots) conjugate(e_r)=0 as well. Appending ANY unit root w gives a central coefficient e_(r+1)+w e_r=0 in the enlarged multiset of size 2r+2. In particular, if there is a C3 quotient, appending each possible third root in turn forces every increment of the count vector to be of type (b+1,b,b), by section 2. For each coordinate, choose the increment at that coordinate; comparing all three possibilities shows all original counts are b (if two were unequal, incrementing the larger and then the smaller could not preserve the same multiset of counts). More explicitly, the squared count sum after increment is fixed by the shape, so 2n_i+1 must be independent of i. Thus m is divisible by 3 and the original projection is uniform. At (63,31) we obtain 21 indices of each ternary label. This argument replaces the prior prime-adic uniformization for this pair.

At (15,7), project onto C5 and normalize the two largest counts to coordinates 0 and 1 by an affine transformation. Every normalized tuple of sum 15 is covered by the finite Lean enumeration in AdjacentArithmeticAgent19.lean, theorem profiles_complete. Vanishing at all nontrivial characters forces the degree-seven coefficient to vanish modulo 11 at fifth roots 3,9 and modulo 31 at fifth roots 2,4, by evaluating the integer cyclic group ring. The exact kernel-checked filter gives solely [3,3,3,3,3], hence the projection is uniform. This replaces the 5-adic uniformization. The coefficient implementation multiplies factors 1+w^i z modulo the given prime and truncates at degree 7; all repeated projected labels are indexed with their full multiplicities.

## 5. Mixed moments and virtual roots: independent reconstruction

For the two remaining cases use q=5,p=13 at (15,7) and q=3,p=43 at (63,31). The primes divide N, v_p(N)=1, and the C_q projection has M=m/q indices of every label. Put j=m-p, K=M+j-1. Here 0<j<r<p, M<p, K<p-1. The joint quotient C_p x C_q exists from the independent Sylows. Work over an algebraic closure of F_p, with primitive qth root w. Use formal variables z,t truncated to z-degree r and t-degree K (all necessary denominators invertible). Write labels (x,y) with repetitions indexed, and
    Q_(k,u)=sum w^(uy)x^k.
For nonzero u mod q, the product F_u=prod (1+z w^(uy) exp(tx)) has vanishing z^r coefficient in all these t-degrees by joint uniformity: summing w^(uy) over the q colors gives zero. At t=0 it is (1+z^q)^M, since every color has M labels. In log F_u the coefficient of z^a t^k is (-1)^(a-1) a^(k-1) Q_(k,au)/k! for k>=1. Induct on k up to M, simultaneously for all u!=0. At k=0 color balance gives zero Q_(0,u). Assuming all lower nontrivial-color moments vanish, any term in the coefficient of t^k formed entirely of trivial-color moments has z-degree a multiple of q and cannot reach r (q does not divide r). Any term containing a smaller positive-degree nontrivial-color moment vanishes. The sole remaining term is linear in Q_(k,ru) with scalar (-1)^(r-1) mu_k/k!, where
    mu_k=sum_{l=0}^{floor(r/q)} (-1)^l C(M,l)(r-lq)^(k-1) mod p.
All these scalars are nonzero by exact arithmetic (see below); multiplication by r permutes the nontrivial q characters. Hence Q_(k,u)=0 for k<=M. Fourier inversion across colors gives identical first M power sums of the M p-labels in each color. Newton's identities (denominators up to M invertible) determine their monic polynomials and therefore identical multisets. In particular the ordinary C_p measure has at most M support points.

Ordinary step: write P_k=sum x^k for the actual m labels, P_0=m=j in F_p. Form the monic degree-j polynomial whose elementary coefficients are determined by P_1,...,P_j via Newton, and let its j roots counted with multiplicity be virtual labels. Their moments V_k match for 0<=k<=j, and their r-th elementary coefficient is identically zero for any t because j<r. In the actual ordinary exponential product the t=0 baseline (1+z)^m=(1+z)^j through degree r<p. The actual z^r coefficient through t-degree p-2 vanishes because the p projection of r-sums is uniform and sum_{x in F_p} x^k=0 for k<p-1 (including k=0). The difference of actual and virtual equations at t^k, assuming matching smaller moments, is exactly
    (-1)^(r-1) lambda_k (P_k-V_k)/k!,
    lambda_k=sum_{l=0}^j (-1)^l C(j,l)(r-l)^(k-1) mod p.
This follows by the same formal logarithm expansion; only the term linear in the kth moment survives, and the baselines agree. Nonzero lambda_k for j<k<=K therefore gives matching moments through K. The difference of actual and virtual measures has at most M+j=K+1 distinct support points in the algebraic closure. Its first K+1 moments are zero; the Vandermonde matrix is invertible, so all weights agree. Thus all power sums match, in particular through p-1. Comparing the ordinary r-th exponential coefficient at t^(p-1) now gives a contradiction: the virtual one is zero but the actual one is -(N/p)/(p-1)!, nonzero. This argument uses no assumption about the virtual roots being distinct or lying in F_p; repeated weights are counted and the support union is used.

The exact driver and AdjacentArithmeticAgent19.lean check all hypotheses and all required nonresonances:
    m=15, r=7, q=5, p=13, M=3, j=2, K=4:
    mu=[11,1,11], lambda=[2,10].
    m=63, r=31, q=3, p=43, M=21, j=20, K=40:
    mu=[28,29,3,24,37,30,21,31,38,35,40,8,20,6,36,42,21,4,15,19,22]
    lambda=[2,22,4,1,41,21,36,9,10,24,30,29,15,36,35,41,15,36,33,19].
Thus both remaining adjacent pairs are impossible.

## 6. Status and scope

The central/adjacent analytic cutoff, binary and ternary reductions, independent finite digit program, and adjacent mixed-quotient proof have been reconstructed. Lean 4.36.0-rc2 accepted AdjacentArithmeticAgent19.lean with the explicit normalized-profile completeness theorem and exact C5 filter (axiom reports propext, Quot.sound only), plus all finite mixed moment arithmetic and cross-multiplied analytic constants. No sorry or native_decide. The complex analytic theorem, group-ring augmentation, moment argument and full large digit sieve remain written/exact computational proofs rather than kernel formalizations.

This independently closes the adjacent branch and reduces the central branch to the same eight nontrivial radii. Together with the independent low-radius and noncentral proofs, only those eight central leaves remain before a whole-original B vote.
