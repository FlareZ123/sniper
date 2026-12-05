# Universal binary-Jacobi block substitutions: two-copy rigidity and compressed separator collisions

Agent75, 2026-12-05, issue #3870. Author-level analytic partial results for MO 514920. Independent review and wider priority pending. The unrestricted original remains open; no new verified-original count.

## Statements

For a finite binary word W, let P_W(t) be the characteristic polynomial of its unit-off-diagonal Jacobi matrix, and W* its reversal. Write a_n for the number of distinct length-n spectra and R_n=(2^n+2^ceil(n/2))/2 for the reversal-orbit count.

1. For every binary W, every m>=3, and every 1<=s<m, take m copies of W between outer zero bits and m-1 separators, of which s are length-three words 000 or 010 and the rest are 11. Reversing the separator list, but not W, preserves P. In particular 0 W 11 W 000 W 0 and 0 W 000 W 11 W 0 are cospectral for every W. For n=m(l+2)+s with l>=2,
   
       R_n-a_n >= (2^l-2^ceil(l/2))/2.

   The separator choices can be made so that every nonpalindromic reversal orbit of length-l blocks yields a disjoint matching edge of distinct output reversal orbits. This gives a new order 2^(n/3) lower bound on the residue n=1 mod 3 and a uniform exp(Omega(n/log n)) lower bound for all sufficiently large n.

2. A *universal template* is a fixed word over constant binary letters and formal block variables X_i and their reversals X_i*. Substitution of arbitrary finite binary words independently for the X_i gives an ordinary binary word. If two universal templates have identical P for every substitution and some variable occurs once or twice in them (counting both orientations), the templates agree or are full reversals. Thus every occurring variable of a non-reversal universal collision must occur at least three times. This is a sharp structural obstruction to improving the exponent 1/3 by arbitrary independent repeated-block substitution. It is not a bound for all individual spectral collisions.

3. Exact classification of universal templates with three copies in the same orientation of one arbitrary block W: two such templates, modulo full reversal, can differ only by exchanging the two distinct separators U,V in X W U W V W Z. For fixed boundary words X,Z the only possible distinct separators in such an exchange are Z0X, Z1X, and, when X and Z are both nonempty with first(X)=last(Z)=x, the single compressed separator Z_without_last (1-x)(1-x) X_without_first. Every exchange of two of these distinct separators is valid. In particular such a nontrivial exchange has total fixed length 2 or 1 modulo 3, not 0. This classification does not claim to cover mixed orientations of three copies.

## 1. Transfer identity and compressed separators

Over K=Q(t), write T(x)=[[x,-1],[1,0]] and M_W=product T(t-W_i) in word order, with M_empty=I. For any nonempty W, M_W=[[p,-r],[q,-h0]], where p=P_W, q=P_(W without first), r=P_(W without last), h0=P_(W without both), with h0=0 for length 1. For the empty word use p=1,q=r=0,h0=-1. Then qr-p h0=1. The transfer formula and determinant identity follow from the ordinary continuant recurrence. Put J=diag(1,-1), so M_(W*)=J M_W^T J.

For an arbitrary SL2(K) matrix M=[[p,-r],[q,-h0]] with p nonzero, set C=[[p,-r],[0,1]]. Direct multiplication gives

    C T(x) M C^(-1)=T(p x-q-r),
    M C^(-1)=[[1,0],[q/p,1/p]].

Consequently the 11 entry of M T(x1) M ... T(x_{m-1}) M is p times the continuant K_(m-1)(p x1-q-r,...,p x_(m-1)-q-r), which is invariant under reversal of the x list. This is the repeated-block identity in the MO answer of 10 Sep 2026, extended algebraically to arbitrary rational x.

The new step is the exact binary identity

    M_0^(-1) M_11 M_0^(-1) = T(1),

whereas M_0^(-1) M_000 M_0^(-1)=T(t), and M_0^(-1) M_010 M_0^(-1)=T(t-1). Grouping outer zero bits with each block replaces M by M_(0W0) and each separator by one of these three effective T matrices. The ordinary continuant reversal identity therefore gives statement 1 with all lengths and all words W, no numerical premise.

For fixed m,s with s<m-1 choose the first separator 000 and the last 11, and place the remaining s-1 length-three and m-2-s length-two separators in between. If s=m-1 take first 000, last 010, and all others 000. The original and reversed separator lists have different first separator letters at position 1 or 2, so the two output words for the same W differ. The length is 2+ml+3s+2(m-1-s)=m(l+2)+s. Reversal sends the first template on W to the second template on W*, because each separator is palindromic. Both outputs begin with 0W; hence distinct W reversal orbits give disjoint output orbit pairs. The two output orbits for W are distinct whenever W!=W*, by recovery of W from the initial block and the first-separator distinction. Choosing one W per nonpalindromic reversal orbit gives exactly (2^l-2^ceil(l/2))/2 matching edges. A spectral fibre containing r reversal orbits has at most floor(r/2)<=r-1 such disjoint edges; summing proves the inequality.

For every sufficiently large n there is an m between 3 and ceil(2 log_2 n) not dividing n. Otherwise LCM(1,...,M) would divide n for M=ceil(2 log_2 n). Every binomial(M,j) divides this LCM: for each prime p its valuation is the sum of at most floor(log_p M) terms each zero or one, by the factorial formula. Thus the LCM is at least 2^M/(M+1)>n for large n, a contradiction. Write n=m(l+2)+s with s=n mod m, l=floor(n/m)-2. Then l>=2 eventually and the lower bound is at least 2^(l-2), establishing the claimed uniform exp(Omega(n/log n)) bound.

## 2. Genericity of the arbitrary binary block

The positive semigroup generated by T(t),T(t-1) (including I) is Zariski dense in SL2 over K=Q(t). Here is an elementary justification sufficient for the polynomial identities used below. On polynomials of degree at most d in four matrix entries, right multiplication by either generator is an invertible linear operator. The subspace of polynomials vanishing on the semigroup is stable under each such right-translation and hence also its inverse (finite-dimensionality, or Cayley-Hamilton with nonzero constant coefficient). Thus a polynomial vanishing on all positive words also vanishes on the group generated by these two matrices, by iterated right-translation and evaluation at I.

Their products with inverses give both upper and lower unipotents with off-diagonal entry 1 or -1: T(t)T(t-1)^(-1)=[[1,1],[0,1]], and T(t-1)^(-1)T(t)=[[1,0],[-1,1]]. Their integer powers give all integer-parameter upper/lower unipotents. The entries of products U(a)L(b)U(c) are polynomial in a,b,c. Vanishing for all integer triples implies vanishing for all triples in K, by separate univariate interpolation. These products cover every determinant-one matrix with nonzero lower-left entry (solve b for that entry, then a,c for diagonal entries), a dense open cell. Thus the asserted density follows.

In a universal equality with d occurrences of a single block variable, each spectral expression is a homogeneous polynomial of degree d in the entries of its transfer matrix M: reversal is the linear map M -> J M^T J. The number of occurrences is the same on both sides, since the total lengths must agree for all |W|. By density the equality holds on SL2; homogeneity and scaling any invertible matrix over an algebraic closure to determinant one give equality as polynomials on all 2x2 matrices. In particular we may substitute the rank-one matrix M=u v^T with independent two-component column variables u,v.

We use the elementary uniqueness of a binary word from either boundary ratio q/p or r/p. For a nonempty word with first bit b, q/p=1/(t-b-F_tail), where F_tail is the corresponding ratio of its tail (zero when empty). The Laurent expansion at infinity identifies b, then the displayed equation recovers the tail recursively. The ratio r/p is the first-deletion ratio of its reversal. For a general finite Jacobi chain with nonzero squared edge weights c_i, the same expansion and equation F=1/(t-b-c_1 F_tail) recover b and c_1, including termination when the remainder is zero. In particular an edge squared weight 2 cannot occur in a boundary ratio of a unit-edge binary word.

## 3. No one- or two-copy universal identities

With one occurrence, reverse one template if necessary so both have M, not M*. Rank-one substitution gives a product of the boundary linear forms e1^T M_X u and v^T M_Z e1. Unique factorization and the boundary-ratio uniqueness identify X and Z, so the templates are identical after that possible reversal.

With two occurrences write the template X W^eps Y W^delta Z, with signs + or - (reversal). Let R(M)=J M^T J. Under M=u v^T, the four possibilities have the following factor types:

    ++ : (e1^T M_X u) (v^T M_Y u) (v^T M_Z e1)
    +- : (e1^T M_X u) (u^T J M_Z e1) (v^T M_Y J v)
    -+ : (e1^T M_X J v) (v^T M_Z e1) (u^T J M_Y u)
    -- : the reversal of a ++ template.

The bilinear factor of ++ is irreducible because M_Y has rank two (a product of separate linear forms would have rank one). It cannot occur in a mixed-orientation factorization, so compare only like types or the two mixed types. For ++ vs ++, unique factorization gives both boundary linear forms up to scalar and hence X,Z exactly. Cancelling them then identifies M_Y, and the same boundary-ratio argument identifies Y. The -- case is reduced by reversal.

For +- vs +-, the two u-linear factors identify the unordered pair {X,Z*}; reverse one template if necessary to align X and Z. Cancelling now identifies the quadratic v^T M_Y J v. Its coefficients determine p_Y,h0_Y,q_Y+r_Y. Since q_Y r_Y-p_Y h0_Y=1, they determine the unordered pair {q_Y,r_Y}; hence Y is determined up to reversal. If it is reversed, writing S=[[0,1],[1,0]],

    M_Y-M_(Y*)=(q_Y-r_Y)S,
    M S R(M)=det(M) S.

The difference of the original spectral expressions is (q_Y-r_Y) det(M) e1^T M_X S M_Z e1. This can vanish identically for nonpalindromic Y only if p_X q_Z-r_X p_Z=0, i.e. X=Z*. Then replacing Y by Y* is just full reversal of the entire template. The -+ vs -+ case has the same proof with M replaced by R(M).

It remains to exclude +- vs -+. The u-quadratic u^T J M_Y u from the latter must factor into two linear forms projectively equal to binary boundary forms of the former. Its discriminant is

    (q_Y+r_Y)^2-4 p_Y h0_Y = (q_Y-r_Y)^2+4.

If a polynomial d in Z[t] has d^2+4 a square in Q(t), the square root is a polynomial by unique factorization. The product (root-d)(root+d)=4 then forces d constant. For an integer d, the only rational square solution is d=0 (integer square, factorization of 4). Hence the quadratic splits over K only for q_Y=r_Y, i.e. palindromic Y. Its two projective boundary ratios are (q_Y+1)/p_Y and (q_Y-1)/p_Y. We show that these cannot both be boundary ratios of binary unit-edge words.

For Y empty these ratios are 1 and -1, impossible. For Y=A A* with nonempty A, let M_A=[[p,-r],[q,-h0]]. Then p_Y=p^2-r^2, q_Y=pq-r h0, and

    (q_Y+1)/p_Y=(q-h0)/(p-r),
    (q_Y-1)/p_Y=(q+h0)/(p+r).

These are first-deletion ratios of A with its last diagonal bit increased or decreased by one. At least one modified bit is outside {0,1}; uniqueness of boundary ratios excludes it. For Y=A b A* of odd length with A nonempty,

    p_Y=p((t-b)p-2r),
    (q_Y-1)/p_Y=q/p,
    (q_Y+1)/p_Y=((t-b)q-2h0)/((t-b)p-2r).

The last is the first-deletion ratio of the chain A followed by b with final edge squared weight 2. Uniqueness for general Jacobi chains excludes it. When A is empty the ratio is 2/(t-b), not a monic-boundary ratio (leading coefficient 2). Thus mixed opposite types cannot agree. This exhausts two copies, including empty fixed blocks.

For multiple independently substituted variables, fix all but a variable of multiplicity one or two to concrete binary marker words. Use for the other variables distinct words of the form 1 0^a 1 0^b 1 with all run lengths a,b distinct and larger than the total number of fixed letters in either template. Reversals swap their two distinctive runs. Every such long zero run must come from a marker (markers start/end with 1); pairs within a marker have exactly one intervening 1, whereas neighboring markers have at least two intervening boundary 1s or fixed material. Thus the marker blocks and orientations are uniquely recoverable, also in the strings of fixed material separated by the one remaining formal variable. The single-variable theorem now implies equality or reversal of the marker-expanded templates, and decoding gives equality or reversal of the original formal templates. Equality of occurrence counts for each variable follows separately by varying its length. This proves statement 2. In particular if a fixed nontrivial template has c fixed letters and d_i>=3 occurrences of each variable, the number of its length-n outputs is at most O_template(n^r 2^((n-c)/3)) for r variables, by counting their possible lengths and choices. This is only a universal-template obstruction, not a global upper bound.

## 4. Exact same-orientation triple classification

After reversing a template consisting entirely of reversed W, suppose both use three forward copies. Rank-one factorization of X W U W V W Z gives the two boundary linear forms and the two irreducible bilinear forms v^T M_U u, v^T M_V u. Unique factorization identifies X,Z and the unordered pair {M_U,M_V} up to proportionality. Determinant one forces each proportionality scalar to be +1 or -1; monicity of the 11 entries forces +1. Thus the only nontrivial possibility is to exchange distinct U,V.

Set A=M_Z^(-1) M_U M_X^(-1), B=M_Z^(-1) M_V M_X^(-1) and replace the generic variable by N=M_X M M_Z. We must have (N A N B N)11=(N B N A N)11 for all N. Write N=[[w,x],[y,z]], A=[[a,b],[c,d]], B=[[e,f],[g,h]]. Direct expansion gives the difference

    (det N) [(b g-c f)w + (b h-d f)y + (d g-c h)x].

Hence equality is equivalent to proportionality of (b,c,d) and (f,g,h). Both matrices are in SL2(Z[t]). Their bottom rows are unimodular, so if B's triple equals lambda times A's, lambda=a h-b g belongs to Z[t], and its inverse also belongs to Z[t]. Thus lambda=+1 or -1. If d is nonzero, the determinant equation forces B=lambda A; for distinct binary U,V this is impossible, by monicity and boundary-ratio uniqueness. Therefore d=h=0 is necessary; it is also sufficient because determinant one then gives b,c in {1,-1} with bc=-1, and the triples are automatically proportional.

It remains to characterize M_Z^(-1) M_U M_X^(-1) with 22 entry zero. Use the projective slope first-coordinate/second-coordinate. Put R_X=r_X/p_X, R_empty=0, Q_Z=p_Z/q_Z, Q_empty=infinity. The zero-entry condition is exactly

    M_U . R_X = Q_Z,

since M_X^(-1)e2=(r_X,p_X)^T and M_Z e1=(p_Z,q_Z)^T. The map T(t-b) acts as r -> t-b-1/r. A matching last letter of U and X cancels: T(t-b) . R_(X0 b)=R_X0. Cancel their longest common suffix C. If U is exhausted, the remaining R is zero or tends to zero, never Q_Z. If X is exhausted, the next letter of U sends zero to infinity; the remaining prefix is identified as Z by the boundary ratio, yielding U=Z a X for a in {0,1}.

Otherwise the residual strings end in distinct bits x (of X) and y=1-x (of U). Write X=A0 x C, U=B0 y C. After T(t-y) the slope is delta+R_A0, delta=x-y in {1,-1}. If B0 is empty this cannot be Q_Z. Otherwise B0=B1 b. After its last bit the slope becomes

    t-(b+delta) + R_A0/(1+delta R_A0).

This is t+O(1). The remaining prefix B1 can be peeled in comparison with Q_Z: the leading constant identifies the first bit at each step, the rest is recovered by the continued-fraction equation, and it cannot terminate early since the remaining slope is finite of the form t+O(1). If A0 is nonempty the displayed slope has coefficient +1 of t^(-1), impossible for Q of any nonempty binary word (coefficient 0 for length one, -1 otherwise). It cannot be infinity either. Hence A0 is empty, the remaining slope is exactly t-(b+delta), and b+delta must be a binary bit. This forces b=y and b+delta=x. Thus X=x C, Z=B1 x and U=B1 y y C, the claimed compressed separator. Conversely these words give the zero-entry condition by the same calculation (equivalently T(t-x)^(-1)T(t-y)^2T(t-x)^(-1) is T(1) if x=0 and -T(-1) if x=1). This proves the classification, including empty boundaries.

The ordinary separators have length |X|+|Z|+1 and the compressed one has length |X|+|Z|. Exchanging distinct separators therefore contributes fixed length 3(|X|+|Z|)+2 or +1. No distinct pair of two compressed separators exists. This proves statement 3.

## 5. Evidence and limits

The primary [MathOverflow question and answer](https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial) were directly retrieved on 2026-12-05. The question asks the full a_n asymptotic and all non-reversal coincidences. The answer's repeated-block identity, iteration and n=3l+2 lower bound are explicitly credited; they are not new here. The compressed binary separators, all-length subexponential deficit lower bound, two-copy universality obstruction and same-orientation triple classification are the new contributions relative to that answer and the current repository. Targeted searches for continuant and binary Jacobi universal repeated-block identities found general transfer identities but no matching classification; historical priority is not certified.

The independent exact diagnostic sims/transfer_templates_agent75.py checks 5,100 full integer-polynomial equalities and 2,100 disjoint matching edges for m=3..7, all residues 1<=s<m, all block lengths 0..7. It passed locally. This checks the constructive lower-bound family, not the necessity theorems, whose arguments above are analytic. No finite search is a premise. The unrestricted original, mixed-orientation triple classifications, a uniform exponential deficit lower bound and general upper bounds on the dense deficit remain open.
