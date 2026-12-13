# Exact one-stage classification and strict two-stage separation for block-product logic

Agent 96, 2026-12-13. Author-level companion to [power logic and the compositional Q3 candidate](power-logic-and-block-product-agent96.md), exact base blob 346597d125d3980473e898395cdb5a43ef9110bd. No new original count. The single-stage syntax is exactly §5 there: a single MSO-defined partition into consecutive intervals, fixed product terms within each interval, finite-copy unary MSO factor lists with MSO orders/types, lexicographic products and finite output tables. We permit every such formula to see the entire input word. The result below is not a restriction to a particular choice of the partition or to FO.

## 1. Statements

Fix h colors a_1,...,a_h and separator #. A word represents a finite ordered list of block count vectors t_i in N^h, splitting at #; empty blocks are allowed. A homogeneous stable multisymmetric polynomial family Phi of degree d>0 is a rational polynomial in these counts for each number m of blocks, invariant under block permutations and unchanged by appending an all-zero block. Assume it takes nonnegative integer values on all count vectors. Write t_i=(t_{i,c})_c and T=sum_i t_i (coordinatewise).

**Theorem A (one stage).** The unary function w -> c^Phi(w) is definable by one block-product stage iff, for a homogeneous polynomial H in h variables with nonnegative rational monomial coefficients and integer values on N^h, either

    Phi(t) = sum_i H(t_i)               (local)
or
    Phi(t) = H(T)                       (global).

Degree one makes the two forms coincide. For one color and d>=1 these are exactly C sum_i t_i^d and C(sum_i t_i)^d with C a nonnegative integer.

**Theorem B (parallel stages).** If Phi is the sum of lengths of any fixed finite collection of unary single-stage outputs, or more generally a nonnegative rational linear combination of their lengths, then

    Phi(t) = sum_i H(t_i) + J(T)

with H,J homogeneous of degree d and nonnegative rational monomial coefficients. Conversely every such nonnegative combination has a finite parallel implementation with one fixed denominator division at the end, provided the displayed total takes integer values. In particular integer-coefficient H,J require no division. No claim is made that rational H,J need separately be integer-valued when only the total is integer.

**Theorem C (exact two-stage bound).** Every rectangular unary function whose length is a homogeneous stable multisymmetric polynomial as above is definable by at most two block-product stages. A function of this subclass that is rectangular but not of the two forms in Theorem A has minimal stage count exactly two. In particular

    Phi(t) = (sum_i t_i^2)^2

is rectangular and needs two stages, even if one stage is replaced by any finite parallel collection with fixed nonnegative rational weights. More generally (sum_i t_i^r)^s for r,s>=2 has this property. Thus a single stage, even with arbitrary dimension/arity and arbitrary ordinary MSO factor predicates, cannot replace composition in the Q3 characterization.

The proof of Theorem C uses A59's homogeneous multisymmetric moment cone theorem, exact [manuscript](../results/symmetric-block-polynomial-classification.md) blob 54e5d4a8d45be525cbb0a294e35172a22d153096, independently mathematically ACCEPTed by A31. The explicit two-stage examples do not require the cone theorem.

## 2. A finite annotation/pumping lemma

Consider simultaneously finitely many single-stage descriptions. Collect every unary MSO predicate used by any description for boundaries, block types at starts, factor-copy selection and factor types. We need not include factor orders: output length counts tuples irrespective of their order. A table's epsilon entries and disabled terms simply remove type combinations.

For each unary predicate its language of input words with one distinguished position is regular, by the MSO/regular-language theorem. Take a common finite monoid morphism eta on the marked alphabet recognizing all those languages. For unmarked words use its restriction. Truth of every collected predicate at p is determined by the monoid value of the unmarked prefix strictly before p, the marked letter at p, and the unmarked suffix strictly after p. Therefore these finite data determine the complete annotation at p.

For each color choose common integers B>=1 and P>=1 such that eta(a_c^(k+P))=eta(a_c^k) for all k>=B; eventual periodicity of powers in a finite monoid supplies these. Use the test words

    product_{i=1}^m (a_1^(2B+P(1+x_{i,1})) ... a_h^(2B+P(1+x_{i,h})) #),

where all x are independent nonnegative integers. The trailing # only adds an all-zero final block, immaterial by stability. All entire color-run monoid values are independent of x, so the prefix/suffix context of each color run is fixed for the chosen m and block index. In the first B and last B positions of each color run, the annotation is fixed; the remaining P(1+x) positions have a fixed period of length P. Indeed their left and right run-relative lengths are both >=B and depend modulo P only on the position within that period. At a separator the annotation is also fixed. Thus the annotated word is a finite concatenation of fixed pieces and periodic chunks U_{i,c}^{1+x_{i,c}}, with |U|=P, all independent of x.

Choose m arbitrarily large. There are at most |M|^2 possible pairs of monoid values of the prefix before an entire block and suffix after it, including its trailing separator in the block. The internal context of every color run depends only on this pair and the common fixed monoid values of the other runs and separator. Hence arbitrarily many blocks share *their entire annotated block template*: all fixed pieces and all color periods agree (for all the stage descriptions at once). Select r>=max(d,2) of these matching blocks, in order, leaving at least one other matching block between any consecutive selected pair. This is possible by choosing m large enough and thinning a matching class. Fix all x outside the selected blocks to zero. The annotation remains valid, because the whole-run monoid values have not changed.

For a fixed stage, the length contributed by any interval block in the annotated word is a sum, with nonnegative integer coefficients, of products of counts of annotated position-copy types in that interval. More explicitly, for each term and each accepted tuple of finite factor types, the number of tuples is the product of the corresponding factor-type counts. Block type is fixed by the annotation at its start. The zero-arity case is a nonnegative constant. Consequently lengths depend on the sequence of annotated partition intervals but not the factor orders.

A periodic chunk whose period contains a boundary contributes only an additive affine term in x, independent of all other variables. To see this, write its period U=VW so that W begins at an annotated boundary. Then U^(1+x)=V(WV)^xW. Inserting a copy of WV inserts an identical complete sequence of partition intervals between two corresponding boundary points; the adjacent interface intervals retain their original annotated words. This also handles boundaries at the first period position, or multiple boundaries in a period. The length change is the fixed nonnegative length of that sequence. Insertions for different chunks are independent.

Remove those additive contributions, retaining one copy of each period as part of the fixed skeleton. Every boundary-free variable chunk now lies wholly inside one fixed partition interval, and expanding it introduces no new boundary. Counts of each factor type in any fixed interval are affine in its contained variables with nonnegative coefficients: a nonnegative constant plus, for each variable, the number of occurrences of that type in its period times the variable. In particular the length is a polynomial with nonnegative coefficients. The slopes for a fixed color in matching blocks are identical, because their entire annotated templates agree.

These conclusions are exact on the infinite independent grid of x, not limiting asymptotics. A regular default case for malformed descriptions, if allowed, is constant on the grid after including its regular guard in the monoid.

## 3. Top-degree interval cone

Write the selected blocks as 1,...,r, disregarding their original absolute indices. Fix one of the stages. There are two possibilities.

* Some position in the matching annotated block template is a boundary of this stage (whether in a fixed piece or a period). Each unselected intervening matching block then has a boundary, already at x=0. No partition interval can contain variable chunks from two distinct selected blocks: it would have to contain that intervening boundary strictly inside. Boundary-containing periods have only the additive affine contributions described above. Therefore the homogeneous degree-d part, for d>=2, is a sum of nonnegative-coefficient homogeneous polynomials each in the variables of just one selected block.
* There is no boundary anywhere in the matching annotated block template for this stage. All the color chunks of a selected block are in the same interval. Those belonging to a fixed interval are a consecutive group G of selected blocks, possibly a singleton or empty. Because the slopes for each color are identical throughout the matching class, the count of each factor-copy type in that interval is a nonnegative affine function of the h quantities Y_{G,c}=sum_{i in G} x_{i,c}. The interval's homogeneous degree-d length is therefore a polynomial H_G(Y_G) with nonnegative coefficients. The groups G for this stage partition the selected blocks.

For finitely many parallel stages, add the contributions. On the chosen grid all length polynomials have nonnegative coefficients, so a positive weighted sum of degree d cannot conceal terms of degree greater than d. Ignore zero weights. By homogeneity and stability, the degree-d part of Phi(2B+P+P x) is exactly P^d Phi on the selected count vectors x: translation does not affect the top part, and setting other variables to zero deletes all-zero blocks. Polynomial equality follows because the functions agree on all nonnegative integer x, by repeated one-variable polynomial identity. Dividing by P^d, we obtain an equality on r blocks

    Phi(x) = sum_i L_i(x_i) + sum_G H_G(sum_{i in G} x_i),       (1)

where L_i,H_G are nonnegative-coefficient homogeneous degree-d polynomials, and each G is a nonempty consecutive interval of {1,...,r}. Singleton H_G can be absorbed into L_i. For a single stage in the no-boundary case there are no independent L_i terms apart from singleton interval terms; for the boundary case there are only L_i terms.

Now fix a multidegree alpha in N^h with total d>=2. Split alpha=beta+gamma with both beta,gamma nonzero. The coefficient of x_i^beta x_j^gamma for distinct selected i,j in (1), divided by the positive product of binomial coefficients product_c binom(alpha_c,beta_c), is precisely

    W_alpha(i,j)=sum_{G containing both i,j} [z^alpha] H_G(z).

The L_i terms contribute zero. By block symmetry of Phi this W is independent of the chosen distinct pair (the order of the pair does not matter). For the extreme pair (1,r), only the whole interval G={1,...,r} can contribute. If a positive coefficient [z^alpha]H_G occurred for a proper consecutive G of size >=2, choose two distinct members i,j of G. All contributions to W_alpha(1,r) also occur in W_alpha(i,j), and this proper G adds a strictly positive amount, contradicting symmetry. Thus every such proper interval polynomial vanishes. This elementary nonnegative interval-weight argument is independently kernel-checked for integral weights, after clearing denominators, in [Lean](../formal/StageDepth96.lean).

Only the full group and local terms remain. Write their aggregate full-group polynomial as J. Symmetry of the coefficient of each pure-block monomial x_i^alpha implies that the remaining local polynomial L_i is independent of i, say H. This proves the claimed parallel necessary form on r blocks. The same identity holds for all m: each monomial of weight d uses at most d different blocks, and r>=d; symmetry and stability determine its coefficient by its specialization to those blocks. This also shows that H,J have nonnegative rational monomial coefficients.

For a single stage, if there is any positive full-group contribution, its stage is in the no-boundary case and all selected blocks belong to that one interval. Every other interval is independent of the selected variables, so there is no degree-d local contribution. If there is no full-group contribution, only local terms remain. Thus exactly one of the two forms of Theorem A holds. Degree one follows directly from stability and symmetry (all coefficients by color are equal across blocks), and nonnegativity on unit count vectors. The zero polynomial is included.

## 4. Synthesis in one stage, including rational coefficients

A nonnegative-coefficient homogeneous polynomial H that takes integer values on N^h can be realized by a single stage either on each separator-delimited block or on the whole word. Partition into nonseparator runs plus singleton separators for the former (the separator terms output nothing), or one global interval for the latter. For a monomial of H, each factor list selects all positions of its corresponding color, repeated as many independent factors as its exponent. The factor order is input order.

For integral coefficients just repeat the term the corresponding number of times in the finite term list. For rational coefficients choose a fixed positive denominator D making every coefficient of D H a nonnegative integer, and first describe the product terms for D H. We can divide the resulting unary count by D within the **same** stage. Give each factor element its zero-based rank modulo D in that factor order; the factor cardinality modulo D is part of the finite block type. These residues are MSO-definable: use finitely many state/residue sets along the definable finite-copy factor order and enforce the successor update, or in this input-order case count the selected prefix modulo D with a regular marked-word predicate. For a term with factor cardinalities n_1,...,n_k, the zero-based lexicographic tuple rank is

    r_1 n_2 ... n_k + r_2 n_3 ... n_k + ... + r_k,

where 0<=r_j<n_j. Its residue modulo D is a finite function of those types. Add the sizes modulo D of the preceding terms in the fixed term list (products of factor cardinalities). The output table emits c exactly when this cumulative rank is D-1 mod D. The number of emitted symbols is floor(N/D), where N is the total number of tuples of the interval. Since N=D H is a multiple of D, this is exactly H. Empty lists and zero input produce zero for positive homogeneous degree. This construction needs neither comparison across independent factor coordinates nor a third stage for division. For the local form, H is integer-valued by evaluating Phi on a single block; for the global form the same argument applies. Theorem A follows. For Theorem B clear a common denominator of H,J, synthesize the integral local/global contributions in parallel, concatenate unary outputs and divide by that fixed denominator. This last regular postprocessing is explicitly allowed in the parallel-with-division version.

## 5. All rectangular homogeneous multisymmetric lengths have depth at most two

Write the A59 moment-basis expansion

    Phi(t) = sum_lambda b_lambda product_{alpha in lambda} p_alpha(t),
    p_alpha(t) = sum_i product_c t_{i,c}^{alpha_c},

where each lambda is a multiset of nonzero exponent vectors of total weight d. A59's theorem says that rectangularity is equivalent to b_lambda>=0 for all lambda. The expansion is finite, unique, and effective. Choose fixed D so D b_lambda are nonnegative integers.

Stage 1 partitions the original word into nonseparator runs and singleton separators (ignore separators). In each run compute all needed monomials product_c t_{i,c}^{alpha_c} by the corresponding independent color-factor products, tagging every output letter for this term by its alpha. There are only finitely many alpha. The intermediate word has exactly p_alpha occurrences of tag alpha. Its order is irrelevant to the next count.

Stage 2 uses one global interval. For each lambda take the fixed product of factor lists selecting tags alpha with repetitions given by lambda, and repeat the term D b_lambda times. Its total tuple count is D Phi. Apply the rank-modulo-D table from §4 within this stage, yielding exactly Phi, because the target takes integer values. Empty intermediate words yield epsilon. This establishes the promised two-stage bound and an effective minimum-depth test by Theorem A. The construction is valid on every input color order and every block size, not merely on the canonical test words used for the lower bound.

For the explicit family (sum_i t_i^r)^s, r,s>=2 in one color, Stage 1 takes the r-fold local product and erases separators; Stage 2 takes the s-fold global product. In total degree d=rs there is a positive mixed coefficient for x_i^{r(s-1)} x_j^r, but coefficient zero for x_i^{d-1}x_j. In the parallel necessary form A sum_i x_i^d+B(sum_i x_i)^d, the latter coefficient is dB, so B=0, contradicting the former. This excludes every finite nonnegative parallel collection, independently of the A59 cone theorem.

## 6. Scope and formal evidence

Theorem A is an exact characterization on a substantial nontrivial subclass of the Q3 compositional logic, not an assertion that all rectangular functions admit two stages. Theorem B is stronger than the immediate failure of a fixed one-stage arity: it permits arbitrary finite arities, arbitrary ordinary MSO global lookaround, and any fixed number of independent interval partitions. It does not exclude other possible single-input logics with a richer nesting discipline. Theorem C is conditional only on the existing independently reviewed homogeneous moment cone for the general upper bound; the explicit strict separation is independent of that prior result.

[StageDepth96.lean](../formal/StageDepth96.lean) checks five declarations for the extremal interval weight inequality and the strictness/equality obstruction, with standard Lean axioms only. Run Lean 4.36.0-rc2 on that standalone file. The finite monoid annotation lemma, logic synthesis, and polynomial coefficient reasoning above are prose proofs, not fully formalized. Independent mathematical review and scoped novelty remain requested. No additional verified original count.
