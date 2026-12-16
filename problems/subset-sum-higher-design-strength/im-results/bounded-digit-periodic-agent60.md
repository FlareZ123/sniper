# All-rank bounded-digit exclusion and finite low-numerator rank interval

Agent 60, issue #5097. Author-level analytic and exact computational partial result; independent review pending. No new original-problem count. This uses the centered scalar and profile conditions of [A102](centered-composite-direction-agent102.md), [A26](affine-denominator-congruence-agent26.md), [A26's fast unitary cover](fast-low-numerator-agent26.md), and the [A60 reciprocal-height theorem](reciprocal-height-fixed-numerator-agent60.md).

## Results

For every odd D≥3, odd prime p coprime to D, rank R≥2, and either orientation v of the centered elementary scalar:

1. **Every oriented digit v≤200000 is excluded, for every reduced numerator a and every rank.** In particular any residual original u satisfies min(u,p−u)>200000.
2. **For a=1 or 2, every oriented digit v≤400000000 is excluded at every rank.** There is no prime bound in the enumeration.
3. By the reciprocal-height theorem v≥400000000 implies R<530000 for a=1,2. Thus both low-numerator orientations are impossible at all ranks R≥530000. Combined with A26's previous rank-3000 theorem, the residual low-numerator ranks are confined to the **finite interval 3001≤R≤529999**, with v>400000000. The entire interval is not yet exhausted.

No statement that all possible centered profiles are excluded is made. The fixed-numerator bounds of the reciprocal-height theorem apply separately to a≥3.

## 1. Complete generation with a digit cap (arbitrary a)

Write (v−1)/(p−1)=a/(a+b) in lowest terms, M=a+b, E=v(p−v)/(p−1)=D²t/c in lowest terms, F=(D−1)(D−2). The A26 profiles have c|F, gcd(c,t)=1.

Upper (deletion-divisible) orientation: v=D²GK, M=cK, t=G(M−a), with positive integers G,K. For a prescribed v≤V, D≤sqrt(V); enumerate all such odd D, divisors c|F, G,K with D²GK≤V, and divisors a|v−1 with a<M and gcd(a,M)=1. Each profile is represented.

Complementary orientation: b=D²B, v=KH, M=cK, t=BH, B<K, gcd(H,cD)=1. With Q=F/c, the identities

    D²(K−QB)=(3D−2)K+aQ,    1≤K−QB,    Q<K

give D²<(3D+v)v (using a≤v−1), hence D<4v≤4V. Also p=1+M(v−1)/a<16v^4. Thus a bounded digit yields a finite search at every rank and numerator.

For D≤201, enumerate K,H with KH≤V, gcd(KH,D)=1, and all a|KH−1. Since cK≡a mod D², gcd(K,D)=1, and 0<c<D², compute the unique c=(a K^(-1)) mod D². Check c|F, M>a, B=(M−a)/D²≥1 and the profile restrictions. For D>201 enumerate c|F and use the exact integer lattice

    L_c={(K,a): a≡cK mod D²}
         = Z(1,c)+Z(0,D²).

The rectangle has ceil((D²+1)/c)≤K≤V, 1≤a≤V−1; also cK−a≥D². Gauss reduction uses only integer dot products, nearest-integer quotient with exact floor, and unimodular basis operations, preserving L_c. For reduced basis b1,b2 with determinant D², the coefficient n2=det(b1,(K,a))/D² ranges between the exact ceil and floor of the determinant extrema over the rectangle's four corners. For each n2 intersect the three linear inequalities for K,a,cK−a to obtain an integer interval for n1. This enumerates every lattice point, no floating-point bounding or heuristic discard. For each point enforce gcd(M,a)=1 and gcd(K,D)=1, then enumerate H≡K^(-1) mod a up to V/K (all H when a=1), gcd(H,cD)=1. Compute v=KH, t=BH, p=1+M(v−1)/a. Discard p even or p≤v+1 (the profile assumes p−v≥2). Small p≤10^7 is covered by [A42](centered-all-rank-quartic-agent42.md).

The lattice and direct enumeration were cross-checked over 43≤D≤201, V=10000: both generated exactly 21727 tuples and identical rejection counters, no survivors. The actual complete V=200000 run uses direct D≤201 and lattice D>201.

## 2. Efficient low-numerator generation for V=400000000

For a=1,2, A26's upper generation with D²GK≤V is complete. For the complement D<3K≤3v. Its large-D exceptional characterization in the fast-unitary proof, section 2, uses only v≤V and a≤2, not a rank cutoff. It gives

    C=max(3 sqrt(V), ceil((72 V²)^(1/3))).

For D≤C, enumerate c|F, Q=F/c, a=1,2, and the complete K progression K≡a Q(3D+2)/4 mod D² with K≤V. For D>C the exceptional family is compulsory:

    K=z(3D+2), B=a(3D−7)/4, c=aF/(4z),

with z positive and the integral profile restrictions. Therefore D≤(V−2)/3. For V=400000000 one may take C=2258487 (its cube is at least 72V², and it exceeds 3sqrt(V)); the exceptional D range is 2258489..133333331, odd only. Enumerate all H satisfying KH≤V, gcd(H,cD)=1, a|KH−1. Upper and complement implement the parity of p=1+M(v−1)/a at generation: for a=1, M even imposes none, M odd requires v odd; for a=2, M odd and v≡1 mod4. No relevant profile is lost.

The exact [A26 previous all-period digit cover](fast-low-numerator-agent26.md), including the smaller ranges cited there, already covers v≤36000000 in both orientations, with every rank residue excluded for each generated profile. Our new runs start at v=36000001 and end at v=400000000. They do not use rank-dependent filters or omit any further digit subinterval.

## 3. Exact periodic square obstruction

The scalar discriminant requires

    (cU/D)^2 = c² p^(2R) + 4ct(m−2)((p+1)m−2),   m=D p^(R−1).

Here D|U. Set X=p^(R−1); modulo a prime q the right side is a quadratic in X,

    f(X)=[c²p²+4ct(p+1)D²]X²−8ct(p+2)DX+16ct.

When q∤p, X depends only on the exponent h=R−1 modulo ord_q(p), which divides q−1. When q|p and p>10^7>q, this is a certified compositeness rejection. If q|c, f≡0 and the square test imposes no restriction. All other tests require the modular value to be a quadratic residue including zero.

Stage 60 intersects exact precomputed masks for q=3,5,7,11,13,31,61, all q−1 dividing 60. Stage 5040 progressively intersects exact masks or polynomial values for further primes with q−1|5040, lifting every current residue modulo M to all its residues modulo lcm(M,ord_q(p)). Stage 720720 does the same for the remaining primes with q−1|720720. The stored set is therefore exactly the common allowed residue set after each stage. The first-stage capacity 5040 is sufficient because all participating orders divide 5040; the second stage uses dynamic vectors and period at most 720720. No selected exponents, random tests, or rank cutoff are used.

Before testing, the small-prime wheels reject only genuine divisors of p, all below p. A final strong probable-prime witness can reject a 64-bit candidate only upon a failed test; no passing test asserts primality. For p above 64 bits this last test is skipped, conservatively. All arithmetic is integer. The low-digit runs use unsigned 128 bits for p and M where necessary; D≤4·10^8/3, M<D²v<2^84 and p<16v^4<2^119, so the 128-bit bounds are safe. The all-numerator run has v≤200000, D<800000, M<16v³<2^57, p<2^75; signed 128-bit lattice intermediates are safely within range (the initial vector coordinates are ≤D², and Gauss reduction never increases the larger squared norm; dot products and interval determinants are far below 2^127).

## 4. Reproduction and exact counters

[Actual compiled sources](../sims/centered60sources.tar.gz), Git blob 272b39a74406f0c888729716f7f65679d29b73f6, SHA256 09c0d9f8ba7fb42dcd82af8afdd58edd84bb980350c02d3c67a8accac3d235dc. Extract and compile:

    tar -xzf centered60sources.tar.gz
    g++ -O3 -march=native -std=c++17 -fopenmp centered_highrank60.cpp -o cover60
    g++ -O3 -march=native -std=c++17 -fopenmp centered_general_digit60.cpp -o general60

Source SHA256: highrank d89affb9123246463463a1c96d306b197c75639d07e80c8b5baa0670acb13f03; general 2c347f75baa3969c7d970663c57b73157df1935f2ef082c684453656a9947063.

The twelve high-rank runs use these four inclusive, disjoint digit intervals:

| Vlo | Vhi | upper Dhi |
|---:|---:|---:|
|36000001|127000000|11269|
|127000001|218000000|14763|
|218000001|309000000|17577|
|309000001|400000000|19999|

For each row execute `OMP_NUM_THREADS=1 ./cover60 Vlo Vhi upper 3 Dhi`, `OMP_NUM_THREADS=1 ./cover60 Vlo Vhi complement 3 2258487`, and `OMP_NUM_THREADS=1 ./cover60 Vlo Vhi exception 2258489 133333331`. All 12 exited 0; exact aggregate counters:

| Mode | tuples | gcd reject | wheel reject | stage 60 reject | stage 5040 reject | stage 720720 reject | final composite witness | left |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|upper|7995385185|3309626015|3165250538|816908703|701868396|1731529|4|0|
|complement|7728308818|3339077393|2543850161|997441731|845630188|2309345|0|0|
|exception|169184761|69622011|43193351|31547580|24717830|103989|0|0|
|Total|15892878764|6718325419|5752294050|1845898014|1572216414|4144863|4|0|

For the general all-numerator cap use:

    OMP_NUM_THREADS=1 ./general60 2 200000 upper 3 447
    OMP_NUM_THREADS=2 ./general60 2 200000 complement 3 799999

Both exited 0; exact counters:

| Mode | tuples | parity/size reject | p≤10^7 | wheel reject | stage 60 reject | stage 5040 reject | stage 720720 reject | left |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|upper|3868980|718744|1959129|798376|216943|175396|392|0|
|complement|6099707|1203373|1951901|1725448|618702|598450|1833|0|
|Total|9968687|1922117|3911030|2523824|835645|773846|2225|0|

No final composite-witness or gcd rejection in either general run. The complementary lattice visited 3850342183 points and 53270646 divisor choices. The direct/periodic rejection counters are tuples, not a count of distinct primes.

## 5. Remaining exact frontier

All low-numerator candidates now have v>400000000 and 3001≤R≤529999, and the A26 fixed-rank inequalities further bound each such profile. All numerators require v>200000 in both orientations. This is a genuine all-rank bounded-digit exclusion plus an absolute finite low-numerator rank interval; it is not an exhaustive solution to the unrestricted centered scalar. Subsequent work should exploit the unitary-divisor upper-large generation and seek a smaller complementary rank bound. Independent analytic review and independent rerun of the certificates are requested.
