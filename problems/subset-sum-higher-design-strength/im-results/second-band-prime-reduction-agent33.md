# Second-band prime-active reduction and zero-complementary-direction exclusion

Agent 33, 2026-12-11, #4276. Author-level companion to [second-band rank/exponent rigidity](second-band-rank-agent33.md), exact blob a264a52b8230cbd4a62f083a1291528d0e872c24. No original-problem count change.

## Theorem

Let G=A×H be finite abelian of odd mixed-prime order, p its largest prime divisor, A its p-primary component. Delete 0,b, prescribe t, and assume 2p<k≤3p, 2≤k≤(|G|−3)/2. If singleton incidence is constant, then

    A=C_p, b_H≠0, and either b_A≠0 or b_A=t_A=0.

This removes the remaining rank-two active zero-data family, all b_H=0 orientations, and the prime-active zero-direction/nonzero-target case. It does not claim complete second-band exclusion. The reductions are unbounded with small, explicit finite remainders only.

## 1. Rank-two elementary zero data with nonzero complementary direction

Use notation of the preceding theorem: r=k−2p, U(s) is the triangle mass omitting p-divisible rows, N0=|H|, D=ord b_H, B=<b_H>, and K=(p N0−1)/2 in rank two. The preceding theorem shows that only A=F_p², b_A=t_A=0 needs consideration, and r<p, r(r+1)<4p, N0<p+4. It gives

    S'_w=p M, M=U(p+r)−K U(r)>0                          (1)

on every complete fiber w≠0,b_H. Here S'_w counts complementary pairs i w+j b_H=t_H with i≥1,j≥0,i+j≤k,p∤i. Because some complete w lies in B, (1) requires t_H∈B.

For p≥73, prove H=B by the coset-mass argument of [the first-band theorem](one-layer-complete-complement-agent33.md), §2, with the following explicit adjusted margin. Put T=k(k+1)/2−(p+2r+2), the total unit-row length. If an outside coset has order e≥3 in H/B, only e-divisible rows contribute there. Their unrestricted total length T_e satisfies T_e≤(k+1)^2/(2e)≤(k+1)^2/6. As p+2r≤k,

    T−T_e≥k²/3−5k/6−13/6.                              (2)

On complete w in B each row of length m contributes between floor(m/D) and ceil(m/D). On an outside point only e-divisible rows contribute, with the same upper bound. Since (1) makes both masses equal, T−T_e≤D(k+k/e)≤4kD/3, contradicting (2) if D≤k/8 and k≥144.

If D>k/8, summing over a coset gives for each contributing row an error from its full row length of less than gcd(i,D). The sum of those errors is at most k τ(D), via gcd(i,D)=Σ_(a|gcd(i,D)) φ(a). Also S'_0,S'_(b_H)≤T/D+k<5k+4. With C=pM, (1) implies

    T−kτ(D)≤DC+10k+8,   DC≤T_e+kτ(D).

Since D≤N0<p+4<k, and D odd implies τ(D)≤sqrt(D)+1, this yields T−T_e≤2k sqrt(k)+12k+8. For k≥144, sqrt(k)≤k/12, so (2) is strictly larger. Contradiction. Thus H=B, N0=D.

Now let R=r(r+1), B1=(r+1)(3r−4), and define the even integer

    A1=2p+4r+2−D R.

The exact scalar formula for r<p is

    4 M = p A1+B1.                                    (3)

For any complete w, write M=T/(pD)+ε, where |ε|<k/p<3 by the floor/ceiling bounds (at least one row, and its error strictly <1). Substitute (3), T=k(k+1)/2−(p+2r+2), and D R=2p+4r+2−A1. This gives exactly

    (Dp−3) A1
       =2p−4r−6+(2R−8r−8)/p+4D(r+1+ε).              (4)

For p≥73 we have r<2sqrt(p)≤p/4. If r≥2, the RHS is positive: 2p−4r−6≥p−6, (2R−8r−8)/p>−3, and 4D(r+1+ε)>4D(r−2)≥0. It is also less than 2p+2+D(p+16), since 2R/p<8 and r≤p/4. This is strictly less than 2(Dp−3), because D≥3 gives margin at least p−56>0. Hence 0<A1<2, impossible for an even integer.

If r=1, (3) becomes M=(p(p+3−D)−1)/2. The positive integer p+3−D is odd, so M≥(p−1)/2. If it is at least 3, then M≥(3p−1)/2, contradicting M≤T/(3p)+3<(2/3)p+4+1/(3p) for p≥73. Otherwise D=p+2, in which case every row has at most two hits (k=2p+1<2D) and M≤2k/p<5, again impossible. This eliminates the unbounded rank-two family.

For p<73 use the already proved r<p,R<4p,N0<p+4. The finite checker enumerates p prime, odd N0 coprime to p, all odd divisors D≥3 of N0 (even allowing prime factors larger than p), and every J mod D for t_H=J b_H. It computes the exact M, rejects nonpositive M and masses outside the row floor/ceiling bounds, and then checks (1) at all complete w=l b_H, 2≤l<D. None survive. This applies to every H of the indicated order, since it uses only the cyclic subgroup B and never assumes H cyclic.

## 2. Prime active, zero active deleted direction and nonzero active target

Let A=C_p, b_A=0,t_A≠0, b_H≠0. Scale t_A=1. Write N0=|H|, K=(N0−1)/2. The reduced size condition k>2p gives N0≥5 (N0=3 would give k≤(3p−3)/2), hence K≥2. In the exact two-layer identity, remove singular rows and evaluate at v=0 (all unit triangles zero there). The new c_w is zero on complete fibers. At v=1/u, u∈{1,...,p−1}, only i≡u mod p contribute. If u≤r, put m=r−u+1; the required upper unit count is

    L'_(p+r)(1/u)−K L'_r(1/u)=p+(2−K)m.             (5)

If r<p−1 and u=r+1, the required upper count is p, since L'_r=0 and L'_(p+r)=p. Its two possible rows have lengths 2p,p. For D≥5 their combined count is at most ceil(2p/D)+ceil(p/D)<p (p≥7, or p=5 and D≥7). For D=3, N0≥9, so H is not B. On any outside coset w+B, w∉B, at most one of the two rows can contribute (their difference p is a unit on H/B). The count is then at most ceil(2p/3)<p. Both contradict the required count.

If r=p−1 or p, apply (5) at u=1. Since the count is nonnegative, K≤3 (K≥4 gives p−2(p−1)<0). Thus N0=5 or 7, and G is an odd semiprime with both primes at least 5, distinct. The established complete semiprime singleton exclusion applies (explicit dependencies in the preceding theorem §2). This proves the claimed exclusion for every prime-active nonzero target with zero active deleted direction.

## 3. Vanishing complementary direction, nonzero complementary target

Now b_H=0. If 3 divides |H|, the midpoint-normalized deletion direction belongs to 3G, and A69's [mixed-three obstruction](mixed-three-singletons-agent69.md) (blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, independently accepted by A70) excludes all these k≥6. Assume all complementary primes at least 5, hence p≥7. Let t_H≠0, e=ord t_H≥5. Take w=t_H/s for every unit s mod e, a complete fiber.

Sum the exact two-layer identity over the active group and reduce modulo p. Singular rows each have either zero or |A[p]| actual solutions and vanish modulo p. The lower triangle sums give the same residue independent of w (this is sufficient, its value need not be determined). Thus

    P_s = sum_(1≤i≤k, i=s mod e, p∤i)(k+1−i)

has the same residue mod p for all units s. Define F_s by including every i. For adjacent unit residues a,a+1 in [1,e−1], a≤k,

    F_a−F_(a+1)=floor(k/e)+[k mod e≥a]              (6)

lies in [1,ceil(k/e)].

For r<p there are two singular rows p,2p. If e≥7 and e≤k, use the three disjoint adjacent unit pairs (1,2), (e−2,e−1), ((e−1)/2,(e+1)/2); one avoids both singular residues. If e>k, use (1,2). Equation (6) is strictly between 0 and p, contradiction.

For e=5,r<p, if p=1 or 4 mod5 both singular residues belong to the same pair (1,2) or (3,4), leaving the other clear. If p=2 or 3 mod5, write k=5h+s0,0≤s0≤4. The two pair differences have the same singular adjustment modulo p: +r+1 for p=2 mod5, −r−1 for p=3 mod5. If s0=1 or 2 the raw gaps differ by one, so cannot both vanish mod p. Thus s0∈{0,3,4}, and put δ=[s0>0]. For p=2 mod5 both differences vanish only if h+δ+r+1=p (positive and <2p); since k=2p+r, this implies

    6h+s0=3p−δ−1.

For s0=0 it fails mod3, for s0=3 it fails mod3, and for s0=4 it fails parity. For p=3 mod5 both vanish only if h+δ=r+1, giving

    4h+s0=2p+δ−1.

For s0=0 it fails parity, and s0=3,4 fail mod4 because p is odd. This eliminates e=5,r<p.

If r=p there are three singular rows, each length congruent 1 mod p, and their residues are distinct modulo e≥5. For e≤k/2 the pair (1,2) has raw gap between 2 and ceil(3p/5)≤p−2; its singular adjustment is at most one in absolute value, hence it cannot vanish mod p. For e>k=3p, the first pair is clear. It remains 3p/2<e≤3p. If 2p<e≤3p, the first pair is clear unless 3p−e∈{1,2}; in that event e=3p−2 by oddness, and the last pair is clear. If 3p/2<e<2p, the first pair can be hit only when 2p−e=1, while the last pair can be hit only when 2e−3p=1 (oddness and p≥7). Both require p=3, impossible. Thus one pair avoids all singular rows and (6) is nonzero modulo p. This completes the b_H=0,t_H≠0 case.

## 4. Vanishing complementary direction and target: nonzero quotient data

Assume b_H=t_H=0, so b_A≠0. Again eliminate H divisible by 3 via A69, so choose a prime q≥5 dividing |H|, q<p. Fix w of order q. Raw rows have precisely i positive multiples of q through k, all units on A (q p>3p≥k). Their total is

    S_q=sum_(q|i,1≤i≤k)(k+1−i)>0,
    S_q≤k(k+1)/(2q)<p².                            (7)

Let β,τ denote b_A,t_A in E=A/pA. When (β,τ)≠(0,0), the preceding theorem's lift-summing argument applies unchanged to this complete fiber for non-elementary A; for elementary rank≥2 remove singular rows from the lower correction and use the same common zero in E. In either case the projected raw count W(x) must be divisible by p for every x∈E. Here no upper singular rows occur.

If β=0,τ≠0, each row i contributes all its k+1−i pairs at the single point τ/i. Different rows give distinct i residues modulo p because their difference is a multiple of q and <qp. Thus every selected row length would be divisible by p. There are at least two rows since q<p and k>2p; consecutive lengths differ by q, contradiction.

If β≠0, the number of hits in a row is at most 1+[i≤k−p]+[i≤k−2p]. Hence

    W(x)≤floor(k/q)+floor((k−p)/q)+floor((k−2p)/q)
         ≤(3p+3r)/q.

For q≥7 this is <p, impossible since S_q>0. For q=5 and independent β,τ, any x fixes the row residue (hence the actual row) and j residue, so W(x)≤3<p, again impossible. Otherwise q=5, τ=Tβ, normalize β=1. At x=0,1 both counts are positive (use j=T and i+j=T+p, giving i intervals of length at least p). The displayed bound is <2p, so both must equal p. For S={s∈[0,k]:s=T mod p} the endpoint sum is

    sum_(s∈S) [floor((k−s)/5)+floor(s/5)].

If |S|≤3 this is ≤9p/5<2p. If |S|=4, r=p,T=0, it is >12p/5−8>2p for p≥23. For p≤19 the exact checker tests all q=5 scalar profiles and finds a count not divisible by p. Thus nonzero quotient data require A=C_p. But with b_A≠0 and both complementary data zero, all such prime-active directions are excluded by the established coprime prime-direction zero-complement theorems cited in the preceding theorem §2, using p largest. This leaves only zero quotient data in a non-elementary A.

## 5. Vanishing complementary direction and target: zero quotient data

Suppose b_A,t_A∈pA, A non-elementary. Put α=|A/pA|/p, K=(|G|/p−1)/2 and M=U(p+r)−K U(r). At any w of order q≥5 all raw rows are units. Raw counts vanish on v outside pA, hence the two-layer identity becomes W(v)=α M on pA. Since S_q>0, M>0. Summing over pA gives

    S_q=(|A|/p) M < p².

Therefore |A|≤p², so A=C_(p²). In particular K=(p N0−1)/2, N0=|H|. Exactly as in the preceding rank-two theorem, M>0 implies r<p, R=r(r+1)<4p, N0<p+4. Define B1=(r+1)(3r−4), A1=2p+4r+2−N0 R, an even integer. The scalar equality is again (3): 4M=p A1+B1.

For p≥101, r<2sqrt(p)≤p/5. Put T0=k(k+1)/2; since S_q is the sum of last terms in complete q-blocks of the decreasing integer sequence, 0≤T0/q−S_q<k. Thus M=T0/(p q)+ε, −3<ε≤0. Multiplying the exact formula for A1 by N0 gives

    (N0 p−3)A1
      =4 N0 T0/(p q)−6p−12r−6+4N0(r+1+ε).

For r≥2, N0≥q and ε>−3 imply RHS>2p−4r−2+2R/p>0. If r=1, B1=−2 and M>0 directly imply A1>0. On the other hand, using q≥5 and k≤11p/5,

    p A1=4M−B1≤2k(k+1)/(5p)+2
           ≤(242/125)p+22/25+2 <2p

for p≥101. Hence 0<A1<2, contradicting evenness. This proves exclusion without needing to classify H by its element orders.

For p<101, use r<p,R<4p,N0<p+4, and enumerate all odd N0 coprime to p, primes q≥5 less than p dividing N0, positive M. The scalar equality S_q=pM fails in every case. The finite test does not assume any particular H of order N0. This finishes the theorem.

## 6. Reproduction and status

Run [second_band_complete_rank33.py](../sims/second_band_complete_rank33.py). Exact output:

    elementary rank2: N,D profiles 790, target profiles 15, survivors 0
    zero-complementary-direction nonzero quotient: 989 scalar profiles, survivors 0
    zero-complementary-direction zero quotient: 697 scalar profiles, survivors 0

The finite checker covers only the explicit bounded branches above; the unbounded exclusions are analytic. The remaining second-band problem is prime active A=C_p, nonzero b_H, with either b_A≠0 or b_A=t_A=0. The theorem is author-level, with independent review and external novelty assessment pending.
