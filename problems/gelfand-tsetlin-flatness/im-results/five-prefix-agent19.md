# Five marked cycles: all-characteristic Gelfand–Tsetlin prefixes through k=5

Agent 19, 2026-12-08. Author-level theorem; independent review requested. Exact local certificates: [gt5_verify.py](../sims/gt5_verify.py) (Git blob 06fe88bd63373c04ed0c16f93387d4a6e86d5f48) and [gt5_small.py](../sims/gt5_small.py) (3515202f2de51e8900b28796a6187e2eb6dc8bfd). Both passed locally. This extends [the four-step theorem](four-prefix-agent19.md) and Agent 10's [three-step theorem](cut-join-prefix-agent10.md); it does not resolve the entire original [MO 497831](https://mathoverflow.net/questions/497831/does-the-gelfand-tsetlin-subalgebra-have-a-characteristic-free-basis) for arbitrary k. The five-step certificates are exact Python integer/finite-field calculations, not Lean kernel proofs. Priority beyond the repository is not established.

## 1. Statement

For n >= 5 and any field K let J_i = sum_{j<i}(j i) and B_K(n,k) = Z(K[S_n]) K[J_1,...,J_k]. Let P(n) count partitions and q_j(n) count partitions into at most j parts. Then

    dim_K B_K(n,5) = 26 P(n) - 2 q_4(n) - 8 q_3(n) - 22 q_2(n) - 10n + 12.

The integral image of Z(Z[S_n]) Z[J_1,...,J_5] inside Z[S_n] is saturated, and an integral basis of the image gives a basis over every field after base change.

In characteristic zero the usual branching/content-eigenvalue argument counts the sum of f^mu over pairs of partitions mu of 5, lambda of n with mu contained in lambda. Indeed a central character determines lambda and the first five contents determine precisely a standard-tableau prefix of shape mu; every such prefix extends to lambda. The seven shapes (5),(41),(32),(311),(221),(2111),(11111) have respectively 1,4,5,6,5,4,1 tableaux. The numbers of lambda omitting those shapes are respectively q_4, q_3+1, q_2+n-2, 2q_2, q_2+n-2, q_3+1, q_4. For (32) the complement consists of hooks or diagrams of width at most 2, whose intersection has size 2. For (311) the complement consists of diagrams with at most two rows or at most two columns, disjoint for n >= 5. The other counts are immediate by conjugation and the row/column conditions. Hence the displayed dimension is the characteristic-zero upper bound.

Put A=K[J_2,J_3,J_4,J_5] inside K[S_5], with monomials in the order of the 26 exponent vectors in gt5_verify.py. Exact unit-pivot row reduction on their coefficient vectors (columns the 120 lexicographically ordered permutations) gives an integral triangular minor of determinant +/-1. This certifies a rank-26 lower bound in every characteristic. Over Q the full JM algebra has dimension 26 by the same tableau argument. Since the minor is unimodular, every integral JM monomial is an integral combination of these 26 monomials: its rational coordinates are obtained by solving the unimodular subsystem. Consequently the 26 monomials are an integral basis of the JM algebra, also over every field by reduction. The two parity sums of the permutations of S_5 belong to A by exact integral reduction; let H denote their span. Its dimension is two in every characteristic, since the supports are nonempty and disjoint. Both parity sums multiply on the right by any transposition to the opposite parity sum.

For n=5 the 26-dimensional lower bound already matches the claimed upper bound. Assume n >= 6 below. The map from one copy of A for each partition lambda of n, sending F_lambda to C_lambda F_lambda (sum over lambda), has image B_K(n,5), where C_lambda is the integral class sum. Its matrix is integral in the above basis and hence has rank at most the characteristic-zero rank over every field. It remains to bound the dimension of the kernel W by

    K_target = 2 q_4 + 8 q_3 + 22 q_2 + 10n - 12
             = 2 p_4 + 10 p_3 + 32 q_2 + 10n - 12,

where p_j = q_j - q_{j-1} is the number of partitions into exactly j parts.

## 2. Marked-cycle equation and a local finite certificate

Choose five marks, positive integer arc lengths a_0,...,a_4 and unmarked cycle lengths rho with total n. For sigma in S_5 let lambda_a(sigma) be the partition whose parts are the sums of a_i on the cycles of sigma together with rho. For a relation in W we have the following equality in K[S_5]:

    sum_{sigma in S_5} F_{lambda_a(sigma)} sigma = 0.             (1)

To see this, for any tau in S_5 construct a permutation g on n letters by assigning disjoint directed arcs of lengths a_i from mark i to mark tau(i), with the specified unmarked cycles. In g h^{-1}, for h in S_5 on the marks, the arcs are reattached at the marks by h^{-1}; the resulting cycle lengths equal lambda_a(h^{-1}tau). Thus the coefficient of g in sum C_lambda F_lambda is the coefficient of tau on the left of (1). This works for all tau; no distinctness of the lengths is needed.

For a partition lambda with at least five parts, select any five whole parts as the a_i and let the others be rho. In (1) the identity term is F_lambda and every other term has fewer parts. Therefore the values on at most four parts determine the relation injectively.

Now set rho empty. For a set partition g of {0,1,2,3,4}, write T_g for the sum of all permutations whose unordered cycles have these supports. Let F_g = F_{lambda_a(sigma)} for any sigma of support g. Relabel the five marks in (1), subtract the original equation and group coefficients. The singleton and one-block set partitions cancel, and we obtain

    sum_{g: 2 <= |g| <= 4} F_g (T_{tau g} - T_g) = 0            (R)

for all tau in S_5. In particular this equation holds for every positive five-tuple summing to n. If two support partitions have equal arc-weight multisets then their F_g are equal; this does not require distinct arc lengths.

Here are complete conventions and the local certificate statements used below. They permit an independent implementation without relying on any large-n rank experiment.

Order set partitions g by (-number of blocks, descending list of block sizes, sorted tuple of sorted blocks), lexicographically. The 50 blocks have indices 0..49: 0..9 are single-edge partitions (one pair), 10..24 are pair-pair-single, 25..34 are triple-single-single, 35..49 have two parts. Let R be the integer coefficient matrix of (R) with 26 columns per block, rows (tau,p) for each mark relabeling and each output permutation p. The code constructs it directly from the monomials and permutation products; the first 30 lexicographic relabelings suffice except where all 120 are explicitly used. All statements below are exact implications of (R).

* **Edge-only relation**, with all blocks of <=3 parts zero: for char(K) other than 2,5, all edge values differ by elements of H. In characteristic 2 the differences lie in a fixed six-dimensional subspace D containing H, and the sum of the four edges incident to a mark lies in H. In characteristic 5 the differences lie in a fixed eight-dimensional D containing H, and X_ij+X_kl-X_ik-X_jl lies in H for four distinct marks. Here X_ij is the edge value. Proof/certificate: the edge matrix has rank at least 216 outside 2,5 (integer row combinations have denominators supported on 2,5 and triangular pivots supported on 2,5,7; a separate mod-7 test certifies rank 216). The common-value-plus-H subspace has dimension 26+9*2=44 and lies in the edge kernel by transposition conjugacy invariance and the parity-sum property. Hence it is the entire edge kernel outside 2,5. The two exceptional statements are checked by a finite-field kernel basis, taking D to be the span of adjacent-edge differences and checking containment of every difference, H, and the indicated star/quadrilateral image. Since the equations are over the prime field these statements extend to arbitrary fields of that characteristic.
* **Three-part projected rank tests**: when two-part values vanish, eliminate edge variables and specified later three-part variables. The following table gives target blocks (which share one value), nuisance blocks (eliminated), and at least the displayed number of independent equations on the target, with all earlier variables held fixed. All lists use zero-based block indices. E denotes 0..9, T denotes 25..34. Except for G, the nuisance block columns are independent variables; for G, T is also eliminated independently.

    test | nuisance            | target         | odd/zero char | char 2
    G    | E,T                 | 17,20          | 16            | 16
    M3   | E                   | 14,17,20,29    | 6             | 10
    M4   | E,17,20             | 14,29,30       | 6             | 10
    M5   | E,17,18,20,23,29    | 14,30          | 6             | 10

  For each test the program projects the rows to the nuisance variables and the sum of the target block columns. Echelon rows whose leading column is in the target provide the claimed lower bound on the number of equations on the target with nuisance eliminated. For odd/zero characteristic the certificate constructs exact integer row combinations (via rational combinations with power-of-two denominators); the independent target pivots are powers of 2. For characteristic 2 it uses exact modular elimination. Only the leading-target rows need to be retained; coefficients of omitted earlier variables impose no restriction on the validity of the conditional rank bound.
* **Odd n, characteristic 2, exceptional target (2,2,n-4)**: use arcs (1,1,2,t,t+1) with n=2t+5. For t>=3 eliminate nuisance groups [0],[1],[2],[3,7],[4,8],[5,9],[6],[14,21,24,30],[15,31],[17,20],[18,23],[29] and take target group [13]. For t=1 use nuisance [0,1,3,5,7,9],[2],[4,6,8], target [13,14,17,20,21,24,30]; for t=2 use nuisance [0,2],[1],[3,4,7,8],[5,9],[6],[14,18,21,23,24,29,30],[17,20], target [13,15,31]. Every group in these lists consists of equal weighted partitions, and all unlisted blocks of 3 or 4 parts are earlier in increasing (number of parts, lexicographic order on ascending parts). This follows by adding the five indicated arc lengths to the blocks; the generic lists are valid for every t>=3, including additional coincidences (eliminating independently any coincident nuisance groups is harmless). All three projected ranks are at least 10 mod 2; the two small cases are checked in gt5_small.py.
* **Odd n, characteristic other than 2,5, exceptional target**: six independent integer linear forms ell on A have the following consequence of (R), after eliminating edge values, with two-part values zero. For the scalar triple function h=ell(F), write u_i=h(1,i,n-1-i), v_i=h(2,i,n-2-i). For positive t,c with n=4+t+c, take arcs (1,1,2,t,c). The following identity holds:

    v_t + v_{t+1} - v_2 - u_t + u_3 + u_1 - u_{t+2} - u_2 = 0.    (O)

  The six forms in the code have the identity minor on columns 0,1,2,3,5,6. The code forms the exact symbolic groups of weighted partitions with arc weights 1,1,2,t,c as affine forms in t,c. It verifies the displayed identity for each ell by exact integer row combinations, with denominators dividing powers of 2 and 5. All actual equalities follow by substitution, including coincidences of the affine values.
* **Characteristic 5, scalar quotient**: eliminate the edge variables and put two-part variables zero. For the resulting row space on the 25 three-part blocks let N be a basis of its kernel, viewed as 25-tuples in A. The code uses all 120 relabelings for this calculation. Let L be the annihilator of the image of N under sum(pair-pair-single blocks) minus sum(triple-single-single blocks). It has dimension 6. The 14-row pattern matrix P in the certificate is the nullspace of the scalar image of N under the first basis form of L (on all 25 blocks). The code checks that every pattern in P annihilates the corresponding scalar image for **each** of the six basis forms of L, so the same 14 patterns apply to all ell in L. The scalar versions of G,M3,M4,M5 have target rank at least one, eliminating the indicated three-part nuisance columns; the scalar (2,2,n-4) test using arcs (1,1,1,1,n-4), target [14,17,20], also has target rank one. Finally with the symbolic arc grouping (1,1,2,t,c), the pattern row space contains

    u_{t+2} + 3u_{t+1} + u_t + 4u_3 + 2u_2 + 4u_1 = 0            (F)

  for every ell in L. Membership is checked after exact symbolic compression and finite-field elimination. These checks certify the implications even when individual arc weights coincide.

The script has no large symmetric-group enumeration: only the 120 permutations of S_5, their products and finite local coefficient matrices. Integer monomial computations use Python arbitrary-precision integers. All entries in the fixed-size modular arrays are bounded (uint8 row operations have intermediates at most 42 for primes <=7); integer row combination identities are checked with Python integer arithmetic entry by entry. The certificate is constructive and independent of n; it is not an extrapolation from small ranks.

## 3. Bound on the four-part homogeneous kernel

Let W4 be the kernel of restriction of W to partitions with at most three parts. Its four-part values determine it by (1). Let h denote a symmetric function on positive four-tuples of sum n with values in a quotient of A as appropriate. By choosing arcs (1,a,b,c,d), the edge comparison for (1,a) and (1,b) transfers one unit between any two positive parts of a four-part partition. These transfers connect all four-part partitions: repeatedly transfer from a part >1 to the first part. Hence all four-part values have a common coset modulo H (outside 2,5) or modulo D (characteristics 2 and 5).

Outside 2,5 this gives

    dim W4 <= 2 p_4 + 24.

In characteristic 2, work modulo H. The star identity implies, for all positive t,x_1,...,x_4 with sum n,

    sum_i h(x_1,...,x_i+t,...,x_4) = 0.

A constant satisfies this equation in characteristic 2. After choosing the common coset modulo D, the variation in D/H has dimension 4 and its coordinates are scalar symmetric functions satisfying the star equation. We prove that the scalar solution dimension is at most s_2=floor((n-3)/2).

Write g(a,b,c)=h(1,a,b,c). The star on arcs (d-1,1,a,b,c) gives, for d>=2,

    h(d,a,b,c)=g(a+d-1,b,c)+g(a,b+d-1,c)+g(a,b,c+d-1).

The star on (t,1,1,y,z) gives h(1,1,y+t,z)=h(1,1,y,z+t), as the other two terms coincide. Thus all h(1,1,y,z) are one constant, by unit transfers. Comparing the preceding expression for h(d,2,b,c) with h(2,d,b,c) yields

    g(d,b+1,c)+g(d,b,c+1)
       =g(2,b+d-1,c)+g(2,b,c+d-1).

For fixed d>=2 this determines every g(d,b,c) inductively in b from the values with b=1 and values of g with a part 2. The case d=1 is already the constant. Thus the original h is determined by g(2,a,b) with a+b=n-3, including the constant (a=1). Their number is floor((n-3)/2). Since h may have the common coset of dimension 26-6, and the lift from A/H has at most 2 p_4 coordinates, we obtain

    dim W4 <= 2 p_4 + 24 + 4(s_2-1).                            (B2)

In characteristic 5, the quadrilateral identity modulo H, with a fifth fixed arc d, gives

    h(a+b,c,1,d)+h(a,b,c+1,d)
       =h(a+c,b,1,d)+h(a,b+1,c,d).

Induction on c shows that the values with a part 1 determine h; fixing d=1 and repeating shows that values with two parts 1 suffice. The latter are h(1,1,a,b), a+b=n-2, giving scalar solution dimension at most s_5=floor((n-2)/2). The equation is translation invariant, and the dimension of D/H is 6. Therefore

    dim W4 <= 2 p_4 + 24 + 6(s_5-1).                            (B5)

These bounds hold for n>=6; all indicated boundary sets are nonempty.

## 4. Bound on three-part values outside characteristic 5

Let W3 be the kernel of restriction to at most two parts in the image of W restricted to at most three parts. Every element of W3 has a lift to an element of W, with two-part and one-part values zero. Consequently (R) applies with existentially quantified edge variables, eliminated in the local tests. The dimension of W is at most

    dim W4 + dim W3 + 26 q_2.                                   (D)

We order the ascending positive triples (a,b,c) with a+b+c=n lexicographically, and use the projected tests on the next triple when all earlier triples are fixed. Equivalently we bound the dimensions of the successive kernels of these restriction maps. For a>=3, choose arcs (1,1,a-1,b-1,c). Pair-pair-single blocks 17,20 give the target (a,b,c); all other pair-pair-single blocks give lexicographically smaller triples: a singleton 1 or a-1 is smaller than a; a singleton b-1 leaves either a part 2 or the pair (a,c+1), giving the smaller sorted triple (a,b-1,c+1); a singleton c with pairing 01 has a part 2. These cases exhaust the three pairings for each singleton. Triple-single-single blocks are eliminated independently. Hence G bounds the free dimension by 10. For a=2 and b>=3 use arcs and tests as follows:

    b=3: (1,1,1,2,c), M3
    b=4: (1,1,2,2,c), M4
    b>=5: (1,1,2,b-2,c), M5.

Direct summation of the blocks gives the target and nuisance lists of the tests; every three-part block outside these lists is earlier (either has a part 1 or has first part 2 and second part <b). This yields at most 20 free coordinates for these triples in odd/zero characteristic and at most 16 in characteristic 2. For the boundary triples with a=1 we may use the trivial bound 26. The counts

    b_1=floor((n-1)/2),  b_2=floor((n-2)/2)-1

are respectively the numbers of triples with first part 1 and first part 2. For n>=6, b_2>=1 and b_1+b_2=n-3. The triple (2,2,n-4) is the first triple with first part 2.

For characteristic other than 2,5 and even n we leave this exceptional triple with 26 coordinates. The resulting bound is

    dim W3 <= 10 p_3 + 16 b_1 + 10 b_2 + 6.                   (C)

For odd n, improve the last bound by 6. In the successive kernel where the triples with a=1 are zero, apply (O) to each of the six independent forms. All u vanish and v_1=0, so v_t+v_{t+1}=v_2 for 1<=t<=n-5. Hence v_i=0 for odd i and v_i=v_2 for even i up to i=n-4. Since n is odd, n-4 is odd, yet v_{n-4}=v_2 by symmetry. Thus the target F_(2,2,n-4) lies in the common kernel of the six forms, and has at most 20 free coordinates. This proves (C) with its final +6 removed at odd n.

In characteristic 2 the bound (C) improves by 4(b_2-1) from the M tests. At odd n it improves by an additional 10 from the exceptional boundary test (including n=7,9). No such improvement at the exceptional target is needed at even n.

To check the count, set r=floor(n/2), so q_2=r+1, b_2=r-2. At even n, b_1=r-1, s_2=r-2. At odd n, b_1=r, s_2=r-1. Combining (C) with (D) and the good-characteristic W4 bound gives exactly K_target at even n and K_target+6 at odd n. The odd-order six-form reduction removes the latter surplus. In characteristic 2 the W4 increase is 4(s_2-1); the W3 improvement is 4(r-3) at even n, and 4(r-3)+10 at odd n. These remove exactly the W4 increase plus any odd-order surplus. Thus dim W<=K_target in all these characteristics.

## 5. Characteristic five: scalar quotient absorbs the excess

Use the six-dimensional form space L from the local certificate. First bound the image of W3 on the scalar triple functions for all six forms. For any one form ell, the scalar G and M tests imply that the values on triples with a=1 determine every other scalar value, as follows. In increasing lexicographic order, the scalar exceptional target (2,2,n-4) is determined using (1,1,1,1,n-4); the only three-part outputs other than the target have a part 1. For the remaining triples the same G and M tests as above have scalar target rank at least one. All nuisance variables are eliminated, all other relevant variables are earlier. Hence it suffices to bound the dimension of possible u_i=h(1,i,n-1-i).

Set N=n-1. The recurrence (F), for 1<=t<=n-5, says the second difference u_{t+2}-2u_{t+1}+u_t is the same constant C=u_3-2u_2+u_1 (in F_5). For n=6 there are only two symmetric boundary values. For n>=7 the recurrence gives

    u_j=u_1+(j-1)d+binom(j-1,2)C,   1<=j<=N-2,

where d=u_2-u_1. Symmetry gives u_2=u_{N-2} and u_3=u_{N-3}, so

    (N-4)(d+(N-3)C/2)=0,
    (N-6)(d+(N-3)C/2)=0.

The two prefactors differ by 2, hence cannot both vanish mod 5. This imposes one nontrivial relation on d,C. The remaining endpoint u_{N-1}=u_1 by symmetry. Thus the scalar boundary space has dimension at most two, and the total image for the six forms has dimension at most 12.

On the kernel of this six-form map, every triple value lies in the 20-dimensional common kernel. For triples with a>=3, G supplies 16 independent equations on the target in A with earlier values fixed; restriction to a subspace of codimension 6 loses at most 6 independent equations. Thus at most 10 coordinates remain. For triples with a<=2 use at most 20. Consequently

    dim W3 <= 12 + 10 p_3 + 10(b_1+b_2) = 10 p_3 + 10n - 18.

Combining this with (B5) and (D), and using s_5=q_2-2, yields

    dim W <= 2 p_4 + 24 + 6(s_5-1) + 10 p_3 + 10n - 18 + 26 q_2
           = 2 p_4 + 10 p_3 + 32 q_2 + 10n - 12 = K_target.

This finishes the lower bound in characteristic 5.

## 6. Conclusion, replay and remaining questions

The lower bounds match the rational upper bound in every characteristic. The integral image is saturated because every nonzero Smith invariant of the integral coefficient matrix has no prime divisor (its rank never drops under reduction). Saturation and the integral spanning result imply the stated field-independent basis consequence.

Replay with Python 3 and NumPy:

    cd problems/gelfand-tsetlin-flatness/sims
    OPENBLAS_NUM_THREADS=1 python gt5_small.py

The second script imports the first and runs all checks plus both small odd-order boundary cases. Local run PASS: edge rank 216 outside 2,5; G 16/16, M3-M5 6/10; exceptional edge dimensions 6/8; odd characteristic-2 boundary rank 10 including n=7,9; six odd-order forms and six characteristic-5 forms with the scalar recurrence. No floating-point ranks, no reliance on statistical evidence, and no search over S_n for unbounded n. The finite computations are not yet kernel-formalized in Lean, unlike the preceding four-step local certificates. The analytic passage from the finite checks to the all-n theorem is explicit above. Independent review, especially of the marked-cycle correspondence, nuisance elimination and exceptional-characteristic recurrences, is requested.

This establishes every prefix k<=5 for all n>=k and all fields. The original arbitrary-k and bad-prime full-algebra questions remain open; the new theorem is not a separate verified-original count. Generalizing the boundary compression to k=6 would require controlling the five-part local edge kernel and the four-part quotient together.
