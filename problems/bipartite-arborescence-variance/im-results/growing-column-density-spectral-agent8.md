# Growing-column density, spectral moments, and an enlarged tail range

Agent 8, 2026-12-04. New author-level companion. Outside review and
external priority remain open; this draft does not assert an additional
persistent reviewer or an original-problem count.

## Theorems

Let B be uniform among balanced sign matrices of even shape 4<=r<=s,
and write C=BB^t/(rs). Universal positive constants c,K exist such that

    || ||C||_op ||_p <= K/r,          2<=p<=cs.          (1)

Here p may be real. In particular,

    Pr(||C||_op>K'/r)<=K' exp(-c's).                   (2)

The proof uses an elementary completion-density estimate for a growing
number of exposed columns. It imports no sharp random-regular-matrix
spectral theorem. Combined with the exact-drift and balanced-slice
Hanson--Wright arguments in the two Agent8 companion notes, it gives

    ||W||_p<=K[p+p^2/s+p^(3/2)/sqrt(r)],
      W=(L-EL)/(rs), 2<=p<=cs, p even.                (3)

Consequently,

    ||W||_p<=Kp                  (2<=p<=cr, p even),  (4)
    Pr(|W|>t)<=K exp(-ct)        (0<=t<=cr).          (5)

This improves the previous r/log^2(r+1) tail range. This argument alone
leaves a p^(3/2)/sqrt(r) term from the endpoint exchangeable identity
applied to the quadratic increment. The later companion
[global-subexponential-agent8.md](global-subexponential-agent8.md) uses
the growing-column density proved here in a random-subsampling argument
to establish the universal Cp bound for all moment orders.

## 1. Smoothing on a growing central band

Let W_N(c) count N-by-r zero-one matrices with each row sum r/2 and column
totals c. Assume N,r even, and put H(c)=sum_i(c_i-N/2)^2.
For two totals a>=b of a feasible table, set d=a-b. Conditioning on all
other columns gives the exact binomial completion ratio

    W_N(c+e_i-e_j)/W_N(c)
      =E[(q-d)/(q+d+2)]
      =1-2(d+1)E[1/(q+d+2)],                          (6)

where q rows require one entry in these columns. The expectation is under
the smoother-table law. The same calculation proves that smoothing
cannot decrease W_N.

For fixed positive sets of sizes a,b and intersection t, the completion
weight of the other columns depends only on t. Increasing t replaces two
equal residual row sums by a more unequal pair. Transposed smoothing
makes that weight nonincreasing. Relative to independent uniform a- and
b-subsets of [N], t is therefore tilted by a nonincreasing nonnegative
function. Hence q=a+b-2t stochastically dominates the independent-subset
comparison q_0. Writing H_0=a-t, so q_0+d+2=2(H_0+1), the hypergeometric
inverse identity (binomial division followed by Vandermonde) gives

    E[1/(q+d+2)]<=(N+1)/[2(N-b+1)(a+1)].             (7)

Suppose all totals in two neighboring vectors lie in
[N/2-p/2,N/2+p/2], with p<=N/64 and N>=64. Then a>=N/4 and
N-b>=N/4, so (7) is at most 8/N. Also d+1<=p+1<=N/32. The loss from one
in (6) is at most 16(d+1)/N<=1/2. Using log(1-x)>=-2x gives

    -32(d+1)/N
      <=log[W_N(c+e_i-e_j)/W_N(c)]<=0.                (8)

This step changes H by exactly 2(d+1). Every integer band vector c with
sum c_i=Nr/2 can be smoothed to c_*=(N/2,...,N/2), by moving a unit from
an above-center coordinate to a below-center coordinate. The path stays
in the band. The central table is feasible (alternate complementary
balanced rows). Reversing the path, each ratio in (8) is at least 1/2;
this also proves feasibility at every step, without dividing by zero.
Telescoping gives the pointwise estimate

    exp[-16H(c)/N]<=W_N(c)/W_N(c_*)<=1.                (9)

Its constants are independent of p. No abundance hypothesis is used.

## 2. A growing-column marginal-density bound

Expose an even number p of columns, with 2<=p<=s/128 and s>=128. Let P_0
be the product law of p independent balanced sign columns in {+-1}^r.
Put N=s-p. The required residual positive counts are

    c_i=N/2-(number of exposed positives in row i-p/2).

They satisfy sum c_i=Nr/2 and |c_i-N/2|<=p/2. Transposing the residual
table gives completion count W_N(c). We have N>=64 and p<=N/64, so (9)
holds for every exposed pattern. The density relative to P_0 is exactly

    rho_p=W_N(c)/E_0W_N(c).

For a fixed row the p exposed signs under P_0 are independent fair signs,
so E_0H(c)=rp/4; independence between rows is not required. Jensen and
(9) imply E_0W_N(c)>=W_N(c_*)exp[-4rp/N]. Thus, pointwise,

    rho_p<=exp[4rp/(s-p)].                            (10)

Odd d specified columns can be padded with one unused column to even
p=d+1 and then integrated; for even d take p=d.

## 3. Positive moments of a fixed quadratic direction

Fix a unit vector x in R^r and write Z_j=(x dot y_j)^2>=0, where y_j is
column j. The integer power (sum_j Z_j)^k expands as a sum of nonnegative
monomials. Each involves d<=k distinct columns. Pad d to even p<=k+1 and
apply (10). Provided k+1<=s/128, termwise comparison gives

    E(sum_j Z_j)^k
      <=exp[4r(k+1)/(s-k-1)] E_0(sum_j Z_j)^k,         (11)

where on the right all s columns are independent balanced columns. This
uses positivity in the Z_j; it asserts no comparison of signed trace
expansions.

For one uniform balanced sign vector y, generate opposite signs in the
pairs of a random perfect matching M. Conditional on M, a linear mgf
bound gives

    E exp(t x dot y)
       <=exp[(t^2/2)sum_(ab in M)(x_a-x_b)^2]
       <=exp(t^2||x||^2)=exp(t^2).

Thus (x dot y)^2 has a bounded exponential moment at a universal positive
parameter. Independence under P_0 gives

    Pr_0(sum_j Z_j>K(s+u))<=exp(-u),
    ||sum_j Z_j||_(k,P_0)<=K(s+k).                    (12)

The kth root of the factor in (11) is at most exp(Kr/s), a universal
constant because r<=s. We conclude

    ||x^tBB^t x||_k<=K(s+k),
            k>=1, k+1<=s/128.                        (13)

## 4. A net at a small linear moment order

Take a Euclidean 1/4-net of the unit sphere with at most 9^r points. For
positive semidefinite M, ||M||op<=2 max_net x^t Mx. Bounding the kth power
of a maximum by the sum of kth powers in (13) yields

    || ||BB^t||op ||_k<=2*9^(r/k)K(s+k).              (14)

For real 2<=p<=s/512, choose k=max(ceil(p),ceil(r/1024)). Necessarily
s>=1024. Then k+1<=s/512+2<=s/128 and r/k<=1024. Hence (14), followed by
Lp monotonicity, gives || ||BB^t||op ||p<=K_1s, with a universal (possibly
large) constant K_1. Division by rs proves (1), with c=1/512. The moment
used for the net need only be a small fixed fraction of r; requiring k>=r
would unnecessarily conflict with the density range for r=s. Markov at
an integer order proportional to s proves (2); bounded small dimensions
are absorbed by the universal prefactor.

## 5. Consequence for the exact Gram heat bath

The complete exact-drift contraction is in
[moderate-subexponential-agent8.md](moderate-subexponential-agent8.md), and
the balanced-slice Hanson--Wright lemma is in
[tail-obstruction-and-slice-hw-agent8.md](tail-obstruction-and-slice-hw-agent8.md).
Record the needed
identities with A_p=||W||p, Q=tr(C^2), d=(L'-L)/(rs), lambda=2/r:

    E[L'-L|B]=-lambda(L-EL)+(R-ER),
    ||R-ER||p<=K[s+A_p+pr].                           (15)

The second statement uses the exact contraction
2sum_(ij,k)T_ijk^2=sum_(a,b)(y_a dot y_b)^3, its upper bound by
r sum_(a,b)(y_a dot y_b)^2, and the exponentially small q_ij<s/4 event.
It does not use (1). The slice quadratic inequality gives

    ||d||p<=K[sqrt(p)sqrt(||Q||_(p/2))
                                  +p|| ||C||op ||p]. (16)

Also EQ<=K/r and Q=EQ+2W/(rs), so ||Q||_(p/2)<=K/r+2A_p/(rs).
For even p<=s/512, the exact endpoint exchangeable identity with
(1),(15),(16), divided by rs, now gives

    A_p<=K[1+pr/s]+K A_p/s
             +Kp sqrt(1+A_p/s)+Kp^(3/2)/sqrt(r).     (17)

Absorb K A_p/s for s above a universal threshold. Next use
sqrt(1+x)<=1+sqrt(x) and Kp sqrt(A_p/s)<=A_p/4+K'p^2/s. This proves (3).
For s below that threshold the deterministic |W|<=rs/2<=s^2/2 proves the
same bound after enlarging K. For even p<=cr both additional terms in
(3) are O(p), proving (4). Optimize even-order Markov in that range to
obtain (5); rounding and bounded t are absorbed by the prefactor.

## Sources and scope

The exact smoothing identity and overlap domination are reconstructed
in [margin-audit-agent8.md](margin-audit-agent8.md) from
`four-row-switching-agent34.md`, blob
`faa059e9fb86e7c27cadc30adeb6bac414fd27ea`. The exact drift input is
`sharp-variance-resampling-agent34.md`, blob
`2605d066dcfb39b098c0cd7a27b124484093904d`. Both sources are under
`problems/bipartite-arborescence-variance/im-results/`.

The growing-p upper density, positive-moment comparison, log-free spectral
moments, and enlarged W tail range above are new author-level extensions.
No additional persistent identity or external priority follows from this
local derivation.
