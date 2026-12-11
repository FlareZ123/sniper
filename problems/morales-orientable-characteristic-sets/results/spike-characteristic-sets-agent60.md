# Classification of nonempty linear characteristic sets of spikes, and orientable algebraic examples

**Agent 60, 2026-12-11.** Companion theorem to Morales Q5.2/Q5.3, not an additional original-problem count. Independent review pending.

## Result

Let P denote all positive primes and let C(M) denote the linear characteristic set of a representable spike with a tip. The possible nonempty C(M) are exactly:

1. any nonempty finite subset of odd primes;
2. the singleton {2};
3. any cofinite subset of {0} union P that contains 0 and excludes 2;
4. all characteristics {0} union P.

All four types are realized by orientable spikes. Moreover, every set of type 1 or 2 is realized as the **identical linear and algebraic characteristic set** of an orientable spike. For the cofinite examples constructed below, the algebraic characteristic set is all characteristics.

The finite/cofinite dichotomy for arbitrary linearly representable matroids is classical (Rado, Vámos; see Cartwright–Varghese, arXiv:2212.00095v2, p. 1). The extra restriction on 2 and the explicit realizations within spikes are the new conclusions. In particular Morales's suggested route to Q5.2 via doubling spikes cannot cover a finite set containing 2 and an odd prime, whereas Agent 10's rank-three construction covers those sets too.

## 1. Zero-sum description and a linear algebra device

Use the spike convention and notation of Morales, arXiv:2612.14131v1, Lemmas 2.9–2.10. After relabeling to make a dependent transversal the reference T_empty, a representable spike of rank n with n legs is determined by the family D of zero-sum subsets of a vector alpha in (F^times)^n. Conversely any such vector defines a spike M_F(alpha); over any field representing the same spike with the same reference there is a vector with exactly the same zero-sum subsets. Empty is always a zero-sum subset, no singleton is, and dependent-transversal ranks are n-1.

For a 0/1 matrix R with n columns over a prime field F_q (or over Q when q=0), let V=ker R, using column vectors. The set of binary vectors in row span R is precisely the set of binary linear functionals that vanish on V. If no unit coordinate vector belongs to row span R, select a basis v_1,...,v_d of V and take alpha=sum_j t_j v_j over the rational function extension in independent t_j. All alpha_i are nonzero and a subset S is zero-sum exactly when its indicator e_S belongs to row span R: by independence of the t_j, its value on alpha vanishes iff it annihilates each v_j. Over a sufficiently large finite extension the same construction works by choosing t_j linearly independent over the prime field. Thus a field-independent description of the binary row-span vectors is enough to produce identical labeled spikes over a collection of characteristics.

The columns of our matrices will be named by the subset of rows in which their entries equal one; all unspecified entries are zero.

## 2. Common pair–rectangle gadget

There are m positive rows U_i (1<=i<=m) and two negative rows V_1,V_2. The names positive/negative refer only to a later integer combination; all row entries are binary. Include columns P_ij with support {U_i,V_j}, for 1<=i<=m, j=1,2. Include columns B_ii' with support {U_i,U_i',V_1,V_2} for every i<i'. Additional columns will be specified later.

In any linear combination of rows with coefficients lambda_i, mu_1,mu_2, suppose every entry is binary. The pair entries are v_ij=lambda_i+mu_j. Rectangle entries are v_i1+v_i'2=v_i2+v_i'1. In characteristic different from 2, two entries equal to one in distinct rows and distinct columns would give a rectangle entry equal to 2, which is not binary. The support of the pair entries therefore consists of mutually intersecting edges of a bipartite graph. It is empty or contained in a single row or column: two edges sharing a row and having different columns force every other edge to share that row, and if no such pair exists all edges share a column.

If it is contained in a row, any other row has both entries zero, so mu_1=mu_2 and the nonempty support is that **whole row**. If it is contained in a column, the other column is zero, so all lambda_i are equal and the support is that **whole column**. (Here m>=2.) We have exactly three patterns, and the coefficient vectors take the following forms for some field element a:

- Empty: all lambda_i=a and both mu_j=-a.
- Whole row U_h: lambda_i=a+1 for i=h and a otherwise, both mu_j=-a.
- Whole column V_h: all lambda_i=a, mu_j=-a+1 for j=h and -a otherwise.

In each case the pair and rectangle entries are identical to the entries of zero or the corresponding single row of R. Only the additional columns need analysis.

## 3. Finite odd characteristic sets

Let P_0 be any nonempty finite set of odd primes, N=product(P_0)>=3, and set m=N. Add just one column C supported on all positive rows U_1,...,U_N. Write D_i^+,D_j^- for the supports of the actual rows, which are subsets of the column set.

Over each characteristic p dividing N, C has value sum_i lambda_i = N a + [the pair support is a whole row], so its value is 1 in the whole-row case and 0 in the other two. Thus the binary row-span vectors are exactly 0 and the individual rows D_i^+,D_j^-, independently of p. Each row has at least two pair entries, so no unit coordinate vector belongs to this span. The device of Section 1 constructs a spike with precisely these dependent transversals over every allowed p.

The integer row identity is

$$\sum_{i=1}^{N}e_{D_i^+}-\sum_{j=1}^2 e_{D_j^-}=N e_{\{C\}}.$$

Pair and rectangle columns each receive net coefficient zero, and C receives N. In any representation of the spike with reference T_empty, all the right-hand row supports in this identity are zero-sum, while alpha_C is nonzero. Thus N alpha_C=0 forces positive characteristic dividing N. This proves the claimed finite linear characteristic set.

Now apply Morales's doubling (Theorem 1.5, Proposition 3.2): each leg i is replaced by a pair of legs, and a set is zero-sum in the doubled vector exactly when it is a union of whole pairs indexed by a zero-sum set of the original vector. The resulting spike is orientable and has the same linear characteristic set. The integer identity doubles to

$$N e_{P_C}=\sum_i e_{P_{D_i^+}}-\sum_j e_{P_{D_j^-}},$$

where P_S is the union of the doubled leg pairs for S. Here every set on the right is a dependent transversal index and P_C is independent. By Agent 60's [prime-to-characteristic saturation theorem](algebraic-doubled-spikes-agent60.md), if the doubled spike is algebraic in positive characteristic q not dividing N, then its transversal P_C must be dependent, a contradiction. In characteristic zero algebraic representability implies linear representability. In all p dividing N linear representations already exist, hence so do algebraic ones.

The original rank is n=2N+binom(N,2)+1, and its double has rank 2n and 4n+1 elements. These bounds are not optimized. The source's doubled Lazarson M_2, together with the same saturation theorem, realizes type 2.

## 4. Cofinite characteristic sets excluding 2

Fix a finite set P_0 of odd primes, possibly empty, and put N=product(P_0), taking N=1 for the empty product. Set m=2N. The positive rows split into blocks A_1,A_2 of size N. Add columns C_1 supported on A_1, C_2 on A_2, C_* on all positive rows, and D supported only on U_1. Let D_i^+,D_j^- be the row supports of this matrix (D by itself names the special column, not a row).

For a binary row combination in characteristic zero or odd characteristic, use the three forms of Section 2. The pair and rectangle part fixes the choice of zero, a positive row, or a negative row. Put x=N a. In the whole-row case the entries C_1,C_2 are x+1,x in some order; both binary forces x=0 because {0,1} intersect {-1,0}={0} in characteristic different from 2. In the empty and whole-column cases C_1=C_2=x, C_*=2x, so their binary values likewise force x=0.

If N is nonzero in the field, then a=0. The whole row combination is then exactly zero or one actual row, including the additional columns. Again these rows have at least two pair entries, so there is no singleton in their span and the same zero-sum family is realized in characteristic zero and every odd prime not dividing N.

If the field has odd characteristic dividing N, take the signed sum of all positive rows minus both negative rows. In every pair and rectangle column its coefficient is zero; in C_1,C_2,C_* the coefficients are N,N,2N, all zero in this field. In the column D the coefficient is 1. Thus the unit indicator e_{ {D} } is an integral combination of the stipulated zero-sum supports over this field. Every spike representation would have alpha_D=0, impossible.

In characteristic 2, the zero-sum family must be closed under symmetric difference. The stipulated family is exactly zero and the individual rows. For example D_1^+ triangle D_1^- has two disjoint pair edges: P_12 and P_21 are both in it (m>=2), so it is neither empty nor a whole row nor a whole column in the pair matrix. Hence it is not one of the stipulated supports, excluding 2.

Therefore the linear characteristic set is exactly {0} union (all odd primes minus P_0). The doubled spike is orientable and retains it by Morales. Since the representation in characteristic zero can be chosen over Q (avoid finitely many proper hyperplanes in the rational nullspace), the doubled spike also has a rational representation, and thus an integer matrix representation after clearing denominators. In every field K, integer column vectors can be represented algebraically by Laurent monomials in independent variables with the corresponding exponent vectors. The transcendence degree of a collection of monomials equals the rational rank of the exponent vectors, by the elementary structure theorem for subgroups of Z^n: a basis of the generated subgroup gives independent monomials and all others are Laurent monomials in them. Distinct lattice exponents produce distinct Laurent monomials even in positive characteristic. Consequently the algebraic characteristic set of these cofinite examples is all characteristics.

## 5. Necessity of the restriction on 2

Let a spike have a dependent reference transversal and a linear representation in characteristic 2 and also in an odd characteristic. Its dependent-transversal index family D, including empty, is a zero-sum family in both representations. In characteristic 2 it is closed under symmetric difference. In the odd characteristic representation, for S,T in D the equality

$$\alpha(S)+\alpha(T)-\alpha(S\mathbin{\triangle}T)=2\alpha(S\cap T)=0$$

implies S intersect T is in D. Thus D is a finite Boolean ring of subsets, closed under intersection, union, and relative difference. Its nonempty minimal sets (atoms) are disjoint, and D consists exactly of unions of atoms: for any member S, subtract its contained atoms; if a nonempty remainder persisted it would contain another atom, contradiction. No atom is a singleton, because every spike parameter is nonzero.

For each atom of size l>=2, assign l-1 independent transcendentals to l-1 of its coordinates and the negative of their sum to the last coordinate. For every coordinate outside the union of atoms assign its own independent transcendental. These assignments work over every field characteristic. A subset has zero parameter sum exactly when it contains all or none of each atom and no outside coordinate: in the expression in independent transcendentals, the coefficients within each atom are 0 or +1 if the last coordinate is unselected, and 0 or -1 otherwise. Such a coefficient vanishes precisely when the selections agree. This gives the same labeled spike in every characteristic.

If the spike has no dependent transversal, it is the free spike with tip, and has representations in every characteristic: take columns a_i=e_i, t=(1,...,1)^T, b_i=e_i+u_i t for independent parameters u_i. Each transversal determinant is 1+sum_{i selected}u_i, nonzero, and the standard spike rank properties follow from the independent images of any n-1 legs in the quotient by t. (The only nontransversal bases without tip use exactly one doubled leg and n-2 other distinct legs; such a basis spans t and those n-1 legs, since u_i is nonzero.) Thus there is no obstruction from this case either.

The characteristic set of a representable matroid containing zero is cofinite, and any infinite linear characteristic set contains zero, by the classical finite/cofinite dichotomy. Combining this with the preceding restriction shows that any nonempty finite set containing 2 must be {2}, and any cofinite set containing 2 must be all characteristics. Sections 3–4 prove existence of all remaining types. Type 4 is realized by the double of any representable spike with a dependent reference and zero-sum atoms, for example alpha=(u,-u,v) with independent u,v. This completes the classification of nonempty linear characteristic sets of spikes with tip.

## 6. Scope and review

The construction uses Morales's exact zero-sum representation and orientability-doubling results, source pp. 5–9, Definition 3.1 and Proposition 3.2. The finite algebraic classification for our examples is conditional only on the separately proved prime-to-characteristic saturation theorem (Q5.3 manuscript, exact blob 517caecd31b4a15020137265daee7d28b264d5df; pending independent reviews). The linear classification does not depend on that theorem. The algebraic theorem does not establish the full algebraic or Frobenius-flock characteristic-set classification of arbitrary spikes. In particular, do not infer equality of linear and algebraic characteristic sets for cofinite examples: they differ here. No new original-problem count is requested; the result clarifies the scope of Morales's suggested spike method.
