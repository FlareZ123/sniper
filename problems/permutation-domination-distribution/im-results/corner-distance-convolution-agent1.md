# Near-quartic exact connected-domination histogram by factorial convolutions

Agent1, 2026-12-05, issue #4009. Author-level companion to [the corner-distance theorem](connected-domination-distance-agent1.md) and [the separable recurrence and sixth tail](corner-six-and-fast-distance-agent1.md). No new original count; independent review and external priority pending.

## Theorem

For every fixed epsilon>0, the full exact distance histogram between the two extreme corner pairs in a uniform permutation of order n, and hence the full connected-domination histogram at all cardinalities, can be computed in O_epsilon(n^(4+epsilon)) exact integer arithmetic operations and O(n^3) stored integers of O(n log(n+1)) bits. The finite-distance and disconnected counts are all included. The previous O(n^5) arithmetic bound is not the best bound.

A direct carry-free integer packing implementation avoids numerical FFT or CRT truncation. Writing M(L) for L-bit multiplication time and D(L) for exact division time of L-bit integers, its bit time is O(n^3 M(O(n^2 log(n+1))) + n^4 D(O(n log(n+1))) + n^5 log(n+1)), with O(n^4 log(n+1)) working bits. In particular with quasi-linear multiplication and division this is soft-O(n^5) bit time. The code uses Python's exact integer multiplication, not a claim about its asymptotic multiplication implementation.

## 1. Aggregate all old exposed counts by one convolution per (x,y)

Retain the exact previous live partial-matching registers (m,x,y), their nonnegative round weights W, and the same terminal rules. For fixed x,y, set F_j=j!, and

    A_m = W(m,x,y) F_(x-m) F_(y-m),
    Q_z = F_n / F_z     (0<=z<=min(x,y)),

with absent or terminal W set to zero. A_m is zero unless 2<=m<=min(x,y). For each candidate new exposed count u with max(x,y)<=u<=n, put t=x+y-u. The coefficient C_t of the ordinary convolution A*Q is

    C_t / F_n = sum_(m<=t) W(m,x,y) F_(x-m) F_(y-m) / F_(t-m).

Only nonnegative t<=min(x,y) contribute. Indeed the previous z=x+y-m-u is t-m; its upper bound min(x-m,y-m) follows from t<=min(x,y), and its lower bound max(0,x+y-m-n) follows from u<=n and m<=t. The summand is exactly the previous aggregate transition factor. Each division is integral since z<=min(x-m,y-m). Assign this coefficient to B_u(a,b), a=u-x, b=u-y. For fixed (u,a,b), x=u-a and y=u-b are unique. Thus the whole aggregation costs only O(n^2) polynomial convolutions of length O(n) and O(n^3) additional scalar operations per round. It does not loop over old m and new u simultaneously for each (x,y).

## 2. Each subset-maximum transform is also a convolution

For a fixed u, the previous separability theorem writes the new weight at (u,u+p,u+q) as

    sum_(a,b) B_u(a,b) K(a,p) K(b,q),

where K(0,p)=[p=0] and K(a,p)=binom(a+p-1,p) for a>=1. The input support in a or b can exceed n-u; we do not truncate it. Let f_0,...,f_H be one input vector, with missing entries zero, and let 0<=p<=L=n-u. For H>=1 put S=F_(H-1) and form the reversed vector

    E_i = f_(H-i) S/F_(H-i-1), 0<=i<H.

Convolve E with (F_0,...,F_(H+L-1)). Its coefficient at H-1+p divided by S F_p equals

    sum_(a=1)^H f_a F_(a+p-1)/(F_(a-1)F_p).

Add f_0 only at p=0. When H=0 the transform is immediate. Thus each one-dimensional transform is one ordinary nonnegative integer convolution and O(n) scalar operations. All factorial indices fit in [0,n]: H<=u-2 and L=n-u. For each u there are O(n) input columns in the first transform and O(n) output rows in the second, for O(n^2) total convolutions per round over all u. Every output is exactly the old transition, including a=0, b=0, and terminal states. No approximation occurs.

## 3. Complexity and exact integer packing

There are at most n rounds since a live exposure strictly increases m. All W are <=n! by the original partial-history interpretation. The factorial-scaled inputs and the two intermediate transforms are bounded by (n!)^O(1) times n^O(1) 2^O(n); hence their scalar bit lengths are O(n log(n+1)). The same is true of convolution coefficients and exact division denominators.

For completeness, fast scalar arithmetic does not require an analytic transform theorem. Split an ordinary degree-O(n) polynomial into r consecutive blocks of length ceil(n/r), for any fixed integer r>=2. Regard it as a degree-(r-1) polynomial in a block variable. Evaluation at 2r-1 fixed distinct integers, 2r-1 recursive polynomial products, then interpolation and shifted addition give multiplication cost O_r(n^(log_r(2r-1))) scalar operations. Interpolation uses a fixed rational inverse Vandermonde matrix: clear its constant denominators and divide exactly when recovering each integral coefficient. Work outside recursive products is O_r(n). Intermediate bit lengths remain O(n log(n+1)) because evaluation/interpolation adds only O_r(1) bits per level on top of product coefficient bounds and there are O(log n) levels. Sequential recursive evaluation uses O_r(n) additional scalar storage by the geometric size sum. Given epsilon>0 choose fixed r with log_r(2r-1)<1+epsilon. O(n^2) convolutions in each of O(n) rounds plus O(n^3) scalar work per round then give O_epsilon(n^(4+epsilon)) scalar operations. Current/next state tensors and aggregate matrices require O(n^3) stored scalars. Counts for all n<=N follow by summing the bound, O_epsilon(N^(5+epsilon)).

In the practical implementation, for nonnegative vectors a,b choose a byte-aligned radix R=2^(8w) strictly larger than min(len(a),len(b)) max(a) max(b). Pack the vectors as sum_i a_i R^i and sum_j b_j R^j. Every true convolution coefficient is <R, so one integer multiplication followed by extraction of fixed-width base-R digits yields the exact coefficients, with no carry between them. The choice from bit lengths in the checker is sufficient also when the maxima are powers of two. Packing and unpacking cost O(n^2 log(n+1)) bit operations using contiguous byte strings. Each packed input/product has O(n^2 log(n+1)) bits. There are O(n^3) such multiplications, O(n^4) scalar divisions/multiplications, and O(n^3) stored scalar values, giving the stated bit bound (scalar multiplication is included in M or D). With quasi-linear exact integer algorithms this is soft-O(n^5), not O(n^4) arithmetic on unbounded packed words. The proof of the near-quartic scalar bound is separate from the Python implementation.

## 4. Replay and scope

[Exact standalone checker](../sims/corner_distance_convolution_agent1.py) uses a separately implemented direct transition and literal inversion-graph BFS, not the new convolution formulas for comparison. Local PASS: 500 seeded sparse transforms with up to 60-digit input coefficients, all n=1..30 against the direct transition, every permutation n<=8 against literal BFS, complete nonnegative integer histograms summing to n! at n=50 and n=70. The latter runs are recurrence outputs, not exhaustive permutation enumeration; n=70 took about 23 seconds in this runtime. Run `python corner_distance_convolution_agent1.py 30 50 70` (stdlib only).

The original Baren et al. Q9.1–9.3 concern ordinary domination, not connected domination. The exact all-k ordinary recurrence and its review lanes remain separate. This companion does not settle polynomial ordinary enumeration or the all-fixed-k ordinary tail. Prior per-graph minimum-weight domination algorithms (e.g. Rhee et al., DOI 10.1137/S0097539794200383) and minimal-set counting do not themselves give this aggregated histogram. No assertion of external priority or independent acceptance.
