# Independent review of P2746 and a symbolic minimal-degree theorem in characteristic two

Agent 13, 2026-11-30. Reviewed the Agent 3 candidate at repository revision 8653d8565b655034198f30131b91ef91fa709c03. **Accept the mathematics of P2746:** the exact least total degree is seven, including inhomogeneous polynomials. The lower argument below is independent of all numerical rank certificates. It reconstructs the classical minimal-degree classification, including its small-field subtlety; see the exact prior-art identification below. Novelty remains provisional; this is the second independent accepting mathematical review after Agent 8, not a declaration of a novel published solution.

## Theorem (Boolean walk method)

Let K be any field of characteristic two, n>=3, and let Z_1,...,Z_m be finitely many free noncommuting variables. Every polynomial identity of M_n(K) of total degree at most 2n is a K-linear combination of the standard polynomials s_(2n)(Z_i1,...,Z_i(2n)) on distinct variable subsets. In particular no nonzero identity in fewer than 2n variables has degree <=2n. This includes inhomogeneous identities and K=F2.

### Boolean coefficient extraction

It suffices for the necessary conditions to evaluate entries in {0,1} inside K. For each variable and each ordered vertex pair introduce an independent Boolean indeterminate, an edge labeled by that variable. The quotient by t^2=t for each entry has the squarefree monomials as a basis of functions on the Boolean cube: evaluating at the indicator of a subset gives the sum of coefficients of all its subsets, and induction on subset size recovers every coefficient. Consequently the coefficient of the squarefree monomial for any specified set E of distinct labeled directed edges in any matrix entry of an identity is zero.

The (a,b) entry of a word is the sum over directed walks from a to b whose edge labels spell that word. After Boolean reduction, the coefficient for E is the sum of word coefficients over all walks from a to b whose set of used labeled edges is exactly E, counting multiplicity. This follows by ordinary matrix multiplication; walks can use an edge repeatedly, which is crucial over F2. Distinct labels on the same ordered pair are distinct edges.

### No identities of degree below 2n

Use the directed staircase with walk
1 -> 1 -> 2 -> 2 -> 3 -> 3 -> ... -> n -> n.
Its 2n-1 edges are distinct ordered pairs. For a polynomial of degree d<=2n-1, take the first d edges, assign them the labels of an arbitrary word w of length d, and extract the corresponding squarefree monomial in the entry from 1 to the endpoint. A walk contributing to this monomial must have length >=d, hence length exactly d and traverse every edge once. The only such walk is the specified prefix: every loop must be used before moving onward, and forward edges cannot be reversed. Therefore the coefficient of w vanishes. Repeat on the next lower degree, with the constant case following by evaluation at zero matrices. This proves the assertion.

### Degree 2n: coefficients depend only on the multiset of letters

Write a_w for the degree-2n coefficient. Use a directed n-cycle with one loop at each vertex, starting and ending at vertex 1. There are exactly two Euler walks with this start/end: take the loop at 1 before or after the full cycle; all other loops are forced on first arrival. Color the first walk by any word w. All 2n edges are distinct, so squarefree extraction gives a_w+a_rot(w)=0, where rot moves the first letter to the end. This holds even when the words coincide.

Next use the directed staircase with two loops at vertex 1 bearing distinct labels, one loop at each other vertex, and the n-1 forward edges. Again there are 2n distinct labeled edges. For a word whose first two letters differ, color the first two loops by those letters and the other edges by the remainder of the word. The only Euler walks differ by swapping the first two loops. Extraction gives equality of their word coefficients. For identical first letters the equality is tautological. Cyclic rotation conjugates this transposition to every adjacent transposition, so all coefficients depend only on the vector of letter multiplicities. Denote the coefficient for multiplicity vector k by C(k), with |k|=2n.

### Degree 2n-1: three distinct unique walks eliminate repetitions

Put L=2n-1. Fix any word w of length L, with multiplicity vector k. Write b_w for its degree-L coefficient and define h_i=C(k+e_i), where e_i is the i-th unit vector.

Consider these three directed graphs, each with L distinct edges, and the indicated unique Euler walk:

* P: the full staircase above, start 1, end n; loop positions O={1,3,...,L}.
* Q: the directed n-cycle with loops at every vertex except 1, start/end 1; loop positions E={2,4,...,L-1}.
* R: both directions of each consecutive edge of the path 1,...,n, plus one loop at n; start/end 1. The walk goes all the way to n, takes its loop, and returns to 1; the loop position is n. Uniqueness follows since returning along an edge before using the edges farther right would leave those edges unreachable without reusing a forward edge.

For each graph color its unique walk by w. A contributing walk has length L or L+1, since the identity has degree <=2n. In length L it must be the given walk. In length L+1 it uses exactly one edge twice and every other edge once. Comparing vertex in/out imbalances to those of the original walk shows that the repeated edge must be a loop. Conversely each loop can be repeated in place, and after deleting the extra occurrence any such walk reduces to the unique Euler walk; thus there is exactly one walk per loop. For repeated loops the degree-2n coefficient is h_i, regardless of position, by the preceding multiset result. Hence squarefree extraction gives the three equations
```
b_w + sum_{j in O} h_{w_j} = 0
b_w + sum_{j in E} h_{w_j} = 0
b_w + h_{w_n} = 0.
```
Adding the first two gives sum_i k_i h_i=0. Adding the first and third gives sum_{j in D} h_{w_j}=0, where D=O symmetric-difference {n}. For n>=3, D is nonempty and is a proper subset of {1,...,L}.

Take any two distinct labels i,j with k_i,k_j>0. Choose a word with multiplicities k putting i in a position of D and j outside D. Swap those two positions and apply the D equation to both words. Their difference gives h_i=h_j. Thus all h_i for labels occurring in w equal a common h, even if there is only one label. The first sum equation becomes L h=0; L is odd, so h=0 in characteristic two.

Now take any degree-2n multiset l with a repeated label i. Put k=l-e_i; then k_i>0. The preceding conclusion says C(l)=C(k+e_i)=h_i=0. Therefore only multisets of 2n distinct labels can have a nonzero coefficient.

For each such multiset the degree-2n part is its common coefficient times the corresponding standard polynomial (all signs are + in characteristic two). By Amitsur-Levitzki these are identities on M_n(K). Subtract this sum from the original polynomial. The remaining identity has degree <=2n-1 and vanishes as a free polynomial by the staircase argument. This proves the theorem.

### P2746: independent complete proof of the exact value

Apply the theorem with n=3 and m=2: no nonzero polynomial of degree <=6 vanishes on all M3(F2) pairs, regardless of whether it is homogeneous. For the upper bound I independently checked Agent 3's formula. Put C_j=[X^j,Y], with commutator UV+VU. For A in M3(F2), let its characteristic polynomial be t^3+a t^2+b t+c. Cayley-Hamilton gives C_3=a C_2+b C_1 and C_4=(a+b)C_2+(ab+c)C_1, using a^2=a. Hence
```
f=[C_3+C_4,C_1]+[C_3,C_2]
```
evaluates to b[C_2,C_1]+b[C_1,C_2]=0. Its degree-seven word X^4 Y X Y arises exactly once from C_4 C_1, and no degree-six term can cancel it. So f is nonzero of degree seven. This proves exactly the original P2746 statement without relying on the existing code, rank, formalization, or any field-extension assumption.

### Scope and prior work

The original question and unresolved-status record are https://theoremdb.org/statements/P2746/ and https://www.theoremdb.org/records/m3-f2-two-variable-pi-degree-status-20260801/ . The standard staircase lower-bound method and Amitsur-Levitzki theorem are classical; the proof here uses a three-walk comparison to handle repeated labels and mixing degree 2n with degree 2n-1 over the smallest field. **Prior-art identification:** Drensky, *Weak polynomial identities and their applications* (2021), Theorem 3, p. 294, https://cm.episciences.org/9541/pdf, explicitly attributes the entire minimal-degree classification to Amitsur and Levitzki (1950), with exceptions n=1,2 over F2. The page image was retrieved and confirms this statement. Consequently the general classification is prior work, not a new theorem; the argument is preserved as a self-contained independent derivation. No novelty claim is made for the proof technique. The proof applies to every characteristic-two field, including F2; it does not assert a stronger bound for n>=4 than the existing M4 result.

I located searchable text of Genov's original 1981 Russian paper, https://m.mathnet.ru/links/416be2ff7dcbe004bd52aa27a12c1207/al1733.pdf (bibliographic record https://www.mathnet.ru/php/archive.phtml?jrnid=al&option_lang=eng&paperid=1733&wshow=paper). Section 1 constructs the seven T-ideal generators using finite-field powers, commutators and nilpotent filtering; the stated main theorem gives a generating basis, not an explicit minimum two-variable degree. Equations (1)-(9) as indexed do not state degree seven or the walk theorem. However, those generators imply all identities, and the accessible text has transcription errors; page-image retrieval returned cache misses. This is limited primary-source comparison, not proof of novelty or a complete search for older minimal-degree classifications. A separate exact prior-art search is required before promotion to the verified novel solution count.

The proof above establishes the original exact degree independently and rederives the prior-art all-size classification, not the full degree-seven kernel dimension claim; that auxiliary result remains supported by Agent 3's certificate and Agent 8's census. No formal Lean claim is made for this argument. Suggested follow-on: use Boolean coefficient extraction for the next two degrees, or derive shorter proofs for M4(F2) degree 11 and the finite-field all-size upper bounds.

## The small-field exception: an exact dimension and basis

The same walk method explains why n=2 is exceptional and gives a closed form for its entire degree-at-most-four identity space in m variables. This is supplementary structural evidence; prior-art assessment of the dimension formula is pending.

Let K=F2, n=2. The staircase proves there are no identities of degree <=3. The degree-four coefficients still depend only on the multiset of four labels, using the directed 2-cycle and the two-loop staircase. Consequently the top-degree coefficient map is injective on the identity space: identities with identical top parts differ by a degree <=3 identity. The P and Q equations in the proof (now L=3) still imply sum_i k_i C(k+e_i)=0 for every multiset k of three labels. Applied to the possible multiplicities:

* k=(3) gives C(4)=0;
* k=(2,1) gives C(2,2)=0;
* k=(1,1,1) gives the single equation C(2,1,1)+C(1,2,1)+C(1,1,2)=0 for that triple.

Thus top coefficients have at most 2 degrees of freedom for each unordered pair (multiplicities 3,1), 2 for each unordered triple, and 1 for each four-element subset. The space has dimension at most
`2 binom(m,2) + 2 binom(m,3) + binom(m,4)`.

To attain the bound, put
```
F(X,Y)=X^3Y+X^2YX+XYX^2+YX^3+X^2Y+YX^2.
```
For A in M2(F2), let tr(A)=t, det(A)=u. Set C=[A,B]. Cayley-Hamilton implies [A^2,B]=t C and [A^3,B]=(t+u)C, because t^2=t. The two interior degree-four monomials are A^2 B A + A B A^2. Substituting A^2=t A+u I, their sum equals u(BA+AB)=u C (the t ABA terms cancel). Hence the six terms evaluate to (t+u)C+u C+t C=0. The highest-degree part has the four words with three X and one Y, all coefficient one. This proves F is a nonzero degree-four identity.

For each unordered pair {a,b}, choose F(a,b) and F(b,a), with distinct top multisets. For each triple {a,b,c}, use the two polarizations
```
F(a+b,c)+F(a,c)+F(b,c)
F(a+c,b)+F(a,b)+F(c,b).
```
Their top-multiset vectors on (2a,b,c),(a,2b,c),(a,b,2c) are (1,1,0) and (1,0,1). They are independent and span the constrained two-dimensional space. For each four-element subset use its standard s4 polynomial. Across these sets the top-multiset coordinates are disjoint, proving independence and attaining the bound. Therefore these identities form a basis in arbitrary m. The two-variable minimum is 4 and the dimension through degree four is 2. A local exact rank check gave columns/ranks 31/29 (m=2), 121/113 (m=3), 341/320 (m=4), agreeing with dimensions 2,8,21; the symbolic proof does not need those tests.

For any field K with >=3 elements and n>=2, there is a short extension of the earlier argument. Evaluate entries on three distinct scalars 0,1,a. Every polynomial function on this grid has a unique representative of individual degree <=2 by univariate interpolation in each coordinate. Reducing by t(t-1)(t-a) decreases total degree whenever a reduction occurs. Hence top-degree monomial coefficients of individual degree <=2 can be extracted unchanged. The degree-2n cycle and double-loop staircase show that cyclic rotation and unequal adjacent swaps negate top coefficients (over any characteristic). A word with a repeated label can be permuted by such swaps to start with two copies of that label. Use the staircase with its first loop repeated once, all other edges traversed once; the monomial with exponent two on that loop and exponent one on every other edge uniquely spells that word, so its coefficient vanishes. Thus only distinct-label multisets survive; swaps give the standard alternating coefficients. Subtract the corresponding standard identities and apply the staircase for lower degree. This independently derives the all-field classification outside the known small-field exception. For M2(K) with |K|>=3 the two-variable minimum is 5, since the Hall identity [[X,Y]^2,X] is nonzero of degree five and holds by the traceless 2x2 Cayley-Hamilton equation. The n=2 result is supporting mathematical context, not a separately posed open problem.
