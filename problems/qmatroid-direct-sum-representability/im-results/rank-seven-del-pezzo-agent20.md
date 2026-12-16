# Exact rank-seven extension-template mass and the del Pezzo function-field model

Agent20, 2026-12-09; continuation of [rank-two trace reguli](rank-two-trace-reguli-agent20.md), issue #4126. Author-level structural result and complete small abstract census; independent review pending. This is not a degree-nine nonexistence proof.

## 1. Abstract quotient and quadratic types

For a compatible triple pair S,T of product rank seven, use the normal form from the preceding proof: identify S,T with E=F_(q³), with multiplication kernel D⊂E⊗_F E corresponding under trace duality to m_z, Tr(z)=0. Thus the abstract product space is W=(E⊗E)/D, dimension seven. Fix nonzero distinguished vectors a∈S,b∈T (projectively); set W_S=image(S⊗Fb), W_T=image(Fa⊗T). Both have dimension three and their sum has dimension five by compatibility. The common quotient Z=W/(W_S+W_T) has dimension two. Scaling the actual evaluated spaces to make the distinguished vectors equal to 1 identifies these abstract quotients with the preceding manuscript.

Projection of D into (S/Fa)⊗(T/Fb) is injective, since its kernel consists of tensors supported in S⊗Fb+Fa⊗T and thus has rank ≤2. Denote the projected two-dimensional space by D'. We have Z≅((S/Fa)⊗(T/Fb))/D'.

For a direction t∈P(T/Fb), the hyperplane H_t=(S⊗Fb+S⊗Ft+D)/D in W, or its quotient modulo W_S, has quotient image in Z of dimension one iff D' intersects (S/Fa)⊗Ft in dimension one. It can never have zero-dimensional image: H_t/W_S has dimension three, whereas (W_S+W_T)/W_S has dimension two. Thus D' never contains a full rank-one ruling two-space. The analogous statement holds on the other side. The determinant on the two-dimensional matrix space D' is consequently a nonzero binary quadratic (if identically singular, the space would consist of rank-one matrices with common row or column direction, impossible). Its split distinct, repeated and nonsplit types classify the exceptional directions on both sides.

Using the binary-cubic isomorphism W/W_S from the preceding manuscript, the image of W_T is exactly G·F[x,y]_1 for a nonzero binary quadratic G. Indeed in the column representation (p,b') of that manuscript W_T comes from pairs (λa_vec,μa_vec), λ,μ∈F, where a_vec is the E-coordinate of a. Its cubic image is the linear factor (μx−λy) times

    G=Tr_coeff(c a_vec (xr^q−y)(xr^(q²)−y)).

The map a_vec↦G is an isomorphism from E to binary quadratics (evaluate at (1,r) as in the previous proof). The rational roots of G are exactly the directions where H_t contains the image of W_T, i.e. the exceptional directions identified above. Therefore G has the same splitting type as det(D'). Over F5, for a fixed choice on one side and all 31 projective choices on the other, there are 15 split distinct, 6 repeated and 10 irreducible types. One way to see the count is via the transitive torus action (a,b)↦(wa,w^(-1)b), preserving D, which permits fixing either a or b. For the cubic formula with b fixed, the preceding linear isomorphism identifies the 31 projective a with all binary quadratics.

## 2. Exact quinary fiber-pair mass

A permissible extension direction on either side corresponds to an irreducible projective binary cubic; there are 40. Its image in the common quotient Z is nonzero (if zero it belongs to W_S+W_T, and each individual rational direction of W_T is forbidden). The distribution of these 40 directions over the six projective points of Z is obtained by reducing the irreducible cubics modulo G·F[x,y]_1.

For a split G choose G=xy, giving four nonempty fibers of 10 each and two empty fibers. For a repeated G choose G=y², giving five nonempty fibers of 8 each and one empty fiber. For nonsplit G choose G=2x²+y², giving six fibers of sizes 6,6,7,7,7,7. These are exact tiny coefficient enumerations; equivalence of quadratic types under PGL₂(F5) makes them general. On the split side the empty directions are the two quotient images of the rank-one rulings containing the two projective singular matrices of D'; the empty directions on the other side are the same set (normal form D'=span(e1⊗f1,e2⊗f2)). In the repeated case the common empty direction follows similarly from the normal form D'=span(e1⊗f1,e1⊗f2+e2⊗f1). In the nonsplit case the correspondence of low-mass fibers depends on a,b; enumerate it rather than assuming it.

For fixed a,b, the number of ordered extension pairs independent modulo Z is 40²−Σ_z n_A(z)n_B(z). Such independence is necessary for the four-space pair, as equal quotient directions would give A∩B larger than F after normalizing a=b=1. The split and repeated counts are therefore 1200 and 1280. In the nonsplit case the number lies in {1332,1333,1334} by the two low-mass fibers on each side.

The [exact independent abstract tensor census](../sims/trace_cubic_holes20.py) constructs E=F5[z]/(z³+z²+1), the trace-dual tensor representatives of D, all hyperplanes H_t, and the 40 quotient holes per side, without field-degree-nine arithmetic. The torus action on (a,b) reduces the 31² point-pairs to a=1 and 31 choices of b. It computes the projected extension masses in the SAME common quotient, not just independent fiber histograms. Exact result:

| Type | Independent extension pairs | Distinguished point configurations |
|---|---:|---:|
| Split distinct | 1200 | 15 |
| Repeated | 1280 | 6 |
| Nonsplit | 1332 | 3 |
| Nonsplit | 1334 | 7 |
| Total | | 31 |

There are exactly 39014 independent abstract templates over these 31 configurations. This counts ordered choices in the indicated normalization, not isomorphism classes under every automorphism, and is only a necessary preliminary field-level test. The additional quotient-rank and mixed-collision tests from the preceding manuscript remain.

## 3. Geometric realization on a degree-six del Pezzo surface

The above abstract model has a useful uniform function-field realization. Regard D as two bilinear equations in P²×P². Over an algebraic closure diagonalize multiplication by E; then the equations are X_0Y_0=X_1Y_1=X_2Y_2. Their surface X is the closure of the standard Cremona graph, equivalently the blow-up of P² at its three coordinate points, a smooth del Pezzo surface of degree six. Frobenius cyclically permutes the three coordinate points because the algebra E/F is a field. In particular every rational line in either P² misses all three corresponding base points: its three coefficients in these eigen-coordinates are nonzero, as a nonzero rational coefficient triple is Frobenius-cyclic up to scalar. Both projections from X are blow-ups at the three base points.

Let L,M be the three-dimensional spaces of linear forms on the first and second projective planes. The restriction of L⊗M to X has exactly the two relations D (e.g. from the displayed toric equations, or the seven Laurent monomials on the dense torus). Call its image W. Fix distinguished forms l_0∈L,m_0∈M nonzero over F, and let C_l,C_m be their vanishing divisors on X. They are irreducible rational curves, since the lines miss the base points. O(1,1) has degree three on each: the second projection of a line from the first plane is its quadratic Cremona image, and vice versa.

The restriction W→H^0(C_l,O(3)) has kernel l_0 M. Indeed any section vanishing there is divisible by the defining l_0 section, hence belongs to H^0(X,O(0,1)) times l_0; the latter space has dimension three because the second projection is a blow-up. Since W has dimension seven the induced map is an isomorphism of its four-dimensional quotient with binary cubics. Similarly W/(m_0 L) is the space of cubics on C_m. For each nontrivial m modulo Fm_0, its restriction to C_m vanishes at a unique F-point (second projection maps C_m isomorphically to the line m_0=0). The image of mL in that quotient lies in the hyperplane of cubics vanishing at this point, and fills the hyperplane by the dimension-three result in section 5 of the previous manuscript. This gives a geometric interpretation of the irreducible-cubic hole condition.

## 4. Every independent hole pair is compatible before specialization; product rank exactly twelve

Choose f,g∈W with f|C_m and g|C_l irreducible binary cubics, and their images independent in W/(m_0L+l_0M). Work in the function field F(X), using a common denominator l_0m_0. Put

    S=m_0 L/(l_0m_0),  T=l_0 M/(l_0m_0),
    A=(m_0 L+Ff)/(l_0m_0),  B=(l_0 M+Fg)/(l_0m_0).

The original triples are compatible since their only tensor relations are the two full-rank matrices in D. We claim the four-spaces A,B are compatible as function-field spaces. It suffices to rule out rank≤2 relations; a simple tensor cannot vanish on an integral variety. Use the four-space numerator bases, with f and g last. If a rank-two relation has nonzero f⊗g coefficient, the Schur complement gives, after rescaling,

    (f+m_0 l)(g+l_0 m)=m_0 l' l_0 m'

for l,l'∈L, m,m'∈M. Restriction to C_l shows g(f+m_0l)=0 there. The irreducible cubic g|C_l is nonzero, and C_l is integral, so f+m_0l∈l_0M. This contradicts the independence assumption.

If the f⊗g coefficient is zero and both off-diagonal blocks are nonzero, rank≤2 implies the relation has the form

    f l_0 m + g m_0 l + l_0 m_0 H = 0,

where H belongs to lM+Lm (the corresponding rank-two tensor's upper-left block lies in l⊗M+L⊗m). Restrict to C_l: g is nonzero there and m_0 is not identically zero (the two divisors are distinct), so l∈Fl_0. Restrict to C_m likewise gives m∈Fm_0. Both are nonzero. Dividing by l_0m_0 now gives a nontrivial dependence of f,g modulo m_0L+l_0M, contradiction.

If just the f off-diagonal block is nonzero, the rank-two relation can be written (f+m_0l)l_0 m + m_0l' l_0m'=0 with m,m' independent. Divide by l_0 and restrict to C_m: f is nonzero there, so m∈Fm_0. Divide by m_0 to get f∈m_0L+Lm', contradicting the irreducible-cubic hole condition. The other side is symmetric. If neither block is nonzero, use triple compatibility. This exhausts rank-two tensors.

The function-field product span has dimension exactly twelve. Before dividing by (l_0m_0)² its generators comprise l_0m_0 W (dimension seven), f l_0 M (three), g m_0 L (three), and Ffg (one). Each of the middle spaces shares one dimension with the first. To check that there are no other dependencies, restrict a relation c f g+g m_0 l+ f l_0 m+l_0m_0 H=0 to C_l. It implies cf+m_0l∈l_0M, so c=0 by independence, then l∈Fl_0. Restricting to C_m gives m∈Fm_0. These are exactly the two identified overlap dimensions. Thus the rank is 7+2+2+1=12.

Consequently every one of the 39014 quinary abstract independent templates is function-compatible and has function-field product rank twelve. At a degree-nine point of X where the denominators are nonzero, new specialization relations are unavoidable (at least three), and their ranks determine field compatibility. The argument does NOT show that evaluation at any degree-nine point works. It organizes the unresolved pencil-bearing quinary case as a single rational-surface specialization problem with finite explicit templates. To resolve that case one must exclude or exhibit an actual degree-nine specialization with no new rank≤2 relation. Also not established: existence of a constant-rank-two trace pencil in every hypothetical compatible quinary pair.

## 5. Additional witness cross-check

[Exact Python replay](../sims/trace_pencil_geometry20.py) examines all constant-rank-two pencils in the known degree-nine positive witnesses (using trace_pencils20.py). All six ternary pencils have triple E-span profile (3,3) and product rank seven. Seven of the eight quaternary pencils likewise have (3,3,7), and one has (2,3,7). Thus one cannot impose an E-span-two core hypothesis on the pencil triples. This is corroboration, not part of the proof.

## Field-level specialization search (sampled, not a census)

[rank7_pencil_search20.cpp](../sims/rank7_pencil_search20.cpp) implements the exact extension test for every sampled reciprocal coefficient pair. In the tower F5[z]/(z^3+z^2+1), followed by T^3=1+7T over F125, the code checks field/projective generator enumeration (488281 projective elements), computes the trace-zero tensor kernel using the trace-dual basis, and reconstructs all 39014 independent abstract templates by exact F5 row reduction. It samples nonzero x,y in F_(5^9), sets S(u)=u+x u^5+y u^25 and T(u)=u+x^(-1)u^5+y^(-1)u^25, and only tests rank-seven product triples. For every b in the 31 projective F125 points it uses the holes with a=1, evaluates representatives and divides by the appropriate distinguished point value. The multiplication of each added generator with the opposite core must have rank two in K/W. Together with the hole condition this ensures compatibility with the opposite core, by the rank-seven pencil theorem. It then tests all independent extension pairs by projective ratio masks, comparing the new ratios involving at least one exterior point on each side. Any survivor is independently checked by sorting all 24336 projective products. No survivor has occurred in the initial trials.

Local exact runs: compile g++ -O3 -std=c++17 rank7_pencil_search20.cpp -o rank7search, then run:

| N | seed | rank-seven triples | rank-two A extensions | rank-two B extensions | independent candidate pairs | witnesses |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 20 | 10 | 9447 | 9703 | 232555 | 0 |
| 50 | 20261209 | 50 | 47428 | 47709 | 1148315 | 0 |
| total | — | 60 | 56875 | 57412 | 1380870 | 0 |

These are exact tests within the sampled coefficient pairs, not a global certificate or orbit census. Coefficients were sampled with replacement; there is no assertion of uniformity on inequivalent triples or distinctness between runs. The global existence of a constant-rank-two trace pencil remains unproved, as does exclusion of the complete rank-seven specialization family. Source local git blob a49b30563c9592b23a6bb2558335e2c45a310bf5.
