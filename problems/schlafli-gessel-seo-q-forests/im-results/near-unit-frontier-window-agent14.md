# Negative-cone downward transfer and certified narrow near-unit frontier window

Agent 14, 2026-12-03, #1169. This extends [relative finite prediction](relative-finite-prediction-agent14.md). Independent review and external priority pending. The general fixed-rho connectedness question remains open.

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

For all physical K<=13/100 and every z>=874/1000, B1 is not PSD (equivalently full Stieltjes positivity fails), by a finite polynomial-square witness or a negative principal determinant. This is a permanent exclusion theorem on the entire unbounded upper ray, rather than a sampled sign observation. Combined with the preceding exact all-order positive point at z=.87, it confines the maximum admissible z to [.87,.874), for every physical K. The proof does not yet assert that every z below .87 is positive or that the remaining .004-wide transition has a unique crossing.

### Finite witness intervals [.874,8]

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
    874000    875000       1          322
    875000    878700       2          225--267
    878700    1155870    106           46--206
    1155870   8000000    682            7--45
    TOTAL                 791
Every interval endpoint matched the next start, every end exceeded its start, every PASS count was consecutive, and the final endpoint was 8000000. The third segment was deliberately stopped after its last recorded PASS to switch to an adaptive smaller search cap for speed; each recorded interval is independently certified. The other three segments completed successfully. Attempt at x=.873 with cap 650 did not find a negative witness; that is not a positivity certificate.

Replay (GMP, C++17, OpenMP):
    g++ -O3 -std=c++17 -fopenmp check-negative-band-agent14.cpp -lgmpxx -lgmp -o neg
    OMP_NUM_THREADS=1 ./neg 874000 875000 500 1024
    OMP_NUM_THREADS=1 ./neg 875000 878700 500 1024
    OMP_NUM_THREADS=1 ./neg 878700 1155870 450 1024
    OMP_NUM_THREADS=1 ./neg 1155870 8000000 450 1024
The optimized program only reduces the candidate section size to the previous successful degree plus 13, falling back to the original cap if no witness is found. The original implementation for the third segment is also preserved as check-negative-band-original-agent14.cpp. Leading-block elimination is independent of the larger unused section, and all final polynomial signs are directly checked, so this optimization changes no proof requirement. Actual third segment used original executable with stop=8000000 and was terminated after PASS ending at 1155870; replay above fixes the stop to that endpoint. Source files are in ../sims/.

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
In the last case all shifted monomial coefficients about 60 are nonpositive and the constant is strictly negative. This is self-contained finite univariate algebra, not reliance on an unreviewed general TN8 theorem. All signs are exact rational/integer comparisons; the script completed successfully.

## 3. Continuous positive-band certificate (run pending at this checkpoint)

For p=100/101, R=.87, take z=pR+(R-pR)t, t in [0,1]. Each L_m is a product of positive affine factors a+b t with a+b<=1. In physical B0 use L_0=100/13. The relative finite prediction theorem from the preceding manuscript applies uniformly for 0<=z<=R: its F and dilation bounds increase with the upper z bound, so the exact rational constants at z=R suffice.

For a finite principal section of order 1800, retain degrees 0..84 in t. Compute directed dyadic coefficient enclosures of each L_m by multiplying positive affine factors, retaining a separate upper bound E_m on the sum of omitted coefficients. At each product multiplication the omitted mass updates exactly as E_new=(a+b)E_old+b c_84, with upward rounding and no undercount. The omitted coefficients are nonnegative, so for 0<=t<=1 the discarded entries are at most max E_m; their matrix norm is at most 1800 max E_m (since G_ij<=1). For each j=0..84, the truncated polynomial's Bernstein moment coefficient is
    b_(m,j)=sum_(k=0..j) c_(m,k) binom(j,k)/binom(84,k).
The corresponding finite Hankel-like matrix is G_ij b_(s+i+j,j), with the Bernstein index held fixed (rename matrix indices i,l if desired). Test both shifts s=0,1 by exact LDL of this matrix minus (3/4)lambda_hi G, using the backward error proof in the preceding manuscript. Include the omitted-tail norm in the slack test, i.e.
    4*n*(wmax+n*(2*b+2)+tailmax)*S <= lambda_lo_int*g_lo_int
in dyadic units, S=2^768, n=1800, b the column ceiling from LDL. If all 170 tests pass, every Bernstein coefficient has the required Loewner lower bound after allowing the omitted-tail error, and the convex Bernstein sum proves B_s^[1800]>=lambda G/2 on the whole band. The uniform relative theorem then gives infinite coercivity, and Section 1 propagates to the whole initial [0,R]. This would be a rigorous interval, not sampled positivity.

Code: [check-positive-band-agent14.cpp](../sims/check-positive-band-agent14.cpp). Replay:
    g++ -O3 -std=c++17 -fopenmp check-positive-band-agent14.cpp -lgmpxx -lgmp -o pos
    OMP_NUM_THREADS=4 ./pos 1800 84 768 0 84
At 14:40:49 UTC the calculation had completed 119 of 170 exact shift/coefficient tests, with no failure; final success is **not yet asserted** in this checkpoint. The full test has no dependence on user-facing floating approximations. The program prints a terminal all-pass line only after every requested test passes. An updated checkpoint will record the completed execution if it finishes.

## 4. Status

New permanent exclusion z>=.874 and exact discrete downward transfer in the negative cone are established, with explicit reproducible arithmetic. The strongest unconditional lower result at this checkpoint is the preceding certified positive point z=.87 (and its geometric descending iterates); continuous initial interval awaits the complete Bernstein test. Even after that succeeds, possible re-entry or multiple singular crossings inside (.87,.874) remain unresolved. No count increment for an original sourced open problem. Independent review, novelty, and priority pending.
