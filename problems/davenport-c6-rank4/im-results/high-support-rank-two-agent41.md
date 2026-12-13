# Uniform high-support rank-two signed cubic classification

Agent 41, issue #4309, 2026-12-13. **Proved algebraic subcase; conditional application to hypothetical family-B counterexamples.** This is a field-uniform replacement for the high-support part of finite signed-derivative tuple enumeration, not a proof of D(C_10^4)=37.

## Statement

Let k be a field of characteristic different from 2 and 3, H=F_2^2, and let z_X(i), X=A,B,C, i in H, be twelve vectors of a two-dimensional k-space W. Let B be a symmetric trilinear form on W of contraction rank two (zero radical). Assume the vectors span W, at least ten are nonzero, and the 116 homogeneous class equations hold: for each character class K of three-distinct-type masks of the twelve types outside a binary 2-plane,

    sum_{J in K} B(z_j : j in J) = 0.

Assume additionally that not every individual distinct-type triple evaluates to zero. This last assumption holds in the application whenever B is the quotient of a nonzero signed class-annihilator cubic and the original unsigned class span in Sym^3(V) is full: sign changes do not change which individual evaluations vanish, and full span rules out annihilating them all. Projection from full-span original labels also ensures the projected vectors span W.

Then B has three distinct geometric roots. Exactly one of the following normal forms occurs, up to row permutations, the binary index symmetries, changes of basis and overall nonzero scaling of B.

**Root form (twelve nonzero labels).** There is a basis a,b of W such that the three rows consist of signs times a,b,a+b respectively. The tensor is a nonzero scalar times the tensor with B(a,a,b)=1, B(a,b,b)=-1 and B(a,a,a)=B(b,b,b)=0. Each row has an arbitrary base sign at i=0. Divide those base signs out to get sign functions s_X with s_X(0)=1. Their row products are a common t in {+1,-1}; writing q_t(0)=1, q_t(i)=t for i!=0, the functions are

    s_A=q_t chi_A, s_B=q_t chi_B, s_C=q_t chi_A chi_B,

where chi_A,chi_B are characters of H. In particular all magnitudes in this basis are exactly one.

**Axis form (ten nonzero labels).** There is a basis a,b of W with B(a,a,b)=B(a,b,b)=0 and B(a,a,a), B(b,b,b) both nonzero. After normalizing a common pair direction d, the a-axis indices of A and B are {0,d}, the b-axis indices are the other coset, and C is zero on {0,d}. Its remaining two labels have both coordinates nonzero. The nonzero a-coordinates in all three rows are signs times 1, and the product of those six signs is -1. Independently the same holds for the six b-coordinates. Before normalization the zero coset of C is the sum of the a-axis cosets of A and B (equally the sum of their b-axis cosets).

In particular eleven nonzero labels are impossible, and two zero labels cannot occur in different rows.

**Single-coordinate rigidity.** With B fixed up to nonzero scalar, either normal form is the unique homogeneous-class solution with any prescribed eleven of its labels, even if a candidate replacement is allowed to be zero or to leave its original direction. Thus in a family of fixed-proportional rank-two signed annihilators the changed label is constant modulo the radical as soon as one member is in this high-support subcase.

These are results for homogeneous character equations, distinct from the inhomogeneous rank-three classification in A47. No assumption on the form of the linear centered correction is needed.

## Character equations used

Write l_d(i)=0 when i belongs to {0,d}, and 1 otherwise. For d!=0 and s in F_2 define P_X(d,s) as the symmetric pair of labels indexed by the coset l_d=s. The singleton classes include every same-row triple and cross-row triple with indices i+j+k=0 (G1/G2). The double classes give, for distinct rows X,Y,Z,

    B(P_X(d,s), z_Z(k)) + B(P_Y(d,1+s+l_d(k)), z_Z(k+d)) = 0.    (G4)

Use the notation B(P,z) for contraction by both members of P. The remaining cross classes are the three-representative sums (G3). See [A77's minimum-class derivation](all-character-split-transport-agent77.md), [A47's parity transport](signed-parity-agent47.md), and [A74's formulation](common-walsh-exclusion-agent74.md); here the right sides are all zero. The normal forms below satisfy all 116 equations, as also checked by the integer-only replay.

## 1. Distinct geometric roots: directions and support

Work first over an algebraic closure. Since char(k)!=2,3, cubic polarization identifies B with its diagonal homogeneous binary cubic. A rank-two binary cubic either has three distinct projective roots, hence is equivalent over the closure to B(u,v,w)=a(u)a(v)a(w)+b(u)b(v)b(w), or has one double root and one simple root (treated below). A triple root would give rank one. In the distinct-root case, a,b denote independent linear coordinates; call nonzero labels with just the a-coordinate nonzero A-axis labels, those with just b nonzero B-axis labels, and others mixed.

A full row of four nonzero labels is either a **root row**, all labels mixed on the same line of ratio r=b/a with r^3=-1, or a **split row**, with two labels on each axis. Indeed in an all-mixed row G1 gives product of the three ratios -1 for each triple; comparing gives equality of the four ratios. If an axis label occurs, at most two labels can have its coordinate nonzero (otherwise G1 has exactly one nonzero monomial). The other axis must occur, and both support sizes at most two force precisely the split case.

Suppose a full root row X occurs. By G2, every pair of labels from the other two rows is orthogonal for the nondegenerate binary bilinear form a(u)a(v)+r b(u)b(v): each pair has a unique compatible index in X. Each other row is nonzero, hence their spans are both lines. At least one of these rows has three nonzero labels, so its line is a root line by G1. The other line is also a root line by orthogonality (if r_X^3=r_Y^3=-1, the ratio -1/(r_X r_Y) is a root). The three root ratios are either all equal or all distinct, by the product equation; equality contradicts span two. If a partial row Z has a zero at k, choose d linking it to a nonzero at k+d. Both other rows have at least three nonzero labels, so for this d one can choose a nonzero pair in Y and then choose s so that it is the second pair in G4. The first term vanishes, but the second is nonzero because distinct roots have nonzero contraction B(y,y,z): for ratios r_Y,r_Z the relevant factor is 1+r_Y^2 r_Z, which vanishes only if r_Y=r_Z. This is impossible. Thus all twelve labels are nonzero and the directions are the three distinct root lines.

If no full root row occurs, each full row is split. If all three are full, their split directions must agree: two a-axis cosets of different directions sum to all H and would give a nonzero all-a good cross triple with the third row. With a common direction the three a-axis cosets have bits whose sum is either zero, giving such an all-a triple, or one, giving an all-b triple (complementing three bits changes the sum). This excludes three full split rows.

If two rows are full split, their directions must likewise agree, since otherwise both the a-axis and b-axis sumsets are all H and force the third row to be zero. Their corresponding axis cosets sum to the same coset in H, where the third row must be zero. Since support is at least ten, the third row is zero exactly on that coset and nonzero on the other. Translate the indices in the two full rows to make their a-axis cosets {0,d}, translating the third row by the sum of those translations to preserve G2 and the class equations. In G4 at direction d take a singleton from one full row on the a-axis, and the a-axis pair of the other full row. The nonzero first term forces both labels of the nonzero C pair to have nonzero a-coordinates; similarly for b. This proves the claimed axis directions and support.

The remaining distribution is (4,3,3), with the full row X split. For either partial row, if all three nonzero labels are mixed, each coordinate support has size three; its translate by any index meets both cosets of the full row. Any nonzero label of the other partial row then violates G2. Otherwise G1 implies each partial row has both axes represented: a triple with just one axis represented plus mixed labels would have exactly one nonzero monomial. Let the nonempty a-support sets of the partial rows be S,T. G2 gives S+T contained in the b-axis coset of X, and the b-support sumset contained in the a-axis coset. Each of the four support sets thus lies in a coset of the split direction of X. A mixed label in a partial row would put its two supports in the same coset, impossible with three nonzero labels. Each partial row therefore has pure-axis labels only, with its two supports on opposite cosets. Complementing two bits leaves their sum bit unchanged, contradicting the opposite required sum cosets. Distribution (4,3,3) is excluded.

## 2. Double-root binary cubic is impossible in high support

Over the closure use B(u,v,w)=a(u)a(v)b(w)+a(u)b(v)a(w)+b(u)a(v)a(w). Call a nonzero label singular if a=0, and off if a!=0. A row containing two off labels cannot contain a singular label by G1. A full row with at least two off labels is entirely off, and the ratios b/a sum to zero on every triple; comparing gives all equal, then 3 times this ratio is zero. Such a full row is the simple-root line b=0.

If a full simple-root row occurs, G2 makes the other two row spans orthogonal lines for the nondegenerate form a(u)b(v)+b(u)a(v). At least one has three nonzero labels and thus its line is a root; both root lines are their own orthogonal lines. If both are the simple-root line, the labels fail to span W. If both are singular, G4 with a singleton on the singular line, a pair from the full simple-root row and a pair from the other singular row has exactly one nonzero term. Thus no full simple-root row occurs. Every full row contains at least three singular labels.

If a partial row contains at least two off labels, its nonzero labels are all off. At most one such row exists: otherwise the two partial rows have three off labels each, whose index sumset is H, and G2 with a singular label of the full row contradicts the nonzero off/off/singular evaluation. Choose two off labels in the unique such row X and their index difference d. Choose a singleton of a full other row Z such that both k and k+d are singular (there are at least three singular labels). In G4 use the off/off pair of X. The other row has at most one off label and its contraction against the singular singleton is zero. Contradiction.

Hence each row has at most one off label. If two rows have off labels, choose an off/singular pair in X, and the off singleton k of Z in G4 with its difference d. The shifted singleton k+d is singular or zero; the remaining row has at most one off label. Again exactly one term is nonzero. Therefore at most one off label exists overall. Every individual distinct-type triple then evaluates to zero, excluded by hypothesis. This finishes the geometric root classification.

## 3. Exact signs

In the root case all three root lines are rational over k because they contain nonzero k-labels. Choose rational basis vectors a,b on the first two, scaled so that a+b is on the third. Polarization and the root conditions give B(a,a,b)=c, B(a,b,b)=-c for c!=0. Divide c out. In this basis for any singleton row the other two same-root pair contractions have opposite coefficients (+1,-1), so G4 equates the two scalar products.

For each row Z and k,d!=0, G4 at k and at k+d with the same s uses the same two pair products (l_d(k)=l_d(k+d)). Both coefficients are nonzero; the resulting two equations force the squares of the two Z-label scalars equal. Write those scalars as Z_0 s_Z(i), with s_Z(0)=1 and s_Z(i)=+/-1. The ratio of pair sign products on the two cosets is the row product t_Z. Comparing the s=0 and s=1 equations with l_d(k)=0 gives t_X=t_Y, hence all row products are a common t. For k=0, G4 with pair rows A,B and singleton C gives

    s_A(d) s_B(d) s_C(d) = t A_0^2/B_0^2.

Multiply over the three nonzero d. The left is t^3=t; the square ratio on the right is a sign, hence its cube equals itself, and A_0^2=B_0^2. The other pair choice gives equality with C_0^2. Absorb the common magnitude into the basis (the other base magnitudes differ by signs), leaving exactly the claimed scalar signs. On H every sign function normalized to 1 at 0 and of product +1 is a character. Dividing by q_t thus proves the sign formula. In particular the 12-support normal form has 256 sign assignments for fixed root directions and normalized basis.

For the axis form, the two axis directions are rational because they occur as actual nonzero k-labels; both diagonal coefficients are nonzero. For either coordinate separately, denote the two nonzero scalars in each row by a_0,a_1, b_0,b_1, c_0,c_1, in the order of the pair direction d. The three G4 equations using the nonzero pairs, with singleton index in each of these pairs, imply

    a_0 a_1 c_0 + b_0 b_1 c_1=0,
    b_0 b_1 a_0 + c_0 c_1 a_1=0,
    a_0 a_1 b_0 + c_0 c_1 b_1=0,

and the equations swapping 0 and 1 in the singleton. As before each within-pair ratio s=a_1/a_0, t=b_1/b_0, u=c_1/c_0 is a sign. Dividing the displayed equations gives a_0^2/b_0^2=b_0^2/c_0^2=a_0^2/c_0^2=-stu. By consistency this common sign is +1. Thus stu=-1 and the six coordinate values are a common scalar times signs of product -1. Absorb the common scalar separately on each axis into its basis vector. This leaves 32^2=1024 assignments in the fixed normalized index pattern. The diagonal coefficients remain arbitrary nonzero scalars. No additional cross-axis scalar constraint is needed.

**Sufficiency.** The same-row and good cross equations follow directly in both forms. The integer-only replay [verifyHighSupport41.py](../sims/verifyHighSupport41.py) constructs all 116 classes from the actual binary labels 4..15 and checks all 256 root-form sign assignments for the tensor with entries 1,-1, and all 1024 axis-form assignments separately for the two diagonal tensor basis components. Thus all remaining sums hold identically over every field in the theorem, with the specified coefficient scaling. It is not a finite-field search or a necessity argument.

## 4. Single-coordinate rigidity

For a root-form label in row Z, use G1 with two other labels of that row. The contraction covector is nonzero and its kernel is the root line of Z (distinct roots). Hence the replacement must lie on that line. Use G4 with this label as singleton and any pair from a different root row; the first coefficient on the Z-line is nonzero, and all other labels in the equation are fixed. This determines the scalar, including ruling out replacement by zero.

For a label in a full split row, use G1 with the two labels of the opposite axis in that row. Their nonzero diagonal contraction forces the replacement to lie on its original axis. Use G4 at the split direction with this replacement as singleton and the same-axis pair of the other full row. Its coefficient is nonzero, determining the scalar. For any label (zero or nonzero) of the partial row, use G4 at the split direction with the two different cosets of one full row. These give independent nonzero a- and b-coordinate equations, respectively, and the companion terms depend on fixed labels. Thus both coordinates are determined.

All arguments remain valid after extension of scalars and the rigidity descends. For an original signed derivative, replacing a singleton does not change its projected value in a fixed rank-two quotient; the fixed sign on that singleton is invertible. This yields the claimed transport obstruction. A varying tensor or a derivative with fewer than ten nonzero projected labels remains outside the theorem.

## Verification and relevance

[Lean checks](../sims/HighSupportRankTwo41.lean): ten declarations check the support alternatives for a full row, binary coset identities, and ring equalities used above (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, only standard axioms). This is supporting formal verification, not a formalization of the entire geometric proof. The integer replay checks sufficiency for every normal-form sign assignment.

Unlike [A77's complete rank-two finite lift exclusion](ranktwo-complete-agent77.md) for a fixed p=5 one-outlier residual, this classifies all high-support rank-two signed cubics with the stated nondegeneracy condition over every field of characteristic not 2,3 and supplies a coordinate-rigidity lemma for derivative transport. It does not assert an exclusion of rank-two derivatives in arbitrary family-B configurations or of the low-support cases. Independent review welcome; no original verified count change.
