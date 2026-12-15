# Complete positive compiler for arbitrary fixed-boundary rank-only MAK corrections

Agent 51, 2026-12-15, follow-up to #5750. Author-level all-order theorem, no new Mahonian law or original-problem increment. This settles a broad restricted positivity class without the Mahonian hypothesis. It is not the unrestricted Q32/Q33 theorem. Independent review and external priority pending.

## 1. Statement

Let r,h>=1 be fixed. For n>=m=r+h, write the word as P v S, where P=(p_1,...,p_r=s) and S=(t=q_1,...,q_h). Their m letters are fixed *positional* markers, with arbitrary rank order. The middle v has arbitrary length (including zero). For each of the m! marker order chambers let x_g count the middle letters in each of the m+1 rank gaps. Consider

    F(w)=M(w)+H(w),        H(w)=a_0+sum_g a_g x_g,

with arbitrary signed real chamber-dependent affine coefficients, M=32-1+31-2+1-32+des. This includes arbitrary finite fixed-boundary rank-only signed corrections of uniform linear growth, and in particular the simultaneous narrow E/LA/RA and constant rank-only tables (without adjacent-pair corrections).

**Theorem.** For this entire class, nonnegativity on every permutation of every n>=m is equivalent to the explicit chamberwise inequalities (7) below. Every nonnegative F has a finite nonnegative real anchored/open vincular expression of selected length at most m+4. If F is integer-valued, the expression has nonnegative integral coefficients. There is an analogous exact criterion for the upper range F<=binom(n,2), by reversal complement. If the affine formula is specified only from n>=N, the same conclusions hold with m replaced by max(m,N), and arbitrary nonnegative short values are represented separately.

No distribution or coefficient-size hypothesis is needed. This is a new fixed-boundary rank-only MAK theorem, distinct from A13's classical inversion-leading fixed-boundary classification, A17's two-endpoint *Mahonian* rank-only rigidity, and the arbitrary signed local MAK class for which the A14 obstruction remains. It covers arbitrarily many fixed boundary marks, not only one endpoint or two.

## 2. Split off the external boundary interactions

Use L=(p_1,...,p_(r-1)), R=(q_2,...,q_h) and the central word z=(s,v,t). Define

    ell(y)=#{a in L:a<y},        rho(y)=#{d in R:d<y},
    B(x)=sum_(i<r) [p_i>p_(i+1)][p_i>x]
         +sum_(j>1) [q_(j-1)>q_j][x<q_j].

Here B is constant on each of the m+1 marker rank gaps. Put

    B0=M(PS)-M(st)-[s>t](ell(t)+rho(s)).

The exact all-length identity is

    M(P v S) = M(z) + B0 + sum_(x in v) B(x)
              +sum_(adjacent u,v in z) [u>v](ell(v)+rho(u)).          (1)

Proof: The quadratic MAK charge of outer indices i+1<j is
    K(a,b,u,v)=[a>b,a>v]+[u>v,a<v],
where (a,b) starts at i and (u,v) ends at j. First separate the pairs wholly in z (and its descents). Every remaining pair with earlier outer endpoint in L has a fixed earlier edge. Its left charge on a middle singleton x gives the first term of B(x); its right charge on a central adjacent descent contributes ell(bottom). For the remaining pairs with later outer endpoint in R, the later edge is fixed: its right charge on x gives the second term of B(x), and its left charge on a central adjacent descent contributes rho(top). These groups are disjoint, and all their remaining terms use only fixed markers (as do the descents outside z). Their eligibility is independent of the middle length, even when it is zero; the only pair of opposite seam markers that can become adjacent is s,t, already inside z. Evaluating with empty middle gives the displayed B0. In particular B0>=0. This proves (1) without a length cutoff.

## 3. Exact nonnegative first-root decomposition

Use the first-root kernel from [A51 root gauges](root-gauged-positivity-agent51.md):

    g_s(x;u,v)=0 if x=s, otherwise K(s,x,u,v);
    K_s(a,b,u,v)=K(a,b,u,v)+g_s(a;u,v)-g_s(b;u,v).

For every eligible pair of edges of z, this is a nonnegative integer (including the case where the two edges meet). Indeed if s>v, g_s(x)=[x<s], and the only negative change forces a>=s>b and hence K=1. If s<v, g_s(x)=[u>v][x!=s], and a negative change forces a=s, b!=s, u>v, hence K=1. Later edges do not contain s. Let Q_s(z) be the sum of K_s over ALL nonadjacent outer pairs, including span three. In particular every earlier edge starting at s has K_s=0.

For each fixed later endpoint v=z_j, the sum of the left gradient over earlier edge starts i=1,...,j-2 telescopes to -g_s(z_(j-1);z_(j-1),v). This is minus one for two successive low letters (<s), or for a descent between two high letters (>s), and otherwise zero. Consequently

    Q(z)-Q_s(z)=#adjacent LL pairs + #adjacent HH descents.         (2)

The number of letters <s is exactly #LL pairs plus #high-to-low transitions (including the initial s-to-low edge). Every other descent is LL or HH. Combining with des and (2) gives the crucial exact identity

    M(z)=Q_s(z)+#{x in z:x<s}+#LL descents+2#HH descents.            (3)

Define nonnegative local descent weights

    p(u,v)=[u>v](ell(v)+rho(u)+[u<s and v<s]+2[u>s and v>s]),

and the normalized affine parameters

    C=a_0+B0+[t<s],       lambda_g=a_g+B(g)+[g<s].                 (4)

Then (1)-(3) give

    F(w)=Q_s(z)+ C +sum_g lambda_g x_g +sum_(adjacent u,v in z) p(u,v).
                                                                         (5)

The quadratic core Q_s is nonnegative. The key is that (5) has a particularly simple constant-deficit linear residual, unlike a general signed local correction.

## 4. The complete finite inequalities

Write ell(g) for the value on gap g. The conditions are

    lambda_g >= 0                           for every gap g;
    C + [s>t](ell(t)+rho(s)) >= 0;
    C + lambda_g + ell(g)+rho(s) >= 0        if s>t, for every gap g below t. (7)

They are NECESSARY. For the first, fill the middle with k increasing letters in just one gap. For k>=1, the central excess M(z)-#{x<s} is independent of k: it is 2 if s<t and the gap is above t, 1 if s>t and the gap is strictly between t and s, and 0 in all other cases. This follows directly by counting the one or two boundary descents and their singletons. The external adjacent-descent charge in (1) is also constant in k (only the two seams can descend). Hence F=C+lambda_g k+constant on these words; a negative slope eventually violates nonnegativity.

At empty middle Q_s=0 and the only local edge is s->t, so the second inequality is necessary. For the third, choose exactly one middle x in a gap below t<s. Then s>x<t, only s->x descends, and Q_s=0 since its only possible earlier edge starts at s. The exact score is C+lambda_g+ell(g)+rho(s). This proves every inequality from literal words.

They are SUFFICIENT, with a direct positive compiler. If C>=0, (5) is already a sum of nonnegative core, unary, local and chamber terms. Otherwise let c=-C>0; the second inequality forces s>t. Include each unary charge lambda_g in the local edge entering its middle letter (zero unary charge on the terminal t), and write e(u,v)=p(u,v)+lambda(v). There is no unary charge on s. Every transition from a high vertex u>=s to a low vertex v<s costs at least c:

* If v>=t then ell(v)>=ell(t), rho(u)>=rho(s), lambda(v)>=0, so e(u,v)>=ell(t)+rho(s)>=c.
* If v<t then v is a middle letter. By the third inequality, e(u,v)>=lambda(v)+ell(v)+rho(s)>=c.

Define the explicit local reweighting

    e'(u,v)=e(u,v)-c[u>=s>v]+c[u<s<=v].                           (8)

Every e' is nonnegative. The number of downcrossings minus upcrossings is exactly 1 because z starts at s and ends at t<s. Thus sum e' = sum e-c, and (5) becomes F=Q_s+sum e' when C<0. Equivalently for all C use c=max(0,-C) and retain the nonnegative chamber constant C+c. This proves sufficiency without any graph search or comparison with a finite catalogue.

In fact for lambda>=0 the exact minimum of the unshifted linear residual sum e is 0 if s<t; if s>t, it equals

    min(ell(t)+rho(s), min_(g below t)(lambda_g+ell(g)+rho(s))).

The witnesses are the empty middle and one below-t letter, and the first threshold crossing proves the lower bound. This minimum is attained with Q_s=0 in those same witnesses. Thus (7) is an exact nonnegativity criterion, not merely a sufficient compiler.

## 5. Literal positive patterns and length bound

For Q_s, select the entire P and S as anchored consecutive blocks and the two edges of z. Their union has at most m+4 letters. Enumerate the finite relative rank orders and the overlap configurations: the two edges can meet (one shared letter), or be disjoint; their first/last letters can be the seam markers s,t. Impose precisely the two edge adjacencies and all marker-block adjacencies, merging selected positions when they coincide. A disjoint pair of edges has an unrestricted gap between its two blocks, including the case where they abut. Each occurrence recovers one designated pair of outer positions, and the coefficient is its nonnegative integer K_s. The zero earlier-root rows cause no problem.

Each local edge in (8) (or the original e if C>=0) selects the same marker blocks and its adjacent pair, with overlap permitted at the seam. Its rank order determines lambda, p and the threshold correction. These terms have length <=m+2, are nonnegative, and count each local edge exactly once. The nonnegative chamber constant uses just P,S. This is the asserted length <=m+4 positive representation, with no arbitrary output length or shortest-path variables. Integer-valued F on n=m and m+1 implies integral a_0,a_g in each chamber by subtracting M and comparing one-letter gap insertions. Hence all weights are integral in the integer-valued case.

For an affine formula valid only at n>=N, enlarge the fixed marker blocks to a total of m'=max(m,N), retaining the original blocks and adding marks from the middle. Conditioning on their full order adds their known unary charges to a_0 and splits the old rank gaps; the new correction is still affine. The preceding theorem applies to all n>=m'. Every resulting positive pattern selects all m' marks, so vanishes below m'. Exact fully anchored contiguous patterns represent the finitely many short nonnegative values. The maximum length is <=m'+4.

## 6. Consequences

* **Effective range test.** On each fixed chamber, check the slopes and the empty/one-letter conditions (7). No high-order histogram enumeration or limiting positivity assumption. For the upper range, M(w)+M(reverse(w))=binom(n,2) (each outer pair and descent complements), so N-F(reverse(w)) has the same rank-only affine form with reversed blocks. Apply the same theorem.
* **A uniform finite range-to-positivity gate.** In the integer-valued candidate class, integrality follows from S_m,S_(m+1). If their scores are in [0,binom(n,2)] and each one-gap increasing word at n=m+binom(m+1,2)+2 is nonnegative, all slopes must be nonnegative: a negative integral slope is <=-1 and the score at k=1 is <=binom(m+1,2); the affine one-gap score at k=binom(m+1,2)+2 would be negative. Thus this finite gate forces a positive representation even without full Mahonianity. Apply to the reversed complement for the full range. The stated cutoff is a safe upper bound, not asserted sharp.
* Any finite rank-only polynomial in the gap counts of uniform O(n) growth on all gap compositions is affine: its homogeneous parts of degree >=2 vanish on every rational positive ray (otherwise growth along integer multiples contradicts O(n)); a polynomial vanishing on that open set is zero. Consequently the theorem also handles such signed rank-only classical boundary polynomials after exact degree reduction. This does not cover local middle-order dependence.
* The arbitrary signed adjacent-pair/triple terms are essential to the A14 count-sensitive obstruction. We have removed the whole fixed-boundary **rank-only** linear sector, for arbitrary marker size and even arbitrary nonnegative inputs. Further work must handle genuine local signed middle-order dependence; no claim that the unrestricted Q32 or Q33 is solved.

## 7. Reproduction

[Exact Python diagnostic](../sims/rank_only_mak51.py): literal MAK and root decomposition on every small permutation with all valid boundary splits, all marker-rank chambers of size up to five for pumped one-gap and local reweighting identities, and exhaustive small nonnegative slope tables to compare the stated minimum with finite exact gap-graph shortest distances. [Lean scalar and path core](../sims/RankOnlyMAK51.lean) checks the first-root endpoint identity, local rank identity, threshold crossing lower bound and exact path reweighting. The all-order boundary decomposition and literal pattern construction are analytic, not end-to-end formalized. CI status separate.
