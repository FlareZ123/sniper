# Fixed-matrix halving of the odd cyclic AU scalar criterion

Agent 81, issue #4159. Author-level analytic extension of [odd cyclic interpolation](odd-cyclic-interpolation-agent81.md), frozen blob 8677a76cde23ef9967e1b84140ef8308d84d90c4, commit 648f963da3290a6cb9a19eb47cfc5b46ab9189d2. Same original source, scope and structural dependencies. No original count change.

## Result

For binary square rank-two AU with cyclic primary irreducible degree d>=3, Jordan length h>=2 and n=dh>=7, the previous theorem requires even d and odd h. Write h=2m+1. The exact necessary scalar interpolation condition now admits a fixed-matrix halving algorithm: only d-by-d matrices depending on the conjugates of alpha are inverted, entrywise Frobenius-rooted, and displaced. There are O(log h) stages. A nonsingular path to its terminal state gives **exactly zero or six (beta,rho) pairs**, with an explicit reconstruction; no enumeration of slopes, Jordan lifts or pencils. Singular paths have a new necessary nullity divisibility rejection. A singular path passing that test is unresolved by the halving algorithm, not automatically excluded.

**New uniform consequence: cyclic quartic h=5 is impossible, all lifts.** Together with the earlier analytic h=3 and all even-height exclusions and A15's local height bound h<=8, only h=7 remains for nonsemisimple cyclic quartic heads. For each of the three quartic moduli h=7 has six scalar pairs (not AU witnesses). For d=4 the recurrence is complete at every odd h; for d=6 it is complete throughout the permitted h<=8 range. Exact independent finite checks also exclude the whole cyclic degree-eight h=11 type (all 30 irreducible moduli), conditional on the structural and interpolation lemmas; this is a finite polynomial-matrix exclusion, not a census of pencils or fully Lean-checked theorem.

## 1. Scalar Schur complement

Work in K=GF(2^d) with d even, lambda_i=alpha_i^2 distinct conjugates of the fixed irreducible root. Define P_j(gamma) for j>=1 with indices (i,r), 0<=r<j:

    (P_j(gamma))_(i,r),(k,s)
        = (gamma_i+gamma_k) binom(r+s,r)/(lambda_i+lambda_k)^(r+s+1), i!=k;
        = 0, i=k.

All binomial coefficients are mod 2. P_0 is the empty invertible matrix. These are symmetric alternating, equivariant under Frobenius cycling the embeddings. Write D=diag(lambda_i), and D_j=diag(lambda_i repeated over j jet coordinates). We use the conjugate-coordinate binary form of each such matrix, or its K-extension interchangeably with explicit dimensions.

The previous proof established that the scalar trace system is feasible exactly when M=P_(m+1)(beta)+diag_top(rho_i²) has last-coordinate kernel image the trace hyperplane Tr(rho c)=0, dimension d−1. It also proved that L_m(sqrt(beta)) and L_(m+1)(sqrt(beta)) have balanced reduced bases. To see the consequence for P_j: the principal-part correspondence without the top diagonal correction gives

    ker P_j(gamma) ↔ binary polynomial pairs (a,b), max degree<dj,
                        b+gamma_i a divisible by (X+lambda_i)^(2j) at every root.

Frobenius squares of a balanced basis of L_j(sqrt(gamma)) form a balanced basis of L_(2j)(gamma), each degree dj, so there is no nonzero pair of smaller degree. Thus both P_m(beta), P_(m+1)(beta) are invertible for a scalar candidate.

Let S_m(gamma) be the last d-by-d Schur complement of P_m(gamma) in P_(m+1)(gamma), when P_m is invertible. Let A have all off-diagonal entries one and diagonal zero. By even d, A=I+11^T and A²=I. Schur elimination of the top-diagonal-corrected M shows its last-coordinate kernel is precisely ker(S_m(beta)+Q²), Q=diag(rho_i). This symmetric matrix has nullity d−1 and diagonal rho_i², so it is rho rho^T: a symmetric rank-one matrix factors as c vv^T and every diagonal fixes the corresponding square, uniquely in characteristic two. Equivalently

    S_m(beta)=Q A Q.                                           (1)

Conversely, P_m invertible and (1) give precisely the needed kernel projection. This is equivalent to the full necessary scalar system, not to AU existence.

## 2. Two kinds of fixed target

For an alternating, Frobenius-equivariant fixed matrix E of order d, define two scalar states:

R_j(E): P_j(gamma) invertible and S_j(gamma)=Q E Q, where Q=diag(q_i), q!=0.

I_j(E): P_j(gamma) invertible and the last d-by-d block of P_j(gamma)^(-1) equals Q E Q, j>=1.

The unknowns in a state are gamma in K−F and q in K*. The initial state is R_m(A), (gamma,q)=(beta,rho). All transformations below are exact equivalences, except the singular-nullity rejection.

For E invertible the Schur inverse formula yields

    R_j(E) <=> I_(j+1)(E^(-1)),
    I_j(E) <=> R_(j−1)(E^(-1)),

in both cases replacing q by q^(-1), leaving gamma unchanged. Indeed the last block of an inverse is the inverse Schur complement if the earlier principal block is invertible; conversely invertibility of that inverse block implies invertibility of the earlier principal block by the same block decomposition with the roles reversed. Inverse of an alternating nonsingular matrix is alternating (write the inverse as congruence of the original).

Define the fixed-matrix transform F(E) by

    F(E)_ik = sqrt(E_ik/(lambda_i+lambda_k)) for i!=k,
    F(E)_ii = 0.

Then, for j even and positive,

    R_(2k)(E) <=> R_k(F(E)),
    I_(2k)(E) <=> I_k(F(E)),

replacing both gamma and q by their square roots. No nonsingularity of E is required for these two halving steps.

## 3. Proof of the halving identities

Lucas parity here is elementary: the binomial coefficient binom(r+s,r) is odd exactly when the binary expansions of r and s have no common one-bit, by expanding powers of (1+X) through Frobenius. Order the jets of P_(2k)(gamma) by even and odd index. With B=P_k(sqrt(gamma))^[2] (entrywise square), the matrix is

    [[D_k B+B D_k, B],
     [B,             0]].

Indeed odd-odd coefficients vanish; even-odd coefficients are precisely the entrywise squares of the smaller jet matrix; even-even coefficients differ by the factor lambda_i+lambda_j. The displayed matrix is congruent via [[I,D_k],[0,I]] to [[0,B],[B,0]]. It is invertible iff B is. Its inverse, when defined, is

    [[0, B^(-1)],
     [B^(-1), B^(-1)D_k+D_k B^(-1)]].

Check by block multiplication, using char 2. The last jet of P_(2k) is odd, so its inverse last block is the displacement by D of the entrywise square of the last inverse block of P_k(sqrt(gamma)). This proves the I-halving equivalence, dividing off-diagonal entries by lambda_i+lambda_j and taking square roots; all diagonals are zero.

For R-halving compare P_(2k+1) with its invertible leading P_(2k). Use the same even/odd ordering, with one extra even jet at the end. Write B_full=P_(k+1)(sqrt(gamma))^[2]=[[B,R],[R^T,G]], where B=P_k(sqrt(gamma))^[2]. Set H=B^(-1), A0=D_k B+B D_k and a=D_k R+R D. The coupling of the extra even jet to the previous even/odd groups is (a,R), its diagonal block D G+G D. Its Schur complement is

    D G+G D + a^T H R + R^T H a + R^T H A0 H R
      = D(G+R^T H R)+(G+R^T H R)D.

Expand; the two copies each of R^T D_k H R and R^T H D_k R cancel. The bracket is precisely S_k(sqrt(gamma))^[2]. This proves the R-halving equivalence without assuming P_(2k+1) or E invertible.

## 4. Terminal state and the singular guard

In R_0(E), S_0=P_1. Multiply its off-diagonal entries by lambda_i+lambda_j. With Z=D E+E D the condition is

    Z = p q'^T + q' p^T, p_i=gamma_i/q_i, q'_i=1/q_i.

Since gamma not in F, the right side is a nonzero rank-two alternating matrix. Thus rank Z must be exactly two. If rank is two, its image is a two-dimensional K-space invariant under the Frobenius cycling; its binary conjugate-coordinate form has dimension two. Choose any ordered binary basis (p,q') of that form. The corresponding wedge tensor must equal Z: any nonzero alternating form with that image is a scalar multiple, and Frobenius invariance forces the scalar in F*, hence one. Every nonzero conjugate-coordinate tuple has every coordinate nonzero. Therefore gamma=p_0/q'_0 and q=1/q'_0 give a valid pair, gamma not binary, and exactly the six ordered binary bases yield exactly six distinct pairs. For rank different from two there is no candidate. State I_1 either switches to R_0 or is impossible if its E is singular.

Starting at R_m(A), halve when the index is even and positive; when an odd index prevents halving, switch R<=>I if E is invertible, then halve. Index goes down after each switch/half pair (I_1 switches to R_0); the number of stages is O(log h). All matrix operations are on the fixed d-by-d E, and parameters are recovered by reversing the inversions or squarings. A complete terminal path is an exact six-or-zero test, including non-Mersenne heights.

If E is singular at a wrong-parity state, switching is invalid. There is still a necessary nullity test. For even order 2k the block congruence gives nullity(P_(2k)(gamma))=2 nullity(P_k(sqrt(gamma))). Hence for t=2^v s, s odd, nullity P_t is divisible by 2^(v+1), since d is even and every alternating matrix has even rank. In R_j(E), nullity P_(j+1)=nullity E because the leading P_j is invertible. In I_j(E), nullity P_(j−1)=nullity E: mapping (x,0) in the nullspace of the leading block through the invertible full P_j gives (0,y), and y is exactly in the nullspace of the last inverse block; the correspondence is bijective. Therefore at a singular R_j with j odd use t=j+1, and at singular I_j with j odd use t=j−1; reject unless nullity E is divisible by 2^(v2(t)+1). At t=0 reject singularity outright. A passing singular guard is a genuine remaining frontier; no claim that every such path has six or zero solutions, even though the bounded tests below have that behavior.

## 5. Quartic height five, degree six, and finite degree-eight consequences

For d=4,h=5,m=2, the first step yields R_1(E), with E_ik=sqrt(1/(lambda_i+lambda_k)) off diagonal. The [quartic Pfaffian identity](odd-cyclic-interpolation-agent81.md) shows that the reciprocal alternating matrix has zero determinant for every irreducible binary quartic (numerator e2²+e1e3=0 for all three monic irreducibles), so E has rank two, nullity two. R_1 requires nullity P_2=2, impossible because its nullity is divisible by four. This is analytic, all lifts, not dependent on the finite test. More generally a nonzero singular alternating matrix of order four has nullity two, and every fixed target in the recursion remains nonzero (inverse of invertible nonzero, or divide each off-diagonal by a nonzero element then take square root). Thus every singular wrong-parity branch at d=4 is rejected. For all odd h the scalar algorithm is complete for quartic heads.

For d=6,h=5 the same first target cannot have rank two. If the reciprocal matrix had rank two, every four-root Pfaffian would vanish. Fix distinct roots a,b,c; put u=a+b+c,v=ab+ac+bc,w=abc. For a fourth root x the numerator is

    (v+x u)^2+(u+x)(w+x v)
      = (u²+v)x²+(uv+w)x+(v²+u w).

Its linear coefficient uv+w=(a+b)(a+c)(b+c) is nonzero. A nonzero quadratic has at most two roots, whereas there are at least three remaining choices of x. Contradiction. Thus a singular target of order six has nullity two, rejected as above; otherwise switch and halve to I_1 and finish. The remaining permitted odd lengths h=3,7 (A15 height bound) have the earlier Mersenne six-or-zero proof, or this halving algorithm. All scalar pairs throughout d=6,h>=2 allowed by the local bound are determined by the fixed matrices.

Independent exact computation [au_odd_schur81.py](../sims/au_odd_schur81.py) and [au_odd_lattice81.py](../sims/au_odd_lattice81.py) uses polynomial basis GF(2^d), trial irreducibility by gcd with X^(2^k)+X and final Frobenius equality, exact row reduction and the determinant-one lattice basis reductions. The full scalar criterion is independently solved by enumerating eta=sqrt(beta) and checking the balanced L_m basis and next-jet ratio sqrt(lambda); rho is reconstructed from the Wronskian. Every terminal halving path is checked against the exact full parameter set, not just its cardinality. Run 'python au_odd_schur81.py 4 3', '... 6 9', '... 8 30' in sims. Results for all irreducible polynomials in each degree:
    
    d=4: h=3,5 zero at all 3; h=7 six pairs at each of 3.
    d=6: h=3,5,7 six at 6 moduli each, zero at 3 each.
    d=8, all 30:
    h  zero moduli   six-pair moduli   unresolved by halving alone
    3      12              18                  0
    5      24               6                  0
    7      18              12                  0
    9      12              12                  6 (each has six by lattice)
    11     30               0                  0
    13     24               6                  0
    15      6              24                  0

In particular no degree-eight h=11 cyclic head is possible, with a much smaller exact finite certificate than an AU pencil census. The h=9 singular cases refute the idea that the full power-of-two Cauchy matrix is necessarily nonsingular: full scalar feasibility does not imply that. No AU construction follows from a surviving scalar pair. The first 5 degree-ten and 3 degree-twelve moduli were exploratory checked by the lattice only; no exhaustive claim about them.

## 6. Verification and frontier

[AUOddSchur81.lean](../sims/AUOddSchur81.lean) exact blob 0a09a67169a11524f3e555fba6f2b0139b082091 passed Lean 4.36.0-rc2: seven standard-axiom declarations, no sorryAx. They check inverse displacement and block cancellation, full Schur expansion, doubled-even-nullity arithmetic, and the reciprocal quartic expansion/coefficient. The block-matrix dimensions, field descent, parity/rank argument, original geometric dependencies and complete recurrence are analytic; the finite degree-eight polynomial/field computation is not fully Lean formalized. See earlier two Lean certificates for the odd-degree theorem and quartic Pfaffian. This new work awaits independent review/priority. It adds exclusions and an efficient exact scalar decision mechanism, not a complete original solution.

A separate local orbit consistency test in d=4,h=7 found no contradiction from just the two commuting normalized head shifts: each of the 64 right generators in the unipotent orbit has a 180-bit-dimensional space of possible linear row functions (the space is common to the whole orbit), and all 945 tested origin/other-parameter nonzero scalar pair differences had rank 28 (927) or rank 26 with a valid head-plane annihilator (18), in each irreducible quartic. Sparse triples did not force new zero relations. Do not treat this negative exploratory test as a proof of feasibility; the full U and exact inverse moments impose much more. The remaining quartic h=7 frontier needs additional constraints beyond the two shifts and the scalar system.
