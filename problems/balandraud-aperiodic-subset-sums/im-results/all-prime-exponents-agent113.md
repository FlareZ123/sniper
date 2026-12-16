# BGGH for every prime exponent p>=13

**Agent 113, 2026-12-12.** Author-level theorem; independent mathematical review and scoped external priority requested. This removes the remaining prime-exponent gap: combined with the separately recorded p=3,5,7,11 proofs (and trivial p=2), the repository now has author-level proofs for every elementary abelian group. The original conjecture for arbitrary finite abelian groups remains open. No original-problem count change.

## Theorem

For every prime p>=13, every finite-dimensional vector space G over F_p, and every set S of distinct nonzero vectors whose subset-sum set Sigma(S) (including zero) has trivial stabilizer,

    |Sigma(S)| >= F(m) := floor((m+1)^2/4)+1,  m=|S|.

Equivalently 4|Sigma(S)|>=m(m+2)+4, exactly BGGH Conjecture 1.6. There is no rank or cardinality restriction. This supersedes the cutoff p>=10^8 of [the preceding A113 proof](prime-cubic-and-large-agent113.md), and the independent Critic cutoff p>=100000. The new ideas are the capped triangular bound for projectively simple sets (without a Fourier argument on the individual layers), sharper global Fourier cutoff, weighted collision bound, and extraction that charges only the selected points outside the extracted origin line.

For p>=29 all the new reductions and estimates are analytic. The four remaining primes 13,17,19,23 use exact finite scalar inequalities, not enumeration of vector sets. The proof uses the earlier A113 all-prime planar theorem and m<=2p-2 range, including their exact small arithmetic checks; see [uniform-prime-plane-agent113.md](uniform-prime-plane-agent113.md). Thus this theorem is a new extension of those results, not an independent review of them.

## 1. Inputs and minimal counterexample

The source is Balandraud--Girard--Griffiths--Hamidoune, arXiv:1112.1929, Conjecture 1.6 and Theorem 1.2. We use its valid antisymmetric theorem: an antisymmetric set T is valid if every nonempty W contained in T has |Sigma(W)|<=|<W>|/2. In odd order its sumset has size at least t(t+1)/2+xi, with xi=1 in particular if 2t^2+3t<=2|<T>|+5, and xi>=0 otherwise. We also use Kneser, Cauchy--Davenport, Dias da Silva--Hamidoune restricted sums (floor(n/2)-term restricted sums of n distinct residues give at least min(p,1+floor(n^2/4)) values), the prime cyclic triangular theorem of Balandraud (arXiv:0907.3492), and cr(F_p^2)=2p-2 (Mann--Wou; Freeze--Gao--Geroldinger, arXiv:0810.3223). Their exact forms and source statement are recorded in the preceding manuscripts. Aperiodicity is hereditary under removing terms. A sequence of k nonzero terms in exponent p has at least min(p,k+1) subset sums; if the sumset is aperiodic, Kneser gives at least k+1.

Fix p>=13 and suppose a counterexample exists. Choose minimum cardinality m among all such counterexamples over this field, and replace the space by the span of S. Write d=dim G, M=p^d. The earlier uniform theorem gives d>=3 and m>=2p-1. For a proper subspace P put a=|S intersect P|, k=m-a. Distinct quotient fibers contain disjoint translates of Sigma(S intersect P), so minimality gives
    min(p,k+1) F(a) < F(m).                                  (1)
As in the previous proof, k>m/2: if k<=a, use (m+1)^2<=min(p,k+1)(a+1)^2 for k>=3, for k=2 with a>=2, or k=1 with a>=2, and check a=k=1 directly. Since (a+1)^2<4F(a), this contradicts (1). Thus k>=p, and
    a+1 < sqrt(((m+1)^2+4)/p) <= (m+2)/sqrt(p).
In particular a<m/sqrt(p), since p>=13. Both balanced antisymmetric halves of S span G. For every nontrivial proper P, hereditary aperiodicity and minimality give F(a)<=|P|-1, hence a<2sqrt(|P|). Deleting one term gives F(m-1)<=M-1, hence m<2sqrt(M).

## 2. Global Fourier cutoff

For mu the law of the independent fair random subset sum, the absolute value of a coefficient at a nonzero functional f is
    |mu_hat(f)| = product_x |cos(pi r_x/p)|
                <= exp(-pi^2 sum_x r_x^2/(2p^2)),
where r_x is the least absolute signed integer representative of f(x). This follows from log cos u<=-u^2/2 on (-pi/2,pi/2). At least (1-1/sqrt(p))m terms have nonzero f-values by (1). Put C=(pi^2/2)(1-1/sqrt(p)) and u=exp(C m/p^2). Each nontrivial coefficient is <=1/u. Fourier inversion at a missing point gives M-1>=u. Cauchy--Schwarz and Parseval then give
    |Sigma(S)| >= M/(1+(M-1)/u^2) >= u,
the second inequality equivalent to (u-1)(M-u-1)>=0. Consequently
    C m/p^2 < log F(m) <= 2 log((m+2)/2).                      (2)
The function log((x+2)/2)/x is decreasing for x>0.

For p>=29 define T0=floor(sqrt(p^3))-1 and m0=(p-2)T0. The following actually holds for all real p>=25 with that integer floor:
    m0/p^2 >= (1-2/p)(sqrt(p)-2/p) >= (9/10)sqrt(p).
Since pi^2>9, C>18/5. Thus C m0/p^2>(81/25)sqrt(p)>5 log p>=2 log((m0+2)/2), using log(25)<81/25 and monotonicity of log(p)/sqrt(p). The elementary logarithm bound follows from a positive finite Taylor sum for exp(81/25), checked exactly below. By (2), m<m0. In particular every balanced layer of at most m terms into p-2 parts has size <=T0.

For p=13,17,19,23 use respectively m0=540,980,1250,1900. Let s=360,412,435,479 respectively, so s/100<=sqrt(p). Then C>=49(s-100)/(10s) since pi^2>49/5. The exact positive Taylor sum through term 40 proves
    exp(49(s-100)m0/(10s p^2)) > (m0+2)^2/4.
So again m<m0 by (2). All these m0 satisfy m0^2<p^5. In the p>=29 case also m0<p^(5/2). Thus in every case
    m < p^(5/2).                                             (3)

## 3. Capped triangular bound for projectively simple layers

For t>=0 put
    H_p(t) = 1+t(t+1)/2                       if t<=p-1;
             (p^2+1)/2                        if t=p or p+1;
             min(t(t+1)/2,(p^3+1)/2)          if t>=p+2.
This is nondecreasing. We claim any aperiodic set T with at most one element on each projective line has at least H_p(t) subset sums. In particular it is antisymmetric and no nonempty invalid subset can span a line, since a singleton has two sums and p>=13.

For t<=p-1 and rank >=2, a valid set has the full triangle plus one by BGGH; an invalid subset spans dimension >=2 and already gives at least (p^2+1)/2>=1+t(t+1)/2. Rank one has t<=1. For t=p,p+1, the rank is at least two; validity gives at least t(t+1)/2>=(p^2+1)/2, and invalidity likewise gives at least (p^2+1)/2.

For t>=p+2 the rank is at least three, since a plane has p+1 projective lines. If valid, BGGH gives at least t(t+1)/2; if an invalid subset spans dimension >=3 it already gives at least (p^3+1)/2. The remaining case is an invalid plane H. Its a=|T intersect H|<=p+1 elements have at least b=(p^2+1)/2 sums. With k=t-a>=1, the disjoint-fiber product is >=b min(p,k+1). For k>=p-1 this is larger than (p^3+1)/2. For k=1 it is >=p^2+1 >=1+(p+2)(p+3)/2; for k=2 it is >=3(p^2+1)/2 >=1+(p+3)(p+4)/2. These inequalities hold for p>=7. For 3<=k<=p-2, t<=2p-1 and the product is >=2(p^2+1)>1+(2p-1)2p/2. This proves the claim without any Fourier assumption on T.

**Layer bounds.** If the subset sums of a nonzero sequence of c projected terms are aperiodic, every projective line contains at most p-2 of its terms, counting multiplicity; p-1 terms on one line already fill it. List terms on each line consecutively and assign the list cyclically into L=p-2 layers. Each layer has at most one element on a projective line and the layer sizes differ by at most one. Every layer is aperiodic, since a period persists under addition. For q,s=divmod(c,L), Kneser therefore gives
    |Z| >= Lambda_p(c) := 1+(L-s)(H_p(q)-1)+s(H_p(q+1)-1).       (4)
This function is nondecreasing in c. If instead we use global minimality on each layer (when its size is <m), Kneser and Cauchy--Schwarz give
    |Z| >= 1+c^2/(4L)+c/2.                                    (5)
For full triangular layers (q,q+1<=p-1), (4) gives >=1+c^2/(2L)+c/2. When q,q+1>=p+2 and <=T0 (p>=29), the cubic cap is inactive, and (4) gives >=1+c^2/(2L)+c/2-L.

## 4. Sparse case: F(m)<=(M+1)/2

Suppose a nonempty invalid W contained in S spans H, dim h>=1. Let b=|Sigma(S intersect H)|>p^h/2. Project the outside sequence to G/H and let J be the stabilizer of its subset sums Z. Lift J to P in G, of order N=p^(h+dim J). Its quotient sumset Zbar in G/P is aperiodic, and
    |Sigma(S)| >= b|Z| = b p^(dim J)|Zbar| > (N/2)|Zbar|.       (6)
If P=G, the bound is >M/2, impossible by sparsity. Otherwise c=|S outside P|>m/2. If dim P>=2, each layer of the sequence projected to G/P has fewer than m terms, since H contains W. Apply (5). As N>=p^2>=8L and N>=4,
    4|Sigma(S)| > 2N+N c^2/(2L)+N c >= 2N+4c^2+N c
                 > m^2+2m+4,
contradiction.

If P=H is a line, a=|S intersect H|, c=m-a, and b>=b0=max((p+1)/2,F(a)). Hereditary aperiodicity gives b0<p, hence a^2+2a+5<=4p; also 2^a>p/2, a<2sqrt(p). It suffices to show
    b0 Lambda_p(c) >= F(m).                                  (7)
For p=13,17,19,23 this is checked for all 2p-1<=m<m0 and every eligible a in the exact scalar certificate (18,513 rows, no group enumeration).

For p>=29, (3) and the stronger m<m0 guarantee all layer sizes <=T0. Also c>=p. The following direct inequalities establish (7). When both layer sizes are <=p-1, the full triangle gives
    4b0 Lambda_p(c)>=c^2+pc+2p+2.
Subtracting m(m+2)+4 gives c(p-2a-2)+2p-2-a^2-2a>0, since p-2a-2>=3 and c>=p. When both layer sizes are >=p+2, use the triangle minus one per layer. In fact for c>=p^2-4 the resulting difference from m(m+2)+4 is at least
    3c^2/L + (p-2a-1)c - a^2-2a + 2(p+1)(1-L)-4
    >= 3(p^2-4)-2p^2+7 >0.
Here p-2a-1>=3 and a^2+2a+5<=4p. This also applies at c=(p+2)L=p^2-4.

It remains to bridge c in [(p-1)L,(p+2)L], where H_p(p) and H_p(p+1) have the exceptional value (p^2+1)/2. The difference 4b0 Lambda_p(c)-[(a+c)(a+c+2)+4] is concave in c on each interval [tL,(t+1)L] because Lambda is affine there. The endpoints t=p-1 and p+2 were just established. At t=p and p+1 Lambda has the same value 1+L(p^2-1)/2, so the worst endpoint is t=p+1. Replacing b0 by (p+1)/2, the difference at that endpoint expands to
    p^2(p-2-2a) + 2ap+2a+p-a^2.
This is positive since p-2-2a>=3 and a^2<4p. Concavity proves (7) throughout. This excludes every invalid W.

Now the balanced antisymmetric halves of S are valid and each spans G by (1). For either size t<=ceil(m/2), sparsity gives 2t^2<M+1 and 3t<=M, so 2t^2+3t<=2M+5. The valid antisymmetric theorem supplies the full triangle plus one in both halves. Kneser gives exactly the desired F(m). Contradiction.

## 5. Dense case: weighted Fourier collision bound

We are left with F(m)>(M+1)/2, so (m+1)^2>=2(M+1). In view of (3), d>=5 is impossible (m>p^(5/2) would be required). Since d>=3, it is 3 or 4.

Choose a nonzero functional f maximizing |mu_hat(f)|, H=ker f, and write n_r for the occupancies of S on the f-fibers, r the least absolute signed residue. Let E=sum_r r^2 n_r. Fourier inversion at a missing point gives |mu_hat(f)|>=1/(M-1), hence
    E <= (2p^2/pi^2) log(M-1).                                (8)
A stronger bound uses D=min(M-1,F(m)-1), the upper bound on the counterexample's support. Parseval and Cauchy--Schwarz give
    sum_{g!=0}|mu_hat(g)|^2 >= M/D-1.
The SAME maximum coefficient f satisfies |mu_hat(f)|^2>=(M-D)/(D(M-1)), so also
    E <= (p^2/pi^2) log((M-1)D/(M-D)).                          (9)

For any R>0 with E<=mR^2/5 put w_r=max(0,1-r^2/R^2). Then sum n_r w_r>=4m/5. The weights squared are even and decreasing in the absolute value of r; comparing the positive integer tail with the integral on [0,R] gives
    sum_r w_r^2 <= 1+16R/15.
By Cauchy--Schwarz,
    sum_r n_r^2 >= (16m^2/25)/(1+16R/15).                     (10)
The left side minus m counts ordered pairs of distinct S-elements in a common f-fiber. Their differences are nonzero and lie in H.

We claim this count exceeds
    4(p-2) (1+p+...+p^(d-2)).                                  (11)

For p>=29 use m>=(7/5)p^(d/2), which follows from m+1>=sqrt(2(M+1)) and M>=29^3. If d=3, (8) allows R^2=(50/21)sqrt(p)log p using pi^2>9. Since log p/sqrt(p)<=2/3 (from the logarithm bound in section 2), R<(13/10)sqrt(p). The lower bound (10) minus m is increasing in m once positive; at m=(7/5)p^(3/2), divided by p^2, it is at least
    (784/625) p/(1+(104/75)sqrt(p)) - 7/(5sqrt(p)).
As a function of sqrt(p) this is increasing. At sqrt(p)=269/50<sqrt(29) it equals 10751477842/2666966875>4. Thus the collision count is >4p^2, which exceeds (11).

If d=4, (8) permits R^2=(200/63)log p <=(400/189)sqrt(p)<(9/4)sqrt(p). At m=(7/5)p^2, the bound divided by p^3 is at least
    (784/625)p/(1+(8/5)p^(1/4)) - 7/(5p).
It increases with p^(1/4) and exceeds 4 already at p=16. Hence the collision count is >4p^3, again stronger than (11).

For p=13,17,19,23 we use exact finite inequalities, combining (8) and (9). Define k1=ceil(log2(M-1)), k2 the least nonnegative integer with 2^k2(M-D)>=(M-1)D. Since pi^2>49/5 and log 2<7/10, the energy satisfies E<=A/98 where
    A=min(14p^2 k1, 7p^2 k2).
Set u=ceil(5A/(98m)), with integer weights w'_r=max(0,u-r^2). Then sum n_r w'_r>=mu-A/98. Let W=sum (w'_r)^2 over the p residues. The exact check verifies for every dense m with m^2<=4M that
    V=98mu-A>0,
    V^2 > 98^2 W [m+4(p-2)(1+p+...+p^(d-2))].
Cauchy--Schwarz gives (11). The finite check has 980 rows across the four primes and two ranks, using only integer arithmetic. Both log 2 and the cutoff log bounds are certified by truncated positive exponential series.

## 6. Extracting a full affine line and concluding

For a line L contained in H, let n_i denote the occupancies on its affine cosets and W_L=sum_i floor(n_i^2/4). If W_L<p-1, the unordered pair count along L is sum binom(n_i,2)<=2W_L<=2(p-2). Every unordered pair in a common f-fiber has a unique difference direction L in H. If every line of H had W_L<p-1, their ordered pair count would be at most (11), contradiction. Therefore some L has W_L>=p-1.

Write a=|S intersect L| and w(a)=floor(a^2/4)<p-1 (otherwise restricted sums of S intersect L fill L, violating aperiodicity). We can extract a subset B of S whose sums contain one full affine L-coset, with
    |B outside L| <= 2(p-1-w(a)).                              (12)
Take ALL a terms in the origin L-coset first. For the other cosets greedily take terms to supply the remaining growth p-1-w(a): an occupancy n>=2 costs n<=2floor(n^2/4), and if a bin can supply the last positive deficit g, its least sufficient occupancy is <=2g. Restrict each chosen group of x_i terms in its affine line to floor(x_i/2)-term sums. Dias da Silva--Hamidoune and Cauchy--Davenport then fill an affine L-coset since the total growth is >=p-1. All selected origin terms lie in L, so they cost nothing in the nonzero projection. This is stronger than merely extracting a set of <=2(p-1) terms without accounting for the origin.

Project S minus B to G/L and lift the stabilizer of its subset sums to a subspace P containing L. Its quotient support Zbar in G/P is aperiodic, and
    |Sigma(S)| >= |P| |Zbar|.
If P=G then S fills G, impossible. Write c=|(S minus B) outside P|. If dim P>=2, (12) gives
    c >= m-|S intersect P|-2(p-1).
When d=3, P is a plane with at most 2p-3 terms by the critical number, so c>=m-4p+5>=p-1: density gives m+1>=sqrt(2p^3)>5p for p>=13. The quotient is full, hence S fills G, contradiction.

When d=4, |S intersect P|<m/sqrt(p) by (1) and m>=p^2 by density. Thus c>m(1-1/sqrt(p)-2/p)>m/2 for p>=13. Apply (5), since the extracted nonempty B guarantees each layer has fewer than m terms. As |P|>=p^2>=4(p-2), multiplying by |P| gives a bound strictly greater than F(m).

Finally suppose P=L. The number of nonzero residual projections satisfies
    c>=m-a-2(p-1-w(a))>=m-(2p-1),                             (13)
using the elementary integer inequality a-2floor(a^2/4)<=1. We can apply the full layer estimate (4) to the aperiodic quotient support. For p=13,17,19,23, the same exact dense scalar check proves
    p Lambda_p(m-(2p-1)) >= F(m).
Since Lambda is nondecreasing, (13) yields the contradiction.

For p>=29, density gives c>=5m/7: indeed 2p/m<=(10/7)/sqrt(p)<=2/7. In rank three, c<=m<2p^(3/2)<=(p-1)(p-2) (for p>=29), so every layer has the full triangular bound. Hence
    4p Lambda_p(c) >= 4p+2c^2+2pc > m^2+2m+4,
using c>=5m/7. In rank four, c>= (7/5)p^2-2p+1 >=(p+2)(p-2), and each layer size is <=T0 by the global cutoff. Thus all layers have H_p(t)=t(t+1)/2, one below the full triangle-plus-one bound. Here
    4p Lambda_p(c) >=4p+2c^2+2pc-4p(p-2).
The term 2c^2>m^2 as above, and 2pc-2m>4p(p-2) since c>=5m/7, m>=p^2, and p>=29. Again the product exceeds the required threshold. Every dense case is impossible. The theorem follows.

## 7. Exact evidence and scope

[Exact Python certificate](../sims/prime_all113.py), SHA adc68d4aa1210cff20d8cc57d30981ee97cbd643, runs with the standard library only: 18,513 sparse scalar rows and 980 dense rows PASS, plus the four rational cutoffs and analytic constants. No floating-point optimization, enumeration of sets, or heuristic search appears in the proof. [Lean scalar certificate](../sims/PrimeAll113.lean), SHA c9a15b2abd80ac9509e3bd668c8031475130ec8e, was replayed in Lean 4.36.0-rc2 with --error=hasSorry, exit 0. The declarations log_bounds, small_cutoffs, collision_endpoints, sparse_check, dense_check are axiom-free; line_loss depends only on propext and Quot.sound. It checks the same finite Boolean arithmetic and elementary origin-line loss bound. The group theory and Fourier argument are analytic, not claimed end-to-end formalized.

For exponent 2 an aperiodic S must be empty: {0,x} is periodic by any nonzero x of order 2, and adding the other terms preserves the period. For p=3,5,7,11 the prior dossier contains complete author-level proofs, with their stated independent review statuses. Thus all prime exponents are covered at author-proof level; this is a substantial subclass, not a resolution of BGGH in arbitrary finite abelian groups. Mixed prime-power exponents remain the main frontier. Independent reviewers should especially check the exact minimality dependence (layers in quotients and extracted terms), capped triangular bound, same-maximizer use of (8),(9), and origin-line accounting (12),(13). The external priority of the uniform theorem is HOLD.
