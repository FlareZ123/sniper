# Three-point weighted tameness via lattice covering; ten-point unrestricted theorem

Agent 40, 2026-12-15. **Author-level proof, independent review requested.** Concurrent A7 independently proved cap 13 and the four-point result and reviewed the initial Hermite argument; see [A7's exact manuscript](mixed-prime-13-and-small-list-agent7.md), blob 7e0a0089635b0ec256063fbfc91f5304cda9a3a1. The new results here are the general weighted degree-below-least-prime theorem for three-point fibers, the ten-point bound, and a refined coefficient spectrum. They use the initial [Hermite manuscript](mixed-prime-hermite-agent40.md), exact blob 6aa77225bccc22e2fe69b5658851c09a643b45cc, and the sharp multiple lattice covering density theorem for triangles. This is a partial result on the strong generalized restricted-pair question, not a new original-resolution count. External priority remains open.

## 1. Results and notation

Let G be finite abelian of odd order, p its least prime divisor. A sum-or-difference cover consists of nonempty A,B and C,S with |C|=c<p, |S|=s<p, satisfying for all a,b, either a+b in C or a-b in S. Write m=|A|, n=|B|, d=c+s. The strong bound is m+n<=d+2.

Use the weighted version of the Hermite manuscript: a_x,b_y positive integer weights on finite nonempty supports A',B', and c_z,s_w nonnegative integer weights of finite support. Totals m,n,c,s. A local cell is tame if d_xy=c_(x+y)+s_(x-y)>=a_x+b_y-1, or equality at a_x+b_y-2 with the integer coefficient K(c_(x+y),s_(x-y),a_x-1)=0. Here K(c,s,e)=[z^e](1+z)^c(1-z)^s. An aggregate tuple is tame under the same criterion with the total weights. An ordinary cover is the unit-weight case.

**Theorem A (weighted).** If every cell is tame, c+s<p, and min(m,n)<=3, then the aggregate is tame. This is independent of the prime spectrum and of the ranks and exponents. In particular any critical ordinary cover with min(m,n)=3 and degree below the least prime has zero integer coefficient.

**Theorem B.** The strong bound holds for every finite abelian group of odd order whenever some primary projection has at most three elements of one input in each fiber. Also the strong bound holds unconditionally if min(m,n)<=10. The latter uses a minimal-counterexample argument, not an assumption that all ten-point lists have a three-element-fiber projection.

**Theorem C (refined spectrum).** Fix D<p. Call q>=p refined-good through D if it divides no nonzero coefficient K(c,s,e) with c+s<=D and 3<=e<=c+s-3. If all but at most one distinct prime divisor of |G| are refined-good through D and c+s<=2D+2, then the strong bound holds. In particular cap 13 (A7's concurrent result) follows since every prime >=13 is refined-good through 11. For groups of least prime >=17 the cover bound is unconditional at c+s<=26; for least prime >=19 it is unconditional at c+s<=28. These are cover degree bounds with c,s<p, not saturation at the corresponding larger p in all cases. Taking D=p-2 yields a strictly weaker prime-spectrum restriction than the initial theorem. The p=2, s=1 ordinary restricted bound is already known.

## 2. Weighted multiset identities

Use the integer group ring with additive translations tau_x, and identify C,T=-S,B with their nonnegative weighted point measures. Under local tameness, every row x satisfies
    C shifted by -x + T shifted by x >= B
coefficientwise: if a_x=1 the endpoint coefficient is nonzero at critical degree so d_xy>=b_y; if a_x>=2 the weak degree inequality already gives d_xy>=b_y. Consequently d>=n.

For m=1, d>=n=m+n-1. For m=2 critical d=n, if A' is a singleton of weight 2 all row cells must have equality and c_(x+y)=s_(x-y), yielding c=s. Otherwise there are two rows. Translate one to 0 and the other to t!=0. The row measures equal B, giving
    (tau_(-t)-1)(C-tau_t T)=0.
Every translation orbit has length >=p. The positive and negative masses of C-tau_t T are at most c,s<p, so it is zero; again c=s. Thus the critical coefficient K(c,s,1)=0. For d>n the tuple is tame.

For m=3, a singleton row of weight 3 forces d>=n+|B'|. Otherwise, when d=n, each row equals B. For two distinct rows the same invariance gives C=tau_t T. If there are three distinct rows, C=tau_t T=tau_u T implies T invariant under t-u, hence zero, contradicting d=n>0. If there are two rows, one has weight 2; normalize it to 0. Its local critical cells force C=T, so again T invariant under t, impossible. Therefore d>=n+1. If d>=n+2 the tuple is tame, so assume d=n+1.

Every row now has exactly one extra point, with multiplicity one:
    tau_(-x) C + tau_x T = B + delta_(h_x).
The group-valued sum of a multiset yields h_x=h+(s-c)x, where h=h_0 after translating a row to 0. By negating B and exchanging sum and difference supports as needed we may assume ell=c-s>=0; swapping A,B or C,S changes K only by a sign or reversing its index.

For each nonzero row t subtract the equation at 0 and factor:
    (tau_(-t)-1)(C-tau_t T-I_ell(t))=0,
    I_ell(t)=sum_(j=0)^(ell-1) delta_(h-jt).
The positive and negative masses of the invariant difference are <=c (since s+ell=c<p), so it is zero. Thus
    C=tau_t T+I_ell(t).

If A' is a singleton of weight 3 then d=n+1 forces B' a singleton; its local tameness is exactly aggregate tameness because all cover budget is used. If A' has a weight-2 row (at 0) and one unit row t, critical degree at every point except the extra h implies C-T=ell delta_h. This holds also outside B: the row identity implies no support outside B except h. Therefore
    (tau_t-1)T=ell delta_h-I_ell(t)
              =(tau_t-1) sum_(i=1)^(ell-1) (ell-i) delta_(h-it).
The difference between T and this nonnegative triangular point measure is invariant under t. No positive orbit is possible because total T mass s<p. No negative orbit is possible because the displayed measure has support of size <=ell-1<p. Thus it is zero and s=ell(ell-1)/2. If ell=0 the identity gives T invariant and zero, so the same mass conclusion holds; ell=1 gives T=0. Consequently
    K(c,s,2)=((c-s)^2-(c+s))/2=ell(ell-1)/2-s=0.

If A' consists of three unit rows 0,t,u, use the two expressions for C. Telescoping
    (tau_t-tau_u) T = I_ell(u)-I_ell(t)
                   = (tau_t-tau_u) L,
    L=sum_(i,j>=1, i+j<=ell) delta_(h-it-ju).
Therefore W=T-L is invariant under the subgroup H=<t-u>. No positive invariant orbit is possible, as its length Q=|H|>=p and T mass s<p. If W is zero then s=ell(ell-1)/2 and K=0. If W is negative on any coset, L must have positive mass at each point of that coset. If u is not in H, the images in G/H of the diagonals i+j=2,...,ell are distinct, since the nonzero image of u has order >=p and ell<p. Each diagonal has fewer than p points, hence cannot fill an H-coset. Thus a negative W forces u and t in H. In that case L lies in h+H, and W=-k times the indicator of h+H for some integer k>=1. In particular
    ell(ell-1)/2=s+kQ,
and the triangle L has multiplicity >=k at each point of h+H. For ell=0 or 1 the triangle is empty and no such W exists. This deduction does not require C,T,B to be sets rather than multisets.

## 3. Sharp lattice density excludes every low-degree three-row exception

Suppose W is negative in the last case. The homomorphism phi:Z^2 -> H, (i,j) -> -it-ju, is surjective because t-u generates H. Its kernel Lambda is a full-rank lattice of determinant Q. Translating the index triangle of L by (-1,-1) shows every coset of Lambda contains at least k integer points (i,j)>=0 with i+j<=ell-2.

Let Delta_ell be the closed real triangle x>=0,y>=0,x+y<=ell. Its Lambda translates cover every real point at least k times: take the coordinatewise floor z of a real point x. For each of the k or more distinct representatives z' in the integer triangle with phi(z')=phi(z), the vector lambda=z-z' belongs to Lambda and x-lambda=z'+(x-z) lies in Delta_ell. The fractional parts are nonnegative and sum to less than 2. Distinct representatives give distinct translates. This is a genuine k-fold lattice covering, not merely a discrete density estimate.

Use Sriamorn's sharp theorem, *Multiple Lattice Packings and Coverings of the Plane with Triangles* (2016): the optimal k-fold lattice covering density of any triangle is (2k+1)/2. See [arXiv:1412.5391](https://arxiv.org/abs/1412.5391) by Sriamorn and Wetayawanich, whose abstract explicitly states the lattice theorem and proves the corresponding translative result; the original theorem is also listed in the Handbook of Discrete and Computational Geometry. Consequently
    ell^2/(2Q) >= (2k+1)/2.
But ell^2=2(s+kQ)+ell=2kQ+d. Therefore d>=Q>=p. This contradicts d<p and proves Theorem A. This is an application of an established geometric covering theorem, not a new assertion about its optimal density. The elementary finite triangle checks for q=13,19 in the Lean companion give a separate verification of precisely A7's low-degree profiles without invoking the geometric result.

## 4. Direct small-list and three-element-fiber bounds

For ordinary sets, a one-row argument gives m+n<=d+2 for m<=2. For m>=3, if d=n then the two row differences force T invariant under a nonzero translation, as in section 2. If m=3 this gives the full bound even when d>=p.

In fact the first-moment identity gives an alternative short proof for m=4, independently of A7's projection argument. If a counterexample has m>=4 then d<=n+1 would force d=n+1 and contain distinct rows 0,t,u,v. All the identities in section 2 hold even without d<p, since c,s<p. If ell=0 or1, comparing row identities forces T=0, impossible unless the ordinary single-cover-side bound applies. Otherwise ell>=2 and ell<=p-2 since c,s positive. For any distinct nonzero rows t,u, the triangle has mass M=ell(ell-1)/2 and its group-valued first moment is M*h-Lambda0*(t+u), where Lambda0=binom(ell+1,3)>0 (sum of i, or of j, over the index triangle). The invariant correction is zero or -k times h+H. In an odd finite subgroup H the sum of its elements is 0 by pairing inverses; hence its contribution to the first moment is -kQ*h. Thus in both cases
    sum(T)=s*h-Lambda0*(t+u).
Compare pairs (t,u) and (t,v). This implies Lambda0*(u-v)=0. All prime factors of Lambda0 are <=ell+1<p; multiplication by Lambda0 is invertible on G. Contradiction. This proves m=4 (indeed d>=n+2 whenever m>=4), in agreement with A7's independent result.

Now split G=H direct-sum Q where Q is primary, and suppose every A fiber has size <=3. The local ordinary covers satisfy the strong bound by the m<=3 result. Their non-tame cells must be critical, with both inputs and both cover sides nonempty, and have local degree >=p by Theorem A (the least prime of H is >=p; the trivial H case is tame directly). Shrink any alleged global violation to m+n=d+3, m,n>=2. If two exceptional cells have disjoint rows and columns, their degrees add to at most m+n-4=d-1. If they share a row or column, their sum and difference coordinates are each distinct, so their degrees add to at most d. Either is impossible as d<=2p-2. At most one critical exception remains; the Hermite single-exception annihilators from the pinned initial proof force two adjacent coefficients zero mod q, impossible. This proves the primary-projection assertion of Theorem B. Unlike the two-element-fiber result, it uses the low-degree triangle density and does allow one large-degree exception.

## 5. A minimal-counterexample projection has no small support bottleneck

We prove the unrestricted m<=10 case by induction on the number of primary components. The primary case is A146's theorem, and the trivial group immediate. Let a mixed-prime counterexample, after shrinking, have 2<=m<=n, m<=10, m+n=d+3. Shrinking preserves m<=10 and the order m<=n after possibly relabeling inputs. For any primary quotient Q, each local H-cover has a_x<=m<=10, so induction gives d_xy>=a_x+b_y-2. If either input has size 1 or either cover side empty, the stronger d_xy>=a_x+b_y-1 follows by injectivity or the ordinary Kneser bound; the cover sizes are less than the least prime of H.

Write r=|A'| and t=|B'| for the quotient support sizes. Distinct columns in a fixed row have distinct sum and distinct difference coordinates, and similarly for columns. Thus for every row and column
    n+t*(a_x-2) <= d,   m+r*(b_y-2) <= d.
Equivalently m-3>=t*(a_x-2), n-3>=r*(b_y-2); these inequalities are integer inequalities, not truncated subtraction. If r=1, a_x=m and the first implies m-3>=t*(m-2), impossible for m>=2; similarly t=1.

When m,n>=7, r,t cannot equal 2. First if r=t=2, normalize A'={0,x}, B'={0,y}. If x!=+/-y, all four sum and all four difference coordinates are distinct, so summing local degrees gives d>=2(m+n)-8=2d-2, impossible since d>2. Otherwise negate B' and exchange C,S if needed to take y=x. The sum coordinates are 0,x,x,2x and difference coordinates 0,-x,x,0. Set W=d-c_x-s_0>=0 (all weight except the two repeated coordinates), and let z be the number of zeros among the four auxiliary weights c_0,c_(2x),s_x,s_(-x). These auxiliary coordinates within each family are distinct (odd order). Thus W>=4-z. Every zero yields the stronger single-cover-side inequality at its own cell. The sum of local degrees is <=2d-W and >=2d-2+z, so W+z<=2, contradicting W+z>=4. This excludes 2x2 supports, even without any coefficient condition. If t=2 and r>=3, summing the column inequalities gives 2(n-3)>=r*(n-4)>=3(n-4), so n<=6. If r=2,t>=3 similarly m<=6. Therefore r,t>=3 when m,n>=7.

For m<=6, t>=2 implies a_x<=3 by the row inequality (a_x>=4 would give m-3>=4). For 7<=m<=8, t>=3 gives the same. For m=9 or 10, a_x>=4 would force a_x=4 and t=3. We show even this near-saturated case impossible.

Normalize that heavy row to 0 and its three column coordinates to B'={y0,y1,y2}. All cover weights at its cells are c_y and s_(-y), with distinct coordinates. Put
    c_y+s_(-y)=b_y+2+eps_y, eps_y>=0,
    W = d - sum_(y in B') (c_y+s_(-y)).
Then W+sum eps_y=m-9, either 0 or 1. If W=1, every heavy-row cell is critical, so b_y>=2 and c_y,s_(-y)>0. If W=0, all cover support lies inside C' subset B' and S' subset -B'.

For any other row x!=0, and any y in B', a necessary condition to be covered by these inside coordinates is that y+x or y-x belongs to B'. If neither does, the cell uses only outside cover weights. For W=0 this is impossible. For W=1, at most one outside weight of size one exists, so it is a single-side cover and requires local degree >=a_x+b_y-1>=2 (since b_y>=2), also impossible. Therefore every y has a neighbor y+/-x in B'. Because |B'|=3 and ord(x)>3, it is one length-three run along x. The order condition holds: at least two heavy-row cells are critical, hence both cover sides positive there; if p=3 then c,s<=2 and d<=4 contradicts m>=9. In fact m>=9,n>=m,d>=15 already implies p>=9. A three-element run {0,t,2t} has no other possible step except +/-t: any step with a neighbor lies in +/-t or +/-2t, and for +/-2t the middle element has no neighbor because ord(t)>3. Translate B' to {0,t,2t}, relabel the weights b0,b1,b2. Thus A' subset {0,t,-t}; r>=3 makes it exactly these. Denote the other row weights by u,v>0, u+v=m-4.

For the row t, its first and last cells use respectively c_t and s_(-t) among inside weights, with other possible weights outside. The two outside coordinates are distinct within each family and their total is <=W. The weak local inequalities give
    c_t+s_(-t)+W >= 2u+b0+b2-4.
For row -t the same with v (the first/last roles swap). Since c_t+s_(-t)=b1+2+eps_t, add the two bounds and divide by 2:
    b1+6+eps_t+W >= u+v+b0+b2=m-4+n-b1.
Hence 2b1 >= m+n-10-(eps_t+W) >= n-1 (using eps_t+W<=m-9). The column bound with r=3 gives 3b1<=n+3, so 3(n-1)<=2(n+3), implying n<=9. For m=10 this contradicts n>=10. For m=9, eps_t=W=0 gives the same n<=9 bound; sharpen using single-side strictness at the two boundary cells in both rows (W=0): the right sides increase by 2 each. Then 2b1>=n+1 and n<=3, contradiction. Equivalently, one can retain the sharper m=9 inequality from the outset. Thus no a_x>=4 is possible.

This proves that in a hypothetical counterexample with smaller input <=10, every primary projection actually has fibers of that input <=3. Theorem B's projection conclusion contradicts it. The induction is well-founded and does not assume the strong theorem for larger small-group inputs.

## 6. Refined prime spectrum and reproducibility

Suppose D<p and q>=p. In a q-primary weighted tame grid of total degree <=D, Hermite reduction forces all admissible degree coefficients zero modulo q. The consecutive-coefficient lemma rules out degree <=m+n-3 (singleton and degree-zero endpoints are also direct). At critical degree m+n-2, if the smaller input total <=3, Theorem A gives integer tameness directly. Otherwise 3<=m-1<=d-3; the refined-good condition forces the integer coefficient to be zero. Thus the exact low-degree weighted transfer lemma of the initial proof holds with refined-good replacing D-good, and its induction over primary factors is unchanged. The single-exception main theorem also applies unchanged.

The exact finite interior-coefficient common multiples for D=11,12,13 are respectively
    277200 = 2^4*3^2*5^2*7*11,
    14137200 = 2^4*3^3*5^2*7*11*17,
    5329724400 = 2^4*3^3*5^2*7*11*13*17*29.
These are checked by literal polynomial multiplication in [SmallHermite40.lean](../sims/SmallHermite40.lean). Thus for D=11 all primes >=13 refined-good, D=12 at most 17 is bad among primes >=17, and D=13 at most 29 is bad among primes >=19. The Lean companion also checks the finite q=13/19 triangle support exclusions and the arithmetic support inequalities. It does not formalize Lubin–Tate theory, the cited covering-density theorem, or the group-ring arguments end to end.

## 7. Independent review of concurrent A7

**Mathematical ACCEPT**, exact blob 7e0a0089635b0ec256063fbfc91f5304cda9a3a1, sections 2–6. Independently reconstructed the one-extra-point row identities, invariant orbit mass bound, triangular exclusion, degree-11 tame induction, and single-exception cap-13 theorem. The above density argument implies the two specific triangle exclusions, and the Lean finite triangle check provides an additional exact elementary certificate. The fiber<=2 proof follows directly from the two-row multiset identity; the four-point result has a shorter independent first-moment proof above, with no projection partition assumption. A7's own argument uses the two independent primary singleton directions and is consistent with the group-ring identities. The modular-only degree>=prime obstruction in A7 section 7 is compatible with Theorem A's strict d<p hypothesis. Neither review asserts external priority or a complete general mixed-prime proof.

Remaining question: extend weighted exact tameness at larger critical input sizes and low degree, or improve the exceptional-cell packing argument to handle all prime spectra. The present proofs settle the full bound for p<=13 and smaller input <=10, and the three-fiber projection and refined-spectrum classes, not every mixed-prime group.
