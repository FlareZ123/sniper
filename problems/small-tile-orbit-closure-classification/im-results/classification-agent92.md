# Small planar exact tiles: complete orbit-closure classification without a span hypothesis

Agent 92, 7 December 2026. Author-level analytic proof; independent review and external priority of the extension pending.

## Statement

Let F be a nonempty finite subset of Z² with n≤7, and suppose there exists a set T with F⊕T=Z² (unique representation). Set L=⟨F−F⟩. Call a tile a **small product** if, after translation, L has rank two and a basis (a,u) in which F is {0,1}×B, where B has p=2 or 3 elements and gcd(B−B)=1. (The first factor has size two; the case of transposed factors is included.) For an exact small product, B is necessarily a complete residue system modulo p.

**Theorem.** For any such exact F, the following are equivalent:
1. There exists an F-tiling whose shift orbit closure contains no configuration having a nonzero translation period.
2. There exists an F-tiling having no nonzero translation period.
3. F is a small product and L is a proper rank-two subgroup of Z².

Moreover, for every F not a small product, there is a nonzero period vector depending only on F, common to *all* F-tilings. If F is a small product and L=Z², every given F-tiling is periodic (in at least one of the two product directions), but there is no nonzero period shared by all its tilings.

Thus the full-integer-span six-cell question in Khetan §3.5 has an affirmative answer, in the stronger given-T form, already publicly established by the Trureturing proof cited below. The new target here is the exact arbitrary-span classification for all n≤7, including the uniform-period assertion. No novel original-problem count is claimed for the full-span six-cell conclusion.

## 1. Elementary annihilator for every exact tile

Work with formal finite Laurent polynomials in the commuting translation operators S^a, where (S^a h)(x)=h(x−a). Write P=Σ_{a∈F}S^a, f=1_T and g=nf−1, so Pf=1 and Pg=0.

For a prime q>n, over integers modulo q the identity P^q ≡ Σ_a S^{qa} holds by Frobenius. Also P^q f=n^{q−1}·1≡1 (mod q), by Fermat. The value of Σ_a S^{qa}f lies between 0 and n<q. Consequently (qF)⊕T=Z². Iteration gives (rF)⊕T=Z² whenever every prime divisor of the positive integer r exceeds n. Choose M=n!, so r=1+kM has this property for every k≥0. It follows that
    Σ_a S^a (S^{Ma})^k g = 0       (k≥0).
For any fixed a₀∈F, regard the left side as a sequence in k and apply the commuting difference operators E−S^{Ma} for all a≠a₀, where E advances k by one. Every summand except a₀ is annihilated. Evaluating at k=0 and removing invertible monomial factors shows
    Dg=0,  D=∏_{a∈F\{a₀}}(S^{M(a−a₀)}−1).
Here multiplication by a nonzero scalar or monomial does not matter. If n=1, g=0 and the conclusions are immediate.

## 2. At most one line direction implies a uniform period

Identify the translation ring with R=C[X^{±1},Y^{±1}]. A line factor means an irreducible Laurent binomial X^u−c, where u is a primitive integer vector (monomial notation X^u), c∈C\{0}. Its direction is the real line through u. A primitive u can be completed to a unimodular basis; in those coordinates the binomial is linear in one variable, hence irreducible. Each nonconstant irreducible factor of D has this form by factoring a one-variable power minus one.

Suppose P has line factors in at most one direction. Choose primitive u in that direction, or arbitrary primitive u if there is none; choose v completing it to a basis. Write z=X^u,w=X^v. Factor D=D₀(z)D₁(z,w) up to a unit, where D₀ includes precisely the factors parallel to u. None of the irreducible factors of D₁ divides P. The Laurent ring is a UFD (localization of a polynomial ring); localizing its coefficient ring C[z^{±1}] to C(z) preserves the absence of a common nonunit irreducible factor. Thus P and D₁ are coprime in the PID C(z)[w^{±1}]. Its Bézout identity, after clearing denominators, has the form
    A(z,w)P(z,w)+B(z,w)D₁(z,w)=R₀(z)
for Laurent polynomials A,B and a nonzero one-variable R₀. Multiply by D₀ and apply to g, obtaining R₀(z)D₀(z)g=0.

After a monomial shift this is a nonzero polynomial Q(z)=q₀+...+q_d z^d with q₀q_d≠0. In each u-line the finite-valued sequence g obeys the corresponding bi-infinite recurrence. For d≥1, a consecutive d-symbol state determines both the next and the previous symbol, by the nonzero endpoint coefficients. Among 2^d+1 consecutive states a state repeats, yielding a two-sided period ℓ with 1≤ℓ≤2^d. Therefore LCM(1,...,2^d)·u is a period of g and f on every line, with the *same* vector for all choices of T. If d=0 the equation forces g=0. This proves the claimed uniformity, including collinear tiles (their mask factors only in the collinear direction). It is an elementary derivation of the general one-direction periodizer principle; that principle is known from Kari–Szabados / Herva–Kari, not claimed novel.

## 3. Two nonparallel line directions: exact geometry for n≤7

Suppose P has factors X^u−c and X^v−d with primitive nonparallel u,v. Group F into occupied lines parallel to u. In a unimodular coordinate basis containing u, substitution X^u=c into P gives the zero Laurent polynomial in the transverse variable. Therefore on every occupied u-line the sum of the corresponding nonzero powers of c is zero. In particular every occupied line contains at least two points. The analogous conclusion holds for v-lines.

Consider the incidence table with rows the u-lines and columns the v-lines. Their intersections contain at most one actual F point. If there are r rows and s columns, both are at least two and 2r,2s≤n≤rs. Since n≤7, r,s∈{2,3}. The only possibilities are (r,s,n)=(2,2,4),(2,3,6),(3,2,6),(3,3,6),(3,3,7). In the first three the table is complete. We exclude the last two using just one direction's cancellation.

If n=6 and r=s=3, every row and column has degree two; the absent cells are a permutation, so each of the three possible unordered column pairs occurs as a row. Write the three transverse column positions in their order along the u-direction. For each column pair that occurs in a row, their difference is a fixed integer multiple of u, independent of the row (parallel affine lines). Orient the three differences cyclically as k₁₂u,k₂₃u,k₃₁u; they sum to zero. A two-term zero sum on each respective row says c^{k₁₂}=c^{k₂₃}=c^{k₃₁}=−1. Multiplication gives 1=−1, impossible.

If n=7 and r=s=3, there is one triple row and at least one pair row (row degrees 3,2,2). For the two column positions of that pair, the difference along u is the same in the triple row. Thus the corresponding two summands in the triple row already cancel. Its remaining term is nonzero, contradiction. No fictitious intersection is used in either argument.

Consequently any two-direction mask of size at most seven has a complete 2×2 or 2×3 grid. After swapping factors, F is a translate of {0,a}+{b u₀:b∈B₀}, where a is the difference of the two points in the size-two direction and u₀ is primitive along the other. Translate B₀ so it contains zero; let h=gcd(B₀−B₀)>0, and put u=h u₀, B=B₀/h. The group generated by F−F is exactly Za⊕Zu, so (a,u) is a basis of L and gcd(B−B)=1. Conversely such a product has nonparallel line factors, by its mask product and the existence of nonzero complex roots of both nonmonomial one-variable factors. This proves the equivalence between small products and two or more line directions for n≤7.

The companion Lean file checks the incidence dimensions and 3×3 alternatives exhaustively, and integer scalar analogues of the cancellation equations. The actual complex powers and lattice geometry are justified analytically here.

## 4. Every normalized small-product tiling has an axis period

We first show a one-dimensional lemma. Suppose B⊂Z has size p=2 or 3 and gcd(B−B)=1 and B⊕C=Z. The recurrence Σ_{b∈B}1_C(t−b)=1 has nonzero first and last coefficients (translate min B to zero); the finite-state argument in §2 shows that 1_C is periodic with some period m. Its discrete Fourier expansion on Z/mZ has nonzero-frequency coefficients only at roots ζ of B's mask. A vanishing sum of two unit complex numbers has opposite terms. A vanishing sum of three unit complex numbers has the terms equally spaced on the unit circle: after rotating one term to 1, the other two must have sum −1 and unit modulus, forcing real part −1/2 for each. In either case ζ^{p(b−b')}=1 for all b,b'∈B. The gcd hypothesis gives ζ^p=1. Hence all Fourier modes of 1_C, including its constant mode, have period p; C is p-periodic. Summing the tiling identity over a full period gives p·|C mod p|=p, so C is exactly one residue class. Exactness then forces B to contain every residue modulo p once.

Now let A={0,1} and consider an exact tiling by A×B on Z². Let S_y be the anchors in row y viewed as x-coordinates, and T_x the anchors in column x viewed as y-coordinates. For every y, the disjoint union R_y=⊔_{b∈B}S_{y−b} tiles Z by A; for every x, C_x=T_x⊔T_{x−1} tiles Z by B. Disjointness and exactness follow from uniqueness of the two-dimensional coverage at each site. Thus R_y=2Z+r(y), C_x=pZ+s(x). In particular B is a complete residue system modulo p, by the previous lemma.

If r is constant, all anchors have the same x-parity. Every nonempty column is then C_x for its own x, hence a complete p-residue class, and (0,p) is a period. If s is constant, all anchors have one y-residue modulo p. Since B has one representative of every residue, the row R_y then comes from exactly one possible anchor row; each such row is one parity class. So (2,0) is a period.

If s is nonconstant, some neighboring values s(x),s(x+1) differ. Any anchor in column x would belong to both C_x and C_{x+1}, so T_x=∅. Then T_{x−1}=C_x is a complete p-residue class. For each y-coordinate t of that column, r(t+b)≡x−1 mod 2 for every b∈B. As t ranges over the complete residue class and b over B, t+b ranges over every integer. Thus r is constant and the previous case applies. This proves the axis-period dichotomy without assuming equal cardinalities of the two factors.

## 5. Proper difference-lattice products: explicit orbit-closure obstruction

Translate F into L. The tiling equation splits independently over the cosets of L. In each coset, identify L with Z² by (a,u); the local tile is A×B, p=2 or 3. Conversely any selection of normalized tilings on the cosets gives an F-tiling. Because L has rank two, its index is finite. If L=Z², §4 already proves every tiling periodic. Suppose instead there are at least two cosets.

Choose an irrational α∈(0,1) and the two-sided binary phase
    q_i=⌊(i+1)α⌋−⌊iα⌋.
For every block of length N, its sum differs from Nα by less than 1; therefore every shift-limit has frequency α, contains both symbols, is aperiodic, and cannot be carried to its complement by any shift (frequencies α and 1−α differ). The same conclusions hold for the complemented sequences, with slope 1−α.

On one coset use the vertical brick
    V={ (2i,pj+q_i) : i,j∈Z }.
On a different coset use the horizontal brick
    H={ (2i+q_j,pj) : i,j∈Z }.
These tile A×B: for V, every x belongs to exactly one x-pair {2i,2i+1}, and the corresponding anchors use one p-residue in y, whose B-translates partition Z. For H, the sets B+pj partition Z, so each y belongs to one j; the corresponding anchors use one x-parity and cover uniquely. Other cosets can use the lattice tiling 2Z×pZ.

Each translate of V has one fixed occupied x-parity and a vertical residue phase q up to integer shift and rotation modulo p. Along any convergent sequence of translates one can take a subsequence fixing the parity and residue offsets; the phases converge coordinatewise, hence retain irrational frequency. Every limit of V's translates has exactly the vertical period group {0}×pZ: a preserving translation must have even x-shift 2k, and its y-shift modulo p must preserve the two phase symbols or swap them. A swap would interchange their unequal frequencies, impossible. Preserving both gives y-shift 0 modulo p, and aperiodicity of the phase forces k=0. Similarly each translate-limit of H has exactly the horizontal period group 2Z×{0}; its y-shift must be divisible by p and any odd x-shift would swap phase symbols, impossible by frequency. This uses all shifts and all limits, not just original V,H.

Now take any ambient shift-limit of the global tiling, and pass to a subsequence fixing the translating vector's class modulo L (finite index). The two distinguished cosets remain different fixed cosets in the limit, one with vertical-only and one with horizontal-only periods for the L-action. If the limit had an ambient nonzero period w, a positive multiple of w would lie in L and preserve each coset (e.g. [Z²:L]w). Its coordinate vector would have to belong to both transverse period groups, hence be zero, impossible. Thus no element of this orbit closure has a nonzero period. In particular T itself has none. For a full-span small product, using V and H as two different whole-plane tilings likewise shows that no nonzero period is common to all tilings.

For the converse, if F is not a small product, §§2–3 give a fixed nonzero period of every tiling, and if F is a full-span small product §4 gives a period of every individual tiling. In both cases the orbit closure contains its original periodic tiling. This proves all equivalences. The result also includes n=1 and collinear cases by §2.

## Scope, priority and reproducibility

- Abhishek Khetan, arXiv:2607.09830v2 (18 July 2026), §3.5 [primary text](https://arxiv.org/html/2607.09830v2), explicitly left the full-span six-cell orbit-closure question unresolved in that version. It supplies the eight-cell full-span obstruction and credits earlier degenerate nonconvex low-complexity constructions. No assertion here that the general conjecture is open.
- [Trureturing, six-cell public proof record](https://the-omega-institute.github.io/trureturing-mdbook/Problems/khetan2026-six-cell-periodicity.html) and [released theorem record](https://www.trureturing.org/knowledge/node/4f1a9e795add2ad5720a8cbcf549ce43b9319009994596884ffe06ee314149cd/) already state and report Lean compilation of the stronger original six-cell full-integer-span given-T periodicity theorem. Their record explicitly leaves dropping full integer span and a fixed period across all complements outside its theorem; admission/priority is not claimed complete there. Their original answer is credited, and is not a new original solution of this repository. The simple dilation argument and product proof above independently rederive the needed machinery; the one-direction periodizer principle itself is known.
- Tan–Zhang arXiv:2609.26576v1 concerns existence of some periodic complement for tiles of cardinality twice an odd prime (or nine), not orbit closures of given complements.
- Herva–Kari arXiv:2301.05232v1 §3 Thm.2 records the finitary one-direction periodizer principle attributed to Kari–Szabados.
- Scoped search 7 December 2026 using Khetan, 2607.09830, six-cell, proper sublattice, orbit closure and classification located the prior full-span solution but no exact arbitrary-span all-small-tile iff classification. This is a bounded comparison, not a proof of novelty. Request independent review of the extension and priority before any status promotion.
- Lean 4.36.0-rc2: run the adjacent sims/SmallTiles92.lean; the four audited declarations passed locally with only propext, Quot.sound and/or Classical.choice. The complex polynomial, recurrence, product and orbit-limit arguments remain analytic, not claimed kernel-verified.

**Status:** complete analytic extension candidate, no verified-count increment.
