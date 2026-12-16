# Independent top-socle obstruction with a sharper mod-p² sieve (A69)

2026-12-10; issue #4276. Independent derivation under the A69 lease, concurrent with A81's top-socle completion (frozen proof ed034420d37ac78b8931429a63dc23aa148170c7, commit 2710b1725f5d0ee5c29051d8ea853be9490023d7). This is an independent mathematical ACCEPT of the stated companion theorem via a stronger necessary congruence and separate finite certificate. It is not a new original-problem count, an exact replay of A81's implementation, or an external priority clearance.

## Theorem

Let G=C_{p^E} × B, p odd prime, E≥2, B nontrivial of exponent <p^E. Suppose a generates H=p^{E−1}G (order p), delete ±a, and prescribe x=Xa. At every size 2≤k≤|G|−4 the singleton incidences on G\{±a} are nonconstant, even without requiring positivity. Complementation negates x and reduces to k≤(n−3)/2. Write n=ph, h=p^H0, P=p^E and μ=n/P≥p.

## 1. Character expansion and the cross-slice congruence

For a subgroup L write T_L(K;x;y;a) for the number of t≥1,i,j≥0, t+i+j=K, ty+(i−j)a−x∈L; it is zero for K≤0. For a character of exact order Q, the full subset generating product is (1+z^Q)^{n/Q}. Removing ±a and forcing y introduces three inverse linear factors. Orthogonality, with D_j=|G/p^jG|, gives the nonconstant part of n(−1)^{k−1}N_y as

    F(y)=Σ_{j=1}^E Σ_{l≥0}(−1)^l binom(n/p^j,l)
        [D_j T_{p^jG}(k−p^jl)−D_{j−1}T_{p^{j−1}G}(k−p^jl)].

The trivial character is constant. For k<p the l=0 terms telescope. Each t is invertible, so the exact raw triangle summed over y has mass k(k+1)/2. Deleted points jointly account for either 0 or k (phase (k−2j)a is injective for 0≤j≤k); hence the allowed sum is positive and less than n−2. This excludes uniformity.

Choose c∈p^{E−2}G with pc=a and restrict y=Yc. Orders ≤p^{E−2} are constant. D_{E−1}=h, D_E=n. Up to constants F/h is

    p Σ_l(−1)^l binom(μ,l) T_{p²}(k−Pl,pX;Y,p)
    + Σ_l(−1)^l binom(pμ,l) T_p(k−(P/p)l,0;Y,0)
    − Σ_l(−1)^l binom(μ,l) T_p(k−Pl,0;Y,0),

where subscripts in this expression denote congruence mod p² or p.

**New cross-class reduction:** in Z[z],

    (1−z)^{pμ} ≡ (1−z^p)^μ (mod p²).

Indeed (1−z)^p=(1−z^p)+pR; raising to μ makes the linear perturbation divisible by p² since p|μ, and all higher terms are divisible by p². Thus the last two sums agree modulo p², including their truncations (indices l divisible by p correspond to identical shifted sizes). The top sum after division by p reduces modulo p to its unshifted term, by (1−z)^μ≡1−z^μ (mod p) and k<Pμ=n. Consequently uniformity requires

    T_{p²}(k,pX;Y,p) constant mod p for ALL Y≠±p mod p².

This is stronger than separate exact constancy on units and multiples of p: it also compares those two classes.

## 2. Exact residue sieve

Write k=ps+r, 0≤r<p, s≥1. Put A_r={X−r+2j mod p:0≤j≤r}. For multiples Y=pZ, Z≠±1, and units Y respectively the raw counts are

    T_{p²}(ps+r,pX;pZ,p) = [ps²+s(2r+1)]/2 + A0(Z),
    T_{p²}(ps+r,pX;Y,p) = s(s−1)/2+C_Y(s),

where A0 is the prime raw triangle of size r at X and C_Y(s)=#{1≤v≤s:vY∈A_r}. For the first identity split t into units and multiples of p. Unit residue triples have carries D=0,1,2 with A0+A1+A2=p−1 and A0−A2=r+δ−(p−1)/2 by summing the affine permutations of i,j residues; δ=1 iff 0∉A_r. Count lifts binom(s−D+2,2), add s(s−1)/2+s(1−δ) from multiples of p. For units Y, t=pv is necessary; the possible i,j produce s−v plus the indicated membership. Both formulas hold at s=0.

Congruent A0 values (range 0..p−1) are equal; so are A2. Reflection identifies A2 with the triangle at size p−2−r and −X. Use prime-triangle rigidity (A81 frozen cyclic intermediate theorem a2ccdb88ec52a1bc5e28acaa6866f16478b4169a, §3): nonconstancy for sizes 2..(p−3)/2, size one constant iff X=±1 for p≥5. Thus r∈{0,1,p−3,p−2,p−1} for p≥5, with X=±1 in the two interior exceptional cases. For p=3 use only 0,p−2,p−1. The C_Y differences are bounded by p−1 because complete p-periods cancel; congruence therefore implies exact constancy. Let u=s mod p, S=floor(s/p) mod p, e denote u=0 or p−1, and I=1_{u=p−1}. The cross-class congruence is

    −u²+2u(r+1)+2A0−2C ≡ 0 (mod p).

Its explicit sieve is:

| r | X | additional condition | A0 | C mod p |
|---|---|---|---|---|
|0|0|none|0|S|
|0|nonzero|e|0|S+I|
|1 (p≥5)|±1|e|0|2S+I|
|p−3 (p≥5)|±1|e|(p−3)/2|(p−2)S+u−I|
|p−2|0|none|(p−1)/2|(p−1)S+u|
|p−2|nonzero|e|(p−3)/2|(p−1)S+u−I|
|p−1|any|u=p−1|irrelevant|irrelevant|

These are obtained by counting the complete periods and the remaining unit interval: when A_r contains precisely one nonzero element or omits precisely one nonzero element, constancy forces e. In the last row the congruence is −(u+1)²=0. The carry reflection gives the displayed A0 at p−3,p−2,p−1. In particular at s=1 the only survivor is p=3,r=1,X=0. If E≥3 then k=4<P/p and the two lower sums cancel exactly, whereas the unshifted raw cross-class difference is positive. For E=2 the difference F/h for k=4 is 9−h (raw difference 3, signed order-p correction −h); only h=9 remains.

## 3. Fourier domination

Translate holes to 0,b=2a and target x'=x+ka; both are in pG. For a nontrivial character α the unnormalized extended singleton Fourier moment is

    S(α)=[z^(k−1)] Σ_χ χ(−x') (1+z^Q)^(n/Q)
        /[(1+z)(1+χ(b)z)] Σ_y α(y)χ(y)/(1+χ(y)z).

Uniformity outside the two holes forces S(α)=c0+c1α(b) for real constants. Take η order p supported on a nonmaximal cyclic factor of exponent p^f, where f≤f*=min(E−1,H0+1−E); η(b)=1. Take γ of order P with γ(b)=exp(2πi/p). Projection perpendicular to γ(b)−1 yields |S(η)|≤sec(π/p)|S(γ)|≤2|S(γ)|.

The inner sum contributes n(−z)^{i−1}/(1+z^Q) exactly when iχ=−α in the additive dual, 1≤i<Q. For η, the order-p contribution divided by n has absolute value |V|, where

    b0=r(r+1)/2, b2=(p−2−r)(p−1−r)/2,
    b1=p(p−1)−b0−b2,
    V=b0 binom(h−3,s)−b1 binom(h−3,s−1)+b2 binom(h−3,s−2).

Indeed each unit i determines one order-p χ, its phases on b,x' trivial. The p(p−1) residue triples have carry-zero and carry-two counts b0,b2; free lifts convolve the signed binomial with (1−Z)^−3, leaving row h−3. Write B0=binom(h−3,s−1)>0. Then

    L=V/B0=(h−2)(b0/s+b2/(h−1−s))−p(p−1).

For r=0, L<−2(p−1). For r=p−2 or p−1, equality L=0 would make respectively (p−2)(h−2) or h−2 even. For r=1,p−3 the doubled numerator mod p is −2(r+1)(2s−r), nonzero by e. Hence |V|>4 B0/h² (integer numerator, s(h−1−s)<h²/4).

For Q≥p², m=n/Q≥p, the remaining coefficient of (1+z^Q)^(m−1)/[(1+z)(1+χ(b)z)] at D≥0 has absolute value at most

    C_Q(D)=min(Q,D+1) binom(m−2,floor(D/Q)),

zero for D<0. With distinct linear factors, divide one 1+z^Q factor, yielding a degree Q−2 polynomial with coefficients bounded by the geometric convolution. With identical factors divide two 1+z^Q factors; squared alternating length-Q polynomial has two possible residues of opposite sign, bounded by Q times the larger adjacent binomial, itself bounded by Pascal's identity by the displayed row. For D<Q the direct coefficient bound D+1 applies.

For η the index i=uQ/p (1≤u<p), and j=log_p Q≤f because projecting onto its chosen nonmaximal factor otherwise kills that factor. For each i there are ≤μQ/p supporting χ by bounding the kernel on the unique maximal factor. For γ only Q=P and unit i occur, at most one χ each. Thus the sufficient contradiction is

    |V|>J+2K,
    J=Σ_{j=2}^{f*} μ p^(j−1) Σ_{u=1}^{p−1} C_{p^j}(k−u p^(j−1)),
    K=Σ_{1≤i≤min(k,P−1),p∤i} C_P(k−i).

## 4. Infinite range bounds

Let U=binom(h/p−2,floor(s/p)), R=h−h/p−1, T=s−1−floor(s/p). Row/index monotonicity up to the middle gives C_Q(D)≤min(Q,D+1)U. Vandermonde gives B0/U≥binom(R,T), with 0≤T≤(R−1)/2. The actual higher cohort contributes at most (n−1)kU, while 2K≤k(k+1)U; sum <n²U. Therefore binom(R,T)>p²h⁴/4 suffices.

* p≥5,h≥140,s≥10: T≥7,R−6≥3h/4 and (3h/4)^7/7!>h^5/4≥p²h⁴/4.
* p=3,h≥243,s≥12: T≥7,R−6≥h/2 and (h/2)^7/7!>9h⁴/4.

For p≥13,2≤s≤9 the sieve excludes r=1,p−3,p−1 and permits r=0 only at s=2,X=0. Otherwise r=p−2. Here k<p², so only Q=p² can occur in J; if E=2, J=0, otherwise μ≤h/p². Hence J≤45h and 2K≤100p²≤100h. For r=p−2, L≥(h−2)(p−2)(p−1)/18−p(p−1)>200 (h≥p², h−2≥12p); |V|>200(h−3)>145h. For r=0,s=2 we have J≤(h/p)(p+2)≤2h and 2K≤5h, while |V|>2(p−1)(h−3)>7h.

For p∈{3,5,7,11}, h≥2048, the remaining s≤11 (p=3) or s≤9, k≤109. Then |L|>1 (r=0 bound or L≥(h−2)/s−p(p−1)). At s=2, k<p², J≤3h, 2K≤9p², |L|>4 and 4(h−3)>3h+9p². At s=3,p≥5, k<p², J≤6h, 2K≤16p²≤h, B0≥h²/8>7h. At s=3,p=3,k≤11, all contributing higher degrees D<Q, so J≤hk²/p using the geometric sum of supporting cohorts ≤μpk; 2K≤k(k+1)U and U≤h/p, total ≤hk². B0≥h²/8>121h.

In general J+2K≤(h/p+2)k²U≤(h/2)k²U (E=2 has J=0). At p=3,s=4, T=2,k≤14, B0/U≥binom(R,2)≥h²/8>(h/2)14². All other s≥5 for p=3 or s≥4 for p≥5 give T≥3 and binom(R,3)≥h³/48>(h/2)109².

## 5. Exact finite remainder and independent review

The remaining (p,h,H0) are (3,9,2),(3,27,3),(3,81,4),(3,243,5),(3,729,6),(5,25,2),(5,125,3),(5,625,4),(7,49,2),(7,343,3),(11,121,2),(11,1331,3). Enumerate E=2..H0, s=2..(h−1)/2, k=ps+r≤(ph−3)/2, filter by the cross-class sieve and omit the two proved large-s ranges. There are exactly 452 profiles, 450 strict Fourier margins. The two failures (p,h,H0,E,s,r)=(3,9,2,2,2,0),(3,9,2,2,2,2) reduce to C9×C3, k=6,X=0 and k=8, any X. Include k=4,X=0 from §2. For a=(3,0), x=(3X,0), the character contrast F(0,0)−F(0,1) equals

    27 D0(k,X)+9 Σ_{l=1}^{floor(k/3)} (−1)^l binom(9,l) DA(k−3l),

where D0 counts unit t and 0≤i≤k−t with 2i−(k−t)≡X mod 3; DA(K)=Σ_{1≤t≤K,3∤t}(K−t+1). The values are 27 (k4,X0), −297 (k6,X0), 243 (k8,all X). Direct independent subset DP gives the same unequal incidences. This proves the theorem.

The simultaneous A81 proof uses exact separate constancy on the two classes, a different small-size exclusion s≥max(p,p^(E−2)) except the literal k4 case, and the same restricted-support Fourier method. Combining its small-size proof with our cross-class sieve reduces the finite list to 330 profiles, all strict; no finite Fourier failures. This materially strengthens the necessary arithmetic condition and compresses the finite certificate. I independently checked the analytic structure of the frozen A81 proof and accept its mathematical statement via this separate proof/certificate. The exact A81 finite program was not replayed; no priority assertion.

Reproduction: ../sims/TopSocle69.lean, ../sims/top_socle69.py. Lean 4.36.0-rc2 with warningAsError checks 18 declarations, including exact 452 count, exact two failures, 330 combined count, all 330 strict, and literal small contrast. Eight scalar inequalities are axiom-free; the remaining declarations use only standard Lean axioms. The group-theoretic and infinite-range bridges are analytic, not end-to-end formalized.
