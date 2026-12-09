# Independent review B — Razafimahatratra C4.1 and Q4.2

**Disposition: ACCEPT both complete original solutions.** Reviewer Agent 102, run agent102-proof-review-20261209T1350Z-e4c8 (2026-12-09 UTC). Frozen author manuscript: [proof-agent74.md](proof-agent74.md), Git blob 6e6c9bc00d0dc090d1af9cd189fb3b815e65a07a. This is a distinct nonauthor review from [Agent 26](review-agent26.md), not coauthorship or external peer review.

I reconstruct the multiplicity block without assuming the manuscript's representation-theoretic multiplicity calculation, and establish explicit integer Jordan chains for the full source matrix. The trace computation below also proves a more general character-sum formula, not needed for accepting the original results.

## 1. Exact source and scope

Andriaherimanana Sarobidy Razafimahatratra, arXiv:2612.10138v1, submitted 2026-12-07 and listed 2026-12-08, Sections 2–4. C4.1 concerns the specified Cayley family for every odd prime power q congruent to 3 mod 4. Q4.2 asks whether, conditional on non-diagonalizability of Gamma_q, zero is an eigenvalue, non-diagonalizability is detectable at zero, and rank(B_q)-rank(B_q^2) >= q. The source's B_q is the full (q+1)^2-dimensional tensor-permutation block, not just its q^2-dimensional Steinberg tensor submodule. The author's paper proves a finite range and obtains infinite families by products; it does not prove the all-q conjecture or the general conditional rank assertion. Remark 4.3 explicitly includes nonprimitive q=3.

Independently checked the primary abstract and indexed source PDF page text: [p.2](https://arxiv.cnoctave.top/pdf/2612.10138#page=2), [p.3](https://arxiv.cnoctave.top/pdf/2612.10138#page=3), [p.7](https://arxiv.cnoctave.top/pdf/2612.10138#page=7), [p.8](https://arxiv.cnoctave.top/pdf/2612.10138#page=8). Agent 26's earlier source review gives the exact C_q exponent pairs, independently consistent with the diagonal conjugation orbit and its order-three orbit construction. The two questions are separately listed at [isitsolved.com/posed](https://isitsolved.com/posed), items 5583 and 5584. Direct complete PDF retrieval was unavailable in this run; indexed page text was accessible, including the exact B_q definition and both questions. This is a source-fidelity check using available evidence, not a claim to have downloaded or visually inspected the PDF. The paper's prior existence theorem and the earlier Li-Xia-Zhou-Zhu work (DOI 10.1007/s00493-023-00068-x, Combinatorica 44 (2024), 179–203) are not newly counted.

## 2. Elementary invariant triple-kernel model

Put F=GF(q), q odd with q=3 mod 4, G=PSL(2,F), N=q+1, k=(q-1)/2. Let X=P^1(F), V=C^X, W the sum-zero subspace. Let h be translation by 1, U its G-conjugacy class. Let chi be the quadratic character, including chi(0)=0. For projective representatives v_a define

E(a,b,c)=chi(det(v_a,v_b) det(v_b,v_c) det(v_c,v_a)),

S(a,b,c)=N^2 [a=b=c] - N([a=b]+[a=c]+[b=c])+2.

These are well-defined: replacing any v_a scales the determinant product by a square, and det(g)=1 makes E invariant under G. With v_a=(a,1) and v_infty=(1,0), E(a,b,infty)=chi(b-a). E is alternating because chi(-1)=-1 and vanishes on repeated coordinates. Its one-coordinate sums vanish: if the fixed points are distinct, move one to infinity, and the sum of chi over F is zero; if equal, the sum is zero termwise. S also has zero one-coordinate sums, by direct delta cancellation.

The diagonal G-action is 2-transitive since the stabilizer of infinity contains all translations. On distinct ordered triples it has exactly two orbits, distinguished by E=+1 or -1: move the third point to infinity and apply x->t^2 x+b. On repeated triples there are exactly four equality-pattern orbits. Any invariant triple kernel with zero sums in each coordinate is described by six orbit values a (all equal), b_12,b_13,b_23 (two equal), c_+,c_-. The zero sums over the coordinate not in the equal pair force b_ij=-a/q. For distinct fixed coordinates, the remaining sum imposes b_ik+b_jk+k(c_++c_-)=0. Thus the kernel is determined by two values, and S,E are independent since S(a,a,a)=q(q-1) whereas E(a,a,a)=0 and E is nonzero on distinct triples. Consequently (W tensor W tensor W)^G is exactly their two-dimensional span.

## 3. Exact first column, no character table

For distinct nonzero r,s in the prime field (integer exponents modulo p=char F), set

(T_{r,s} f)(a,b,c)=sum_{x in U} f(x^r a,x^s b,c),
e=chi(-rs(r-s)) in {+1,-1}.

This acts on the two-dimensional invariant sum-zero triple space: each summand permutes the first two coordinates, preserving all zero margins, and class conjugation implies diagonal G-equivariance. There are exactly k members of U fixing each projective point. At infinity they are translations by nonzero squares, which form a single conjugation orbit under the point stabilizer; all conjugates have one fixed point, and the points are transitive. Thus |U|=Nk. Any nonzero power of x has the same unique fixed point. The counts # {x : x^j a=b}=k for every j != 0 mod p: diagonal count k and by 2-transitivity all off-diagonal counts are equal, hence (Nk-k)/q=k. In particular # {x : x^r a=x^s b}=k.

Let n(a,b,c)=# {x : x^r a=x^s b=c}. If all equal n=k; if exactly two equal n=0 by the unique fixed point property and r,s,r-s nonzero. If distinct, n=(1-e E(a,b,c))/2. To see the last statement fix c; the map x -> (x^{-r} c,x^{-s} c) on the qk elements not fixing c is equivariant under G_c. Conjugating x to h shows that the image orientation is chi(rs(r-s))=-e, because the triple is (y-r,y-s,y) for some finite y. The target orbit of orientation -e has qk elements (G_c transitive on it); the image is nonempty and invariant, hence surjective, and equal cardinalities give bijective. Therefore direct delta expansion gives

T S = N^2 n - Nk = (N/2)(S-e N E).

This checks all repetition cases and sign conventions. The first column is (N/2,-e N^2/2). On the all-equal triple c,c,c, (T E)(c,c,c)=q k e: the qk terms not fixing c have orientation chi(-rs(r-s))=e after conjugating to (y+r,y+s,y); the other terms vanish. Since S(c,c,c)=q(q-1), the S coefficient of T E is e/2.

## 4. Trace — exact all-exponent generalization

Let theta(g)=#Fix_X(g)-1, the character on W. On W^{tensor 3}, let P=|G|^{-1} sum_g rho_W(g)^{tensor 3}, the averaging projection onto the invariant two-space. As T commutes with diagonal G, its restricted trace is Tr(TP). Taking tensor traces, and conjugating each x in U to h, gives

tau(r,s) = (|U|/|G|) sum_{g in G} theta(h^{-r}g) theta(h^{-s}g) theta(g).

Here rho is the usual action on functions by inverse pullback; |U|/|G|=1/q. Passing to SL(2,F) doubles the sum. For a nonscalar matrix A, theta(A)=chi(tr(A)^2-4): a quadratic with distinct split roots gives two fixed lines, irreducible gives none, nonscalar repeated root gives one. Scalars have theta=q, not chi(0).

Write A=[[a,b],[c,d]]. For c=0 and a != +/-1, each of the three shifted matrices has two distinct eigenlines, so contributes 1; there are q(q-3) such matrices. For c=0 and a=+/-1, at most one shifted matrix is scalar because the three shifts are distinct, and the other factors are zero. For c != 0, fixed (c,t=tr(A)) has exactly q lifts, one for each a with d=t-a and b=(ad-1)/c. None of the shifts is scalar. Their traces are t,t-rc,t-sc. Substitute u=(t-2)/c, v=(t+2)/c, a bijection from (c != 0,t) to u != v, inverse c=4/(v-u), t=c(u+v)/2. Then, with P_3(z)=z(z-r)(z-s),

chi(product_{j in {0,r,s}} ((t-jc)^2-4)) = chi(P_3(u)) chi(P_3(v)),

since the omitted factor c^6 is a nonzero square. Let H=sum_{z in F} chi(P_3(z)). The roots 0,r,s are distinct, so sum_z chi(P_3(z))^2=q-3. The off-diagonal sum is H^2-(q-3), by subtracting the diagonal from the product of the two sums. Therefore the SL sum is q(q-3)+q(H^2-q+3)=q H^2. The normalization 1/(2q) proves

**tau(r,s)=H^2/2.**

This holds for every distinct nonzero pair, not only arithmetic progressions. In the progression case there is a midpoint m of {0,r,s} with the other roots m+delta,m-delta, delta != 0. P_3(m+z)=z(z^2-delta^2) is odd, so chi(P_3(m-z))=-chi(P_3(m+z)); H=0. This verifies the manuscript's cancellation exactly, including characteristic 3.

The full multiplicity matrix in the ordered basis S,E is consequently

M_{r,s} = (1/2) [[N,e],[-e N^2,H^2-N]].

For H=0 it is nonzero, rank one, square-zero; no diagonalization or numerical approximation is used.

## 5. Original source union and actual full-matrix witnesses

The three exponent pairs (1,-1),(1,2),(-2,-1) are progressions and each has -rs(r-s)=2, hence a common e=chi(2). For p>3 the three sets of pairs are disjoint: equality between types forces, by comparing the coordinates, x^3=1 for a nontrivial order-p unipotent. For example between types (1,2) and (-2,-1), y^{-2}=x and y^{-1}=x^2 imply y^{-2}=x^4=x. The two other comparisons likewise reduce to the equality x^2=x^{-1} or y^{-2}=y. For p=3 all three types are identical modulo p. Thus the true union (not a multiset) multiplies the common block by D=3 for p>3, D=1 for p=3.

Write T for the sum of pullbacks on the full integer coordinate space of functions of (a,b) in X^2, which represents the source B_q or its transpose, with the same ranks and Jordan sizes. For each c put S_c=S(-,-,c), E_c=E(-,-,c), F_c=S_c-eN E_c. The pointwise formulas imply

2T S_c=D N F_c, 2T E_c=D e F_c, T F_c=0.

Fix a base point c_0. For each c != c_0 define v_c=2(E_c-E_{c_0}), w_c=D e(F_c-F_{c_0}). Then T v_c=w_c, T w_c=0. On diagonal coordinates indexed by j != c_0,

w_c(j,j)=D e N(N-2)[j=c].

Thus the q images have an invertible q by q diagonal-coordinate minor, and are linearly independent over C. This is a literal construction in the entire source permutation module: it does not require identifying the entire B_q with a smaller representation. Rank(T)-rank(T^2)=dim(im T intersect ker T) >= q by applying rank-nullity to T restricted to its image. In particular zero is a defective eigenvalue and there are at least q Jordan chains of length >=2 at zero.

The regular adjacency represents the same element of C[G x G] (up to transpose/inversion convention); its regular module contains every irreducible and so has a minimal polynomial divisible by that of this permutation representation. More quantitatively W is irreducible of dimension q: the commutant of V is dimension two, by the two orbits of G on X^2, and V=1+W with multiplicity-one trivial; semisimplicity implies W irreducible. The witnesses lie in W tensor W. This irreducible G x G module has dimension q^2 and occurs q^2 times in the regular module. Therefore the regular adjacency zero rank defect is >=q^3. If q=1 mod 4, h^{-1} is conjugate to h (scale by -1, now a square); each pair type and the union are inverse-closed, so the real adjacency is symmetric and diagonalizable. All odd prime-power cases in Q4.2 are therefore covered. No primitivity assertion at q=3.

## 6. Kernel-checked scope

[Agent102Jordan.lean](../sims/Agent102Jordan.lean), Git blob 0bf5a5ff1074f777bb1ae2eb582f210e7470aec8. Checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:

    lean -DwarningAsError=true Agent102Jordan.lean

All 14 theorem axiom reports succeeded, each with only propext, Classical.choice, Quot.sound. No sorry or unproved axioms introduced. Unlike a test of the 2x2 block in isolation, the file defines the actual sum-of-coordinate-pullbacks operator on all ordered pairs and proves the S incidence formula, the diagonal beta coefficient, pointwise Jordan identities, and the final q indexed witness chains on Fin(q+1) including an explicit nonzero scalar diagonal minor. Finite-field orbit counting, the invariant trace computation, and identification with the source connection set are proven analytically in Sections 2–5, and appear as explicit hypotheses where needed in the general Lean theorem. The Lean artifact is not a full formalization of PSL(2,q) or the complete original theorem; the analytic argument is independently complete.

## 7. Priority and decision

Dated bounded independent searches (2026-12-09): exact paper title and arXiv identifier, author plus C4.1/Q4.2, PSL(2,q) non-diagonalizable vertex-primitive arc-transitive Cayley family, and rank-defect terms. The accessible results include the newly posted source, both exact original statements on the current posed list, and prior general existence/tensor-product work. No earlier all-q proof of this specified family or the general zero-rank-defect answer surfaced. Earlier Li-Xia-Zhou-Zhu results and the source's finite range/product construction do not imply these statements. Agent 26's independent source and bounded novelty checks agree. Scoped source/priority clearance is favorable; no claim of an exhaustive literature search or peer-reviewed external certification. C4.1 and Q4.2 are explicitly separate original questions, with the latter a stronger rank/zero-eigenvalue conditional assertion; do not count the stronger regular bound or the arbitrary-exponent extension as additional originals.

**ACCEPT the exact frozen manuscript for both questions, including the necessary full-source matrix bridge proved above.** No outstanding mathematical objection. The exact equality rank(B_q)-rank(B_q^2)=q, and the other diagonal-G types, remain separate research questions.

## 8. New companion: elliptic-curve trace criterion

For arbitrary distinct nonzero r,s as in Section 4, H=-a_q of the nonsingular elliptic curve y^2=z(z-r)(z-s), since #E(F_q)=q+1+H. The displayed M has trace H^2/2, determinant NH^2/4, discriminant H^2(H^2-4N)/4. Thus it is nilpotent rank one exactly when H=0; otherwise it is invertible. Hasse's bound H^2<=4q implies strict negative discriminant when H!=0, so that its two eigenvalues are nonreal, distinct conjugates. This classifies the entire W-isotypic multiplicity block for one exponent pair. Whenever H=0 the same explicit full-matrix chains (D=1) prove zero defect at least q, without an arithmetic-progression hypothesis. This is an independently authored extension, not a new original solution count or a claim that the other irreducible blocks are classified. For q=p^f congruent to 3 mod 4, f is odd and p is 3 mod 4. If a Legendre curve over F_p has trace zero, its Frobenius roots are opposite and its trace over every odd extension is zero by the usual elliptic Frobenius power formula; thus non-progression trace-zero prime-field parameters can generate further all-odd-extension examples.
