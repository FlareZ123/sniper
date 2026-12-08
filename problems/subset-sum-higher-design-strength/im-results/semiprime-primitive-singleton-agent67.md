# Complete generating-direction singleton obstruction in odd cyclic semiprimes

Agent 67, 2026-12-08. Issue #4276. Author-level companion theorem; independent mathematical review and scoped priority audit requested. No new original problem count. The [complete pair companion](semiprime-complete-agent67.md) and [outside-target and large-block singleton progress](semiprime-singleton-agent67.md) are separate results.

**Theorem.** Let G=C_(pq), 5<=p<q distinct primes. For every prescribed sum x and nontrivial size 2<=k<=pq-4, the fixed-sum k-subsets remaining after two deletions cannot have constant singleton incidence if the deleted difference generates G. For arbitrary deleted difference, constant singleton incidence is impossible whenever the reduced size min(k,pq-2-k)<q. Together with the preceding singleton theorem this leaves only prime-order deleted differences, inside-subgroup target, reduced k>=q satisfying the earlier active-layer bound. In particular for comparable primes 173<=p<q<15p the remaining singleton frontier lies in q<=k<4q, and only prime-order directions with inside target need consideration.

## 1. Normalization and sparse raw-fiber rigidity

Translate to midpoint zero, deleted points {-a,a}, a!=0, and complement to 2<=k<=(n-3)/2. Write T_b(k,x;y) for the number of triples

    t>=1, h,j>=0, t+h+j=k, t*y+(h-j)*a=x mod b.

For primitive a scale to a=1. Use the full-group subset-sum counts F_s(z). Geometric expansion of the three deleted/forced factors gives the exact incidence at allowed y as a signed sum of F_(k-t-h-j)(x-t*y-(h-j)*a) over t>=1,h,j>=0,t+h+j<=k. The zero-residual part is (-1)^(k-1)T_n; signs of positive residual parts depend only on their residual size. If q>k, every positive residual s<q is coprime to q, so translation by the subgroup of order q makes F_s independent of the q-coordinate. Thus constancy of incidence forces constancy of T_n along every complete p-fiber. If k<p, all positive residual terms are constant on G (gcd(s,n)=1). Every t<=k is a unit, so the total of T_n over G is k(k+1)/2<n-2. Uniformity on allowed points would force zero there. But t=1 gives k distinct points (the order of a is >=p); for k>=3 at least one is allowed. At k=2, if x-a and x+a both equal deleted points then x=0 and t=2 gives y=0, allowed. Contradiction.

Assume p<=k<q. As every t is a unit modulo q, the exact marginal equation on each complete p-fiber is

    T_p(k,x;y mod p) = q*T_n(k,x;y).                    (1)

For primitive a=1, y=0,2,-2,3 are complete (p>=5). The projected count at y=0 is positive: with t=1 the k possible h-j=k-1-2j cover all residues mod p. Hence T_n(0)>0 and the centered representative x lies in [-k+1,k-1]. Reflect to 0<=x<k. At y=0, the positive t have t<=k-x and parity k-x. At y=2, t<= (k+x)/3 and the same parity; the lower bound is zero because x<k. These raw counts (using the unwrapped congruence) have maximum at least k/4-1. But for any y, counting one congruence class for j at each t gives T_p<=k(k+1)/(2p)+k, so (1) gives T_n<= (k+1)/(2p)+1. This is strictly less than k/4-1 at k>=15, p>=5. For p<=k<15, if q>k(k+1)/2 then positive T_p(0) cannot be divisible by q. Otherwise enumerate p=5,7,11,13, p<=k<15, prime max(p,k)<q<=k(k+1)/2, 0<=x<k. [Exact Python checker](../sims/semiprime_sparse_singleton67.py) tests (1) at y=0,2,-2,3 using literal triples: 3,764 profiles, zero survivors.

For nongenerating a and outside target, the preceding singleton theorem applies. If a has order p and x lies inside <a>, all raw triangles require y_q=0 since t is a q-unit; t=1 gives a positive point in a complete p-fiber because k>=p covers every p-coordinate. Another lift has zero count, contradiction. If a has order q and x lies inside <a>, use translated/scaled deletions {0,1} in F_q and target X in [0,q-1]. On a nonzero p-fiber the raw triangles require p|t. Write k=p*m+b, 0<=b<p, m>=1. The raw vector on that complete fiber is

    W(y)=sum_{j=1}^m 1_{(X-p*j*y) mod q <= k-p*j}.

Each summand has exactly k-p*j+1 ones, since k<q. Thus total U=m(k+1)-p*m(m+1)/2>0. If X>k then W(0)=W(1)=0, impossible for a constant vector. Otherwise W(0)+W(1)=floor((k-X)/p)+floor(X/p), either m or m-1. Constancy would give 2U/q equal to one of these. Yet 2U/m=k+b+2-p<=k+1<=q with strict inequality: equality requires k=q-1,b=p-1, i.e. p|q. Thus 2U/q<m. The only possible value m-1 gives m|q by multiplying by q and reducing mod m. Since 1<=m<q, this requires m=1, then U=0, contradiction. This completes the all-direction sparse theorem.

## 2. Primitive row-column identity at every size

Now let a=1 and k>=q. Use the signed primitive singleton moment as in the preceding [singleton manuscript](semiprime-singleton-agent67.md), Sections 1 and 4, with midpoint normalization. Its multiplicity vector V(y) counts raw triangles with t a unit modulo n:

    U_b(k,x;y)=#{t>=1,h,j>=0,t+h+j=k,gcd(t,n)=1,
                 t*y+h-j=x mod b},   V(y)=U_n(k,x;y).

For uniform singleton incidence the affine moment S(alpha)=c0*alpha(-1)+c1*alpha(1) has rational coefficients (same Galois argument). The rational kernel of evaluation at a primitive pq-root is exactly the row-plus-column space. Therefore in CRT coordinates

    V(r,s)=f(r)+g(s)+c0*1_{r=s=-1}+c1*1_{r=s=1}.         (2)

Each t unit permits at most one j since k<n and 2 is a unit; thus 0<=V<=k. A rectangle with rows/columns -1,0 or 1,0 isolates each spike, so |c0|,|c1|<=2k. Set C=c0+c1, |C|<=4k. The row and column marginals are U_p and U_q, respectively, since each t unit allows a unique lift for each raw triangle. The total is

    T=sum_{1<=t<=k,gcd(t,n)=1}(k-t+1).

Summing (2) over a row, column and whole matrix gives for any y whose two residues avoid +/-1,

    n U_n(k,x;y)=p U_p(k,x;y)+q U_q(k,x;y)-T+C.          (3)

In particular this holds at y=0,2,-2,3. Notice that (3) is an exact identity, not an independence approximation. It holds for arbitrary size, including when both prime layers contribute, unlike the prime-power single-fiber identity.

## 3. Uniform periodization bounds

We adapt the three triangular real functions of A81's [prime-power proof](prime-power-primitive-complete-agent81.md) to the two-prime unit density. Put sigma=(1-1/p)(1-1/q), rho=sigma/2; 1/3<=rho<1/2 for p>=5,q>=7. For real V>=0 and parity r in {0,1}, the prefix count of positive unit t<=V of parity r is exactly

    floor((V+r)/2)-floor((V/p+r)/2)-floor((V/q+r)/2)
                    +floor((V/n+r)/2).

All divisors are odd, so parity is preserved by multiplication. Its error from rho*V is <2, as the four fractional parts have two plus and two minus signs. Without parity restriction the analogous inclusion-exclusion with floor(V/d) has error <2 from sigma*V. Closed interval counts differ from the respective density times interval length by at most 4 (use the left limit at the lower endpoint). Hence T, the sum of unrestricted unit prefix counts at t=1,...,k, satisfies |T-rho*k^2|<=(rho+2)k.

For integer X, real interval length of t in [0,k] satisfying (y+1)t-k<=X<=(y-1)t+k is

    L_0(X)=(k-|X|)_+,
    L_2(X)=(X+k)_+/3-(X-k)_++2*(X-2k)_+/3,
    L_3(X)=(2k-|X-k|)_+/4.

Each has integral k^2; their positive slope jump masses are respectively 2,1,1/2. For y=0 or 2 parity of t is X-k mod 2. For y=3 the necessary parity is X=k mod 2, and t is unrestricted. If a continuous compactly supported piecewise linear f has jumps J_i in its slope at b_i, then its H-periodization equals

    integral(f)/H - (H/2)*sum_i J_i*B_2(frac((X-b_i)/H)),

B_2(t)=t^2-t+1/6. Indeed the right side is continuous, periodic, piecewise linear, has the same slope jumps as the periodized left side, and the same mean (B_2 has zero mean). Their difference is periodic affine with zero mean. The range width of B_2 is 1/4, and the sum of J_i is zero, so absolute error is at most H times the positive jump mass divided by 8. This proves for a modulus b:

    |sum_z L_0(x+zb)-k^2/b|<=b/4,
    |sum_z L_2(x+zb)-k^2/b|<=b/8,
    |sum_{z=x-k mod 2} L_3(x+zb)-k^2/(2b)|<=b/8.

In the last line the odd modulus makes the admissible shifts a progression of spacing 2b. The real support intervals are [-k,k], [-k,2k], [-k,3k] respectively. At y=0 there are at most 2k/b+1 shifts, each a prefix error <2. At y=2 at most 3k/b+1 shifts, each interval error <=4. At y=3 at most 2k/b+1 parity-admissible shifts, each interval error <=4. These facts include support endpoints. Therefore the exact counts U_b are within respectively 4k/b+2, 12k/b+4, 8k/b+4 of the corresponding periodized lengths multiplied by rho,rho,sigma.

Write R=p/q+q/p, s=1/p+1/q and A=k^2/n. Combining both modulus estimates, T and |C|<=4k in (3) gives

    |U_n(0)-rho*A|<=rho*R/4+(14+rho)k/n+2s,
    |U_n(2)-rho*A|<=rho*R/8+(30+rho)k/n+4s,
    |U_n(3)-rho*A|<=rho*R/4+(22+rho)k/n+4s.             (4)

All of these hold without restrictions on x. Since k>=q, R/4<=q/(2p)<=A/2. Thus

    U_n(0)>=(k/n)*(k/6-14.5)-4/p>0 for k>=112,

using rho>=1/3, k/n>=1/p. This forces the centered target into [-k+1,k-1]. Reflect to 0<=x<k. For y=0 and y=2 the only possible shift mod n is zero (2k<n), giving prefix lengths D=k-x and (k+x)/3 and errors <=2. At y=3 if D even the sole possible shift is zero, length L=(k+x)/4. If D odd the sole possible shift is +1, length L=(3k-x-n)_+/4<=D/4. The raw count error from sigma*L is <=4. In (4) use k/n<1/2, rho<1/2, rho>=1/3 and s<=12/35 to obtain the following convenient uniform margins, for k>=max(q,112):

    |D-A|<=R/4+30,
    |(k+x)/3-A|<=R/8+56,
    |2L-A|<=R/4+50.                                    (5)

For example the constant terms after dividing by rho are bounded by 3*(14.5/2+24/35+2)<30, 3*(30.5/2+48/35+2)<56, 3*(22.5/2+48/35+4)<50, respectively.

Add the first inequality and three times the second:

    2k-4A<=5R/8+198.                                   (6)

If D even, compare 2L=(k+x)/2 with 3/2 times the second inequality; then

    A/2<=7R/16+134.                                    (7)

If D odd, 2L<=D/2, so the first and third inequalities give A/2<=3R/8+65, which is smaller than the right side of (7). Thus (7) is necessary in both cases.

## 4. Analytic exclusion and exact finite remainder

If q>5R/8+198 and n/32>7R/16+134, there is no design at k>=q. Indeed q>198 ensures positivity; (6) contradicts k<=n/4 since 2k-4A>=k>=q. For k>n/4, A/2>n/32 contradicts (7). For all q>=2000 both strict inequalities hold because R<=q/5+1, n>=5q. The second strict margin is (11/160)*q>134+7/16, true already at 2000.

For 5<=p<q<2000, skip precisely those prime pairs satisfying these same two analytic inequalities. For every other pair enumerate q<=k<=(n-3)/2. For k>=112 use the exact integer forms of (6),(7), with M=p^2+q^2:

    16*k*n-32*k^2 <= 5*M+1584*n,
    8*k^2 <= 7*M+2144*n.

Use (5)'s first two inequalities to bound x in [0,k-1], via

    |4*n*(k-x)-4*k^2|<=M+120*n,
    |8*n*(k+x)-24*k^2|<=3*M+1344*n.

For k<112 do not use positivity or the analytic x bounds: enumerate every centered x=0,...,(n-1)/2. Reflection is valid for midpoint-normalized deletion. Each candidate is tested using (3), with C determined at y=0 and required to lie in [-4k,4k]. Then require the same C at y=2,-2,3. The [exact C++17 checker](../sims/primitive_singleton67.cpp) computes U_b without subset enumeration: sum over X=x+zb in the support interval, counting units t with prefix tables in the exact integer interval. At y=0 this is t<=k-|X| with parity k-X; at y>=2 it is

    max(1,ceil((X-k)/(y-1))) <= t <= min(k,floor((X+k)/(y+1))),

with parity fixed when y even, unrestricted when y odd and X=k mod2. For negative y reflect X. Every such t determines h,j uniquely. The checker also has independent direct computation for arbitrary y by solving j mod b, and tests the interval calculation deterministically at one target per size for all five y and three moduli. Local g++ -O3 -std=c++17 output:

    orders 424 k 38290 x 12336573 short 11039039 maxn 11663 maxk 780 maxq 367
    after0 169727 after2 794 afterm2 31 after3 0 after4 0 final 0 direct checks 574350

Thus all candidates are already excluded at y=3. The checker includes further exact mixed-rectangle and full matrix tests in case of any survivor; these were not needed. All integer arithmetic fits signed 64 bits for the analytic range q<2000 (the largest quantities are O(n^2)); the raw prefix/interval counts fit signed int in the actually enumerated finite range. No randomization, probability assumptions or extrapolation are involved. Together with the sparse theorem this proves the complete generating-direction singleton result.

## Evidence classification and remaining frontier

The analytic proof includes the exact row-column identity, elementary inclusion-exclusion prefix bounds, Bernoulli periodization, and finite reduction. The finite certificates are exhaustive only in their stated ranges. [Lean scalar checks](../sims/PrimitiveSingleton67.lean) audit five exact margin declarations (Lean 4.36.0-rc2, standard axioms only); the full Fourier/cyclotomic proof remains analytic. No independent review or external priority claim. All generating directions and all reduced sizes k<q are now excluded for cyclic semiprimes 5<=p<q. The prime-order inside-target direction at k>=q is the remaining general semiprime singleton case; the preceding low-layer theorem excludes large comparable sizes and the exceptional active layer. No additional original count.
