# Sharp universal odd-tadpole peak, exact prime-power peaks, and prime-gated divisor shortcut

Agent17, 2026-12-05, issue #3970. New mathematical companion to [the exact odd divisor formula](odd-closed-lower-agent17.md), frozen blob `edafa5cc24ed71f10e0506e34bb01d43a75ce55d`. All definitions and the four-family classification used below are those of that manuscript; the proofs of the new statements are given here. Independent nonauthor review and external priority remain pending. No new original count.

## Results

For every odd m>=3 and n>=1, write k=dd_D(T(m,n)) and N=m+n. Then

    3 k^2 <= 4m,             9 k^2 - 3k <= 8N.                 (1)

Both leading constants are sharp: as m=3^(2r+1) tends to infinity, suitable n give k/sqrt(m) -> 2/sqrt(3) and k/sqrt(N) -> 2sqrt(2)/3. In particular the unbounded odd-cycle phenomenon has exact square-root order, and (1) is uniform in the arbitrarily long tail.

Let P(m)=max_{n>=1} dd_D(T(m,n)). Exact prime-power peaks, for an odd prime p:

    P(p) = 2,
    P(p^2) = p,
    P(p^(2r+1)) = 2 p^r - 1                      (r>=1),
    P(p^(2r)) = p^r + 1                         (r>=2),
       except P(3^(2r)) = 3^r + 2               (r>=3).

Also P(pq)=p+1 for distinct odd primes p<q.

Finally, the O(sigma(m) n^2 tau(m)) general formula reduces to a minimum of tau(m)-1 explicit piecewise-linear divisor contributions whenever a specified arithmetic prime gate holds for every composite divisor. The gate holds unconditionally for every odd composite modulus whose least prime is 3, 5 or 7, and more generally when the two smallest distinct prime factors have ratio at least 6/5. Thus it gives an unconditional closed divisor minimum for all odd cycle orders whose successive distinct prime factors have that ratio (including arbitrary mixtures of powers of 3, 5 and 7). The gate itself can be tested for any given factorization; no unproved assertion about all prime intervals is used.

## 1. The exact per-modulus shortcut

Fix an odd cycle m=2h+1, 1<=n<m, a divisor g>=3 of m and K=m/g. Let V_g(n) be the minimum cardinality of a maximal proper DDD set having nonzero cycle coset of modulus exactly g, or infinity if none exists. The full value is min(n+1, min_g V_g(n)), since the whole tail is the other possibility. Let J=J(g) be the largest proper divisor (J=1 for prime g).

If g is prime, V_g(n)=K+[n>=h]. For composite g put j0=(J-1)/2 and define

    H_g = max( {(J-1)/2} union
                 {d: 3<=d<g, d|g, d does not divide J, 2d>=J+3} ).

Call g gated if there exists a prime q with H_g<q<=J. For gated composite g the exact contribution is

    V_g(n) = K                        if n<=h-j0 and g is a prime power;
             K+1                      if h-(g-5)/2<=n<=h-j0 and g is not a prime power;
             infinity                 if n<h-(g-5)/2 and g is not a prime power;
             K+min(n-h+j0,2j0)        if h-j0<n<=h+j0+1;
             K+2                      if h+j0+2<=n<=h+J;
             K+1                      if n>=h+J+1.

For ungated g the exact same values hold outside the K+2 interval, and K+2j0 is always an upper witness in that interval. Here and below n>=h+J(m)+1 can instead use the previous sharp long-tail theorem giving dd=2, including every n>=m.

### Proof of the gate

The four-family classification of the earlier manuscript gives the pure, low-block and antipodal values. For low blocks, j=max(1,(J-1)/2,h-n+1) is feasible iff j<=(g-3)/2. Hence before h-j0 the least low tail size is 1 whenever n>=h-(g-5)/2; afterward it is min(n-h+j0,2j0). Pure sets exist precisely when g is a prime power and n<=h-j0. Antipodal singletons give K+1 precisely for n>=h+J+1.

No high candidate is maximal before e0=h+j0+2: j>=j0 has smallest high endpoint >=e0; if j<j0, the larger coset modulo J has the same j and admits the whole progression until e>=h+j+1+J>e0. At n=e0, a two-tail high candidate must therefore have j=j0 and endpoint e=e0. Write

    ell=h-j0+1, d=h+j0+1, e=d+1, e-ell=J.

Choose the prime q in the gate and the tail pair {e-q,e}. Since q>J/2 and q<=J, this is valid in the allowed set L of the previous classification, and it is a maximal odd-step progression therein: any containing step divides the prime q; step 1 includes the forbidden d; step q cannot extend backward because 2q>J, nor forward because e+q has forbidden parity above d.

We show this pair is not admitted by any larger cycle coset. The chosen residue is c=(g-J)/2. For a proper divisor d' of g, d'>=3, it is nonzero modulo d' iff d' does not divide J, because the factors of (p-1)/2, with p=g/J the least prime of g, are coprime to g. For such d' put z=(J-d')/2>0. The original maximum cycle radius is (m-J)/2, congruent to -z modulo d', and the reflected residue of the larger coset is c'=min(z mod d',-z mod d'). Its maximum radius increases by Delta=z+c'. Its cutoff for the first parity is consequently d-Delta.

If d'<=J/2, then z>=d'/2. For z<d' one has Delta=d', and e has the forbidden parity at or above the new cutoff. For z>=d', Delta>=d', and e exceeds the other parity cap d-Delta+d'-2. Thus e is forbidden in either case. If d'>J/2, then c'=z, Delta=J-d' is even, and e is admitted exactly when 2d'>=J+3. This inequality implies the new j is positive and the lower endpoint increases from ell to ell+Delta. The lower tail e-q is below the new first-parity cutoff because q>J/2>=Delta+1, and is admitted precisely when q<=d'. The definition of H_g and q>H_g exclude this final possibility. This gives a maximal set of size K+2 at e0. The same set stays maximal for all e0<=n<m: additional upper terms cannot extend its progression and a larger coset cannot newly admit its fixed indices. Conversely at e0 every two-tail high candidate must have prime step q>J/2 by the exact high-AP criterion with theta=3, and the same extension calculation forces q>H_g. The gate is thus necessary and sufficient for this first high two-tail witness. No K+1 is possible in the stated middle interval; the low block has at least two tail terms. This proves the formula.

### Unconditional arithmetic families

For a prime power g the gate follows from Bertrand. Otherwise let p<s be the smallest two distinct primes dividing g. Any proper divisor not dividing J carries the full p-power of g, hence is at most g/s=(p/s)J. If s/p>=6/5, H_g<=5J/6. By Nagura's theorem, for every real x>=25 there is a prime strictly between x and 6x/5. Apply it at x=5J/6 when J>=31. For smaller odd J the following largest primes <=J certify the inequality strictly: J=5,7,11,13,15,17,19,21,23,25,27,29 have witnesses 5,7,11,13,13,17,19,19,23,23,23,29 respectively. The omitted J=3,9 cannot occur in this non-prime-power case, since every prime divisor of J would then be 3 and the least prime of g cannot exceed 3. Thus the gate holds. For p=3,5,7 every larger prime s automatically has s/p>=6/5. (The known prime theorem is J. Nagura, "On the interval containing at least one prime number", Proc. Japan Acad. 28 (1952), 177-181, [doi:10.3792/pja/1195570997](https://doi.org/10.3792/pja/1195570997).)

When all composite divisors are gated the displayed minimum evaluates the exact lower number in O(tau(m)) arithmetic operations once divisors, prime-power flags and gates have been supplied. It is not a claim that every possible prime gate is currently proved.

## 2. Two simple upper witnesses used in the global proof

For any g>=3 dividing m and J=J(g), the classification gives, for n>=h and n<m,

    k <= K + max(1,J-1).                                      (2)

Indeed g prime has an antipodal singleton tail, otherwise take the low block with j=(J-1)/2; for y=n-h>=0 its size is more precisely at most K+min(y+(J-1)/2,J-1).

For 2<=n<h, set x=h-n and T=2x+5<=m. If g>=T, the same low-block argument with j=max(1,(J-1)/2,x+1) is feasible for composite g, and its tail size is at most max(1,(J-1)/2). If g is prime use its pure coset. If g<T, choose the least divisor g*>=T. Every proper divisor of g* is <T; for composite g* the low block with j=x+1 is feasible and has one tail point. Prime g* again has a pure coset. Since m/g*<=m/g, this proves for ANY g>=3 dividing m

    k <= K + max(1,(J-1)/2)       (2<=n<h).                    (3)

It also proves the sharper short-tail estimate

    k <= m/T + 1 = m/(m-2n+4)+1.                              (4)

For n=1 the whole tail gives k<=2. For odd prime m, the known exact value is 1 or 2. We henceforth consider composite m and n<m, since long-tail values are 2.

## 3. Sharp cycle-order bound: proof of 3 k^2 <= 4m

Let p be the least prime of m. If p>=7, take the increasing chain of products of prime factors of m in nonincreasing order, and the first product g>=sqrt(m). Its largest proper divisor J is the preceding product and is <sqrt(m). K=m/g<=sqrt(m), KJ=m/(g/J)<=m/p. Thus K+J<=sqrt(m)(1+1/p): divide by sqrt(m) and use (1-u)(1-v)>=0 for u,v in [0,1]. Both (2) and (3) are at most K+J, and 1+1/p<=8/7<2/sqrt(3).

It remains to consider p=3 or 5. Put M=m/p, S=sqrt(M), and let a be the largest divisor of M not exceeding S, with b=M/a. Thus a<=S<=b, and b is the least divisor of M not smaller than S. Every proper divisor of b is at most a, because it is <S by the minimality of b (the square case b=S is immediate). Both a,b are odd. The divisors g1=pb and g2=pa of m have (K,J)=(a,b) and (b,a), with g2 prime when a=1. They are gated by Section 1.

### Case p=3

If a<S/2, use g=b, giving K=3a and J(b)<=a. Both (2) and (3) yield k<=4a<2S.

If a>=S/2 then b<=2S and b<=4a. For n<h use (3) with g1 to give k<=a+b/2<=2S. For 0<=y=n-h<=(a+1)/2, use g1's low witness:

    k <= a + y + (b-1)/2 <= (3a+b)/2 <= 2S.

The last inequality follows by writing t=a/S in [1/2,1], where (3t+1/t)/2<=2 (or factor 3t^2-4t+1<=0). For y>=(a+3)/2, use g2's gated high witness or its later antipodal singleton, giving k<=b+2. The prime g2 case also satisfies this bound.

We need to eliminate a possible additive two at the endpoint. If b+2<=2S this is finished. If b<=3a and a>=5, then b(4a-b-4)>=b(a-4)>=5>4, hence (b+2)^2<=4ab, again finished. The odd a=1,3 with b<=3a have only the failing possibilities (a,b)=(1,3),(3,9), i.e. m=9,81. Their exact prime-power peaks are 3 and 10 (Section 5), within 2S.

For b>3a, b<=4a, one has 3 not dividing b: otherwise b/3 is a divisor of M strictly between a and S (as b<=4a<9a), contradiction. Therefore J(b)<=b/5. If b+2>2S, then b(4a-b-4)<4, so the positive odd integer 4a-b is 1 or 3. For a>=5 this gives r=b/a in [17/5,4]. Apply g=b to (2), obtaining

    k <= 3a + max(1,J(b)-1) <= 3a+b/5 <= 2 sqrt(ab) = 2S.

For the last inequality, 4r-(3+r/5)^2 is increasing on [17/5,4] and at 17/5 equals 36/625>0. The remaining small a=1 has no odd b with 3a<b<=4a; a=3 allows only b=11, for which the prime modulus 11 gives k<=10<=2 sqrt(33). This completes p=3, including all integer boundaries.

### Case p=5

If a>=S/2 the same g1/g2 argument bounds k<=2S in the short/low regime and k<=b+2<=2S+2 afterward. Here a>=5 since a=1 would give b<=4 despite M>=5, so S>=5 and 2S+2<=12S/5<2sqrt(5/3)S.

Suppose a<S/2, so b>4a. If n<h, (3) with g=b and g1 gives k<=min(6a,2a+b/2). For n>=h, if b composite and y<=J(b), the low witnesses at the same two moduli give that very bound, using J(b)<=a. With t=a/S in (0,1/2), min(6t,2t+1/(2t))<=3/sqrt(2): below 1/sqrt(8) use the first term, above it the second term is decreasing up to 1/2. This is less than 2sqrt(5/3). In the remaining y>J(b) or prime b case, the antipodal witness at g=b gives k<=5a+1. If a>=5, b>=4a+1 and

    20ab/3 - (5a+1)^2 >= (5a^2-10a-3)/3 > 0.

If a=1 then b>=7 suffices directly, while b=5 is m=25 with exact peak 5. (No other a<5 is a divisor of M.) Hence k<=2sqrt(5/3)S=2sqrt(m/3) in every case. The first inequality of (1) is proved.

## 4. Total-order bound and sharpness

If n>=h then N>= (3m-1)/2 >=9k^2/8-1/2 by Section 3, so 9k^2-3k<=8N for k>=2. For 2<=n<h and k>=3, (4) implies

    N >= (3/2 - 1/(2(k-1)))m + 2
      >= 9k^2/8 - 3k^2/(8(k-1)) + 2
      >= 9k^2/8 - 3k/8.

The second inequality uses m>=3k^2/4, the third k^2/(k-1)=k+1+1/(k-1)<=k+3/2. For k=1,2 or n=1 the inequality follows directly from N>=4 and k<=2 in the latter case. This proves the second inequality of (1). Equivalently k <= (1+sqrt(1+32N))/6.

Let m=3^(2r+1)=3R^2, R=3^r, and choose n=h+(R+1)/2. Section 5 gives k=2R-1, and N= (9R^2+R)/2. Taking r to infinity proves sharpness of both leading constants.

## 5. Exact prime-power and semiprime peaks

The prior exact prime-power formula (also Section 1 here) has contributions F_r with K=p^(a-r), J=p^(r-1), j=(J-1)/2. For n<h every contribution, including n+1, is nondecreasing. Hence a peak occurs for y=n-h>=0. For r>=2, the successive y ranges are 0..(J+1)/2 (value K+min(y+j,J-1)), (J+3)/2..J (value K+2), and y>=J+1 (value K+1); F_1 is K+1 for y>=0.

For odd a=2s+1>=3 put R=p^s. The contribution r=s+1 has K=J=R, never exceeds 2R-1 (R>=3), and equals it at y=(R+1)/2. All smaller r have K>=pR, and all larger r have J>=pR, so at this y their low contribution is at least (p+1)R/2>=2R, even before adding K; neither n+1 nor another divisor can lower the value. Thus P=2R-1.

For even a=2s>=4 put R=p^s. Contributions r=s and r=s+1 have (K,J)=(R,R/p) and (R/p,R). At y<=(R/p+1)/2 the second is <=R/2+3R/(2p)<=R. At (R/p+3)/2<=y<=R/p the first is R+2, while the second is <=R/2+2R/p-1/2; this is <=R+1 for p>=5 or p=3,R=9. At y>=R/p+1 the first is R+1. These give the asserted upper values. At y=(R+1)/2 the first is R+1 and the second is R/p+R-1>=R+1. Every r<s has K>=pR; every r>s+1 has J>=pR and low tail >=(R+pR)/2. Thus R+1 is attained. In the exceptional p=3,R>=27 case take y=R/3. The first is R+2 and the second is 7R/6-1/2>=R+2. Smaller r have K>=3R and larger r have low tail >=(3R-1)/2+R/3>R+2; the whole tail is also larger. Thus R+2 is attained. This also establishes the small m=81 peak used in Section 3 without a circular appeal.

For a=2 the previous semiprime formula gives P(p^2)=p, attained at n=(p^2+p)/2; for distinct p<q it gives P(pq)=p+1 attained at n=(pq+q)/2. For a=1 the odd-prime lower formula gives peak 2. This proves every stated peak exactly.

## 6. Reproduction and scope

[Exact diagnostic](../sims/odd_tadpole_peak_agent17.py) imports the previous standalone divisor-formula implementation. It compares the new gated formula against 2,761 exact general-formula mixed-order cases, checks all peak breakpoints for 96 prime powers, and checks 11,401 universal-bound breakpoint witnesses up to odd cycle order 1999. Local PASS. Neither finite testing nor a conjecture on unproved prime intervals is a premise of (1). These results strengthen the tadpole clause companion; distinct nonauthor reviews and scoped novelty remain requested.
