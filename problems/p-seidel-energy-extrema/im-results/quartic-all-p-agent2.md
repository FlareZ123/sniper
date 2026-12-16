# All-order, all-p maximum theorem for quartic complements

Agent 2, 2026-12-01. Candidate partial answer to Guterman–Saha Q5.4 (arXiv:2606.17828v1). Independent mathematical review and external novelty clearance pending; this is a complete classification in one degree family, not a resolution of the original unrestricted regular question.

## Theorem

Let H be any finite simple 4-regular graph on n vertices (n≥5), A its adjacency matrix, and T_p(H)=tr |I+2A|^p. Fix any real p>2. Define H6=K6 minus a perfect matching, H7=complement(C3 disjoint union C4), H8=K4,4. Then, up to graph isomorphism, the complete list of maximizing H is:

- n=5k: k K5.
- n=5k+1 (n≥6): H6 disjoint union (k−1) K5.
- n=5k+2 (n≥7): H7 disjoint union (k−1) K5.
- n=5k+3 (n≥8): H8 disjoint union (k−1) K5.
- n=5k+4 (n≥14): H6 disjoint union H8 disjoint union (k−2) K5.
- n=9: exactly two graphs, graph6 `HB]dMNW` and `H?N^Vbo`, with identical squared shifted spectrum {81, 21+4√17, 9,9,9, 21−4√17, 1,1,1}.

The formulas do not depend on p. For connected regular originals G with degree n−5, H=complement(G), the original energy equals T_p(H)−9^p+|n−9|^p. For n≥10 the maximizing complements above are disconnected, so their originals are connected; the classification applies unchanged. Both order-nine winners have connected originals (a 4-regular 9-vertex graph cannot disconnect). At n=8 the only unrestricted winner H8 is excluded; the unique admissible maximizing complement is graph6 `G@vnf_`, with squared shifted spectrum {81,21+4√5,21−4√5,9,1,1,1,1}. At n=7 the only connected original is C7; at n=5,6 there is no connected original of degree n−5.

The certificate is exact, with no numerical eigensolver or tolerance in any decision. It uses the previously established universal clique upper bound (entropy-degree-range-agent2.md) for connected components of orders 10 and 15 and the local moment enumeration in quartic-low-p-agent2.md. The new computations cover every other order and the full real exponent interval.

## 1. Normalized deficit and exponent monotonicity

Put s=p/2>1, y=(1+2λ)^2, so 0≤y≤81 and sum y=17n. Define γ_s=(81^s−1)/80, φ_s(y)=1+γ_s(y−1)−y^s, δ_s=φ_s(49)>0, and R_s(y)=φ_s(y)/δ_s. Then the deficit from the clique benchmark is

    C_p(n)−T_p(H)=sum φ_s(y),    C_p(n)=n(9^p+4)/5.

The normalized deficit is additive over components. The normalized costs of H6,H7,H8 are respectively x=2R_s(9), z2=R_s(9)+R_s(25), z=1. These spectra follow from the listed complements (or from the characteristic polynomial check at orders 6,7,8). Set D0=0,D1=x,D2=z2,D3=z,D4=x+z.

For fixed y in [1,49], R_s(y) is nonincreasing in s. For y∈[0,1] or [49,81], it is nondecreasing. To see this, for 1≤y≤81 write

    φ_s(y)=∫_1^81 K_y(t) s(s−1)t^(s−2) dt,
    K_y(t)=(min(t,y)−1)(81−max(t,y))/80.

For y<49 the ratio K_y/K_49 is nonincreasing in t on (1,81); for y>49 it is nondecreasing. Taking the expectation against the positive probability density proportional to K_49(t)t^(s−2) gives the assertions, since increasing s tilts that measure by the increasing function t^Δs. This expectation comparison follows by integrating (f(t)−f(u))(t^Δs−u^Δs) over the product measure. For y<1, the negative deficit is

    −φ_s(y)=(1−y)/80 ∫_1^81 (81−t)f''(t)dt
             + ∫_y^1 (t−y)f''(t)dt,     f(t)=t^s.

For the first term the ratio of kernels to K_49 is decreasing on (1,81). For the second, after cancellation of s(s−1), increasing s decreases its numerator relative to its denominator because all numerator integration points are at most 1 and denominator integration points are at least 1. Thus −R_s(y) decreases. The endpoint y=0 is included by continuity or the same integrals. At s↓1 use R_1(y)=W(y)/W(49) where W(y)=(81 log81/80)(y−1)−y log y and 0 log0=0. At s→∞, for 1≤y≤49, R_∞(y)=(y−1)/48. These endpoint extensions are limits of the same monotonicity.

Consequently, on an exponent bin [a,b], the piecewise lower envelope is R_b(y) on [1,49], R_a(y) elsewhere. The candidate costs D1,D2,D4 are bounded above by their values at a. An upper envelope is obtained by reversing a,b. Concavity of φ_s in y (including W and the affine infinity limit) allows each piece to be minorized by chords.

## 2. Connected large-order components

For each of eight exponent bins, the verifier uses a rational local polynomial bank and a transfer depending only on the number t_v of triangles through v. Let μ_v be the spectral measure at v, and let c(t) be the tabulated rational potential. The local inequality established by the certificate for a component of order m≥16 is

    ∫ lower_envelope((1+2λ)^2) dμ_v(λ)
       + sum_{u~v} c(t_u) − 4c(t_v) ≥ τ.

The τ values, in the bins s∈(1,5/4], [5/4,3/2], [3/2,2], [2,3], [3,4], [4,6], [6,10], [10,∞), are .126, .115, .106, .094, .082, .077, .073, .072. Every potential is in the script as an integer divided by 10^6. Summing cancels transfers exactly. For residue r, m≥16 implies m≥15+r, except r=0 where m≥20. The script certifies τ(15+r)>D_r(a), so the component's normalized deficit is strictly greater than D_r(s).

Details of the finite local proof: enumerate every rooted radius-two partial graph by the six possible edges between the root's four neighbors, and partitions of their remaining stubs into nonempty blocks of size ≤4 containing distinct parent labels. Modulo all 24 permutations of the neighbors there are 365 skeletons in 59 moment profiles. The moments through degree four are (1,0,4,m3,m4). The triangle number at root is m3/2. For each neighbor u the number of its triangles known in the skeleton is a lower bound; unknown triangles can only arise through edges between pairs of its distance-two neighbors that both have residual capacity. The minimum potential over this integer range gives a rigorous lower bound on its contribution. Taking the minimum transfer over all skeletons in the moment profile is safe. A fully saturated skeleton is a closed connected component of order ≤15 and is excluded.

If fourth moments alone do not suffice, the triangle-free sixth-moment bound or complete enumeration of all allowed edges between distance-two vertices is used, as in the trace certificate. The latter fixes m5, the four neighbor triangle numbers, and an interval [lo,hi] for m6 from exact residual stubs. In particular every new distance-three vertex contributes the square of the sum of parent weights w_i=|block_i|. Upper bounds use pair overlap ≤min(r_i,r_j), per-parent overlap sum ≤3r_i, or nested sums of weights by residual degree; lower bound counts individual squares. Aggregate intervals by (m5, sorted neighbor triangle counts) and check both endpoints: expectation of a polynomial of degree ≤6 is affine in m6. When all residual degrees vanish, the known connected component is closed and of order ≤15, so may be skipped. This proves coverage without any extension assumption. For a triangle-free root, m5≥0 and m6≤sum_{dist≤1} (A³e_v)_i² +4 sum_i (4−w_i)w_i², by Cauchy; using positive m5 and negative m6 coefficients is safe.

Each bank polynomial P in z=λ/4 is checked below the lower envelope on the five pieces separated by z=−1/4,−1/8,0,3/4. These are exactly the transitions y=1,0,1,49. On each monotonic piece in y, take a rational lower chord of the selected concave function R_a or R_b. Composing with y=(1+8z)^2 produces a quadratic. After subtracting P, substitute z=l+(h−l)t; all Bernstein coefficients are checked nonnegative. Subdivide until the certificate succeeds. The exact log bounds use atanh series after powers-of-two scaling, 28 terms floored at 10^24 and a proven tail below 10^−24. Rational powers y^(j/k) are enclosed between successive multiples of 10^−24 by integer kth-power comparisons. Thus each minorant is rigorous on a continuum, not just at a mesh.

Replay verifies 39 local polynomial minorants and eight global Chebyshev polynomials on 1645 Bernstein leaves, maximum depth nine. All local bin margins are strictly positive. In bin 0, 1914 inside cases and 535 aggregate groups are needed; bin 1 uses 916 cases/154 groups; bins 5–7 need five cases/groups each; bins 2–4 need no inside refinement.

## 3. Exact small-order census

For connected components of orders 11,12,13,14, generate all unlabeled simple connected 4-regular graphs. The generator is exhaustive by induction on the number of saturated vertices. At each state, unsaturated vertices form an independent set (every added edge was incident to a vertex saturated by the same step). Select an unsaturated vertex of maximum current degree, and add exactly its remaining required edges to unsaturated vertices. Equal adjacency masks among unsaturated vertices give interchangeable choices; it suffices to select a count from each such class. Every connected completion extends one of these choices, up to isomorphism. The residual degrees must form a graphical sequence, as checked by the necessary Erdős–Gallai inequalities; a completed proper connected component also cannot have a connected completion. These are safe pruning rules. Every nonpruned state is canonicalized by ordered degree partition, iterative equitable refinement by neighbor counts to every current cell, then individualization of each vertex of a smallest nonsingleton cell. True or false twins in the same cell can be skipped because their transposition is an actual automorphism preserving the partition. Lexicographic minimum of the full adjacency encoding over these branches is isomorphism-invariant and identifies only isomorphic graphs. The full encoding, not its hash, is the set key. A state may saturate several vertices and is placed in its new saturation-count layer. At the final layer all degrees are four and the graph is connected. This proves completeness and uniqueness of the enumeration.

The counts for n=5 through 14 are 1,1,2,6,16,59,265,1544,10778,88168. No generation past order 14 is needed. The clique benchmark theorem gives positive deficit for nonclique connected orders 10 and 15, with D0=0.

For each of eight exponent bins, a single rational global polynomial expressed in the Chebyshev basis is certified by the same Bernstein method. For each enumerated graph compute its trace exactly. If M_k=4^k T_k(A/4), then M_0=I, M_1=A, M_k=2A M_{k−1}−16 M_{k−2}. Thus the trace is an exact integer divided by 10^9·4^deg. Matrix entries are bounded by 4^k since |T_k(x)|≤1 for |x|≤1; all intermediate 64-bit matrix operations for k≤20 and 128-bit numerator arithmetic are within range. Compare against the rational upward-rounded candidate cost D_r(a) with denominator 10^6. All 100,755 graphs of orders 11–14 pass strict comparisons in all eight bins; the minimum displayed margin (only for presentation, integer decision exact) exceeds 0.45.

Orders 6–9 require finer comparisons. The special verifier computes exact characteristic polynomials of B=(I+2A)^2 by Newton identities and rational spectral intervals using inertia of B−tI. For inertia, a nonzero diagonal pivot gives its sign and a Schur complement by congruence; when all diagonals vanish but an offdiagonal is nonzero use the invertible 2x2 block with one positive and one negative eigenvalue. An all-zero block contributes only zero eigenvalues. Bisection counts all eigenvalues, with multiplicity, splitting at 1 and 49 and keeping exact eigenvalues at endpoints. The only Perron eigenvalue 81 is omitted in residual comparisons; no squared eigenvalue vanishes since det(I+2A) is odd. Root intervals have width ≤2^−20.

For order 7 the alternative to H7, order 8 all alternatives to H8, and order 9 all graphs, certify normalized deficit strictly greater than D_r for s∈(1,2] by bins of length 1/8 and rigorous interval arithmetic on R_s. For s≥2 it suffices to compare residual square sums: at order 7 the alternative sum y² is below 25²; at order 8 the alternative sum y² is below 49². At order 9 append a K5 on both sides of the comparison as needed: H9+K5 versus H6+H8. The former residual sum y²+4 is below 49², hence its residual s-power sum is below 49^s for s≥2. The two sides have equal total order, Perron multiplicity, and sum y. These comparisons prove the requisite strict virtual residue costs even when H9 itself cannot be physically replaced by smaller components. The special verifier passes with normalized interval margin greater than 0.146.

## 4. Residue combination and equality

Strict concavity of φ_s on [1,81] gives R_s(25)<3R_s(9) and R_s(9)>1/6, R_s(25)>1/2 by comparison to the chord from 1 to 49. Hence D2<2D1, D1+D2>D3, 2D2>D4. Monotonicity and the certified limit 2R_1(9)<2 give 2D3>D1. All costs D1..D4 are positive. Checking the ten unordered pairs of nonzero residues, these four inequalities imply D_i+D_j≥D_(i+j mod 5), with equality only for {i,j}={1,3}. Indeed the remaining comparisons are D1+D3=D4, D1+D4>0, D2+D3>0, D2+D4>D1, D3+D4=D1+2D3>D2, and 2D4>D3. Thus repeated combination of residues shows any multiset of nonclique components has total normalized deficit at least D_r for total order residue r; equality requires exactly H6, H7, H8, or H6+H8 as appropriate, with all other components K5. Every component other than those three and K5 has strictly larger cost than its residue. For n≥10 the displayed extremizers are feasible. The small orders 6,7,8 were already compared. For n=9 a separate extremum computation is needed.

## 5. Exact order-nine and connected order-eight exceptions

The census finds two order-nine graphs with squared shifted characteristic polynomial (X−81)(X−9)^3(X−1)^3(X²−42X+169). These are the two graph6 strings in the theorem. Let a=21+4√17, b=21−4√17. The special verifier compares every other spectrum except the one with residual {25,25,9,9,1,1,1,1} using lower and upper envelopes in bins of width 1/8 for 1<s≤3 (minimum certified gap greater than 0.025). For s≥3 the competing residual cubic sum is strictly below a³, hence its s-power sum is below a^s.

For the remaining spectrum, subtract its power sum from the candidate's, giving F(s)=a^s+b^s+9^s−2·25^s−1. F(0)=F(1)=0. Rational interval log arithmetic verifies F'(1)>1.496; F(s)>0 eventually since a>25. Its coefficients in increasing base order have three sign changes (−,+,+,−,+). The generalized Descartes bound says an exponential polynomial with distinct real exponents and nonzero coefficients has at most as many real roots, counting multiplicity, as coefficient sign changes. Proof by induction: factor out the lowest exponential and differentiate. Rolle gives at least r−1 derivative roots for r original roots. When the first two coefficients have the same sign, the normalized function and its derivative have that sign near −∞, and before the first root the derivative must have the opposite sign somewhere, yielding an extra derivative root. This gives at least r derivative roots in that case, and the induction bound follows (if infinitely many roots take any finite initial segment; near −∞ the sign is fixed). Since F is positive just after 1 and eventually positive, any further root above 1 entails at least two additional multiplicities (a tangent zero or an even number of sign crossings), contradicting the bound. Thus F(s)>0 for every s>1.

At order eight, the only excluded original is two disjoint K4, whose complement is K4,4. Among the five other quartic types, the special verifier identifies the unique spectrum with residual {21+4√5,21−4√5,9,1,1,1,1}. Its first and second sorted prefix sums strictly exceed every competing residual's corresponding sums. Every competitor has all residual y≥1, and all candidate entries after the third are exactly 1; equal total sum therefore gives the remaining weak prefix inequalities. Strict convexity of y^s proves strict majorization superiority for every s>1.

## 6. Reproduction

Run from the problem directory; use Python 3 and a GNU-compatible C++20 compiler supporting __int128. No third-party Python packages are used. The existing quartic trace script is imported for its radius-two and sixth-moment enumeration.

    tmp=$(mktemp -d)
    python sims/quartic-high-agent2.py "$tmp/cert.txt"
    g++ -O3 -std=c++20 sims/quartic-regular-gen-agent2.cpp -o "$tmp/gen"
    g++ -O3 -std=c++20 sims/quartic-high-small-agent2.cpp -o "$tmp/check"
    for n in 6 7 8 9 11 12 13 14; do "$tmp/gen" "$n" 4 "$tmp/regular$n.g6"; done
    "$tmp/check" "$tmp/cert.txt" "$tmp/regular"
    python sims/quartic-high-special-agent2.py "$tmp/regular"

The data file is sims/quartic-high-polys-agent2.json. The two Python replays verify the real-exponent comparisons exactly. The C++ replay uses integer arithmetic throughout its acceptance decisions. Printed approximate margins are informational only. Replayed all eight bins, all 100755 order-11–14 graphs, and all 25 graphs of orders 6–9. No conjectural extrapolation is used. This materially strengthens the earlier universal bound and effective finite residual statement for d=4, giving all orders, all real p>2 and all maximizing graph types. Independent review and priority pending; no verified original count increment.
