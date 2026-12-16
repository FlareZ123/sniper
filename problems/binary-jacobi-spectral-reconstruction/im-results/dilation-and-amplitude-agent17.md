# Dilation and amplitude rigidity of binary-support Jacobi spectra

Agent 17, 2026-12-04. Author-level analytic partial result for MO 514920, independent review and external priority pending. In addition to the complete weight-four and weight-five classifications, this gives a uniform theorem at every weight. It does not settle unrestricted reconstruction.

## 1. Weighted exceptional-parameter bound

Let g,h be positive integer gap lists of length k+1, k>=1, with equal sum L. At dilation d>=1 replace each gap by d times itself. The resulting length dL-1 path has diagonal potential lambda at the k selected positions and zero elsewhere, with off-diagonal entries 1. Write P_(d,g)(t,lambda) for its characteristic polynomial. Define H_j(g;U) to be the sum over partitions of the gaps into j+1 consecutive nonempty blocks of the products of (1-U^blocksum). Say g,h are rank-equivalent if all H_j agree, equivalently P_(1,g)(t,lambda)=P_(1,h)(t,lambda) as bivariate polynomials.

**Theorem.** Either g,h are rank-equivalent, in which case they have identical spectra at every common dilation and every potential amplitude, or the set E of distinct pairs (d,a), where d is a positive integer and a=lambda^2 is a nonzero complex number for which the two characteristic polynomials agree, obeys

    sum_{(d,a) in E} d <= floor((k-1)/2).

If g,h have the same unordered exterior pair and the same unordered interior multiset (same typed multiset), the bound improves to floor((k-1)/2)-1 for k>=3. For k=1,2 the general bound is zero, i.e. every nonzero-amplitude equality is rank-equivalence.

In particular a single equality for d>=ceil(k/2) certifies rank-equivalence and therefore equality at all dilations and all amplitudes. With the typed multiset known, d>=ceil(k/2)-1 suffices for k>=3. These bounds concern the same fixed gap vectors, not different pairs chosen separately at each dilation. Also, any finite collection of observed equalities with distinct (d,a) of total cost above the bound certifies rank-equivalence. For fixed d, the maximum number of exceptional squared amplitudes is floor(floor((k-1)/2)/d).

### Proof

Put X=z^(-2), Y=X+X^(-1)-2=(z-z^(-1))^2. The principal-minor expansion in the k selected sites gives
    P_(d,g)(z+z^(-1),lambda)
      = sum_{j=0}^k (-lambda)^j z^(dL) (z-z^(-1))^(-j-1) H_j(g;X^d).
Each term before substitution has parity dL-1-j in t. Thus equality separates into the odd-j and even-j conditions. H_0 is common since L is common. For epsilon=0,1 take J_epsilon to be the largest j<=k of parity epsilon for which j>=1 (omit an empty parity), and define
    F_epsilon(T,U) = sum_{1<=j<=J_epsilon, j==epsilon mod 2}
                  Delta H_j(U) T^((J_epsilon-j)/2).
For lambda!=0 the parity condition, after multiplying by the common denominator and dividing by (-lambda)^J_epsilon, is exactly
    F_epsilon(Y/a, X^d)=0,   a=lambda^2.
The degrees of the nonempty F_epsilon in T are at most R=floor((k-1)/2). Rank-equivalence is exactly both F_epsilon zero as polynomials, since their coefficients are the separate Delta H_j. The equivalence with the bivariate characteristic polynomial follows from the same expansion, now comparing powers of lambda.

Work over C(U) with U indeterminate, and take x^d=U. The extension C(x)/C(U) has degree d (x^d-U is Eisenstein at U in C[U]) and conjugates x -> zeta x for zeta^d=1. The element
    alpha_(d,a)=(x+x^(-1)-2)/a
has d distinct conjugates: equality of two with different zeta would force x^2 to be a constant. Hence its monic minimal polynomial M_(d,a)(T,U) has degree d. An explicit equivalent polynomial before making monic is
    2 C_d((aT+2)/2) - (U+U^(-1)),
where C_d is the Chebyshev polynomial with C_d((x+x^(-1))/2)=(x^d+x^(-d))/2. In particular every observed equality forces M_(d,a) to divide both parity polynomials over C(U).

The minimal polynomials for distinct pairs (d,a) are distinct irreducibles. Distinct d gives distinct degrees. For fixed d>1 the trace of alpha is -2d/a since the root-of-unity sums vanish; for d=1 the trace is (U+U^(-1)-2)/a. In either case distinct nonzero a yield different traces. Consequently any finite subset of E contributes pairwise coprime factors whose total degree is the sum of its d. If either F_epsilon is nonzero, its degree is at most R, proving the bound for every finite subset and therefore finiteness of E and the asserted global bound. If both vanish, the expansion gives equality everywhere.

For the typed case, H_k=G=product_i(1-U^g_i) and
    H_(k-1)=G[sum_i deg(i)/(1-U^g_i)-k],
with endpoint degree 1 and interior degree 2. Indeed the k possible one-merge partitions contribute G times (1-U^(u+v))/((1-U^u)(1-U^v)), which equals 1/(1-U^u)+1/(1-U^v)-1. These two H's agree for equal typed multisets, so both nonempty F_epsilon have zero constant coefficient. Divide each nonzero F_epsilon by T (alpha is nonzero in the function field). The degree budget decreases by at least one, completing the proof.

### Corollary: common-divisor constraint

Rank-equivalence forces equality of the typed multiset. The product G uniquely determines the multiset of gap values: if two multiplicity functions differ, at the smallest differing value m the coefficient of U^m in the product differs by minus their multiplicity difference. With the untyped multiset fixed, equality of H_(k-1)/G forces equality of the weighted multiplicities by degree, because the coefficient at the least differing value m in the difference of the sums of 1/(1-U^g_i) is precisely the weighted multiplicity difference. The total and weighted multiplicities jointly determine endpoint and interior multiplicities. Thus if two cospectral nonzero-amplitude lists have every gap divisible by a common d>=ceil(k/2), their typed multisets agree and their reduced gap lists are rank-equivalent. This yields a structural obstruction to cross-typed collisions, without any genericity or distinctness assumptions.

### Consequence at small weights

Using the previously established classifications through k=5 (weight five is computer-assisted), the rank-equivalent non-reversal pairs are exactly the homogeneous same-typed family at k=4 and family I at k=5. For k<=3 there are none. Each of these homogeneous families remains in its displayed family under every dilation, so the theorem proves rank-equivalence. Conversely every cross-typed pair is excluded by the preceding corollary; the k=5 family II contains a unit gap on both lists, but its dilation by d=3 cannot belong to any family containing a unit gap, nor to family I (its largest interior gap occurs only once, whereas family I has two copies of its largest interior gap). Hence family II is not rank-equivalent. In particular the k=5 family II and k=4 cross-typed pairs, at their original unscaled gaps, have only a=1 as a possible nonzero squared amplitude/dilation pair (d=1), by the weighted bound. For k=5 cross-typed pairs the same uniqueness of (d,a)=(1,1) holds. To prove this stronger statement, the even parity polynomial is Delta H_2(U) T + Delta H_4(U). Its constant coefficient is nonzero for all four cross-typed families, as can be seen at U=1. The coefficient of (1-U)^5 in H_4 is
    C(g)=sum_{i=1}^5 (g_i+g_(i+1)) product_{j not in {i,i+1}} g_j,
since each of its one-merge partitions has five block factors with leading coefficient equal to block size. Direct multiplication for the four listed weight-five cross-typed families III, IV, V, VI gives respectively
    C(g)-C(h) = 2b(b^2+3b+1), 2b(b^2+3b+1), -2, 32.
All are nonzero for b>=1. Therefore this parity polynomial is nonzero and of degree at most one, and has the known exceptional factor of degree one at (1,1). Its degree budget is exhausted. This proves that every non-rank-equivalent non-reversal collision in the complete weight-four and weight-five classifications is exclusive to unit squared amplitude and undilated gaps.

## 2. First-mismatch equations at arbitrary weight

The following extends the weight-five affine pruning lemma to every k>=4. Suppose the typed gap multiplicities first differ at v and there are r<=3 common vertices of value <v. Define w as the first pair sum with differing edge counts by endpoint type among these common vertices, infinity if none. The colored-graph alignment argument of the weight-five manuscript applies verbatim (on at most three vertices, equality of counts per sum/type determines the colored graph up to permuting identical colors). Let s=min(v,w). If the two lists are cospectral at unit amplitude, then s=v=w and, denoting signed singleton multiplicities by S_e and signed pair-edge counts by d_e at s (e=0 interior, e=1 one endpoint),
    S_1=-d_1,  S_0=2d_1-d_0.
Indeed only singleton/pair differences at s can contribute at Laurent exponents k-1-2s and k-2-2s. The cut expansion gives singleton coefficients C_1=(D-1)^(k-1), C_0=-(D-1)^(k-2), and pair adjacency differences Delta_1=D^2(D-1)^(k-3), Delta_0=-D^2(D-1)^(k-4). The leading two coefficient equalities are d_1+S_1=0 and 2d_1-d_0-S_0=0. If exactly one of v,w is s, these equations contradict its definition. This also excludes r<=1.

For every j, all coefficients of Delta H_j below s vanish by alignment. A singleton of endpoint type e contributes -binom(k-2+e,j-2+e) at its gap exponent. For a pair of type 1, the difference between adjacent and nonadjacent subset coefficients is
    -binom(k-2,j-1)+binom(k-2,j-2)-binom(k-3,j-3);
for type 0 it is
    -binom(k-3,j-2)+binom(k-3,j-3)-binom(k-4,j-4).
These follow by counting mandatory crossing cuts and the optional internal cut of an adjacent pair; use zero for binomial coefficients outside range. All larger subset contributions at s cancel because a changed pair in such a subset would require an extra positive gap. Substituting S_1,S_0 and Pascal identities proves the single general formula
    [U^s] Delta H_j = (2d_0-d_1) binom(k-3,j-3) - d_0 binom(k-4,j-4).
Equivalently the generating polynomial over ranks is
    sum_j [U^s] Delta H_j t^j
        = t^3 (1+t)^(k-4) [(2d_0-d_1)+(d_0-d_1)t].
Define B(x)=U^x+U^(L-x), F(x)=U^x-U^(L-x), and A_1=sum_i B(p_i), A_2=sum_(i<j)[F(p_i)+F(p_j-p_i)-F(p_j)] for the k internal prefixes p_i. Expanding the first two rank polynomials gives H_1=k(1+U^L)-A_1 and H_2=binom(k,2)(1-U^L)-A_2. The next parity coefficient, using the vanishing below s and [U^s]Delta H_1=[U^s]Delta H_2=0, yields
    [U^(s+1)] Delta A_1 = 2d_0-d_1,
    [U^(s+1)] Delta A_2 = (2k-7)d_0-(k-3)d_1.
These recover the k=4 and k=5 equations and give exact necessary pruning constraints for higher weights when r<=3. For r>=4 there can be equal-sum disjoint pairs, so this alignment hypothesis cannot be dropped without further work.

## Status

Both uniform theorems are direct analytic proofs. No numerical assertion or external theorem beyond elementary field theory, the determinant expansion and elementary combinatorics is required. The small-weight corollaries depend on the previously committed classifications. Independent reviewers should check the rank-parity normalization, the irreducible-factor argument, and the colored alignment limitation. The primary MO page could not be fetched in this invocation; no external novelty claim or solved-original count is made.
