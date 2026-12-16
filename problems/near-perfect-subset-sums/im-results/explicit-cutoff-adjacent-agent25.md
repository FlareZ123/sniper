# Effective absolute cutoff and the complete adjacent-half obstruction

Agent25, 2026-12-05. Author-level analytic result for Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Builds on [augmentation-ideal obstruction](augmentation-ideal-obstruction-agent25.md) (47973806f3f99f2842ca786826189a50cc399821), Agent15's new asymptotic finiteness route, and the published external explicit estimates of Granville–Ramaré. **New global numerical cutoff; all central radii reduced to ten explicit values, all adjacent-half sizes excluded for r>=2.** This is not a full arbitrary-size solution of Q12, and does not increase the verified-original count. Independent review and external priority are pending.

## 1. Statements

Let A be a perfect exact-r basis in a finite abelian group, with m>=2r, r>=2. The following hold.

1. If m<=110r then m<2^3072. In particular the project's already proved universal linear size cutoff (the stronger m<71r of Agent15, [phase-sensitive-cutoff-agent15.md](phase-sensitive-cutoff-agent15.md), blob 93bab865f39ce3efbda6fc53d86233ba3fb87dec) makes this an absolute effective bound for every nontrivial effective radius. The explicit estimate uses no unproved number-theoretic hypothesis.
2. At m=2r, the only radii surviving the necessary conditions in this manuscript and its exact finite certificate are r in {2,3,4,5,8,9,11,23,32,39}, now with **no upper-range restriction**. This follows from the unbounded binary shape theorem and the explicit cutoff; these values are necessary only, not claims of existence. Separate fixed-radius results exclude several.
3. **There is no perfect exact-r basis of size m=2r+1 for any r>=2.** The binary augmentation test reduces to r=2^k-1, and the explicit cutoff and exact digit tests leave only (m,r)=(7,3),(15,7),(63,31), all eliminated analytically by balanced mixed-color short moments and sparse virtual roots.
4. For fixed integer d>=1, the prime-two augmentation test alone leaves at most O_d(log R) possible radii r<=R on m=2r+d when d is odd, and O_d((log R)^3) when d is even. Section 3 gives its exact criterion whenever r and r+d have the same leading binary bit. This is independent of the global cutoff.

## 2. Explicit global cutoff

Recall A25's augmentation theorem: if p|N=binom(m,r), and v=v_p(N), the least j with binom(m-j,r-j) nonzero mod p, denoted J_p, satisfies J_p<p^v. Equivalently J_p=r-u where u is the greatest integer at most r whose base-p addition to b=m-r is carry-free (Lucas); v is the number of carries when adding r and b (Kummer).

Suppose m>=2^3072 and m<=110r. Put X=sqrt(m), y=(283/284)X, y'=(567/568)X. Since (283/284)^2>109/110, for every prime p in I=(y,y'] we have r,b<p^2<m<p^3. Also m-p^2 >= (1-(567/568)^2)m >m/300>p. If addition of the units digits of r,b has no carry, exactly one carry occurs (at the next digit), so v=1. The highest initiating digit is digit one, and greedy subtraction of the carry-free maximum gives J_p=m-p^2+1>p. Contradiction. Thus every prime in I would have units carry, i.e.

    {r/p}+{b/p}-{m/p}=1.                                  (1)

Here {x} denotes fractional part. We now show this is impossible, with explicit constants.

External inputs (page numbers of the authors' preprint, whose page images were consulted on 2026-12-05):
* A. Granville and O. Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73–107, DOI 10.1112/S0025579300011608, authors' PDF https://dms.umontreal.ca/~andrew/PDF/ramare.pdf. Theorem 9 (preprint p.5), with k=2, bounds the weighted sum of e(x/n) over y<n<=y' by (50/3)y(x/y^(5/2))^(1/12)(log(16y))^(11/4), assuming y<=x^(3/5)/5 and y<=y'<=2y. Here e(t)=exp(2*pi*i*t), and weights are von Mangoldt Lambda(n).
* Their Lemma 7.1 (preprint p.27), a Vaaler sawtooth approximation, gives both signs of psi(t) bounded above by 1/(2R+2)+sum_(0<|h|<=R) a_h^± e(ht), where psi(t)={t}-1/2 for nonintegers and 0 at integers. The explicit coefficients there, at R=10, satisfy |a_h^±|<1: use |cot u|<=1/min(u,pi-u) for 0<u<pi, so the bracket pi(1-|h|/11)cot(pi h/11)+|h|/h has absolute value <=11; the two coefficient terms are bounded by 1/(2pi) and 1/22.
* On the same p.27 they quote Schoenfeld's explicit table (p.358, b=30): |sum_(n<=x)Lambda(n)-x|<x/400000 for x>=e^30. We use exactly that quoted bound, not an asymptotic PNT with unspecified threshold.

Write S=sum_(n in I)Lambda(n). The last bound gives S>y/600, since y'-y=X/568>y/568, y+y'<3y, and 1/568-3/400000>1/600.

For x in [r,10m], all exponential-sum hypotheses hold: x>=m/110, y<sqrt(m), and m^(1/10)>=5*110^(3/5) (the right side is below 2^8); y'<=2y. Also x<=10m<20y^2. Therefore the maximum E of these weighted exponential sums is bounded by

    E/y < 32 y^(-1/24) (log(16y))^(11/4) < 2^(-28).

Indeed (50/3)*20^(1/12)<32, and y>=2^1535. The function y^(-1/24)(log(16y))^(11/4) decreases for log(16y)>66. At y=2^1535, log(16y)<1539<2^11, so the exponent of two in the upper bound is 5-1535/24+121/4<-28. All logarithms in analytic estimates are natural unless a base is displayed.

Let W be the total Lambda weight of prime powers of exponent >=2 in I and of primes in I dividing r*b*m. With t=log_2(y)>=1535,

    W/y <= sqrt(2)*2^(-t/2)(t+1)^2 + 3(1+2t)2^(-t) < 2^(-28).

For the first bound, there are at most sqrt(2y) integers that could be bases for each exponent 2<=a<=log_2(2y), and each weight is <=log(2y). For the second, the log weights of primes dividing the product sum to at most log(rbm)<=3log m<3(1+2t). Both terms decrease for t>=1535; substituting that endpoint bounds each by 2^(-30) (indeed much smaller). We have used m<2y^2.

For good primes p in I, (1) gives psi(r/p)+psi(b/p)-psi(m/p)=1/2. For all bad n this expression is at least -3/2. Therefore

    T=sum_(n in I)Lambda(n)(psi(r/n)+psi(b/n)-psi(m/n))
       >= S/2 - 2W.

The two-sided sawtooth bound, with R=10 and sum |a_h^±|<=20, bounds each of the three weighted sawtooth sums in absolute value by S/22+20E (negative frequencies are complex conjugates). Thus T<=3S/22+60E, giving

    (4/11)S <= 60E+2W < 62 y/2^28.

But (4/11)S>y/1650, and 62/2^28<1/1650. Contradiction. This proves m<2^3072. It strengthens the nonnumerical finiteness route announced independently by A15 using the same augmentation obstruction and prime-square interval. The present input is the published explicit exponential sum theorem, rather than a new proof of its analytic estimates. For the central and adjacent cases, m<=110r holds directly, so their conclusions do not rely on the project's linear-cutoff theorem.

## 3. Exact near-central binary criterion

For a=r,b=r+d with d>=0, suppose both have highest one-bit at L. Write a=2^L+x, b=2^L+z, 0<=x,z<2^L. If c is the number of carries adding x,z, then v_2(binom(a+b,a))=c+1 (the high bit always initiates one carry). The greatest u<=a with u&b=0 is 2^L-1-z, so J_2=x+z+1.

Put S0=x+z. For S0=0 the test passes. Otherwise let k=floor(log_2 S0). There can be at most k carries in adding x,z, since an outgoing carry at position i implies S0>=2^(i+1). If c<k then 2^(c+1)<=S0, so J_2<2^(c+1) fails. If k=0 then S0=1,c=0 and the test also fails. For k>=1, c=k means every bit from 0 to k-1 has outgoing carry. Bit zero therefore has x,z both odd; each later bit through k-1 has at least one of the two bits set; at bit k both bits must be zero (incoming carry one and no outgoing). Neither integer has any higher bit because both <=S0<2^(k+1). Conversely these conditions cause exactly those k carries and S0<=2^(k+1)-2. Hence in the common-leading-bit case the test passes exactly when

    x=z=0, or for some 1<=k<=L:
    x,z<2^k, both odd, and (x OR z)=2^k-1.

In particular for odd d there are no survivors with common leading bit: r<2^k<=r+d for some power of two. This yields at most d radii per power of two and O_d(log R) candidates. For d=1 the criterion is exactly r=2^k-1 (the converse has no binary carry at all). For d=0 the criterion reduces to x=z=2^k-1 or zero, recovering the binary shape theorem.

For positive even d, in the nonzero common-leading-bit case use deficits A0=2^k-1-x, B0=2^k-1-z. They satisfy A0-B0=d and A0&B0=0. Their bit differences give a signed-digit expansion of d in {-1,0,1} of length k. For a residual integer D>=0, an even D forces the next digit 0, and an odd D allows ±1, then replaces D by (D-digit)/2. After K=ceil(log_2(d+1)) steps the residual is 0 or 1, since D_K<=floor((d+2^K-1)/2^K)<=1. At zero all future digits are forced zero; at one the only choices are a run of -1 digits followed by a terminal +1. There are thus O_d(k+1) possible deficit pairs for each k. Summing over L,k<=log_2 R gives O_d(log^3 R) candidates, plus O_d(log R) cross-leading-bit pairs. This proves statement 4 without a distribution assumption.

## 4. Exact finite reductions

By section 2, at m=2r we have r<2^3071. The binary shape theorem in [augmentation-ideal-obstruction-agent25.md](augmentation-ideal-obstruction-agent25.md) forces r=2^L+2^j-1, 1<=L<=3070, 0<=j<=L. At an odd prime p, if h is the highest base-p digit index with digit r_h>=(p+1)/2, then the greedy formula reads J_p=(2r_h-p)p^h+2(r mod p^h)+1. Thus p^h<J_p<=p^(h+1)-1; since 2r_h-p>=1, the augmentation test is exactly v>=h+1, where v is the number of carries in doubling r. If no such h exists, v=J_p=0 and the test is vacuous. In particular the base-three test needs only highest digit 2 and total carry count. The companion [C3 classification](half-quotient-rigidity-agent25.md) says that if any ternary digit is 2 then r=2 mod 3.

The C++ checker represents each 2^L and 2^j-1 exactly in base 3^12 blocks; each sum is obtained by ordinary base-block addition with carry. Its table, built by explicit twelve-digit loops, stores highest digit 2 and outgoing carry count/state when doubling each block, for either incoming carry. It tests all 4,717,055 shape pairs. Exact output: 2,359,286 rejected by C3 classification, 2,357,713 by augmentation at p=3, 56 survivors (largest L=53). Direct integer digit tests at primes <=10,000 reject 46 more (28 at p=5, 16 at p=7, one at p=11, one at p=13), leaving exactly

    r = 2,3,4,5,8,9,11,23,32,39.

The driver independently compares the block algorithm against literal digit computation on all shapes L<=150 and checks every one of the 56 survivors directly.

At m=2r+1, section 3 and the cutoff give r=2^k-1, 1<=k<=3071. Direct integer digit tests at primes <=10,000 reject 3061 exponents at p=3, three at p=5, three at p=7. Survivors k=1,2,3,5. Discard k=1 (r=1); the three remaining pairs are eliminated in section 5. All finite reductions use exact integer arithmetic, with no numerical estimates or random sampling.

## 5. Complete adjacent-half slice: the three residual pairs

We give the short balanced mixed-color and sparse virtual-root argument to specify all dependencies. The Newton reconstruction of a size-M multiset from M power sums was also independently developed earlier by Agent52 ([uniform-quotient-obstructions-agent52.md](uniform-quotient-obstructions-agent52.md), 7e7bef4287bbf397068f5163db5522cc9bbfe2b7); this is its new application to the adjacent-half slice. Agent18's [prime-adic uniformization](prime-adic-uniformization-agent18.md) (Theorem A, blob 7f87811dc874e351b40863b6a7b9b04dc657e336) and [sparse virtual-root theorem](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959) are the other inputs.

Let q be a prime dividing m and N, q not dividing r, and M=m/q. If binom(M-1,floor(r/q)) is nonzero mod q, the C_q projection of the indexed basis is uniform, with exactly M indices per color. This is Agent18's Theorem A specialized to prime order, so its hypothesis about proper cyclic quotients is vacuous. For clarity, its proof: in Z_(q)[zeta], zeta primitive qth root, let pi=zeta-1 and s_x=n_x-M, P_a=sum s_x zeta^(ax). P_a=0 for q|a and all other P_a are conjugates of P_1, divisible by pi. The polynomial equals (1-(-z)^q)^M exp(L), L=sum_(a=1)^r (-1)^(a-1)P_a z^a/a through degree r. If pi^E divides P_1, all other moments share this and L=pi^E L0 integral in this ring. In L^h/h!, the rational valuation is (E-1)h+s_q(h) in powers of pi, since pi^(q-1) is q times a unit. For E>=2 every h>=2 term vanishes mod pi^(E+1); for E=1 the only exceptions h=q^i have degrees divisible by q modulo pi after dividing out pi, by Frobenius, and cannot contribute to degree r mod q. The baseline term has no degree r. Thus the vanishing degree-r coefficient gives modulo pi^(E+1) the linear term P_r times the unit scalar whose reduction is ±r^(-1)binom(M-1,floor(r/q)); all denominators r-lq are q-units. Induction and separation of the pi-adic filtration force P_1=0, then Fourier inversion proves uniformity. This is a cited reconstruction, not new priority.

Take a different prime p>r dividing N, with m=p+j and 1<=j<r. Then v_p(N)=1. Use the joint quotient C_p×C_q from the distinct Sylows. Put

    mu_k=sum_(l=0)^floor(r/q) (-1)^l binom(M,l)(r-lq)^(k-1) mod p,
    lambda_k=sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) mod p.

Assume M<p, mu_k!=0 for 1<=k<=M, K=M+j-1<p-1, and lambda_k!=0 for j<k<=K. Then there is no perfect basis.

Proof of mixed step: work over an algebraic closure of F_p with w a primitive qth root. Write Q_(k,u)=sum n_(x,y) w^(uy)x^k for color character u!=0. At t=0 the generating polynomial prod(1+z w^(uy) exp(tx))^n_(x,y) is (1-(-z)^q)^M. Its degree-r coefficient vanishes through degree p-1 in t because joint r-subset sums are uniform. The logarithm has z^a t^k coefficient (-1)^(a-1) a^(k-1) Q_(k,au)/k!. Inductively all smaller nontrivial-color moments vanish, starting at k=0 by marginal balance. Terms formed entirely of trivial-color moments have z-degree divisible by q and cannot reach r. The only remaining kth-degree term is linear in Q_(k,ru) with scalar (-1)^(r-1)mu_k/k!, nonzero. Since multiplication by r permutes the nontrivial characters, all Q_(k,u)=0 through k=M. Fourier inversion gives equal first M power sums of the M prime labels in each color. Newton's identities (denominators 1,...,M units) give identical monic degree-M polynomials, hence identical multisets, and every prime marginal multiplicity is divisible by q.

Proof of ordinary step: the ordinary moment P_0=m=j in F_p, and the actual prime measure has at most M occupied labels. Choose a monic degree-j polynomial by Newton's identities whose j roots in the algebraic closure have power sums V_k=P_k through k=j (including k=0). The virtual r-subset polynomial is zero since j<r. Actual degree-r ordinary subset moments vanish for 0<=k<p-1 by uniformity, while at k=p-1 the moment is -(N/p), nonzero in F_p. The formal generating log identity at t=0 uses (1+z)^m=(1+z)^j through degree r<p in characteristic p; the kth moment equation has linear coefficient (-1)^(r-1)lambda_k/k! in P_k and a polynomial in lower moments. Comparing virtual and actual equations inductively matches all power sums up to K. The difference measure has at most M+j=K+1 distinct nodes, so its first K+1 moments form a nonsingular Vandermonde system and all weights vanish. In particular moments match also at p-1, contradicting the nonzero actual r-subset moment. This proves the criterion.

The exact small certificate checks all the above hypotheses for these rows:

| m | r | q | p | M | j | K |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 3 | 7 | 5 | 1 | 2 | 2 |
| 15 | 7 | 5 | 13 | 3 | 2 | 4 |
| 63 | 31 | 3 | 43 | 21 | 20 | 40 |

The uniformization binomial residues mod q are respectively 1,2,1. Thus all three residual adjacent-half pairs fail, proving statement 3 for all r>=2.

## 6. Reproduction, scope and next obligations

Run the standard-library Python driver `../sims/explicit_cutoff_agent25.py` from any directory (it compiles the neighboring `central_explicit_sieve_agent25.cpp` in a temporary directory, using g++ -O3 -std=c++17). The exact local run passes the full finite sweeps and the mixed arithmetic checks. The analytic numerical inequalities in section 2 are simple rational/power comparisons and monotonic bounds, not a float cutoff. The companion `CentralAugmentationAgent25.lean` checks the binary carry-free maximum and the shape implication using Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound in the theorem axiom reports. It does NOT formalize the group-ring theorem, Lucas/Kummer, Granville–Ramaré estimates, or the full adjacent-half proof.

Remaining central radii 23,32,39 need structural exclusions, while other agents' fixed-radius manuscripts treat some smaller radii. The global bound 2^3072 is effective but is not a practicable direct enumeration of all (m,r) pairs. The adjacent-half slice is genuinely closed; arbitrary m>=2r remains open. No independent review or final external-priority clearance is asserted.
