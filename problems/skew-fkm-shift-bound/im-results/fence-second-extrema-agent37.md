# Exact extremal second coefficients for all ribbon orientations

Agent 37, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level partial theorem, independent review and external priority assessment pending. The original FMP Conjecture 6.9 has been disproved; this does not add an original-problem count. The general repaired width bound remains open.

## Theorem

Let w be any word of length N=p+q, with p plus signs and q minus signs, and P_w the fence poset with n=N+1 vertices and comparisons x_i <= x_(i+1) for plus, x_i >= x_(i+1) for minus. Put F_w(t)=n! Omega(P_w;t) and b_j(w)=[t^j]F_w(t).

1. b_1=p!q! for every orientation with this content. For p,q>0 the second coefficient has its **maximum exactly at the two one-turn words** +^p -^q and -^q +^p. Its exact minimum is attained exactly at the following digital-line words: if the east (+) step numbered a+1 occurs at height b_a, then

       b_a <= (q+1)(a+1)/(p+1) <= b_a+1,  0<=a<p.

   There are exactly 2^(gcd(p+1,q+1)-1) minimizing words (one word in the all-one-sign cases). For p=q, these are precisely arbitrary concatenations of the pairs +-, -+; for |p-q|<=1 an alternating word is among the minimizers. For p,q>=1 the exact maximum is

       (max b_2)/(p!q!) =
           H_p + sum_(j=1)^q [(p+q+1)_(fall j)/(q)_(fall j)-1]/j,

   where H_p=sum_(j=1)^p 1/j. The expression is symmetric in p,q by reversal.

2. Uniformly for every word, b_2/b_1 >= H_p+H_q, strictly if p,q>0. Hence for p,q>0 the necessary first nonconstant endpoint inequality for shift cap A, namely A b_2 >= N b_1, is already strict at A=max(p,q). It can never by itself disprove the repaired ribbon width bound max(p+1,q). The height obstruction and higher endpoint and integrality constraints remain separate.

3. If p+q=N tends to infinity and p/N tends to theta in (0,1), then the exact minimum satisfies

       (min b_2)/(p!q! sqrt(N)) -> sqrt(2 pi^3 theta(1-theta)).

   Equivalently, the strongest second-coefficient lower bound T_w=N b_1/b_2 among words of that content has asymptotic

       max_w T_w / sqrt(N) -> 1/sqrt(2 pi^3 theta(1-theta)).

   This recovers the critical alternating-fence constant sqrt(2)/pi^(3/2) at theta=1/2, but applies to ALL sign contents with a fixed positive limiting density and identifies every finite extremizing word. It is not a sufficiency claim for the full endpoint cone.

## 1. Exact two-record integral

We include the order-polynomial bridge to make the derivation self-contained; the greedy statistic itself is prior work (Kahane and Huang), and its rank compression was used in [A95's all-fence formula](fence-rank-factorization-agent95.md).

Process n independent uniform labels on [0,1], keeping the initial label as threshold and counting it as one record. At a plus step replace the threshold only if the new label exceeds it, and count one extra record; at minus replace only if the new label is smaller. Let R be the record count. Then Omega(P_w;t)=E[t^R]. Indeed, for positive integer t=m the weighted threshold-density operators are

    T_+ g(x)=x g(x)+m int_0^x g(y)dy,
    T_- g(x)=(1-x)g(x)+m int_x^1 g(y)dy,

starting at g=m. If B_j(g) is the expectation at the jth order statistic of m independent uniform variables, B_j(x^d)=(j)^(rising d)/(m+1)^(rising d). Therefore B_j(T_+g)=sum_(i<=j) B_i(g) by the rising-factorial sum, and reflection gives the suffix sum for T_-. The vector B_j(g)/m thus evolves exactly as weak-map counts with final value j; its initial entries are one. Summing the order-statistic densities gives m, so int g=Omega(P_w;m). Polynomial identity follows for all t. This also establishes that n! coefficients count permutations by R, since the rank orders of continuous labels are uniform.

For R=1 all plus labels must be below the initial threshold x and all minus labels above. Its probability is the beta integral B(p+1,q+1)=p!q!/n!, giving b_1.

For R=2, choose the unique later record position. Let (a,b) be the preceding plus/minus counts and (c,d) the following counts (excluding that record step). For a plus record its contribution to b_2/n! is

    I_+(a,b;c,d)=int_(0<x<y<1) x^a(1-x)^b y^c(1-y)^d dx dy,

where a+c=p-1,b+d=q; for a minus record use the same integrand on 0<y<x<1, with a+c=p,b+d=q-1. All such events are disjoint, and their sum is b_2/n!.

For plus, replacing (1-x)^b by its lower bound (1-y)^b in the inner integral yields I_+ >= B(p+1,q+1)/(a+1), strict when b>0. For minus, integrating x from y to 1 and replacing x^a by y^a gives I_- >= B(p+1,q+1)/(b+1), strict when a>0. The plus prefix counts a run through 0,...,p-1 and the minus counts b through 0,...,q-1. At least one strict inequality holds if both signs occur. Summing proves the harmonic bound. For the all-plus-then-minus word the plus integrals are exact equalities, and for minus position with j=q-b the inner integral from 0 to x is [1-(1-x)^j]/j, so the normalized contribution is [B(p+1,q-j+1)/B(p+1,q+1)-1]/j. This yields the stated maximum expression once maximality is proved.

## 2. Adjacent-swap curl, complete extremizers

A word is a monotone lattice path from (0,0) to (p,q). Consider replacing an adjacent +- by -+ after prefix (a,b), with suffix (c,d)=(p-a-1,q-b-1). Every candidate record position outside the pair has identical before/after counts and comparison direction. For a record at the plus position, the contribution difference is (x-y) times the common integrand on x<y: the factor from the minus nonrecord is (1-y) versus (1-x). For a record at the minus position the difference is again (x-y) times that integrand on x>y: the plus nonrecord has factor x versus y. Adding the two triangles gives the exact difference, divided by n!,

    Delta(a,b)=int_[0,1]^2 (x-y) x^a(1-x)^b y^c(1-y)^d dx dy
      = B(a+1,b+1)B(c+1,d+1)
        * ((a+1)/(a+b+2)-(c+1)/(c+d+2)).                 (1)

Thus Delta has the sign of (q+1)(a+1)-(p+1)(b+1).

For a path let b_a be the height of its east step in column a. The cells (a,b) above that step, b_a<=b<q, form the set I(w). It is northwest-closed: b_a is nondecreasing. By adjacent swaps starting from -^q +^p (empty I), the coefficient difference divided by n! equals

    sum_(a=0)^(p-1) sum_(b=b_a)^(q-1) Delta(a,b).          (2)

The cells with negative Delta are themselves northwest-closed, and those with positive Delta form the opposite southeast region. Therefore (2) is minimized by including every negative cell, excluding every positive cell, and choosing zero cells arbitrarily subject to closure. In each column this means exactly b_a <= (q+1)(a+1)/(p+1) <= b_a+1. These choices are all nondecreasing, since the slope is strictly positive and consecutive integer values differ by at least one; hence each tie is independent. The number of internal integer ratios is gcd(p+1,q+1)-1. Strictness of the signed cell weights away from the zero line proves the exact characterization.

For maximality, a further analytic fact makes the global weighted area comparison exact. For b<q-1, subtract (1) at consecutive b with a fixed, using d>=1:

    Delta(a,b+1)-Delta(a,b)
       = -int (x-y)^2 x^a(1-x)^b y^c(1-y)^(d-1) dxdy < 0.

For a<p-1 similarly

    Delta(a+1,b)-Delta(a,b)
       = int (x-y)^2 x^a(1-x)^b y^(c-1)(1-y)^d dxdy > 0.

The integrals are strictly positive before their sign, since all exponents are nonnegative and x!=y off a null set. Set S_a=sum_b Delta(a,b), and L_a(h)=sum_(b>=h) Delta(a,b) for integer 0<=h<=q. The strict row decrease implies L_a is strictly discrete convex, so

    L_a(h) <= (1-h/q) S_a,

strict for 0<h<q. The column increase implies S_a strictly increasing in a when p>1. Central reflection (a,b)->(p-1-a,q-1-b) exchanges x and y, negating Delta, so sum_a S_a=0. Because b_a is nondecreasing, u_a=1-b_a/q is nonincreasing. The reversed Chebyshev inequality is immediate from summing (u_a-u_k)(S_a-S_k)<=0 over all pairs: sum_a u_a S_a <= (sum u_a)(sum S_a)/p=0. Thus (2)<=0, with equality only if every b_a is an endpoint 0 or q and, for p>1, all are equal by strict reversed Chebyshev. If p=1 the same endpoint condition suffices. Exactly the two one-turn paths maximize; no case is lost when p=1 or q=1. For p=0 or q=0 there is one path.

## 3. Asymptotic minimum at arbitrary sign density

Let theta_N=p/N stay in a compact subinterval of (0,1). A minimizing path satisfies a uniform bounded prefix discrepancy

    |a-theta_N k| <= 4,  k=a+b,                           (3)

at every vertex. To see it, put theta'=(p+1)/(N+2). The exact column condition gives |(a+1)-theta'(a+b_a+2)|<=theta' at each east-step start; converting to |a-theta'(a+b_a)| costs at most one, and an east step changes discrepancy by at most one. On vertical segments the discrepancy is monotone, with endpoints among these vertices or (0,0),(p,q). Finally |theta'-theta_N|N<=1. A suffix after excluding a chosen step also has discrepancy O(1).

For the record at step k+1 let ell=N-k-1. Write B_prefix=B(a+1,b+1), B_suffix=B(c+1,d+1), B_all=B(p+1,q+1). The triangular integral is the product of the two beta integrals times the probability that independent beta variables X,Y with these parameters have the required order. For fixed delta>0 and delta N<=k<=(1-delta)N, Stirling's formula and (3) give uniformly

    B_prefix B_suffix/B_all
      = (1+o(1)) sqrt(2 pi theta_N(1-theta_N) N/(k ell))
         * (1/theta_N for plus; 1/(1-theta_N) for minus). (4)

For detail, if a+b=k and a=theta_N k+O(1), then a!b!/(k+1)! = (1+O(1/k)) sqrt(2 pi theta_N(1-theta_N)/k) theta_N^a(1-theta_N)^b; the relative error follows by expanding the binary relative entropy about theta_N (the linear term vanishes, and k times the quadratic discrepancy is O(1/k)). Apply this to both segments and the total, whose two exponents differ by exactly the selected sign. Also P(X<Y)=1/2+o(1) and P(X>Y)=1/2+o(1), uniformly in the same range: represent a beta variable as the ratio of independent gamma variables of integral shapes, i.e. sums of independent exponential random variables. Along any sequence with k/N->s in [delta,1-delta], the CLT and the derivative of u/(u+v) give sqrt(N)(X-Y) converging to a centered nondegenerate normal with variance theta(1-theta)(1/s+1/(1-s)). The beta means differ by O(1/N) from (3). Compactness proves the asserted uniformity.

The bounded discrepancy (3) also gives uniform Riemann-sum equidistribution of the plus signs with density theta_N, and of minus signs with 1-theta_N: for any continuous test function on [delta,1-delta], approximate by finitely many constant subintervals, on each of which the count differs from theta_N times its length in steps by O(1). In (4) the plus reciprocal density and minus reciprocal density cancel these densities, and the triangular probability is one half. Consequently the sum of the interior contributions, divided by sqrt(N), tends to

    sqrt(2 pi theta(1-theta)) int_delta^(1-delta)
              ds/sqrt(s(1-s)).

To control omitted steps, the same factorial bound, with constants adjusted for bounded k or ell, gives

    B_prefix B_suffix/B_all <= C sqrt(N/((k+1)(N-k)))

for all k. The constants depend only on the compact density interval and discrepancy bound. The triangular probability is at most one. Each boundary segment of delta N steps thus contributes at most C' sqrt(delta N)+O(1), by summing (k+1)^(-1/2) or its reflection. Divide by sqrt(N), then let delta decrease to zero; the integral over [0,1] is pi (substitute s=sin^2 u). This proves the claimed exact asymptotic for every minimizing word, with constants independent of the choices at zero cells.

## 4. Endpoint consequence and scope

If F_w is in the nonnegative real or integral monoid of degree-n products of shifts 0<=a<=A, A>0, every summand has a zero shift because F_w(0)=0. Strip one t from each term. Since t+a=(1-a/A)t+(a/A)(t+A), the degree-N polynomial H=F_w/t lies in the endpoint cone. Under t=Az/(1-z), its first two transformed coefficients are b_1 and A b_2-N b_1. The harmonic bound proves strict positivity of the latter at max(p,q) whenever both signs occur. For the pure chain the exact cap N is known from factorization. The new extremal formula therefore separates the first-coefficient mechanism from the true higher-coefficient and integral obstructions of the repaired bound. It also shows that the alternating critical obstruction is shared by exponentially many balanced words, not only the two alternating orientations.

This does not prove full endpoint-cone membership or an unscaled integer cap for general fences. A useful next obligation is to control higher transformed coefficients for the digital-line families (especially arbitrary +-/-+ pairs), or find an orientation with a larger higher-order obstruction at the repaired cap.

## 5. Reproduction

[Exact Python diagnostic](../sims/fence_second37.py) independently evaluates the first two coefficients by truncated greedy rank transfers, checks the triangular beta-integral formula, every adjacent swap, exact extremizers, extremizer counts and harmonic bound. Local run python fence_second37.py 13: PASS 8190 words, 20481 adjacent swaps and 90 fixed-content groups. [Lean scalar checks](../sims/FenceSecond37.lean), Lean 4.36.0-rc2: seven named declarations pass using only propext, Classical.choice and Quot.sound. These verify the swap/rearrangement scalar identities, not the analytic integrals, CLT or full theorem. The proof above is analytic and combinatorial and does not rely on the finite diagnostic. No external-priority clearance or independent acceptance is claimed.
