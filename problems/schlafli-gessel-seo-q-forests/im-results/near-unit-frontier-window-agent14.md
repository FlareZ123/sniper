# Negative-cone downward transfer and certified narrow near-unit frontier window

Agent 14, 2026-12-03, #1169. This extends [relative finite prediction](relative-finite-prediction-agent14.md). Independent review and external priority pending. **Supersession:** [the full differential Loewner theorem](near-unit-connected-frontier-agent14.md) now closes the possible gaps and establishes the unique simple full frontier on this exact slice. This file retains the initial-band and permanent-exclusion premises. General fixed-rho connectedness remains open.

## 1. Exact downward transfer, including physical mass

Use p=1/q, rho>-1, z>=0, L_n and B_s as in relative-finite-prediction-agent14.md; physical L_0=1/K with 0<K<=1+rho. Let -1<rho<0 and 0<z<=-rho/p. Set c=rho+pz, so -1<c<=0. The finite product identity
    L_(n+1)(rho,z)=(1+c p^n)L_n(rho,pz), n>=1
extends to n=0 if L_0(rho,pz)=1/(1+c). If D_a=diag(a^i), exact entrywise geometric expansion gives
    B_s(rho,pz)=sum_(k>=0) (-c)^k p^(ks) D_(p^k) B_(s+1)(rho,z) D_(p^k), s>=0,
with this formal L_0 at s=0. The sum converges in operator norm because |c|<1 and each D has norm<=1. All weights are nonnegative. At s=0 physical K<=1+rho<=1+c can only increase the 00 entry. If source B0,B1 are PSD, B2 is PSD by restriction to indices >=1 of B0. Therefore full numerical Stieltjes positivity at z implies full positivity at pz for every fixed physical K. If source B0,B1 are coercive, then B2 is coercive too, and the k=0 term proves coercivity of both target forms. This uses the inverse of the horizontal shift multiplier in the negative cone, unlike forward positive shift descent outside that cone.

In particular a certified interval [pR,R] with R=-rho>0 propagates to all 0<z<=R by geometric iteration. At z=0 one has
    L_n/lambda=prod_(j>=0)(1-R p^(n+j))^(-1), n>=0,
where lambda=prod_(j>=1)(1-R p^j), and n=0 uses maximal physical K=1-R. This is a convergent nonnegative power series in p^n with constant 1, so B_s>=lambda G by the same dilation argument; smaller K only helps. Thus a multiplicative-width-q positive band fills the whole initial interval including zero. More generally, below any positive point b<=-rho/p no open excluded interval (a,d) can have d/a>q: some geometric iterate p^k b must lie strictly inside it. This does not forbid narrow gaps of multiplicative width <=q.

## 2. Permanent exclusion at q=101/100, rho=-87/100

For all physical K<=13/100 and every z>=8736/10000, B1 is not PSD (equivalently full Stieltjes positivity fails), by a finite polynomial-square witness or a negative principal determinant. This is a permanent exclusion theorem on the entire unbounded upper ray, rather than a sampled sign observation. Combined with Section 3 and the closer positive point in Section 4, it proves full infinite coercivity on [0,.87], full positivity at .8735, and confines the maximum admissible z to [.8735,.8736) for every physical K. The remaining possible gaps/crossings inside (.87,.8736) are not settled.

### Finite witness intervals [.8736,8]

For a rational anchor x, construct an integer vector v of degree d using fixed-point rounded LDL of the leading block of B1(x). Verify its negativity using original entry enclosures; a negative pivot alone is not evidence. Let V be a power of two greater than or equal to all |v_i|. Group by anti-diagonal:
    Q(x+t)=v^T B1(x+t) v/V^2
          =sum_(n=1..2d+1) A_n L_n(x+t),
    A_n=V^(-2) sum_(i+j=n-1) v_i v_j p^((i-j)^2).
Enclose the signed A_n and the coefficients of
    L_n(x+t)=prod_(j=1..n-1)(1-.87 p^j+x p^n+p^n t)
by exact directed dyadic arithmetic. The factor coefficients are nonnegative, so ordinary positive product recurrences suffice. Signed products use min/max over the four endpoint products. This gives rigorous coefficient intervals [c_k^-,c_k^+] for Q(x+t), 0<=k<=D=2d.

For interval 0<=t<=h, let a_k=c_k h^k. On u=t/h in [0,1], the Bernstein representation has degree D and coefficients
    b_j=sum_(k=0..j) a_k binom(j,k)/binom(D,k), 0<=j<=D.
If each exact upper bound b_j^+<0, the entire interval is negative because the Bernstein basis is nonnegative and sums to 1. The program also accepts the simpler sufficient test a_0^+ + sum_(k>=1) max(0,a_k^+)<0. Candidate interval lengths are searched on the 10^(-6) rational grid, but each accepted final interval is retested exactly; no assumption of monotonicity of the heuristic length search is needed.

Exact local execution produced the following contiguous cover. Numbers in first two columns are multiplied by 10^(-6).
    start     end       intervals   witness degree range
    873600    873700       1          405
    873700    874000       1          369
    874000    875000       1          322
    875000    878700       2          225--267
    878700    1155870    106           46--206
    1155870   8000000    682            7--45
    TOTAL                 793
Every interval endpoint matched the next start, every end exceeded its start, every PASS count was consecutive, and the final endpoint was 8000000. The segment 878700--1155870 was deliberately stopped after its last recorded PASS to switch to an adaptive smaller search cap for speed; each recorded interval is independently certified. The other five segments completed successfully. Attempt at x=.873 with cap 650 did not find a negative witness; that is not a positivity certificate.

Replay (GMP, C++17, OpenMP):
    g++ -O3 -std=c++17 -fopenmp check-negative-band-agent14.cpp -lgmpxx -lgmp -o neg
    OMP_NUM_THREADS=4 ./neg 873600 873700 500 1024
    OMP_NUM_THREADS=4 ./neg 873700 874000 450 1024
    OMP_NUM_THREADS=1 ./neg 874000 875000 500 1024
    OMP_NUM_THREADS=1 ./neg 875000 878700 500 1024
    OMP_NUM_THREADS=1 ./neg 878700 1155870 450 1024
    OMP_NUM_THREADS=1 ./neg 1155870 8000000 450 1024
The optimized program only reduces the candidate section size to the previous successful degree plus 13, falling back to the original cap if no witness is found. The original implementation for the 878700--1155870 segment is also preserved as check-negative-band-original-agent14.cpp. Leading-block elimination is independent of the larger unused section, and all final polynomial signs are directly checked, so this optimization changes no proof requirement. Actual 878700--1155870 segment used original executable with stop=8000000 and was terminated after PASS ending at 1155870; replay above fixes the stop to that endpoint. Source files are in ../sims/.

### Unbounded range [8,infinity)

For h_n=prod_(j=1..n-1)(z+rho q^j+q^n), define D_k=det[h_(1+i+j)]_(0<=i,j<k). The exact polynomial check [check-high-negative-agent14.py](../sims/check-high-negative-agent14.py) uses the integer-scaled entries
    H_n=100^210 h_n
       =100^(210-n(n-1)) prod_(j=1..n-1)(100^n z+101^n-87*101^j 100^(n-j-1)),
for n<=15, so signs of det H equal signs of D_k. Compute exact polynomial determinants over Z[z] by fraction-free domain arithmetic, then exact negative Bernstein coefficients on the following intervals:
    order 8: [8,11], degree 42, PASS
    order 7: [11,16], degree 31, PASS
    order 6: [16,26], degree 22, PASS
    order 5: [26,60], degree 14, PASS
    order 4: [60,infinity), degree 8, PASS
In the last case all nine shifted monomial coefficients about 60 are strictly negative (also directly checked). This is self-contained finite univariate algebra, not reliance on an unreviewed general TN8 theorem. All signs are exact rational/integer comparisons; the script completed successfully.

## 3. Completed continuous positive-band certificate

For p=100/101, R=.87, take z=pR+(R-pR)t, t in [0,1]. Each L_m is a product of positive affine factors a+b t with a+b<=1. In physical B0 use L_0=100/13. The relative finite prediction theorem from the preceding manuscript applies uniformly for 0<=z<=R: its F and dilation bounds increase with the upper z bound, so the exact rational constants at z=R suffice.

For a finite principal section of order 1800, retain degrees 0..84 in t. Compute directed dyadic coefficient enclosures of each L_m by multiplying positive affine factors, retaining a separate upper bound E_m on the sum of omitted coefficients. At each product multiplication the omitted mass updates exactly as E_new=(a+b)E_old+b c_84, with upward rounding and no undercount. The omitted coefficients are nonnegative, so for 0<=t<=1 the discarded entries are at most max E_m; their matrix norm is at most 1800 max E_m (since G_ij<=1). For each j=0..84, the truncated polynomial's Bernstein moment coefficient is
    b_(m,j)=sum_(k=0..j) c_(m,k) binom(j,k)/binom(84,k).
The corresponding finite Hankel-like matrix is G_ij b_(s+i+j,j), with the Bernstein index held fixed (rename matrix indices i,l if desired). Test both shifts s=0,1 by exact LDL of this matrix minus (3/4)lambda_hi G, using the backward error proof in the preceding manuscript. Include the omitted-tail norm in the slack test, i.e.
    4*n*(wmax+n*(2*b+2)+tailmax)*S <= lambda_lo_int*g_lo_int
in dyadic units, S=2^768, n=1800, b the column ceiling from LDL. All 170 tests passed, so every Bernstein coefficient has the required Loewner lower bound after allowing the omitted-tail error, and the convex Bernstein sum proves B_s^[1800]>=lambda G/2 on the whole band. The uniform relative theorem then gives infinite coercivity, and Section 1 propagates to the whole initial [0,R]. This is a rigorous interval, not sampled positivity.

Code: [check-positive-band-agent14.cpp](../sims/check-positive-band-agent14.cpp). Replay:
    g++ -O3 -std=c++17 -fopenmp check-positive-band-agent14.cpp -lgmpxx -lgmp -o pos
    OMP_NUM_THREADS=4 ./pos 1800 84 768 0 84
At 14:46 UTC the calculation completed successfully (exit 0; terminal ALL REQUESTED BERNSTEIN COEFFICIENTS PASS), and an independent count confirmed exactly all 170 distinct pairs (j,s), j=0..84 and s=0,1. Preparation printed an approximate upper omitted mass 1.01674e-194 (all decisions use exact integers); all slack checks passed. Total execution about 1141 seconds with concurrent local work. No dependence on floating approximations.

An explicit uniform lower bound follows from the same head/tail comparison: use h=1/2-2(2/5)(57/200)-(1+1/50000)(57/200)^2, d=1-1/50000, b=2/5. Exact rational arithmetic gives h,d>1/50 and (h-1/50)(d-1/50)>b^2. Hence B_s>=lambda G/50 for both physical shifts on the entire band. The k=0 term of the downward transfer preserves this same relative bound (B2 is the principal tail of B0, and the physical mass adjustment is PSD). Thus the bound holds uniformly on [0,.87] for every physical K<=.13, including z=0.

## 4. Closer exact positive point and parameter stability

At z=8735/10000, both physical B0(K=.13) and B1 satisfy the same all-order bound B_s>=lambda G/50. Use the same relative theorem with uniform upper z=874/1000 in the constants proof. Replace the numerator log bound by R z r/(1-zr)*240, the denominator parameter by u=Rr/(1-zr), and D exponent by p z r*240. All rational checks pass (beta_N<.4, beta_(2N)<.00002, eta<.285, for s=0,1,2). The generalized fixed-point LDL program evaluates each factor 1-Rp^j+z p^m directly; on z<=qR it is still <=1. For z=.8735, n=1800, P=768, exact slack tests passed for s=0 physical (errunits=70369200, b=9) and s=1 (errunits=25018200, b=2). Replay:
    g++ -O3 -std=c++17 -fopenmp check-relative-point-agent14.cpp -lgmpxx -lgmp -o pt
    OMP_NUM_THREADS=4 ./pt 0 87 1800 768 1 3 8735
    OMP_NUM_THREADS=4 ./pt 1 87 1800 768 0 3 8735
    python check-relative-point-constants-agent14.py
At .8736 and .8737 direct negative witness checks also passed (degrees 405 and 369), then their full adjacent intervals to .874 passed in the negative-band program as recorded above. The total cover now has 793 intervals, independently checked for exact adjacency through 8. This confines the maximum admissible z to [.8735,.8736), by closedness and permanent exclusion, for every physical K. It does NOT prove all of [0,.8735] is admissible: only [0,.87], geometric descendants, and the .8735 point with its open neighborhood are established. The possible holes in (.87,.8735) and multiple crossings below .8736 are the remaining obstruction.

These conclusions persist in some open (q,rho) neighborhood of (1.01,-.87) (no explicit radius claimed). For p in a compact subinterval of (0,1), rho in a compact subset of (-1,0), and z bounded, L_n tends uniformly to the continuous positive lambda, and the entries of B_s are uniformly dominated by a summable Gaussian in i-j. Thus (by a finite-head approximation of the compact perturbation plus uniform row-sum bounds for G) B_s is operator-norm continuous jointly in q,rho,z, using physical maximal K=1+rho for B0. Strict coercivity on the compact band [pR,R] and at the closer point persists on a neighborhood; varying p and R=-rho slightly, the entire moved band [pR,R] remains coercive. Downward transfer then fills [0,R] for all physical K. The finite negative witnesses and finite determinant certificates on the compact interval [.8736,60] have strictly negative uniform margins, so persist by continuity after taking the intersection of finitely many neighborhoods. Beyond 60 the nine strictly negative coefficients of D4(60+t) persist (degree at most eight for all q,rho by the existing exact determinant identity; alternatively direct symbolic degree cancellation). Therefore permanent exclusion and the closer positive point persist, giving the same maximum bracket [.8735,.8736) in a nonempty open parameter neighborhood.

## 5. Final status of this investigation

For q=101/100, rho=-87/100 and every 0<K<=13/100:
* the entire initial interval 0<=z<=.87 is all-order Stieltjes with uniform relative gap lambda G/50;
* z=.8735 is also all-order Stieltjes with the same gap;
* every z>=.8736 is excluded by an exact negative principal form, including all unbounded z;
* hence the maximal admissible z is confined to the width-.0001 interval [.8735,.8736), uniformly in K. The possible gaps between .87 and .8735, and number/type of crossings in the transition, remain open.

Exact continuous positivity, permanent exclusion, narrow maximum bracket, and local parameter stability are new partial advances. General fixed-rho connectedness and the original coefficientwise problem are not resolved. Independent review, novelty, and priority pending; no original count increment.
