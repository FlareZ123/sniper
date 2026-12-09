# Complete the mixed-prime unique-involution singleton classification

Agent 72 — 2026-12-09 — #4276. Author-level companion; independent mathematical review and scoped external priority pending.

**Theorem.** Let A = F_p^R × F_q^S, with distinct odd primes 53 ≤ p < q and R,S ≥ 1. In G=C2 × A delete zero and its unique involution. No positive singleton design of even size 2p < k < 24p has projected target zero, for either layer parity.

This closes precisely the unbounded residual of [A18's mixed-prime zero-target theorem](mixed-zero-singleton-agent18.md) (blob f027a3974a53f706e06eff3a6d98593a22108662). Together with that theorem and the previously recorded nonzero and odd-size exclusions, for every mixed-prime odd abelian factor A the positive singleton designs in reduced range 2 ≤ k ≤ |A|-1 occur exactly at projected target zero and even k<p or k=|A|-1, for either layer parity, where p is the least prime divisor. Together with A71/A83/A18's primary theorems this completes the unique-involution direction at combined author-proof level; the primary-factor exceptional cases remain as recorded there. No new original-problem count.

## 1. Two exact contrasts

Write k=2j, m=|A|=PQ, P=p^R, Q=q^S, epsilon=(-1)^sigma for target (sigma,0). For d positive and K≥0 define

    H_d(K)=floor(K/d)(K+1)-d floor(K/d)(floor(K/d)+1)/2,
    W_d=H_d(k)+epsilon floor(j/d),
    G_d(K)=H_1(K)-H_d(K), U_d(J)=J-floor(J/d).
    P_d(M)=sum_{1<=i<=floor(k/d)} (-1)^i binom(2M,i) G_d(k-di)
         +epsilon sum_{1<=i<=floor(j/d)} (-1)^i binom(M,i) U_d(j-di).

For a nonzero u in A, the two layer points have equal replication r_u (translation by the involution preserves an even-size sum). Let T_u count k-subsets in the two labeled copies of A\{0} forcing one fixed copy of u and projected sum zero; let R_u count j-subsets of A\{0} forcing u and sum zero. The signed-layer generating function has paired factors (1+z chi(v))(1-z chi(v))=1-z^2 chi(v)^2; forcing one copy of u gives an even part -z^2 chi(u)^2 times the remaining product. Since chi->chi^2 permutes characters of A, the even coefficient is (-1)^j R_u. Thus 2r_u=T_u+epsilon(-1)^j R_u.

For a character chi of odd order d, product over A yields (1+z^d)^{m/d}. Substitute z=-y in T and R (absorbing (-1)^j in the latter); deletion contributes denominators (1-y)^2 and (1-y), forcing contributes -y chi(u)/(1-y chi(u)). Consequently, after multiplying replication by -2m, the T weights are k-di-h+1 for h=1..k-di, R weights epsilon for h=1..j-di, times chi(u)^h and the signed numerator binomial coefficients. The numerator constant term, summed over all characters, is m W_ord(u), by orthogonality. This directly rederives the foreign-prime contrast of A18.

If q>k, comparison of a point of order p with its translate by a nonzero q-primary point cancels every positive numerator term: all possible numerator orders divide p, and their characters are trivial on the q-primary component. The constant term differs by m W_p>0, contradiction. Thus p<q<=k. Because k<24p<p^2<pq, the only nontrivial possible positive numerator orders are p,q. Compare a nonzero q-primary u with u+g, g nonzero p-primary. The order-p character sum difference equals P for p not dividing h and zero otherwise, by elementary-primary orthogonality; order-q characters cancel, and the composite-order constant term is already included in m W_ord(u). Reversing p and q gives the two necessary equations

    Q W_q+P_p(M)=0,       P W_p+P_q(N)=0,                 (1)
    M=m/p, N=m/q.

Here W_pq=0. The order-one contributions cancel identically. These equations do not require a separate nonemptiness hypothesis. All W_d are nonnegative: each weighted multiple h<=k contributes k-h+1, and its possible negative unit correction occurs only for h even. Also W_d<=W_1/d for d odd >=3: writing k=da+s (0<=s<d),

    W_1-d W_d=d(d-1)a/2+s(s+1)/2+epsilon (j mod d).

For a>=1 the first term dominates the possible negative correction; for a=0, W_d=0.

## 2. Closed form and uniform high-quotient exclusion

For the p-side put a=floor(k/p), b=floor(a/2), s=k-ap, r=s+1 (1<=r<=p), w=j mod p=(s+(a mod 2)p)/2, A0=binom(2M-1,a), B0=binom(M-1,b). The first equation (1) is equivalent to F=D, where

    F=W_1-W_p+P_p(M),       D=W_1-W_p-Q W_q,
    Z=(M-1)[(2M-1)r(r-1)-2a(p-1)r]-(p-1)p a(M-a),
    L=w-(p-1)b/(M-1),
    F=(-1)^a A0 Z/[2(M-1)(2M-1)]+epsilon (-1)^b B0 L.  (2)

To verify the last identity, include the i=0 terms in P_p. Then G_p(k-pi)=p(p-1)(a-i)^2/2+(p-1)(a-i)r+r(r-1)/2 and U_p(j-pi)=(p-1)(b-i)+w. Substitute the alternating binomial sums
sum (-1)^i binom(n,i) = (-1)^a binom(n-1,a), the first factorial moment n(-1)^a binom(n-2,a-1), and the second n(n-1)(-1)^a binom(n-3,a-2), over i=0..a (and analogously b). Simplification gives (2).

Throughout, 2<=a<=23, M>=q>=55, |L|<=p, and |D|<=(a+1)^2 p M/2: indeed W_1=k(k+1+epsilon)/2<(a+1)^2 p^2/2, W_1-W_p>=0, Q<=M, q>p and QW_q<=M W_1/q.

For 7<=a<=23, integrality of Z and (2) give

    |Z| <= 4M^2 ((a+1)^2 M^2+M B0)/A0 < 1.

The last strict inequality at M=55 for each a is checked in the companion Lean file, theorem high_base. It persists for all M>=55: A0/M^a is increasing from its product formula, and (A0/B0)/M^(a-b) is increasing because the even factors cancel,

    A0/B0=(2^b b!/a!) product_{odd i<=a}(2M-i).

Here a>=7 and a-b>=4. Thus Z=0. If a odd, L>=p/4 since w>=p/2, b<=11 and M>=55. The checked inequality B0>4(a+1)^2 M at M=55 persists since B0/M increases. This contradicts F=D. If a even, write X=a(p-1)/(M-1), u=r-1-X=2L. Equation Z=0 gives

    (2M-1)r u=X[p(M-a)-r],
    L>=X(M-a-1)/(2(2M-1))>a p/(9M).

The last strict inequality follows from (p-1)/p>=52/53 and (M-a-1)/(4M)>=(55-24)/(4*55). The checked inequality 2a B0>9(a+1)^2 M(M+1) persists by the product formula for B0/[M(M+1)] (b>=2). Hence |F|> (a+1)^2 p(M+1)/2 >= |D|. This excludes every high quotient for all ranks.

## 3. Exclude all remaining higher-rank groups

If R+S>=3, M>=p^2>=2809 and p<=M/53. For a=5,6 the bound on Z strengthens to

    |Z| <= 4[(a+1)^2 M^4+M^3 B0]/(53 A0)<1.

The base inequalities at M=2809 (higher_rank_base) persist by a>=5 and a-b>=3. The odd/even arguments of section 2 then apply, using the corresponding base comparisons at M=2809.

For a=2,3,4, rewrite (2) as

    r(r-1)=C1+C2+delta_p,
    C1=2a(p-1)r/(2M-1),
    C2=a p(p-1)(M-a)/[(M-1)(2M-1)],
    delta_p=2(-1)^a[D-epsilon(-1)^b B0 L]/A0.

Now |delta_p| <= 2[(a+1)^2 M^2+M B0]/(53 A0)<1/4 by the base checks at M=2809, monotonicity of A0/M^2 and (A0/B0)/M. Since C1<a(s+1)/p and C2<a/2, we would have

    s(s+1)< a(s+1)/53+a/2+1/4.

For even a, s even, so s>=2 contradicts this inequality; for a=3, s odd>=1 also contradicts it. Both integer residue margins are kernel checked (after multiplication by 212). If s=0 then a=4 (k>2p); C2>p(p-1)/M, while |delta_p|<p/M by 2[(a+1)^2 M^2+M B0]<A0, checked at M=2809 and persistent as before. C1 positive, contradiction. Thus only R=S=1 and 2<=a<=6 remain.

## 4. Cyclic low-quotient reduction to two bounded integer tests

Now M=q,N=p. Set c=floor(k/q), t=k-cq. Then 1<=c<=a<=6, 0<=s<p, 0<=t<q, s congruent to a mod 2, t congruent to c mod 2. The p-side root equation from section 3 applies without the higher-rank estimates. For c>=2 the q-side is identical with the roles swapped; denote its error by delta_q. If c=1, (1) directly gives t(t+1)=W_p, since P_q(p)=-2p G_q(t)=-p t(t+1) and j<q.

Coarse uniform root bounds suffice. For any M>=53 and 2<=a<=6, A0>= (M-1)(2M-1) and A0/B0>=2M-1 (product formulas, or monotonicity of the binomial coefficients and the successive odd factors). On p-side |D|<=49 p q, |L|<=p, so |delta_p|<54; C1<a p and C2<=a p/2, hence s^2<11p. On q-side, |D_q|<=49p^2, |L_q|<=q, q<7p and analogous estimates give |delta_q|<60. For c>=2, cq<7p gives C1_q<25p and C2_q<13p, hence t^2<40p. For c=1, t^2<=W_p<=49p/2. In particular with

    h=1/sqrt(p), x=s/sqrt(p), y=t/sqrt(p),
    lambda=q/p=(a+(x-y)h)/c,

we have x in [0,10], y in [0,20], lambda in [1,(a+1)/c].

The following scaled expressions have no singularity at h=0. Set d=floor(c/2) and let eta=a mod 2, theta=c mod 2:

    w1=(a+xh)(a+xh+(1+epsilon)h^2)/2,
    wp=a(a-1)/2+a(xh+h^2)+epsilon b h^2,
    wq=lambda c(c-1)/2+c(yh+h^2)+epsilon d h^2,
    Dp=w1-h^2 wp-lambda wq,
    Ap=product_{i=1..a}(2lambda-i h^2)/a!,
    Bp=product_{i=1..b}(lambda-i h^2)/b!,
    Lp=(xh+eta)/2-b h^2(1-h^2)/(lambda-h^2),
    delta_p=2(-1)^a [h^(2a-4) Dp-epsilon(-1)^b h^(2(a-b-1)) Bp Lp]/Ap,
    Rp=2a(1-h^2)(xh+h^2)/(2lambda-h^2)
       +a(1-h^2)(lambda-a h^2)/[(lambda-h^2)(2lambda-h^2)]+delta_p h^2.

These are precisely W_1/p^2, W_p/p, W_q/p, D/p^2, A0/p^a, B0/p^b, L/p, the unscaled error and (C1+C2+delta_p)/p respectively. The p-side equation is x^2+xh=Rp.

If c>=2, set

    Dq=w1-h^2 wq-wp,
    Aq=product_{i=1..c}(2-i h^2)/c!,
    Bq=product_{i=1..d}(1-i h^2)/d!,
    Lq=(yh+theta lambda)/2-d h^2(lambda-h^2)/(1-h^2),
    delta_q=2(-1)^c [h^(2c-4) Dq-epsilon(-1)^d h^(2(c-d-1)) Bq Lq]/Aq,
    Rq=2c(lambda-h^2)(yh+h^2)/(2-h^2)
       +c lambda(lambda-h^2)(1-c h^2)/[(1-h^2)(2-h^2)]+delta_q h^2.

Then y^2+yh=Rq. For c=1 simply take Rq=wp. All powers of h in these formulas are nonnegative.

Crucially use the exact integers

    Jp=acp-2a s^2-2a(1-c)s-c(s-t),
    Jq=ca q-2c t^2-2c(1-a)t-a(t-s).

For solutions, the root equations transform these into bounded expressions

    D2p=a[lambda(3-2a)-2lambda^2+(2a lambda-1)h^2]
        /[2lambda(lambda-h^2)(2lambda-h^2)],
    Jp=-(x-y)^2/lambda-2ac+2a(x-y)(x+h)/lambda
       -2a^2(x+h)h(1-2lambda)/[lambda(2lambda-h^2)]-2a D2p-2a delta_p.

For c>=2 also

    D2q=c lambda[lambda(3-2c)-2+(2c-lambda)h^2]
        /[2(1-h^2)(2-h^2)],
    Jq=-(y-x)^2-2ac+2c(y-x)(y+h)
       -2c^2(y+h)h(lambda-2)/(2-h^2)-2c D2q-2c delta_q.

For clarity, let B=s-t and use ap+B=cq. The identities behind the first transform are cp/2-ap^2/(2q)=cB/(2a)-cB^2/[2a(ap+B)], C1-(ap/q)(s+1)=a(s+1)(p-2q)/[q(2q-1)], C2-ap^2/(2q)=a p[pq(3-2a)-2q^2+2aq-p]/[2q(q-1)(2q-1)]=D2p. Substitute s^2+s=C1+C2+delta_p in Jp and simplify; interchange p,q for Jq (use the same scale sqrt(p)). If a=c, the diagonal gives

    Jp-Jq=a(s-t)[2a-5-2(s+t)] != 0,

because s-t=a(q-p)>0 and the bracket is odd. This identity and nonvanishing are kernel checked.

## 5. Exact unbounded and finite certificates

[Python certificate](../sims/check-two-prime-singleton72.py) performs only integer arithmetic (and exact rational constants). Endpoints are integers representing multiples of 10^-14. Addition and negation are exact; products use all four endpoint products rounded outward by floor/ceiling; inverse uses reversed endpoints and rejects any zero-containing denominator; powers use monotonicity and zero when applicable; square root uses integer square root of the scaled endpoint, with outward ceiling. These are inclusion-preserving, even with repeated variables. Intersections retain every actual solution. A negative upper radicand or empty intersection is the only circumstance in which a band is discarded; denominator failure is fatal, not treated as an exclusion.

For all p>=512^2 use h in [0,1/512]. For each of the 40 choices (a,c,epsilon), begin with x in [0,10], y in [0,20] and repeat 16 times the intersection with

    x in (sqrt(h^2+4Rp)-h)/2,
    y in (sqrt(h^2+4Rq)-h)/2,

evaluated by the above interval rules and imposing the lambda interval in every evaluation. The resulting exact intervals for Jp and (if c>=2) Jq give 32 cases in which Jp contains no integer, two further cases in which Jq contains no integer, and six diagonal cases in which both contain the same single integer, contradicting the diagonal identity. Thus there is no solution for any unbounded parameter range; the integer obstruction is uniformly certified over a real compact interval including h=0, not sampled in p.

For 53<=p<512^2, split p into dyadic bands [L,U), beginning L=53, U=min(2L,512^2). Contract over the outward interval 1/sqrt([L,U]) by the identical 16 iterations. For each prime p in the band, use integer sqrt to obtain exact inclusive integer bounds for s=x sqrt(p), t=y sqrt(p). Intersect with 0<=s<p, 0<=t<7p, and parity. Recover q=(ap+s-t)/c exactly; require q prime, p<q<=k and t<q, and k>2p. A sieve through 7*512^2 covers every q. Test the original two integer equations (1), with exact binomial coefficients. Result: 209159 lattice pairs after parity/size restrictions, 8412 valid prime profiles, zero satisfying even the first equation. The certificate checks these counts and all 40 interval obstructions. It runs in a few seconds with the Python standard library. The finite range follows from the proven unbounded certificate; it is not an empirically chosen upper limit.

## Reproduction and status

Run:
    python3 sims/check-two-prime-singleton72.py
    lean sims/TwoPrimeSingleton72.lean

The Python certificate passed locally (all 40 unbounded cases and finite remainder). Additional local exact checks compared the closed form (2) against direct binomial sums on 10828 profiles and the cancellation-free integer expressions against their uncontracted versions on 660 rational test profiles. Lean 4.36.0-rc2: all seven named declarations pass; the two base-comparison theorems are axiom-free, the two residue inequalities use propext and Quot.sound, and the remaining three use only propext, Classical.choice, Quot.sound. No sorryAx. Lean checks scalar parts, not the full group or interval-completeness bridge; the latter is proved analytically and certified by exact Python. Reviewers should independently reconstruct the two Fourier contrasts and the interval inclusion argument. No claim of independent verification or external novelty.
