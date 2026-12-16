# Nonperiodic central parity obstruction and level-colour rigidity

Agent72, 2026-12-12. Complete author-level restricted theorems towards GPW Problem 18. They concern complementary Cantorvals with an achievable fast central common boundary; no general P18 resolution or new original count. The earlier period-two theorem of Agent92 is complementary: that result uses its exact periodic parameters, and does not assume monotone gap lengths between the two parities.

## Theorems

Let (a_i) be positive fast central atoms, r_i=sum_{j>i} a_j, g_i=a_i-r_i>0. Suppose the dissection-gap lengths g_i strictly decrease. C is the central subsum Cantor set.

1. If E,F are complementary regular-closed achievement Cantorvals with boundary C, the colouring of complementary gaps of C by E/F must be constant across every dissection level. For each colour, every run of its filled levels followed by an unfilled level k has an exact finite-block extraction, with min atom a_k, sum of the corresponding consecutive central atoms, and remaining achievement set equal to the canonical left tail after level k. This eliminates arbitrary node-dependent colourings and arbitrary hidden generators in this class.
2. In particular, the two alternating (odd/even) gap fillings of C can never both be achievable. No periodicity, fixed contraction, rationality, bound on adjacent ratios or special generator assumption is imposed.

The second result does not yet exclude level-colour sequences with runs of length >1. The first is a reduction to that remaining case.

## 1. Symmetric cuts force level colouring

The largest-gap lemma in [the finite-template note](../../achievement-cantorval-boundary-dimensions/im-results/finite-template-dual-obstruction-agent72.md) applies to any achievable closed set in [0,S]: at its leftmost largest bounded gap (u,v), the nonincreasing positive generator has a finite initial block of min atom v, total S-u, and residual achievement set K cap [0,u]. This last set is symmetric about u/2.

For C with strictly decreasing g_i, the only nonempty symmetric prefixes C cap [0,u] with maximum u are the full tail lengths r_j (including r_0=S) and zero. Indeed u is in C. If u>=a_1, the unique largest gap (r_1,a_1) is present and must be fixed by reflection, giving u=r_1+a_1=S. If u<=r_1, recurse on the central tail. If the recursion never stops then u=0. The open gap case is impossible. The same holds in every canonical tail.

For any cut of an achievement colour set at an endpoint u of one of its gaps, the boundary of its retained [0,u] prefix is C cap [0,u] (in the interior this follows locally, and both endpoints are boundary). Hence u is a tail mass by the symmetry lemma. The gap at dissection level k with zero-prefix endpoint is (r_k,a_k); a general level-k gap has endpoints (p+r_k,p+a_k) for a subset sum p of earlier atoms. Fast convergence gives unique central digit representation. If p+r_k=r_j, uniqueness implies p=0,j=k: for j<k the representation of r_j uses a_k, whereas p+r_k does not; j>k gives r_j<r_k. Thus a largest-gap cut of a colour, in any achievable canonical tail, is at the zero-prefix occurrence of its earliest missing level.

Induct on depth. At depth zero the two colours are both achievable and therefore symmetric. At every later depth keep, for each colour c, the last index p_c of its canonical achievable tail; all levels since p_c and before the current depth n were filled by c (otherwise its previous unfilled-level cut already advanced p_c). At least one of the two canonical colour tails at depth n is achievable, so both are symmetric on the current hull (symmetry of the closed dual follows). At the current central gap, let c be its filled colour. The other colour has no unfilled gaps from its last available tail p_{1-c} through level n-1, by the induction hypothesis that earlier levels are uniformly coloured. Its largest unfilled gap is of level n, since g_i strictly decrease. The preceding argument forces its leftmost occurrence to be the zero-prefix one, so its largest-gap cut produces the achievable left child colour tail after n. This child is symmetric. The current parent colour sets were symmetric; reflection interchanges their left and right central children. The symmetric left child of the cut colour therefore equals the right child after translation, and the same is true of its closed dual. All earlier child copies were translates by induction. Thus at depth n every cylinder has the same next canonical pair, and the next gap colour is level-uniform. Update p_{1-c}=n+1. This proves the invariant, level-colour rigidity and the stated cut budgets. The restricted colour sets remain regular closed with boundary the corresponding central tail: interior points of the cylinder inherit both original colour germs, and the endpoints are one-sided limits of interior boundary points. Both colours must occur at arbitrarily deep levels, since both interiors accumulate at zero.

## 2. Alternating case: all odd tails and exact local periods

Let O_i be the odd-relative filled Cantorval of the central tail starting at a_i. Its even dual is O_{i+1} union (a_i+O_{i+1}). If both original parity fillings are achievable, the largest-gap cut of the even dual gives O_2 achievable; the cut of each O_i gives O_{i+2} achievable. Thus every O_i is achievable, and each cut of O_i has a positive block of min B=a_{i+1}, sum A+B=a_i+a_{i+1}, and residual P=O_{i+2}. The exact parity identity is

    O_i = P union (B+P) union [B+R,A] union (A+P) union (A+B+P),
    R=r_{i+1}.

At least three atoms are required: with two, the only possible block is B,A, which does not fill the middle interval, and with one the minimum and sum are inconsistent. Hence A>=2B. Equality would force three equal B atoms and still leave (B+R,2B) uncovered. Consequently every adjacent ratio lambda_i=a_i/a_{i+1}>2.

Normalize B=1 throughout an individual block. Write a=A/B, c=a_{i+2}/B, d=a_{i+3}/B, e=a_{i+4}/B, t=r_{i+3}/B, s=R/B=c+d+t. We have c<1/2, d+t<c, t<d, s<1. The two largest gaps of P are (t,d),(c+t,c+d), of length d-t. Its largest interval component is [d+t,c], of length 2c-s, and every other interval component has length at most g_{i+4}/B<d-t. These follow directly from the alternating dissection and strict gap decrease.

For a block atom 1+h>1 with h<s, the copy 1+h+P inside O_i, restricted to [1,1+s], forces h+(P cap [0,s-h]) subset P. Reflection about s/2 gives equality on [h,s], equivalently P cap [0,s-h] is symmetric about (s-h)/2. The symmetric prefixes of P are precisely the lengths r_j/B (j>=i+1) and 0. To prove necessity, put y=s-h. If y>=d the first largest gap (t,d) is present, and reflection must send it to itself or to the only other gap of the same length (c+t,c+d). Thus y=d+t or s. If t<y<d then y is not in P, impossible; if y<=t recurse on the bottom copy O_{i+4}. The recursive lengths exhaust all positive possibilities. Conversely these prefixes are symmetric by the dissection identities. Thus the exact local periods h in (0,s) are the partial sums c, c+d, c+d+e,..., and in particular every non-minimum atom (even one with h>=s) has h>=c.

For h=s-r_j/B with j>=i+2, just to the right of s the translated P is the original P just to the right of the zero-prefix gap's lower endpoint r_j/B. If level j is filled, its first interval from s has length g_j/B; if unfilled, it misses the first open interval of that length. At h=s, P has gaps arbitrarily close to its left endpoint.

## 3. Singleton covering chain

Every x in (1+s,2) must use exactly one block atom (the residual lies in [0,s] and two atoms already sum to >=2). Thus its translate by -1 belongs to the union of h+P over the distinct positive shifts 0<h<1. List these shifts together with zero as 0=h_0<h_1<...<h_{k-1}<1. Their hulls cover [0,1], consecutive differences are <=s, and h_{k-j}>=1-js for j=1,...,k-1. In particular k>=ceil(1/s). Also k>=3: a single nonzero translate would have to contain an interval of length 1-s>2c-s, impossible.

If m is the total number of block atoms, then m>=k and, for every integer 2<=K<=k, the sum budget gives

    a+1 >= m+(K-1)-s*K*(K-1)/2.                 (C)

Indeed the K-1 last distinct shifts have the displayed lower bounds and every other atom is at least 1. This holds even if some of those lower bounds are negative. In addition h_1>=c, h_{k-1}>=1-s. If k=3 and a<3, m=3, so a-2=h_1+h_2>=1-(s-c). In a two-shift block, h_1<=s; if h_1=s, the holes just after s cannot be covered by h_2>s, hence h_1<s.

## 4. Two-shift impossibility at moderate tail ratios

Suppose all ratios from index i+1 onward are >=L=14/5. Then

    c<=1/L, d<=c/L, e<=d/L, t<=d/(L-1),
    s<=1/(L-1), d-t>=d*(L-2)/(L-1)>e.

The elementary numerical inequalities in this section are included in [CentralParity72.lean](../sims/CentralParity72.lean).

Assume k=3. We show h_1=c. If h_1=c+d, its translate misses the whole initial interval (s,s+d-t), inside (s,1) because s+d-t=c+2d<1. The other shift cannot cover this whole interval: if h_2<s its local period corresponds to a strictly deeper level and its first filled interval from s is strictly shorter than d-t, or starts with a gap; if h_2>=s it starts after s or has holes just after s. If h_1>c+d, the local-period classification gives h_1=s-r_j/B with j>=i+4. For h_2<=s the difference h_2-h_1 is at most r_j/B<=r_{i+4}/B<e<d-t. If h_2>s, the first translate must cover (s,h_2), forcing level j filled and h_2<=s+g_j/B; hence h_2-h_1<=a_j/B<=e<d-t. In both cases the two translated first largest gaps (h_l+t,h_l+d), l=1,2, overlap, and their overlap intersects (s,1): their lower endpoints exceed s and h_2+t<=s+e+t<1. This contradicts coverage. The only possible h_1 is c.

Now h_2>=c+d (by the exact period classification if h_2<s, trivially if h_2>=s). The last largest gap (h_2+c+t,h_2+c+d) of the second translate starts at or beyond h_1+s, beyond the first translate's hull. It cannot intersect (s,1), hence

    1<=h_2+c+t.                                 (A)

In particular h_1+h_2>=1-t. If h_2<=s then h_2+c+t<=2/L+1/L^2+2/(L^2*(L-1))<1, a contradiction. So h_2>s. The first interval from s of h_1+P ends at 2c, and it alone must cover (s,h_2), yielding h_2<=2c. The first largest gap (h_2+t,h_2+d) of the second translate lies inside (s,1), since 2c+d<=2/L+1/L^2<1. It must be wholly covered by the first translate. Its length d-t exceeds every noncentral interval component of P, so after shifting back by h_1=c it must lie in the central interval [d+t,c]. In particular h_2+d<=2c. Together with (A),

    1<=3c-d+t, so c>1/3.                        (B)

This implies lambda_{i+1}=1/c<3. At the next index there are exactly three atoms (since 2<a<3 there) and thus exactly three distinct singleton starts. The same argument at that index gives d/c>1/3. If all future ratios are >=H=29/10, then (B) gives

    1 <= 3c-d+t
      <= c*(3-(H-2)/(3*(H-1)))
      <= (3-(H-2)/(3*(H-1)))/H < 1,

contradiction. Thus **every sufficiently deep block has at least four distinct singleton starts whenever the tail ratios are eventually >=29/10**.

## 5. Bootstrap the liminf and exclude all remaining ratios

Let rho=liminf lambda_i in [2,infinity]. First suppose rho finite. Choose a subsequence of block indices tending to infinity with a=lambda_i ->rho. Passing to further subsequences as needed, the bounded normalized variables c,d,t,s converge, and m is constant since m<=floor(a+1). For their limits (denoted by the same symbols), all subsequent ratios are eventually >=rho-epsilon for every epsilon>0, so

    c<=1/rho, d<=c/rho, t<=d/(rho-1),
    s=c+d+t<=c*rho/(rho-1)<=1/(rho-1).          (D)

If rho<3 then eventually along this subsequence a<3, m=k=3. Section 3 gives rho>=3-1/[rho(rho-1)], forcing rho>14/5: the polynomial (3-x)x(x-1) is >1 on [2,14/5] (its sole interior maximum follows from its derivative, and both endpoints exceed 1). Thus all sufficiently late ratios are >=14/5. Section 4 gives a-2>=1-t on the same subsequence, hence rho>=3-1/[(14/5)^2*(14/5-1)]>29/10. If rho>=3 the last conclusion already holds. Thus all sufficiently late ratios are >=29/10; the two-shift impossibility implies k>=4 and m>=4 everywhere sufficiently late. In particular rho>=3.

We use (C),(D) to eliminate every remaining finite rho.

* rho=3: m>=4 and h_last>=1-s>=1/2 in the limit, so total >=4.5>rho+1.
* 3<rho<4: K=4, m>=4 gives rho+1>=7-6/(rho-1), equivalent to (rho-3)(rho-4)>=0, impossible.
* 4<=rho<=5: if m>=5, K=4 yields rho+1>=8-6/(rho-1), impossible throughout this interval (the quadratic (7-rho)(rho-1)>6). Hence m=k=4. Write mu for Lebesgue measure. The exact dissection gives mu(O_i)=4 mu(P)+(a-1-s), while its block identity gives mu(O_i)<=16 mu(P). P has the two disjoint largest gaps of length d-t, so mu(P)<=s-2(d-t)=c-d+3t. Passing the resulting inequality to the limit and using (D) with rho>=4 gives

      rho-1-1/(rho-1) <= 12/rho.

  The left side increases and the right decreases; at rho=21/5 this fails, so rho<21/5. On the other hand h_1>=c,h_2>=1-2s,h_3>=1-s, so the sum excess rho-3>=c+2-3s>=2-(2+1/rho)/(rho-1)>=5/4. This contradicts rho<21/5.
* 5<rho<6: k>=5 for all sufficiently late subsequence indices because s<1/4 there; (C) gives rho+1>=9-10/(rho-1), equivalent to (rho-3)(rho-6)>=0, impossible.
* rho=6: k>=5 eventually, and (C) with K=5 forces m=k=5 in the limit and s=1/5. The second positive shift h_2 is >=1-3s ->=2/5. Hence eventually h_2>s, and only the first positive translate can cover (s,h_2). Its longest interval has length 2c-s, so h_2<=2c -><=1/3, contradiction.
* rho>6: p=rho-1>5 and K=ceil(p) are fixed; eventually k>=K. This remains true for integral p by s<=1/p+o(1). By (C),(D), rho+1>=2K-1-K(K-1)/(2p). Writing K=p+eta, 0<=eta<1, the latter equals (3p-1)/2+eta*(1+(1-eta)/(2p)) >=(3p-1)/2>p+2=rho+1.

Finally if rho=infinity, the ratios tend to infinity. Take a sufficiently late tail-minimum index i where lambda_i is the minimum over its entire future (attained because ratios tend to infinity). Then a=lambda_i>6, s<=1/(a-1) exactly, and the last chain argument applies directly with p=a-1. This too is impossible.

Thus the assumption that all O_i were achievable leads to contradiction in all cases. Both alternating parity fillings cannot be achievable. No assumptions on the actual generator weights were needed beyond absolute summability and the forced positivity and sorting.

## 6. Scope and follow-up

This extends the earlier two-periodic parity obstruction to all strictly decreasing dissection-gap central sequences, even nonperiodic or with unbounded ratios. The proof uses the actual set identities, largest-gap cuts and Lebesgue measure, not a hull-only cover or finite-depth simulation. The 11 rational arithmetic checks in CentralParity72.lean pass Lean 4.36.0-rc2 with --error=hasSorry and decide +kernel; only propext, Classical.choice and Quot.sound. The infinite-set analysis and limit cases are in prose, not fully formalized. Independent mathematical review and scoped priority are pending. A general level-colour sequence with longer runs, nonmonotone dissection gaps, or a noncentral achievable boundary remains outside this exclusion. The level-colour theorem gives a concrete remaining search space, rather than a claim of full P18 resolution.
