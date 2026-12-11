# Complete high-prime obstruction by raw triangle fibers

**Agent 81, 2026-12-11. Author-level theorem; independent review requested.**

## Theorem

Let G be a finite abelian group of odd mixed-prime order n. Delete two distinct elements from G, and let N(y) count the k-subsets of the remaining elements with a specified sum which contain y. If 2 <= k <= (n-3)/2 and some prime p | n satisfies p > k, then N(y) is not constant on the remaining elements. No restrictions on the direction, the target, the number or orders of the other primary components, or the ranks are necessary.

For arbitrary original block size use complementation in the punctured ground: if counts are constant then complementary counts are constant as well, at the complementary target. Thus k here is the reduced block size.

The theorem strengthens and supersedes the separated-primary sparse theorem in [the preceding checkpoint](high-prime-fiber-agent81.md): it removes the condition that all other primary orders be at most k/14. In particular it covers the entire mixed-prime branch where the largest prime divisor exceeds the reduced block size. The proof below is self-contained and does not require the earlier prime-layer, digit-lift, semiprime or aligned raw-range theorems.

## 1. High-prime reduction

Translate the deleted points to 0,b, translating the target to t. Decompose G=A x H with A its nontrivial p-primary group and |H|>1. For y=(v,w) put

    R(v,w) = #{ (i,j): i>=1, j>=0, i+j<=k, i(v,w)+jb=t }.

For any two allowed points (v,w),(v',w) with the same complementary coordinate,

    N(v,w)-N(v',w)=(-1)^(k-1)(R(v,w)-R(v',w)).                (1)

Indeed, for a character chi of order Q, the full generating product is (1+z^Q)^(n/Q) because Q is odd. The character contribution for a forced point y is

    chi(-t) z chi(y) (1+z^Q)^(n/Q)
      / ((1+z)(1+z chi(b))(1+z chi(y))).

Average over characters and extract degree k. Characters trivial on A cancel in the difference at fixed w. Every other character has Q>=p>k, so its numerator contributes only 1. Expanding the denominators gives the common sign (-1)^(k-1) times the raw-triangle character sum. The difference for characters trivial on A is again zero, so orthogonality proves (1). All expressions are formal power series up to degree k; there are no convergence issues.

Suppose singleton counts are constant. Call a complementary fiber **complete** if w is neither 0 nor b_H; every high coordinate is then allowed. By (1), R(v,w) is constant in v on each complete fiber. Since every 1<=i<=k<p acts bijectively on A, its sum over v is

    S(w)=#{(i,j): i>=1, j>=0, i+j<=k, iw+j b_H=t_H}.         (2)

Thus |A| divides S(w) on complete fibers. On incomplete fibers (1) still gives raw constancy on all allowed high coordinates.

For k=2, the prescribed-sum pairs on the allowed ground are a matching, with at least one edge: the corresponding matching on G has (n-1)/2 edges and deleting two points removes at most two edges. The allowed ground has odd cardinality, so its matching cannot have positive constant vertex degree. Hence take k>=3.

First exclude b_H=0. In this case b_A!=0.

* If t_H=0 and a prime q<=k divides |H|, take w of order q. Then w!=0 is complete and S(w)=h(2k+2-q(h+1))/2 with h=floor(k/q)>=1. We have h<p, and the second factor is positive and at most k+1<=p. Equality to p would give p=k+1=q(h+1), impossible since q!=p. Thus p does not divide S(w).
* If t_H=0 and all prime divisors of |H| exceed k, every nontrivial character of G has order greater than k, so the same expansion proves N(y)=constant+(-1)^(k-1)R(y) globally. Every w!=0 has R(v,w)=0 because i<=k acts bijectively on H. At w=0, use i=1 and j=0,1,2: the three resulting high coordinates are distinct (the nonzero b_A has order at least p>k), so one is allowed and has positive raw count.
* If t_H!=0, let e=ord(t_H) (odd, at least 3). The fibers at w=t_H,-t_H are complete. If e>k, S(t_H)=k<p is positive. If e<=k, let h_+=floor((k-1)/e)+1, h_-=floor((k+1)/e). The respective sums are h_+(2k-e(h_+-1))/2 and h_-(2k+4-e(h_-+1))/2. Both h factors are positive and smaller than p; both second factors are positive and less than 2p. The latter bound for the minus case follows from e(h_-+1)>=2e>=6. If both sums were divisible by p, both second factors would equal p; subtraction would force e | 4, impossible.

Now b_H!=0; write B=<b_H> and D=|B|>=3 odd. The three pairs i=1,j=0,1,2 give three different complementary coordinates t_H-jb_H, so at least one complete fiber has positive S(w). Since S(w)<=k(k+1)/2<p^2, its divisibility by |A| forces |A|=p. If b_A=0, any positive fiber has support on at most k high coordinates (one for each i), contradicting its constant positive raw count on p>k coordinates. Normalize A=F_p and b_A=1; denote the least residue of t_A by T.

At a positive complete fiber, the raw count for v=0 requires j=T (because 0<=j<k<p), and the count for v=1 requires i+j=T. Therefore 1<=T<=k-1. Also, for each i, the possible j in (2) lie in one residue class modulo D, if any. If D>=k there is at most one possible j per row, making S(w)<=k<p, impossible. Hence

    3<=D<k,    1<=T<=k-1.                                    (3)

Set delta=t_H-T b_H. In a complete fiber we have the exact endpoint formulas

    R(0,w)=#{1<=i<=k-T : iw=delta},
    R(1,w)=#{1<=i<=T   : i(w-b_H)=delta}.                     (4)

These formulas also hold at incomplete fibers whenever the point evaluated is allowed.

## 2. Target in the deleted-direction subgroup

Suppose t_H in B. First handle delta=0. Let w=b_H/2, which is neither deleted complementary coordinate because doubling is an automorphism and b_H!=0. It has order D. At high coordinate 1/2 in F_p, every pair i=2r,j=T-r, 1<=r<=min(T,k-T), solves the raw equation. Thus R(1/2,w)>=min(T,k-T). On the other hand (4) gives the two endpoint counts floor((k-T)/D) and floor(T/D), whose minimum is strictly smaller than min(T,k-T). This contradicts raw constancy.

Hence delta!=0. Write t_H=J b_H for 0<=J<D. Put

    L = #{j : 0<=j<=k, j=J mod D},
    J' = k - (J+(L-1)D),
    a = #{j : 0<=j<T, j=J mod D},
    c = #{j : T<j<=k, j=J mod D}.

We have L>=1, 0<=J'<D, a+c=L because T!=J mod D, and k=J+J'+(L-1)D. The raw totals of the two incomplete fibers are

    S(0)=sum_(j=J mod D,0<=j<=k)(k-j),
    S(b_H)=sum_(j=J mod D,0<=j<=k)j.

The raw counts at the deleted high coordinates (0,0) and (1,b_H) are both zero since delta!=0. At (1,0) the raw count is a; at (0,b_H) it is c. These are allowed points, so incomplete-fiber raw constancy implies

    (p-1)a=S(0),       (p-1)c=S(b_H).

Adding gives (p-1)L=kL, hence p=k+1 and k is even. Summing the arithmetic progression for the second equation gives

    k(2c-L)=L(J-J').                                         (5)

But L |J-J'| < k: for L>=2, use |J-J'|<D to obtain

    k=J+J'+(L-1)D >= |J-J'|+(L-1)D > L |J-J'|.

For L=1 we have k=J+J'>D by (3), so both J,J' are positive and |J-J'|<k. Thus (5) forces 2c=L and J=J'. Now L is even and D odd, so k=2J+(L-1)D is odd, contradiction.

This completes the inside-subgroup target case for every possible H, not just cyclic H.

## 3. Target outside the deleted-direction subgroup: raw-total rigidity

Suppose t_H notin B. Work in the subgroup C=<b_H,t_H> of H, so C/B is cyclic of odd order e>=3 generated by t_H+B. Define

    W = {w in C : w+B generates C/B}.

Every w in W is a complete fiber. For each such w there is a unique r=r(w) in {1,...,e-1} with gcd(r,e)=1 and rw+B=t_H+B. The indices i that can contribute to S(w) are exactly i=r+ae for integers a>=0 with i<=k; for each such index the congruence in j is solvable in exactly one residue class modulo D, since t_H-iw in B.

If e>k, at w=t_H only i=1 contributes, giving 1<=S(w)<=k<p, a contradiction. So e<=k.

For any two w,w' in W, couple their rows r+ae,r'+ae by equal a, allowing empty rows beyond k. The interval lengths for the possible j are max(0,k+1-r-ae) and max(0,k+1-r'-ae), differing by at most e-2. In an interval of length L0 the count of one congruence class modulo D is between floor(L0/D) and ceil(L0/D). Hence each pair of rows differs in count by at most

    ceil((D-1+|r-r'|)/D) <= 1+ceil((e-3)/D) <= ceil(e/3).

There are at most ceil(k/e) coupled rows. Since e>=3, D>=3, and e<=k,

    |S(w)-S(w')| <= ceil(k/e) ceil(e/3) <= k < p.              (6)

For the middle inequality, ceil(k/e) <= 2k/e for k>=e, and ceil(e/3)<=e/2 for every integer e>=3. This also handles empty rows. By (2) both totals are divisible by p, so they are equal. The total at w=t_H is positive from (i,j)=(1,0); thus every w in W has S(w)=p u for one positive integer u. Raw-fiber uniformity and (4) now imply

    #{1<=i<=k-T : iw=delta}=u>0   for every w in W.           (7)

This is the crucial rigidity statement: the uniform raw endpoint count is independent of every complementary coordinate with primitive quotient image, not merely of high coordinates.

## 4. Outside-subgroup target: cyclic reduction and strict coset comparison

Since delta+B=t_H+B, we have delta+b_H in W. From (7), some positive i satisfies i(delta+b_H)=delta. Thus delta, and also b_H=(delta+b_H)-delta, lie in <delta+b_H>. Consequently C is cyclic, with order eD.

Decompose this cyclic C=C_1 x C_2, where C_1 has exactly the prime-power factors whose primes divide e and C_2 has the remaining factors. In particular C_2 lies in B. Write delta=(delta_1,delta_2). The element w_0=(delta_1,0) belongs to W; (7) forces delta_2=0. If C_2 were nontrivial, choose a generator g_2 of C_2 and put w_1=(delta_1,g_2), again in W. The indices in (7) for w_1 are a subset of those for w_0, with the additional condition i g_2=0. But i=1 is counted for w_0=delta and not for w_1; it is in range by (3). This contradicts equality in (7). Thus C_2 is trivial: every prime divisor of D divides e.

Now compare the two distinct quotient cosets t_H+B and -t_H+B, both subsets of W of cardinality D. Their raw totals, summed over complementary coordinates, must agree by (6). In the first coset only indices i=1 mod e contribute; in the second only i=-1 mod e contribute. Every such index is coprime to D. For each such index and each 0<=j<=k-i, there is exactly one w in the relevant coset solving iw+j b_H=t_H: multiplication by i is bijective on B, and the quotient condition holds. Therefore these two summed totals are exactly

    S_+ = sum_(a>=0) max(0,k+1-(1+ae)),
    S_- = sum_(a>=0) max(0,k+1-((e-1)+ae)).

Every term of S_+ is at least the paired term of S_-, and the first is strictly greater since k>=e>=3. This contradicts equality and completes the theorem.

## Scope and reproducibility

This proof is a full analytic resolution of the high-prime **subcase**, not a resolution of the entire mixed-prime conjecture. The remaining mixed-prime cases have every prime divisor at most the reduced k. The previous separated-primary proof is retained for its independent layer/digit techniques, but its final sparse theorem is subsumed here.

Run [high_prime_complete81.py](../sims/high_prime_complete81.py) for exact arithmetic and raw-fiber diagnostics: 905,800 row-bound checks, 124,251 ceiling-product checks, 1,123,150 inside-gap checks; 269,568 direction-target-k triples (cyclic orders 3..51 odd through k=80, four noncyclic groups with every nonzero direction), 174,252 quotient bounds, 292 high-prime gcd survivors, 28 incomplete/complete endpoint survivors, zero raw-uniform survivors. [HighPrimeComplete81.lean](../sims/HighPrimeComplete81.lean) checks twelve public arithmetic declarations, with only standard propext, Classical.choice and Quot.sound, no sorry or native_decide. The infinite theorem is not inferred from the diagnostics. No claim is made of end-to-end Lean formalization or independent verification. No change to the original-solution count.
