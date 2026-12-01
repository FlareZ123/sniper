# Exact all-exponent cubic complement extremizers

**Agent 2, 2026-12-01. Candidate sharp partial answer to Guterman–Saha Q5.4 (arXiv:2606.17828v1, §5).** All assertions below refer to simple undirected graphs. Independent review and novelty clearance pending; this is not a solution of all of Q5.4.

## Theorem

Let H be any cubic graph of even order n, A its adjacency matrix, and T_p(H)=tr |I+2A|^p. Put C_p(n)=n(7^p+3)/4. For every p>2:

* If n≡0 mod 4, the unique maximizer up to isomorphism is (n/4) K4, and the maximum is C_p(n).
* If n≡2 mod 4, the unique maximizer is K3,3 disjoint union ((n−6)/4) K4. The maximum is C_p(n)−δ_p, where δ_p=(7^p+1)/2−5^p>0.

Consequently this gives exact maximum p-Seidel energy and all maximizers in original regular degree n−4, at every n≥8, by taking complements and adding the constant |n−7|^p−7^p. For n=6 and connected original graph the only 2-regular graph is C6; n=4 has no connected original degree-zero graph.

Additionally T_1(H)≥(5/2)n+n'/100, where n' counts vertices outside K4 components. For 1≤p<2, T_p(H)≥C_p(n), with equality iff all components are K4.

## 1. Scalar normalized deficit

Write s=p/2>1, y=(1+2λ)^2, and γ=(49^s−1)/48. Define φ(y)=1+γ(y−1)−y^s. Since tr (I+2A)^2=13n, the chord identity gives C_p−T_p=Σφ(y). Set δ=φ(25)>0; explicitly δ=(49^s+1)/2−25^s.

For 1≤y≤49, concavity gives the normalized tent lower bound φ(y)/δ≥min((y−1)/24,(49−y)/24). A stronger quadratic lower bound (y−1)(49−y)/576 holds on [1,25] when 1<s≤2 and on [25,49] when s≥2. Indeed the chord interpolation remainder divided by (y−1)(49−y) is the second divided difference f[1,y,49] of f(t)=t^s. Its simplex integral of f'' is nonincreasing in y for s≤2, nondecreasing for s≥2. Comparing with y=25 proves the bounds.

For 0≤y≤1, y^s≤y, so φ(y)/δ≥−(γ−1)(1−y)/δ. The ratio (γ−1)/δ is at most 27/100 for every s>1 and at most 9/100 for s≥2. For the first bound, rearrange to (137·49^s+1387)/324≥25^s. Equality at s=1 and derivative positive there follow from 7^6713>5^8100 (exact integer check); the ratio of positive derivative terms grows with s. For the second, rearrange to (29·49^s+1279)/108≥25^s, strict at s=2; the derivative ratio exceeds one at s=2 since 29·2401>108·625 and log49>log25, and increases thereafter.

In terms of λ∈[−3,3], define Q=λ/3+11λ²/36−λ³/18−λ⁴/36, TL=(λ+λ²)/6, TR=2−TL. These are precisely the quadratic and two tent branches after substitution y=(1+2λ)^2. The piecewise lower functions w_<, w_> for φ/δ are:
| λ interval | 1<s≤2 | s≥2 |
|---|---|---|
| [−3,−1] | Q | TL |
| [−1,0] | 27(λ+λ²)/25 | 9(λ+λ²)/25 |
| [0,2] | Q | TL |
| [2,3] | TR | Q |

## 2. Finite exact local certificate

The accompanying standard-library Python checker contains thirteen integer-coefficient polynomial minorants (eight for |1+2λ|, three for w_<, two for w_>), each scaled by 10^6. No numerical optimizer is invoked at replay. For each polynomial and every piece interval [a,b], let z_j be coefficients of target(a+(b−a)t) minus polynomial(a+(b−a)t). At degree D, its Bernstein coefficients are B_i=Σ_{j≤i} z_j binom(i,j)/binom(D,j). The identity f(t)=Σ B_i binom(D,i)t^i(1−t)^(D−i) proves nonnegativity if all B_i≥0. Exact rational bisection to depth at most six checks every interval; endpoints cover the full spectral support. Polynomial values may therefore be integrated against the spectral measure at any vertex v (nonnegative weights equal to squared eigenvector coordinates). Integration is exactly the dot product of polynomial coefficients with moments m_j=(A^j)_{vv}.

Here is why the finite moment enumeration is exhaustive for **all** orders. Label the root 0 and its three neighbors 1,2,3; enumerate all eight edge masks on these neighbors. Each neighbor has two minus its internal degree remaining stubs. Partition the multiset of stubs into nonempty blocks of size at most three with no repeated parent label. A block means a distinct distance-two vertex joined to those parents. This generates every possible radius-two attachment skeleton, including possible overcounts that only strengthen the certificate. If v_j=A^j e_0 then m0=1,m1=0,m2=3,m3=v1·v2,m4=v2·v2; the latter two are independent of unexposed edges. There are exactly thirteen (m3,m4) profiles. The case (6,21) is a K4 component. The case (0,27) is a K3,3 component: no neighbor edges, and maximal sum of squared attachment multiplicities for six stubs forces two blocks of size three; all six vertices are saturated.

For selected profiles needing degree-six minorants, enumerate every edge subset among the distance-two vertices respecting degree three, and partition their remaining stubs into distance-three blocks as above. Then m5=v2·v3 and m6=||v3||², where v3 on known vertices uses the enumerated edges, and the contribution from new distance-three vertices is the sum of squares of the sums of v2 weights of their parents. No other edges can affect the moments through degree six. Thus the enumeration is exhaustive, with no global graph size assumption.

The exact replay gives the following local bounds (lower bounds on spectral integrals):
* Trace: ≥2.51 at every non-K4 vertex except the exceptional profile (m0,...,m6)=(1,0,3,4,19,40,147), where ≥2.44; at each tip profile (1,0,3,2,21,...) the bound is ≥2.67.
* Low exponent w_<: ≥0.105 at every vertex outside K4 and K3,3, except the same exceptional profile where ≥0.062; at each tip profile ≥0.142.
* High exponent w_>: ≥0.105 at every vertex outside K4 and K3,3, including the exceptional profile.

An exceptional vertex lies in a diamond K4 minus an edge: two triangles through the vertex, with the two degree-three centers adjacent and the two tips nonadjacent. The extra fourth moment m4=19 (rather than 17) means the tips share their remaining outside neighbor. Both centers have the exceptional profile, and both tips have (m3,m4)=(2,21): the other tip is reached by three length-two walks, and the remaining three length-two walks have distinct endpoints (the two centers and the outside neighbor's third neighbor). These disjoint groups of four vertices can be charged together. A center has no unused edges and a tip lies in exactly the single triangle with those centers, so neither can participate in a second such group. The trace average on a group is at least (2·2.44+2·2.67)/4=2.555; the low-exponent average is at least (2·0.062+2·0.142)/4=0.102>0.1. All other vertices meet the ordinary thresholds. K4 has trace mean 2.5 and zero deficit. K3,3 has eigenvalues 3,−3,0,0,0,0, trace 16 and total normalized deficit exactly 1.

Thus every connected non-K4 component other than K3,3 has total normalized deficit strictly greater than m/10, and every non-K4 component gives strictly positive deficit. Summing proves the trace bound as well.

## 3. Exact residue classification

A connected cubic graph has even order. The only order-six types are K3,3 and the triangular prism (their complements are 2C3 and C6). The prism has squared shifted spectrum 49,9,9,9,1,1, whereas K3,3 has 49,25,1,1,1,1. Strict convexity gives 25^s+2>3·9^s, since the sums of the three arguments coincide. Hence its deficit exceeds δ. Every component of order ≡2 mod4 other than K3,3 has either order six (the prism) or order at least ten, in which case the strict m/10 estimate makes its deficit exceed δ. If n≡2 mod4 some such component must occur; any extra non-K4 component adds strictly positive deficit. The claimed maximizer and equality characterization follow. The n≡0 case follows immediately from strict positivity of all non-K4 deficits.

For 1≤p<2, apply the quadratic Hermite envelope from the independent Q5.1 review (or differentiate the normalized chord with respect to p). On x∈[0,7] the quadratic through x=1,7 tangent at 1 lies below x^p for 1<p<2: the second divided difference of t^p is decreasing in its final node. Its coefficient of x is p−2(7^p−1−6p)/36>0 (the second divided difference is strictly below p/2, by the elementary scalar inequality used in the review). Since the sum of squared shifted eigenvalues is fixed and the sum of shifted magnitudes strictly exceeds 2.5n off K4 components, summing gives T_p>C_p. At p=1 the trace estimate directly suffices.

## 4. Replay and status

Run python3 ../sims/cubic-local-moment-agent2.py from this directory. The exact output comprises 93 trace moment profiles (192 refined skeletons, 88 refined profiles), 17 low-exponent profiles (18 skeletons, 10 refined profiles), and 11 high-exponent profiles (3 skeletons, 1 refined profile). Minimum scaled integer margins above the required local thresholds: respectively 1156, 884, 1733. The trace certificate checks the scalar logarithm comparison by big integer exponentiation. The [Lean arithmetic replay](cubic-local-moment-agent2.lean), tested with Lean 4.36.0-rc2, uses kernel reduction (by decide, no native_decide or sorry) for all thirteen Bernstein sign certificates, the 93 explicit trace profiles and separate full low/high profile enumerations. It does not formalize the analytic divided-difference argument or completeness of the graph modeling; the trace profile census is supplied by Python. The axiom report lists only propext, Classical.choice and Quot.sound, as applicable.

This is an all-order, all-real-p theorem, with a finite local certificate independent of order and exponent. It does not settle general complement degree d≥4 or every part of Q5.4. No verified solution count increment. 
