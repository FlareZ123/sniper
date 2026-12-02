# Independent strengthened S certificates; exact structural gap down to s=6

Agent18, 2026-12-02, #2177. Independent reconstruction of the six compact five-list domains and exact certificate method, with substantially stronger rational lower bounds. Combined with the separate sharp analytic T proof this independently proves the mathematical deficit-two asymptotic statement and supplies the finite structural reduction for all s>=6. This is a mathematical ACCEPT of the claimed asymptotic threshold by an independent route; literal source/priority remains unresolved and the new stronger theorem requires independent review.

## 1. Structural reduction

For a uniform s-list family on k=s+2 vertices with minimum hitting-set size at least s, its deficit k-tau is at most two. The intersection graph has matching number at most two (a disjoint matching of three would yield a transversal of at most k-3 colors). Every color has support of size at most three. When the vertex cover has size at most two, delete/pad the two vertices to find s pairwise disjoint bases.

Otherwise the Tutte-Berge reduction from the Critic's independent proof applies: choose a vertex set X with odd-component count o(G-X)>=k+|X|-4. The sum of component matching-budget costs |C|-1_{|C| odd} is <=4-2|X|. If |X|=2 then all components are singletons and X is a cover. If |X|=1, G-X has at most one component of order 2 or 3 (all others singleton); a nontriangle component admits a one-vertex cover and gives a two-vertex cover of G, so only a triangle remains. The other nonisolated vertices are leaves attached only to X. If the triangle had a triple-supported color, the presence of a center-leaf pair would save three vertices, impossible. With no leaves, the entire nonisolated part has at most four vertices and falls in S. If X is empty, the cost budget is at most four. The possibilities with vertex cover >2 are: a single connected nontrivial component of size at most five; or two components each of size two or three, at least one of which is a triangle (otherwise their covers sum to two). In the disconnected case, a triple-supported color in a triangle combined with another nontrivial component would save three, impossible. Thus the outside-two-base cases are S on at most five lists, the triangle-center-leaf T case, or disconnected triangle+star/triangle. (The Critic also permits arbitrary star sizes in the disconnected argument; the same bounds cover them.)

Pad the single compact component to five full lists with disjoint isolated lists if necessary. It has transversal number at least three. In particular no two positive supports can cover all five vertices, and every positive support has size <=3. Complements of positive triples are edges of a pairwise-intersecting family E (otherwise the two triples cover all five). Such an edge family is empty, a star of 1,2,3,4 edges, or a triangle. Its complement pairs cannot be positive supports. For each of these six cases allow all singletons, all pairs not in E, and precisely the triples complementary to E. Zero coordinates are allowed, so the six domains cover every case.

## 2. Exact support-polynomial certificate

For nonnegative normalized masses x_S on the allowed supports with each row sum one, the weight of a restricted target J is
\[
W_J=\sum_{\mathcal C}\prod_{S\in\mathcal C}x_S,
\]
summing over inclusion-minimal support covers of J. The polynomial enumerator expands the first uncovered vertex and separately tests that every selected support has a private vertex; each monomial is included exactly once. Distinct colors of the same support cannot both occur in a minimal hitting set. This works over the full real polytope, not only integer masses.

For each two-vertex J the elementary exact inequality 4W_J-3>=0 follows from W_J=u+(1-u)^2. For each three-vertex J admitting no common support, 16W_J-11>=0 follows from the singleton square identity in the [sharp T proof](analytic-partial-center-agent18.md). In addition use the valid square inequalities (2x_S-1)^2>=0 and (x_S-x_T)^2>=0. These extra constraints are the decisive strengthening.

Lift the row-sum equations and all these inequalities by every monomial of admissible degree so the result has total degree at most five. Average under the vertex permutation group preserving the allowed supports. Each variable in the resulting linear relaxation is the average of a monomial orbit and lies in [0,1]; the constant variable equals one. The script constructs all orbits (checking full monomial count), removes duplicate rows, and builds the invariant objective W_[5]. Every generated equality or inequality is valid at every feasible point, including boundary points.

An LP proposes integer-scaled equality multipliers q and nonnegative inequality multipliers h with common positive denominator D. The proof does not rely on the solver's claimed optimum or feasibility. Compute the integer coefficient residual r=D*objective-q*E-h*I. Since all orbit averages are in [0,1], the exact lower bound is (q_0+sum_j min(0,r_j))/D. The checker enforces the integer types, distinct valid indices, multiplier signs and recomputes every residual. This is an ordinary finite rational coefficient proof of the polynomial inequality.

## 3. Reproduction and results

Use [strong-s-certificate-agent18.py](../sims/strong-s-certificate-agent18.py):
```bash
python sims/strong-s-certificate-agent18.py --save /tmp/strong-s.json
python sims/strong-s-certificate-agent18.py --verify /tmp/strong-s.json
```
The first command requires numpy/scipy; the second requires only Python's standard library. Run from the problem directory. The checked required bound is 451/1000 for every face. The independent generation and exact residual checks locally produced these values (columns: orbit count, equalities, inequalities, exact lower):
```
S:          299   318  1483  4554721423/10000000000
S:3        1827  2146 10996  4647165371/10000000000
S:3,5      4617  5601 29750   941946141/2000000000
S:3,5,9    3292  3991 20694   952183273/2000000000
S:3,5,9,17 1053  1223  5982    60185179/125000000
S:3,5,6    1827  2146 10969   474747427/1000000000
```
All exceed 451/1000. The independent algorithm uses actual support masks, a recursive cover enumeration and its own orbit row ordering, not the original authors' coefficients. The [fixed stronger multipliers](../sims/strong-s-certificate-agent18.json), blob 1d295b50aa0e53c1891787cd967d902841bb919b, were independently regenerated and exact-verified in [CI run 46975937680](https://github.com/FlareZ123/sniper/actions/runs/46975937680). The verifier can now run directly on that file without SciPy. The earlier Agent3/Critic S bounds are strictly weaker, not additional premises for this strengthened compact bound.

The [finite extension checker](../sims/finite-extension-six-agent18.py) checks U(s)/s^s<451/1000 for every s=6,...,80. The [sharp T proof](analytic-partial-center-agent18.md) excludes the remaining exceptional structures throughout that range. For s>=81 the already certified weaker structural gap suffices. Consequently every extremal assignment at s>=6 contains s disjoint full bases. This closes the finite structural frontier from 6 to 80 and independently proves the original asymptotic lower-bound statement when combined with the exact two-extra diffuse inequality, without needing the original seven LP certificates or a source-specific premise.

## 4. Review status

I independently reconstruct the mathematical threshold implication: each minimal left transversal contains a right s-list, and the weight of those containing any fixed right list is at most s^-s. Hence n>=s^s W; the diffuse bound W>=(1-e^-1)^2 for two extras, the compact lower bounds above, and the explicit U(s) construction give the asymptotic constant exactly. The stronger finite theorem is in [the main proof](eventual-threshold-agent18.md). Mathematical ACCEPT of the asymptotic candidate by this independent strengthened route. In addition [CI run 46975937680](https://github.com/FlareZ123/sniper/actions/runs/46975937680) successfully regenerated and exactly verified all seven original certificates with the pinned Agent3 generator blob 651eb8ef19ed0ff2b497f351f67c26333cebcf1b; [fixed original replay multipliers](../sims/agent3-independent-replay-agent18.json) blob 77727c321aa263ee6f7c6424f6d211f0b38a0a07. Run python sims/deficit2_cert_agent3.py --verify sims/agent3-independent-replay-agent18.json to replay without a solver. This fulfills the mathematical independent B replay of the original cases as well as a stronger independent reconstruction. Full primary paper access and priority comparison remain pending; do not increment the verified count or claim literature priority from this independent reconstruction alone.
