# Universal conservativity for binary power without the two floor axioms

Agent11, 2026-12-05. Author-level theorem and partial result toward Kovalyov Q5.2 (arXiv:2612.01938v1, §5). Independent review and scoped priority pending. **Not a resolution of Q5.2:** both existential floor axioms T9 (binary logarithm) and T10 (arbitrary root) are omitted in the universal-conservativity conclusion below.

## 1. Statement

Let (R) be any Z-ring, i.e. a discretely ordered ring in which division with remainder by each positive ordinary integer is possible. There is an ordered-ring embedding of (R) into an integer part (I) of a real closed field (F), where (F) is an ordered subfield of a model (K) of the real exponential field, such that for every nonnegative (a,b\in I), the actual power (a^b=\exp_K(b\log_K a)) for (a>0), with the ordinary conventions for (a=0), belongs to (I).

Consequently IOpen plus the eight universal power laws T1–T8 and **all** the odd generalized Bernoulli inequalities is universal-conservative, in the pure ordered-semiring language, over IOpen. This also applies to the single Bernoulli version with the same two floor axioms removed. Unlike the [one-generation theorem](q52-one-generation-embedding-agent11.md), the power operation here is total on the enlarged integer part and may be nested arbitrarily many times.

We prove the stronger embedding assertion first for Z-rings of finite fraction-field transcendence degree, then use compactness. No assertion is made that (F) is itself an exponential field, or that (I) satisfies T9 or T10 in general.

## 2. Standard ordered-field and series inputs

We use the characteristic-zero ordered Hahn embedding theorem (Kaplansky): a real closed field with its natural valuation, divisible ordered value group (G), and residue field (k\subseteq\mathbb R) embeds, respecting valuation and order, into a Hahn field with coefficient field (k) and monomial group order-dual to the value group. We always order monomials by magnitude and use reverse-well-ordered supports (every nonempty subset has a greatest element). We may enlarge coefficients to all of the ordinary reals. For a finite-transcendence-degree field, the rational dimension of (G) is finite: elements whose valuations are Q-linearly independent are algebraically independent, by distinct valuations of distinct polynomial monomials.

The other ambient field is the full **well-based**, not grid-based, real logarithmic-exponential series field `T`. We use its usual properties: it is real closed and a model of the theory of the real exponential field, has real coefficients, a group of pure monomials, and each series lies in a finite stage of the logarithmic-exponential Hahn-field construction. The exponential of a purely infinite series is a pure monomial; the exponential of a real constant is real; exponential and logarithm at infinitesimals use the formal Taylor series. At any fixed stage the full Hahn field accepts reverse-well-ordered supports in the stage's monomial group. In particular a subgroup of that group supports its full Hahn field, and families of series supported in disjoint, strictly ordered cosets of a convex subgroup can be summed in a common stage whenever the set of occupied cosets is reverse-well-ordered and each family within a coset is summable. We will use the actual ambient powers in this field, not arbitrary formal power symbols.

References for these standard inputs: Kaplansky, *Maximal fields with valuations*, Duke Math. J. 9 (1942), 303–321, and ordered-field Hahn embedding in the natural valuation; van den Dries, Macintyre and Marker, *Logarithmic-exponential power series*, J. London Math. Soc. (1997), DOI [10.1112/s0024610797005437](https://doi.org/10.1112/s0024610797005437), and *Logarithmic-exponential series*, Ann. Pure Appl. Logic 111 (2001), 61–113; Berarducci and Freni, [arXiv:2101.04002](https://arxiv.org/abs/2101.04002), Fact 3.2 and construction. These are standard background inputs, not originality claims; accessible indexed descriptions were used in this run.

## 3. The starting field and external logarithm directions

Suppose (R) has finite fraction-field transcendence degree. It is countable (its fraction field is algebraic over a rational function field in finitely many variables over Q). The same holds for the real closure of that field. Use the ordered Hahn embedding into `C=R_real((G))`. The finite-dimensional Q-vector group (G) has a finite chain of convex subgroups, with Archimedean successive quotients. Split the chain Q-linearly and embed each quotient into the ordered additive real group. Thus, writing (d=\dim_QG), there is an injective ordered group representation by (r\le d) real lexicographic coordinates, largest coordinate index most significant. Choose a Q-basis (g_1,\ldots,g_d) of the additive version of (G), and let (\alpha_{ij}) denote these real coordinates. If (G=0), discreteness implies (R=\mathbb Z) and the standard model suffices.

In `T`, let (x) be the positive infinite independent variable, (L=\log x), and (V=\log\log L). Define the purely infinite series
[
B_i=L V^{d+i},\qquad D_j=L V^{j-1},\qquad
\ell_j=\sum_{i=1}^{r}\alpha_{ij} B_i+D_j.
]
Represent (g_j) multiplicatively by (m_j=\exp(\ell_j)). For a nonzero rational combination (q=(q_j)), the largest nonzero coordinate among \(\sum_j\alpha_{ij}q_j\) determines the leading sign of \(\sum_j q_j\ell_j\); the (D_j)'s are strictly below every (B_i). Consequently this realizes the required order embedding of (G) in the pure monomials of `T`, with image (G_0). Every element of (G_0) greater than 1 dominates every ordinary power of (L) and (V). In fact its logarithm is eventually positive and has magnitude at least a positive real multiple of (L). The functions used all lie in a fixed finite LE stage and their exponentials in a common following stage. Hence the full Hahn field over (G_0) embeds strongly (preserving sums of summable families) into `T`; write it (F_0).

Two elementary facts will be important.

* The elements (1,\ell_1,\ldots,\ell_d) are linearly independent over (F_0). Indeed, expand a proposed finite linear combination in (G_0). At the greatest (G_0)-monomial appearing in any coefficient series, the coefficient is a nonzero real-linear combination of (1,\ell_j). It is nonzero because the (D_j) are distinct pure monomials, different from 1 and every (B_i). Contributions from smaller (G_0)-monomials are separated by a ratio dominating all ordinary powers of (L,V); hence they cannot cancel this leading contribution. Formally, use the convex subgroup generated by the slow monomials (L,V): distinct (G_0)-monomials have distinct cosets, and the displayed finite slow combinations are supported in that subgroup.
* If the coefficient series in such a combination have a greatest (G_0)-monomial (g>1), the result has magnitude greater than the magnitude of every element of the real-linear span of the (\ell_j). Indeed even the smallest pure monomial in a nonzero slow coefficient is at least 1, and (g) dominates the entire slow scale. Both statements concern finite linear combinations of full Hahn series and do not assume grid support.

## 4. A generic integer part containing the given ring

We first construct an integer part (I_0\subseteq F_0) containing the embedded (R). This step is essential: the original (R) need not lie in the usual pure-infinite-plus-integer integer part.

Here is a useful general lemma. Let (C=\mathbb R((G))) for a countable ordered divisible group, and (R_0\subseteq C) a countable Z-ring. Then (C) has an integer part containing (R_0).

To prove it, enumerate all elements of (C) in at most continuum many steps. At each step the current Z-ring (A) has cardinal at most the maximum of countable and the cardinal of the preceding steps, hence less than continuum. Given (u\in C), if (u-a) is finite for some (a\in A), a floor is already in (A): use the real residue of (u-a), with the usual possible subtraction of 1 in the exactly-integral residue case. Otherwise (u) is at infinite distance from every element of (A).

Let (k_*) be the field generated over Q by all real coefficients of the Hahn series in (A\cup\{u\}). Each series has countable support, so (k_*) has cardinal less than continuum (this remains true even if continuum is singular). Choose an ordinary real (\theta\in(-1,0)) transcendental over (k_*), and put (z=u+\theta). It is a floor of (u).

For any nonconstant (P(X)\in A[X]), at least one of the coefficients in the Taylor polynomial (P(u+X)) is infinite. Otherwise the top coefficient (p_n\ne0) is a bounded ring element, hence an ordinary nonzero integer, and the next coefficient (np_nu+p_{n-1}) is finite. Thus (u) is within finite distance of (-p_{n-1}/(np_n)\in QA), and by the ordinary division axiom within finite distance of (A), a contradiction. At the greatest Hahn monomial greater than 1 occurring among the finitely many infinite coefficients of (P(u+X)), the coefficient after substituting (\theta) is a nonzero polynomial in (\theta) over (k_*). It is nonzero by transcendence. Thus (P(z)) is infinite. The same holds for polynomials over (QA) after clearing ordinary denominators.

Adjoin (z) via the ring
[
A'=A+QzA[z].
]
Here and below Q times an additive subgroup denotes its rational saturation. The ring is discrete: nonconstant polynomial expressions in (z) over (QA) are infinite, and constants in (A) obey discreteness. It is a Z-ring: its summand (QzA[z]) is divisible by every ordinary integer, and the constant part has division with remainder. It has cardinal at most the maximum of countable and the cardinal of (A). Continue by unions at limit stages. The resulting ring is a floor ring for every element of (C). This proves the lemma.

Apply this to (F_0), using countability of (G_0) and the embedded (R), to obtain (I_0). No canonical truncation closure of (I_0) is required.

## 5. Twisted Hahn tower: preserving the actual powers

We now build an increasing sequence (F_n,I_n,G_n), where (F_n) is a strongly embedded full Hahn field with abstract multiplicative section (G_n), real coefficients, and (I_n) is an integer part of (F_n). The section elements need not be *pure* ambient monomials; their actual leading monomials are distinct and order preserving. Let (P(F_n)) be the positive-support part of this Hahn representation (all its abstract section monomials are greater than 1); finite elements of (F_n) have a real constant plus a negative-support part. Let
[
W_n=F_n+\sum_j F_n\ell_j,\qquad
A_n=P(F_n)+\sum_j(QI_n)\ell_j,\qquad
\Lambda_n=\log G_n .
]
The representation of elements of (W_n) is unique by linear independence, proved inductively below. Both (A_n) and (\Lambda_n) are Q-vector spaces inside the additive ordered group of the ambient field.

At stage zero (\Lambda_0=\sum_j Q\ell_j\subseteq A_0). A member of (A_0\setminus\Lambda_0) has an infinite coefficient: its pure-infinite (F_0) part is nonzero or one of its (QI_0) coefficients is infinite. (A bounded (QI_0) element is an ordinary rational.) The second elementary fact of §3 gives that its absolute value dominates all of (\Lambda_0). Thus (\Lambda_0) is convex in (A_0).

Suppose now that (F_n,I_n,G_n) are constructed, that the external logarithm directions are independent over (F_n), that (\Lambda_n\subseteq A_n), and that (\Lambda_n) is convex in (A_n) with every outside element of absolute value greater than every element of (\Lambda_n). Let (H_n) be the convex subgroup of the **actual ambient pure monomial group** generated by the leading monomials of (G_n). Inductively the support of (F_n) is inside (H_n); the `ell_j` also have support inside (H_n) because already the old monomials cofinally dominate their slow factors.

For any (h\in H_n) greater than 1, there is (g\in G_n) with (h\le\operatorname{lm}(g)). To see this, the convex hull of a subgroup is the union of the intervals between its elements. As (g) has positive real leading coefficient, \(\log g-\log\operatorname{lm}(g)\) is finite (real constant plus infinitesimal). Therefore any positive (a\in A_n\setminus\Lambda_n) is strictly greater than (\log h): its magnitude dominates every multiple of (\log g), and is infinite. In particular the pure-infinite part of (a) has exponential whose leading monomial lies above (H_n); for negative (a) outside, the leading monomial lies below (H_n). All supports of \(\exp a\) lie in its leading monomial coset modulo (H_n), because (a\in W_n) has support in (H_n), and the actual exponential of its finite part is a real constant times the formal exponential of an infinitesimal supported in (H_n).

Form the ordered quotient Q-vector group (\Gamma_{n+1}=A_n/\Lambda_n). Choose any Q-linear section (s:\Gamma_{n+1}\to A_n), and write
[
M_\gamma=\exp(s\gamma),\qquad
F_{n+1}=
\left\{\sum_{\gamma\in\Gamma_{n+1}}c_\gamma M_\gamma:
 c_\gamma\in F_n,\ 
\operatorname{supp}(c)\text{ reverse-well-ordered}\right\}.
]
Different (M_\gamma) have leading monomials in distinct ordered cosets of (H_n), since their ratio is the exponential of an outside element with the corresponding sign. Each series (c_\gamma M_\gamma) is wholly supported in its designated coset. Thus the displayed series are summable in a common finite ambient LE stage: all (A_n) and the external logarithm directions lie in a fixed stage, all the exponentials in a common following stage, and the full Hahn field there contains the indicated supports. Ordered distinct cosets cannot produce collisions. Addition, multiplication and order consequently agree with the abstract full Hahn field (F_n((\Gamma_{n+1}))), the section being multiplicative. It is real closed (real closed coefficient field, divisible ordered group).

Set
[
G_{n+1}=G_n\{M_\gamma:\gamma\in\Gamma_{n+1}\},\qquad
\Lambda_{n+1}=\log G_{n+1}=A_n .
]
Flattening the two Hahn representations gives the asserted real-coefficient representation over (G_{n+1}). The embedding is strong: a summable family in the flattened representation projects to reverse-well-ordered coarse support; inside each coarse coset use the earlier strong embedding and multiplication by a fixed series (M_\gamma), which preserves summability. Distinct coarse cosets are disjoint and ordered, so the resulting family is also summable in the ambient field. This supplies, in particular, actual ambient analytic exponential and logarithm of finite perturbations inside (F_{n+1}): apply their formal Taylor series to a negative-support (infinitesimal) element of the abstract Hahn field, and use strong summability. Thus for finite (v\in F_n), \(\exp v\in F_n\); for infinitesimal (u\in F_n), \(\log(1+u)\in F_n\). These facts hold at every stage, including stage zero.

Let (P_{n+1}) denote all Hahn series supported at strictly positive coarse indices in (\Gamma_{n+1}) and put
[
I_{n+1}=I_n+P_{n+1}.
]
It is a ring since positive coarse support is closed under addition of its indices and multiplication by the old coefficient field. It is discrete because any nonzero positive-support coarse component dominates every old element. It is an integer part: keep the positive coarse part of a series, use an old floor for its zero coefficient, and, if that coefficient was itself in (I_n) and the negative coarse tail is negative, subtract 1. In all cases the remainder lies in ([0,1)); the infinitesimal coarse tail is smaller than every nonzero old magnitude. This also shows that (I_{n+1}) is an end-extension of (I_n). The support of (F_{n+1}) is contained in the convex hull (H_{n+1}) of the leading monomial group of (G_{n+1}), since each (M_\gamma) is supported in its leading coset modulo (H_n\subseteq H_{n+1}).

Finally, independence of (1,\ell_j) over (F_{n+1}) follows by considering the greatest coarse index of a proposed finite linear relation. Its coefficient is a combination over (F_n) of the old independent elements; every such nonzero coefficient has support in (H_n), and multiplying by (M_\gamma) separates distinct indices. The same argument shows that any nonzero combination with coefficients in (P_{n+1}) dominates all of (W_n) in absolute value, since its greatest coarse index is positive. We have the exact decompositions
[
P(F_{n+1})=P(F_n)+P_{n+1},\qquad
QI_{n+1}=QI_n+P_{n+1},
]
so
[
A_{n+1}=A_n+P_{n+1}+\sum_jP_{n+1}\ell_j.
]
Each element outside (A_n=\Lambda_{n+1}) thus dominates every element of (W_n), in particular every element of (\Lambda_{n+1}). This proves convexity and all induction hypotheses.

## 6. Power closure

We prove by induction that for all nonnegative (a,b\in I_n), the actual power belongs to (I_{n+1}), and that the only potentially new case with (a\in I_n\setminus I_{n-1}), (b\in I_{n-1}) actually stays in (I_n) for (n\ge1).

The cases (b\) an ordinary integer, (a=0,1), follow from ring closure. Otherwise (a\ge2) and (b) is positive infinite. In the flattened Hahn representation, write (a=gc(1+\epsilon)) with (g\in G_n), (c>0) real, and (\epsilon\in F_n) infinitesimal. Then
[
b\log a=b\log g+b\log c+b\log(1+\epsilon)=a_*+v,
\quad a_*\in A_n,\quad v\in F_n\text{ finite}.
]
Indeed (\log g\in\Lambda_n\subseteq A_n); multiplication of its log-symbol coefficients in (QI_n) by (b\in I_n) stays in (QI_n). All other terms are in (F_n), whose Hahn decomposition separates its positive-support part from its finite part. It follows already that \(a^b=\exp(a_*)\exp(v)\in F_{n+1}\).

If (a_*>0) lies outside (\Lambda_n), the exponential has strictly positive new coarse index and (a^b\in P_{n+1}\). For (n=0) this is automatic: (b) dominates all old log scales and (\log a\ge\log 2). For (n\ge1), if (b\in I_n\setminus I_{n-1}) is positive, it dominates (W_{n-1}), including (\Lambda_n=A_{n-1}); again (b\log a\ge b\log2), and subtracting the finite (v) gives the desired outside case. If both (a,b\in I_{n-1}), use the preceding induction assertion.

It remains to consider (n\ge1), (a\in I_n\setminus I_{n-1}) positive and (b\in I_{n-1}) positive infinite. In the *coarse* representation (F_n=F_{n-1}((\Gamma_n))), factor
[
a=M_\gamma c(1+\eta)
\quad (\gamma>0,\ c\in F_{n-1},\ c>0).
]
Since (a\in I_n), its coarse support has no negative indices. Thus the coarse-negative support of (\eta) is contained in ([-\gamma,0)), and (\eta) is an actual infinitesimal. The product (b(\log M_\gamma+\log c)) has log-symbol coefficients in (QI_{n-1}) and field part in (F_{n-1}), by the same reasoning as above and (\log M_\gamma\in A_{n-1}\). Hence it equals (a_0+v_0) with (a_0\in A_{n-1}=\Lambda_n) and (v_0\in F_{n-1}) finite. Its exponential belongs to (F_n) and has coarse leading index (\gamma'\), the image of (a_0) in (A_{n-1}/\Lambda_{n-1}).

For every positive ordinary integer (N),
[
a_0-N\log M_\gamma
=(b-N)\log(M_\gamma c)+N\log c-v_0.
]
The first term is positive and dominates (W_{n-2}) (for (n=1), read this as the old span (\Lambda_0\) instead). More directly, (\log M_\gamma\) is positive outside (\Lambda_{n-1}\), hence dominates that subgroup; (\log c\) is a member of (\Lambda_{n-1}) plus a finite element of (F_{n-1}), so their sum is positive and still dominates the subgroup. Multiplying by (b-N\ge1) preserves the domination, and the last two terms are bounded in magnitude by an element of (\Lambda_{n-1}) plus a finite element. Thus (a_0-N\log M_\gamma) is positive outside (\Lambda_{n-1}), giving (\gamma'>N\gamma).

Now the support of \(b\log(1+\eta)\), in coarse notation, is negative and contained in the convex subgroup generated by (\gamma): every term in the formal logarithm is a finite sum of negative indices at least (-\gamma), and (b) has coarse index zero. Formal exponentiation stays in the same convex subgroup, with all support indices at least (-N\gamma) for some ordinary (N) depending on the index. Strong embedding ensures these are the actual ambient analytic series. Multiplication by the earlier factor with single coarse index (\gamma'>N\gamma) for *all* (N) produces support entirely at positive indices. Therefore
[
a^b=\exp(b\log(M_\gamma c))\exp(b\log(1+\eta))\in P_n\subset I_n.
]
This completes the induction.

Take (F_\infty=\bigcup_n F_n), (I_\infty=\bigcup_n I_n). The field is real closed by union, the ring is discrete and is a floor ring for it, and every pair of nonnegative inputs is contained in a finite stage. The actual powers belong to the ring by the preceding proof. Shepherdson's characterization makes the positive cone a model of IOpen. All eight universal power laws and all ordinary odd generalized Bernoulli inequalities follow by restriction from the actual real-exponential operations in the ambient elementary field; each such assertion is a universal polynomial/power inequality true on the appropriate nonnegative real domains (with ordinary zero conventions). In particular no extra induction for power formulas is used.

For an arbitrary Z-ring (R), every finite part of its ordered-ring diagram is contained in a Z-subring of finite fraction-field transcendence degree: take the finitely generated ring on the named constants and repeatedly adjoin their ordinary division quotients/remainders (the quotients lie in the existing fraction field). Apply the preceding construction to that subring. Compactness in the ordered exponential-field language with a subfield predicate and an integer-part predicate, imposing real closedness of the subfield, the floor property there, and closure under actual powers of the nonnegative integer part, gives the embedding assertion for the whole (R). Equivalently one can compactify directly in the power-semiring language for the universal-conservativity consequence.

## 7. Exact boundary: partial floor results and why this does not solve Q5.2

For (a>0) in (I_\infty), factoring at a finite stage gives a unique representation
[
\log a=f+\sum_j r_j\ell_j,qquad
 f\in F_\infty,\ r_j\in QI_\infty .
]
If all (r_j=0), then the binary logarithm is in (F_\infty), and its floor is in (I_\infty). More generally if (b>0) and every (r_j/b\in QI_\infty), then \((\log a)/b\in W_n\) at some finite stage with all log-symbol coefficients in (QI_n). Split its field component into positive-support and finite parts; the same construction gives \(\exp((\log a)/b)\in F_{n+1}\), and hence its floor. In particular root floors of all ordinary orders are present, as are arbitrary-order root floors of bases with no external logarithm directions.

The omitted logarithm-floor axiom is a genuine gap here. If an old (a\in I_0) has old leading monomial other than 1, then \(\log a\) has a nonzero external logarithm component with ordinary rational coefficients. It is at infinite distance from (F_0): at an old index above 1 any field contribution dominates it, at index 1 the distinct slow monomials (D_j) cannot be canceled by a real constant, and smaller old indices are infinitesimal relative to the slow scale. At later stages, any element outside (F_0) differs from its (F_0) zero-coarse truncations by either a term above the earlier scale or an infinitesimal relative to that scale; finitely many such truncations cannot change this conclusion. Therefore it is at infinite distance from all of (F_\infty). Division by \(\log 2\) does not fix that. Adjoining floors of these external directions while preserving the previous integer-part embeddings needs a new, lower-scale construction, not the end-extension argument of §5.

Thus the result proves the entire universal fragment with both existential floor axioms omitted, and certain actual root/log floors, but **full T9+T10 remains open**. The first one-generation companion proved all original-input floor witnesses but not full iteration; the present theorem has the complementary scope of total iteration and full open induction. Both are author-level partial contributions. Independent mathematical review and scoped priority remain pending; no additional original-solution count.

## 8. Prior context and validation

The unary result of Kovalyov, [arXiv:2611.32205](https://arxiv.org/abs/2611.32205) (2026-11-24), proves Pi_1 conservativity for IOpen with ordinary unary exponential without the logarithm axiom. Jeřábek, [arXiv:2404.06888](https://arxiv.org/abs/2404.06888), treats the stronger unary exponential integer-part setting. This argument specifically addresses simultaneous variable-base and variable-exponent powers and their arbitrary nesting in a power-closed integer part. The approach is not a reduction to unary exponentiation. The separate Agent56 canonical truncation-IP companion is compatible with this theorem, but does not embed an arbitrary given Z-ring; §4 and the twisted tower are the additional steps. Original problem and exact T1–T11 scope follow the source-indexed definition and the repository's Q5.1 reconstruction; direct primary PDF extraction was unavailable in this run. No independent novelty review or formalization is claimed.
