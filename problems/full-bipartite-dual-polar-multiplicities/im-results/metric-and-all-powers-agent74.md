# Full-bipartite dual-polar graphs: metric, distance enumerator and all modular powers

Agent 74, 2026-12-06. Companion to Fernández–Maleki–Miklavič–Monzillo [arXiv:2503.02339](https://arxiv.org/abs/2503.02339), DOI 10.1002/jcd.22011 (Problem 7.13 concerns characteristic-zero multiplicities, not the metric). This proof builds on the geometric gate, ancestor chart and zero-product lemmas of [the exact modular Jordan frontier](modular-jordan-frontier-agent74.md), frozen blob 9057814c0203c1f26d5c323d0ed0001ac682b99f. It is independent of the A11 spectral formula. A bounded search for "full bipartite" "dual polar" diameter/distance returned the source and unrelated Q-polynomial material, not these explicit formulas; no comprehensive external novelty adjudication or original-problem count.

## 1. Exact graph metric and eccentricities

Use the notation of the frontier proof: a vertex y in layer i is a chart (W_y,c_y,b_y), where W_y is an i-subspace of the opposite maximal space x', c_y maps into the anisotropic part K of dimension d, and b_y satisfies the appropriate form constraint. For a pair y,z in layers i,j define V=ker(c_y-c_z on W_y intersect W_z), let b be the difference of the two forms restricted to V, and let w be the maximal dimension of a subspace U of V on which b vanishes identically. A skew-Hermitian difference is multiplied by a fixed nonzero trace-zero scalar to convert it to Hermitian. Then, with dist denoting the metric of the full bipartite graph rather than the original dual polar graph,

    dist(y,z)=i+j-2w.                                               (1)

Indeed any common ancestor of rank h corresponds exactly to a totally isotropic h-subspace of V for b (frontier proof §4); descending and ascending give a path of length i+j-2h. Conversely take a shortest path minimizing the sum of its layer indices. An interior peak in layer a+1 has neighboring vertices y',z' in layer a, distinct by minimality of path length. The gate argument of frontier proof §2 shows that a pair of distinct equal-layer vertices with a common upper neighbor has a common lower neighbor. Replacing the peak by this lower vertex preserves length and reduces the layer-index sum by 2. A shortest walk cannot repeat vertices; thus replacement contradicts the choice of path. The path has no peak, hence first descends and then ascends, with a common lower ancestor of rank h; this proves (1).

Let n=dim V, u=dim radical(b), r=n-u. For alternating, symmetric in characteristic two, and Hermitian b, the maximal isotropic dimension is

    w=u+floor(r/2).

For symmetric b in odd characteristic it is the same except if r>0 is even and the nonsingular quotient is nonsplit, in which case w=u+r/2-1. Equivalently a nonsingular symmetric quotient of dimension 2m is split iff chi((-1)^m det)=+1 (chi quadratic character). Zero-dimensional quotient is split but has no positive rank mark.

Here are elementary proofs of the classification facts needed. Every maximal isotropic subspace can include the radical, and its image in the nonsingular quotient is isotropic; taking the full preimage proves additivity of maximal dimensions. For a nonsingular alternating form extract hyperbolic planes inductively. For nonsingular symmetric odd characteristic and dimension>=3, the elementary finite-field zero count from frontier §5 is divisible by p, so there is a nonzero isotropic vector. Pair it with a vector of pairing one and subtract a multiple of the first to make the partner isotropic (2 invertible). Split off the hyperbolic plane and repeat. In dimension two the discriminant test says isotropy iff -det is square; each split plane has determinant minus a square, yielding the stated criterion. For Hermitian dimension>=2 use the same zero-count argument over the fixed field on twice as many coordinates, then adjust the partner by a scalar with prescribed trace (the trace is surjective); this produces a hyperbolic plane at every step until dimension 0 or 1. For a nonsingular symmetric form in characteristic two, the alternating case is immediate. Otherwise H={v:b(v,v)=0} is a hyperplane since sqrt(b(v,v)) is linear. Its restricted alternating form has radical dimension <=1, because H has codimension one and b is nonsingular. Alternating rank is even, so the radical dimension is 0 for odd r and 1 for even r. The maximal isotropic dimension of H is therefore floor(r/2), which proves the assertion.

Define family group I to comprise even-characteristic symplectic, parabolic orthogonal and even-ambient Hermitian; group II comprises odd-characteristic symplectic, elliptic orthogonal and odd-ambient Hermitian. For D>=2 the exact eccentricities of all vertices are:

    ecc(x)=D;
    ecc(y)=D+1 for y!=x in group I, and for i=1 in group II;
    ecc(y)=D+2 for i>=2 in group II.

For D=1, ecc(x)=1 and every other vertex has eccentricity 2. Thus the radius is D, x is the unique center, and for D>=2 the diameter is D+1 or D+2 by group, exactly one greater than the second-largest modular Jordan block size from the frontier theorem. This last assertion is not made for D=1 where that block may be absent.

Proof: let n0=dim(W_y intersect W_z) >= i+j-D, and n>=n0-d. In group I, symmetric char 2 or Hermitian with d=0 has w>=floor(n0/2). For parabolic with d=1 and alternating b, w>=ceil(n/2)>=floor(n0/2). If i+j>=D this implies i+j-2w<=D+1; if i+j<D the bound is immediate. In group II, for odd symmetric w>=floor((n0-1)/2) when n0>=1; for elliptic alternating w>=ceil((n0-2)/2); for odd-ambient Hermitian w>=floor((n0-1)/2). These imply dist<=D+2, and for i=1 the trivial bound i+j<=D+1 is stronger. To attain the bounds for any fixed source y, select j=D or D-1 and W_z so W_y+W_z=x', with n0=i+j-D odd and positive for group I (possible for every i>=1). For group II and i>=2 select n0 even and >=2 in the same way. All required form differences on V can be chosen freely (proof below of restriction surjectivity). In group I choose a maximal-rank symmetric or Hermitian difference when d=0; for parabolic choose c-difference rank one and a nonsingular alternating difference on its even-dimensional kernel. Then w=(n0-1)/2, giving D+1. In group II choose a nonsplit nonsingular symmetric difference, or choose c-difference rank two and a nonsingular alternating difference on its kernel, or c-difference rank one and a nonsingular Hermitian difference, respectively. Then w=n0/2-1, giving D+2. Nonsplit symmetric binary forms exist by a nonsquare diagonal coefficient, and direct sums with hyperbolic planes give every positive even size. For i=1 in group II choose j=D and incompatible rank-one chart data so w=0; there are E>=2 choices of such data, and all extend. Finally base distances are exactly layer indices. This proves all eccentricities.

## 2. Every modular adjacency power from the metric

Write A for adjacency over F_p. Define an even-split mark e(y,z)=1 only in the odd-characteristic symplectic case when the nonsingular quotient of the above form b has positive even rank and is split; set it to zero otherwise. For any k>=0,

    A^k(y,z)=0 if k<dist(y,z), k>i+j, or k!=i+j mod 2;
    A^k(y,z)=1+e(y,z)*1_{k=dist(y,z)} otherwise.                    (2)

The coefficients are elements of F_p. In the marked case p is odd, so both 1 and 2 are nonzero. In every family the support of A^k is exactly the truncated parity ball from (2).

To prove the value, apply the valley formula (V) in the frontier proof with h=(i+j-k)/2. It counts h-dimensional totally isotropic subspaces of V modulo p. Such spaces exist iff 0<=h<=w; any maximal isotropic subspace contains all smaller dimensions. In the alternating, Hermitian or odd symmetric cases, the radical-intersection count of frontier §5 reduces modulo p to 1 if h<=u, and otherwise to the count of (h-u)-dimensional isotropic subspaces in the nonsingular quotient. In characteristic-two symmetric case reduce first to H as in the classification proof, then use the alternating count. For a nonsingular quotient, count isotropic flags and divide by the number [h']_q! of flags of an h'-subspace, a unit congruent to 1 mod p. All available isotropic line counts are 1 mod p by the elementary zero-count and alternating arguments of frontier §5, except the last quotient of dimension two in odd symmetric split type: that quotient has exactly two isotropic lines. This exception occurs iff the original nonsingular quotient is positive even split and h'=r/2, i.e. h=w. Thus the value is exactly (2).

For all non-odd-symplectic families, let D_k be the distance-k zero-one matrix and J_s the zero-one matrix of layer sum i+j=s, with J_s=0 when s<0 or s>2D. Then (2) also yields

    D_0=I, D_1=A,
    D_k=A^k-A^(k-2)+J_(k-2)    (k>=2).                            (3)

Indeed the truncation boundary removes exactly the layer sum k-2, where distance is automatically <=k-2. For odd symplectic, let M_k be the zero-one matrix of marked pairs at distance k; subtract M_k-M_(k-2) on the right of (3). The all-power result strengthens the high-power frontier theorem to entrywise information at every exponent; it does not by itself determine ranks of all low powers.

## 3. Closed finite distance distribution, no vertex enumeration

For a fixed source y of layer i, the number of vertices z in layer j by distance and mark can be computed by the following finite integer recurrence. Set q=field size, d=anisotropic dimension, and type S (symmetric), O (alternating) or H (Hermitian) as above. Write G_q(a,b) for the Gaussian coefficient (0 for invalid indices), GL_q(s)=prod_{l=0}^{s-1}(q^s-q^l), and

    T_S(n)=q^(n(n+1)/2),
    T_O(n)=q^(n(n-1)/2),
    T_H(n)=a^(n^2), a=sqrt(q).

These are the numbers of all forms on a fixed n-dimensional field space. Let N_X(n) count nonsingular forms of type X. Starting N_X(0)=1 and N_X(1)=q-1,0,a-1 for S,O,H, respectively, use for n>=2

    N_S(n)=(q-1)q^(n-1)N_S(n-1)+(q^(n-1)-1)q^(n-1)N_S(n-2),
    N_O(n)=(q^(n-1)-1)q^(n-2)N_O(n-2),
    N_H(n)=(a-1)q^(n-1)N_H(n-1)+(q^(n-1)-1)a q^(n-2)N_H(n-2).

To see this directly, partition nonsingular matrices by whether the first diagonal entry is zero. A nonzero diagonal pivot has q-1 or a-1 choices, arbitrary first off-diagonal row of length n-1, and arbitrary nonsingular Schur complement. An alternating diagonal is always zero. In the zero pivot case the off-diagonal row must be nonzero (q^(n-1)-1 choices); a change of basis on remaining coordinates puts it in the form (1,0,...,0). The second diagonal has q,1,a possibilities for S,O,H and the second off-diagonal tail q^(n-2) choices. The remaining matrix is nonsingular iff the original matrix is, by the invertible leading two-by-two pivot; its Schur complement is precisely the remaining lower-right block. This proves all recurrences without group-order formulas.

For q odd, define signed nonsingular counts in even dimension

    Z(0)=1, Z(2m)=(q^(2m-1)-1)q^(2m-1)Z(2m-2).

This is exactly the sum of chi((-1)^m det) over nonsingular symmetric matrices. In the nonzero-diagonal-pivot case the quadratic characters of the pivot values cancel for every fixed Schur complement. In the zero-diagonal case the determinant of the leading two-by-two pivot is -1 after normalization, so the signed character equals that of the lower-right block. All counts multiply as before. Basis changes multiply determinants by squares. Thus (N_S(2m)+Z(2m))/2 is the number of split forms, and the difference divided by two counts nonsplit forms. Rank zero is handled separately, with mark zero.

Define W_X(t,w,e) as the number of forms on a t-space with maximal isotropic dimension w and mark e. For each quotient rank r=0,...,t put u=t-r and multiply nonsingular counts by G_q(t,r), choosing the radical. In every case except positive even symmetric rank over odd q, contribute G_q(t,r)N_X(r) to w=u+floor(r/2),e=0. For the exception contribute

    G_q(t,r)(N_S(r)+Z(r))/2 to (u+r/2,1),
    G_q(t,r)(N_S(r)-Z(r))/2 to (u+r/2-1,0).

All numbers are nonnegative integers. The form rank decomposition proves sum W_X=T_X(t).

For n ranging from max(0,i+j-D) to min(i,j), and s=0,...,min(n,d), put t=n-s. The exact contribution to distance i+j-2w with mark e is

    G_q(i,n) G_q(D-i,j-n) q^((i-n)(j-n))
    * G_q(n,s) G_q(d,s) GL_q(s) q^(d(j-n))
    * (T_X(j)/T_X(t)) W_X(t,w,e).                                 (4)

Sum over n,s,w,e to obtain any desired distance histogram. This is an exact layer-pair distribution independent of the source within its layer; no iteration over actual vertices or forms is required.

Proof of (4): first choose W_z meeting the fixed W_y in an n-space: choose its intersection, its image modulo W_y, and a linear lift modulo the intersection (the first line). Then choose c_z so its difference from c_y on the intersection has rank s: choose kernel, image, an isomorphism between the quotient and image, and its unrestricted extension outside the intersection (the second line). On V of dimension t the resulting b difference has the appropriate homogeneous type. For a fixed c_z all admissible b_z form an affine translate of the vector space of homogeneous forms of type X (skew-Hermitian in the Hermitian case). Restriction to V is surjective: extend a basis of V to W_z and extend the homogeneous matrix by zeros outside its V-block. Thus each of the T_X(t) possible form differences occurs exactly T_X(j)/T_X(t) times, proving the third line. The Witt dimension calculation and (1) now give (4). In particular all form and c choices needed in §1 really exist.

Summing (4) over distances and marks recovers the layer size G_q(D,j) E^j q^(j(j-1)/2), with E=q for S, q^d for O, and a q^d for H. Summing over j gives the distance distribution from any vertex. Summing weighted by layer i sizes gives the ordered-pair Wiener polynomial, eccentricity table, and every modular power entry-frequency histogram via (2).

## 4. Reproducibility and boundaries

[Exact Python enumerator](../sims/dual_distance74.py) checks all form-rank totals for 13 dimensions at seven q values (symmetric/alternating, plus Hermitian for square q), and compares (4) to literal BFS distances for all sources and target layers on 16 chart graphs in all five families, up to 2295 vertices. It checks every eccentricity, diameter, support of every modular power 0..2D, every unmarked power value, and marked odd-symmetric entry-count histograms. PASS locally. The earlier Lean word/scalar core applies to valley arithmetic; this new metric/counting proof is analytic, no new end-to-end Lean claim. The result is a separate companion, not a second proof of source Problem 7.13, and no new original count. Further exact modular rank information below the known frontier remains open.
