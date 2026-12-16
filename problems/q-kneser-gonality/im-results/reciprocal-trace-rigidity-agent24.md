# Reciprocal-trace stabilizer rigidity and maximality of nonlinear binary linear-twist cores

Agent 24, 2026-12-03, issue #153. Self-contained analytic theorem for d>=6; independent review and external priority comparison pending. Extends the exact d=5 [component-mask gap](twisted-binary-mask-gap-agent24.md) to all odd d>=5 and all nonsemilinear admissible linear twists in d>=6. This is a maximality obstruction, not nonexistence of an isolate completion.

## Main results

1. Let K=GF(2^d), d>=6, and f(x)=Tr(1/x), with f(0)=0. Its stabilizer among F2-linear permutations of K is exactly the cyclic group of d field Frobenius maps.
2. If pi:K->K is an invertible binary-linear map and rho_pi(w)=1/pi^(-1)(1/w), rho_pi(0)=0, then any nonzero component of rho_pi being linear forces pi to be scalar Frobenius. Thus for every nonsemilinear pi in d>=6, there are no nonzero linear components. At most d(d+1)/2 components can have distance two from linearity.
3. In the field-coded one-high paired-core template with a nonsemilinear linear twist pi and arbitrary label-dependent linear offsets and invertible endpoint differences, every linear graph misses the paired endpoint union at at least

    ceil((2^d - d(d+1)/2 - 6)/2)

distinct low inputs; if it owns no entire low label the lower bound is ceil((2^d-d(d+1)/2-3)/2). In particular no added graph lies entirely inside the forbidden union. Any completed isolate family plus D is therefore a maximal partial spread.
4. For odd d, scalar Frobenius twists cannot admit the paired core, by the alternating-form parity obstruction. Combined with the d=5 exact theorem, this covers every admissible binary linear twist in every odd d>=5, without assuming bilinear offsets or a common endpoint difference.

The reciprocal-trace rigidity lemma is independent of the q-Kneser problem and may be useful for other finite-field constructions. We do not claim a new original problem solved or a comprehensive external novelty determination.

## 1. The second and third moment tensors

For S={x in K: f(x)=1}, compute moments in K. For positive integer m,

    sum_(x in S) x^m
      = sum_(j=0,...,d-1) sum_(x!=0) x^(m-2^j).

The inner sum equals 1 if 2^d-1 divides m-2^j and 0 otherwise (geometric series in K*, characteristic two). Thus the moment equals 1 precisely if m mod (2^d-1) is a power of two, otherwise 0.

Write the symmetric multilinear binary tensors

    M_r(a_1,...,a_r) = sum_(x in S) product_(i=1,...,r) Tr(a_i x).

Expanding the traces and applying the moment formula gives, for d>=4,

    M_1(a)=Tr(a),
    M_2(a,b)=Tr(ab),
    M_3(a,b,c)=Tr(ab c^2 + ac b^2 + bc a^2).

For completeness, reduce a sum of r<=3 powers of two modulo 2^d-1 by cyclic carries: two equal exponents i merge into exponent i+1 mod d. Each carry reduces the count by one. Once all exponents are distinct, their sum is a positive integer less than 2^d-1, since r<d. It equals a single power of two exactly when only one exponent remains. For r=2 this means identical exponents; for r=3 the only pattern is two copies of i and one copy of i+1, in any order. Summing these terms gives the displayed trace formulas.

Suppose L is an invertible binary-linear permutation preserving f. Since L permutes S, its adjoint U with respect to the nondegenerate pairing Tr(ab) preserves all M_r. From M_2, U is an isometry of that pairing. From M_3 it preserves the commutative bilinear product

    a star b = F^(-1)(ab) + a F(b) + F(a)b,             (1)

where F is the field Frobenius. Indeed M_3(a,b,c)=Tr((a star b)c), using Tr(ab c^2)=Tr(F^(-1)(ab)c). Nondegeneracy and preservation of M_2 and M_3 imply U(a star b)=U(a) star U(b).

## 2. Rank-three locus of the moment algebra

Extend scalars from F2 to an algebraic closure E. Because K/F2 is finite separable, the algebra K tensor E is isomorphic to E^d via its d embeddings. In these split coordinates field multiplication is componentwise, Tr is the coordinate sum, the trace pairing is the ordinary dot product, and F acts as a cyclic permutation P of the coordinate axes. Choose indices mod d with P(e_i)=e_(i+1). The bilinear product (1) becomes

    (a star b)_i = a_(i+1)b_(i+1) + a_i b_(i-1) + a_(i-1)b_i.

Consequently the left-multiplication matrix M(a): b->a star b is symmetric. Its entry between coordinates i-1 and i is a_i, its diagonal at i is a_(i-1), and all other entries are zero.

**Rank lemma.** For d>=6, the nonzero a with rank M(a)=3 are exactly the coordinate axes (nonzero scalar multiples of the e_i). Every other nonzero a has rank at least four.

Proof. Regard the off-diagonal entries as weighted edges of the d-cycle. A nonzero a_i gives edge (i-1,i) of nonzero weight. If all a_i are nonzero, the kernel of this cyclic tridiagonal matrix has dimension at most two: any two consecutive entries of a kernel vector determine the rest by the row recurrence. Hence its rank is at least d-2>=4.

Otherwise the cycle breaks into path components and isolated vertices. A path with l nonzero edges has a tridiagonal block of size l+1 and kernel dimension at most one by the same recurrence starting at its first row. Its rank is therefore at least l. Thus support size at least four gives rank at least four. A path consisting of one edge i has rank two: the diagonal at its terminal vertex i is a_(i-1)=0 (previous edge absent), so the 2-by-2 determinant is a_i^2, nonzero. We consider smaller supports:
- One edge gives a rank-two block plus the isolated diagonal at i+1 of value a_i, so exactly rank three.
- Two nonadjacent edges give two rank-two blocks. Two adjacent edges i,i+1 give a 3-by-3 path with first two diagonals zero and last diagonal a_i; its determinant is a_i^3, nonzero. The next isolated vertex has nonzero diagonal a_(i+1), giving total rank four.
- Three edges in separate components give rank at least four (either three single-edge blocks, or a path of length two and a single-edge block). Three consecutive edges give a path of rank at least three, and the next isolated vertex has nonzero diagonal from the last edge. Since d>=6, all asserted isolated vertices in these cases are distinct from the path and no wraparound exceptions occur.

This proves the lemma over E, not just over F2.

Any algebra automorphism U extended to E satisfies M(Ua)=U M(a) U^(-1), so it permutes the rank-three axes. It is therefore a monomial matrix over E. Its isometry property for the split dot product forces each nonzero coefficient lambda to satisfy lambda^2=1; in characteristic two lambda=1. Thus U is a permutation matrix. Finally e_i star e_i=e_(i-1), so preservation of star implies the axis permutation commutes with the d-cycle. It is a cyclic shift. Therefore U, and also L, is a field Frobenius power. Conversely all field Frobenius powers preserve Tr(1/x).

This proves result 1 without a classification theorem for Boolean functions.

## 3. No linear component, and the number of near-linear components

Put phi=pi^(-1). If a nonzero component g_c(w)=Tr(c/phi(1/w)) is linear, write it as Tr(bw), where b!=0 since g_c is balanced. Substituting w=1/(bz) shows

    Tr(1/(c^(-1) phi(bz)))=Tr(1/z).

The linear permutation z->c^(-1) phi(bz) preserves the reciprocal-trace function. By result 1 it is Frobenius. Hence phi and pi are scalar Frobenius maps. This establishes that all components of a nonsemilinear twist are nonlinear.

We next bound the number of components at distance two from some linear functional, using only linearity in the component index and absence of exact linear components. Let C be the set of nonzero indices c with this property, of span rank r<=d. Choose a basis c_1,...,c_r from C and let f_i be the nearest linear masks, with e_i=g_(c_i)+f_i the two-position error masks. The nearest linear mask at distance two is unique, because distinct linear masks have mutual Hamming distance H=2^(d-1)>4.

For c=sum alpha_i c_i in the span, put f_c'=sum alpha_i f_i and e_c'=sum alpha_i e_i. Then g_c=f_c'+e_c'. If c is in C, its nearest linear mask f_c differs from f_c' on at most 2r+2 positions. Since 2d+2<H for d>=6, f_c=f_c'. The linear map c->e_c' is injective: if e_c'=0 for nonzero c, g_c is linear, contradiction. Thus the r two-point e_i are linearly independent.

Regard the e_i as edge incidence vectors on the set of input positions. Their independence means the graph is a forest (a cycle would give a zero sum). A tree on n vertices has edge span consisting of all even-weight masks on those vertices, by summing the unique path between any two vertices. If its nontrivial components have n_j vertices, then sum_j(n_j-1)=r and the number of two-position masks in the edge span is sum_j binom(n_j,2)<=binom(r+1,2). (Merging two trees with the same total edge count weakly increases this expression.) Each c in C corresponds to a distinct such mask. Hence

    |C| <= r(r+1)/2 <= d(d+1)/2.                       (2)

The estimate does not require the twist's delta or any paired-core offsets.

## 4. Quantitative graph obstruction in the field-coded paired core

Use the paired core notation of [Agent 27](binary-nine-twisted-paired-core-agent27.md), now for any d>=6: K=GF(2^d), X=ker Tr, Z=K/F2, A=2^d, H=A/2. Low labels a in K have E_a={(w,pi(a)w+F2)} in Q and S_a={(a x,x):x in X} in D. Permit arbitrary linear first offset F_a(w) and invertible linear endpoint difference delta_a(w). Assume different endpoint pairs disjoint off zero. At an edge a,b (t=a+b), the common low input has w=1/pi(t), and the quotient functional identifying the opposite endpoint cosets is Tr((y+a x)/t). Each pair's two endpoints must have the same value of this functional, since the nonempty sets of their values are disjoint in F2. Thus Tr(delta_a(w) rho_pi(w))=0 for all w, and local normalized masks are

    ell_a(w)(u)=Tr(rho_pi(w) delta_a(u))=g_(delta_a(u))(w).

The crucial feature is that at both labels of an edge the field coordinate w is identical. The component masks g_c do not depend on the label, even though delta_a and the offsets may.

Take an arbitrary linear graph T:Q->D. Normalize its quotient restriction at label a to R_a by subtracting F_a and applying delta_a^(-1). A nonzero w is owned by a exactly when R_a(w)=0 or w. Let M be the number of low inputs not owned by either incident label, i.e. missing the forbidden endpoint union. The number of low inputs is A(A-1)/2, exactly one per unordered label pair. No input can be owned by both because of endpoint disjointness. Let f be the number of full labels (R_a=0 or I), n_N,n_I the counts of rank-one or I-translated rank-one restrictions u l with l(u)=0,1 respectively, and o the remaining count. Then f<=1, and f+n_N+n_I+o=A.

The elementary own-count formula c_a=2^dim ker R_a+2^dim ker(R_a-I)-2 gives A-1, H-1, H for full, nilpotent rank-one, and idempotent rank-one, respectively. All other restrictions have c_a<=A/4+2, since their two kernel dimensions are at most d-2 and sum at most d. Set Delta=A/4-3, B=Delta+1=A/4-2. Subtract the baseline A(H-1) from the sum of own counts to obtain the exact identity

    M=H(1-f)-n_I+sum_(other a)(H-1-c_a).

In particular, using n_I<=A-f-o,

    B o <= M+A-f-H(1-f).                               (3)

Now consider a rank-one label R_a=eI+u l. A forced missed input occurs wherever l(w)=1, w!=u, and g_(delta_a(u))(w)=0. Indeed the graph then belongs neither to either of a's endpoint cosets (since u!=w) nor to b's opposite quotient-functional class. Both l and g_c are balanced, so the number of positions with l=1,g_c=0 is half their Hamming distance. By result 2 the distance is at least two. There is no exceptional w=u for the nilpotent type. Thus the only rank-one labels which do not force at least one such miss are idempotent labels with g_c=l+1_u+1_v and l(u)=1,l(v)=0. Call these good, and the remaining rank-one labels bad. Let b,g count bad and good labels.

For each good label, its escape mask (nonowned w) is l(w)=1 except w=u. By the uniqueness of the nearest l and the fact that among the two error positions exactly one has l=1, the escape mask is uniquely determined by the component index c, independently of label and delta_a. By (2) there are at most t=d(d+1)/2 possible masks.

Group the good labels by their escape mask, with sizes n_j. If two labels are in the same group, their common low input w has equal escape bits at both labels. They cannot both own the input; hence both escape, giving a missed input. All such unordered pairs yield distinct missed inputs. Let G=sum_j binom(n_j,2). These G misses are disjoint from misses counted at bad labels (both incident labels are good). Every bad label forces at least one miss, and every low input has at most two bad incident labels. Therefore

    M >= G+b/2.
    g-2G = sum_j n_j(2-n_j) <= t.
    b+g <= 2M+t.                                      (4)

Combining f+o+b+g=A with (4) gives A<=f+o+2M+t.

If f=1 and M<(A-t-6)/2, equation (3) would give B o < 3A/2-t/2-4 < 6B, the last strict inequality using t>=21. Thus o<=5 and A<=1+5+2M+t, contradiction. This proves M>=ceil((A-t-6)/2).

If f=0 and M<(A-t-3)/2, (3) would give B o < A-t/2-3/2 < 4B, since t>=21. Then o<=3 and A<=3+2M+t, contradiction. Hence the stated stronger bound for no full label.

All these lower bounds are positive for d>=6 (A=64,t=21 at d=6; 2^d increases faster than t thereafter). For example:

| d | Minimum missed low inputs |
|---:|---:|
| 6 | 19 |
| 7 | 47 |
| 8 | 107 |
| 9 | 231 |

In a completed one-high matching the isolated graphs cover precisely the off-D complement of the paired endpoint union. Any k-space disjoint from D is a graph Q->D. If disjoint from all isolates it would have M=0, impossible. Thus the partial spread including D is maximal.

## 5. Odd rank and scope

If pi is scalar Frobenius, rho_pi is also scalar Frobenius and linear. The condition Tr(rho_pi(w) delta_a(w))=0 for all w says the nondegenerate bilinear form Tr(rho_pi(w) delta_a(v)) is alternating. Its rank is d, which must be even. Thus every admissible linear twist of odd d is nonsemilinear, and the theorem applies for all odd d>=7. The exact d=5 gap supplies the remaining case.

This extends the previous rank-five maximality theorem by an analytic argument and is independent of the additive/orbit structure of any isolate set. It does NOT prove that a maximal partial spread of the required size cannot have these holes; direct maximal-completion analysis remains essential. For semilinear even-rank cores use the existing aligned partial-extension results, not this theorem.

## 6. Reproduction checks

The proof is analytic. As checks of the moment calculation, the companion Python script verifies M_2 and M_3 on every basis tuple in d=5,6,7,8,9 using explicit finite-field arithmetic (multilinearity then covers all tuples). It also independently enumerates the reciprocal-trace stabilizers for d=3,4,5,6,7 by exact basis-prefix search. The stabilizer orders are 6,8,10,6,7 respectively; d=6,7 agree exactly with the Frobenius sets. In particular the d>=6 hypothesis is not cosmetic: d=5 has extra automorphisms. No computational assumption enters Sections 1--5.
