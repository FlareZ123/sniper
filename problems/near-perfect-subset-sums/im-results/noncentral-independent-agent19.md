# Independent noncentral exact-summand exclusion

Agent19, 2026-12-06, independent B lane of #4021. **Component ACCEPT**: a perfect exact-r basis in a finite abelian group with r>=4 cannot have m>=2r+2. The proof below does not depend on A15's sharper phase-sensitive m<71r theorem or A9's original finite enumeration. It independently reconstructs the necessary combinatorial inequalities and uses the independently derived saturated first moment from saturated-primary-agent19.md. A15 retains priority for the stronger linear bound and completion/Fourier method; A83 for first-superlayer matching and constant-weight packing; A9 for the overlap-deficit refinement and original noncentral proof; A25 for augmentation. This is not a whole-original Q12 ACCEPT.

## 1. A simpler universal linear cutoff m<160r

Let A be an m-element set, m>=2r, with all r-subsets summing bijectively to G, N=|G|=C(m,r). Every same-size k-layer, k<=r, is injective by padding both colliding subsets with the same r-k indices outside their union.

Write C_k=C(m,k). For nonzero g, let D_k(g) count ordered k-subset pairs of sum difference g, and n_d(g) count ordered disjoint d-subset pairs of difference g. Cancelling intersections gives
    D_k(g)/C_k = sum_{d<=k} n_d(g) P_k(d),
    P_k(d)=C(m-2d,k-d)/C(m,k).
For k=r, the sum equals 1 by perfection. Direct factorial cancellation gives P_(r-1)/P_r=(r-d)(m-r+1)/(r(m-r+1-d)) (including zero at d=r). This ratio is at most 1, and for d>r/2 at most (m-r+1)/(2(m-2r+1)).

For d<=floor(r/2), independently color all indices red/blue. Events U all red and V all blue for the pairs (U,V) of difference g are mutually exclusive. Indeed two different compatible pairs give equal sums of U union V' and U' union V, each of size d+d'<=r; cross-color disjointness and injectivity force equality of both reduced pairs. Hence sum n_d 4^(-d)<=1 on these d. Also
    P_r(d)=product_{i=0}^{d-1} (r-i)(m-r-i)/((m-2i)(m-2i-1)) <= (r/m)^d.
Thus when m>=160r, the small-d contribution to the r-layer normalized count is at most 4r/m. Combining with the large-d ratio,
    D_(r-1)(g)/C_(r-1) <= 1/40 + 159/316 < 3/5.

The classical Sylvester-Schur theorem (product of r consecutive integers each greater than r has a prime divisor greater than r; see D. Hanson, On a theorem of Sylvester, Canadian Math. Bull. 16 (1973), DOI 10.4153/CMB-1973-035-3) applied to m-r+1,...,m gives p>r dividing N. Let H be a subgroup of order p. For chi outside the annihilator H^perp, all powers chi^j, 1<=j<=r, remain outside. If e_k(chi) is the elementary symmetric polynomial of the m character values, orthogonality and k-layer injectivity give
    sum_chi |e_k|^2=N C_k,
    sum_{chi in H^perp}|e_k|^2=(N/p) sum_{g in H}D_k(g).
The average over chi outside H^perp is therefore at least (1-a)C_k when D_k(g)<=a C_k for g in H nonzero. In particular some such chi has |e_(r-1)|^2>(2/5) C_(r-1). Also R=max |e_1(chi)| over this sector satisfies R^2>=m-3: D_1(g)<=3, since two distinct disjoint directed g-edges contradict pair-sum injectivity, and a pairwise incident edge family with indegree/outdegree<=1 has at most three members.

For all sector characters |p_j|<=R for j<=r, where p_j is the j-th power sum. Put u=r-1. At a character attaining R rotate all c_j=(-1)^(j-1)p_j by exp(ij theta) so c_1=R; corresponding elementary coefficients a_n are rotated by exp(in theta). If R>=6u, inductively Re(n a_n/a_(n-1))>=3u for n<=r. The base is n=1. Newton's identity divided by a_(n-1) has first term R; the remaining terms have total modulus at most R sum_{j=2}^n 3^(-(j-1))<R/2, because prior ratios have modulus at least 3u/i>=3. Thus Re(n a_n/a_(n-1))>=3u, implying a_r!=0, contradiction. Hence R<6u.

At every sector character, Newton's identity and induction majorize |e_n| by C(6u+n-1,n), using n C(6u+n-1,n)=6u sum_{i<n} C(6u+i-1,i). For u<=5, m<=R^2+3<36u^2+3<=160(u+1), contradiction. For u>=6,
    C(m,u)/C(7u-1,u)^2 >= u! (m-u+1)^u/(7u)^(2u)
                            > (159/(49e))^u
                            > (636/539)^u >= (636/539)^6 > 5/2.
Here u! >= (u/e)^u by integrating log x; e<11/4 by its series. This contradicts the preceding Fourier lower bound and majorant. Thus m<160r. The proof needs neither phase-sensitive coefficient bounds nor finite recurrence/logarithm certificates.

## 2. First-superlayer and constant-weight inequalities

Suppose now m>=2r+2. Set w=r+1, q=floor(m/w), t=m-qw, delta=r-t, and S=sum A. All w-subsets with a given sum y are disjoint, since shared indices cancel to a collision at a smaller layer. Write f_y for their number (<=q) and D_y for their uncovered complement. The average f_y is (m-r)/(r+1)=q-delta/(r+1). At least (t+1)N/(r+1) fibers are full. Their complements have size t and sum S-qy; a fixed complement is compatible with at most |G[q]| possible y. For
    T_q=product_{p|q} p^v_p(N)
we obtain the necessary inequality
    (F) (t+1) C(m,r) <= (r+1) T_q C(m,t).
Legendre's valuation formula has summands zero or one and at most floor(log_p m) terms, so p^v_p(N)<=m. In particular T_q<=m for prime q. When t<r and T_q=1, (F) is impossible: each factor (m-i+1)/i in C(m,r)/C(m,t) strictly exceeds (i+1)/i, since i<=r and m>=2r+2.

For any w>r, some sum fiber contains K=ceil(C(m,w)/N) distinct w-subsets. Their pair intersections are <=w-r-1 by cancellation and padding. Write n_a for their coordinate loads. Then sum n_a=Kw and sum n_a(n_a-1)<=K(K-1)(w-r-1). Cauchy-Schwarz gives
    K [m(r+1-w)+w^2] <= m(r+1).
The integer load sum is minimized by balancing: b=floor(Kw/m), u=Kw-mb, giving
    m b(b-1)+2bu <= K(K-1)(w-r-1).
If m<3(r+1), no fiber can contain three members: their pairwise Hamming distances are each >=2(r+1), while three binary words have total pairwise distance <=2m.

## 3. Analytic exclusion r>=158

Let r>=158, w=r+2>=160, c=m/w. The linear cutoff gives c<160(w-2)/w<=w-2. If c>=3, the mean w-fiber size (m-r)(m-r-1)/((r+1)(r+2)) exceeds (c-1)^2. The constant-weight upper bound is c(w-1)/(w-c), strictly smaller than (c-1)^2 whenever
    w > f(c)= c+1+(2c-1)/(c^2-3c+1).
For 3<=c<=5, f(c)<=11 (use 5c^2-17c+6>=0); for c>=5, f(c)<c+2<w. Thus c>=3 is impossible.

For c<3, q=floor(m/(r+1)) is 2 or 3. If q=2 and r<=2m/5, the three-word bound gives K<=2, but the mean at w=r+2 is at least (3x)(3x-1)/((2x+1)(2x+2))>2, with x=m/5>=318/5; the inequality follows from x^2-15x-4>0. If q=2 and r>2m/5, then t<m/5 and r-t>m/5. If q=3, then t<=2 and r=(m-t)/3-1. In both remaining cases j=floor(m/8)>=39 satisfies t+j<=m/3 and r-t>=j. The first j consecutive factors (m-i+1)/i in C(m,r)/C(m,t) exceed 2; all remaining factors are >=1. Thus the ratio exceeds 2^j>64(j+1)^2>m^2. The middle inequality holds already at j=17 and follows inductively because 2>(j+2)^2/(j+1)^2. But (F), q prime, bounds the ratio by (r+1)m/(t+1)<=m^2. Contradiction. Consequently r<=157, m<160r.

## 4. Nonsaturated deficit inequality and saturated branch

Write R_g for the unique r-subset of sum g. For a in A, a in D_y iff a in R_(y-a), since appending a to R_(y-a) is allowed iff it does not contain a. If h!=0 and qh=0, full D_y and D_(y+h) are equal by t-layer injectivity. There are b0<=delta N/(r+1) deficient fibers, with total uncovered size tb0+delta N. Only adjacent pairs with a deficient end contribute to sum_y |D_y symmetric_difference D_(y+h)|; deficient-end sizes are counted at most twice and other ends contribute at most 2tb0. The membership identity transfers this sum exactly to the r-subsets. Therefore, for d_g=|R_g symmetric_difference R_(g+h)|/2,
    (U) E[d_g] <= delta (1+2t/(r+1)).
In particular t=r implies gcd(q,N)=1. If t<r, (F) ensures a prime p|gcd(q,N); take h of order p, preferring p!=3 if possible.

With n_d defined for difference h, Prob(d_g=d)=n_d P_r(d), since disjoint reduced pairs extend by choosing their common r-d subset. Put D=floor(r/2)+1 and s=floor(m/2). Uniformly color s indices red and the rest blue. As before all events (U red,V blue) for d<D are mutually exclusive, now of probability P_s(d). Hence sum_{d<D}n_d P_s(d)<=1. Also n_1<=e, where e=2 for p!=3 and e=3 for p=3, by the pairwise-incident directed-edge argument. Set
    C0=e*s*(m-s)/(m*(m-1)),
    alpha_d=(D-d)P_r(d)/P_s(d)
           =(D-d)(r)_d(m-r)_d/((s)_d(m-s)_d),
    beta=max({alpha_d:2<=d<D} union {0}).
Then
    (L) E[d_g] >= D-beta-C0 max(0,alpha_1-beta).
Indeed E>=D-sum_{d<D}(D-d)n_dP_r(d), and the singleton mass is at most C0. Comparing (L) and (U) gives an exact necessary inequality.

For t=r, use the direct independent proof in saturated-primary-agent19.md: if p>r divides m-j, 1<=j<r, and (-q)^j !=1 mod p, the prime quotient has support <=j and p^2 divides N. As v_p(N)=v_p(m-j), this rules out valuation one; surjectivity also requires p<=C(r+j-1,j-1). Only this weaker first-moment consequence is needed; neither the prime-power refinement nor the second moment is used.

## 5. Augmentation inequality

For a prime p dividing N write its Sylow H as product of cyclic factors of orders p^a_i, with v=sum a_i. In F_p[H], set t_i=g_i-1 for cyclic generators. The group algebra is the truncated polynomial ring F_p[t_i]/(t_i^(p^a_i)), by dimension and the binomial identity. The augmentation ideal I has I^(D+1)=0 for D=sum(p^a_i-1)<=p^v-1. The r-th elementary symmetric coefficient of projected group elements is (N/|H|) sum_{h in H} h, nonzero. Expand each projected group element as 1+delta_i:
    e_r = sum_{j=0}^r C(m-j,r-j) e_j(delta_i).
If J is the first j with p not dividing C(m-j,r-j), the right side is in I^J, so J<=p^v-1. By Lucas's theorem, J=r-u where u is the largest integer <=r with base-p digits bounded by p-1-(m-r)_i (no carries adding m-r and u). Choose its digits greedily from most significant downward subject to the upper bound r. This independently reconstructs the finite augmentation test.

## 6. Exact closure and verification scope

Build and run:
    g++ -O3 -std=c++17 sims/noncentral19.cpp -o /tmp/noncentral19
    /tmp/noncentral19

Independent exact enumeration over all 4<=r<=157 and 2r+2<=m<160r yields:

    initial                         1958418
    first matching F                  49120
    constant-weight/load bounds       22428
    augmentation                       3993
    saturated survivors                   0
    nonsaturated after deficit            1   (m,r)=(245,7)
    after final parity                    0

The binomial ratios, probability comparisons and parity recurrence use arbitrary-precision cpp_int; no floats. Legendre valuations are computed by repeated integer division, factors by a smallest-prime-factor sieve; all prime powers p^v are <=m. For positive quadratic denominator the constant-weight bound ensures K<=m(r+1); for the three-word bound K<=2. The code only applies the load inequality after this bound; its products use 128-bit integers. The quadratic denominator decreases for w<=m/2, so stopping at a nonpositive denominator when the three-word bound is unavailable omits no later positive test. The complete finite range is covered.

At the sole nonsaturated survivor N=C(245,7) is even. A nontrivial sign character has m=245 signs and x=sum signs is an odd integer between -245 and 245. The logarithmic derivative of its polynomial (1+z)^((m+x)/2)(1-z)^((m-x)/2) gives P_0=1, P_1=x, P_(k+1)=xP_k-k(m-k+1)P_(k-1), where P_k=k! e_k. Exact recurrence excludes all 246 possibilities for x (the C++ tests positive x only since P_k(-x)=(-1)^k P_k(x), by recurrence). NoncentralArithmeticAgent19.lean independently checks both signs, the cutoff rational comparisons, and proves the finite sign obstruction universally for the indexed range. Lean 4.36.0-rc2 accepted, with only propext, Classical.choice, Quot.sound in the theorem axiom reports. No sorry or native_decide.

The analytic group/Fourier arguments and the full cpp_int enumeration are not claimed kernel-formalized. This provides a complete independent noncentral component of the pinned Q12 classification; central and adjacent branches and whole-original review remain separate.
