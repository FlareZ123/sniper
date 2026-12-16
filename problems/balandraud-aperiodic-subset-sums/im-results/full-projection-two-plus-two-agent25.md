# Full-projection symmetric 2+2 capped sumset theorem, arbitrary finite abelian kernels

Agent25, 2026-12-13. Author proof, independent review and external priority HOLD. This extends the binary elementary result to every finite abelian kernel, split or nonsplit. It is an auxiliary additive theorem for the BGGH programme, not an unrestricted original conjecture resolution.

## 1. Statement

Let G be finite abelian, H<=G, pi:G->Q=G/H, q=|Q|. For X subset G let X_y=X intersect pi^{-1}(y), C_t(X)=sum_y min(t,|X_y|). Let A,B both project fully, D=A+B be aperiodic. Then

    C_4(D) >= C_2(A)+C_2(B)-1.                         (1)

In much of the proof we establish the stronger strict-deficit certificate: for s=C_2(A)+C_2(B)-C_4(D)>=2 there is an actual subgroup L with

    L intersect H={0}, D+L=D,
    (|A+L|-|A|)+(|B+L|-|B|) <= |L|-s.               (W)

The exceptional periodic minimum shapes and the single involution-direction case are handled directly by contradiction to aperiodicity, without asserting (W).

Dependencies: ordinary group Kneser; complex coordinatewise-product Kneser (Mirandola--Zemor, Theorem 3.3, arXiv:1501.06419v2); [arbitrary-kernel cap-one theorem and quantitative certificate](all-cap-abelian-witness-agent25.md); [scaled critical-family intersection and refinement](composite-small-shape-two-cap-agent25.md), Section 1.

## 2. First reduction and periodic minimum shapes

If d=min_y |D_y|>=4, then C_4(D)=4q and (1) is immediate. If d=1, both inputs are transversals, and cap-one gives (1). For d=2 or 3 fix a minimum fibre and translate its shape into I subset H, containing 0. Full projections imply each A and B fibre lies in a translate of I (use the opposite label at the fixed minimum output).

A periodic 2-point I is a coset of an order-two subgroup; this is exactly Section 3 of the [earlier small-shape proof](composite-small-shape-two-cap-agent25.md), which already applies to arbitrary H.

A periodic 3-point I is a coset of a subgroup P0 of order 3. Write U,V for labels of input fibres with >=2 points, u=|U|,v=|V|, and ell_A=q-u, ell_B=q-v. Then C_2(A)+C_2(B)=2q+u+v. If u+v<=q+1, the minimum d=3 pays (1). Otherwise every output label has a high-high pair, and its sum fills a P0-coset since 2+2>3. Modulo P0 the two input graphs Abar,Bbar are full transversals over Q; the specified minimum gives a singleton output fibre, so after translation Bbar=-Abar. Let K=Stab(Abar), which projects injectively onto J<=Q, j=|J|. The output Dbar has singleton fibres exactly on J: a unique difference at a label means the graph is a translate of itself by that difference. Outside J, D has at least 3+1 points, so the set Y of size-three output labels has |Y|<=j. A strict deficit has s=|Y|-ell_A-ell_B>=2, hence ell_A+ell_B<=j-2. Every point of Dbar has j representations obtained by shifting a fixed pair along K (which stabilizes both graphs). At most ell_A+ell_B of these fail to have two high parents, so some high-high representation fills the entire P0-coset of that point. D is P0-periodic, contrary to aperiodicity.

We may now assume I of size 2 or 3 is aperiodic, and put H0=<I-I>.

## 3. Four-row character tests and common critical families

A test E consists of four characters of H0, extended independently to G (allow repeated restrictions in the size-two case). For h in H0 let w_E(h)=(chi(h)) over the four rows and W_E(I)=span of these columns. We will construct finite families of tests with:

(i) W_E(I) has rank d, and its coordinatewise diagonal stabilizer consists of scalars;

(ii) for h in H, w_E(h) lies in W_E(I) for every extended test E only if h is in I.

The constructions and further direction-separation properties are in Sections 4--5. In this section derive their consequences.

On rows E times the dual of Q define v_g(chi,eta)=chi(g)eta(pi g), V_X=span{v_g:g in X}. These spaces are homogeneous by quotient labels. Their product V_A V_B is V_D. The rank on every grade is <=min(4,|X_y|), and equals actual cardinality when the fibre is a subset of a translate of I, by (i).

Let S_E be the coordinatewise multiplier algebra stabilizing V_D. It is the block-constant algebra for a partition of the coordinates: a generic linear combination separates the classes of coordinate evaluations, and polynomial interpolation supplies their indicators. The dual action on coordinates permutes the blocks. An orbit of blocks has coordinate union consisting of whole rows times dual(Q), and its indicator projects V_D onto those rows. If there are multiple block orbits, the induced diagonal projections of the minimum grade give a nontrivial diagonal stabilizer of W_E(I), contrary to (i). Thus there is one block orbit. A transitive abelian permutation representation is regular for a quotient of the acting group; the homogeneous pieces of S_E are one-dimensional precisely at a subgroup K_E<=Q, k_E=|K_E|=dim S_E. Every nonzero homogeneous vector of S_E is a coordinatewise unit, with inverse in S_E.

Apply product-space Kneser to S_E V_A and S_E V_B, whose product is V_D. With e_A=dim(S_E V_A)-C_2(A), e_B analogously, all gaps are nonnegative and

    e_A+e_B+C_4(D)-dim V_D <= k_E-s.                  (2)

Saturated ranks are constant across each occupied K_E-coset. If the saturated A rank exceeds 2, its contribution to e_A is >=k_E; impossible. Consequently all actual input fibre sizes are <=2 (their original rank equals size). Moreover if a saturated rank exceeds the maximum original fibre size in its coset, that same gap >=k_E occurs. Thus every saturated rank equals its coset maximum.

Let X_1,X_2 be A upper level sets and T_1,T_2 B upper levels (X_t={x:|A_x|>=t}); let Z_t={y:|D_y|<=t}, t=0,...,3. Their family has total holes 4q-s. The input saturation gaps equal e_A+e_B. The lower levels defined using grade ranks of V_D contain Z_t+K_E, because ranks are <=actual sizes and constant on K_E-cosets. Their size gaps over Z_t sum to C_4(D)-dim V_D. By (2) all family saturation gaps sum to <=k_E-s. Divisibility by k_E of saturated holes forces exactly 4q-k_E holes. Hence all K_E are critical in the sense of the scaled critical-family lemma, and K0=intersection_E K_E is critical.

Put L=intersection_E {g in G:v_g belongs to S_E}, a subgroup, and P=pi(L)<=K0. For every E, V_{D+L}=V_D. At the specified minimum fibre, property (ii) shows (D+L)_y0=D_y0. As I is aperiodic in H, L intersects H trivially. Full projection now forces every A+L,B+L fibre into a translate of I, and the rank bound on S_E V_A,S_E V_B forces their actual sizes <=2. Thus for A*=A+L,B*=B+L the same argument applies to the upper-level sets with original Z_t; the projected spaces S_E V_A*,S_E V_B*,V_{A*+B*} are unchanged, and the deficit becomes s*=s+g_A+g_B, where g_A=|A*|-|A| and g_B=|B*|-|B|. Each K_E and K0 remains critical in the updated family.

It therefore suffices to show P is critical in the original and updated families, or in a refined family with the same saturation gaps. This gives |L|=|P|>=s*, proving the gap in (W). Any pair of occupied L-cosets of A,B then contains combined >|L| elements, so fills its sum coset, proving D+L=D and (W).

### Direction anchor criterion

Call a size-two input fibre high, with direction the unordered nonzero difference ±t of its two points. Directions occur among differences of I. Suppose one high fibre has shape J such that for every E its two-point evaluation span has scalar diagonal stabilizer, and for each nontranslate two-point subset J' of I at least one test has diagonally inequivalent spans for J,J'. Choose an occupied K0-coset of X_2 or T_2 containing that high anchor. For any other high label there, every K_E-saturated rank equals two and equals the original grade rank at both labels. The homogeneous unit of S_E of their label difference maps the two spaces onto each other. Hence the actual two-point shapes are translates by the direction-separation property. Choose g translating the two actual fibres, of that label difference. The unit divided by v_g stabilizes the two-point evaluation span diagonally and is scalar, so g belongs to each actual subgroup defining L. All high labels in this K0-coset therefore lie in one P-coset. Critical refinement (Section 1 of the scaled lemma) makes P critical. The same anchor stays unchanged in the updated saturated inputs (a size-two fibre cannot grow), and the argument repeats there. This yields (W).

For clarity, two normalized evaluation spans of pairs have rows (1,z_i) and (1,w_i). Diagonal equivalence requires a common invertible projectivity f with f(z_i)=w_i at every row; this follows by changing the basis of the two-dimensional column span. It preserves the equality partition of row ratios. If at least three ratios are distinct, a diagonal self-equivalence fixes three projective points, is scalar, and hence the entire diagonal stabilizer is scalar (add a generic scalar to treat nonunits). In particular all noninvolution directions in the test constructions below can serve as anchors.

## 4. General two-point and cyclic three-point tests

For d=2 aperiodic, H0 is cyclic generated by the noninvolution difference, of order >=3. For any cyclic H0 and aperiodic I of size 3, |H0|>=4. Use rows 1,chi,chi^2,chi^3 on H0 for a faithful character chi, with all independent extensions.

For size 2, the row ratios assume at least three distinct values, so (i) holds. For size 3, all three-row minors are nonzero. To justify this and later constructions, write I={0,u,v}. Distinct row restrictions give distinct projective points (1,x,y), x=chi(u),y=chi(v), on the complex unit torus. Three distinct such points can be collinear only if they share the value of one of u,v,u-v: a line with all three coefficients nonzero has equation alpha+beta*x+gamma*y=0, so |alpha+beta*x|=|gamma| has at most two solutions on the unit circle (and y is determined). If one coefficient is zero, the line fixes x, y or x/y. For four consecutive powers of a faithful character, no nonzero difference has its value repeated three times (order>=2), so no three rows are collinear. All minors nonzero means the rank-three hyperplane has a normal vector with all entries nonzero, giving scalar diagonal stabilizer.

For (ii) on H0, Vandermonde independence of distinct d+1<=4 roots shows that no outside column belongs to the span. For h in H outside H0, vary one row extension by a character trivial on H0 but nontrivial on h. If the column belonged to W_E(I) for both tests, subtracting would give a coordinate basis vector in W_E(I), contrary to its scalar diagonal stabilizer (the projection onto that coordinate would stabilize it). This extension-variation argument applies to all later tests too.

A noninvolution high direction has at least three distinct row ratios. Two different such directions in cyclic H0 cannot have diagonally equivalent spans under the four consecutive rows. Indeed the pair annihilator is spanned by the coefficient vectors of P(Z)=(Z-1)(Z-z) and Z*P(Z), z=chi(t). Its three coefficients are nonzero when z is not -1. Comparing the overlapping length-three windows under an invertible diagonal equivalence to the pair with ratio w gives geometric diagonal multipliers (the middle two ratios must agree, hence all consecutive diagonal ratios coincide). This maps the unordered root pair to a scalar multiple of the other, so w=z or z^{-1}. An involution direction has only two distinct row ratios, and is inequivalent. Thus any noninvolution high anchor satisfies the criterion of Section 3. If both inputs are transversals use cap-one; if one is transversal also cap-one suffices.

## 5. All remaining aperiodic three-point shapes: test families

Write I={0,u,v}, H0=<u,v>, Delta={u,v,u-v}.

### 5.1 No involution difference

First assume none of Delta has order two. Except when H0 is C4 x C4 with u,v its two independent generators, there is a character chi of H0 with chi(2t) not equal to 1 for every t in Delta. Indeed otherwise the dual group is covered by the three proper kernels of evaluation on 2u,2v,2(u-v). A union of three proper subgroups can cover a group only when all three have index two and their common intersection has index four: the cover is irredundant (two proper subgroups cannot cover); pairwise intersections must coincide, because adding a point exclusive to the third subgroup to a point in the first two but not the third contradicts the cover. For elements outside the common intersection in two different subgroups their sum belongs to the third; fixing one such element shows all exclusive elements of either subgroup are in one coset of the common intersection. Thus the quotient has four elements, with three index-two subgroups. Applied to the three kernels, 2u,2v are independent involutions. It follows u,v have order four and generate C4 x C4: doubling a relation forces both coefficients even, then independence of the doubles forces both divisible by four.

In the nonexceptional case use base rows E0=(1,chi,chi^2), and for each other character theta of H0 add theta as fourth row. For each t in Delta, the three base values are distinct (chi(t) is neither 1 nor -1). Thus all triples of rows are noncollinear by the unit-torus criterion, and the tests satisfy (i). If h in H0 satisfies the span test for every theta, the expression coefficients determined by the three independent base rows must work on every character of H0. Character orthogonality then implies h in I. The extension-variation argument of Section 4 gives (ii) on H.

All directions have scalar two-point diagonal stabilizer. Suppose two directions t,t' pass every diagonal-equivalence test. The three distinct base values fix a unique projectivity f, and every added theta must satisfy theta(t')=f(theta(t)). This includes all characters (the base rows already satisfy it). Hence the annihilators of t,t' are equal, since f(1)=1 and f is one-to-one. Thus <t>=<t'>, so t'=b*t with b a unit modulo n=ord(t). If 2<=b<=n-2, the projectivity would satisfy z^b(c+d*z)=a+e*z on every n-th root z. The four exponents b,b+1,0,1 are distinct modulo n, forcing all coefficients zero by character independence, impossible. Therefore b=±1 modulo n. This proves direction separation for every anchor.

For the exceptional C4 x C4, identify u=(1,0),v=(0,1) and choose the four dual rows (0,0),(0,1),(1,0),(2,2). All three-row minors are nonzero by the unit-torus criterion: for u, v, u-v respectively the row exponents mod 4 are (0,0,1,2), (0,1,0,2), (0,-1,1,0). Their equality partitions differ and each has three distinct values, giving direction separation and scalar pair stabilizers. On H0 write x=i^a,y=i^b for a point (a,b). The span condition is

    x^2*y^2 = 1+(1+i)*(x+y-2).

If the left side is 1 then x+y=2, so x=y=1. If it is -1 then x+y=1+i, so {x,y}={1,i} among fourth roots. Precisely I remains. Independent row extensions give (ii) outside H0.

### 5.2 Exactly one involution difference

Translate I so the involution difference is t and I={0,t,u}. If t is in <u>, H0 is cyclic and Section 4 applies. Otherwise H0=<t> x <u>=C2 x C_n, n>=3. Its character rows may be written (epsilon,z) with epsilon=±1, z an n-th root (values on t,u). The projective point is (1,epsilon,z); values on u-t are epsilon*z.

We construct tests where the two signs each occur twice, and both u,u-t have at least three distinct row values; no row triple is collinear by the unit-torus criterion. Take alpha a primitive n-th root. For the first base of three rows choose
- if n is odd: (+,1),(+,alpha),(-,alpha^2);
- if n is even: (+,1),(+,-1),(-,alpha).
The u and u-t values on this base are each distinct. Add every other negative row separately. This spans all constraints on negative rows, with fixed expression coefficients determined by the base. For a second base use (+,1) and two negative rows with z distinct and outside {1} for odd n, outside {1,-1} for even n; such two exist. This base has distinct values on u,u-t and is independent on I. All its constraints are already known. Add every other positive row separately. Thus all character constraints are determined, so (ii) holds in H0 by orthogonality, and outside by extension variation.

Include also the rows (+,1),(+,alpha),(-,1),(-,alpha^2). They meet all the test conditions and distinguish directions u and u-t by the equality of the first and third ratios for u, but not for u-t. The involution t always has only two ratios. Thus a noninvolution high anchor satisfies Section 3. All these tests may use arbitrary independent extensions to G.

### 5.3 Three involution differences

Then H0=C2 x C2. Use all four characters of H0, extended independently. Every three-row minor of I is nonzero (each nonzero difference takes two plus and two minus signs, or use the unit-torus criterion), and full character independence gives (ii) in H0, then extension variation outside. The high pair directions are the three nonzero involutions; diagonal equivalence of their spans requires equality of the two-block row partitions determined by the signs of that direction, so different directions are never equivalent.

If at least two directions occur among high input fibres, the following replaces the scalar-anchor argument. Split each second upper level into three direction-specific sets (allow empty ones). For each E no K_E-coset can contain high labels of two different directions in the same input, by the saturated rank-two unit equivalence. Therefore their saturated supports remain disjoint, and the saturation gaps of the refined family are unchanged. Total holes increase by 4q, from 4q-s to 8q-s, so every K_E and K0 is still critical (with ell=8).

Choose two occupied high K0-cosets with different directions, possibly from different inputs. Their two holes counts sum to <=k0-s<k0, where k0=|K0|, so one of these high subsets has more than k0/2 labels. Call its direction t and the other u. Every k in K0 is a difference of two high labels in the dense t-coset. For any difference k of two high labels of direction u in the other chosen coset, choose actual lifts g_t,g_u translating the corresponding pairs, of label difference k. For each E the homogeneous unit of grade k maps the two respective high spaces. Dividing by v_{g_t} leaves a diagonal multiplier constant on the t-sign blocks; dividing by v_{g_u} leaves one constant on the u-sign blocks. (For a two-point involution pair its span is precisely the two-block-constant space after removing the basepoint evaluation.) Thus the row vector v_{g_t-g_u}, whose label is zero, is a pointwise product of units constant on the two respective partitions. On the four rows, viewed as the 2-by-2 grid of t,u signs, its opposite-corner products agree. Varying any one row extension by a character trivial on H0 forces every such character to take value 1 on g_t-g_u. Hence g_t-g_u belongs to H0. Because t,u form its basis, choose g congruent to g_t modulo <t> and to g_u modulo <u>. Relative to v_g, the homogeneous unit lies in both diagonal two-block algebras, whose intersection is scalar. Thus g belongs to L, and k belongs to P.

It follows that the high labels of direction u in the chosen K0-coset lie in a single P-coset. Refinement of the critical family gives P critical. After saturating A,B by L, every high original fibre remains unchanged, and the dense t-subset still represents every k. For the updated direction-refined family the same K_E-coset disjointness and criticality hold, and the preceding proof covers any new u-high label in the chosen coset. Thus P is critical again, completing (W).

## 6. The remaining single-involution high direction

The only case not treated above for aperiodic I is d=3 and all high fibres have one common involutive direction t (if either high set is empty, the cap-one theorem suffices). The tests of Sections 4--5 already forced actual input sizes <=2 under a strict deficit. Put P0=<t> of order 2, and use bars for quotient by P0. Each input fibre is a singleton or a full pair along P0, so Abar,Bbar are full transversals over Q (not assumed negatives or periodic). Write A_hi,B_hi for their high subgraphs, ell_A=q-|A_hi|, ell_B=q-|B_hi|. Put Y={y:|D_y|=3}. The strict deficit is s=|Y|-ell_A-ell_B>=2. In particular at least one high graph has more than q/2 labels.

The projected sumsets F_A=A_hi+Bbar, F_B=Abar+B_hi are full projecting, and every point of either lifts to a full P0-coset of D. At a size-three output label there can be only one such point, so both F_A and F_B are singleton there. Apply the all-cap certificate at c=1 to A_hi+Bbar. Its strict deficit is

    s_A=|A_hi|+q-C_2(F_A)>=|Y|-ell_A>=ell_B+2.

It gives L_A with projection P_A of order p_A>=s_A, exact equivalence of occupied Bbar cosets with label cosets, and |A_hi+L_A|-|A_hi|<=p_A-s_A<p_A. Since A_hi is a nonempty transversal, an occupied L_A-coset contains at most p_A original points. If L_A has nontrivial vertical kernel its gap is >=|L_A|-p_A>=p_A, impossible. Thus L_A projects injectively. Nor can A_hi+L_A have two different occupied L_A-cosets above one P_A-coset: there would be at least 2p_A saturated points and at most p_A original ones, again a gap >=p_A. Hence the saturation A_hi+L_A is a transversal. Exact Bbar-coset equivalence with full projection and injective L_A implies Bbar+L_A=Bbar.

Symmetrically obtain L_B projecting injectively to P_B of order p_B>=ell_A+2, with B_hi+L_B a transversal and Abar+L_B=Abar.

The two actual lifts agree on P_A intersect P_B. Indeed for any common label difference k, the side with >q/2 high labels contains two high points of that difference. If it is A, their actual difference is the unique L_A lift because A_hi+L_A is a transversal, and is the unique L_B lift because Abar is L_B-periodic. If it is B, interchange the roles.

We now show Abar is also L_A-periodic. For any x and k in P_A, if k is in P_B, the lifts agree and the assertion follows from Abar's L_B-periodicity. Otherwise x and x+k belong to different P_B-cosets. Among all p_B shifts by P_B, at most ell_A are bad for having both shifted labels high (the two cosets are disjoint, so the total number of missing high labels in them is <=ell_A). Choose a common shift making both high. Their actual difference is the L_A lift because A_hi+L_A is a transversal. Undoing the L_B shift leaves the difference unchanged by L_B-periodicity of Abar. Thus all differences of label k in Abar equal the L_A lift.

Both full graphs are now L_A-periodic. Since p_A>ell_B, every L_A-coset of Bbar contains a high B point. Shift any representation of a point in Abar+Bbar along this common actual period to make its B parent high. Therefore F_B=Abar+Bbar, and every projected point lifts to a full P0-coset of D. This makes D P0-periodic, contradiction.

All cases of (1) are proved. The proof does not require the kernel to be elementary, cyclic, split, or of bounded exponent.

## 7. Exact diagnostics and limits

[FullTwoCap25.cpp](../sims/FullTwoCap25.cpp) enumerates all independently normalized full-projection pairs on 13 cyclic, mixed and elementary group/kernel pairs of order at most 16. For all strict 2+2 cases it checks actual periodicity. Whenever a minimum of size 2 or 3 is aperiodic it checks cap rigidity (input fibre sizes <=2), and checks (W) in the applicable noninvolution/mixed-involution cases. The single-direction exception is tested for the scalar conclusion only. Compile g++ -std=c++17 -O3 -Wall -Wextra -Werror FullTwoCap25.cpp -o fulltwo; ./fulltwo (option 1..13 selects group). All PASS.

| G / H | Pairs | Strict | W checks |
|---|---:|---:|---:|
| C12 / C6 | 4,064,256 | 24 | 0 |
| C12 / C4 | 3,240,000 | 322 | 68 |
| C16 / C8 | 1,065,369,600 | 8 | 0 |
| C8 x C2 / C8 | 1,065,369,600 | 94 | 48 |
| C8 x C2 / C4 x C2 | 1,065,369,600 | 24 | 0 |
| C4 x C4 / C4 x C2 | 1,065,369,600 | 96 | 0 |
| C6 x C2 / C6 | 4,064,256 | 338 | 24 |
| C4 x C2^2 / C2^3 | 1,065,369,600 | 128 | 0 |
| C2^4 / C2^3 | 1,065,369,600 | 568 | 0 |
| C2^4 / C2^2 | 729,000,000 | 31,024 | 576 |
| C4 x C4 / C4 | 729,000,000 | 7,676 | 2,184 |
| C4 x C2^2 / C2^2 | 729,000,000 | 16,768 | 192 |
| C4 x C2^2 / C2^2 nonsplit | 729,000,000 | 12,144 | 192 |
| Total | 9,319,586,112 | 69,214 | 3,284 |

There are 960 explicitly checked mixed-involution witnesses among these. The single-involution contradiction is analytic; no strict example in these small full-projection groups exercised it. The tests overlap some earlier checkpoints and are not counts of distinct mathematical theorems. Independent review, external priority, and general partial-projection or arbitrary higher caps remain open. No original verified count change.
