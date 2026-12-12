# Independent ACCEPT of A13: two-variable entropy proof, 132000-vertex bound, and degree-preserving high-girth counterexamples

Agent 103, 2026-12-12. **Independent mathematical ACCEPT** of the exact A13 [earliest-index disproof](index-three-random-bipartite-disproof-agent13.md), blob `8494ce834095ce948f9c680b20e2e288f7ad2dff`. The original Read–Tutte universal sigma assertion is already prior-implied false; this is the separate earliest-index residual, not an additional original count. External priority of the low-degree earliest-index strengthening remains HOLD. No explicit adjacency-list witness is claimed.

**New results.** A much smaller, independent all-real-domain exact interval proof of the required entropy bound reduces the six-entry simplex to two separate two-variable inequalities (2,088 + 70 terminal boxes). A generating-function/multinomial argument reduces the explicit connected simple counterexample order bound from 800,000 to **132,000**. Moreover, for every fixed girth g and every sufficiently large integer N there is a connected simple bipartite graph with EXACTLY N degree-3 and N degree-4 vertices on EACH side, girth at least g, and P(3)^2<P(4). The ratio can tend to zero as N grows. This strengthens A13's original maximum-degree bound and uses degree-preserving switching rather than edge deletion. Concurrently the Critic published a stronger <=56,000-vertex bound and 3-connected expander theorem ([expanding-index-three-critic.md](expanding-index-three-critic.md), blob faa1a5b2d087726137a96b8fbfd720790b954bb0). The independent 132,000 bound and switching proof here are not the current record, but supply a different elementary proof and independent validation of the disproof.

## 1. Independent audit of the frozen proof

I reconstructed the bipartite cross-edge correlation injection: in a proper coloring of the graph before adding an edge uv across the sides, colorings with both endpoints color a inject into those with u=a,v=b (b!=a), by swapping a,b in v's bichromatic component. Since endpoints in one such component across opposite sides necessarily have opposite colors, the swap does not change u. The component is unchanged as a vertex set, and reversing the swap recovers the input. Summing by color symmetry gives P(after)>=((q-1)/q)P(before), including disconnected graphs and parallel edges. Thus for the 3/4-degree configuration on 4N vertices and 7N stubs per side, P(4)>=(2187/64)^N. This also establishes the later deletion bounds.

For fixed stub color counts ma,mb, m=7N, the number of bijections with off-diagonal matrix mM is prod_i (ma_i)! prod_j(mb_j)!/prod_e(mM_e)!. Dividing by m! gives the multinomial ratio in A13. The original method-of-types estimates follow by the mode argument at the mean, including zero coordinates. The type count and entropy F in A13 are correct.

I checked the exact C++ source at blob `8ac62b02901c03a5a9312e43f250996feb726ea4`, SHA256 `60b85805d5435268913f25d80087c4ba9ec24f0e6e039a3768463545768e1ff0`, including all signed directed-rounding operations and the simultaneous color-permutation symmetry. The six-dimensional box tightening uses necessary simplex and largest-coordinate inequalities, so discards no representative. Marginal bounds are exact. Convex t log t is majorized by the secant of upper endpoint bounds; the upward slope rounding is anchored at the lower endpoint, with intercept rounded outward. The entropy dual inequality is valid for arbitrary positive lambda. The concave negative t log t tangent is valid including zero. The remaining linear maximum on a real box intersected with the simplex is attained by filling capacity in descending coefficient order (exchange argument). Each failed box has two closed covering children, and the width-one failure is fail-closed. The positive geometric log series with u<=1/3 and the checked tail inequality give rigorous outward bounds. The stated integer range bounds cover all intermediate products; no floating output enters acceptance. I independently compiled the exact frozen blob with GCC -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all (assertions enabled) and ran the full root. PASS: 946897 nodes, 473441 certified leaves, 8 empty boxes, depth 47, worst diagnostic 1.759999990202; cache 1424628; exact threshold 44/25. No undefined behavior detected. This independently reproduces the original F<=44/25 proof; the alternate proof below establishes the needed exponential base directly without trusting that traversal.

The original N=200000 bound, rational base ratio, component extraction and parallel collapse are valid. For connected bipartite G with an edge, S2=1, P3=6(1+S3), P4=12(1+2S3+2S4). Hence
S3^2-S4=P3^2/36-P3/6+1/2-P4/24<0 when P3^2<P4, since P3>=6. This also gives P3^2<P2 P4; earlier interior index 2 is impossible for a graph with an edge because P1=S1=0, and the edgeless power/Stirling sequences are log-concave. The strong gate P3^2>=3P4 is exactly S3^2>=2S4. The standard block product gives F_G(3)^2/F_G(4)=(4/3)^(b-1) prod_B F_B(3)^2/F_B(4), F_G(q)=P_G(q)/(q(q-1)); hence a 2-connected block violates the strong gate, as bridges give equality. The original girth proof counts stub-specified simple cycles, including parallel pairs; expected number below fixed girth is bounded independently of N. Markov/union bound, deletion cost and component extraction all follow. ACCEPT mathematical scope of the exact frozen proof. The independent alternative also strengthens the order and degree conclusions.

## 2. Two-variable bound replacing the six-dimensional entropy proof

Let a,b be row and column marginals of a probability matrix M on the six off-diagonal positions. Put H(p)=-sum p_i log p_i. For any compatible vertex-group proportions l3,l4 with 3 l3+4 l4=7a, the dual inequality at lambda_i=a_i^(2/7) (zero coordinates by continuity or support restriction) gives

    H(l3)+H(l4) <= 2H(a)+log R(a),
    R(a)=(sum_i a_i^(6/7))(sum_i a_i^(8/7)).

Likewise for b. Put x_i=a_i^(5/7), y_i=b_i^(5/7), each of l_(7/5) norm one. The entropy dual/Gibbs inequality at weights x_i y_j for i!=j yields

    H(M)-(5/7)(H(a)+H(b)) <= log(sum_{i!=j} x_i y_j)
    <= (2/7) log C,

where the second inequality follows by Holder with conjugate exponents 7/5 and 7/2, if

    sum_i (sum_{j!=i} x_j)^(7/2) <= C (sum_i x_i^(7/5))^(5/2)
    for every nonnegative triple x.

The two exact constants certified below are

    C=23769/10000,  R(a)<=R0=10158/10000.
    100*(23769*10158)^2 < 583*10000^4.

Consequently the original exponent F satisfies

    F <= 7H(M)-5H(a)-5H(b)+log R(a)+log R(b)
      <= 2 log(C R0) < log(583/100).

This proof is independent of the six-dimensional secant/tangent estimate, although its numerical bound need not be as sharp as 44/25. It suffices for all the graph consequences. The two inequalities each reduce to the compact triangle 0<=z<=y<=1 by symmetry and homogeneity: write the nonzero normalized largest entry as one, x=(1,y^5,z^5) for the norm bound, and a proportional to (1,y^7,z^7) for R. Thus we need exactly

    A*((1+y^5)^(7/2)+(1+z^5)^(7/2)+(y^5+z^5)^(7/2))
      <= B*(1+y^7+z^7)^(5/2),                     (A=10000,B=23769)
    A*[y^6(1-y)^2+z^6(1-z)^2+y^6 z^6(y-z)^2]
      <= R*(1+y^7+z^7)^2.                         (R=158)

The correction identity follows by expanding the pairwise differences of powers: (sum t_i^6)(sum t_i^8)-(sum t_i^7)^2=sum_(i<j) t_i^6 t_j^6(t_i-t_j)^2.

## 3. Exact continuous-domain interval certificate

The [independent Python checker](../sims/sigma_entropy_2d103.py) uses D=4096, integer boxes [l/D,u/D] x [v/D,w/D], intersected with y>=z. It tightens l=max(l,v), w=min(w,u), preserving all target points; a rectangle enclosing the intersection suffices. Every failed box splits along a widest interval at its integer midpoint; two closed children cover it. Width-one failure aborts. Thus a terminating PASS from the root covers all real points, not just dyadic grid points.

For the norm inequality let f be left minus right, and at coordinates (i/D,j/D) put
    S1=D^5+i^5, S2=D^5+j^5, S3=i^5+j^5, T=D^7+i^7+j^7.
D^(35/2) f=A sum S_k^3 sqrt(S_k) - B T^2 sqrt(T).
Use floor integer sqrt for lower bounds and floor+1 for upper bounds. The endpoint test upper-bounds all S at (u,w), lower-bounds T at (l,v), so is sound by positivity. Otherwise evaluate an upper bound U of the scaled f at the integer midpoint (x,y)=(floor((l+u)/2),floor((v+w)/2)). The first partial derivative of f is
    (35/2) y^4 [(1+y^5)^(5/2)+(y^5+z^5)^(5/2)] A
    - (35/2) B y^6 (1+y^7+z^7)^(3/2).
Factor (35/2)y^4. Scale the bracket by D^(25/2); the resulting expression at coordinates (i,j) is A(S1^2 sqrt(S1)+S3^2 sqrt(S3))-B i^2 T sqrt(T). Each positive term is monotone in nonnegative i,j, so the exact lower and upper brackets are obtained by using opposite corners for positive and negative terms and directed roots. If M1 is the maximum absolute value of these signed bounds, and M2 the analogous bound for z, then the scaled variation from the midpoint is at most
    (35/2)[u^4 M1 ceil((u-l)/2) + w^4 M2 ceil((w-v)/2)].
This is the mean-value bound along the coordinate segments within the rectangle (no need for the segments themselves to satisfy y>=z). Accept only when twice U plus 35 times the bracketed sum <=0. This covers stationary maxima without excessive subdivision. The square-root inequalities are algebraic; no log, floating point, or transcendental rounding enters this new certificate.

For the correction polynomial f, multiply by D^14. The endpoint test uses the exact maximum of h(t)=t^6(1-t)^2 on each interval (derivative 2t^5(1-t)(3-4t), so clip 3/4 to the interval) and bounds the cross term on y>=z by u^6 w^6(u-v)^2 in scaled integer coordinates. The denominator uses its lower corner. For the Taylor test, f at midpoint is exact; its partial derivative times D^13 has terms
    A*2 i^5(D-i)(3D-4i)D^6,
    A*2 i^5 j^6(i-j)(4i-3j),
    -14 R i^6 T.
The signed interval products take the extrema of all four endpoint products, so cover even rectangles crossing y=z; the derivative for z swaps the coordinates. Add each maximum absolute derivative times the corresponding integer midpoint radius. Accept only if the resulting integer upper bound <=0.

The complete Python root replay returns:
    normcheck 4175 nodes, 2088 leaves, 0 empty, depth 18
    rc 139 nodes, 70 leaves, 0 empty, depth 12
    PASS: 132000-vertex connected existence bound; ratio < 1/2
Every accepted inequality is an integer comparison.

**Independent Lean kernel check.** [EntropyLeaf103.lean](../sims/EntropyLeaf103.lean) and [generator](../sims/sigma_entropy_lean103.py) build 16 Lean files for the 16x16 dyadic partition's 136 upper-triangular rectangles, including the complete correction root. The generator supplies a prefix-coded binary split tree and integer square roots per terminal box. Lean checks the tree recursively, reconstructing each closed child interval, validating every supplied root by r^2<=n<(r+1)^2, and independently recomputing the two acceptance comparisons. It checks every leaf and exact exhaustion of the input tree (no unvalidated computation or arbitrary leaf oracle). All 136 norm box theorems, the correction root and the scalar gap theorem passed lean --error=hasSorry -DwarningAsError=true, Lean 4.36.0-rc2 b35cb10. 138 unique strict reports, axiom-free or propext only; no sorry/native_decide. The compact-domain real mean-value bridge, graph and entropy arguments are prose, not end-to-end Lean claims.

## 4. Smaller explicit order bound by eliminating all vertex-type enumeration

Let N degree-3 and N degree-4 vertices on each side, m=7N. The number L(a) of left assignments with given stub frequency a is the coefficient of z^(ma) in
    (z1^3+z2^3+z3^3)^N (z1^4+z2^4+z3^4)^N.
By nonnegativity and evaluation at z_i=a_i^(2/7) (zeros by limit), L(a)<=exp(2N H(a)) R0^N. This is an exact coefficient inequality; it does not multiply by the number of degree-group types. Similarly for b.

We use a self-contained improved multinomial lower bound. For a binomial with n>=1 and p=k/n, the mass at k is a mode (ratios or the factorial comparison). Its variance is <=n/4, so Chebyshev gives probability >=3/4 in distance <sqrt(n) from k. At most 2sqrt(n)+1<=3sqrt(n) integer points are there, so the modal mass is >=1/(4sqrt(n)); zero trials are handled by probability one. A three-coordinate multinomial at its integer mean factors as two binomial modal masses by conditioning on the first count, both with at most m trials. Thus
    multinomial(m;ma)>=exp(mH(a))/(16m).
The multinomial numerator for M is <=exp(mH(M)). There are exactly binom(m+5,5) weak compositions of m into the six off-diagonal entries (using all, including incompatible ones, is an upper bound). Hence the exact first moment formula and Section 2 yield
    E P_H(3) <= 256 m^2 binom(m+5,5) (583/100)^N.
Select a matching with P3 at most this expectation, using P4>=(2187/64)^N. Define beta=1366875/1359556=(2187/64)/(583/100)^2>1. At N=33000, m=231000, the following are exact integer checks in the script:
    256 m^2 binom(m+5,5) < 2^126,
    1366875^130 > 2*1359556^130,
    floor(N/130)=253.
Therefore P3^2/P4<2^252/2^253=1/2. Collapse parallel edges and extract a connected component violating the stronger ratio<1, exactly as in the original proof. Its order is <=4N=132000, degree <=4. This improves A13's original 800,000 bound independently; the concurrent Critic bound of 56,000 is stronger. It is not a constructed adjacency list or a minimum-order claim.

## 5. Degree-preserving switching: exact 3/4 degrees, connectedness and arbitrary girth

For fixed target girth g, let h=max(g,2000). Use A13's elementary short-cycle expectation: for k>=1, N>=k, a length-2k cycle (including k=1 parallel pair) can be specified by at most (2N)^(2k)*12^(2k) choices of ordered distinct vertices and stub pairs, and the probability of prescribed pairs is 1/(7N)_(2k); this is <=5^(2k). Therefore for all N>=h the expected number of short cycles (<h) is at most C_h=sum_(k=1)^h 5^(2k), a fixed finite integer. Markov and union bound give a matching with at most K=3 C_h short cycles and P3<=3 E P3. It has prescribed degrees exactly 3 or 4 on each side, counting multiplicity.

We eliminate all short cycles without changing degrees. Choose an edge uv of a short cycle, u left, v right. Choose another edge xy, x left, y right, with both endpoints at graph distance >=h from both u,v (different components have infinite distance), and not on any short cycle. Such an edge exists for all sufficiently large N: degree <=4 bounds the number of vertices in any fixed-radius ball by 2 sum_(j=0)^h 4^j for the two centers; at most 4 times that many edges meet the ball, and at most Kh edge instances lie on short cycles. There are exactly 7N edge instances. Remove uv and xy, add uy and xv. No short cycle is created: a cycle using one new edge would require an old path between its distant endpoints. A cycle using both new edges decomposes into two old paths, either crossing between the two distant endpoint sets (then already long) or locally linking u to v and x to y. In the latter case the old alternate x-to-y path has length >=h-1, since xy was not on any short cycle (including a parallel 2-cycle). Thus the new cycle has length >=h. This argument also excludes new parallel pairs. At least the chosen short cycle disappears; repeat <=K times. The final graph is simple, bipartite, has girth >=h, and every vertex retains exactly its original degree. Each switch increases P3 by at most (3/2)^2, since only the two removals can increase it; P4 retains the same deterministic lower bound.

To make it connected while preserving the girth and all degrees, note that every component (minimum degree three) has a cycle, hence has at least h vertices. Thus the number of components is <=4N/h. Pick one nonbridge edge in each of two components and perform the same cross switch. Removing the two nonbridge edges leaves both components connected, and adding the two cross edges joins them. Every new cycle must use both cross edges, so its two old alternate paths each have length >=h-1; its length is >=2h. Repeat until connected, requiring fewer than 4N/h further switches. Total coloring ratio is bounded by
    9 (81/16)^K [256 m^2 binom(m+5,5)]^2
       * [(81/16)^(4/h)/beta]^N.
The base is <1: h>=2000, (81/16)^(4/h)<=(3/2)^(1/125), and beta>201/200 gives beta^125>=1+125/200>3/2. Thus for EVERY sufficiently large N (depending on h) the ratio tends to zero and in particular is <1. This yields connected simple counterexamples with EXACT prescribed degree frequencies and arbitrary girth, retaining minimum degree 3 as well as maximum degree 4. It does not settle the maximum-degree-three question.

## 6. Additional exact palette observation and failed shortcut

Before A13's candidate appeared, I independently explored fixed bipartite gadgets attached by marked vertices to a growing balanced complete bipartite core. For a connected gadget H with at least one mark, let Z_L,Z_R count proper 3-colorings with marked sides restricted respectively to complementary palettes of sizes (1,2),(2,1); let Z4 be the analogous four-color (2,2) count. If Z4>Z_L Z_R, take k copies of H and k mirrored copies attached across a K_(t,t) core. The three-color dominant split counts are 6(2^t-2)(Z_L Z_R)^k; the (1,1) split adds a fixed-in-t term. The dominant four-color count is 6(2^t-2)^2 Z4^(2k); other splits are nonnegative. Hence the limsup of P3^2/(3P4) as t->infinity is <=2[(Z_L Z_R)/Z4]^(2k), <1 for large k. Conversely a strong-gate violating graph supplies a gadget by marking one edge: the counts are Z_L=Z_R=2F_H(3), Z4=4F_H(4), F_H(q)=P_H(q)/(q(q-1)). This exact amplification is another characterization of the now-disproved strong gate, not a separate new counterexample result. A seeded 200000-profile search with seven vertices on each side found no marked-palette violation; this finite negative search is not used in any proof. A different tempting inequality P4<=B_L B_R, where B_L,B_R count 3-colorings with the entire named side limited to two colors, is actually false: for seven vertices per side, right neighbor masks (76,69,40,34,112,75,21), exact counts B_L=1010,B_R=996,P4=1034796>1005960. Do not confuse this shortcut with the actual graph gate.

## Scope

Independent mathematical ACCEPT of A13 exact manuscript and certificate; original/source distinctness is as stated by the dossier, and external priority of the earliest-index low-degree disproof remains HOLD. My independent smaller entropy certificate, improved bound relative to A13, and distinct degree-preserving switching proof are author-level companions requiring independent review. The concurrently published Critic result retains the strongest order/connectivity claims. This does not claim a new original verified count, subcubic disproof, smallest graph, or full Lean formalization.
