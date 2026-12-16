# Complete second-band primitive active-direction exclusion (Agent 43)

2026-12-11, #4276. Author-level analytic companion with exact bounded and affine certificates; no new original-problem count. Extends [the two-layer outside-target theorem](second-band-outside-agent43.md), exact blob 045a8e36d31c159f34dee83754f7583e7fec5768. Independent review and external priority remain pending.

**Theorem.** Let G=A×H be finite abelian of odd mixed-prime order, p its largest prime divisor, A its p-primary component. Translate the deletions to 0,b, with prescribed sum t, and assume 2p<k≤3p at a reduced admissible size. If singleton incidence is constant, then A=C_p, b_H≠0, t_H∈<b_H>, and b_A=t_A=0.

The remaining primitive active direction b_A≠0 is excluded here for every p, H, k, b_H, t_H, t_A. Dependencies: A33 [prime-active reduction](second-band-prime-reduction-agent33.md), blob e8a2857d8abdfcae63ca2310c5e774a29d950710; A69 [order-three theorem](mixed-three-singletons-agent69.md), blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, independently accepted by A70; A67 [generating-direction semiprime theorem](semiprime-primitive-singleton-agent67.md), blob 1df2a894b7966de78b61460dc186a63d95dcc2b9; and the outside-target theorem named above. These author-level dependencies are not newly certified as independent reviews by this manuscript.

## 1. Exact incomplete-fiber equation

It suffices by the earlier reductions to take A=C_p, b_A=1, t_A=T in [0,p−1], b_H nonzero and t_H=J b_H. Put h=|H|, B=<b_H>, D=|B|, k=2p+r, K=(h−1)/2, c=K−2=(h−5)/2. Here p≥5. The prime h=3 violates the reduced size bound; every prime h≥5 is the already excluded generating direction of an odd semiprime. Hence h composite, h≥9, c≥2.

Let R_l(v) be the raw upper triangle of pairs i≥1,j≥0,i+j≤k satisfying iv+j=T mod p, il+j=J mod D. The prime-coordinate triangle L'_m(T) has the p-divisible rows removed, and R'_l denotes the same removal from R_l. The exact two-layer identity and periodization from the outside-target theorem give, for r<p,

    R'_l(v)+W(v)=C_l,  W=c P+V,
    P=L'_r(T), V=L'_(p−2−r)(p−1−T).                    (1)

The equality is over all v on a complete l, and all v except 0 or 1 on l=0 or 1 respectively. Negative-sized triangles are zero. Since singular rows are constant in v on any fixed l, the same constancy holds for R_l+W. When r=p the corresponding choice is W=−c L'_(p−2)(p−1−T).

Let S={a∈[0,k]:a=J mod D}, Z_T={a∈[0,k]:a=T mod p}, A_x=#{a∈[0,k]:a=x mod p}, X=|S\Z_T|. If pD>k, elements of S have distinct residues modulo p. Define W_0=W(0), W_1=W(1), U=Σ_v W(v). Sum (1) on l=0 except v=0, compare with the cross-point v=1; do the reflected calculation on l=1 except v=1, using v=0. The total allowed raw mass from a∈S\Z_T on the two fibers is

    k−a−floor((k−a)/p) + a−floor(a/p) = k+1−A_(a mod p).

The hole raw values remove exactly the rows corresponding to S∩Z_T. The cross-point raw counts add to A_T X: for a∈S\Z_T every z∈Z_T gives one positive unit row |z−a|, at exactly one cross-point according to the ordering. Thus the exact incomplete equation is

    Σ_(a∈S\Z_T) [k+1−A_(a mod p)−(p−1)A_T]
                    = p(W_0+W_1)−2U.                   (2)

This identity applies also to signed W.

At r=p the A69 theorem excludes 3|h (k=3p is not 2 mod 3); hence D≥5 and pD>k. If T=0, A_T=4, and every summand in (2) is −p+2. The reflected triangle has endpoints zero and mass (p−2)(p−1)/2. The RHS is c(p−2)(p−1)>0. If T>0, A_T=3 and the summands are zero or one, whereas the reflected triangle's endpoint sum is p−2 and the RHS is −c(p−2)<0. Contradictions. This excludes r=p.

## 2. Interior sizes: mass constraints

Suppose 1≤r≤p−2, write s=p−2−r, d=s+1, N=s−c r=p−2−(c+1)r. The S residues are distinct since pD≥3p>k. If T≤r, the two P endpoints sum to r and the V endpoints vanish. If T>r, the P endpoints vanish and V endpoints sum to s. The exact mass is 2U=c r(r+1)+s(s+1). For low T≤r let Z count residues greater than r in S\Z_T; for high T>r let Y count residues at most r in S\Z_T. Substituting these endpoints and A_x=3 for x≤r, A_x=2 otherwise, into (2) gives

    low T:   d(X−N)=Z,      0≤Z≤d;
    high T: (r+1)(X−N)=Y,  0≤Y≤r+1.                     (3)

In either case X=N or N+1, and the indicated residue class is absent or entirely represented. In particular

    (c+1)r≤p−1,  h≤2(p−1)/r+3,  r≤(p−1)/3.            (4)

For any complete slope l with l and l−1 units modulo D, the full endpoint raw counts are sums, over a∈Z_T, of the counts of i in a single residue mod D in intervals of lengths k−a and a. Their combined error from the corresponding lengths divided by D is strictly less than 2A_T. Consequently

    low T:   (c+3/D)|r−2T| < 6,
    high T:  (1−2/D)|p+r−2T| < 4.                       (5)

Indeed R_l(0)−R_l(1) differs from Σ_(a∈Z_T)(k−2a)/D by less than 2A_T, while the W endpoint difference is c(r−2T) for low T and 2T−p−r for high T. The slopes 2,−1,1/2 always have both units, since D is odd.

## 3. Interior low targets, all large p

Take p≥101. All high residues cannot occur in S: there are d≥3 consecutive high residues, and only two possible representatives x,x+p of each; at most two residue classes modulo D can be hit, insufficient to cover three consecutive integers. Thus Z=0, X=N, and every S residue is low. The high interval [r+1,p−1] of length d is missed, forcing D≥p−r. Therefore (4) and X=N≥0 imply

    r(p−r−3) ≤ 2(p−2).

If r≥3, the left side is ≥3(p−6), because their difference is (r−3)(p−r−6)≥0 by (4). This contradicts p≥101. Thus r≤2, D≥p−2, c≥(p−7)/2. Equation (5) forces r=2,T=1. Here W_0=W_1=c and W(1/2)≥c+(p−3)/2: P contains i=2,j=0 and the reflected triangle includes the (p−3)/2 pairs with i+2j=p−4. At complementary midpoint l=1/2 the full R_l(0) is at most ceil((2p+1)/D)+ceil((p+1)/D)+1≤6. Since R_l≥0, (1) would require R_l(0)≥(p−3)/2>6. Contradiction.

## 4. Interior high targets, all large p

Assume T>r, p≥101, and put δ=p+r−2T. First, if h=9 then A69 forces B=H=C_9. For D=9, r≥3 and the all-low option in (3) would require four consecutive low residues to occur via only three possible residue classes J,J−p,J−2p mod D. Impossible. The no-low option misses [0,r], forcing D>r+1, so r≤7. This bound also holds when r≤2. But X≥N≥p−23 and X≤|S|≤(2p+7)/9+1, contradiction for p≥101. Thus h≥11 and c≥3, so r≤p/4.

From (5), |δ|≤11 always, ≤6 for D≥5, ≤5 for D≥7. In particular p−3r>|δ| and p−6−3r≥|δ|. Hence P(2)=P(−1)=0: the short triangle cannot reach either T or its relevant adjacent p-shift. For the reflected triangle V, its size is s and target T'=(s+δ)/2. We have p−s≤T'≤2s−p, and the same bounds for s−T'. The two literal lifts T',T'+p at slope 2 therefore give

    V(2)=floor(T'/2)+s+1−ceil((T'+p)/2)=s−(p−1)/2.
    V(−1)=V(2) (by triangle reflection).

The endpoint mean of W is s/2, so the common gap is

    (W_0+W_1)/2−W(2)=(W_0+W_1)/2−W(−1)=(r+1)/2.       (6)

At each diagonal fiber 2 or −1, the diagonal raw value equals its full raw endpoint mean plus (r+1)/2. The endpoint mean is between k/D−2 and k/D+2. In particular both diagonal raw values are strictly positive. Write τ for the CRT target in [0,pD−1] of T mod p and J mod D. The diagonal literal sums 2i+j and j−i lie in [2,2k] and [−k,k−2] respectively.

If D≥7, pD>3k, so both diagonals cannot be positive if τ is outside [0,k]. Inside [0,k], τ=T or T+p. In the first case slope −1 has at least floor((k−T)/2) raw pairs, in the second slope 2 has floor((T+p)/2). Both lower bounds are ≥(3p+r−7)/4. From (6) the upper bound is k/D+2+(r+1)/2. This would require

    7(3p−r−17) ≤ 4(2p+r),

false for p≥101,r≤p/4.

If D=5, A69 excludes 3|h because b_H has zero 3-component. As h composite, h≥25 and r≤p/11. For τ=T or T+p, the preceding lower bound with |δ|≤6 exceeds the upper bound by at least (7p−9r−90)/20>0. If τ outside [0,k], positivity of both diagonals forces 5p−k≤τ≤2k. Since 2r<T<p−r, the only lift is τ=T+3p. Its exact slope-2 count is k+1−ceil((T+3p)/2)≤(p+3r+10)/4. But (6) requires at least k/5−2+(r+1)/2, larger by (3p−r−80)/20>0. Contradiction.

If D=3, A69 forces the 3-primary component of H to be C_3 generated by b_H, so h≥15 (h=3 inadmissible). Then c≥5, r≤p/6. There are three possible τ=T,T+p,T+2p. In the first case, slope 2 has exactly floor(T/2)+k+1−ceil((T+3p)/2)=(p+2r+1)/2 (two lifts T,T+3p), while slope −1 has floor((k−T)/2). In the second case, slope 2 has floor((T+p)/2), while slope −1 has the two lifts T+p,T−2p, totaling (p+2r+1)/2. The two slopes are the same complementary fiber modulo 3, and their W values agree. But in both cases the larger of the two lower bounds exceeds (p+2r+1)/2 by at least (p−3r−15)/4>0. The lift ranges used here follow directly from 2r<T<p−r. In the third case the slope-2 count is k+1−ceil((T+2p)/2)≥(3p+3r−9)/4. Equation (6) requires at most k/3+2+(r+1)/2, smaller by (p−r−57)/12>0. This exhausts D=3.

Thus every interior size with p≥101 is impossible.

## 5. Bounded interior remainder

For p<101, (4) bounds h≤2p+1, r≤(p−1)/(c+1). Exhaust every prime p≥5, composite odd h within this bound having all prime factors less than p and coprime to p, admissible r, odd divisors D≥3 of h, J mod D, and T mod p. If 3|h apply A69's necessary conditions: k=2 mod 3, D contains the full 3-part of h, and J=1 mod 3 (because t−kb/2∈3G). Test (5), then (3), then the complete vectors R'_l+W for l=0,1 omitting their respective holes. The [exact finite checker](../sims/second_band_primitive43.py) processes 2,398,908 parameter profiles; 168,944 survive (5), 5,041 survive (3), and none survive the incomplete vectors. No enumeration of group isomorphism types is needed since all these necessary conditions involve only B and h.

## 6. Resonant size k=3p−1

Here W=c L'_(p−1)(T). The low-target part of (5), with r=p−1, gives (c+3/D)|p−1−2T|<6. If h≥11, c≥3, so T=(p−1)/2. If h=9, then D=9 by A69, c=2, and T=(p−1)/2+δ0, |δ0|≤1. For the full prime triangle of size p−1 the endpoints are p−1−T,T, and the three values at 2,−1,1/2 all equal (p−1)/2 for every T (count the two possible literal lifts at slope 2 and its reflection; at the midpoint the centered literal lift contributes min(T,p−1−T), the shifted lift |T−(p−1)/2|). Thus on the three corresponding complementary fibers the necessary scalar equations are

    R_l(0)−R_l(1)=2c δ0,
    2 R_l(v_diag)=R_l(0)+R_l(1).                         (7)

At the centered target the full prime triangle is constant by the pairing in the outside theorem. Then R'_l and R_l are constant in v on each complete fiber.

### Large D≤k, centered T

For 9≤D≤k, each of the complete fibers 2,−1 has positive complementary unit mass (take i=1 and j the least representative of J−l). Thus the raw diagonals are both positive. Since pD>3k, τ∈[0,k]. At the slope 2 or −1 selected according to whether τ≥k/2 or τ≤k/2, at least floor(k/4) literal pairs occur. The endpoint mean is ≤3k/(2D)+3≤k/6+3. For p≥17, floor(k/4)≥(3p−3)/4>k/6+3, with gap at least (3p−43)/12. Contradiction.

### D>k, centered T, all p≥5

Here D≥k+3, since D odd, k even and D=k+1=3p prohibited. If τ∈[0,k], J=τ; on slope 2 or −1 the preceding literal count ≥floor(k/4)≥3 contradicts endpoint R_l(0)≤2, since the j=τ interval has no positive solution i<D and the other two intervals each have at most one.

If τ is outside [0,k] and 2≤J≤k−2, both complete slopes 2 and −1 have positive raw diagonal by i=1 complementary witnesses. The former can only use literal lift J+D and the latter only J−D, since J cannot match the active target; these lifts are distinct mod p. If J=0 or 1 use slope −1 alone, whose only possible lift is J. If J=k−1 or k use slope 2 alone with only J. Both cases contradict positive mass.

If J>k, use i0=k/2, a positive unit mod p. Define l_+=floor(J/i0), l_−=−ceil((D−J)/i0). Both are complete modulo D; the unit row i0 with remainders between 0 and i0−1 produces positive complementary masses. For l_+, literal sums are positive and ≤k l_+, and k l_+−J≤J<D; only lift J is possible. For l_−, writing m=|l_−|, literal sums are ≤k−2<J and ≥−km, with km+J<2D−J+k<2D; only lift J−D is possible. Since the two positive raw diagonals must both match T mod p, contradiction. This excludes every D>k, without bounding H.

### D=3, centered T: spectator-prime obstruction

A69 forces H=C_3×H' with b_H generating C_3 and t_H=b_H; H' nontrivial because h=3 inadmissible. Choose a prime q≥5 dividing |H'| and a point z of order q. On complete fibers w_l=(l,z), l=0,1,2, admissible i are multiples of q; none are divisible by p since pq>k. Put M=floor(k/q), so 0<M<p. Each row's complementary count differs by at most one between any two l. Their masses S'_l are divisible by p by centered raw uniformity, so all three are equal. Summed over the three l each row contributes exactly its length 3p−i: for 3∤i every j selects one l; for 3|i the row length is divisible by 3. At v=0,w_0 the unique CRT j is k/2, hence the raw count is floor(k/(2q))=floor(M/2). Uniformity gives

    3p floor(M/2) = 3p M−q M(M+1)/2.

For M=2u (u>0), cancel u to get q(M+1)=3p. For M=2u+1, cancel u+1 to get qM=3p. Both impossible because q≥5 and q≠p. This closes the only surviving raw order-three resonance.

### Remaining small D and small primes: exact affine certificate

It suffices to check p<17 with all odd 5≤D≤k coprime to p and p≥17 with D=5,7,9 (the last includes the h=9 off-center option). Use (7), with δ0=0 except that D=9 is also tested with δ0=±1,c=2. For all p<101 there are 997 finite profiles, zero satisfying (7). For the unbounded tail p≥101, write p=p0+4D n, 101≤p0<101+4D odd coprime to D, n≥0. There are 232 profiles including all J and the necessary order-three J=1 mod 3 condition when D=9. Compute the six equations as exact affine integer pairs (coefficient of n, constant). Endpoint counts are interval counts in one residue modulo D. For diagonal slope 2, sum over s=T+a p congruent J mod D the nonnegative length of [max(1,s−k),floor(s/2)]. For −1 use [max(1,−s),floor((k−s)/2)]. For the midpoint use s=2T+a p congruent 2J mod D and count positive i of parity s up to min(s,2k−s), namely max(0,floor((min(s,2k−s)+(s mod 2))/2)). These are exact full raw counts. The finite loop ranges a=−1..6, −4..3, −2..6 respectively cover all possible literal sums.

The [resonance checker](../sims/second_band_resonance43.py) verifies every floor/modulus slope is divisible by its divisor, and every max/min branch is stable for ALL n≥0. It rejects unstable branches, rather than extrapolating. No affine system has a common nonnegative integer root. There are also 696 integer replays of the affine equations and 2,700 direct literal endpoint/diagonal audits. Thus no prime cutoff is used. Twelve scalar theorems in [Lean](../sims/SecondBandPrimitive43.lean), run on 4.36.0-rc2, pass with only standard axioms (propext, Quot.sound, Classical.choice); the group/character arguments and the affine certificate are not fully formalized in Lean.

This completes the primitive active-direction theorem. Combined with the preceding rank and outside-target exclusions, the sole second-band frontier is prime A=C_p with b_A=t_A=0, b_H≠0, t_H∈<b_H>. The new proof does not claim that zero-data case, an additional original-problem solution, or external priority.
