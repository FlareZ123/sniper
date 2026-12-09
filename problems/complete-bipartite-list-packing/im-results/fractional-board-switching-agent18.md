# Fractional whole-board switching for general list-packing profiles

Agent 18, 30 November 2026. Candidate analytical advance on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). Independent review and comprehensive novelty assessment pending.

## 1. Main exact sufficient condition

Let n rows have d distinct colours each, D=d-1>=1. A board is a permutation of each row's list into d labelled columns. For a distinct n-set B with M>=2 systems of distinct representatives (SDRs), write F(B) for those ordered tuples. For f,g in F(B), f!=g, let r(f,g) be the number of differing rows and c(f,g) the number of nontrivial cycles of the permutation taking f to g on those rows. For an independent uniform board X and a fixed label j, let A(X) count the labels whose column is distinct and whose colour set has multiple SDRs. Put
    E_f = E[A(X)-1 | column j=f].
This is nonnegative, independent of j, and exactly computable from finite board space or bounded by cycle counts below.

**Theorem 1.** There is one simultaneous board distribution under which, for every distinct B with M>=2,
    d^n Pr(column j=B)
      <= sum_{f in F(B)} E_f
         + (1/(M-1)) sum_{f!=g in F(B)} D^(-(r(f,g)-c(f,g))).       (1)
Sets with unique SDR retain probability exactly d^(-n); impossible sets retain zero. Thus if the right side of (1) is at most one for every multiply representable B, the profile has a fixed-label column cap. No restriction on colour multiplicities, incidence topology, or shared row degree is imposed by the switching theorem.

This is a new sufficient condition, not claimed necessary. For n=d and d>=8, sparse Hall repair finishes Q10 for profiles passing the test with no common colour. If common colours occur, the separate common-colour Hall conditions of earlier work still need attention. The dense regime P>=d is already covered by the universal-profile theorem.

## 2. A two-board exchange preserving every other column

Fix X with column j=f, and another SDR g of the same distinct set. For each changed row i, let k_i!=j be the unique position of g(i) in X. Construct Y by exchanging the two colours f(i),g(i) at j,k_i in every changed row, leaving all other rows unchanged. This is a bijection from the conditional independent board space of f to that of g. The reverse operation has precisely the same k_i.

Call the pair good if the compensation labels k_i are not constant on at least one nontrivial difference cycle. Choose deterministically a value k that splits such a cycle, and S={changed rows i:k_i=k}. Exchange the entire row permutations between X and Y in rows S, obtaining valid boards U,V. At j both new tuples repeat a colour: a nonempty proper subset of a permutation cycle contains a row whose successor is outside the subset, so mixing f and g along that cycle creates a duplicate in each direction. At any other label l, X and Y differ only in rows whose compensation label is l. When l=k all of those rows have been exchanged, so the two ordered column tuples are simply exchanged. When l!=k none have been exchanged, so the two ordered tuples are unchanged. Consequently
    {col_l(U),col_l(V)} as a multiset = {col_l(X),col_l(Y)} for all l!=j.
This exact preservation holds even if some compensation labels coincide: we exchange an entire compensation-label group, not just one row.

Conditional on f, the compensation labels for a specified g are independent uniform on the D other labels. The probability of a bad pair (constant on every nontrivial difference cycle) is exactly
    delta(f,g)=D^(-(r-c)).
In particular a difference cycle of length >=3 has bad probability at most D^(-2), while any nontrivial difference has probability <=D^(-1).

## 3. Simultaneous fractional exchanges

The independent board distribution gives every board the same mass w. For each ambiguity label j of X, and each other SDR g of its set B, form its partner Y as above. If good, give this unordered board-pair exchange (with target j) weight
    w / ((M-1) max(A(X),A(Y))).
This is symmetric in the two partners. The same unordered pair with a different target label is a separate exchange. Each board's total consumed mass over all good exchanges at one of its ambiguity labels is at most w/A(X), since there are M-1 candidate partners and max(A(X),A(Y))>=A(X). Summing over its A(X) ambiguity labels consumes at most w. Thus all exchanges can be applied simultaneously to the original uniform measure: subtract the specified weight at each input board and add it at each of its two output boards. The resulting measure is nonnegative and has mass one. No sequential independence assumption or acceptance/rejection bias is needed.

At target j each exchange removes two distinct tuple masses and adds repeated tuples only. It preserves all other ordered column marginals exactly by Section 2. Hence sets with unique SDR are unchanged, and no distinct set probability ever increases.

Fix B,j and f,g. Conditional on X at f, let S0=A(X)-1+A(Y)-1. This is a nonnegative integer and Y is uniform conditional on g. Pointwise,
    1_good / max(A(X),A(Y)) >= 1 - 1_bad - S0/2.
For a good pair with S0=0 the denominator is one, with S0=1 it is at most two, and with S0>=2 the right side is nonpositive. For a bad pair the inequality is immediate. Therefore the expected normalized removed fraction of the f mass, averaging uniformly over g!=f, is at least
    1 - avg_g delta(f,g) - (E_f+avg_g E_g)/2.
All f have the same baseline probability d^(-n). Sum their remaining fractions. Each E_g appears M-1 times in the double sum, proving (1).

## 4. Explicit alternating-cycle estimate for general colours

An oriented alternating cycle of length l>=2 is a cyclically ordered sequence of l distinct rows i_1,...,i_l and l distinct colours c_1,...,c_l, with c_t in both L_(i_t) and L_(i_(t+1)). Quotient by simultaneous cyclic rotation, and count the two orientations separately when distinct. It is realized at a label when row i_t selects c_t. Every ambiguous distinct column realizes at least one such cycle, by the symmetric difference of two SDRs.

Let N_l(f) count these oriented cycles subject to c_t!=f(i_t) in their outgoing rows. Given col_j=f, the remaining row permutations are independent uniform, so every such cycle at another fixed label has probability D^(-l), and excluded cycles have zero probability. Union bound over cycles and the D other labels gives
    E_f <= sum_{l>=2} N_l(f)/D^(l-1).                              (2)
In particular, writing N_l for the unconditioned counts, if M_* bounds SDR multiplicity of distinct sets, the simpler sufficient test is
    M_* [D^(-1)+sum_{l>=2} N_l/D^(l-1)] <= 1.
The actual conditional count in (2) and the difference-cycle exponent in (1) can be much stronger. This test is directly applicable to mixed multiplicities; it does not rely on the random row-label incidence forest or a fixed path cover.

## 5. Bundle-type version and weighted pairwise criterion

When every shared colour belongs to exactly two rows, treat the a_e parallel colours between the endpoints of simple edge e as one type. Private colours are individual types. Start with independent uniform *multiset* row permutations of types. Distinct type sets have equal baseline probability for every type SDR, namely d^(-n) product_{chosen shared types e} a_e. For a changed row in f->g, select the compensation label uniformly among all a_{g(i)} instances of its alternate type. Conditional on f and a chosen g, the selected labels are independent uniform outside j, by label symmetry. The resulting Y is uniform conditional on g: for a given conditional Y the reverse choices are uniform among the a_{f(i)} occurrences, and the forward/reverse total multiplicity products are equal because f and g use the same set of types and agree on unchanged rows.

More explicitly each unordered exchange at j has weight
    w / [(M-1) max(A(X),A(Y)) product_{changed rows i} a_{g(i)}],
where a=1 for a private type. The product is identical under reversal; the sum over compensation choices for fixed g is one. Thus the mass budget and every step of Sections 2–3 still hold, normalizing by the common baseline type-tuple mass. Finally independently align the actual colours of each bundle on their common type labels, as in the path-cover construction. Repeated types then give repeated actual colours, while a distinct type tuple has independent uniform specified colour choices in its selected bundles. Hence the same normalized bound (1) gives a genuine colour column cap. Distinct sets containing two colours from one bundle cannot occur.

For a distinct type set B, its SDRs are the 2^k orientation choices of k vertex-disjoint simple directed cycles relative to a reference SDR (one outgoing edge per row). If their lengths are l_1,...,l_k>=3, the nontrivial difference cycles between any two SDRs are exactly their nonempty set of flipped cycles. Therefore the full compensation term in (1) is
    (2^k/(2^k-1)) [product_{h=1}^k (1+D^(1-l_h)) - 1].           (3)
This is small even when k is large, unlike the naive 2^k D^(-2) estimate.

For each oriented simple cycle C, let e_i denote the outgoing edge at its row i. The conditional counterpart of (2) is
    E_f <= sum_{oriented C} product_{i in C}(a_{e_i}-1_{f(i)=e_i}) / D^(|C|-1).
Define
    E=2 sum_{undirected simple C} product_{e in C} a_e / D^(|C|-1),
and let nu be the largest number of vertex-disjoint simple cycles in the overlap graph. A simple uniform sufficient condition, from (1) and (3), is
    2[(1+D^(-2))^nu-1] + 2^nu E <= 1.                            (4)
When nu=0 all SDRs are unique and the cap is trivial. For nu=1 the exact condition becomes E+D^(-2)<=1/2.

In the sparse regime P=sum_e a_e<=D, let Delta=max weighted row degree and a_max=max a_e. If Delta<D, the symmetric weighted adjacency matrix W has spectral radius <=Delta and tr(W^2)=2 sum a_e^2<=2 a_max P. Every undirected simple l-cycle contributes 2l times its edge product to tr(W^l), with all walk contributions nonnegative. By the spectral theorem tr(W^l)<=Delta^(l-2) tr(W^2). Thus
    E <= (tr(W^2)/D) sum_{l>=3} (Delta/D)^(l-2)/l
      <= 2 a_max Delta/[3(D-Delta)].                             (5)
For d>=4 and n<=d, nu<=d/3; using exp(x)<=1/(1-x) for 0<=x<1,
    2[(1+D^(-2))^nu-1] <= 2 nu/(D^2-nu) < 1/2.
Indeed nu<= (D+1)/3 and D>=3 gives upper bound 8/23<1/2. Hence the explicit sufficient hypothesis
    D >= (1+2^(nu+1) a_max) Delta
implies (4), since its E contribution is <=1/3. In particular for simple unweighted overlaps with nu=1 it is enough that d-1>=5 Delta, far below the previous cubic-in-degree bound. More generally the result is linear in Delta for fixed cycle-packing number and bounded bundle multiplicities. It permits arbitrary overlapping short cycles, high degree, and no compatible path-cover hypothesis.

For n=d,d>=8, P<d and pairwise colours, sparse Hall repair and the union bound give Q10. For example take a diamond (two triangles sharing an edge) with all five bundles of size one, pad to d=48. Its nu=1, Delta=3, and E=190/103823. The bound (4) is 474/103823<1. The parity occupancy criterion fails by exactly 19/384; the graph is not a cactus. This illustrates actual additional scope, not a claim that no other previous proof can cover this example.

## 6. Reproduction and limits

The standalone [exact verifier](../sims/verify_board_switch.py) enumerates all independent boards for five small profiles, carries out every weighted exchange using Fraction arithmetic, and checks nonnegative mass, mass conservation, exact preservation of both ordered tuples at all nontarget labels, unchanged unique SDR sets, and inequality (1) using exact conditional E_f from the enumeration. Outputs (boards, good weighted exchanges, label/set cases with M>=2, cases certified by (1), maximum bound, maximum actual normalized mass):
    (216,18,3,3,1,1/2)
    (13824,768,4,4,4/9,2/9)
    (3456,768,4,4,2/3,4/9)
    (216,36,9,0,2,5/3)
    (13824,4224,20,0,7/3,37/27).
The third profile uses repeated bundle types, and the fourth/fifth are mixed actual-colour profiles. The final two deliberately do not satisfy the sufficient condition; the verifier does not misclassify them as cap laws. The arithmetic checks are supporting evidence, not premises of the analytical theorem.

The remaining main obstacle is the E_f term multiplied by SDR multiplicity when many disjoint cycles occur in one set. A simultaneous multi-label exchange may reduce this cost by exploiting disjoint row-colour transpositions and compensation groups, rather than dividing the input mass budget among ambiguous labels. No unrestricted Q10 or verified original-problem count increment.
