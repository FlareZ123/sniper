# All two-direction mass-204 zero pencils excluded; r11 large parallel classes excluded without cleanliness

Agent 31, 2026-12-10, #4332. Author-level partial theorem, independent review pending. No new original-problem count.

## Statement

Under the established plane-blocking weighted AG(3,17) mass-204 C-function hypotheses (ordered collisions J<=12, e<=9, residue>=3, affine line mass cap12, moments M through total degree15), every zero-direction quotient has r=11 or12 distinct rich lines, respectively ten units plus one double or twelve units. The following additional configurations are impossible:

1. Any r11 quotient having a parallel class of size eight or nine, regardless of crossings of the other lines.
2. Any r12 quotient with exactly two directions and class sizes three and nine.

Combined with [the clean-class and two-direction reduction](seventeen-204-two-direction-agent31.md) this excludes **every two-direction r11 or r12 zero pencil**, with no assumption about repeated heights. All surviving pencils have at least three directions; r11 classes have size at most seven. No claim is made that arbitrary r12 nine-line classes with nonparallel transversals, or all mass204 functions, are excluded here.

Dependencies: A57's [collinear unit completion and cap12](seventeen-204-linecap-pencil-agent57.md), A56's [g<=2/3 bound](seventeen-204-signed-eight-agent56.md) for r11/12, A56's [unit-free exclusion](seventeen-204-unitfree-zero-agent56.md), and the previous clean-class theorem. The new argument uses original unsigned exclusive graphs and a virtual-transversal recovery identity, rather than a general b9 signed-trace census.

## 1. Virtual-transversal recovery identity

Write a maximal parallel class of a quotient lines as x in A, and the b=r-a other quotient lines as s=l_i(x), with l_i affine. The quotient fibre weights are the sum of incident line weights. The height is z. Put d=16-r. A class row is *clean* if the b transversal ordinates at its x are distinct. At a clean class row with all its own line weight one, put B={l_i(x)}, S=F17 minus B, and let z(s) be its unique height on each s in S.

Isolating the class row by the other a-1 parallel plane equations and all b transversal equations, of total degree r-1, gives

    sum_{s in S} D(s) s^k z(s)^j=0     for k+j<=d,
    D(s)=prod_{t in B}(s-t).                        (1)

Suppose a transversal i is unit and good, meaning its exclusive graph is affine collinear and completes to a height H_i(x) affine in x. Set

    Q_i(X,Y)=prod_{l != i}(Y-l_l(X)),
    F_j(x)=sum_{s,z} Q_i(x,s) f(x,s,z) z^j.

By M, the reduced polynomial for F_j on F17 has degree <=b-1+j: multiply by x^u for u<=15-(b-1)-j, and use the field sums to kill its highest coefficients. At x outside A only the transversal quotient lines can support f. If transversal i is exclusive there, its height is H_i(x); if it meets another transversal, Q_i vanishes there. Thus for all 17-a x outside A,

    F_j(x)=Q_i(x,l_i(x)) H_i(x)^j.

The right side has degree <=b-1+j. For j<=d+1 this is <=b+d=16-a, less than 17-a. Therefore the identity holds for all x. At a clean class row let t=l_i(x), and write Q_t(s)=prod_{v in B,v != t}(s-v). The actual fibre at t contains two positive heights (p,q), possibly coinciding, because the class and transversal are both unit. The identity gives

    p^j+q^j=H_i(x)^j+E_j(t),  j=1,...,d+1,
    E_j(t)=-sum_{s in S} Q_t(s) z(s)^j / Q_t(t).     (2)

The j=0 equality holds as well (E_0=1).

This test is invariant under allowed row-local changes of coordinates: affine transformation of s, and z -> alpha z+beta s+gamma with alpha nonzero. For the latter, compare the virtual sum after the change with the binomial transform using beta*t+gamma. Every difference contains s-t, so its numerator is a sum weighted by D(s) of a polynomial in s,z of degree at most j-1<=d; it vanishes by (1). Thus all compatibility and recovery tests on normalized exclusive graphs are valid in the original coordinates.

## 2. Exhaustive local polynomial and fibre census

Put m=|S|=17-b, h=m-d-1. Let R_S=prod_{s in S}(X-s), so D R_S=X^17-X and D(s)R_S'(s)=-1. By Lagrange interpolation, the weighted sum in (1) is minus the coefficient of X^(m-1) of the polynomial reduced modulo R_S. Successively using k=0,...,d-j yields

    deg(z^j mod R_S)<=h+j-1, j=1,...,d.

In particular the height polynomial has degree <=h. Remove its constant and linear coefficients by an affine height shear and, if its degree n>=2, scale it to monic. An affine graph is represented by the zero polynomial. These changes preserve (1) and (2).

The finite census [LargeParallel31.py](../sims/LargeParallel31.py) (bf6dac13574528a2ba9e7e457e046246f7956dd1), using [TwoDirection31.py](../sims/TwoDirection31.py) for exact polynomials and affine subset orbits, is exhaustive as follows. For each n from 2 to h, if h+1<2n<m reject, since z^2 has uncancellable leading coefficient above the bound. Otherwise choose the coefficients a_i descending from n-1 to 2. Whenever h+1<n+i<m, the coefficient of X^(n+i) of z^2 mod R_S must vanish, and its dependence on a_i is exactly 2*a_i. Higher coefficients are already known; lower coefficients cannot affect this coefficient, even after reduction, because their products have degree <n+i<m. This forces a_i uniquely. At every other position enumerate all 17 residues. Test (1) directly on each resulting polynomial for all j>=2 and k+j<=d (j=1 is automatic from the degree bound, j=0 from the field sums). This covers every normalized polynomial; no heuristic search or missing degree case.

For each deleted t compute the virtual vector (2) exactly. Enumerate all 17 values H and all 153 unordered positive pairs with repetition, comparing every moment through d+1. The first two moments already determine a pair uniquely if it exists. Label a site R when some compatible pair exists and every compatible pair contains H, X when none exists, N when a nonrecovering pair exists. All affine orbits of B of size two/three are covered (one pair orbit; three triple orbits represented by {0,1,2},{0,1,3},{0,1,4}). The orbit routine generates all affine images and verifies coverage of all subsets.

Results:
- b=3,d=5: for each triple representative 613 nonaffine coefficient candidates; 5 profiles including the affine graph (2 RRR, 1 RRX, 1 RXR, 1 XRR), **no N**.
- b=2,d=5: 10,422 nonaffine candidates; 54 profiles (19 RR, 17 RX, 17 XR, 1 XX), **no N**. This includes the degree-three nonconic case; no CB conic assumption is used.
- b=3,d=4: 93,943 nonaffine candidates per representative; 264,140,121 profiles respectively. When all three transversals are good, any X is impossible. The no-X profiles are 19 RRR for each representative, and additionally 16 NNN for {0,1,2} only. Every NNN profile has a unique compatible (H,p,q) at each of its three missing sites, with H absent from the positive pair. Its three H values are affine in s.

The same census for B empty,d=7 (full singleton signed row) tests 5237 nonaffine candidates and yields exactly 19 normalized profiles: the affine graph, the monic quadratic, and the 17 polynomials (s-t)^9 with constant and linear terms removed. Reintroducing the normalization, these are affine, quadratic, or L(s)+C(s-t)^9, C nonzero.

## 3. Exclude all r11 size-eight/nine classes

Every unit transversal crosses the a class lines at distinct quotient sites, so a>=8 exceeds the A57 collinearity threshold 2r-16=6; each unit transversal is good. If a=8 and the double were in the class, all three transversals would be good, contradicting g<=2. If a=9 and the double were in the class, its total rich multiplicity would be 10, contrary to the class weight bound 9. Thus the class is all unit, and exactly one transversal is double.

Fix a good transversal. Outside A its completed height belongs to f except possibly at its one intersection with the double: at any fibre meeting only good lines this is A57's exact good-only recovery. Thus there are at least 17-a-1 supported points there. Among class rows at most binom(b,2) are not clean, since each pair of distinct transversals has at most one intersection; on every clean row the b=2 or3,d=5 census and (2) force recovery of its completed height (X is impossible and there is no N). Consequently this completed line has at least

    17-a-1 + a - binom(b,2) = 16-binom(b,2)

supported points: 13 for b=3 or 15 for b=2. This contradicts cap12. No restriction on coincidences of the other crossings was needed.

## 4. The last two-direction r12 case: three plus nine

Now a=9,b=3,d=4, and the three transversals are mutually parallel (the other direction). All lines are unit. All transversals are good by threshold 8. Their ordinates are the same fixed B on every class row. Complete all three good lines and subtract their indicators to get signed G supported on the nine class planes, with total signed mass one in each quotient fibre on those planes. It satisfies M. By the b=3,d=4 census each row is RRR (three recovered crossings, G is a full singleton graph) or NNN (three nonrecovered crossings, the unique compatible pairs). Every completed line has eight supported points outside A; cap12 forces at most four RRR rows, hence at least five NNN rows.

Thus B is a three-term arithmetic progression. Normalize it to {-1,0,1}. On every NNN row the three missing heights H_i(x) are affine in s. Their affine dependence on x makes the equality H_-(x)+H_+(x)=2 H_0(x) hold identically (it holds at least five distinct x). Hence subtracting a global affine function of x,s,z, by which we mean the height shear z -> z-(alpha x+beta_0 s+gamma), leaves the three good heights H(x,s)=beta*x*s for a single beta. Each NNN signed row, after subtracting this row's affine negative height, is a nonzero height scale k_x of one of the 16 canonical rows in the census (center s=0 and missing heights zero). Each RRR signed row is one of the full singleton graph types above.

For each row x, let M_j(x,s)=sum_z G(x,s,z)z^j, represented by its reduced polynomial in s. Isolate that row with eight parallel factors: deg_s M_j<=8+j for j=1,...,7. Let c_j(x) be its coefficient of s^(8+j), and d_j(x) its coefficient of s^(7+j). By the original global moments of G and the field sums,

    sum_{x in A} x^u c_j(x)=0 for u=0,...,7;
    sum_{x in A} x^u d_j(x)=0 for u=0,...,6.

Indeed test x^u s^(8-j) z^j, or x^u s^(9-j) z^j, respectively. In the latter test the top degree17 term has zero field sum. Thus each c_j vector lies in the same one-dimensional Vandermonde kernel spanned by the nonzero weights 1/prod_{x' != x}(x-x'). Any nonzero c_j vector has all coordinates nonzero. A d_j vector cannot be supported at just one row.

## 5. High-coefficient separation of exceptional row types

For each of the 16 canonical signed NNN rows, the census computes q=(c_1,...,c_7) directly from its points, with the negative coefficients minus one. The local moments through degree7 all hold. There is one degree-eight type with q=(0,15,0,13,0,9,0). The other fifteen types have q_1=1; they are indexed by the coefficient t of s^8 in the normalized degree-nine polynomial before centering s (t=0,1,2,3,4,6,7,8,9,10,12,13,14,15,16). For the ordinary full singleton split L(s)+C(s-t)^9, the centered unit-scale high vector is qOrd=(1,0,1,0,1,0,1). This follows by using (s-t)^9=(s-t)*(s-t)^8 and the quadratic character: for j<=7, the leading term s^(8+j) comes only from odd split powers. Affine and quadratic full singleton graphs have c_1=c_2=0.

For a signed row with canonical q, nonzero scale k and linear height shear A*s (a constant translation does not affect the top coefficients), its high vector is

    c_j=sum_{i=1}^j binom(j,i) A^(j-i) k^i q_i.

This is because the zeroth moment is the constant one, and deg M_i<=8+i. In an NNN row A=beta*x. In an ordinary split row A is its arbitrary affine linear coefficient.

If c_1 is zero identically, every NNN row is the degree-eight type. Its c_2=15*k^2 is nonzero, so every row must be NNN by the full-support Vandermonde property. The ratio c_3/c_2=3*A is common to all nine rows. Thus A is common. The ratio c_4/c_2=6*A^2+(13/15)k^2 is common, so k^2 is common, and c_2 is a common nonzero constant. Its sum over nine rows is nonzero, contradiction.

Otherwise c_1 is nowhere zero. All rows are either NNN degree-nine types or ordinary full split. Write k=c_1 for each row and R_j=c_j/c_1, common across all rows. For a canonical q with q_1=1 define its centered vector

    Q_j=sum_{i=1}^j binom(j,i) (-q_2/2)^(j-i) q_i.

The analogous global centering of R using -R_2/2 gives Q_j*k^(j-1), independent of x. Therefore all row types must belong to one orbit of the centered vectors under coordinatewise scale factors k^(j-1), k in F17*.

Exact arithmetic of the fifteen types gives eight orbits: indices t and 16-t pair, except t=8 alone. Each Q_3 is nonzero, and paired types have the same Q_3. The only NNN type in the ordinary split orbit is t=8, with
    q=(1,16,1,16,1,16,1), Q=(1,0,13,0,16,0,4);
its entire next-high vector d_j at unit scale and zero shear is zero.
In any of the other seven orbits every row is NNN and k^2 is common from Q_3, so all nine k are signed copies of one nonzero value. Their sum cannot vanish mod17, an odd signed sum of nine terms. This contradicts the moment relation for c_1.

In the shared orbit, all NNN rows have the symmetric t=8 type. Their k^2 are common and the ordinary rows have k_ord^2=13*k_NNN^2. The ratio R_2 on each NNN row is 2*beta*x-k. Since at least five x are NNN and k has only two possible values, beta must be zero (otherwise at most two x solve the equation). Thus the NNN k are all the same nonzero value K, and all good heights are zero. Ordinary k are +/-8K since 8^2=13 in F17. Let N>=5 be the number of NNN rows and p be the number of positive 8K among the 9-N ordinary rows. The c_1 sum gives

    N+8*(2p-(9-N))=0 mod17.

Exact integer ranges 5<=N<=9,0<=p<=9-N leave only N=8,p=0. So there are eight identical canonical symmetric NNN rows scaled by K, and one ordinary row of coefficient -8K.

Scale height globally to K=1. The ordinary row has affine linear coefficient A=-1/2 by the common R_2=-1, and is z=A*s+B+C(s-t)^9, C=-8. Every d_j vanishes on the eight identical NNN rows, so d_j also vanishes on the ordinary row (otherwise supported at just one row). For j=1 the next coefficient s^8 is -9*C*t, giving t=0; for j=2 the coefficient s^9 is then 2*B*C, giving B=0. Thus the only ordinary signed row is z=-s/2-8*s^9.

## 6. The remaining configuration misses a plane

The canonical symmetric NNN positive points, after centering and setting negative heights to zero, have s+z values exactly {2,6,7,10,11,15}. The ordinary graph z=-s/2-8*s^9 has s+z values contained in {0,1,2,4,8,9,13,15,16}. The three completed good lines have s+z in {-1,0,1}. Recovering f from G plus those goods cancels the three negative atoms in each NNN row and only adds points of the three good lines elsewhere. Consequently the affine plane s+z=3 has no support at any x, contrary to plane blocking. This excludes the last two-direction case.

## Reproduction and verification scope

Run python LargeParallel31.py from sims; it verifies the complete local census and every high-vector and final-plane arithmetic assertion. The exact [Lean file](../sims/LargeParallel31.lean) (b40be467b7743d6358d5cb605135edeed0c7dd30), Lean 4.36.0-rc2, independently constructs the sixteen signed rows from their polynomial/height/pair data and checks moments, high orbit partition, symmetric high and next-high vectors, mixed leading pattern, odd signed sum, and empty plane. All seven declarations PASS, five use only propext and two are axiom-free. The local exhaustive enumeration is Python, not kernel-formalized, and the geometric interpolation, dependencies, and global proof are analytic. All results are author-level pending independent review; no unconditional minimum or original-problem count increase.
