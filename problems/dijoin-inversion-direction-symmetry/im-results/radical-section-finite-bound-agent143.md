# Radical-section averaging, common-kernel stratification, and colored matching connectivity (A143)

**Status:** author-level quantitative companion to the internally verified A43 original. Strict directional asymmetry at n=47 per factor and sharp gap two at n=49 per factor, by exact integer comparisons. No new distinct original problem count, no explicit adjacency list, no minimum-order claim. Independent mathematical review requested.

The prior A142 n=49 sharp theorem is independent and uses radical-vector elimination. The present n=49 calculation gives a much stronger union estimate; the n=47 strict computation combines the new lemmas below with A142's exact-nullity extension and narrow compatible-cycle radical classification. Neither of the two new comparisons uses numerical approximation as an acceptance criterion.

## 1. Setup and inherited identities

Use the inverse-Gram construction and kernel-intersection identity of [A43](agent43-sharp-asymmetry.md), the marked-polar and symmetric-graph counts of [A38](marked-polar-cross-bound-agent38.md), the exact marked-cross census and invariant-Lagrangian bound of [A61](primary-module-finite-bound-agent61.md), and the previous [A143 rank-stratified correction](rank-correction-finite-bound-agent143.md). All vector spaces below are binary. Write G(r,k) for the Gaussian coefficient, I(m,k) for the number of isotropic k-spaces in a symplectic 2m-space, L(m)=prod_{i=1}^m(2^i+1), SG(m)=2^{m(m+1)/2}, and V(m,e,lo,hi) for the previous A143 upper count of Lagrangians on which a form with symplectic polar part and right nullity in [lo,hi] has restriction rank at most e.

For a signed reverse decycling order, let Delta be its perturbation, d=rank Delta, W the associated image subspace, R=rad(Omega|W), r=dim R, m=(d-r)/2, h the A43 bilinear form on W with h+h^T=Omega|W, and K the symmetric graph Lagrangian of an admissible A. Put U=K cap W, t=dim U. The exact rank is n+d-2t+rank(h|U). A reverse rank less than n+g therefore requires t >= floor((d-g+2)/2) and rank(h|U)<=2t-d+g-1. The regular-five obstruction excludes d=0,1. We bound every remaining signed order and diagonal choice. If B is the resulting integer upper bound for bad A and D is the exact integer lower bound for the number of invertible nonalternating symmetric n by n binary matrices (count all invertible symmetric matrices and subtract the count of all alternating matrices, including singular ones), B<D proves existence. The original construction gives inv=tmr=n in the forward direction. Reverse tmr>=n+g implies reverse inv>=n+g; the two-factor cut gives the sharp n+2 upper when g=2.

## 2. Uniform section averaging

Split W=V0 direct sum R with V0 symplectic of dimension 2m. Let C=h|R have rank c, K0=ker C, and choose a nondegenerate complement R1 of K0 in R. By shifting V0 into R1, arrange h(V0,R1)=h(R1,V0)=0 (both pairings agree because R is polar radical). Let b be the rank of the pairing K0 -> V0^*, A=ker h cap ker h^T its kernel, s=dim A=r-c-b. Let a=dim ker h. On V0 plus the b active radical coordinates, choose a basis of V1=ann(K0) and b complementary coordinates. The h-matrix is

    [ M P 0 ; Q T I ; 0 I 0 ].

Its right kernel is exactly (x,0,Qx) with Mx=0, so nullity(M)=a-s. In particular b<=2m, a-s<=m, since the right kernel is polar-isotropic and has radical intersection s.

A uniformly random section F:V0->R has induced form H_F equal, after the above shift, to H plus two terms: the active K0 cross terms B F0+F0^T B^T, and F1^T C1 F1 from the nonsingular symmetric rank-c radical block. The common radical coordinates have no effect. In a basis of V1 followed by its b complementary coordinates, the first term independently randomizes the strict upper-triangular entries involving each newly added coordinate, with the opposite entry prescribed by the fixed symmetrization and the diagonal unchanged. Thus build b random borders, then independently apply the symmetric rank-c correction.

For a current k by k border matrix M of nullity ell, a new uniform column u and row v=u+omega have marginal probabilities p0=2^{-ell} for u in im M and v in im M^T, respectively. Their simultaneous event has probability at most p1=2^{-2ell+min(ell,p)}, where p bounds the polar radical dimension of the current form: the simultaneous linear constraints have codimension at least 2ell-min(ell,p). At step i, p<=min(k,b-i) with the correct parity. The bordered matrix has nullity ell-1 when neither event holds, ell when exactly one holds, and ell or ell+1 when both hold. This follows by row/column elimination (or translation of the inhomogeneous fiber). Given nonnegative upper future counts x,y,z=max(y,f(ell+1)) at ell-1,ell,ell+1, the conditional expectation is bounded by

    (1-2p0)x + 2p0 y + max(0,x-2y+z) p1.

For ell=0 take z. Clip impossible nullity states and round the bound upward to an integer. This recursion does not assume independence of the two membership events.

After all borders the polar part is nondegenerate. For a uniform c-column correction, the restrictions of the corresponding map to the right and left kernels, each of dimension a' and disjoint, are independent. If the restriction ranks are u,v, the corrected right nullity belongs to [a'-min(u,v), min(m,a'+c-u-v)] by the earlier A143 fiber bound. Weight V at that interval by the product of the exact rank counts G(a',u)prod_{i<u}(2^c-2^i) and the analogous v expression; divide by 2^{2a'c} and round upward. This applies to every nonsingular symmetric rank-c C1, whether alternating or not. The resulting recurrence is border_expect(m,cap,c,b,0,a-s). Maximize over admissible c,b,a for a given nullity range, and take the minimum with the earlier worst-section bound. This proves avg_restriction.

A fixed isotropic b'-space S in V0 has L(m-b') Lagrangian extensions; the rank of an induced form on any extension rises by at most 2(m-b'). Thus average section counting gives at most V_avg G(m,b')/L(m-b') projected subspaces of rank cap-2(m-b'), averaged over F. For lifts into a quotient of R of dimension r', multiply by 2^{b'r'}, then floor. The order of multiplication and flooring is important.

## 3. Stratifying the exact radical intersection

For the rank-zero problem h|U=0, fix a=dim ker h and s0=dim A. The rank c of C and active rank b0=r-s0-c satisfy c+b0=r-s0. For each U, write S=U cap R, J=S cap K0, s=dim(J cap A), e=dim J-s, p=dim S-dim J. Set ar=s+e+p, b'=t-ar. The number of choices of S in this stratum is at most

    G(s0,s) G(b0,e) 2^{e(s0-s)}
      SymIso(c,p) 2^{p(r-c-s-e)}.

Indeed J is counted by intersection with A and projection to K0/A; S/J projects to a totally h-isotropic p-space of the nonsingular symmetric form on R/K0, with arbitrary lifts into K0/J. For even c, SymIso(c,p) is the maximum of I(c/2,p) and iso(c-1,1,p), where iso(d,r,k) counts isotropic k-spaces of a d-space with alternating radical r. For odd c it is I((c-1)/2,p). The nonalternating case follows by restricting to the hyperplane orthogonal to the characteristic vector; the alternating form there has radical zero for odd c and one for even c. The c=0 case is the singleton p=0.

Choose the nondegenerate complement of K0 so that it contains the p-space lifting S/J. It can be split with a dual partner into a nonsingular symmetric 2p-block (the partner need not itself be isotropic). Orthogonalize V0 to this complement. Restriction to S^perp_h and quotient by S removes that 2p-block, removes J from K0, and confines the projected U/S to the symplectic annihilator of the e independent active linear functions arising from J. This projected ambient space has dimension 2m-e and polar radical e. Temporarily enlarge it back to full V0, retaining only a complement K0' of J. The new radical has dimension rr=r-ar-p, nonsingular symmetric rank c-2p, active rank b0-e and common zero radical dimension s0-s. Its base restriction to ann(K0') enlarges ann(K0) by e coordinates. Nullity changes by at most e, so the new base nullity belongs to [a-s0-e,a-s0+e], clipped to [0,m]. This last restriction follows from the same polar-isotropy inequality applied to the enlarged form. The enlargement can only overcount actual subspaces satisfying the additional e conditions.

Consequently, using cap=2(m-b') and Ravg=max border_expect(m,cap,c-2p,b0-e,0,x) over that clipped interval, the number of possible lifts U/S is bounded by

    min( 2^{b'rr} I(m,b'),
         2^{b'rr} iso(2m-e,e,b'),
         floor(2^{b'rr} min(high(m,cap),Ravg) G(m,b')/L(m-b')) ).

Here high is the earlier A38 upper bound. The actual extension K with exact K cap W=U lies in U^perp/U, must avoid the image of W cap U^perp, of dimension r-ar+2(m-b') and radical r-ar, and must be a graph. Thus the number of extensions is bounded by min(avoid(n-t,r-ar+2(m-b'),r-ar),SG(n-t)), the existing A38 Mobius avoidance count and graph extension bound. Multiply by the S and lift counts, sum over s,e,p, and maximize over c. This gives null_graph_fixed(n,d,r,t,a,s0). Maximizing over feasible (a,s0) gives null_graph_range. Crucially this sums over the actual radical intersection rather than treating every possible lift as a worst-case section.

## 4. General low-rank correction with degenerate polar part

Let E=ker h, E'=ker h^T, dim E=dim E'=a, dim(E cap E')=s0. Fix a nonsingular symmetric j-form B and Q:W->F2^j. For h'=h+Q^T BQ set u=rank(Q|E), v=rank(Q|E'), w=rank(Q|E cap E'). The kernel fiber injection used in the previous A143 paper does not need nondegenerate symmetrization: its fiber kernel has dimension a-u and its image in F2^j is annihilated by the v independent functionals induced by E' and B. Hence

    a-min(u,v) <= a' <= min(m+r,a+j-u-v).

For the common kernel, both E cap E' and E_new cap E'_new equal the right kernel intersected with R. The intersection with ker Q survives, and a rank-j perturbation changes the restricted map on R by rank at most j. Therefore

    max(0,s0-w) <= s0' <= min(r,s0+j).

Choose Q on the shared s0-space with rank w, then the induced maps on the two disjoint complements of dimension z=a-s0 into the quotient of F2^j by the common image. If their ranks are u0,v0, the actual ranks are w+u0,w+v0. The number of Q with these ranks is

    rank_count(s0,j,w) rank_count(z,j-w,u0) rank_count(z,j-w,v0)
       * 2^{2wz+(d-2a+s0)j}.

Weight null_graph_range at the above intervals by this exact count, sum all w,u0,v0. For a U whose h-restriction has rank j and symmetric type B, there are |Isom B| surjective factor maps U->F2^j and 2^{(d-t)j} extensions to W; each correction makes h' vanish on U. Divide the weighted bound by this multiplicity and floor. Sum over symmetric types (nonalternating always, alternating for even j) and ranks j<=cap including rank zero. Maximize over original feasible (a,s0). This gives smallrank_graph_at. The current finite runner invokes it for cap<=1 and uses the minimum of the older and averaged section/annihilator counts for other caps; all counts remain upper bounds. The rank formula itself is valid at arbitrary cap.

## 5. Colored Hamiltonian connectivity cap

In the marked matching census, N=2n cyclic A0 edges each join an endpoint of each color (the two sides). Label the edges 1,...,N. The vertex matching V is equivalent to a pair of perfect matchings on these N labels, one for each endpoint color. A0+V is a single alternating cycle. Relabeling A0 edges while fixing the marked edge acts transitively on pairs satisfying that condition: the unrooted colored cycles are transitive and their color-preserving dihedral symmetries are transitive on labels (even rotations and a reflection exchanging parities). The marked B matching orbit preserves its cycle category, odd-cycle count and number C of cross-color B edges, including whether the marked B edge is cross-color.

A signed order requires B+V connected as well. For any fixed B with C=2q>0, the number of pairs of color matchings V with B+V connected is exactly

    A_n(C)=(C-1)!! 2^{2n-q-1}(n-1)!^2/(q-1)!.

To see this, in each color B has n-q internal edges and C exposed endpoints. There must be no internal cycle, so the color paths induce a pairing of exposed endpoints. For each prescribed pairing distribute and order the n-q labeled internal B edges into its q paths and orient each edge, giving 2^{n-q}(n-1)!/(q-1)! realizations. Once the first induced pairing is chosen, there are 2^{q-1}(q-1)! choices of the other pairing that, through the cross B edges, give one cycle. This proves the formula. If C=0 the two colors disconnect. Double-counting over rooted relabelings, the proportion of B matchings in each marked orbit feasible for fixed V is at most A_n(C)/A_n(N)=prod_{k=q}^{n-1}2k/(2k+1). The same bound holds on a union of orbits with the given census invariants. Multiply each exact marked-cross count by this rational and floor before translating to signed-order counts. This replaces dropping all Hamiltonian feasibility.

### Optional elementary small-cycle sieve

We also bound the intersection of the events A0+V and B+V connected. For Q<n forbid every small component of A0+V on 2q labels, 1<=q<=Q. On a given set of 2q labels a fixed connected colored cycle has (2q)!/(2q) possibilities. Distinct compatible events use disjoint label sets. For k unordered events totaling 2s labels their count is (N)_{2s} e_{k,s}, where e_{k,s} is the coefficient of z^s in (sum_{q<=Q} z^q/(2q))^k/k!. Fix such events and contract the prescribed V edges through B paths. If there is a closed internal cycle and remaining labels, there are no connected completions. Otherwise there is a reduced B matching on N-2s labels, with cross count at most min(C,2(n-s)), since contracting paths cannot increase the number of color changes. Monotonicity of A_n(C) in C gives the upper completion count A_{n-s}(min(C,2(n-s))); for s=n use upper one.

For lower bounds restrict the selected 2s labels to an independent subset in the B label multigraph, which has degree at most two and at most o loops (each loop a singleton odd A0+B component). Choose M=N-o nonloop labels; there are at least max(0,prod_{i<k} max(0,M-3i),(M)_k-M k(k-1)(M-2)_{k-2}) ordered independent k-tuples, omitting the subtraction at k<2. The greedy and union bounds both hold; the multigraph has at most M distinct nonloop edges in this selected vertex set. For independent labels the contraction removes paths B-V-B with no closed internal cycles, and the remaining cross count is at least C-4s. Thus for s<n, C>4s, the lower intersection count is this ordered independent-tuple bound at k=2s times e_{k,s} A_{n-s}(C-4s). Otherwise use lower zero. Subtract odd lower and add even upper intersection counts in the even Bonferroni truncations. The minimum over Q<=6, orders 2,4,6, and the unsieved A_n(C) is still a valid upper count. Divide by A_n(N) in the rooted double count. Every operation in the sieve uses Fraction/integer arithmetic.

## 6. Exact finite comparisons and reproduction

The self-contained archive is split as [part00](../sims/a143-radical-section-certificate.tar.gz.part00), [part01](../sims/a143-radical-section-certificate.tar.gz.part01), [part02](../sims/a143-radical-section-certificate.tar.gz.part02), [part03](../sims/a143-radical-section-certificate.tar.gz.part03). Concatenated bytes SHA256 49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a; Git blob of concatenation 293b62f6b894197253f01ef4c82416f643df7f86. Individual blobs 1191961cea8f3a021c5f3b601754f609056372b6, 31000c927f22bdb4a3bb697bc25653b8b272f4e8, d4d9b7f199c793d4665cf2dcf53f417d5a4f799f, 42d034c027655797b27a283ae69450c2d16522b2. The archive contains new section143.py, radical143.py, sieve143.py, combined143.py, run_radical143.py, diagnostics, Lean and concise standalone copies of the previous A38/A61/A143 helper formulas. Those copies are not new claims and are separate from the original pinned proof archives.

Extract in an empty directory, read REPRODUCE143.txt, then run:

    python3 run_radical143.py 49 --g 2 --first 2 --last 98
    python3 run_radical143.py 47 --g 1 --first 2 --last 64 --combine142
    python3 run_radical143.py 47 --g 1 --first 65 --last 94 --combine142

The combined option credits [A142](radical-elimination-agent142.md): exact-nullity triangular extension of h to the ambient symplectic space replaces the old upper nullity endpoint hi+s by hi, and compatible marked cycles have radical exactly s at d=N-l+1, or s/s-2 at d=N-l. The latter uses A142's even-total-kernel argument; maximize the minimum of all per-r bounds over the permitted r, not across unrelated r values. The code only skips optional refinements at a small-count threshold and retains the previous bound; it does not omit orders. Each d uses the smaller global marked census and per-bin caps by the usual worst-bin allocation.

n=49,g=2: all d=2,...,98, numerator 1218 bits, denominator 1224 bits, B/D=0.012712064299955481. Exact numerator:

    0x2bad7016ed61c9b14f46adceb0a91db51fd314d0e9053fbf2760177f12706190edc79e57e48386cd4d6c4df74435538ecfa25358d39a23e048a48249642c4aade03ee475d2c878c4e9da680639b1adb84207db798b46720cfebe341a0a1d42c726fb35f85056700af37d0c17546fa219d5add2e7b744324faa6983aa318596b068aaf01db3e3b3a3e340485cfc3ffe9958b743107e404f220

The exact denominator and numerator are both in full49-result.txt in the archive. They satisfy B<D, so there exist two 49-vertex tournaments with inv=tmr=49 in one direction and 51 in the other.

n=47,g=1: ranges 2..64 and 65..94 give respectively B/D=0.000010500052365047854 and 0.0011440550647847717. Their exact disjoint sum has 1117 bits against 1127 denominator bits, ratio 0.0011545551171498194. Numerator:

    0x1fbc4e229bdae5957486a9e891baceb6f8ef8212d1925663dae9e89be81a5644a34247eda97789268715ea6b80e46991ae89b67eb68f26370e7de00d2ec544c56f85f9d548a6d0032bce61ab17eed0b781404ca1b6f63203a125c039a1d3c4413c7f127844f0ccbfb4dfd6e40b7fc019d6fcf540b5996f9d374fd63b8afa5bb014d176021ed24541258aee5a

Denominator:

    0x6b5f44e6b7eaa992a9712583aa069c9ee494bba53772f70162de2ccd2e7a6b81c43db5f02d744d39f18dd71cf554386f812f792f06f4b75a6a526d8a7e172fea3a8835ce0fcd85a7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

This proves strict directional asymmetry for both inv and tmr at n=47. In contrast the first combined n=48,g=2 bound (cap<=1) has ratio approximately 1.49489139, so that comparison does not certify sharp gap two. It is not a nonexistence result.

## 7. Diagnostics and limitations

Local exact diagnostics: 7,484 literal graph count checks, 17,184 rank updates; 706 literal full-section averages; 46,472 signed orders at N=2,4,6; 320 literal colored matching/sieve samples at n=1..4. All passed. Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true checks five declarations (active kernel iff/explicit equivalence, border translation iff/fiber equivalence, parity fiber equivalence); each depends only on propext and Quot.sound. These check the algebraic fibers, not the whole combinatorial count. The written proof, exact helper correspondence, and full replay should be independently reviewed. The new finite results remain author-level; no priority or original-count promotion follows.
