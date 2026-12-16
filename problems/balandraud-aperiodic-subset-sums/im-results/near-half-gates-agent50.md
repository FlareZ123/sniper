# Near-half gates from half-size compression and rank-only splitting

Agent 50, 2026-12-12, issue #4848. **Conditional analytic/computational replacement of the strong triangle (lift h>=5), endpoint projection and signed-envelope gates, and a single robust split theorem for all M>1125.** Combined with the preceding ternary faithfulness theorem, all strong near-half bounds follow. The finite work is parameterized by half size, not group order: 14,324 triangle profiles (20 refined), 3,932 endpoint profiles (112 refined), 188 rank profiles. The analytic tail begins at half size 100. No claim to solve unrestricted BGGH or a new original problem. Independent review and external priority HOLD.

Inputs: [A11 saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f; [A94 M<=1125 cutoff](odd-cutoff-1125-agent94.md), 40025a234cf36b571a395ca7e8a61a7d0d8da316; [A14 conditional review](mixed-odd-cutoff-review-agent14.md), eeae0ac51a3ca4847bc6744c1e67b7f077d64c2e; [all-order prime cap](prime-bin-gate-agent50.md), 86a2267d4548b6a80733d19ecaf1ae5d45f386f8; [all-order structural gate](structural-gate-agent50.md), 5d8c0cac43764da2fbc1903260242f83433ea7a3; [ternary half faithfulness](faithfulness-agent50.md), 0430eaa67c532ad66553137e07a3e6f3617e3d1d.

## 1. Simultaneous robust splitting for the entire order range

Let G be the ambient group of a lexicographic minimum odd counterexample of mixed order M>1125, 3|M, |S|=m, k=floor(sqrt(M)). Put F(m)=1+floor((m+1)^2/4), T(s)=s(s+1)/2. Saturation and density give F(m-1)<M<=2F(m)-2<=(m+1)^2/2, m>=47. For any proper subgroup of order h and index q, its origin occupancy a satisfies F(a)<h, qF(a)<=F(m)-1, so a+1<2sqrt(h) and a+1<(m+1)/sqrt(q).

Write R_p=|G[p]| for p=3,5,7. In each coset of an order-three subgroup J, E_J<=1 permits at most one unordered colliding pair across all cosets. Count ordered colliding differences in G[3] using Cauchy--Schwarz over its M/R_3 cosets. Then m^2 R_3/M-m <= R_3-1, i.e.
 
    (m^2-M)R_3 <= M(m-1).
 
Since M<=(m+1)^2/2, R_3<=m+3+(6m+2)/(m^2-2m-1)<m+4; hence R_3<=m+3. There are exactly (R_p-1)/(p-1) index-p subgroups. The product R_3 R_5 R_7 divides M, and R_5,R_7<=M/3.

Separate opposite pairs into distinct colors. Reserve d=0,1 or 2 singleton terms for the larger color as required for the balanced split or the skew split (when the latter is needed, S is not symmetric and there are at least two singletons). Pair the remaining singleton terms. Orient each pair independently and uniformly. Each color is antisymmetric. For an index-p subgroup, at least O=m+1-floor((m+1)/sqrt(p)) terms lie outside. Mark n=O-d_max unreserved outside terms, where d_max=1 for odd m and 2 for even m. If j pairs contain two marked terms, each color gets at least j+Bin(n-2j,1/2) outside terms. Set P_n(t)=Pr(Bin(n,1/2)<=t), t=p+2. The maximum of P_{n-2j}(t-j) over j is at j=0: when n>=2(t+1), the convolution with two Bernoullis gives

    P_n(t)-P_{n-2}(t-1)
       = (Pr(Bin(n-2,1/2)=t)-Pr(Bin(n-2,1/2)=t-1))/4 >= 0.

The inequality uses unimodality below the midpoint; repeat with n-2,t-1. For j>t the probability is zero. Here n>=2(t+1) for every m>=47, p=3,5,7 (already true with d_max=2 at m=47, and the bound is nondecreasing).

The total probability of any failure to give both colors at least p+3 outside terms in every index-p subgroup is at most
 
    sum_{p=3,5,7} 2(R_p-1)/(p-1) P_n(p+2).
 
For m=47..60, enumerate only the prime powers R_p with R_3>=3, R_3<=m+3, and their product P dividing an admissible odd M. Existence of such M is equivalent to P times the smallest odd integer >=max(1127,F(m-1)+1)/P being <=2F(m)-2. All 188 rank profiles pass, max bound 0.826385498046875 (m=48,R_3=27,R_5=R_7=1). This relaxes all other constraints on G.

For m>=61, use n_p=floor(kappa_p(m+1))-1 for kappa=(2/5,11/20,3/5). Indeed 1-1/sqrt(p)>kappa_p and d_max<=2. Bound the respective coefficients by m+2, ((m+1)^2-6)/12 and ((m+1)^2-6)/18. The resulting sum is <1 at m=61,62,63,64,65 by exact cleared-denominator checks. For an increase of m by 5, each n_p increases by at least 2, and each coefficient increases by a factor <=5/4 (for the quadratics this follows from m^2-38m-145>=0). For n>=3t-1,
 
    P_{n+1}(t)/P_n(t)
      = (1+P_n(t-1)/P_n(t))/2
      <= (1+t/(n-t+1))/2 <= 3/4,
 
by summing the adjacent binomial coefficient ratios. All n_p satisfy n_p>=3(p+2)-1 at m=61 and thereafter. Each summand thus decreases by at least the factor 45/64 over 5 steps. This proves the probability bound for all m, without a group-order scan or a deterministic fallback. Each color has >=p+3 outside every subgroup of index p, so after <=2 deletions it still has >=p+1 outside. The quotient subset sums fill the group of order p by repeated Cauchy--Davenport.

Every half/deletion W used below of size s>=floor(m/2)-1 generates G: index three is covered, while at any index p>=5 its origin has a+1<(m+1)/sqrt(5), and (m-3)/2>(m+1)/sqrt(5)-1 for m>=47. This replaces the generation census too.

## 2. A common projection inequality

For W antisymmetric in the strong or endpoint range, lift the actual stabilizer of its quotient subset sums to a subgroup P of order h, index q. If the projection is nonfull then q>=9 by the robust split, since W is obtained by at most two deletions. Denote by a the number of W terms in P and c=s-a. The origin occupancy inequalities above hold for a, with T(a)+1<h additionally when h is prime (prime-order antisymmetric bound). The aperiodic projected subset sum has size at least z, given by

    L=min_{l prime|h} L_l,   L_3=h/3+1, L_l=(h/l)floor(sqrt(4l-5)) for l>=5,
    L=2 when h=5,a=2,
    z=max(Q(c,ceil(L/2)),
           Q(c-min(c,e_l),ceil(h/(2l)))+min(c,e_l)),

where the latter choices are available at l=3 with e_l=1 (zero for h=3 and a>0) and at l>=5 with e_l=l-2 when m>=8(l-1). Here Q is the balanced layer function, Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1), c=bt+r. Q(c,b)>=1+c^2/(4b)+c/2 and >=c+1. As in A14 section 3, orient signs to align opposite l-cosets, remove duplicates using E_l, then balance opposite P-cosets; add deleted terms back at +1 by aperiodicity. Exchanges of paired terms with the other half preserve distinctness of the sign-equivalent S. The non-dedup signed cap follows by balancing the nonorigin P-coset pairs after sign alignment. All are valid at the exact lifted period, whose quotient support is aperiodic.

In the strong range floor(m/2)-1<=s<=min(k-1,ceil(m/2)), one has s>=22, 2s-1<=m<=2s+3. In the endpoint range s=k-1, m>=2k-1, only 2s+1<=m<=2s+3 is needed (the latter follows from F(m-1)<M<(k+1)^2). Here s>=32. If an endpoint half is larger, delete to k-1 (at most two terms for the balanced or skew halves under consideration); projection size cannot decrease when restoring. In both ranges a+1<(m+1)/sqrt(q)<=2(s+2)/3. Consequently z>=s-a+1>(s+2)/3 and

    h< M/z <= 2(s+2)^2/z < 6(s+2)

for a nonfull projection. This is the key bounded domain, independent of M.

For a strong triangle, if W is valid in the sense of BGGH Thm 1.2 then the theorem gives T(s)+1. Otherwise an invalid subcollection V0 generates H of order d with |Sigma(V0)|>d/2. If H=G or its projection is full, the sumset of W has size >M/2 and hence >=T(s)+1. Otherwise P is the lift of the actual period modulo H. Each projected position contains (h/d)|Sigma(V0)| points by disjoint H-fibers, so the support size is >=z(h+1)/2. For small profiles improve the credit to

    B=min_{d|h,d>1,2^a>d/2} (h/d) max((d+1)/2,
             T(r_d)+1 if d prime, r_d+4 if r_d>=3),
    C=max(B,F(a), T(a)+1 if h prime, a+4 if a>=3),

where r_d is the least r with 2^r>d/2. If no eligible d exists there is no invalid subcollection in P. These are precisely the A14 lifted invalidity and origin bounds: the antisymmetric triple has at least seven sums and each additional term increases an aperiodic support. The required inequality is z C>=T(s)+1. The preceding ternary faithfulness theorem covers h=3.

## 3. Analytic tail shared by triangles and endpoints

For s>=100, h>=5 and a nonfull projection, we prove the stronger bound h z>(s+2)^2.

If h>=2s, then z>=s-a+1>s+2-2sqrt(h). On 2s<=h<6(s+2), the function h(s+2-2sqrt(h)) increases, since s+2>3sqrt(6(s+2)). Thus h z>2s(s+2-2sqrt(2s))>=2s(5s/7+2)>(s+2)^2 (sqrt(2s)<=s/7).

For h<2s put u=sqrt(h)<=s/7. In a usable projection mode let its effective post-dedup cardinality c' satisfy c'>=s0-2u>0, and let h/b>=R. Then

    h z >= h+R(s0-2u)^2/4+h(s0-2u)/2
        >= R s0^2/4-R s0 u+(R+1+s0/2-s/7)u^2
        >= (R/4-R^2/[4(R+1+s0/2-s/7)]) s0^2.

The last step completes a square. Use these choices:
 
* 3|h, h>=15: e=1, b=ceil(h/6)<=h/5, R=5, s0=s.
* 3 not dividing h, least prime l=5: the dedup is available, b=ceil(h/10)<=h/5, e=3, R=5, s0=s-2.
* Least prime l=7: b=ceil(h/14)<=h/7, e=5, R=7, s0=s-4.
* Least prime l>=11 with dedup available: e=l-2<=m/8-1<=s/4-5/8; R=11, s0=3s/4.
* Least prime l>=11 without dedup: l>m/8+1>=s/4+7/8; h<2s forces h prime (otherwise h>=l^2>2s), h>=29. The signed prime cap gives b=ceil(floor(sqrt(4h-5))/2)<=sqrt(h)+1/2, so h/b>=5 (h=29 direct, h>=31 by monotonicity). Take R=5,s0=s.

All c' bounds follow from a+1<2u. The normalized lower bounds h z/s^2 above increase with s>=100 (s0/s and the denominator increase). At s=100, the four distinct choices exceed 102^2 by the exact margins 43633/73, 7222/57, 220284/73 and 458937/1972. Therefore they exceed (s+2)^2 at all s>=100. The only omitted order h=9 has a<=4,e<=1,b=2; h z>=9+(9/8)(s-5)^2+(9/2)(s-5). Dividing by s^2 gives 9/8-27/(4s)+117/(8s^2), increasing for s>=100 and > (102/100)^2 there.

For the strong triangle h z/2>(s+2)^2/2>T(s)+1. For an endpoint s=k-1, M<(s+2)^2, so every h>=5 nonfull case is impossible. This simultaneously replaces the separate intermediate and unbounded near-half tails.

## 4. Small half-size certificate

For 22<=s<100 (strong) and 32<=s<100 (endpoint), only odd 5<=h<6(s+2) need be checked. For each (s,h) group all allowed cardinalities in [m0,m1], m0=2s-1 or 2s+1 respectively, m1=2s+3. Put

    lo=max(1127,(s+1)^2,F(m0-1)+1),
    hi=2F(m1)-2  (endpoint also min with (s+2)^2-1).

Let q0 and qhi be the first and last admissible q in [max(9,ceil(lo/h)),floor(hi/h)], odd and divisible by 3 if h is coprime to 3. Skip empty intervals. The origin cap is

    A=min(s,floor(sqrt(4 min(h-1,floor((F(m1)-1)/q0))-1))-1),

and additionally A<=floor((sqrt(8h-15)-1)/2) if h prime. This is a valid simultaneous upper bound. The lower z at m0 and A is a simultaneous lower bound, because Q and the dedup bound increase in c and dedup options only increase with m. For the special adaptive h=5,A=2 use the minimum with the ordinary (non-adaptive) cap at c=s-A; thus no monotonicity assumption on adaptive five. The strong case with A=0 is impossible if invalid; otherwise z(h+1)/2>=T(s)+1 pays the coarse triangle. The coarse endpoint passes if z>=qhi.

Only 20 of 14,324 strong profiles and 112 of 3,932 endpoint profiles require refinement. Refine over the 5 or 3 actual cardinalities and their origin occupancies using the same q bounds. For triangles, test the smallest feasible nonfull q, rounded up from max(q0,z+1); if it exceeds min(floor(hi/h),floor((F(m)-1)/F(a))) skip. Otherwise verify z C>=T(s)+1 with C in section 2. For endpoints, test the largest feasible q, rounded down from min(floor(hi/h),floor((F(m)-1)/F(a))); if nonfull is possible verify 2z>=q+2. Also, for the remaining odd-II critical order M=k^2+k+1 with k odd and q>=13, check z>=M/h whenever that order is in the interval. All pass: 92 refined actual triangle profiles, 80 feasible detailed nonfull cases; 321 refined actual endpoint profiles, 457 feasible detailed nonfull cases.

The endpoint overlap for h=3 holds analytically: a<=1,b=1, hence z>=F(s-1) and 2F(s-1)>=q+2 since M<(s+2)^2 and s>=32. Lifting from the actual period P back to any original subgroup H multiplies both z and q by h/|H|; the strict overlap is preserved. The full-direction consequence used in odd-II is also valid for an original direction subgroup H of index >=13: any nonfull lift P>=H with h>=5 has q>=9, but all prime divisors other than 3 of k^2+k+1 are 1 mod 3 and v_3(M)=1 when 3 divides M. Thus q cannot be 9 or 11, and the tested critical full condition applies. (The h=3 lift is impossible for H of order >=5.) If H has order 3 and is a direction in the later at-most-five-runs argument, it is ruled out there by its signed capacity; no full projection claim for h=3 is needed.

## 5. All-order signed-envelope gate

For A={0} union W union (-W), s=k or k+1, s>=33, let a=|W intersect P| and e be the number of nonzero occupied P-cosets. W generates, so e>=2. By signed capacity e>=2 ceil((s-a)/L). If h>s+1 then e h>2s+2 immediately. If 5<=h<=s+1, h/L>=5/3 by the exact prime caps and the order-three cap for h>=9. Since a+1<2sqrt(h),

    e h >= 2(h/L)(s-a) > (10/3)(s+1-2sqrt(s+1)) > 2s+2

(the last holds for sqrt(s+1)>5). For h=3, a<=1,L<=2, so e h>=3(s-1)>2s+2. Thus for every proper nontrivial P, |A+P|-|P|=e h>|A|+1. This is the needed exclusion of proper Hamidoune--Plagne representation subgroups and proper atom periods; no envelope scan.

## 6. Reproduction and status

[Python](../sims/nearhalf50.py) blob a135faf9fb8eb4dfde6799ee31d823f1da6326f8: exact integer and Fraction checks, all above counts PASS. [Lean](../sims/NearHalf50.lean) blob 7cb81da33798fe73d7b52d1b0e95a67c213761ee: 16 finite subgroup-order batches plus rank and tailbase checks, each independently compiled without warnings in Lean 4.36.0-rc2 with kernel reduction and no axioms. The combined monolithic run exceeded a container timeout; replay each theorem separately by retaining the common definitions, its set_options, theorem and print axioms. The mathematical analytic reductions are not end-to-end Lean formalized.

This replaces the A94/A14 robust-split, generation, h>=5 strong-triangle, endpoint projection/critical full-direction and envelope numeric gates. It does not replace the endpoint classification/rectification proof, E9, source comparison or independent upstream reviews. In combination with the other A50 improvements and A14's earlier independent review, a much smaller proof of the conditional mixed odd cutoff is available. The conditional all-odd theorem still depends on the independently stated coprime-to-six and pure 3-primary inputs. No original-count change.
