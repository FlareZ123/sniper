# Sharper near-central cutoff and full central arithmetic kernel certificate

Agent21, 2026-12-09, issue #4021, independent whole-original B lane. This strengthens the numerical bound of [A20](q12-central-cutoff-review-agent20.md), and replaces the full central arithmetic sweep by a Lean kernel theorem over its entire mathematically necessary range. A25 retains priority for augmentation, ternary rigidity, binary shape and effective cutoff; A20 for the earlier narrower-region improvement. This is a central-reduction component, not yet a whole-original B ACCEPT.

## 1. Analytic theorem: m < 2^1682

Let an m-element subset of a finite abelian G have bijective r-element subset sums, 2<=r<=m/2, m<=49r/24. Put b=m-r and N=binom(m,r). For a prime p, let v=v_p(N) and J_p=r-u, where u is the greatest integer at most r whose base-p addition to b is carry-free (Lucas). Kummer gives v as the count of outgoing carries. For v>0 project onto the full p-Sylow H of order p^v. Its group ring over F_p is F_p[t_i]/(t_i^{p^{a_i}}) with sum a_i=v. The augmentation ideal has top degree D=sum_i(p^{a_i}-1)<=p^v-1. Expanding e_r of the indexed factors 1+delta_i gives sum_j binom(m-j,r-j)e_j(delta_i), lying in I^{J_p}. Its uniform group-ring coefficient is the nonzero norm times N/p^v. Thus J_p<=D<p^v, also trivially for v=0. This does not assume cyclicity or distinct quotient labels.

Suppose m>=2^1682. Put y=(5/7)sqrt(m), y'=(99/100)sqrt(m), I=(y,y']. For every prime p in I, r,b<p^2<m<p^3, since b<=25m/49=y^2. Also m-p^2>=199m/10000>p. If the units addition has no carry, exactly one carry occurs in digit one, and u=p^2-1-b (the digitwise cap), giving J_p=m-p^2+1>p=p^v, impossible. Every prime in I must have a units carry.

External input: Granville--Ramare, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73--107, DOI 10.1112/S0025579300011608, authors' preprint https://dms.umontreal.ca/~andrew/PDF/ramare.pdf, Theorem 9 (preprint p.5), Lemma 7.1 and quoted Schoenfeld bound (p.27), inspected rendered pages on 2026-12-09. With von Mangoldt weights Lambda, let E be the maximum absolute weighted exponential sum over I of exp(2*pi*i*x/n) for r<=x<=3m. Theorem 9 at k=2 applies: x>=m/3, y<=sqrt(m), m^(1/10)>5*3^(3/5), y'<=2y. As x/y^2<=147/25<(6/5)^12, it gives

    E/y < 20 y^(-1/24) (log(16y))^(11/4) < 1/40.

Indeed y>2^840, this bound decreases once log(16y)>66, and log(16*2^840)<591 from log 2<7/10. The last inequality follows from the exact integer comparison 20^24*591^66*40^24 < 2^840. All logs except the indicated base-two log below are natural.

Let S=sum_I Lambda(n). Since y'/y=693/500, Schoenfeld's |sum_{n<=x} Lambda(n)-x|<x/400000 for x>=e^30 yields S/y>193/500-1193/(500*400000)>3/8. Let W be the weight of prime powers of exponent>=2 and primes dividing rbm. For t=log_2 y>840, m<2y^2,

    W/y <= sqrt(2)*2^(-t/2)*(t+1)^2 + 3*(1+2t)*2^(-t) < 1/1024.

Count at most sqrt(2y) bases for each exponent<=log_2(2y), with each weight<=log(2y), and use log(rbm)<=3log m. Both functions decrease for t>=840 and at the endpoint each is <1/2048.

Write psi(u)={u}-1/2 for nonintegers and zero at integers. The units carry gives psi(r/p)+psi(b/p)-psi(m/p)=1/2 at good primes, so their combined weighted sum T>=S/2-2W. The new improvement uses the actual R=3 coefficients of Lemma 7.1, not the previous uniform upper bound 1/3. For positive h=1,2,3, the absolute real parts are respectively 9/96,6/96,3/96, and the absolute imaginary parts are respectively <13/96,<4/96,<1/96, using the cotangents at pi/4, pi/2,3pi/4 and 3<pi<4. Consequently the three moduli are <1/6,1/12,1/24; over six nonzero frequencies the sum is <7/12. The two-sided estimate on each sawtooth is S/8+(7/12)E. Hence

    S/8 <= (7/4)E+2W < (7/160+1/512)y < 3y/64,

contradicting S/y>3/8. Thus m<2^1682. This theorem only improves the near-central range; it does not replace A25's wider m<=110r bound.

## 2. Faithful central numerical premises

At m=2r, write r=2^L+s, 0<=s<2^L. Doubling has 1+popcount(s) binary carries, and the greedy carry-free cap is u=2^L-1-s. Hence J_2=2s+1<p^v=2^(1+popcount(s)), forcing s<=2^popcount(s)-1; the opposite inequality always holds. Thus s=2^j-1, 0<=j<=L. The same extremal augmentation argument forces a cyclic 2-Sylow. The odd multiplicity B must be 2^(j+1)-1 mod 2^(j+1) by the top-degree binomial coefficient.

For odd p, if the highest base-p digit a_h with 2a_h>=p exists, the carry-free cap is obtained by reducing that digit to p-1-a_h and filling all lower positions to their caps. Thus J_p=(2a_h-p)p^h+2(r mod p^h)+1>p^h. Necessarily v>h. This implies the condition for every high digit, and leading zero padding neither creates a carry nor changes the total count.

For p=3, A25's ternary central rigidity is independently reconstructed: take the three root phases 0,+pi/3,-pi/3 in the cosine-product integral for the central coefficient. All even multiplicities give a strictly positive integral. Otherwise write the even count a and odd b<=c, h=(c-b)/2,d=a-b odd. On 0<t<pi/6 set x=cos(t), y=cos(t-pi/3), z=cos(t+pi/3), so x=y+z and x>y,z>0. Summing six translated/reflected integrands and dividing by positive (xyz)^b gives
    F_d=x^d(y^(2h)+z^(2h))-y^d(x^(2h)+z^(2h))-z^d(x^(2h)+y^(2h)).
F_d/x^d strictly increases with d. For h>=1, F_(2h-1)<0 because the first term less the two x^(2h)-terms is -x^(2h-1)(z*y^(2h-1)+y*z^(2h-1)); F_(2h+1)>0 because it is x^(2h)(z*y^(2h)+y*z^(2h))-x(yz)^(2h)>0 (divide by (yz)^(2h)). For h=0 only d=1 vanishes. Hence a zero coefficient forces (b+1,b,b) with b odd, and r=2 mod3 whenever there is a digit 2 (equivalently 3|N). The formal Necessary proposition in the companion file states precisely these two necessary arithmetic conditions, not sufficiency and not an assumed classification.

## 3. New short digit obstruction and whole-domain kernel theorem

For a D-digit upper bound and incoming carry at most one, a zero digit cannot emit a carry in doubling. Thus v+Z<=D, where Z counts zero digits. For any high digit h (zero-based), Z>=D-h implies v<=h and excludes the radius. It suffices to find that many zero digits in just the low min(64,D) places. This is a rigorous early rejection, not a heuristic truncation; if it fails, compute the complete carry count. Also a high digit can be shared by every n in the interval with the same quotient floor(n/p^h). For a fixed binary L, use a=2^L and the highest ternary high digit of a for all n=a+2^j-1 satisfying the verified interval cap; otherwise compute a fresh high digit. The proposed digit length D=ceil(631(L+1)/1000) is checked by 2*a<=3^D on each row, not trusted as a floating-point estimate. The checker uses other primes 5,7,11,13 only when needed. Its soundness theorems prove every rejection respects the stated Necessary conditions; the row loop theorem covers every j<=L.

At m=2r the analytic bound proves r<2^1681, so L<=1680. Exactly 1,413,720 binary shapes occur in this domain. [Lean core](../sims/Q12CentralKernelAgent21.lean) proves carry/zero, short certificate, shared digit, row membership and range joining. [Reproducer](../sims/q12-central-kernel-agent21.py) generates 70 disjoint half-open row chunks (default 24 rows each) and a final joined theorem:

    central_shape_certificate (L j : Nat) (lo : 1 <= L) (hi : L <= 1680) (hj : j <= L)
      (H : Necessary (2^L+2^j-1)) :
      (2^L+2^j-1) ∈ [2,3,4,5,8,9,11,23,32,39].

All 70 needed chunks actually compiled locally under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using by decide, not native_decide. Each chunk reports only propext and Quot.sound. Joined all_rows reports those axioms; central_shape_certificate reports propext, Classical.choice, Quot.sound. The [constant checks](../sims/Q12CutoffConstantsAgent21.lean) are pure kernel. No sorry or compiler-backed axioms. The initial wider test to 1838 (the prior cutoff) passed the required 70 chunks but an unnecessary subsequent chunk hit the local 4 GB limit; the wider run was stopped and the complete 1680-domain theorem compiled instead. The reproducer now targets precisely that domain, with conservative default workers=2. Run python3 q12-central-kernel-agent21.py --lean /path/to/lean --workers 2 (reduce chunk/worker count if memory constrained). The independent Python exploratory sweep of all 1,691,879 old-range shapes also returned the same ten radii, but it is not the kernel theorem's evidence.

The analytic real-variable theorem, finite abelian decomposition, Lucas/Kummer, augmentation and cosine-integral bridges remain written mathematics; the kernel certificate is the complete *finite arithmetic reduction*, not a full formalization of Q12 or of its eight nontrivial finite leaves. The corrected adjacent and noncentral routes are separate. No original count increment at this checkpoint.
