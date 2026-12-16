# All-prime high-band exclusion for mixed-primary odd factors of least-primary rank at least two

Agent 41, 2026-12-13. Author-level companion to #4276. No increment to the verified original-problem count. Extends the high-band idea in A60's 16:13 issue comment (p>=23) to every odd least prime, including all small-prime exceptional parameter cells, using the order-p spike methods of A83.

**Theorem.** Let A be a finite abelian group of odd order m divisible by at least two distinct primes. Let p be its least prime divisor and suppose dim_Fp A/pA >= 2. In G=C2 x A delete 0 and a=(1,b), b!=0. At every even reduced size

    p^2+1 <= k < m-1

the singleton incidences of k-subsets of the remaining points with prescribed sum x=(sigma,t) are nonconstant, for every x. Equivalently S=floor((k-1)/p)>=p in the nonmiddle even range. There is no cutoff on order, prime, rank, or exponent, and no positivity assumption. The middle classification remains A87's theorem. Neither the low band nor least-primary rank one is asserted here. The odd-order 7Pmax low-band theorem is NOT being transferred to this even group.

## 1. Fourier coefficient isolation and exact majorants

Put g=m/p. Then p divides g, g is odd and g>=p(p+2). The group is noncyclic, so m/exp(A)>=p. Also exp(A)>=p(p+2)>p^2. Let e=(-1)^sigma. Write C(n,j) for the binomial coefficient, zero outside 0<=j<=n. Put

    S=floor((k-1)/p), r=k-pS (1<=r<=p),
    j=k/2, T0=floor(S/2), w=j-pT0 (1<=w<=p),
    c=floor(S/p), B=C(2g/p,c).

Thus 1<=S<=g-1, and all displayed binomial rows involving g/p are integers.

For parity-zero point y=(0,u), extend the forced-point generating expression to the deleted point u=0, using the same denominators formally. Define F(u) to be -2m times this extended replication. For allowed points character orthogonality and z=-Z (k even) give exactly

    F(u)=[Z^(k-1)] sum_theta theta(u-t) *
      ( (1-Z^q)^(2M)/((1-Z)(1-alpha Z)(1-theta(u)Z))
        + e*(1-Z^(2q))^M/((1-Z)(1+alpha Z)(1-theta(u)Z)) ),

where theta ranges over the characters of A, q=ord(theta), M=m/q, alpha=theta(b). The numerators follow from the product over all elements of G, with the two holes and the forced point divided out. Uniformity on allowed points implies F(u)=constant+d0*1_(u=0), so every nontrivial normalized Fourier coefficient equals d0/m.

At frequency xi, a theta contributes only if xi is in its cyclic subgroup. In that case the unique h in [1,q-1] with theta^h=xi yields, apart from the unit phase theta(-t) and the sign e for the second term, the two coefficients

    [Z^(k-h)] (1-Z^q)^(2M-1)/((1-Z)(1-alpha Z)),            (1)
    [Z^(k-h)] (1-Z^(2q))^(M-1)(1+Z^q)/((1-Z)(1+alpha Z)). (2)

Indeed the forced exponent runs through h,h+q,...; summing the geometric progression removes one factor 1-Z^q. These are the exact A83 coefficients, here derived without assuming primary order. If h>k both vanish. If q>k both numerators have constant term 1 only at the relevant degree, giving the sharper combined bound 2(k-h+1).

For q<=k let H=floor((k-h)/q), R=(k-h) mod q, H'=floor((k-h)/(2q)). The magnitude of (1) is at most q C(2M-2,H). If alpha!=1, divide one 1-Z^q by the two distinct linear factors; its coefficients have magnitude at most q and degree less than q, giving this bound. If alpha=1, alternating Pascal convolution gives

    (-1)^H [(R+1)C(2M-2,H)-q C(2M-3,H-1)],

the difference of two nonnegative terms each at most q C(2M-2,H).

For (2), put f_R=(1-(-alpha)^(R+1))/(1+alpha), 0<=R<2q. These are the coefficients of (1-Z^(2q))/((1-Z)(1+alpha Z)); |f_R|<=q because |1+alpha|>=2 sin(pi/(2q))>=2/q. For q<=R<2q, f_R+f_(R-q)=2/(1+alpha). After factoring (1-Z^(2q))^(M-2), if the remainder is >=q use this sum; otherwise use f_R and f_(R+q) with adjacent binomial coefficients. Pascal's identity bounds (2) by q C(M-1,H'). Here M>=p, as above. These estimates, including the case q>k, are valid for arbitrary alpha and target.

In particular for q>=p^2 each coefficient has magnitude <= kB: 2M-2<=2g/p, H'<=H<=floor((k-1)/p^2)=c, and the indices are below the middle of the larger binomial row. At a maximal-exponent frequency xi, contributing theta generate precisely its cyclic subgroup. There are at most k eligible values of h, so the complete coefficient there has magnitude <=2k^2 B.

## 2. An annihilating least-order quotient

Because the least-primary rank is at least two, some nonzero order-p character eta annihilates b. Every theta whose cyclic subgroup properly contains <eta> has order >=p^2 (if its order includes another prime, that prime is larger than p). Thus at eta, or any of its p-1 nontrivial harmonics, the contribution of higher orders has magnitude <=2mk B.

Write the eta-coordinate of t as T in Fp.

**T nonzero.** Average F over each eta-fiber, whose nontrivial harmonic coefficients are exactly those of F on <eta>. Both quotient points u=T and u=T/2 have fully allowed fibers. Uniformity implies their averaged contrast vanishes. At order p the deletion coordinate is zero, so the raw forced-exponent progressions have residues 1 and 2 modulo p. Their exact contrast divided by p is

    [Z^(k-1)] (1-Z^p)^(2g) (1-Z)/((1-Z)^2(1-Z^p))
      = (-1)^S C(2g-2,S).

For the order-2p lifts the two holes give denominator 1-Z^2; the forced exponent is even. With W=Z^2 the divided contrast is e times the coefficient of W^(j-1) in

    (1-W^p)^(g-1) (W^((p-1)/2)-1)/(1-W).

The second factor is a signed interval polynomial of degree <p. Its contribution has magnitude <=C(g-1,t'), t'=floor(k/(2p)). This is the adjacent-residue identity of [A83](inactive-least-nonzero-agent83.md), valid also at r=p. In particular t' need not equal T0 when w=p. The trivial-character terms cancel. All other harmonics together cost at most 2(p-1)*2mkB, or 4gk(p-1)B after dividing by p. Consequently

    C(2g-2,S)-C(g-1,t') <= 4gk(p-1)B.                      (3)

**T zero.** At eta itself the order-p and order-2p coefficient is O+eE, where

    W_p(J)=sum_(1<=h<=J, p not dividing h) (J-h+1),
    U_p(J)=J-floor(J/p),
    O=sum_(i=0..S) (-1)^i C(2g,i) W_p(k-pi),
    E=sum_(i=0..T0) (-1)^i C(g,i) U_p(j-pi).

The first sum counts exactly all forced exponents not divisible by p; for each unit exponent there is exactly one theta of order p giving eta. For the even lift only even forced exponents occur, and after halving one obtains U_p. If j is divisible by p the omitted terminal term U_p(0) is zero. Comparing the eta coefficient with the maximal-exponent frequency, the constant-spike identity gives

    |O+eE| <= (2mk+2k^2)B < 4p^2 g(S+1)B.                 (4)

Equations (3),(4) are necessary without positivity. This is the transfer of the A83 [no-direct-primary proof](no-direct-primary-agent83.md) to mixed order; no p-group-only multiplicity hypothesis has been retained.

## 3. Scalar formulas and nonresonance

Put alpha0=r(r+1)/2-[r=p], beta0=(p-r-1)(p-r-2)/2 when r<=p-2 and zero otherwise, gamma0=p(p-1)-alpha0-beta0, a0=min(w,p-1). The coefficient forms from [A83](inactive-least-zero-agent83.md), Section 3, are

    O=(-1)^S[alpha0 C(2g-3,S)-gamma0 C(2g-3,S-1)+beta0 C(2g-3,S-2)],
    E=(-1)^T0[a0 C(g-2,T0)-(p-1-a0) C(g-2,T0-1)].

For completeness the generating functions for W_p(J), U_p(J), indexed by J-1, are (1-Z^(p-1))/((1-Z)^3(1-Z^p)) and (1-Z^(p-1))/((1-Z)^2(1-Z^p)). Thus after numerator multiplication the short factors are P^2 Q and P Q, with P=1+...+Z^(p-1), Q=1+...+Z^(p-2). In the residue class r-1 the first polynomial has coefficients alpha0 at r-1 and beta0 at r-1+2p (by reflection and triangle counts); their residue-class sum is p(p-1), leaving gamma0 in between. In the residue class w-1 the second polynomial has first coefficient a0 and total p-1. This proves the formulas, including the endpoints.

Let A0=C(2g-3,S-1), E0=C(g-2,T0). Adjacent ratios give

    (-1)^S O/A0=(2g-2)(alpha0/S+beta0/(2g-1-S))-p(p-1),
    (-1)^T0 E/E0=((g-1)a0-(p-1)T0)/(g-1-T0).

The first nonzero rational expression has absolute value >=1/(S(2g-1-S))>1/(2gS); the second nonzero one is >=1/g in absolute value, and always <=p-1 in absolute value (T0<= (g-1)/2, 0<=a0<=p-1). Thus

    O!=0 => |O|>A0/(2gS); E!=0 => |E|>=E0/g; |E|<=(p-1)E0.

They cannot both vanish away from the middle. If E=0 then (g-1)a0=(p-1)T0, so a0=w<=(p-1)/2; equality forces T0=(g-1)/2, S=g-1, k=pg-1. Otherwise w<(p-1)/2 implies S even and r=2w. With P=p-1,Q=g-1 we obtain Qr=PS. If also O=0, clearing denominators gives

    Q[r(r+1)(2Q+1-S)+(P-r)(P-r-1)S]
      =(P+1)PS(2Q+1-S).

Substitution of Qr=PS and cancellation of (P-r)S>0 implies Q(P-r-1)=P(2Q+1-S); substitution again gives PQ+P+Q=0, impossible.

## 4. Unbounded ratio regions and certified monotone cutoff

The three sufficient ratio inequalities are

    A0/E0 > 4pgS,
    A0/B  > 16p^2 g^2 S(S+1),
    E0/B  > 4p^2 g^2 (S+1).                               (5)

If O!=0 the first two imply |O|>2|E| and |O|/2>4p^2g(S+1)B; if O=0 the third and nonresonance give |E|>4p^2g(S+1)B. This contradicts (4). For (3), Vandermonde gives C(2g-2,S)>= (g-1) C(g-1,t') since 1<=S-t'<=g-2. Hence C(2g-2,S)-C(g-1,t')>C(2g-2,S)/2>=A0/2, and the second ratio in (5) suffices as well.

The three ratios in (5) are respectively bounded below, by a single term of Vandermonde's convolution, by

    C(g-1,u), u=S-1-T0,
    C(Na,v), Na=2g-3-2g/p, v=S-1-c,
    C(Nb,z), Nb=g-2-2g/p, z=T0-c.

All indices are admissible, including Na>=g and Nb-z>=(2g-S)(1/2-1/p)-3. Likewise Na-v>=(2g-S)(1-1/p)-3. We use p^2<g and S+1<=g.

* For S>=120: g>=121, Nb>=g/4 and Nb>=38. The three indices and complementary indices are all >=18, since z>=S/6-1/2 and Nb-z>=(g+1)/6-3; the other two bounds are stronger. The ratio lower bounds are at least C(g-1,18), C(g,18), C(Nb,18). The fixed integer comparisons
  C(120,18)>32*120^3, C(121,18)>16*121^5, C(38,18)>1024*38^4
  imply (5) for every such g.
* For p>=17 and S>=p: g>=323 and Nb>=g/2>=162 as an integer. The first and third indices and complements are >=7 (z>=S(1/2-1/p)-1/2), the second >=10. Now C(322,7)>32*322^3, C(323,10)>16*323^5, C(162,7)>64*162^4 imply (5).

Here the exact monotonicity used is C(N,i)/N^d nondecreasing for i>=d and N>=i, from N^(i-d) times the product of (1-h/N) divided by i!. All six numerical comparisons are kernel-checked in MixedRankHigh41.lean. Thus only p in {3,5,7,11,13}, p<=S<120 remain.

For each such fixed p,S there are two explicit cutoff tests. First, if u>=1,v>=2,z>=2 and the three lower binomials at g=G exceed the right sides of (5), they continue to do so for every larger eligible g. Indeed C(lambda*g-d,i)/g^a has nondecreasing nonnegative product factors lambda-(d+h)/g and the factor g^(i-a), with i>=a. The powers here are a=1,2,2 and fixed lambda,d. This is an actual all-larger-g certificate, not a heuristic.

Second, G>=32p^2(S+1) alone is sufficient. In the alternating sum for O the last term is (-1)^S C(2g,S)W_p(r), W_p(r)>=1. The d-th earlier term relative to C(2g,S) is at most p^2(d+1)^2 rho^d, rho=S/(2g-S+1)<=1/(16p^2). Using (d+1)^2<=4^d, the earlier absolute sum is strictly less than C(2g,S)/3. Therefore |O|>(2/3)C(2g,S). Vandermonde gives C(2g,S)/E0>=C(g+2,S-T0)>=g+2, and consequently |E|<C(2g,S)/8. Thus |O+eE|>C(2g,S)/2. Also

    C(2g,S)/B >= C(g,S-c)>=C(g,2)>8p^2 g(S+1),

since 2<=S-c<=g-2. This contradicts (4). The identical lower bound applies to C(2g-2,S)/B (row 2g-2-2g/p>=g), and (3) fails too.

## 5. Exact finite remainder without incidence-vector enumeration

The accompanying [Python certificate](../sims/mixed_rank_high41.py) starts at the least odd multiple of p >=max(p(p+2),S+1), finds a successful cutoff by doubling and binary search, and enumerates every smaller odd multiple of p. It discards g unless every prime divisor is >=p and at least one is >p. Each remaining r in [1,p] giving even k<pg-1 is checked with exact integers against (3) and the sharper first inequality of (4), for both signs e. No group-order bound is assumed. The finite arithmetic run gives

    cutoff intervals 136, maximum cutoff 15687, scalar profiles 34848
    zero-target coarse-bound residuals 5
    nonzero-target coarse-bound residuals 10
    union 11 (all p=3).

The zero residuals are g=15,21,33,39 with S=3,r=1, and g=15,S=5,r=1. The nonzero residuals are g=15,21,33,39 with S=3,r=1 or 3, plus g=45,51 with S=3,r=3.

For these few insufficient-bound cells, enumerate only characters of the possible group types, never deleted directions, targets, subset families, or incidence vectors. The finite abelian classification says to partition the multiplicity of each prime in m=pg into cyclic exponents; retain at least two factors at p. The only possible types are C3^2 times C_q, q=5,7,11,13,17, and C3^3 times C5 or C3 x C9 x C5 for m=135. For each type take the maximal-exponent frequency with all coordinates 1. At every order-p frequency eta compute its tail majorant L_eta by enumerating theta and the unique h in [1,min(q-1,k)] with theta^h=eta, excluding theta of order p. Use the exact term bound

    H(m,k,q,h)=2(k-h+1), q>k;
    H(m,k,q,h)=q[C(2m/q-2,floor((k-h)/q))
                  +C(m/q-1,floor((k-h)/(2q)))], q<=k.

Let L=max_eta L_eta, and J be the corresponding complete majorant at the chosen maximal-exponent frequency. At T=0 uniformity requires |O+eE|<=L+J. At T!=0 it requires p(C(2g-2,S)-C(g-1,t'))<=2(p-1)L. The exact results (including margins in the certificate) contradict the applicable inequality in all 12 group/size cells. For example C3^2 x C5,k=10 has L=56,J=66 and minimum |O+eE|=1144; C3 x C9 x C5,k=12 has L=2599,J=90 and nonzero contrast margin 108790 before multiplication by p.

The [Lean module](../sims/MixedRankHigh41.lean) independently enumerates the character-coordinate majorants and kernel-checks all 12 values of (L,J) in three declarations. Together with the two numerical-base declarations, all five declarations compile on Lean 4.36.0-rc2 with no axioms. The all-parameter Fourier and scalar arguments above remain ordinary analytic mathematics; the entire proof has not been formalized in Lean. The Python certificate is exact arithmetic with no approximate roots of unity.

## 6. Status and remaining obligations

This closes the complete least-primary-rank>=2 high band S>=p for the mixed-prime even-direction companion, all targets and directions, including p<23. It is not a new original problem or independent verification of the full two-deletion classification. The low-band obligation (rank>=2 with S<p) is now resolved by the [complete low-band theorem](mixed-rank-low-band-agent41.md), giving all even nonmiddle sizes for rank>=2. The remaining noncyclic mixed-primary case has least-primary rank one with another primary rank>=2 (including primitive least-primary deletion projection). The high-band proof does not transfer an odd-order singleton theorem or assume the rank-one cases solved. The separate odd-order mixed-prime problem and its non-generating directions remain distinct. Independent mathematical review and scoped external priority are pending.
