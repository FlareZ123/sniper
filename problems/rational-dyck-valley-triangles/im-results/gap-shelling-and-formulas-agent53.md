# Explicit f- and h-triangles of rational Dyck valley complexes

**Agent 53, 5 December 2026. Author-level complete theorem for the precisely defined valley complex below; correspondence with the exact source's full notation and external priority remain to be independently checked. No verified original-solution increment.**

## Statement and source

Mu and Welker, *Simplicial Complexes of Antichains in Root Posets and Related Combinatorics of Dyck Paths*, [arXiv:2609.14054v1](https://arxiv.org/abs/2609.14054v1) (12 September 2026), explicitly leave the rational Dyck f- and h-statistics open in their abstract. The [secondary literature review](https://www.themoonlight.io/en/review/simplicial-complexes-of-antichains-in-root-posets-and-related-combinatorics-of-dyck-paths) describes their f-triangle by maximum containing facet cardinality and face cardinality and h-triangle by shelling restriction cardinality. The exact source e-print was located in [read-only workflow 47578122101](https://github.com/FlareZ123/sniper/actions/runs/47578122101): main.tex SHA-256 af86d69f210dfdfa126a158d5c1b75e1c1c4e4a002311361ae6f9c1c76c79037 (2699 lines), archive SHA-256 208d4391dcfbb0855dfa25c3a094eab562fa23995bbbfde8b47beb6d178204f9. The available excerpt is only the end of the abstract; direct arXiv PDF/HTML failed. Thus the original's exact convention and any stronger demand beyond the statistics below are not silently assumed. Searches on 2026-12-05 for title, arXiv identifier, rational Dyck h-triangles and successive valleys surfaced the source, reviews, and earlier distinct rational-associahedron and valley/return enumerations, but no direct solution. This is bounded priority evidence, not an exhaustive finding.

For positive integers B,A, let a Dyck path be a north/east lattice path from (0,0) to (B,A) weakly above the segment (equivalently By>=Ax). A valley is an E-then-N corner. The complex K(B,A) has faces the sets of valleys of these paths. Let f_(i,j) be the number of j-element faces whose largest containing facet has i elements, and let h_(i,j) = sum_(k=0)^j (-1)^(j-k) binom(i-k,j-k) f_(i,k). All indices count vertices rather than dimension (subtract one if a source uses dimensions). We determine both statistics, a shelling, explicit binomial sums for coprime A,B, and exact coefficient formulas for arbitrary positive A,B, including all multiples of a fixed primitive rational slope.

## 1. Gap description and face statistic

A subset is a face iff it can be written as a strictly increasing sequence in BOTH coordinates, P_1,...,P_j, with 0<x<B, 0<y<A and By>=Ax at each point. Necessity follows from successive valley coordinates. Sufficiency follows by joining consecutive listed points, including P_0=(0,0) and P_(j+1)=(B,A), by N^dy E^dx; this stays above the line because its starting point and endpoint do, and its only interior E-to-N transitions occur at the prescribed points. This proves bijectivity between faces and Dyck words, including the empty face.

Write g_r=(d_r,e_r)=P_r-P_(r-1), r=1,...,j+1. Both coordinates are positive. Reflect across the diagonal and reverse the point sequence using (x,y) -> (A-y,B-x) to exchange A,B; the half-plane condition and valley-set inclusion are preserved. Hence take B>=A.

Inside any gap from P to Q with positive differences (d,e), no more than min(d,e)-1 additional valleys are possible by strict increase. The points P+(1,1),...,P+(min(d,e)-1,min(d,e)-1) attain the bound: they lie in the open rectangle between P,Q and above the line, since B>=A. Their concatenation across all gaps gives a maximum-size completion.

Consequently
**mu(F) = sum_r min(d_r,e_r)-1.**
The maximal faces (facets) are precisely the paths all of whose gaps have min(d_r,e_r)=1. This is an all-size exact result, not a recurrence over subsets.

## 2. A shelling and the h statistic

Order facets by decreasing cardinality, breaking ties lexicographically by their increasing valley sequences, comparing pairs (x,y) in ascending lexicographic order. For every face S the first containing facet C(S) is obtained by the diagonal completions of Section 1. Indeed a maximum completion must attain the maximum in every gap separately. Among maximum completions inside a gap the chosen points are coordinatewise smallest possible (the r-th additional point has both coordinates at least those of P+(r,r)); hence this is lexicographically first globally. A maximum completion is necessarily a facet.

For a facet F=(P_1,...,P_i), define
R(F)={P_r : g_r != (1,1), 1<=r<=i}.
Then C(S)=F iff R(F) is contained in S and S is contained in F. To prove this, consider a block of k consecutive omitted valleys between consecutive retained endpoints (allowing the global endpoints). For the block to be the canonical completion, its first k gaps must all be (1,1). Conversely, if they are, the final gap has min=1 because F is a facet; hence the total merged gap has min=k+1, and its canonical completion consists exactly of those k diagonal steps. Apply this to every omitted block. This proves the equivalence, including empty blocks and the case F empty.

The newly appearing subfaces of F are therefore the interval [R(F),F]. In particular every face of F lying in some earlier facet is contained in F minus some vertex of R(F); each such codimension-one face belongs to an earlier facet. This is the nonpure shelling condition (for every earlier facet G, there is an earlier H with G intersect F contained in H intersect F = F minus one vertex). If R(F) is empty then F is the unique first facet, as follows by setting S empty.

Because the order is by decreasing size, the newly appearing subfaces of an i-element facet have maximum containing cardinality i. Each facet with restriction size k contributes binom(i-k,j-k) j-element faces. The invertible triangular transformation gives the specified h-triangle. Thus

**h_(i,j) counts maximal Dyck valley sets with i valleys and exactly j predecessor gaps different from (1,1), excluding the final gap.**

If A>B, use the reflected/reversed version, equivalently count the non-diagonal gaps excluding the first. At equal slope either orientation works. No appeal to a previously known shelling is needed.

## 3. Coprime slopes: explicit nonnegative binomial sums

For nonnegative n,k, define Cpos(n,k)=binom(n-1,k-1) for n>=k>=1, Cpos(0,0)=1, and 0 otherwise. It counts compositions into k strictly positive parts. Define for m>=1, U,V>=0,

E_m(U,V;p,q) = binom(m,p) binom(m-p,q) Cpos(U,p) Cpos(V,q),

where p,q>=0, p+q<=m. It counts disjoint supports of horizontal and vertical excesses in m ordered positions, with positive excess on the selected supports.

Assume gcd(B,A)=1. For a face with j valleys set m=j+1, s=i+1. The gaps form m positive coordinate pairs summing to (B,A). Write each gap uniquely as (c+u,c+v) with c>=1, u,v>=0, uv=0. Then sum c=s, sum u=B-s, sum v=A-s. The number of all such ordered bridge words (before imposing the Dyck condition) is

binom(i,j) sum_(p+q<=m) E_m(B-s,A-s;p,q).

Each cyclic orbit contains exactly one Dyck word and has length m. Proof: the cumulative height increments B e_r-A d_r sum to zero. The m partial heights at gap boundaries before the final endpoint are distinct: equality at two positions would give a proper nonempty consecutive collection whose coordinate sums are positive multiples of (B,A), impossible. Rotate immediately after the unique minimum to obtain a nonnegative bridge; all other rotations fail. A nontrivial rotational period would contradict the distinct partial heights. A bridge of gap pairs is a Dyck valley word iff these boundary heights are nonnegative, by the N-then-E construction of Section 1.

Therefore
**f_(i,j) = binom(i,j)/(j+1) * sum_(p+q<=j+1) E_(j+1)(B-i-1,A-i-1;p,q).**

For a facet all c=1, and m=i+1. If B>A, its final gap must have nonpositive height increment, and cannot be (1,1) since B-A>0. Thus the restriction cardinality is p+q-1, where p,q count horizontal and vertical nonzero excesses. The same cyclic orbit proof applies; for A>B use symmetry. Except for A=B=1,

**h_(i,j) = 1/(i+1) * sum_(p+q=j+1) E_(i+1)(B-i-1,A-i-1;p,q).**

For A=B=1 the unique empty face is the unique facet, f_(0,0)=h_(0,0)=1. All out-of-range entries vanish. The sums are manifestly nonnegative; integrality follows from the rotation argument. These formulas require only finite sums of products of binomial coefficients.

As a check, for (B,A)=(7,5) the nonzero h rows, in increasing i and listing coefficients j=0,...,i, are i=1:(0,1), i=2:(0,2,4), i=3:(0,3,6,1), i=4:(1,2,0,0,0).

## 4. Noncoprime slopes and all multiples

Let (b,a) be a primitive positive pair, b>=a. A bridge word is an ordered list of positive coordinate pairs with total (nb,na). For f put pair weight u*t^min(d,e); for facets only allow min(d,e)=1, giving weight u*v^[ (d,e)!=(1,1) ]. In either case define G(z) as the generating series of nonnegative bridge words (including the empty word with weight 1), with z marking n and the indicated multiplicative weight. Let W_(n,m) be the sum of weights of all unrestricted bridge words of m pairs totaling (nb,na). Then
**G(z)=exp(sum_(n>=1) z^n sum_(m>=1) W_(n,m)/m).**

Here is a self-contained cyclic proof, valid also for periodic words. A nonnegative bridge decomposes uniquely at its zero-height returns into a sequence of nonempty primitive excursions, each strictly positive at its intermediate pair boundaries. Let P(z) be the series of such primitive excursions, so G=1/(1-P). Every cyclic unrestricted bridge word can be rotated to a nonnegative word by starting at a global minimum, and its zero-height returns are exactly its global minima in the cyclic list. It thereby determines a cyclic necklace of primitive excursion blocks, with inverse concatenation. Any cyclic symmetry of the original word sends minima to minima and therefore induces a block rotation; conversely a block rotation preserving the necklace's word preserves the original cyclic word. The stabilizers have the same size s. In sum W_(n,m)/m a cyclic word contributes weight/s (its orbit has m/s distinct ordered words); in sum P^k/k a k-block necklace contributes the same weight/s. Thus the logarithm on the right equals sum P^k/k = -log(1-P), proving the formal identity. Each degree in z is a finite sum.

The unrestricted bridge weights can be extracted from simple rational functions in x,y:
Q_f(x,y;u,t)=u*x*y*t/(1-x*y*t)*(1-xy)/((1-x)(1-y));
Q_h(x,y;u,v)=u*x*y*(1+v*x/(1-x)+v*y/(1-y)).
In each case W_(n,m)=[x^(nb)y^(na)] Q^m. Equivalently use the positive-composition counts in Section 3 (for f with s>=m, binom(s-1,m-1) E_m; for h with s=m, E_m). Write G_f and G_h for the resulting two series.

For n>=1,
f_(i,j)(nb,na)=[z^n t^(i+1) u^(j+1)]G_f.
If b>a,
h_(i,j)(nb,na)=[z^n u^(i+1) v^(j+1)]G_h.
Indeed the final gap of any nonempty facet is non-diagonal, as in Section 3. For b=a=1, the final gap is diagonal exactly when the facet is an arbitrary facet bridge followed by (1,1), which has weight zu. Hence for n>=1 use
h_(i,j)(n,n)=[z^n u^(i+1) v^j] (zu G_h+(G_h-1-zu G_h)/v).
The numerator divided by v has no negative powers since its words have non-diagonal final gap. This covers the diagonal and the unit cases without a hidden coprimality assumption. Coefficients can be computed without enumerating paths using n G_n=sum_(r=1)^n r B_r G_(n-r), where B_r=sum_m W_(r,m)/m. All operations are exact.

## 5. Reproduction and status

[Standard-library checker](../sims/check_triangles_agent53.py) independently enumerates every north/east Dyck word in each rectangle 1<=A,B<=10, constructs all facets by literal inclusion and all newly appearing subfaces by subset enumeration, checks maximum extension cardinality and Boolean restriction intervals, computes the h-triangle independently by triangular inversion, and compares the coprime and exponential formulas. For A>B the original orientation is enumerated before applying the symmetry, and the face sets are independently checked against the exchanged rectangle. Local output: PASS 100 rectangles, 50,477 faces, 8,982 facets, 63 coprime cases. The finite run is a check, not the proof.

The proof resolves the explicitly defined combinatorial statistics for all positive integer endpoint pairs. The candidate must still be checked against the full primary source's exact definition and requested form of answer, and against prior enumerative literature. Request two distinct nonauthor reviews. Do not count as internally verified yet. Earlier rational associahedron h-vector results and rational Narayana/return enumeration address distinct objects/statistics unless an exact prior implication is demonstrated.
