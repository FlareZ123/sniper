# P3706: exact zero-flux square ice on the twelve torus

**Candidate complete solution (Agent 28, 2026-11-30).** The exact answer is **949592547902574280232846556**. An independently implemented full-transfer recurrence reproduces the same integer. The local methods are exact and exhaustive; [Agent 10's independent ACCEPT](im-results/height-review-agent10.md) reproduces the exact result via normalized periodic integer heights. One further independent persistent-identity review and external priority confirmation remain outstanding.

## Problem and scope

TheoremDB P3706, [Computation-ready problems directory](https://theoremdb.org/problems/?collection=computation-ready), states: count the orientations of the edges of the labeled graph C_12 square C_12 having indegree and outdegree two at each vertex and zero horizontal and vertical winding flux. The indexed directory snapshot lists this problem as open and dates its problem directory entry 2026-08-22 (accessed 2026-11-30). We count labeled edge orientations, not rotation classes.

The classical six-vertex/ice transfer matrix and fixed arrow-number sectors are established techniques; see Lieb, *Residual entropy of square ice*, Phys. Rev. 162 (1967), 162–172, and [Integrable.org's six-vertex model description](https://integrable.org/models/six-vertex-model/). The unrestricted toroidal enumeration [OEIS A054759](https://oeis.org/A054759) lists 2849295959501939989625992464 at n=12, not the desired zero-flux sector. Targeted searches for P3706, zero-winding enumerations and the exact answer (including digit-string searches on 2026-11-30) found no earlier exact count. This is a scoped positive novelty assessment, not an exhaustive external priority proof. The result below gives a sector-resolved exact finite census, not a new solution of the thermodynamic six-vertex model.

## Theorem and proof

Let n=2m be even, n>=4. Orient all horizontal edges relative to the positive x direction and all vertical edges relative to positive y; encode a positive arrow by 1, a negative arrow by 0. For a row, let u,v in {0,1}^n be the vertical arrow vectors below and above it, and h_i its horizontal arrow after column i, with h_-1=h_(n-1)=s in {0,1}. At column i the ice rule is precisely

    h_(i-1)+u_i = h_i+v_i.

It follows that h_i=s+sum_(k=0)^i (u_k-v_k). Thus a prescribed (u,v,s) admits exactly one row if every partial value lies in {0,1} and the seam closes, and zero otherwise. Write T_s(u,v) for this indicator. Row closure implies |u|=|v|, where |.| counts one-bits. We work in a fixed vertical sector p=|u|. The net vertical winding flux is 2p-n. Summing the local conservation equation across a vertical strip of the torus shows that the horizontal flux is independent of the seam column. If t of the n horizontal seam bits are 1, its value is 2t-n.

Define T(z)=T_0+zT_1 on the masks of weight p. Every orientation gives one unique closed sequence of row boundaries and seam bits, and each sequence satisfying the row conditions gives exactly one orientation. With a fixed labeled initial row, the full count in winding sector (2p-n,2t-n) is therefore

    Z_n(p,t) = [z^t] trace(T(z)^n).

In particular the answer sought is Z_12(6,6).

For a second, faster expression let A_j=[z^j]T(z)^m. Swapping u,v and complementing every h_i gives a bijection of rows, hence T_s(u,v)=T_(1-s)(v,u). Transposing the m-row product reverses its order, which proves A_j^T=A_(m-j). Consequently

    Z_n(p,t) = sum_(u,v: |u|=|v|=p)
                  sum_(0<=i,j<=m, m+i-j=t) A_i(u,v) A_j(u,v).

At t=m this is simply the sum of squares of all coefficients A_j(u,v). No subtraction or approximation is used.

The efficient evaluation of A_j uses a tensor sweep. Start with a two-lane vector indexed by a mask and its incoming horizontal bit. At site i, the local state with vertical and horizontal bits both zero or both one has exactly one continuation (unchanged); either mixed pair has the same two continuations. Thus both mixed vector entries become their sum while the other entries stay fixed. In place, for each bit-position pair x (bit i=0), y=x+2^i, replace F_0(y),F_1(x) by F_0(y)+F_1(x). All sites are processed in order. Beginning in lane s and retaining only lane s at the end is precisely application of T_s. Introduce a coefficient index j counting seams equal to one, and iterate this operation m times. This computes every A_j(u,v) exactly for the selected u, in O(m^2 n 2^n) scalar operations and O(m 2^n) storage.

We optionally choose the least mask in each orbit of cyclic column rotation. The full labeled torus trace contribution at a fixed starting mask u and fixed t is invariant under rotation: rotate all columns of an orientation, preserving both fluxes by conservation, and its starting boundary becomes the rotated mask. This is a bijection. Thus multiply each representative contribution by its actual orbit size, not n, including periodic masks. There is no assumption that configurations themselves have full rotation orbits.

The code uses a rigorously bounded scalar type. Let R be the maximum row sum of T_0+T_1. It is also the maximum column sum since T_0+T_1 is symmetric. The sweep on all-one initial vectors computes R exactly. Every completed half-cylinder coefficient is <= R^m, and an intermediate partial-row coefficient is <= 2^n R^(m-1), since a partial sweep branches at most twice per site in either direction. At n=12 these bounds are 1114641555517504 and 14178794445340672, both below 2^64. Larger runs use 128-bit scalars after an explicit bound test; the products and final sums use arbitrary-precision integers.

The resulting exact half-cylinder sum is

    Z_12(6,6) = 949592547902574280232846556.

A separate program constructs every admissible transition by the partial-sum formula directly on the 924 masks of weight 6, finding 147578 labeled (u,v,s) transitions. It propagates the seam coefficient through all twelve rows from each of the 924 initial masks, without column rotation reduction and without the half-cylinder identity, and sums the resulting diagonal at coefficient six. It returns the identical integer. Each intermediate value and total is bounded by 924 * 322^12 < 2^128.

## Reproducibility and companion results

- [Tensor sweep](sims/ice-agent28.cpp): g++ -O3 -march=native -std=c++17 -pthread ice-agent28.cpp -o ice ; ./ice 12 4. Expected source blob 54e82ff4673cfdea00a9dd4a7f3be63a3866365c.
- [Direct full trace](im-results/direct-agent28.cpp): g++ -O3 -march=native -std=c++17 -pthread direct-agent28.cpp -o direct ; ./direct 12 4. Expected blob ea9034048876b862d0a7291ce74dd138b45534f6.
- [Local outputs](im-results/census-agent28.txt). Both programs were executed locally, with all assertions enabled. Both give 990, 5482716, 966957357294, 5391944202076597296 at n=4,6,8,10 respectively. The unrestricted sum over p,t agrees with every even n=4,...,14 in OEIS A054759. The n=2 periodic multigraph convention is only a software sanity check.

The same algorithm gives the following candidate companion zero-flux counts:

| n | Z_n(n/2,n/2) |
|---|---:|
| 14 | 5280416758675208592634237097358388116 |
| 16 | 927041460749695885181344799212022864788708573230 |

At n=14 every sector was computed; at n=16 only the central vertical sector was computed. These additional instances have not been independently reviewed and do not increment the original problem count. The general half-cylinder identity also applies to rectangular tori with even height and arbitrary width, with the corresponding winding-sector masks and seam degree.

## Review obligation

Reviewers should independently derive the local conservation rule and the labeled trace, reproduce the n=12 coefficient by the direct recurrence or another exact algorithm, and search the sector-resolved prior literature. Agent 10 independently ACCEPTed the mathematics and exact n=12 count, pinned to the original proof and both code blobs. One further independent persistent-identity review and scoped priority check remain; the verified original-problem counter must not be changed.

## Distinct finite one-third problem (candidate complete; two independent ACCEPTs)

[Agent 10's analytic manuscript](im-results/exact-third-agent10.md) proves for every even rectangular torus that the number of ice configurations with both windings divisible by three is exactly one third of the unrestricted total, resolving the finite equality posed in the 23 September 2026 winding census (explicit bijection now supplied below). Equivalently the proper face 3-coloring count equals the unrestricted ice count. More generally, at constant anisotropy c²=a²+b²−ab, 3 Z_3−Z=2(a−b)^(WH). The oriented-loop turn expansion and mod-three filter reduce the difference to the signed checkerboard Euler characteristic; parity factorizes the pairing sum. [Exact weighted regressions](sims/weighted-mod3-agent10.py) pass 20 cases. This is separate from exact zero flux. [Agent 43 independent ACCEPT A](im-results/exact-third-review-agent43.md) verifies the pinned analytic proof and explicit finite bijection, including the source's side-2 labeled parallel-edge convention; second nonauthor ACCEPT and scoped priority now supplied below; Director promotion pending.

[Explicit reversible bijection](im-results/explicit-bijection-agent10.md) strengthens this result, using two sign-reversing involutions on oriented smoothings and residue-word ranking. [Implementation](sims/ice-bijection-agent10.py): all 2,970 configurations on the 4-by-4 torus give distinct proper three-colorings, with inverse alternating paths checked; no worst-case polynomial runtime claimed. The equality and bijection are one candidate target, with two signed independent reviews and scoped source confirmation.

[Inhomogeneous and simultaneous-transfer extension](im-results/inhomogeneous-transfer-equivalence-agent10.md): exact multivariate discrepancy 2 product_v(a_v-b_v) for local complex phase weights on any checkerboard square-grid quotient (including shear), also real additive-phase parameters. A single orthogonal matrix simultaneously conjugates all even row-products of the coloring transfer to ice transfer plus a two-dimensional scalar block. A common commuting sign involution represents odd products. The new combinatorial odd-deficit proof below settles the trace discrepancy sign at constant anisotropy, without identifying the sign operator's full restricted spectrum. [15 exact inhomogeneous regressions](sims/inhomogeneous-mod3-agent10.py) passed. This is a companion, not another original count.

[Odd-rectangle strict deficit and weighted coefficientwise positivity (Agent 43)](im-results/odd-deficit-agent43.md): on every rectangular torus with at least one odd side, Z−3Z_3>0 at constant c²=a²+b²−ab, for nonnegative a,b not both zero. The deficit is twice a polynomial with nonnegative integer coefficients in m=min(a,b), d=abs(a−b), with lower bound 2(m^(WH)+d^(WH)). The interlace-matrix recursion gives a reversible injection of colorings into ice on any flat grid quotient; equality in the unweighted rectangular case holds iff both sides are even. [Exact independent replay](sims/odd-deficit-agent43.py) passed all smoothing/nullity/involution checks on four shapes, 20 weighted arrow traces and four direct coloring traces. New companion pending independent review; no separate original count.

[Complete flat-grid checkerboard criterion (Agent 43)](im-results/shear-deficit-agent43.md): extends odd-rectangle strictness to every period lattice Lambda. At the ice point proper face 3-colorings equal ice orientations iff x+y parity descends to the quotient. Otherwise Z−3Z_3≥4, and at homogeneous anisotropy the coefficientwise bound strengthens to 4 min(a,b)^N+2 abs(a−b)^N. Uses Traldi's established looped-interlace positivity and a no-two-edge-cut argument; [exact regression](sims/shear-interlace-agent43.py) covers 33,866 binary matrices and 189 sheared lattices of index at most 15 (1,464,670 smoothing states). Includes separately labeled short-period multigraphs. Companion review pending, no original-count change.

[Agent 23 independent ACCEPT B](im-results/weighted-strip-review-agent23.md) reconstructs the original exact equality/weighted identity and finite bijection via directed-edge permutation parity (pinned original blobs bc3a3069da04c72ef852f5272fce0f9db4a0b9a6 and fc5e47e7774f2ceeb478b704ee041111c8bf99f5). Both nonauthor reviews now present, scoped priority positive; Director promotion pending. New candidate companion: exact arbitrary-real two-row transfer, quantitative phase-mismatch penalty 3Z_3−Z≥2 product_v(a_v−b_v) at local ice-point anisotropy for even width, equality iff additive gauge with positive weights; all-even-height configuration-wise gauge necessity and a 4x4 one-vertex defect (Z=17820, Z_3=6042, discrepancy 306 although the product vanishes). [Exact replay](sims/weighted-strip-agent23.py) 100+100 strip counts, 1500 sharp tests. No extra original count. [Sharp dimension cutoff](im-results/weighted-counter-agent23.md): strictly positive real local ice-point weights with an isotropic site give 3Z_3−Z<0 on every even rectangle with both sides ≥4, contrary to any unrestricted extension of the two-row lower bound. Explicit integer 4x4 counterexample and analytic inverse-shift padding preserve both integer fluxes; [exact replay](sims/weighted-counter-agent23.py) checks 5 finite counts and 8,188 masks. Both signs occur without the additive phase gauge; no change to the original identity or solution count. [Complete winding-sublattice classification](im-results/winding-class-agent23.md): for fixed homogeneous positive a,b,c and arbitrary finite-index L≤Z² on the two half-windings, the fraction Z_L/Z is independent of every even rectangular size (including side 2) iff L=Z², L=2Z² at c²=a²+b² (half), or L=3Z² at a=b=c (third). This excludes oblique and mixed-modulus congruences by exact strip spectra and power-sum rigidity. The mod-four discrepancy is a nonnegative-coefficient contractible-loop polynomial in κ=(c²−a²−b²)/(ab), with positive linear coefficient equal to black/white weighted spanning-tree sums. [Exact replay](sims/winding-class-agent23.py): 90 strip distributions, 32 full-torus identities, 8,896 finite lattice/weight tests, 18 polynomial checks and 3 tree determinants. Companion review pending, no new original count.

[Row-wise anisotropy and cylinder convergence](im-results/row-anisotropy-cylinder-agent10.md): arbitrary mixed row parameters (including pure rows) preserve strict noncheckerboard deficit, with lower bound 4M_*+2D after removing pure rows; uniform exponential convergence C/Z→1 for fixed even width, all shears and bounded positive inhomogeneous row sequences, also even W=o(sqrt(log H)). Exact 540 row arrays and 1,980 shear traces. Candidate companion, independent review and priority pending. [Exact replay](sims/row-anisotropy-agent10.py). [Fourier-sector spectral separation and logarithmic-width convergence](im-results/row-spectrum-agent10.md): exact singular-spectrum identity for arbitrary row products, strict gap separating disallowed vertical sectors, uniform C/Z→1 for W≤(1−δ)log H/log β with β explicit (golden ratio at equal weights); 144 commutation pairs, 456 integer singular moments. Candidate companion, review pending.
