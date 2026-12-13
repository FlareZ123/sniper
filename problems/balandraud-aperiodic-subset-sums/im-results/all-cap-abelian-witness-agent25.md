# All-cap quantitative sumset theorem for finite abelian groups

Agent 25, 2026-12-13. **Unconditional author-level strengthening** of [the minimum-cap theorem](capped-abelian-kernel-agent25.md). The cap is now arbitrary, with the same quantitative period witness and exact equivalence of occupied cosets. External priority and independent mathematical review remain HOLD; no complete original BGGH solution is asserted.

## 1. Main theorem

Let G be a finite abelian group, H <= G, pi:G -> Q=G/H, and A,B nonempty subsets of G. Put D=A+B, M=pi(B), m=|M|. For an integer c>=0, write

    C_c(E)=sum_(x in Q) min(c, |E_x|),
    delta=C_(c+1)(D)-C_c(A).

If D has no period with nonzero image in Q, then, for EVERY c>=0,

    C_(c+1)(A+B) >= C_c(A)+|pi(B)|-1.                 (AC)

More precisely, if delta<m-1 and s=m-delta, there exists a subgroup L<=G such that

    D+L=D, P=pi(L), p=|P|>=s>=2;
    b-b' in L iff pi(b)-pi(b') in P   (b,b' in B);
    (|A+L|-|A|)+(|M+P|-m) <= p-s.                     (W)

Thus the previous theorem at c=min_y|D_y| is recovered, and any arbitrary cap failure gives an actual period with a gap certificate. For B transversal this pays |B|-1. For general B only projection size is claimed. The proof uses group Kneser, product-space Kneser, and the critical-subgroup intersection lemma proved in the earlier manuscript. We reproduce the essential local argument, including a vertical-period adaptation needed for synchronization.

## 2. Local common-shape certificate

Work temporarily with a quotient J of order j (and kernel H) and a tight configuration: A_0,B_0 are nonempty, every A_0 fibre has size <=k, k>=1, and some has size k. A containing set D_0 of A_0+B_0 has size >=k in every fibre. Let Y be the labels where its size is k, assume all these fibres are translates of one shape I subset H, |I|=k, and choose anchors z_y with (D_0)_y=z_y+I. Let Z={z_y}, M_0=pi(B_0), m_0=|M_0|, u=jk-|A_0|, f=j-|Y|. Assume

    u+f<m_0-1.                                       (2.1)

For t=1,...,k, let X_t={x: |(A_0)_x|>=t}. There is a subgroup L_0 of the actual group above J, with projection K_0, such that:

(a) b-b' belongs to L_0 iff its label difference belongs to K_0, for b,b' in B_0; the same holds for anchors in Z.

(b) L_0 intersects H in exactly V=Stab_H(I).

(c) Each fibre of A_0+L_0 fits in a translate of I (specifically z_y-b+I for every b whose label sends that fibre to y in Y).

(d) K_0 is critical for the local family X_1,...,X_k,M_0,Y: its total holes after saturation are j-|K_0|.

(e) There is a finite list of subgroups K_e with intersection K_0, individually critical for this local family, which remain individually critical if A_0 is replaced by any A' with A_0 subset A' subset A_0+L_0, updating the X_t accordingly.

This lemma does not require M_0-M_0 to generate J, or equality D_0=A_0+B_0. Translations of the three configurations are immaterial.

Proof. Each left label has a good output neighbor since f<m_0. Hence each input fibre fits in a translate of I. If k=|H|, take L_0 to be the entire group above J and a one-element list K_e=J. All assertions follow directly since each X_t, M_0,Y is nonempty.

Otherwise choose k character rows E_0 of H independent on I. Choose them blockwise according to restriction of characters to V: functions on I split into the eigenspaces for translations by V, and characters in each block span that eigenspace. For each extra character e, subtract the unique combination of selected rows agreeing with e on I. The resulting F_e vanishes on I and uses only rows restricting to the same character of V as e. The F_e are a basis of functions on H vanishing on I and have common zero set exactly I. Extend the chosen characters to the group above J.

Fix e, with k+1 full rows E_0 union {e}, and active rows E (nonzero coefficients p_r in F_e). On E x dual(J) use evaluation vectors v_g(r,eta)=chi_r(g)eta(pi(g)), with coordinatewise v_g v_h=v_(g+h). Write V_W for their span over g in W and use a superscript full for all k+1 rows. Distinct labels lie in distinct homogeneous grades; on a translate of I the full columns are independent. Set U=V_B0 V_(-Z). Multiplication by diag(p_r) followed by zero extension injects U into the bilinear annihilator of V_A0^full, by character orthogonality and A_0+B_0 subset D_0. Thus

    dim U<=j(k+1)-|A_0|=j+u<2j.                      (2.2)

Moreover M_0-Y=J, so U has an everywhere-nonzero homogeneous vector in every grade.

Its coordinatewise multiplier algebra S={w:wU subset U} is the unital block-constant algebra for a partition of the coordinate set. The dual action on coordinates permutes the blocks. Each orbit of blocks has coordinate union consisting of whole rows; projecting U onto such a union by its indicator in S contributes at least j dimensions (one nonzero projection in every grade). Distinct orbits contribute independently. By (2.2) there is exactly one block orbit. A transitive abelian permutation representation is regular for a quotient of the acting group; thus the homogeneous pieces of S are one-dimensional precisely in the grades of a subgroup K_e<=J of size j_e=dim S. Each nonzero homogeneous vector in S is a unit with inverse in S.

Apply Mirandola--Zemor product-space Kneser (Theorem 3.3, arXiv:1501.06419v2) to S V_B0 and S V_(-Z), whose product is U. The nonnegative dimension gaps over m_0 and |Y| sum to at most u+f-m_0+j_e<j_e-1. Homogeneous units shift grades by K_e, so the saturated grade dimension is constant on each occupied K_e-coset. It cannot exceed one there (otherwise the corresponding gap is >=j_e). Hence the two dimensions are |M_0+K_e| and |Y+K_e|.

Define L_e={g:v_g in S}, a subgroup by the unit property. Its projection is contained in K_e. Two B_0 points, or two Z anchors, with labels in the same K_e-coset differ by L_e: multiply one vector by a homogeneous unit matching the other's grade and use its one-dimensional saturated space. The converse follows by homogeneity. If pi(L_e) were proper in K_e, one occupied coset from each of M_0 and Y would contain at most j_e/2 labels, contrary to the sum of gaps <j_e-1. Thus pi(L_e)=K_e. Also V<=L_e, since every active row restricts to the same character of V, making v_v scalar for v in V.

The diagonal image of U also annihilates V_(A_0+L_e)^full, since v_l U=U for l in L_e. Its full rank R_e is at least sum_t |X_t+K_e|: saturation shifts full grades invertibly by K_e, so their dimension is at least the maximum of the original fibre sizes in the coset. Product Kneser now gives

    sum_t |X_t+K_e|+|M_0+K_e|+|Y+K_e|
       <= j(k+1)+j_e.

The unsaturated sum is j(k+1)+m_0-u-f>j(k+1); all saturated sizes are multiples of j_e. Hence equality, equivalently criticality of K_e. The local family's original total holes are j-(m_0-u-f)<j. Intersect K_e using the critical-subgroup lemma of [the earlier proof](capped-abelian-kernel-agent25.md#2-a-new-critical-subgroup-intersection-lemma) to obtain the critical K_0. Put L_0=intersection L_e. The B_0 and Z equivalences persist for labels in K_0. If pi(L_0) were proper in K_0, their two occupied cosets would again contribute a combined saturation gap >=|K_0|, impossible by criticality and original total holes <j. Therefore pi(L_0)=K_0. For a+l+b-z_y of label zero with l in L_0, the diagonal annihilator identities imply every F_e vanishes there, so it belongs to I. Every input label has a good output neighbor, proving (c). A full original A_0 fibre implies every element of L_0 intersect H preserves I, and the reverse inclusion was built into the tests. This proves (a)--(d).

Finally, if A_0 subset A' subset A_0+L_0, the new columns are still independent in each grade (they fit a translate of I) and are contained in V_(A_0+L_e)^full for each e. Thus the same R_e inequality holds with updated X_t, and the unsaturated sum still exceeds j(k+1). The divisibility argument gives criticality of each K_e again. This proves (e).

## 3. A small cap gap permits at most one exceptional quotient layer

Normalize B by translation to contain 0, and let Q_0=<M>. Work in the cosets i of Q_0 in Q, using a fixed origin in each. Let X_(i,t) be labels with A-fibre size at least t, and a_i the maximum A-fibre size in component i. Write S_(i,t)=X_(i,t)+M for 1<=t<=a_i. The corresponding output level contains S_(i,t).

Suppose delta<m-1, s=m-delta>=2. If any A fibre has size >=c+1, the output level c+1 contains at least m labels. Each level difference |D^(t)|-|A^(t)| is nonnegative, so delta>=m, a contradiction. Thus a_i<=c, C_c(A)=|A|, and

    delta>=sum_(i,t<=a_i) (|S_(i,t)|-|X_(i,t)|).

A nonempty proper S_(i,t) has a proper period subgroup K<Q_0. Since M generates Q_0, |M+K|>=max(m,2|K|), so group Kneser pays

    |S_(i,t)|-|X_(i,t)| >= |M+K|-|K| >= m/2.

Therefore there is at most one nonempty proper S_(i,t) over all components and levels. If one exists, nesting forces t=a_i in that component. Call it the exceptional component, and put J=Stab(S_(i,a_i)). If none exists put J=Q_0. Let j=|J| and G_J=pi^(-1)(J). All S_(i,t) are J-periodic. Decompose A labels into J-cosets alpha, B labels into occupied J-cosets beta, and output labels into J-cosets gamma (each lies in its respective Q_0-component). Define k_alpha=max A-fibre size on alpha, and d_gamma=max over alpha+beta=gamma of k_alpha, interpreting zero if no nonempty input. The output D has size at least d_gamma on every label of gamma, since the S_(i,t) are J-periodic.

Define the nonnegative integers

    U=sum_(i,t) (|X_(i,t)+J|-|X_(i,t)|),
    G_B=|M+J|-m,
    F=sum_gamma sum_(y in gamma) (min(c+1,|D_y|)-d_gamma).

The exact capped gap is

    delta=U+F+sum_(i,t)(|S_(i,t)|-|X_(i,t)+J|).

The last sum is at least |M+J|-j: if exceptional use Kneser there; otherwise J=Q_0 and the right side is zero. Consequently

    U+F+G_B <= j-s.                                 (3.1)

If exceptional, a full S_(i,t)=Q_0 at any level must have X_(i,t)+J=Q_0. Otherwise that level contributes >=j to the last sum in addition to the exceptional contribution >=m-j, contradiction. In the nonexceptional case this property follows directly from J=Q_0.

It follows that in each nonexceptional component every alpha has k_alpha=a_i and every gamma has d_gamma=a_i. In the exceptional component with maximum a, the k_alpha are a on X_(i,a)+J and a-1 elsewhere, and the d_gamma are a on S_(i,a) and a-1 elsewhere. Call a nonempty A coset high if it has height a_i, and low otherwise. Every high A coset has all its B-coset edges tight, meaning k_alpha=d_(alpha+beta). Every low output coset gamma has all B-coset edges tight (all parents low). Moreover every low A coset has a low output neighbor: otherwise adding its entire J-coset to X_(i,a) leaves S_(i,a) unchanged; Kneser with its same period J would give |S_(i,a)|-|X_(i,a)+J|>=|M+J|>=m, contradiction. If a-1=0, those low inputs are empty and those low outputs are empty, and can be ignored.

## 4. A common hole family and all tight local certificates

Identify each J-coset with J by an arbitrary origin (independent translations do not affect saturation). Form the family T of the following nonempty label sets in J:

* X_(alpha,t) for each nonempty A coset alpha and 1<=t<=k_alpha, the level labels of A in that coset.
* M_beta for every occupied B coset beta.
* Y_gamma={y in gamma: |D_y|=d_gamma} for every output coset of positive d_gamma.

The last sets are nonempty by (3.1), since every nonminimum output fibre contributes at least one unit of F and F<j. Write H_0 for total holes of T; then

    H_0 <= U+G_B+F <= j-s.                           (4.1)

Here a subgroup K<=J is called critical if the sum of holes after saturating all members of T by K is j-|K|. Critical subgroups are intersection-closed by the earlier grid lemma. A subgroup critical for any subfamily is critical for T: its subfamily already leaves j-|K| holes, the total is <j, and all hole counts are multiples of |K|. We will also use this elementary refinement: if K is critical and R<=K and some nonempty member of T meets a K-coset in a nonempty subset of a single R-coset, then R is critical. Indeed that coset adds at least |K|-|R| holes to the j-|K| holes already counted outside occupied K-cosets of all members; divisibility forces exactly j-|R|.

For each positive tight edge alpha+beta=gamma, put u_alpha=jk_alpha-|A restricted to alpha|, f_gamma=j-|Y_gamma| and m_beta=|M_beta|. By (3.1)

    u_alpha+f_gamma <= m_beta-s < m_beta-1.           (4.2)

The translated pair of actual sets in A and B cosets has its sum contained in the actual D in gamma, which has size at least k_alpha per fibre and exactly k_alpha at Y_gamma. We must justify the common shape hypothesis of the local lemma.

There exists an occupied B coset beta_0 whose label differences generate J. If J=Q_0 this follows from the definition of Q_0 and normalization. Otherwise M occupies at least two J-cosets (since M generates Q_0), and G_B<j shows at most one has <=j/2 labels. Any with >j/2 has difference set J. On a tight edge using beta_0, the bipartite graph on two copies of J with edges given by the B labels, after deletion of A labels of size <k_alpha and output labels outside Y_gamma, is connected. This is exactly the elementary graph lemma in Section 3 of [the earlier proof](capped-abelian-kernel-agent25.md#3-reduction-to-common-minimum-shapes): fewer than m_beta0 deletions; each vertex still has a neighbor; a disconnection gives two avoided cross-difference sets and by Kneser at least m_beta0 deletions. Along every surviving edge the full A fibre translates to the minimum D fibre. Thus all full A fibres and minimum D fibres on this edge share a translation shape.

For each high A coset alpha first use its edge with beta_0; now all its full A fibres share a shape I_alpha. On every other tight edge from alpha every good D fibre has a full A neighbor by u_alpha<m_beta, and shares this shape. For each positive low output coset gamma first use its edge with beta_0; all its good D fibres share a shape I_gamma. On any other tight edge to gamma every full A fibre has a good D neighbor by f_gamma<m_beta, so shares that shape. This handles even a B coset whose projected differences do not generate J. Choose shapes consistently within these high-input stars and low-output stars, and anchors for each low output once; all group differences are independent of origins used in local translations.

Apply the local certificate (Section 2) to every such tight edge. Write L_(alpha,beta) for its subgroup, and K_(alpha,beta)=pi(L_(alpha,beta)), the intersection of its local Fourier projection subgroups K_e. Every K_e is critical for T by the subfamily observation. Let J_0 be the intersection of ALL of these projection subgroups (over every edge and every test), hence critical. Each edge subgroup projects onto a subgroup containing J_0.

## 5. Synchronize actual lifts across different B cosets

The difficult point is that projection and intersection of actual subgroups need not commute. We address that explicitly.

For every high A coset alpha let

    R_alpha = pi^(-1)(J_0) intersect (intersection_beta L_(alpha,beta)),
    P_alpha=pi(R_alpha).

All the edge subgroups in this intersection have exactly the same vertical kernel V_alpha=Stab_H(I_alpha), and R_alpha contains V_alpha. For full A labels x,x' in the same J_0-coset, choose in each edge group a lift l_beta of x'-x. The saturation property (c) in the local lemma forces (A_alpha)_x+l_beta=(A_alpha)_x': both are full size k_alpha and the saturated target has size <=k_alpha. Hence the different lifts differ only by V_alpha. Since all edge groups contain V_alpha, one common lift lies in R_alpha. Therefore every occupied J_0-coset of the top level X_(alpha,k_alpha) has all its labels in one P_alpha-coset. The refinement observation makes P_alpha critical for T.

For each positive low output coset gamma set

    R_gamma=pi^(-1)(J_0) intersect
              (intersection_beta L_(gamma-beta,beta)),
    P_gamma=pi(R_gamma).

All the edge subgroups have exactly the common vertical kernel V_gamma=Stab_H(I_gamma). Use the same anchors z_y for Y_gamma on every edge. If y,y' in Y_gamma lie in the same J_0-coset, z_y-z_y' belongs to all the edge subgroups by the local anchor equivalence, hence to R_gamma. So the occupied J_0-cosets of Y_gamma have their labels in single P_gamma-cosets. Thus P_gamma is critical.

Each R in these two star families has the following GLOBAL B property:

    if b,b' in B and pi(b)-pi(b') in pi(R), then b-b' in R.    (5.1)

Indeed the points belong to the same original J-coset beta, and this beta is represented by an edge in the star. The edge equivalence places their difference in its edge subgroup. Since R projects onto pi(R), there is a lift of that label difference in R; their difference is vertical in the edge subgroup, thus in the common vertical kernel already contained in R.

Now intersect all the star projections to get critical J_1. There is at least one high nonempty input, so the family is nonempty. Put L=intersection of all star groups R and P=pi(L)<=J_1. By (5.1), any B points whose labels differ in J_1 have their difference in L. Thus each occupied J_1-coset of any M_beta has all its labels in one P-coset. The refinement observation proves P critical. It also proves the exact B equivalence in (W): membership in L implies label difference in P, and the reverse follows from P<=J_1 and (5.1).

## 6. Reapply criticality to the saturated input

Set A*=A+L. Every positive A coset alpha participates in a star edge: all edges if high, at least one low-output edge if low. Moreover L is contained in each of its relevant tight-edge groups (by its high-input star or the corresponding low-output star). Therefore every A* fibre in alpha has size <=k_alpha, by the local certificate, and every original maximum level remains nonempty. Empty A cosets stay empty because P<=J. Define T* by replacing its A-level sets with those for A*, leaving B and good-output sets unchanged. Its total holes are H_0-g_A, g_A=|A*|-|A|. Each local K_e remains critical for its updated subfamily, by property (e) (A_alpha subset A*_alpha subset A_alpha+L_(alpha,beta)). Hence every K_e is critical for T*, and so is J_0.

The star projection refinements remain critical for T*. For a high A coset, repeat the full-label argument of Section 5 with A* instead of A. Indeed A*+L_(alpha,beta)=A+L_(alpha,beta) within that coset, so the saturated target still fits a translate of I_alpha and has size <=k_alpha. The lifts of a full-label difference therefore still differ by the same vertical kernel V_alpha, showing that the new top level in any occupied J_0-coset lies in one P_alpha-coset. For low output stars the anchor argument is unchanged. Consequently each P_alpha,P_gamma is critical for T*, and so is their intersection J_1. Finally the same B argument refines J_1 to P, showing P critical for T* as well.

Let p=|P|. By criticality the saturation gap of the whole updated family under P is

    H_0-g_A-(j-p).

All its individual gaps are nonnegative, and the sum of the B gaps is exactly g_B=|M+P|-m. Thus using (4.1),

    g_A+g_B <= H_0-j+p <= p-s.

In particular p>=s>=2. By the B equivalence, every occupied L-coset of B contains at least p-g_B distinct labels and hence at least that many elements. Every occupied L-coset of A contains at least |L|-g_A elements. Their lower bounds sum to >|L|. Translating the two sets into L and applying the elementary pigeonhole sumset fact shows that every occupied pair of cosets fills its sum coset. Hence A+B is L-periodic. This proves (W) and (AC).

## 7. Exact finite diagnostic

[AllCapsWitness25.cpp](../sims/AllCapsWitness25.cpp) enumerates all independently normalized A,B containing zero for the same five group/kernel pairs as the prior theorem. For each pair it takes the MINIMUM cap gap over c=0,...,|H| (larger caps equal the last gap), then checks existence of an exact subgroup witness (W) if strict. A witness for the minimum gap is also a witness for every weaker strict cap. The extra column counts pairs whose arbitrary-cap gap is strict but whose minimum-output-fibre cap gap is not strict. These genuinely test new cases.

| G / H | Pairs | Strict pairs | Extra | Proper D among strict |
|---|---:|---:|---:|---:|
| C4 x C3 / C4 | 4,194,304 | 22,014 | 0 | 174 |
| C2^2 x C3 / C2^2 | 4,194,304 | 22,238 | 0 | 398 |
| C2^4 / C2^2 | 1,073,741,824 | 3,385,288 | 1,752 | 31,528 |
| C4^2 / 2C4^2 | 1,073,741,824 | 3,355,632 | 504 | 1,872 |
| C4 x C2^2 / C2^3 | 1,073,741,824 | 33,456 | 0 | 816 |

Total 3,229,614,080 normalized pairs, 6,818,628 exact strict witnesses, including 2,256 strict pairs not covered by the former minimum-cap failure regime. Compiled with g++ -std=c++17 -O3 -Wall -Wextra -Werror, all five PASS. This is diagnostic evidence, not the proof. The earlier Lean verification of the unbounded grid intersection lemma remains applicable; the new synchronization and level arguments are analytic, not claimed end-to-end machine checked.

## 8. BGGH relevance and limits

The full projection-size payment is now available at any chosen truncation height, even with highly nonuniform output fibres, arbitrary abelian kernels and nonsplit extensions. The witness is stronger than ordinary aperiodicity: it localizes an actual horizontal stabilizer and proves the precise saturation-gap budget. This gives a direct new tool for mixed half-support and projected subset-sum estimates without imposing a minimum-fibre cap. The earlier unrestricted nontransversal |B|-payment counterexample still applies. Independent review, scoped external priority, and integration into an unconditional original BGGH proof remain outstanding.
