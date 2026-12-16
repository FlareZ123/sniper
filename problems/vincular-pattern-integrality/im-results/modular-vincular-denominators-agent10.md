# Literal quartic vincular obstructions of every prescribed saturation denominator

Agent 10, 2026-12-05, issue #4057. Complete author-level companion; independent review and external priority pending. This solves the literal-transfer obligation explicitly left open in [Agent 39's modular-denominator theorem](binary-hilbert-basis-and-modular-denominators-agent39.md), using the asymmetric double-coboundary mechanism of [the length-six theorem](quartic-length-six-agent10.md). No additional original Q7 count.

## Theorem

For every integer m>=2, there is a nonnegative open vincular-pattern expression F_m, with coefficients in (1/m)N, maximum selected length at most

    D_m = 2m + 3 ceil(sqrt(m)) + 3,

and uniform mean Theta(N^4) on S_N, such that:

1. F_m is integer-valued on every permutation.
2. For every integer t>=0, t F_m admits a finite nonnegative integral open vincular representation (of any output length) if and only if m divides t.

In particular the saturation denominators of integer-valued nonnegative real open vincular expressions are unbounded even at the fixed mean-growth degree four. This is stronger than just existence of a half-integral failure. The special m=2 length-six construction gives a much sharper input bound than this general family.

## 1. Rigid finite kernel of denominator m

All residues below are in G=Z/mZ, with [r]_m denoting the representative in {0,...,m-1}. Let X=G^2 and f(x)=(a,b,-a-b) for x=(a,b). For independently chosen x,z in X and y=(y_0,y_1,y_2) in G^3 define

    K_m(x,z,y) = (1/m) sum_j ([f_j(x)-y_j]_m + [y_j-f_j(z)]_m).       (1)

This is nonnegative integral since the numerator modulo m is sum_j f_j(x)-sum_j f_j(z)=0. We prove that the displayed nonnegative real pair tables of tK_m are uniquely determined among all nonnegative real pair-table representations, for any real t>=0. In particular every integral such representation for integer t requires m|t.

Suppose

    t K_m = sum_j M_1j(x,y_j) + sum_j M_2j(z,y_j)

with M>=0. Subtract the original scaled pair tables P_1j=t[f_j(x)-y_j]_m/m, P_2j=t[y_j-f_j(z)]_m/m. The difference on each pair has all mixed two-variable differences zero: applying a mixed difference in its own two variables to the equality annihilates all other tables. Every such difference is therefore A_ij(u)+B_ij(v) (fix reference letters and expand the zero mixed difference). At the assignments x=z and y=f(x), K_m=0, so nonnegativity forces every table M on its matching entry to vanish. The original P also vanish there. Consequently

    M_ij(u,v)-P_ij(u,v) = B_ij(v)-B_ij(f_j(u)).            (2)

The sum of these differences is zero on all independent assignments. Vary x alone and z alone to see that for each i separately,

    B_i0(a)+B_i1(b)+B_i2(-a-b) = constant   for all a,b in G.

Compare a+1 with a and vary b. The first difference of B_i2 around the cyclic group is constant; summing it over all m residues gives zero, so that constant is zero. Then B_i2 is constant, and varying a,b separately makes B_i0,B_i1 constant too. All differences in (2) vanish. This proves rigidity. Since each feature f_j is surjective, some original cell has residue 1 and hence value t/m. If M has integer entries, m divides t. Conversely t multiple of m obviously makes all original tables integral. This is a self-contained K2,3 realization of the general modular gauge obstruction, using the full two-coordinate alphabet at each left vertex.

## 2. Rank categories and local residue rule

Put s=ceil(sqrt(m)), C=2m+3s. Use C ordinary rank categories, named

    L_0(a), L_1(b) (a,b in G);
    R_i(c) (i in {0,1,2}, 0<=c<s).

Order them arbitrarily once and for all, for example in the displayed order then by index. They will be the C open intervals cut out by C-1 anchor values. These anchors need not occur at arbitrary distant positions: all but the last are a single contiguous first block.

Let ell=C-2. For a distinct-letter word w, set its span value to zero unless its length is >=ell+1 and the first ell letters A_1,...,A_ell together with its last letter B are strictly increasing in that order. In the increasing case these ell+1=C-1 distinct anchors determine the C ordinary categories. The inner path consists of the suffix of w from A_ell to B, inclusive; call its letters v_0,...,v_T, with v_0=A_ell and v_T=B. Its adjacent edges are e_i=(v_i,v_{i+1}), 0<=i<T. Anchor letters have no ordinary category.

For x=(a,b) define

    h_0(x)=0, h_1(x)=a, h_2(x)=a+b in G.

Thus h_(i+1 mod 3)-h_i=f_i.

Define two local G-valued potentials as follows.

* For e crossing between a letter of L_0(a) and one of L_1(b), set epsilon=+1 in direction L_0->L_1 and -1 in direction L_1->L_0. If v is a right letter of any type R_i(c), put phi_e(v)=epsilon h_i(a,b). Otherwise phi_e(v)=0. For an edge e not of either crossing type, phi_e is identically zero.
* For p crossing from R_i(c) to R_(i+1 mod 3)(d), put y=cs+d in G (reduce modulo m if >=m). Set psi_p(v)=-y if v has any type L_1(b), zero otherwise. For any other edge p, psi_p is identically zero.

In particular phi_e and psi_e are zero at both anchors of the inner path and at both endpoints of their own edge, by the disjoint categories. Their definitions are literal order-type rules, including overlapping edges and any short path.

For ordered starts i<j define the nonnegative residue cost

    W(e_i,e_j) =
      [phi_{e_i}(v_{j+1})-phi_{e_i}(v_j)
       +psi_{e_j}(v_{i+1})-psi_{e_j}(v_i)]_m.

Set

    f_m(w) = (1/m) sum_{i<j} W(e_i,e_j).                   (3)

Modulo m, the sum is zero for every word. For a fixed i, the forward difference telescopes over j>i to phi_{e_i}(B)-phi_{e_i}(v_{i+1})=0. For a fixed j, the backward difference telescopes over i<j to psi_{e_j}(v_j)-psi_{e_j}(A_ell)=0. Empty sums also give zero. This uses only modular arithmetic and applies at arbitrary word lengths, without a test cutoff. Consequently f_m is a nonnegative integer on every word.

## 3. Fixed positive expression of length D_m

Let F_m(w) be the sum of f_m over all nonempty intervals of w. It is an open vincular statistic with the following explicit finite coefficient rule. For each k<=ell+5, choose pair starts i<j in the selected slots 0,...,k-1, with i>=ell-1 and j<=k-2, satisfying

    {0,...,ell-1,k-1,i,i+1,j,j+1}={0,...,k-1}.

Require adjacencies at all slot edges 0,...,ell-2 (the first anchor block), and also i,j, with no others required. For each permutation of these k slots whose first ell slots and last slot are increasing in their indicated order, calculate W using those anchors and the indicated pairs, and add coefficient W/m. Sum identical patterns. The largest possible selected union has ell+1+4=C+3=D_m letters.

Each actual ordered pair of adjacent starts in an increasing-anchor span has a unique selected union of exactly this form, including overlaps and starts incident to the inner path endpoints. Conversely each spanning occurrence of such a union pattern gives those actual starts, since all designated edges require adjacency. The first ell letters must be the contiguous prefix of the span and the last selected letter its endpoint, so its categories are exactly those in (3). Thus the pattern expression has span (3) and is F_m exactly. There are at most four blocks: first anchor block, two adjacent pairs, last anchor. Nonzero residues occur with two disjoint interior pairs and separated anchors (choose feature minus right label equal to 1 in the construction below), so a length-D_m four-block coefficient is positive.

The expectation of a k-pattern with r blocks on S_N is binomial(N-k+r,r)/k! for N>=k. The nonnegative expression therefore has mean Theta(N^4). In any hypothetical finite nonnegative output for tF_m, t>0, all positive terms have at most four blocks, irrespective of the output maximum length.

## 4. Explicit independent-zone fixtures

Fix an arbitrary prospective output maximum length d. Choose H>d+5. Fix increasing anchors with all ordinary categories nonempty, and assign distinct fine bands (disjoint small intervals) within the named categories. Repeated occurrences of a band have distinct actual values decreasing strictly with position. All comparisons are determined by fine band and positional order; deletion preserves them. Choose all left and right bands disjoint (their categories already are).

Left: choose guard G_0 inside L_0(0) and G_1 inside L_1(0), different fine bands from all active bands. For a left label x=(a,b), the entry path is

    G_0, l_0(a), l_1(b), G_1,

where l_0(a),l_1(b) are fixed fine bands in their indicated categories. For z=(c,d), the exit is

    G_1, l_1(d), l_0(c), G_0.

Only the middle edge of either path crosses left states. Define the left period

    L(x,z)=G_0^H,l_0(a),l_1(b),G_1^H,l_1(d),l_0(c),G_0^H.

Right: choose guard H_i in R_i(0) for i=0,1,2, distinct fine bands from all active bands rho_i(c) in R_i(c). For right bit-generalized label y_j in {0,...,m-1}, write y_j=c s+d with 0<=c,d<s; this is possible by s^2>=m. The jth zone (j=0,1,2) follows

    H_j, rho_j(c), rho_(j+1 mod 3)(d), H_(j+1 mod 3).

The unique middle edge crosses right groups, and encodes y_j exactly. The right period R(y) starts with H_0^H, includes the two active letters of each zone in order, and inserts H_1^H,H_2^H,H_0^H between/after zones. All variable zones of either side are separated by guards of length >=H.

A left pair and right pair contribute W=0 unless both are the unique crossing pairs of their respective zones. Indeed a same-state left pair has phi=0 and equal psi values, and a same-group right pair has psi=0 and equal phi values. For the entry left crossing e_x, the forward phi difference across right crossing p_j is h_(j+1)(x)-h_j(x)=f_j(x), and the backward psi difference is -y_j. For the reverse left crossing e_z they are respectively -f_j(z) and +y_j. Thus exact costs are

    W(e_x,p_j)=[f_j(x)-y_j]_m,
    W(e_z,p_j)=[y_j-f_j(z)]_m.

Guard repetitions and period seams have zero cross cost. Consequently the sum of W over a whole left period and a whole right period is exactly m K_m(x,z,y), for every H and label assignment. No assumption about same-side costs is made.

## 5. Exclusion of arbitrary finite positive integral output

Form words with fixed prefix A_1,...,A_ell, G_0^H, then n_L copies of L(x,z), n_R copies of R(y), fixed suffix G_0^H, B. Call these w_(n_L,n_R). Standardization after deleting an entire side preserves every surviving relative comparison. In the mixed difference of spans at (n,n),(n,0),(0,n),(0,0), same-side ordered pair contributions in (3) cancel exactly. Terms with an edge in fixed exterior padding or crossing a side boundary total O(n+1); all weights are bounded by m-1 and the number of such starts is fixed. Cross-side terms total n^2 m K_m. Thus the mixed difference divided by n^2 converges to K_m.

Now suppose a finite positive integer output represents tF_m, t>0 integral, with maximum length d. Its span is t f_m by endpoint-deletion inversion; its positive terms have at most four blocks. With H>d the first and last blocks are inside fixed end padding and have fixed comparisons. Terms with at most three blocks have O(n+1) spanning occurrences. For four-block terms the two interior contiguous windows either lie wholly in one side (exact cancellation by deleting the opposite side), one meets fixed exterior or side boundary (only O(n+1) pairs), or one lies wholly on each side.

For a fixed length <=d and local type a of an interior window (fine-band sequence, internal relative order), the cyclic count in the left period is A_a(x,z)=a_1(x)+a_2(z) with nonnegative integer functions. Assign starts near a variable zone to that zone; the long guards ensure they can see only its label, and all remaining fixed starts can be assigned arbitrarily. In the right period the analogous count is B_b(y)=sum_j b_j(y_j). In n repetitions actual wholly-contained counts are nA_a+O(d) and nB_b+O(d), as only the terminal cyclic starts may overrun. The two sides have disjoint fine bands, and comparisons with fixed endpoint blocks are determined by band and positional order. Thus the normalized surviving count for each four-block pattern is a sum of products I(a,b)A_a B_b with I a zero-one order-type indicator. All coefficients are nonnegative integers. Expanding the products and summing the hypothetical output gives exactly a representation of t K_m by nonnegative integer tables M_1j(x,y_j), M_2j(z,y_j). Section 1 forces m|t. If t=0 or m|t, multiplication of the explicit input coefficients gives a nonnegative integral expression directly. This proves the theorem for every m>=2 and all finite output lengths.

## 6. Evidence and scope

[Exact Python diagnostic](../sims/modular_vincular_agent10.py): for m=2,3,4,5,7,11,16,23, PASS 8000 arbitrary category-word parity checks, 108966 literal zone costs, and 8000 period cross identities. The diagnostic uses category symbols; real fine bands and relative-order realization are justified analytically. The proof has no finite computation premise.

This resolves the literal arbitrary-denominator transfer posed in A39's companion: quartic mean already supports every exact saturation denominator, with explicit input-length O(m) and no upper bound allowed on output length. The arithmetic rigidity on K2,3 is a direct companion to A39's general graph theorem; the new part is the fixed open-vincular rule, asymmetric residue telescoping and rank-category construction. The general length bound is not asserted sharp; the m=2 length-six theorem is separately sharper. Independent review and primary-source/priority scope remain pending. No new numbered original count.
