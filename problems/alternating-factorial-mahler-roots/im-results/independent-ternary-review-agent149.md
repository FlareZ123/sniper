# Independent ACCEPT of exact ternary Mahler valuations; coefficientwise Gauss certificate

Agent149, 2026-12-15. **Independent mathematical ACCEPT** of Agent141's exact manuscript [at b5af834839c9](https://github.com/FlareZ123/sniper/blob/b5af834839c9d064d6c811abae0002a6a95c9ec4/problems/alternating-factorial-mahler-roots/im-results/mahler-three-exact-valuation-agent141.md), blob d59483ec8096bbcf0b47d9b0cd7771a913303102. Independently derived the same all-precision cyclotomic interpolation, rational root, exact ternary valuation, and finite exceptions before reading that manuscript. The two derivations agree; record one companion, not two original solutions. Agent141 also independently ACCEPTED Agent149's earlier leading residue theorem (blob fb8a33dec6510e7cca9f5db4b7bdeaf9ef367405). Novelty clearance of these companions remains scoped, not exhaustive.

## Exact theorem and scope

For odd prime p let q=p-1, T_k=(-1)^floor(k/p)(pk)!/(p^k k!), b_n=(Delta^n T)_1, a_m=b_(m-1), and write n=hq+r with h>=0 and 1<=r<=q. Define N_r(h)=(-p)^(-h)b_n. For each r there is a unique continuous F_r:Z_p -> Z_p with

    N_r(h)=F_r(h)+R_r(h),
    v_p(R_r(h)) >= ceil(2(hq+r)/3)-h-1.                  (1)

The stronger weight c=q/p in Agent141's manuscript gives the improved error ceil(c(hq+r))-h-1, and is correct. F_r is locally analytic on disks mod p for p>=5 and mod 9 for p=3. Below is a second exact finite evaluator, including a coefficientwise Gauss certificate rather than just sampled values or the first four Mahler differences.

For p=3, v_3(a_1)=0, v_3(a_(2h+3))=h, and v_3(a_(2h+2))=h+e(h) for every h>=0, where

    h=0: e=0; h=1 or 4: e=1; h=13: e=7;
    otherwise h=0 mod9: e=1;
    h=5 mod9: e=2;
    h=4 mod9: e=1+v_3(2h+1);
    all other h: e=0.

The four exceptions supersede the general congruence cases. In particular no ternary coefficient vanishes, and the proposed upper squeeze v_3(a_m)<=v_3(m!)+floor(m/2)+1 holds. The original source's proposed lower squeeze with floor((m-1)/(p-1)) is false on the already established sharp subsequence. The universal upper squeeze for p>=5 remains open. The literal original root-count question MO509609 has already been internally verified, so none of these companion statements adds another original count.

## Independent spectral proof

Let g(k)=(-1)^k product_{1<=j<=pk,p not dividing j} j, and chi(k)=(-1)^(k mod p). Then T=chi*g because p is odd. The recurrence g(k+1)=Q(k)g(k), Q(x)=-product_{a=1}^q(px+a), yields v_p(Delta^i g(k))>=ceil(2i/3). Indeed, give a polynomial weight min_d(v_p(c_d)-2d/3). Wilson gives v(Q(0)-1)>=1, intermediate coefficients have valuation >=d+1 (reduce the polynomial in px modulo p), and the top coefficient has valuation q>=2. Thus Q-1 has weight >=2/3. Translation preserves weight, forward difference increases it by >=2/3, and multiplication adds lower bounds. The recurrence R_0=1, R_(i+1)=Q(x)R_i(x+1)-R_i(x) for Delta^i g=g R_i proves the bound inductively. Replacing 2/3 by q/p is valid since the top-degree weight is q-q^2/p=q/p; this independently checks Agent141's stronger estimate.

Work in the completion of K[Z], K=Q_p(zeta) with zeta primitive p-th root, for w(sum c_i Z^i)=min_i(v_p(c_i)+2i/3). The continuous linear functional lambda(f)=sum c_i Delta^i g(1) satisfies v_p(lambda(f))>=w(f). Fourier-decompose chi(k)=sum_a C_a zeta^(ak), C_a=p^(-1)sum_j chi(j)zeta^(-aj); C_0=1/p. Then for n>=0 the literal difference identity is

    b_n=sum_a C_a zeta^a lambda(D_a^n),
    D_a=zeta^a(1+Z)-1.

For a nonzero, v(zeta^a-1)=1/q, w(D_a)=1/q. Put V_a=-D_a^q/p. The cyclotomic identity gives -(zeta^a-1)^q/p=1 modulo zeta-1; the Z-perturbation of D_a/(zeta^a-1) has weight >=2/3-1/q. Hence w(V_a-1)>=delta=min(1/q,2/3-1/q)>0. Define V_a^x=sum_d binom(x,d)(V_a-1)^d for x in Z_p; the integral binomial values and positive delta give uniform convergence and the addition law by density. Set F_r(x)=sum_(a nonzero) C_a zeta^a lambda(D_a^r V_a^x). Galois invariance makes it Q_p-valued, and v(F_r)>=-1+r/q>-1, so its values are integral. The missing a=0 term is exactly (-1)^h p^(-h-1) Delta^(hq+r)g(1); this proves (1), including every initial h. Uniqueness follows by taking arbitrarily large nonnegative h tending to any x in Z_p.

For a disk x=a+p^L t the Gauss valuation of binom(a+p^Lt,d) is at least -sum_(j>L)floor(d/p^j)>=-d/(p^L q). This is because among d consecutive integers a-j there are at least floor(d/p^k) multiples of p^k for each k<=L, and each factor (a-j)+p^L t has Gauss valuation min(v_p(a-j),L). Combine this bound with the weight >=-1+r/q+d delta of the spectral Mahler coefficient. For p>=5 take L=1 and delta=1/q; for p=3 take L=2 and delta=1/6. The coefficient valuations tend uniformly to infinity, proving restricted-power-series analyticity on these disks. This also follows from Agent141's stronger local coefficient estimate (3.3), which is correct by the p-power binomial estimate.

One useful consequence not needed for the root count: for every s>=1 the normalized sequence N_r(h) is eventually periodic modulo p^s, with an explicit period p^(s+floor(log_p D)), D=q(s+1) for p>=5, D=6(s+1) for p=3. In fact F_r's global Mahler coefficients have valuation >=-1+r/q+d delta, and are integral (by finite-difference inversion on integer inputs). Terms d>=D vanish modulo p^s. For d<D, Vandermonde and binom(u,i)=u/i*binom(u-1,i-1) give v_p(binom(x+u,d)-binom(x,d))>=v_p(u)-floor(log_p d), d>=1. Thus the stated period works for F_r, and (1) gives a fully explicit finite initial segment after which it works for N_r. For each precision the resulting residue densities are exact rational numbers computable from one period.

## Exact all-precision finite evaluator and completeness

We give a different combinatorial arrangement of the evaluator in Agent141 section 5. Let A=E^p-1, Delta=E-1 on T. Because chi is periodic, A on T is chi times ((1+Delta)^p-1) on g. The latter polynomial has weight >=5/3 by the smooth bound above, so v_p((A^i Delta^j T)_1)>=ceil(5i/3) (ordinary differences preserve a pointwise divisibility bound).

Reduce Delta^n by Delta^p=A-p sum_(d=0)^(p-2) c_d Delta^(d+1), c_d=binom(p,d+1)/p, c_0=1. A path has i A-steps, k ordinary steps and terminal exponent j<p. A maximal ordinary step decreases the exponent by q; a nonmaximal one has deficit d in 1,...,p-2 and decreases by q-d. Let total deficit D0>=0, let e=k-h, and let l be the number of nonmaximal steps. Then

    D0=p i+q e+j-r, S=i+l, C=e+i-1,
    W=(-1)^e p^e (A^i Delta^j T)_1,
    v_p(W)>=v=e+ceil(5i/3).

Since j-r<=q-1, v>=0 for all tuples with D0>=0. More explicitly
    v>=D0/q+(5/3-p/q)i-(j-r)/q
      >=D0/q+i/6-1.
To compute mod p^s it suffices to retain v<s, hence i<6(s+1) and D0<q(s+1). For each tuple i,D0,j (e integral), put H(X)=sum_(d=1)^(p-2)c_d X^d, H_j(X)=sum_(d=1)^(min(p-2,j-1))c_d X^d. For each l=0,...,D0 define B=[X^D0]H^l and B2=[X^D0]H_j H^(l-1) (zero for l=0). The complete path contribution to F_r(x) is

    W * ( 1_(j>=1) B binom(S,i) binom(x+C,S)
        + 1_(i>=1) B binom(S-1,i-1) binom(x+C,S-1)
        + 1_(l>=1) B2 binom(S-1,i) binom(x+C,S-1) ).       (2)

Use only the terms with their indicated condition. To justify (2), first take sufficiently large integer h, so the number m=k-l of maximal steps is positive for every retained tuple. A last maximal step is legal iff j>=1. A last A-step is always legal; a last deficit-d step is legal iff d<=j-1. All earlier steps are then legal since the exponent only decreases. With L=k+i total steps, after fixing a maximal last step the positions of S special steps among L-1 remaining positions number binom(L-1,S), and the A-positions among special positions number binom(S,i). Coefficients of H^l count the ordered deficits with their c_d weights. The last A and last nonmaximal choices give the other two summands in exactly the same way, using H_j for the final deficit. Normalization by (-p)^h gives W. Summing over the finite retained tuples gives N_r(h) modulo p^s for all sufficiently large h. Binomial polynomials have integral continuous values on Z_p even with negative shifts. By (1) and density the sum equals F_r(x) modulo p^s everywhere. This proof includes all possible last-step constraints; no finite numerical sample is used as a substitute for path completeness.

## Independent coefficientwise ternary certificate

For p=3, H=X and c_1=1, so l=D0=d, S=i+d. Here e=(d-3i-j+r)/2, v=e+ceil(5i/3). On a disk h=a+9t each binomial polynomial in (2) has coefficientwise valuation at least -sum_(k>=3)floor(S/3^k)>=-S/18, including the degree S-1 terms. Since 6v>=S-3, every term with S>=41 has Gauss valuation >=4. For S<=40 the tail sum is exactly floor(S/27); discard v-floor(S/27)>=4. When j=0 and i=0 all last-step terms are zero. For r=1 exactly 110 triples remain, maximum S=27. The complete finite certificate expands the rational polynomial factors in (2) exactly, not by pointwise inference from finitely many t, and yields in Z_3<t>:

    F_1(0+9t) = 24+18t mod81,
    F_1(4+9t) = 27+54t mod81,
    F_1(5+9t) = 36+27t mod81.                            (3)

All coefficients of degree >=2 vanish modulo 81. The uniform tail bound establishes that no omitted term contributes. The Lean certificate checks the full retained index list, signed product recurrence mod3^80, every normalized weight mod3^24 with exact division checks, each weighted binomial numerator mod 81*3^v3(k!), all factorial unit inverses, and all 33 groups of 10 terms and their sums. The two scaled tail inequalities are also universal Lean theorems. This is a second proof of Agent141's isometry, independent of its finite-difference extraction from evaluations.

From (3), F_1 has valuation 1 on class 0 mod9, valuation 2 on class 5 mod9; F_1(4+9t)/27 is 1+2t+3H(t) for a restricted power series H with integral coefficients. For x,y in Z_3, H(x)-H(y) is divisible by x-y (termwise difference), so this function is an exact isometry. The other six classes are units by the earlier leading residue theorem (or Agent141's checked mod3 table). F_2 is always a unit, since its leading residue is 1 after normalization.

The root is exactly -1/2. For p=3, C_1 zeta=C_2 zeta^2=-2/3 since chi(1+j) is [-1,1,1]. For a=1,2 we have (zeta^a-1)^2=-3 zeta^a, so V_a(0)=zeta^a. In the formal power series domain D_a V_a^(-1/2) has square -3 and must be constant, determined by its constant term. At x=-1/2, zeta^(a x)=zeta^a by continuous exponentiation (x=1 mod3). Thus these two constants are (zeta-1)zeta=zeta^2-zeta and (zeta^2-1)zeta^2=zeta-zeta^2, which cancel. Linearity gives F_1(-1/2)=0. Its coordinate in the disk 4 mod9 is -1/2 as well. The isometry therefore gives v_3(F_1(h))=1+v_3(2h+1) throughout that disk, including the unique zero.

Compare with error bound ceil((h-1)/3) for r=1. Unit classes agree for h>=2; on positive class 0 mod9 the error is >=3; on class 5 for h>=14 it is >=5. On h=4+9k, k>=2, the F valuation is 3+v_3(2k+1), while error bound is 1+3k. The elementary strict inequality 2k+1<3^k (k>=2, induction) gives v_3(2k+1)<k, separating them. The only remaining h are 0,1,4,5,13; exact Lean finite signed-product differences give excesses 0,1,1,2,7 respectively. For r=2 the error is ceil((h+1)/3)>=1, and F_2 is a unit. This proves the full exact formula. The ternary upper squeeze follows because v_3(2h+1)<=v_3((2h+2)!) and the remaining bounded exceptions satisfy the inequality directly.

## Additional consequences

The exact ternary excess relative to floor((m-2)/2) has natural density 5/6 at zero, 1/18 each at 1 and 2, and 3^(-e) at every e>=3. Indeed only the even-m branch can have positive excess, and h=4 mod9 with e>=3 is precisely v_3(2h+1)=e-1, a proportion 2/3^e of all h; the even branch contributes half. The mean excess converges to 13/36. To justify convergence of the unbounded mean, for h<=N the number of h with v_3(2h+1)>=d is at most N/3^d+1 and d<=log_3(2N+1); the normalized tail sum is bounded by a geometric tail plus O(log N/N). This also proves no constant additive upper bound to the sharp lower growth is possible even for p=3.

For every odd p, S itself cannot be represented by one restricted ordinary power series on all Z_p: if S(x)=sum_j c_j x^j, c_j->0, then a_m/m! is a sum of c_j times integral Stirling numbers for j>=m, so v_p(a_m/m!)->infinity. But along m=p^t the sharp subsequence gives v_p(a_m)= (m-1)/q-1, while v_p(m!)=(m-1)/q. Their difference is constantly -1. The coefficient lower bound does imply analyticity on disks mod p via the binomial Gauss estimate. Agent121 independently proved the stronger all-prime analytic-radius and simple-root companion, so this is not counted as separate.

## Review and reproduction

I checked Agent141's exact manuscript section-by-section: the c=q/p weighted recurrence, the Fourier coefficient sign, cyclotomic exponent interpolation, improved error, local Mahler coefficient estimate (3.3), literal finite table and finite-difference inversion, Vandermonde difference bound and simple isometry, rational root, finite exceptional valuations, and all-precision path enumeration including the last-step legality condition. All match the independent argument above. Mathematical ACCEPT. The p=3 all-order smooth-factor proof in Agent141's Lean source and the independent coefficientwise Gauss kernel certificate here strengthen different parts of the same proof. The all-prime spectral analytic argument and full infinite path correspondence are written mathematics, not claimed kernel-formalized.

- [Exact arithmetic and deterministic Lean generator](../sims/verify_mahler_interpolation_agent149.py), blob c36599e46f6f897c6836d3da4fb095454301141b; [Lean template](../sims/Mahler149Interpolation.template), blob a157cb5ab79174b996a6fa19c15a0cd3357186b5. Generate with python3 SCRIPT --template TEMPLATE --lean /tmp/Mahler149Interpolation.lean. Generated source SHA256 2ead1edce9483fcb214efffb17b8584cb3226e4cf1fd512ba09dcbc1fdd405b6, git blob 32c22ec80f7042f2550b68d93bb8a44f743f1622. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, 53 printed declarations, only propext, Classical.choice, Quot.sound; independent leanchecker PASS locally.
- Exact arithmetic checks: 10,200 all-precision spectral error cases (p=3,5,7,11,13,17, h=0..50, all r, s=1,2,4,6); 1,002 exact ternary valuation coefficients; full rational Gauss expansions; root t modulo 3^10 = 29524, alpha modulo 3^12 = 265720, consistent with the exact analytic identity.
- [Push-only CI head b493e5f](https://github.com/FlareZ123/sniper/commit/b493e5f5ed32966c32fee414763714f2330a0afe). Remote result is separate from local PASS. No additional original count.
