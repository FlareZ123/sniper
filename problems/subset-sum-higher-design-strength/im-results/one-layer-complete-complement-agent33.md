# Complete first-band mixed-primary two-deletion singleton exclusion: nonzero complementary direction

Agent 33, 2026-12-11. Author-level companion to [the rank/interior theorem](one-layer-rank-interior-agent33.md) and [the nonzero-active-data extension](one-layer-nonzero-active-agent33.md). No additional original-problem count.

**Theorem.** Let G=A×H be a finite abelian odd-order mixed-prime group, where A is its nontrivial p-primary component and H is prime to p. Delete 0 and b=(b_A,b_H), with b_H nonzero, prescribe t, and assume p<k≤2p, 2≤k≤(|G|−3)/2. The singleton incidences of k-subsets of G minus {0,b} with sum t cannot be constant (even without assuming positivity). Together with the A81 high-prime boundary theorem, the exclusion holds throughout 2≤k≤2p. This closes the whole nonzero complementary-direction first band, regardless of ranks, exponents, the order of b_H, and whether t is in its generated subgroup.

The new argument closes the previously remaining zero-active-data case. The finite tail is an exhaustive integer certificate for p≤511, not an extrapolation. For p≥512 the proof uses coset mass separation, exact binomial identities, a cyclotomic integer lattice lemma, a two-root geometric lemma, and a proper-prime-power layer induction. The rank-one prime-order quotient-one case uses the prior complete odd cyclic semiprime singleton exclusion (distinct primes ≥5).

## 1. Reduction and exact formulas

By [A81's outside-target theorem](one-layer-outside-agent81.md) and the [preceding A33 theorem](one-layer-nonzero-active-agent33.md) (exact blob 352a154ebc7af872bab0b908dbc451e293faf404), it suffices to take A=F_p^d, d=1 or 2, b_A=t_A=0, t_H=J b_H, D=ord b_H<k. Write P=p^d, α=P/p, r=k−p, M=r(r+1)/2−[r=p], B=<b_H>. In the notation of that theorem, uniformity implies

    S'(w)=αM=:C0,   w∈H minus {0,b_H},                    (1)

where S'(w) counts i≥1,j≥0, i+j≤k, p not dividing i, i w+j b_H=t_H. Let U(w) be the unrestricted raw count and Q(w)=U(w)−S'(w) the singular-row count. Thus Q has one contribution at (t_H−j b_H)/p for every j=0,...,r, and if r=p a further contribution at t_H/(2p).

For any fixed nonzero v∈A every (v,w) is an allowed point. In the signed singleton character expansion, the zero-numerator layer of all characters gives Q(w): exactly the rows with p|i can hit the zero active coordinate target. The positive-numerator layers of pure A characters are constant in w. Characters nontrivial on both factors have order at least 3p>k, hence have no positive layer. The pure H layers therefore give, modulo constants in w, the signed incidence function

    F(w)=Q(w)+(1/(P|H|)) Σ_{ψ≠1 in H^*}
          Σ_{s≥1, s ord(ψ)<k} (-1)^s binom(P|H|/ord(ψ),s)
          Σ_{i≥1,j≥0,i+j≤k−s ord(ψ)} ψ(iw+j b_H−t_H).     (2)

This follows by expanding the three denominator factors in the forced-point generating function, using the odd-order identity ∏_{g∈G}(1+z χ(g))=(1+z^{ord χ})^{|G|/ord χ}. Every summand has common sign (-1)^{k−1} after extracting (-1)^s; the constant layer is exact character orthogonality. Thus (1) and constancy of (2) are necessary independently of positivity.

First dispose of r=p for p≥512. The rank-two inequality M<p from the preceding theorem rules out d=2. For d=1 and D=3, every complete S' is at least Σ_{m=1}^{2p} floor(m/3)−floor((p+1)/3) ≥ (2p²−4p−1)/3 > M, because p²−11p+4>0. For D≥5 the upper bound Σ_{m=1}^{2p} ceil(m/5) ≤ (2p²+9p)/5 < M, because p²−13p−10>0. These bounds include the omitted singular length-one row correctly (its floor is zero, and including it in the upper bound only weakens the bound). Hence r<p in the analytic range. Now Q on B has total r+1 and is a consecutive interval of point masses with invertible step −1/p; outside B it is zero.

## 2. A coset-mass argument forces H=B for k≥144

Set T=Σ_{1≤i≤k,p∤i}(k−i+1)=k(k+1)/2−(r+1)−[r=p]. Suppose H has a coset w0+B of order e≥3 in H/B. A row i can contribute on that coset only if e|i. Let T_e=Σ_{i≥1,e|i,i≤k}(k−i+1), without the p restriction, so T_e≤(k+1)^2/(2e)≤(k+1)^2/6 by the integral of the decreasing positive-part linear function. Therefore

    T−T_e ≥ k²/3−5k/6−13/6.                             (3)

On a complete point in B every unit row of length m contributes between floor(m/D) and ceil(m/D). On an outside point only rows divisible by e may contribute, with the same upper bound. Equation (1) gives T−T_e≤D(k+k/e)≤4kD/3. If D≤k/8 and k≥144 this contradicts (3).

If D>k/8, both endpoint masses S'(0),S'(b_H) are bounded above by T/D+k<5k+4. On summing a row over B, its count is g times the number of j in the row's interval in one residue modulo g=gcd(i,D), hence differs from its length by less than g. The same holds for any contributing row on the outside coset, with a shifted residue. The total error on either coset is at most Σ_{i=1}^k gcd(i,D)≤k τ(D), by gcd(i,D)=Σ_{a|gcd(i,D)} φ(a). Here τ(D)≤√D+1, by pairing the odd divisors at √D. Summing (1) over the complete points in B and over the outside coset gives

    T−kτ(D) ≤ D C0+10k+8,
    D C0 ≤ T_e+kτ(D).

Consequently T−T_e≤2k√k+12k+8. For k≥144, √k≤k/12, and (3) is strictly larger than this bound (divide by k and use k/6≥24). Contradiction. Thus H=B. This establishes the assertion for every p≥512, and the bounded certificate below also treats arbitrary H for smaller primes.

Normalize B=C_D, b_H=1, t_H=J∈[0,D−1], and identify w with l∈C_D. Write c_i=S'(i)−C0 for i=0,1. Equation (1) says that at every nontrivial character η, with the Fourier convention using η(l) inverse,

    S'hat(η)=c_0+c_1 η(1)^(-1).                           (4)

## 3. Exact weighted triangular Fourier identity

For e|D, e>1, let L=floor(k/e), t=k mod e and m=PD/e. On C_e define the two integer vectors

    P_t(l)=#{1≤i≤t, gcd(i,e)=1, 0≤j≤t−i: i l+j=J mod e},
    V_t(l)=#{1≤i≤e−2−t, gcd(i,e)=1, 0≤j≤e−2−t−i:
                                     i l+j=e−1−J mod e},

with the second zero for a negative upper bound. For a character η of exact order e, the order-e part of the unweighted raw Fourier sum is

    (L+1) P_t-hat − L V_t-hat.                            (5)

Indeed only unit i modulo e can support η from a character ψ of order e, and ψ is uniquely η^{i^{-1}}. Full j-periods vanish. Writing i=i0+ae, the residues i0≤t have L+1 remaining copies of their short triangle; for i0>t use the complement of the j interval and reflect i0→e−i0, j→e−1−j to get L copies of the negative complementary triangle. For size k−se replace L by L−s. Summing these copies with weights (-1)^s binom(m,s) gives the all-layer order-e Fourier contribution

    W_e-hat=B_e P_t-hat + C_e V_t-hat,
    B_e=(-1)^L binom(m−2,L),  C_e=(-1)^L binom(m−2,L−1).  (6)

The signed sums are the coefficients of (1−z)^m/(1−z)^2; this proves (6) including the endpoint t=e−1. When e=D there are no higher supporting character orders, so (2), (4), (5) give, with ζ a primitive Dth root, hats evaluated at η(1)=ζ, L=floor(k/D), m=P, B=B_D,C=C_D and E=c_0+c_1 ζ^{-1},

    (L+1) P_t-hat − L V_t-hat = E+Qhat,
    B P_t-hat + C V_t-hat = E−(P−1) Qhat.                 (7)

These equations hold at every primitive conjugate. For other e the order-e positive layer equals W_e-hat minus (5), and the rest of (2) consists of the positive layers of character orders f>e divisible by e.

## 4. A geometric two-root lemma

Let D odd, gcd(p,D)=1, and Q(l)=#{0≤j≤r: p l+j=J mod D}. If at a primitive Dth root ζ

    Qhat = ζ^{-cJ} Σ_{j=0}^r ζ^{cj} = a+b ζ^{-1},        (8)

where c=p^{-1} mod D and a,b are integers, then Q(l) is constant off 0,1, and its deviations at 0,1 are exactly a,b. In particular |a|,|b|≤1. This is stronger than an assertion about just primitive Fourier coefficients.

For D=3 the claim follows directly by subtracting Q(2)(1+ζ^{-1}+ζ^{-2}) and using independence of 1,ζ^{-1}; the counts differ by at most one. For D≥5, replace r+1 by u=(r+1) mod D, since complete periods vanish. Use the normalized real inner product given by the average over primitive conjugates. The average of ζ^h is the normalized Ramanujan sum ρ(h)=μ(D/gcd(D,h))/φ(D/gcd(D,h)). For h nonzero modulo D its value is between −1/2 and 1/8; a negative value other than −1/2 is at least −1/4. In particular −1/4≤ρ(1)≤1/8. Multiplying (8) by 1−ζ^c, the two vectors 1−ζ^c and ζ^{-1}(1−ζ^c) have common squared norm A=2−2ρ(1)≥7/4 and inner product B0=2ρ(1)−ρ(1+c)−ρ(1−c). If c≡±1, B0=−A/2. Otherwise at most one of ρ(1+c),ρ(1−c) can be −1/2 (else D/3 divides 2), so −3/4≤B0≤1. In either case A−|B0|≥3/4. The squared norm of the right geometric difference ζ^{-cJ}(1−ζ^{cu}) is at most 3. Thus a²+b²≤4. A coefficient ±2 with other zero is impossible, by choosing the primitive conjugate where ζ^c has exponent (D−1)/2 and hence |1−ζ^c|>1, while |1−ζ^{cu}|≤2. Thus a,b∈{−1,0,1}.

At the conjugate with ζ^c→ζ, the modulus of the geometric sum is |sin(πu/D)|/sin(π/D)≤2. For 3≤u≤D−3 this is >2, since sin(3π/D)/sin(π/D)=3−4sin²(π/D)>2 for D≥7. Hence u is 0,1,2,D−2,D−1 (the same list exhausts D=5). For u=0 independence gives a=b=0. For u=1,D−1 the modulus is one at every primitive conjugate; exactly one coefficient is nonzero, since |1±ζ^{-1}|≠1 for odd D≥5. Comparing phases, the coefficient is +1 for a residual singleton and −1 for a missing singleton (−1 is not a Dth root); it is at its actual residue 0 or 1. For u=2,D−2 both coefficients must be nonzero by the modulus at ζ^c→ζ. Opposite signs would require cos(2πc/D)=−cos(2π/D), impossible for odd D; equal signs force c≡±1. The geometric pair (or missing pair) is then a phase times 1+ζ^{-1}, so phase comparison forces exactly the two holes, with signs +,+ or −,− respectively. Thus the literal point-mass deviations are those in (8).

We also use an integral basis fact: Z[ζ] has a basis containing 1,ζ^{-1} in which every root ζ^j has all coordinates in {−1,0,1}. Factor D into prime powers q^a. By CRT choose primitive local roots ζ_q of orders q^a whose product is ζ^{-1}. The products of ζ_q^{u_q} with 0≤u_q<φ(q^a) form a basis: they span every power of ζ because each local power can be reduced using Φ_{q^a}=1+X^{q^{a−1}}+...+X^{(q−1)q^{a−1}}, with coefficients 0,±1, and there are exactly φ(D) products. Independence follows from the cyclotomic degree. All root expansions have the asserted coefficients, and both indicated products are basis elements. In this basis every coordinate of Qhat is bounded by r+1 in absolute value. No assertion about a special power basis for general composite D is required.

## 5. High complementary quotient (rank one L≥4, rank two L≥3)

From the preceding theorem, each S' and C0 is <p² (for p≥512 directly Σ ceil(m/D)≤Σ ceil(m/3)<p²), so |c_i|<p². By reduced k, L≤(P−1)/2. Put g=gcd(|B|,|C|). The ratio of adjacent binomials gives

    g=binom(P−1,L) gcd(P−1,L)/(P−1).

The left side of the second equation of (7) divided by g is a cyclotomic integer. The right side in every primitive conjugate has absolute value <2p²+(P−1)p. For rank one and L≥4, g≥(p−2)(p−3)(p−4)/24>3p² for p≥512. For rank two and L≥3, g≥(P−2)(P−3)/6>(P−1)p+2p². Therefore this cyclotomic integer has all conjugate moduli <1 and must vanish by its integral norm. Thus

    (P−1)Qhat = c_0+c_1 ζ^{-1}.

The integral basis above gives c_0=(P−1)a,c_1=(P−1)b, with integral a,b. The geometric lemma now gives

    Q(l)=m0+a [l=0]+b [l=1]                              (9)

for an integer m0. For rank two, C0=pM with 0<M<p, and S'(0),S'(1)<P, so |c_i|<P−1. Hence a=b=0.

For both ranks, the raw count U=S'+Q has value C0+m0 off the holes and deviations P a,P b at the holes. At the holes the literal formula is

    U(0)=Σ_{s∈S}(k−s), U(1)=Σ_{s∈S}s,
    S={s∈[0,k]:s=J mod D}.

Writing N0=|S| and δ=first(S)−(k−last(S)), their difference is N0 δ, with |δ|≤D−1. For rank one L≥4, N0≤floor(2p/3)+1<p and D≤k/4<p, so p|N0 δ implies δ=0, hence a=b. In rank two a=b=0 already. Therefore U(0)=U(1)=N0 k/2. With t=k mod D, equality forces either t even, J=t/2,N0=L+1, or t odd,J=(D+t)/2,N0=L. In both cases 2J=k mod D. The midpoint l=(D+1)/2 has literal count

    U(mid)=ceil(k/2)+2 Σ_{j=1}^L ceil((k−jD)/2).

Indeed the integer i+2j in the original triangle equals a number k+hD, and the positive i values have that number's parity up to min(k+hD,k−hD). Substitution gives the exact difference

    2(U(mid)−U(0)) = L(t−D+1)       if t is even,
                     (L+1)(t+1)     if t is odd.          (10)

The left side is −2P a. In rank one L,L+1,D<p, so divisibility by p forces t=D−1 and a=0 (the odd case is impossible). In rank two the left side is zero and forces the same residue. Thus a=b=0 and Q is constant, implying D|r+1. Also D|k+1 by t=D−1, so D|p, contrary to D>1 and gcd(D,p)=1.

## 6. Low complementary quotient L≤3: L=2,3

From (1), C0≤Σ_{m=1}^k ceil(m/D)≤(L+1)k≤8p; hence r²≤16p and r≤p/5 for p≥512. Also D>k/(L+1)≥p/4, so r+1<D−2 and r+1<p−2. For rank one r≥2, since each complete point gets at least one pair from each of the two unit rows i=1,2 (D<k). For rank two and L=1 or 2, the bound Σ ceil(m/D)=k+Σ_{j=1}^L(k−jD)<2k<3p (for L=1 the same strict inequality is immediate). Thus M=1 and r=1.

Eliminating V_t-hat from (7) using LB+(L+1)C=P C gives

    P C P_t-hat = (L+C) E + (C−L(P−1))Qhat.              (11)

For L=2, C=P−2, and this simplifies to

    (P−2)P_t-hat = E−Qhat.

All integral basis coordinates other than 1,ζ^{-1} of Qhat are divisible by P−2 and have absolute value at most r+1<P−2. Thus Qhat belongs to the two-root span. For rank one and L=3, C=−(p−2)(p−3)/2. The corresponding off-span coordinates of (11) imply C|3(p−1)q_j, hence |C|/gcd(|C|,3(p−1)) divides q_j. The gcd is at most 6: modulo p−1 the product (p−2)(p−3)/2 has gcd at most 2 with p−1, as is seen by putting p−1=2h and reducing to gcd(2h,h−1). Thus the divisor is >p for p≥512, again forcing the off-span coordinates to vanish. Rank-two L≥3 was covered in Section 5.

In rank one the geometric lemma contradicts 3≤r+1<D−2: there are too many residual point masses to occupy only the holes, and too few to be a complement of the holes. For rank two L=2, r=1, |E|≤2k (each c_i is the difference of two raw counts, with per-row oscillation at most one), |Qhat|≤2. Therefore every conjugate of P_t-hat has modulus ≤(2k+2)/(P−2)<1; the integral norm forces P_t-hat=0. Now Qhat=E. The geometric lemma implies c_0=c_1=1 and Q is supported exactly at the holes. Thus U has equal hole deviations 2 relative to its common value p on complete points. Since Q consists of the two masses at J/p,(J−1)/p, one must have p≡±1 mod D. If p≡−1 then D|k=p+1 and k=2D, t=0. If p≡1 then D|k−2 and k=2D+2, t=2 (k−2 is even, D odd, 2D≤k<3D). In either case (10), with L=2 and left side −4, forces D=3 or 5, contradicting D>p/4. This excludes every L=2,3.

## 7. Quotient one: proper prime-power layer alignment

It remains L=floor(k/D)=1, D<k<2D, p≥512, r≤p/5. For each proper prime-power divisor e=q^a of D we prove

    e | k+1,     2J=k mod e.                             (12)

Induct on a for each q. Put d=e/q, h=D/e≥3 (odd), m=Ph, and now L_e=floor(k/e)∈[h,2h−1], t=k mod e. For a=1 take d=1 (lower alignment vacuous). For a≥2 induction gives t+1=d u with 1≤u≤q, and J mod d=(d−1)/2.

First show a primitive discrepancy in P_t of Section 3 unless e is aligned or e is prime and t=0. For prime e, a vector with all primitive Fourier coefficients zero is constant; total t(t+1)/2 precludes that for 1≤t≤e−2, while t=e−1 gives equality of endpoint values only at J=(e−1)/2 mod e. For a≥2, vanishing of every primitive Fourier coefficient means periodicity modulo d. Let A0=d−d/q. Sum P_t over the q lifts of l=0 mod d. Each unit i gives exactly one lift per admissible j satisfying j=J mod d. The j's are (d−1)/2+d v for v=0,...,u−1, and the number of allowed unit i for each j is A0(u−v−1/2), because d is divisible by q and the number of units up to (d−1)/2 is A0/2. Thus the sum over lifts is A0 u²/2. If J mod e is outside [0,t], P_t(0)=0, impossible under periodicity. Otherwise J=(d−1)/2+d v for some 0≤v≤u−1, and P_t(0)=A0(u−v−1/2). Periodicity requires q(2u−2v−1)=u². Since q is prime this forces u=q and v=(q−1)/2, exactly (12). This proves the claimed discrepancy. For prime e and t=0, P_t=0 but V_t is nonconstant by its total (e−2)(e−1)/2 not divisible by e.

Let B_e,C_e be as in (6). Their magnitude ratio is

    |B_e/C_e|=(m−1−L_e)/L_e ≥ (5/6) h e−4/3 ≥2e,

using k≤6p/5, P≥p, h≥3 and e≥3. Every value of P_t,V_t is at most e (at most one j per i). Thus a nonzero integer difference of P_t between two points of a d-fiber gives a difference of W_e=B_e P_t+C_e V_t of absolute value at least |B_e|/2. Fourier inversion on C_e, noting that nonprimitive characters factor modulo d, implies some primitive coefficient has modulus at least |B_e|/4. In the special prime t=0 case the analogous bound is |C_e|/2.

We bound the other terms in the exact necessary Fourier equation from (2). The unweighted order-e contribution (5) has absolute value ≤k(k+1)/2. Also P|Qhat(η)|≤P(r+1), so the combined raw error is <P² for p≥512: k≤6p/5 and r≤p/5 give ≤0.92 P²+1.6P<P².

For a higher supporting order f=e a (a|h,a≥3) and layer s≥1, let K=k−sf>0. A character ψ of order f satisfying ψ^i=η needs a|i, and for fixed i there are at most a such characters (gcd(i,f)=a is necessary). Its absolute contribution, summed over i and j, is bounded by

    binom(m/a,s) a Σ_{1≤i≤K,a|i}(K−i+1)
       ≤ binom(m/a,s) K(K+1)/2.

The last inequality follows by grouping the decreasing integer row lengths into blocks of a. If L_e=3,4,5, then h=3 or 5 and only f=D supports a higher order; only s=1 contributes, and K=k−D<k/2≤3p/5. The higher error is <P³/5, so with the raw error the total is <P³/4. But |B_e|≥binom(3P−2,3)>P³ (each factor is ≥2P). For prime t=0, L_e>h, since otherwise k=D; therefore L_e≥4, and |C_e| also ≥binom(3P−2,3)>P³. Both lower bounds strictly contradict the error.

For L_e≥6 put b0=floor(L_e/3), n1=floor(m/3), n2=m−2−n1, H0=binom(n1,b0). Every higher binomial is ≤H0 by row/index monotonicity below the middle (b0<2h/3 and P≥512). The total number of (a,s) pairs is ≤h L_e/3<h². Hence total higher error <P² h² H0 and with raw error <2m² H0. By Vandermonde,

    |B_e|≥H0 binom(n2,L_e−b0)≥H0 m^4/384,
    |C_e|≥H0 binom(n2,L_e−1−b0)≥H0 m³/48.

The indices are respectively ≥4 and ≥3, at most 2h, below the middle; n2−3≥m/2. Both |B_e|/4 and |C_e|/2 exceed 2m² H0 since m≥3P≥1536. Again contradiction. Thus the primitive discrepancy is impossible and (12) holds for each proper prime-power divisor, completing the induction. This proof includes e=3 and prime-power moduli of arbitrary height.

## 8. Quotient one: finishing the top layer

At e=D, L=1 in (7) gives

    Qhat=P_t-hat                                         (13)

for every primitive Dth root. If D has two distinct prime divisors, all its maximal prime powers are proper, so (12) forces D|k+1 and J=(D−1)/2. Thus t=D−1. The raw vector P_t is constant by pairing the unit i and D−i, whose j residues sum to D−1 and of which exactly one lies in its permitted interval. Consequently Qhat=0; the geometric sum (8) implies D|r+1, contrary to r+1<D−2.

If D=q^a with a≥2, put d=D/q. By (12), d|k+1 and J=(d−1)/2 mod d. Here t+1=d u. Equation (13) means the integer vector P_t−Q is periodic modulo d (all its nonprimitive frequencies factor modulo d). Summing P_t over the q lifts of any l mod d counts the unit-i triangle modulo d. This total is independent of l: group i by its unit residue i0 in [1,d−1]; full j-periods are constant, and the residual j intervals for i0,d−i0 are complementary at the centered target, as in the preceding pairing. On the other hand the sum of Q on this fiber is s_l=#{0≤j≤r: j=J−p l mod d}. Periodicity of P_t−Q implies each s_l congruent to that same P_t total modulo q. The s_l differ by at most one because they are interval residue counts. Thus all s_l equal, giving d|r+1. As d|k+1, this forces d|p, impossible.

Finally let D be prime. In rank one G=C_(pD) and both primes are ≥5 (since D>k/2 and p≥512). The already established complete semiprime singleton exclusion applies. Explicit dependencies are A67 [smaller-order theorem](prime-order-inside-agent67.md), A109 [comparable quotient one](comparable-semiprime-singleton-agent109.md), and A67 [noncomparable quotient one](noncomparable-singleton-agent67.md), which together cover the present inside-target prime-order direction for all ratios.

For rank two, r=1 as proved in Section 6, Q has two distinct masses, and (13) on the prime field implies P_t=c+Q for an integer c. If J>t both P_t endpoints are zero, so c≤0; nonnegativity at a point outside the two masses gives c≥0. But total t(t+1)/2=2 is impossible. Otherwise P_t(0)+P_t(1)=t. Put s=Q(0)+Q(1)∈{0,1,2}; then 2c=t−s. Summing over the field yields

    D(t−s)=t(t+1)−4.

If s=0 this contradicts t≤D−1. If s=1, t odd; t=1 is impossible, and t−1|2 by division, leaving t=3,D=4. If s=2, t even; t=2 impossible, and t−2|2 leaves t=4,D=8. Neither D is odd. This finishes quotient one, and hence the analytic theorem for p≥512.

## 9. Exhaustive bounded remainder, independently of H's order

The [exact C++ certificate](../sims/zero_active33.cpp) exhausts p prime ≤511, 1≤r≤p, 3≤D<k odd and coprime to p, all J∈[0,D−1], and α∈{1,p}. The per-row lower and upper bounds are exact sums of floor(m/D),ceil(m/D) with the singular rows removed, so a failed bound is a rigorous exclusion. The diagonal tests at l=2,−1,midpoint use integer interval formulas (with a separate deterministic direct-loop audit), followed by every complete l in C_D. Nine raw survivors remain. For any outside coset, its point count is bounded by Σ_{i=3,6,...≤k}ceil((k−i+1)/D), since its order is an odd e≥3 and replacing i=e j by 3j only increases each row and the number of rows. All nine targets strictly exceed this bound, so H=B for each survivor, without any bound on |H|. For H=B, the certificate directly compares (2) at l=0 and another l, multiplying by PD and summing exact Ramanujan sums c_e(i l+j−J) over character orders e|D,e>1, with arbitrary-precision integer binomials. Each contrast is nonzero. Exact run:

    24,441 independent interval/direct count checks
    37,838,777 bounded target profiles
    31,627 diagonal survivors
    9 full raw survivors
    9 outside-coset exclusions and 9 exact character-moment exclusions
    zero survivors.

The preceding analytic bounds and this exhaustive remainder establish the stated nonzero complementary-direction theorem. The work is author-level, with independent review and external novelty assessment pending. The zero complementary-direction and zero complementary-target case is not asserted by this theorem; it is a separate orientation of the first band. No extra original-problem count.
