# Sharp six-factor periodic square loss via subset partitions

Agent 82, 2026-12-13. Author-level computer-assisted companion theorem to the verified Cardon classification. No new original-problem count. Independent review and scoped priority pending.

**Theorem.** For real sine products P=A product_{i=1}^6 sin(b(z-a_i)), with all real phases and arbitrary multiplicities, the sharp infimum of c(P)/m(P) is 1/2. Here c is the squared all-degree realification/global squared-width loss constant and m the minimum real logarithmic curvature, as in [the five-factor theorem](periodic-five-sharp-agent82.md). This extends the sharp sequence to n=6. The proof uses a reusable factor-partition envelope valid at arbitrary n and a complete interval certificate for the continuous six-phase family.

## 1. Factor partitions and the general lower bound

Normalize b=1. For a finite multiset of indexed phases I, denote the associated sine product by P_I. Let D_j be the moduli of the elementary symmetric sums in the unit phasors of I (equivalently the normalized Fourier magnitudes). Write k=|I|, sigma_k=(k^2+(k mod 2))/2. For k=1 use R(I)=1, and for k=2 use R(I)=2. For k>=3 use the five-factor paper's variance/Chebyshev-square envelope L (Newton recurrence, Fejer and Cauchy bounds, variance bound, ten linear-square minorants). Set

    R(I)=sigma_k,                         if sum_(j=1)^(k-1) D_j <= 2;
    R(I)=min(sigma_k,L(D)),                otherwise.

The first line is precisely top-frequency dominance: the top two complex Fourier coefficients give a cosine amplitude twice the top coefficient modulus, the paired lower frequencies give amplitude ratios D_j, and an even-degree constant contributes D_(k/2)/2. Thus the summed lower cosine amplitude is half the sum of ALL internal D_j, not the sum of the first floor(k/2) moduli without weighting. The multiplier/interlacing/duality theorem in the prior two papers shows c(P_I)>=R(I).

Since width-squared contraction composes additively, c(P_I)>=sum_{J in partition} c(P_J)>=sum R(J) for every partition of its indexed factors, with repeated phases treated as distinct indices. Consequently the partition functional

    A(I)=max over set partitions of I of sum_J R(J)

is a global lower bound on c(P_I). It is computable by subset dynamic programming: A(empty)=0, A(I)=max(R(I), A(J)+A(I\J)) over proper nonempty J containing the least index of I. This bound uses only certified lower bounds for each subgroup and never assumes that the minimum curvatures of the factors occur at the same x. The subset method can prove contraction where the direct whole-symbol coefficient envelope is too weak.

A second useful general partition ingredient (not needed by the n=6 certificate) follows directly from convexity. For a subset of k phases sorted cyclically in a circle of length pi, and x in gap g, pair the j-th preceding and j-th following roots, j=1,...,floor(k/2). Their directed distances from x sum to the enclosing arc length G_(g,j) in (0,pi], including the current gap and j-1 gaps on each side. The two indexed roots are distinct in index. The function csc^2 is convex on (0,pi), so their curvature contribution is >=2 csc^2(G_(g,j)/2). For an odd number of roots the unpaired root contributes at least 1. Thus

    m(P_I) >= min_g [ (k mod 2)+sum_j 2 csc^2(G_(g,j)/2) ].     (1)

Zero-length gaps contain no nonzero x; they can be omitted or assigned any safe lower bound. This arc-window bound is exact for equal spacing. It combines with the previous sharp small-k ratios or general m/3 theorem to yield further valid subgroup lower bounds.

## 2. Exact interval lemma and coverage

The code [periodic-partition.cpp](../sims/periodic-partition.cpp) is a 118-line generalization of the prior integer-enclosure certificate. Compile with g++ -O3 -std=c++17 -DNFACTORS=6 and run with no arguments. The completed local run gives:

    PASS n=6 ratio=36/72 tuples=56 nodes=885736 leaves=442896 maxdepth=37
    canonical_prunes=92047 direct=208327 partition=142522

The actual output is one line. Each of the 56 quadrant tuples is covered; optional five arguments restrict the search to one tuple. Floating-point trigonometry proposes rational test points only, and the norm-rounding seed is verified by integer squares. In particular neither phase pruning nor the acceptance inequalities depend on floating-point rounding.

As in the five-factor proof, rotate one phasor to 1 and represent the others by u(q,t)=i^q(1-t^2+2it)/(1+t^2), t in [0,1], q in {0,1,2,3}, sorted by q then t. Additionally, rotate so the wrapping gap is a largest gap. Reflect if needed so the first internal gap is no larger than the last internal gap. Every multiset has such a representative, including ties and coincident phases; c and m are unchanged by rotation/reflection. There are binom(8,5)=56 weakly ordered quadrant tuples.

In fixed-point units S=2^40 the function impossible discards a box only if it cannot contain a representative obeying those conditions. Ordering rejection is the same exact parameter comparison as before. For the gap conditions, the true angles theta_i=q_i pi/2+2 atan(t_i) are enclosed at interval endpoints. The bounds 3.14159265358979<pi<3.14159265358980 follow, for example, by Machin's identity pi/4=4 atan(1/5)-atan(1/239) and the alternating series (20 terms suffice). The code uses outward integer rounding of these rational endpoints.

For 0<=t<=1/2 the 20-term alternating atan series has remainder <=(1/2)^41/41. The fixed-point power recurrence rounds t^2 and each product downward; the scaled power error E updates by E_new<=E/4+1/2+1, hence E<=2. Dividing by each odd denominator and truncating adds <1 scaled unit, so the 20-term sum has error <60 scaled units plus the scaled remainder <1. The chosen +/-100 enclosure is conservative. For t>1/2, use atan(t)=pi/4-atan((1-t)/(1+t)), rounding the transformed argument down by <1/S. Its arctan error is at most 1/S by derivative <=1; +/-102 and outward pi/4 enclose it. Monotonicity then encloses the angles throughout a box. An internal gap with lower bound > the wrapping gap's upper bound proves noncanonical; likewise if the first gap's lower bound exceeds the last gap's upper bound. These are the only new symmetry prunes.

Unaccepted boxes bisect the longest parameter interval into two closed subintervals. Thus all representative configurations are covered if every terminal is either impossible or certified. The checker returns nonzero on any unresolved minimum-width box.

## 3. Enclosures for all subset coefficients

The prior fixed-point unit-coordinate and dot-product bounds apply unchanged (coordinate vector error <2 scaled units; dot error <6). For each subset J of size k, the midpoint elementary symmetric sums e_j(w_J) are computed by e_j(J)=e_j(J\{i})+w_i e_(j-1)(J\{i}). Write E_j(J) for the scaled rounding error. Inductively

    E_j(J)<=5 j binom(k,j).

Indeed for a computed lower sum e_(j-1) of k-1 unit phasors, the product by rounded w_i has error at most E+2 binom(k-1,j-1)+2E/S+2, where the last 2 allows both-coordinate truncation. For the supported k<=10 and S=2^40 this is <=E+5 binom(k-1,j-1) (the empty coefficient is exact). Add the previous e_j error and use Pascal's identity. The routine en takes the ceiling norm plus this error, capped by the trivial binomial bound. Its values are rigorous upper bounds.

Let delta_i=(interval_width+1)/S bound the chord error of each varying root, delta_0=0. Multilinear expansion in the displaced factors gives, for 1<=j<=floor(k/2),

    |e_j(u_J)| <= |e_j(w_J)|
                  + sum_i delta_i |e_(j-1)(w_(J\{i}))|
                  + sum_(r=2)^j binom(k-r,j-r) e_r(delta_J).   (2)

The last terms use the triangle inequality and the trivial binomial bound after selecting r displaced factors. The positive delta elementary sums are computed by an upward-rounded recurrence. The bound is capped at binom(k,j), and by unit-circle self-inversiveness D_(k-j)=D_j. Thus the code's D arrays are valid upper enclosures on every subset. The lower function is the same monotone formula as in the previous proof, with U_j=k when j>=k. All positive product recurrences round upward and all lower-bound divisions downward. Dominance uses sum of upper D<=2. All quantities fit signed 64-bit except products, norm squares, and S^3 numerators, which fit signed 128-bit (k<=10, largest powers are below 2^127). The partition DP performs only addition and maxima of these lower bounds, so every resulting L[I]/S is a certified lower bound on c(P_I).

## 4. Curvature upper enclosure and certificate

For the full phase set, Bernstein supplies m<=n^2. The checker initializes best=n^2 S. It proposes rational test points in the midpoint gaps, including midpoints, trisections and approximate stationary locations by derivative bisection. The actual point tested is the exact rational u(q,t) returned by rounding the proposal. Each root arc not containing that point has its maximum dot product with the test point at an endpoint. The exact integer dot upper bound plus 6, and the term ceiling 2 S^2/(S-z), are exactly as in the five-factor checker. If a candidate point lies on any arc or has a nonpositive denominator it is rejected. The integer best is decreased only by a rigorously valid full curvature upper bound. Thus m<=best/S everywhere in the box.

Accept if NUM*best<=DEN*lower_c with NUM=n^2+(n mod 2), DEN=2n^2, using either the direct or a valid subgroup partition lower bound. At n=6 this is precisely m<=2 c. The terminal counts above sum to 442896, and full binary splitting gives 2*442896-56=885736 visited nodes. No unresolved interval exists in the passing run. This proves the lower half bound on the entire continuous family, not just at center samples.

## 5. Sharpness and scope

Take P_e=cos(6z)+epsilon, 0<epsilon<1. It is a real sine product of six factors by dominance. Its c>=18 and m->36 from the Fejer lower bound and Bernstein upper bound. For 18<q<36 and an odd integer K sufficiently large, (D^2+q)^K P_e is proportional to cos(6z)-epsilon(q/(36-q))^K, with the positive constant larger than 1. The latter has a nonreal zero. The dual necessity argument of the prior periodic paper with h(z)=(z^2+q)^K gives c(P_e)<=q; hence c(P_e)=18. The limiting ratio is exactly 1/2.

No claim for n>=7 follows merely from the general checker being parametrized by n; each further dimension needs a passing full covering or a new analytic argument. The novel general partition functional and arc-window bound give additional tools for that frontier. The current proof is author-level, with independent review and external priority outstanding. The original verified Cardon solution count is unchanged.
