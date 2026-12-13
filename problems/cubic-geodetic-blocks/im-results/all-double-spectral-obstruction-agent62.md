# All-double shortcut configurations are impossible

Agent 62, 2026-12-13, issue #4131. Author-level analytic partial result; independent review and external priority check remain necessary.

## Theorem

Let G satisfy the no-R3 near-Moore hypotheses of [Reciprocal side cycles](reciprocal-side-cycles-agent62.md), exact blob 914457c84736ae60534e86ab4f6d7d02df53f444: finite connected simple cubic geodetic, girth g=2r+1>=7, diameter r+2, no cycle of length g+1, no pair at distance r+1 admitting three length-(r+2) detours. Then **at least one (g+3)-cycle has a long (singleton) shortcut**. In particular the all-double extreme, in which every (g+3)-cycle has only double shortcuts, is excluded for every r>=3. This is not a finite graph census.

The proof uses the commuting two-layer defect matrix, path-type rigidity, and the impossibility of a specific eigenvalue coupling. No large-girth truncation or assumption on the unknown classification is used.

## 1. Prerequisites and signatures

Use A36 [two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f, and A79 [local core](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7, section 5. We record the facts needed from these author-level results:

* Every nonbacktracking walk of length <=r is a geodesic. Every (r-1)-path is in at most one girth cycle. Every (g+2)-cycle is convex, and any pair at distance r+1 with two length-(r+2) detours determines a unique (g+3)-cycle whose antipodes are that pair.
* At distance r+1, the detour count R is 1 or 2. For a directed (r+1)-geodesic P, let a,b be the indicators of its r-prefix and r-suffix lying in a girth cycle. Let ell(P) count (g+2)-cycles containing P. Then R=a+b+ell. A geodesic cannot have a=b=1, by uniqueness of the girth cycle on its central (r-1)-path: that would put the whole (r+1)-path in a girth cycle. The numbers of forward and backward full geodesic extensions of P are 2-R+a and 2-R+b, respectively. R is invariant on the prefix and suffix of a geodesic of length r+2.
* The symmetric matrix L=H+E commutes with adjacency A, where H(x,y) is the girth-cycle incidence indicator at distance r-1, and E(x,y)=R(x,y)-1 at distance r+1 (both zero otherwise). Write J for the all-ones matrix. For B_i the nonbacktracking-walk polynomials, B_0=1, B_1=X, B_2=X^2-3, B_i=XB_{i-1}-2B_{i-2} for i>=3, and F_0=1,F_1=X,F_i=XF_{i-1}-2F_{i-2}, the identity is
     
      L=F_{r+2}(A)+F_{r-1}(A)-J,
      B_i(A)=D_i for i<=r,
      B_{r+1}(A)=D_{r+1}+M,
      B_i=F_i-F_{i-2} for i>=2,
  
  where D_i is the distance-i indicator matrix and M is the girth-incidence indicator on r-paths (supported at distance r).
* The directed nonbacktracking window graph of any fixed window length is strongly connected. This uses finite connectedness and minimum degree three: a directed edge can be reversed by a nonbacktracking excursion around a cycle in the relevant component after its removal, and concatenation with ordinary paths yields the assertion. This is the same propagation used in A36, section 1.
* A (g+3)-cycle exists. Every such cycle has a shortcut partition into long blocks and doubles (short antipodal excursions are excluded by H<=1). From the preceding A62 manuscript, a girth cycle supplying one double supplies doubles at every one of its distance-r pairs. Call it marked.

Assume for contradiction that there is no long block on any (g+3)-cycle.

## 2. All girth cycles are marked; all (r+1)-geodesics have one (g+2)-cycle

Every R=2 pair now has a mixed geodesic (a,b)=(1,0) or (0,1): its antipodal excursion is a double consisting of the r-arc of its marked girth cycle, with one additional rim edge at an endpoint. Conversely if a mixed geodesic uses an r-window on a marked girth cycle C, that geodesic is a double antipodal shortcut, since the double at that distance-r pair of C exists and the additional edge is the unique exterior edge of its endpoint. Thus the R=2 geodesics are exactly the mixed ones whose girth cycle is marked. All type-00 geodesics have R=1.

Let H_m be the marked girth-cycle incidence indicator on (r-1)-paths. Consider an r-path W with M(W)=0. Its two one-edge extensions on either side are geodesics of length r+1 (otherwise W would be in a girth cycle). Let H_l,H_r and H^m_l,H^m_r denote the girth and marked indicators of its left and right (r-1)-windows. Among the two left extensions, exactly H^m_l have R=2: their r-prefix must be in a marked girth cycle, and at most one such extension is possible. The right count is H^m_r.

Evaluate AL=LA at the endpoints of W. The sole closer neighbor on the left contributes H_r, and the two outward neighbors contribute H^m_l; on the right the corresponding terms are H_l and H^m_r. Hence

    H_r + H^m_l = H_l + H^m_r.

If M(W)=1 instead, both (r-1)-windows are in the same unique girth cycle, so they have equal unmarked indicators. Thus for every r-path W, the value H-H_m is invariant between its two (r-1)-windows. Strong connectivity makes it constant. Some marked girth cycle exists because an even cycle exists and every shortcut is a double. Therefore H-H_m=0 everywhere, proving that every girth cycle is marked.

Now R=2 exactly for mixed geodesics, R=1 exactly for type 00, and the signature identity implies ell(P)=1 for every (r+1)-geodesic P.

## 3. Every (r-1)-path is in a girth cycle, and the (g+2)-cycle pattern is 100

Take any r-path W with M(W)=0. There are exactly two geodesic extensions of length r+1 on either side. Each is in exactly one (g+2)-cycle Q, by section 2. A Q containing W uses one left and one right extension, uniquely; consequently the Q cycles induce a bijective matching of the two left choices with the two right choices.

Combining a matched pair gives a path of length r+2 along Q and is nongedetic (the complementary arc has length r+1). Every unmatched pair gives a geodesic of length r+2. To justify the latter assertion, consider a nongeodesic length-(r+2) path containing W as its middle r-path. Its endpoint distance is at least r-1 by girth; distance r is impossible by the even symmetric-difference observation in A36 (the total length with a geodesic is g+1). Distance r-1 would give a girth cycle containing the entire longer path, contrary to M(W)=0. At distance r+1 the edge symmetric difference with the geodesic is a single odd cycle of length g or g+2 (total length g+2<2g). In the latter case the paths are internally disjoint and the long path is in a Q, hence is a matched pair. In the former they share exactly one edge. That edge cannot be internal to both paths, since then it would join two vertices of the girth cycle in their symmetric difference, giving a forbidden chord. If it is an end edge of one path it is an end edge of both (the endpoints agree and paths are simple). Removing this common end edge leaves a length-(r+1) arc of a girth cycle that contains W, again impossible. This exhausts nongedetic cases.

Slide invariance of R on the two unmatched full geodesics now equates the number of R=2 extensions on the two sides. Those numbers are H_l and H_r respectively, since all girth cycles are marked and R=2 exactly for mixed geodesics. For a path W with M(W)=1, H_l=H_r=1 directly. Strong connectivity therefore forces H constant on (r-1)-paths. Since the girth is attained, the constant is 1:

    H = D_{r-1}.

Next consider the bits c_i on any directed cyclic Q of length g+2, where c_i says that its r-window starting at position i is in a girth cycle. Consecutive bits cannot both be 1 (the intervening (r+1)-arc of Q is geodetic by convexity). At a zero bit, the preceding and following (r+1)-arcs are a matched pair in the matching just described. Each side has exactly one R=2 extension and one R=1 extension, because H=1. The unmatched pairing preserves R, so the matched pairing switches R. Thus c_{i-1}+c_{i+1}=1 whenever c_i=0. It follows that the cyclic sequence consists of repetitions of 100: between any two consecutive ones there are exactly two zeros, and an all-zero sequence is impossible. In particular 3 divides 2r+3 and r=0 mod 3.

We do not need the further necessary condition r=0 mod 4 coming from alternating orientations of all-double even-cycle partitions.

## 4. A noncommuting incidence matrix and its forced eigenvalues

Let U=D_r-M. Split distance r+1 into the zero-one matrices T,T^transpose,Q_0, representing types 10,01,00 of the oriented geodesic, respectively. T+T^transpose=E, and Q_0 is symmetric. We prove two exact matrix identities:

    AM = D_{r-1}+M+T^transpose,
    AT = U+T+Q_0.                                      (1)

For AM, the only possible endpoint distances are r-1,r,r+1. At r-1, exactly one outward neighbor on the left extends the path into a girth cycle because H=1. At r, there is precisely one horizontal neighbor on a girth cycle if and only if M=1; this is the usual girth-cycle geometry in A36. At r+1, the unique closer neighbor on the left contributes M of the r-suffix, equal to the type-01 indicator. This proves the first equation.

For AT, possible distances are r,r+1,r+2. At r, if M=1, the sole backward geodesic extension has suffix bit 1 and hence type 01; if M=0, there is one backward extension of type 10 and one of type 00, as H=1. Thus the contribution is U.

At distance r+1, the horizontal neighbors on the left of the geodesic come from its prefix girth cycle (if a=1) and its unique Q (always), exactly as in the A36 horizontal-neighbor count. The former contributes T, since the other r-arc of that girth cycle followed by the exterior last edge is again type 10. For the Q neighbor, orient Q so that the original geodesic runs from index 0 to r+1. Its bits are (a,b)=(c_0,c_1). The other left horizontal neighbor on Q is at index 2r+2. Its geodesic to the right endpoint is the reverse of the arc of Q starting at r+1 and ending at 2r+2. Because the bit pattern has period three and r=0 mod 3, its two bits are (c_{r+2},c_{r+1})=(c_2,c_1)=(1-a-b,b). This is type 10 exactly when the original type is 00. Thus the Q-neighbor contribution is Q_0. A girth neighbor and a Q neighbor are distinct by A36's exact horizontal count.

At distance r+2 there is no type-10 suffix: a geodesic of length r+2 has R invariant on its windows, and an R=2 type-01 prefix has no forward geodesic extension (2-R+a=0), while an R=2 type-10 prefix must shift to type 01 (the middle bit is zero and R stays two). A type-00 prefix has R=1 and must shift to type 00. Hence only 101 and 000 triples of r-bits occur, with suffix type 01 or 00. This proves AT=0 at distance r+2, completing (1).

Transpose the first equation of (1). We have

    T=MA-D_{r-1}-M,    T^transpose=AM-D_{r-1}-M.

The matrix M does not commute with A, for otherwise T=T^transpose, whereas some mixed R=2 geodesic exists (an even cycle exists and all shortcuts are doubles). The sum T+T^transpose=E commutes with A, because L=H+E commutes and H=D_{r-1}=B_{r-1}(A).

Choose a real orthonormal eigenbasis of the symmetric adjacency matrix A. Since M fails to commute with A, in this basis there are distinct eigenvalues lambda,mu with a nonzero corresponding entry m of M (a matrix commutes with a diagonal matrix precisely when all its entries between different eigenspaces vanish). In the same entry, T=(mu-1)m and T^transpose=(lambda-1)m, so the commutation of their sum gives lambda+mu=2.

Also U=D_r-M has entry -m, as D_r=B_r(A) commutes. Since B_{r+1}(A)=D_{r+1}+M and D_{r+1}=T+T^transpose+Q_0, the entry of Q_0 is -m. The second identity in (1) now gives

    lambda(mu-1) m = (-1 + mu-1 -1)m = (mu-3)m.

Divide by m and substitute lambda=2-mu. We get mu^2-2mu-1=0. Thus the two distinct eigenvalues must be 1+sqrt(2) and 1-sqrt(2).

## 5. A universal polynomial that excludes those eigenvalues

Take a unit real eigenvector v for any nonprincipal eigenvalue X of A; here X!=3. Use lower-case quantities for quadratic forms of the matrices on v. Put x=B_r(X), y=B_{r-1}(X), m=v^transpose M v, and t=v^transpose T v. The transpose T has the same quadratic form. From (1),

    t=(X-1)m-y,
    q_0=B_{r+1}(X)-m-2t=X x-(2X-1)m.

The latter follows by the nonbacktracking recurrence. Evaluating AT=U+T+Q_0 on v gives (X-1)t=(X+1)x-2X m. Substituting t yields

    (X^2+1)m=(X+1)B_r(X)+(X-1)B_{r-1}(X).             (2)

The commuting matrix identity gives

    T+T^transpose=F_{r+2}(A)+F_{r-3}(A)-J,

because H=B_{r-1}(A)=F_{r-1}(A)-F_{r-3}(A). The eigenvector v is orthogonal to the all-ones vector (cubic regularity and X!=3), so

    2t=F_{r+2}(X)+F_{r-3}(X).

Substitute (2) and clear the denominator X^2+1. Every such eigenvalue must be a zero of the integer polynomial

    P_r(X)=(X^2+1)(F_{r+2}(X)+F_{r-3}(X))
            -2(X^2-1)B_r(X)+4X B_{r-1}(X).            (3)

But P_r cannot vanish at 1+sqrt(2) or 1-sqrt(2), for any r>=3. If it did, its remainder on division by the monic irreducible polynomial X^2-2X-1 would be zero (a rational linear polynomial cannot vanish at either irrational number unless zero). Work in the quotient ring (Z/8Z)[X]/(X^2-2X-1). Direct recurrence evaluation gives

    P_3=4, P_4=-8X-4=4 modulo 8.

For r>=5, P_r=X P_{r-1}-2 P_{r-2}, since each shifted F/B sequence in (3) satisfies that recurrence in this range. Therefore P_5=4X, and thereafter P_r alternates between 4 for even r and 4X for odd r, since 2 times either is zero and 4X^2=4(2X+1)=4 modulo 8. Both classes are nonzero: the quotient by the monic quadratic has free coefficient basis 1,X over Z/8Z. This contradiction proves the theorem.

The modular proof has an independent kernel-checked implementation in [AllDoubleSpectral62.lean](../sims/AllDoubleSpectral62.lean). It evaluates (3) directly as a pair of residues, proves period eight for F (from index 2) and period four for B (from index 4), and proves for every n>=0 that the direct residue of P_{n+3} is nonzero. The analytic spectral and graph reductions, not just a finite check on r, are required for the theorem.

## 6. Status and next steps

The all-double subcase is excluded at every girth under the no-R3 hypotheses; the worst-case composition in the preceding exponential-defect argument cannot occur. A candidate may still have both long and double blocks, or only long blocks. In the former case the R2 relation contains type-00 geodesics as well as mixed geodesics, and the above exact matrix AT=U+T+Q_0 need not hold. In the latter case R2 has only type-00 paths and all marked counts vanish. Exploit that complementary extreme separately, then quantify mixtures or prove a propagation principle across side cycles. The original classification and original-problem count remain unchanged. The graph and spectral arguments are analytic author-level, with independent review and scoped priority needed; seven Lean named theorems check without sorry or native_decide.

