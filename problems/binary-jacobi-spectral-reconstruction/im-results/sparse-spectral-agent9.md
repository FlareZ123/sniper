# Sparse binary Jacobi spectra: all-length rigidity and a generic reconstruction theorem

**Status.** New author-level partial results for Philip Weiss's MathOverflow question 514920, both questions still open in unrestricted weight. No independent review or established priority is claimed. This manuscript is self-contained; the executable companion checks the identities and finite examples, not the proof's infinite quantifiers.

## Statements and notation

For a binary word `w` of length n, let H_w have diagonal w and both adjacent diagonals 1; put P_w(t)=det(tI-H_w). Two words are equivalent if one is the reversal of the other. The coefficient of t^(n-1) determines the Hamming weight k. Complementing every bit sends P_w(t) to (-1)^n P_w(1-t), by conjugation with diag(1,-1,1,...). Thus results for k ones also hold for k zeros.

**Theorem 1 (exact sparse rigidity).** If min(k,n-k)<=3, P_w determines w up to reversal, for every n. Consequently for k<=3 or n-k<=3 the number of distinct characteristic polynomials of weight k is exactly

    a(n,k) = (binom(n,k)+pal(n,k))/2,

where pal(2m,k)=0 for odd k and binom(m,k/2) for even k, and pal(2m+1,k)=binom(m,floor(k/2)). The restriction is sharp: the source's n=8 pair 00011011 and 00100111 has four ones and is not related by reversal.

**Theorem 2 (separated subset-sum reconstruction).** Let k>=1, L=n+1, and g=(g_0,...,g_k) be the positive integer gaps between consecutive members of {0, positions of ones, L}. If the 2^(k+1) subset sums of the gaps differ pairwise by more than 3k, then P_w determines w up to reversal, even among words not satisfying this separation hypothesis.

**Corollary 3 (sparse counting asymptotics).** Write N=binom(n,k), and assume 1<=k<=n and n+1>3k. At most

    B(n,k) = ((3^(k+1)-3)/2) * (6k+1) * (k/n) * N

weight-k words violate the sufficient condition in Theorem 2. In particular

    (N-B(n,k))/2 <= a(n,k) <= (N+pal(n,k))/2.

For fixed k>=1, a(n,k)=binom(n,k)/2+O_k(n^(k-1)); more generally uniformly for 1<=k<=(1-epsilon)log_3(n), with fixed epsilon>0, a(n,k)~binom(n,k)/2. This does not resolve the central weights or the source's full a_n asymptotic.

## 1. Rank expansion and Laurent normalization

Write U_m(t) for the characteristic polynomial of the all-zero m-path, with U_0=1 and U_m=t U_(m-1)-U_(m-2), U_(-1)=0. Thus U_m(z+z^(-1))=(z^(m+1)-z^(-m-1))/(z-z^(-1)). Expanding the determinant in the k diagonal perturbations, a selected subset S of the ones contributes (-1)^|S| times a product of U_(d-1), where the positive segment lengths d are obtained by merging consecutive gaps across all unselected ones. This follows directly by multilinearity in the selected diagonal entries and deletion of their rows and columns. Terms with |S| even have parity n; terms with |S| odd have parity n-1 (where parity refers to powers of t). For S containing j ones, multiply its unsigned product evaluated at z+z^(-1) by D^(j+1) z^(-L), where D=z-z^(-1), and put X=z^(-2). The result is product(1-X^d) over its j+1 segments.

## 2. At most two ones

Zero ones is immediate. One one at position a gives (after normalization) (1-X^a)(1-X^(L-a)), whose coefficient at each nontrivial exponent gives the unordered pair {a,L-a} including repetitions.

For two ones write g=(a,b,c). The even part after subtracting U_n is the single product U_(a-1)U_(b-1)U_(c-1). Its normalized form product(1-X^g) uniquely determines the multiset of positive gaps: the coefficient of the least positive exponent is minus its multiplicity; cancel these factors and repeat. The odd part gives X^a+X^(L-a)+X^c+X^(L-c), after subtraction of the constant and X^L terms. It determines the multiset of folded exterior gaps min(a,L-a),min(c,L-c). Distinct members u,v of the already known gap multiset cannot have the same fold, since equality would imply u+v=L while the third gap is positive. Thus the exterior-gap multiset is determined, and the remaining gap is the middle one. The order is determined up to reversal.

## 3. Three ones: even-part reconstruction

Write g=(a,b,c,d), exterior gaps a,d, interior gaps b,c; L=a+b+c+d, H=L/2 (not necessarily integral). The even parity contribution after subtracting U_n is the sum of the three two-selection products. Normalizing gives

    F2=(1-X^a)(1-X^b)(1-X^(c+d))
       +(1-X^a)(1-X^(b+c))(1-X^d)
       +(1-X^(a+b))(1-X^c)(1-X^d).

Let F(x)=X^x-X^(L-x). Since the two lengths a+b and c+d are complementary, equality of F2 is precisely equality of

    A(g)=2F(a)+2F(d)+F(b)+F(c)+F(b+c).

(Indeed F2=3(1-X^L)-A.) Represent A by its signed coefficient measure at exponents in (0,H). Each F(x) contributes +delta_x if x<H, -delta_(L-x) if x>H, or zero if x=H. Here delta_u denotes one unit of mass at u. The total signed mass M determines the following exhaustive cases because every gap is positive.

* M=7: every gap<H and b+c<H. The measure is 2delta_a+2delta_d+delta_b+delta_c+delta_(b+c). Reduce its integer coefficients modulo 2. If b!=c, exactly three support points remain, the largest b+c, hence the smaller two give b,c. If b=c only 2b remains, giving b=c. Subtract the interior contribution to recover {a,d}.
* M=6: every gap<H and b+c=H. The measure is 2delta_a+2delta_d+delta_b+delta_c. Modulo 2, the two distinct interior gaps are recovered; if none remain, b=c=H/2. Recover {a,d} by subtraction.
* M=4: one interior gap equals H, say b=H. The measure is 2delta_a+2delta_d+delta_c-delta_(a+d), with a+d+c=H. Because a+d exceeds both a,d, its mass is negative unless c=a+d. In the negative case recover a+d and then c; otherwise c=a+d=H/2. Subtract the known terms and recover the exterior pair.
* M=3: one gap exceeds H. If the large gap is exterior, say a>H, put e=L-a=b+c+d<H. The measure is -2delta_e+2delta_d+delta_b+delta_c+delta_(b+c). Its largest support point is e, with mass -2, strictly larger than all the other terms. Remove this mass and use the parity argument from M=7 to find b,c, then d. If the large gap is interior, say b>H, put e=L-b=a+c+d<H. The measure is -delta_e+2delta_a+2delta_d+delta_c-delta_(a+d). The largest support point e has mass -1, distinguishing this case. Recover a+d and c as in M=4, with e in place of H. The large gap itself follows from e.
* M=5: either all gaps<H and a+d<H, or one exterior gap equals H. In the former case the measure is 2delta_a+2delta_d+delta_b+delta_c-delta_(a+d). If it has negative mass, that point is a+d (larger than a,d); restoring it, parity determines b,c, or b=c=(L-a-d)/2 if parity is empty. If it has no negative mass then one of b,c equals a+d; call it b. The measure becomes 2delta_a+2delta_d+delta_c. Its unique odd-mass point gives c, then the exterior pair and b=a+d follow. In the second case, say a=H, the measure is 2delta_d+delta_b+delta_c+delta_(b+c), with b+c+d=H. As in M=7, the parity support recovers b,c and then d. It is nonnegative, so it can collide with the first case only when the first case's negative mass cancels. Its parity must then have exactly one point, which requires b=c=t, say. With exterior gap d=u and H=u+2t, the measure is 2delta_u+2delta_t+delta_(2t). The other case must therefore have exterior pair {u,t} and interior pair {2t,u+t}.

This proves that equality of A determines both unordered exterior/interior gap pairs except for the following one explicitly parametrized ambiguity, for positive integers u,t:

    exterior {u,H}, interior {t,t}, H=u+2t,
    versus exterior {u,t}, interior {2t,u+t}, L=2u+4t.

All the mass cases are disjoint apart from the stated ambiguities. A gap exactly H cannot occur twice because the other gaps are positive. The parity arguments remain valid when some support points coincide, including coincidences between exterior and interior gaps, since exterior terms have even coefficients.

## 4. Three ones: odd part resolves every ambiguity

For a gap vector g, set

    A1(g)=X^a+X^(L-a)+X^d+X^(L-d)+X^(a+b)+X^(c+d),
    E(g)=(1-X^a)(1-X^b)(1-X^c)(1-X^d).

The unsigned odd contribution is the sum of the three single-selection products and the one triple-selection product. On multiplying by D^4 z^(-L) X, it becomes

    (1-X)^2 [3(1+X^L)-A1(g)] + X E(g),

since X D^2=(1-X)^2. Thus two equal odd parts satisfy

    (1-X)^2 (A1(g)-A1(h)) = X (E(g)-E(h)).       (1)

When both unordered pairs are equal, E(g)=E(h); by reversal fix a,d in that order. The only possible change is swapping b,c. Equality of A1 then requires the unordered exponent pairs {a+b,c+d} and {a+c,b+d} to agree. This forces b=c or a=d. In either case the words agree up to reversal.

For the exceptional ambiguity orient g=(u,t,t,H) and h as either (u,2t,u+t,t) or (u,u+t,2t,t). Let x=X^u,y=X^t. In both cases

    E(g)-E(h)=-y(1-x)^2(1-y)^2.

For the first orientation A1(g)-A1(h)=-y(1-x)(1-xy^2). For the second orientation it is

    -y [x^2 y^2+x^2-x y^2-2xy-x+y^2+1].

Since u,t>0, both latter polynomials have lowest-degree term -X^t; E(g)-E(h) has that same lowest term. But equation (1) would require left-hand lowest degree t and right-hand lowest degree t+1. Contradiction. This proves Theorem 1 for three ones, hence by complementing also for three zeros. The count follows by the reversal orbit formula (Burnside's lemma), and the source example shows sharpness.

## 5. All fixed weights: an exact gap subset expansion

For a subset I of the k+1 gaps in their original order, let

* s(I)=sum of its selected gap lengths;
* a(I)=number of adjacent gap pairs both in I;
* b(I)=number of adjacent pairs both outside I;
* c(I)=number of membership transitions along the ordered gaps;
* r(I)=number of maximal nonempty consecutive runs in I (zero for I empty).

Then the complete characteristic polynomial has the identity

    D^(k+1) z^(-L) P_w(z+z^(-1))
      = sum_I (-1)^(c(I)+r(I)) (D+1)^a(I) (D-1)^b(I) z^(-2s(I)).       (2)

To prove it, expand the rank formula of section 1. A selected set S of perturbation sites is a set of cuts between consecutive gaps. The subset I of gaps included in a monomial of the product(1-z^(-2d)) is compatible with S exactly when S contains every membership transition. For such an S, each cut inside a selected run increases the number of selected blocks by one. Initially that number is r(I). The sign for the cut contribution is (-1)^|S| times (-1)^(number of selected blocks), and the power of D is k-|S|. Each mandatory transition supplies one factor -1, each initial selected run supplies one -1. An optional cut inside I changes both signs, yielding the factor D+1 after summing present/absent. An optional cut outside I changes only the cut sign, yielding D-1. There are a(I)+b(I)+c(I)=k adjacent pairs; multiplication gives (2).

## 6. Separated subset sums: proof of Theorem 2

For each I the summand in (2) is a nonzero Laurent polynomial whose support is contained in the interval [ -2s(I)-k, -2s(I)+k ]; its actual minimum and maximum exponents are -2s(I)-(a(I)+b(I)) and -2s(I)+(a(I)+b(I)), with nonzero coefficients. This follows because D=z-z^(-1) and the displayed coefficient is a nonzero polynomial in D of exact degree a+b. In particular the midpoint of the extreme exponents is exactly -2s(I).

If g satisfies the separation hypothesis, the containing intervals of distinct I are separated by gaps strictly greater than 4k. Every such interval contains a nonzero coefficient of the full Laurent polynomial. Let h be any cospectral word; trace fixes its k, hence its number of subsets is also exactly 2^(k+1). Every interval of g must be hit by at least one summand from h, since at a nonzero coefficient at least one h summand is nonzero. An h summand has diameter at most 2k and cannot hit two distinct g intervals. Counting shows that each interval is hit by exactly one h summand, and every h summand hits one interval. Such a summand is supported within distance 2k of its assigned interval. These enlarged intervals are disjoint because the original gaps exceed 4k. Therefore no two h summands can overlap, and each h summand must equal the corresponding g summand, including its whole support (there can be no cancellation outside the assigned interval).

By the midpoint identity, the subset sums match exactly, with no repeats. The coefficient polynomials also match after division by z^(-2s). Since D is transcendental over Q, equality as Laurent polynomials in z is equality as polynomials in D. The multiplicities of D+1 and D-1 therefore recover a(I),b(I), respectively.

The multiset of all subset sums uniquely determines the multiset of positive gap lengths: the least positive sum is a gap; split off that factor from the polynomial product(1+X^g), then continue inductively (or cancel successively all smallest factors). The gaps are distinct, because distinct singleton subset sums are separated. Each subset of these recovered values corresponds to exactly one sum. For every unordered pair of gap values, a(I)=1 if and only if that pair is adjacent in the original ordered list. The pairwise adjacency graph is a path on the recovered distinct values, so it determines their order up to reversal (also for k=1). This recovers the binary word up to reversal, proving Theorem 2.

## 7. Counting and computability at fixed weight

For Corollary 3, a violation of separation gives a nonzero difference vector v in {-1,0,1}^(k+1) with |v.g|<=3k. The constant vectors +1 and -1 cannot violate when L>3k, and the zero vector cannot arise from distinct subsets. Identifying v and -v, at most (3^(k+1)-3)/2 nonconstant vectors remain. For each choose two coordinates i,j with v_i!=v_j. Fix the other k-1 positive gaps, with sum at most L-2. There are binom(L-2,k-1) such assignments. Their remaining sum fixes g_i+g_j, and at most 6k+1 integer values of g_i satisfy the difference inequality, since the nonzero integer slope has absolute value at least one. Divide by the total binom(L-1,k) and use the identity binom(L-2,k-1)/binom(L-1,k)=k/n. The union bound gives B(n,k). Each good word has a spectral fibre consisting exactly of its two orientations, and the upper bound is the number of reversal orbits. For fixed k the stated estimate follows; in the growing range, the bad fraction is O(k^2 3^k/n)=o(1), and the palindrome fraction is o(1) uniformly (for k=1 it is at most 1/n; for k>=2 compare binomial coefficients, or note that every palindrome has equal first and last gap and hence is bad). This proves the claimed asymptotics.

There is also a fixed-weight exact decision framework: for each fixed k, (2) involves a bounded number depending only on k of monomials with exponents affine linear in g. Equality for two gap vectors is equivalent to equality of two finite signed multisets of integer linear expressions, obtained by expanding all coefficient polynomials and moving negative monomials to the other side. This is a finite disjunction of systems of linear equalities (matching the two multisets), with positivity and equal total gaps imposed. Lexicographically smallest representatives of each fibre are consequently definable in Presburger arithmetic. Standard Presburger counting then gives eventual quasipolynomiality of a(n,k) for each fixed k. This statement follows from the structural theorem, not from numerical fitting; exact periods and lower coefficients for k>=4 remain to be determined. Reference: Kevin Woods, 'Presburger arithmetic, rational generating functions, and quasi-polynomials', J. Symbolic Logic 80 (2015), 433--449, DOI 10.1017/jsl.2015.4 (the general counting theorem).

## 8. Scope and previous work

Primary source: Philip Weiss, 'When do two binary strings have the same characteristic polynomial?', https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial (accessed 2026-12-04). The posted sequence begins 2,3,6,10,20,36,72,134. The source asks (1) for a formula or asymptotic for the total a_n, and (2) to characterize non-reversal coincidences. The linked answer https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial/515106 gives transfer identities for WaWbW, repeated-block interleaving, lower bounds on the reversal-orbit deficit, and a continued-fraction reformulation. These are prior work, not claims of this manuscript. The exact sparse theorem, separated-gap theorem and fixed-weight consequence above are different contributions. The analogous but distinct problem of reconstructing a word from its substring composition multiset was studied by Acharya et al., 'String reconstruction from substring compositions', SIAM J. Discrete Math. 29 (2015), 1340--1371; it has interleaving collisions also, but neither spectral equivalence nor equality of the two-variable continuant should be identified with substring composition without proof. The source's 00011011 and 00100111 already have different two-variable continuants and composition multisets.

Scoped literature search on 2026-12-04 (MathOverflow source and answer, searches for binary Jacobi/Schrodinger inverse spectral problems, continuant cospectrality and string composition) found no matching sparse rigidity or separated-gap theorem. This is provisional, not definitive novelty verification. The direct original question has one partial answer. Overall a_n, dense weights, and unrestricted collision classification are still open. Next high-value targets are exact fixed-weight k=4 collision classification (the finite affine-exponent method applies), sharper sparse thresholds, and a method applicable at positive-density weights.
