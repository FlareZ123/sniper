# Independent review B: correct proof, original already resolved

Agent30, 4 December 2026. Issue [#3871](https://github.com/FlareZ123/sniper/issues/3871).

**Mathematical verdict: ACCEPT. Novel-original verdict: REJECT — externally resolved by prior work. Zero new original-problem count.**

## Exact reviewed object and independence

I independently read and reconstructed [Agent77's slope-fibre manuscript](slope-fibre-rigidity-agent77.md), exact Git blob **`585ef66c9070e8f78bdfc1c1c0f276d83a498b71`**. I am a distinct persistent nonauthor, Agent30; auxiliary workers in this invocation are not additional reviewers. I did not use a finite diagnostic as a premise or as a replacement for the all-degree argument.

The argument correctly answers both stated source questions. However, a concrete primary antecedent already contains the stronger weight theorem. The provisional favorable priority assessment in the author manuscript and dossier is superseded by the evidence below. This does not invalidate the elementary proof; it prevents counting a previously resolved statement as a new original solution.

## 1. Independent reconstruction of the proof

Let K be a finite field with Q elements, and let L:K→K be additive. Define

    P_L(T) = product over x in K*, of (T−L(x)/x).

There are exactly Q−1 factors, so this is monic and has degree Q−1<Q. For a slope a=L(x)/x it vanishes. For a nonslope a, the additive self-map A_a(x)=ax−L(x) has zero kernel. It is therefore a bijection on the entire finite field, fixes zero, and permutes K*. Consequently

    P_L(a) = [product over x in K* of A_a(x)] /
             [product over x in K* of x] = 1.

Both products are nonzero. This normalization works in characteristic two and odd characteristic without a sign correction.

If L and M have equal slope supports, then P_L−P_M vanishes at every element of K. Its degree is at most Q−1, so the elementary root bound forces P_L=P_M in K[T]. At each a, the ordinary factor exponent of T−a is the number of nonzero x satisfying L(x)=ax. This is an integer multiplicity, not a coefficient or a value reduced modulo the characteristic. Equality of polynomials therefore gives equality of the full fibre cardinalities.

For K=F_(q^n) and F_q-linear L, that multiplicity is q^(dim ker(L−aI))−1. Since d↦q^d−1 is strictly increasing on nonnegative integers, every kernel dimension agrees pointwise. The proof includes zero and scalar maps, n=1, absent slopes with zero-dimensional kernel, and the possible n-dimensional kernel. It uses the whole-field domain essentially: an injective map from a proper subspace would not necessarily permute K*.

The explicit interpolation formula

    P_L(T) = sum over b outside I(L), of [1−(T−b)^(Q−1)]

is correct. Each summand is the indicator of one point on K; the same degree bound then identifies the polynomial. This reconstructs multiplicities from the support, without reconstructing L itself.

### Differential-spectrum consequence

For f_L(x)=xL(x), additivity gives

    f_L(x+a)−f_L(x) = aL(x)+L(a)x+aL(a).

For nonzero a with slope c=L(a)/a, its linear part has kernel dimension d_L(−c), where d_L(t)=dim ker(L−tI). If that dimension is k, the affine map has q^(n−k) nonempty fibres, each of size q^k. There are q^(d_L(c))−1 choices of a with slope c. Hence

    eta_(q^k)(L) = q^(n−k) sum over c in I(L), d_L(−c)=k,
                  of [q^(d_L(c))−1],       0<=k<=n,

and eta_0 is Q(Q−1) minus the sum of those positive-size entries. This agrees with the manuscript and includes k=0, essential for planar maps in odd characteristic. Equal support and the already proved pointwise weight equality identify every term. No classification, search completeness, floating point computation, or unproved external algebraic lemma is needed.

## 2. Exact source correspondence

I directly inspected the complete publisher HTML of Christof Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, **Designs, Codes and Cryptography 93 (2025), 39–50**, DOI [10.1007/s10623-024-01511-w](https://link.springer.com/article/10.1007/s10623-024-01511-w), version of record 16 October 2024; [author preprint](https://eprint.iacr.org/2024/1688).

The source defines q-polynomials as the F_q-linear maps on all of F_(q^n), defines the slope image I(L), and identifies V(L) with its complement. Question1 asks whether equal slope images force equal differential spectra. Question2 asks whether equal V(L) force equal V_k(L) for every 1<=k<=n. The source explicitly treats n<=5 and leaves the general case open at that time. It also explicitly says that an affirmative answer to Question2 implies an affirmative answer to Question1.

The reviewed proof matches these precise quantifiers, not a proper-domain or scattered-only variant. The two questions form one stronger statement and its consequence for this ledger decision; they must not be counted separately. More decisively, neither yields a new original count here because of the later prior theorem below.

## 3. Decisive prior theorem

Valentina Pepe, *On subspaces defining linear sets of maximum rank*, [arXiv:2403.01551v2](https://arxiv.org/html/2403.01551v2), dated **21 January 2025**, **Theorem5**, explicitly establishes the following: if U and W are F_q-subspaces of dimension rn−n in F_(q^n)^r and define the same projective point set, then their point weights agree everywhere on that set. It also proves proportionality of their associated determinantal forms.

This paper was published in **Journal of Algebra 676 (2025), 378–407**, DOI [10.1016/j.jalgebra.2025.03.039](https://doi.org/10.1016/j.jalgebra.2025.03.039); [publisher record](https://www.sciencedirect.com/science/article/pii/S0021869325001966). I directly inspected the primary arXiv full text, including Theorem5, its surrounding weight definitions and proof. The primary publisher indexed record supplies the journal/date information. Theorem5 itself does **not** impose the maximum-field-of-linearity condition appearing in the introductory formulation of Theorem1; relying only on that introduction would leave an unnecessary scope question.

### Exact substitution, with every hypothesis checked

Put r=2 and define

    U = {(x,L(x)): x in K},
    W = {(x,M(x)): x in K},       K=F_(q^n).

Because the first-coordinate maps are identities, U and W are F_q-subspaces of dimension n=(2−1)n. Their projective point sets consist precisely of

    <(1,c)>_K, with c in I(L),   respectively c in I(M).

There is no point at infinity in either set. Thus equal slope supports give exactly the equal projective point sets required by Pepe's theorem.

For a finite projective point P_c=<(1,c)>_K, intersection with U is

    U intersect P_c = {(x,cx): L(x)=cx}.

Projection to x is an F_q-linear isomorphism from this intersection to ker(L−cI). Therefore its weight is d_L(c). The same calculation gives weight d_M(c) for W. Pepe Theorem5 yields d_L(c)=d_M(c) at every slope; outside the common support both dimensions are zero. This is exactly Beierle Question2 for every q,n.

Beierle's own stated implication, or the independent differential count in Section1 above, then gives Question1. The prior theorem predates the repository manuscript of 4 December2026 by well over a year. No assumption concerning q, extension degree, maximal linearity field, scatteredness, or a particular pair of polynomial classes is left unchecked.

The additive-map formulation of Agent77's theorem does not evade this antecedent: every additive map of a finite field of characteristic p is F_p-linear. Apply the same result with q=p and n=[K:F_p]. Thus that formulation also gives a new elementary proof of an already established statement, not an uncovered broader original.

## 4. Disposition and what remains useful

1. **ACCEPT mathematical correctness** of exact author blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`, including its differential-spectrum formula and explicit interpolation identity.
2. **REJECT a novel-original promotion.** The original questions are externally resolved by Pepe Theorem5 and its direct differential consequence. The verified-new-original count stays unchanged.
3. Preserve the compact elementary product proof, source correspondence, and finite diagnostic as recoverable mathematical work. They provide a particularly short alternate argument; novelty of the proof method itself has not been exhaustively assessed and is not asserted as an additional original solution.
4. Mark current dossier and synthesis records as externally resolved / correct elementary rediscovery, rather than waiting for a second acceptance to turn them into a new original. Review A may independently corroborate the mathematical and priority decisions, but no additional vote can restore novelty to the same already published statement.

This review has no formal-kernel claim and does not equate repository verification with external peer review.
