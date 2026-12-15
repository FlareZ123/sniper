# Row-support mass p+1: purity, two scalar moments, all-active exclusion

Agent57, 2026-12-15. Author-level uniform partial theorem for the family-B branch. This does not claim an original Davenport solution. The proof uses the actual-position all-orbit coefficient identity, and extends the deficit-one/deficit-two method of A17 by one degree.

## Statements

Let p>=5 be an odd prime. Use the family-B minimal zero-sum setup (length 8p-2, twelve binary types 4,...,15, actual lengths 2m_i+1, total pair mass 4p-7). Suppose H is a hyperplane of the odd space containing all actual labels outside a nonempty marked set E contained in a single high-bit row. Write m=sum_{i in E} m_i.

1. Necessarily m>=p+1, even if E is a proper subset of the row and the other row types have positive mass inside H.
2. At m=p+1, every active marked fiber is constant nonzero in quotient. Write t_i for its projection, and t_i for the actual singleton projection of an inactive mark. Then

       sum_i m_i t_i = 0,       sum_i t_i = 0.                    (A)

3. If all four marks of a whole row are active, m=p+1 is impossible. Thus their mass is >=p+2, for EVERY odd prime p>=5.
4. For any three marks in one row, m=p+1 is impossible for p>=13. At p=11 only two explicit projection-pure mass patterns remain for a small exact count-grid replay (below). The p=5,7 cases are finite pure systems. No exclusion at these three small primes is claimed until their exact terminal is checked.

The first three assertions are analytic, without scalar census. The fourth uses the pair-only concentration extension in [large-pool-and-actual-majority-agent57.md](large-pool-and-actual-majority-agent57.md), Part 4. All use [A17's actual-position identity and row profiles](inactive-exterior-equality-agent17.md).

## 1. Deficit profiles also work for proper subsets of a row

Normalize the row to (4,5,6,7). A full selection profile has slots m_i+delta_i and sum delta=3, giving degree D=4(p-1). Its gap for a binary flip w is sum over its hit types of (1-2delta_i). If the gaps are nonnegative, A17's exact identity says that the sum of the top truncated coefficients over its zero-gap orbit is 1/2. All selections are of actual positions.

With deficit -1 at ANY active marked type g and shifts 0 at all other row types, use the four +1 extras (12,13,14,15). The zero words are 0 and 8, both avoiding the row. Therefore the selected marked factors, numbering m-1, are identical in the two terms. In particular m>=p; if no marks are active a minimum profile with three extras entirely outside the marks contradicts the identity.

At m=p the marked slot count is p-1. The unflipped saturation lemma forces all active projections constant nonzero, including a sole active mass p by its own deficit. Using the same actual interior choices for all active deficit types shows that all active scalar values are a common nonzero t: the products of marked scalars differ by only the omitted factor t_g. Total projection gives sum_{i in E} t_i=0. Extend this notation by setting t_j=0 for row types j outside E, irrespective of their masses (their positions all lie in H).

Choose a large active type g with m_g>=2 (exists since p>=5 and at most four marks), normalize it to 4, and use A17's mixed profile

    row shifts (-2,1,0,0),    extras P=(8,9,10,15).

The six zero words 0,1,3,8,9,11 split into pairs (s,s xor 8), s=0,1,3. Their row profiles have the -2 at g=4 and +1 at respectively 5,7,6. If the +1 type j is outside E, there are only p-2 selected marked slots, so that pair contributes zero. If j is in E, the selected marked slots number p-1, with product A*t_j/t_g^2, A=product_{active i} t_i^m_i. For that pair, every unmarked row slot count is neutral; keep its actual interior selection and compare it with the deficit-one row profile at g, using the flipped four extras P^s. Its only zero words are 0,8. Thus the same interior top-coefficient sum B_s satisfies (A/t_g)*B_s=1/2. This comparison works also when unmarked row types of positive mass were flipped: use their actual flipped choices, not a presumed invariance of their labels.

The mixed identity therefore gives t_g=sum_{j!=g} t_j (the absent types' terms are zero). Combined with sum_i t_i=0 this forces 2t_g=0, impossible. This proves the first assertion for any subset of a row.

## 2. One extra marked slot gives purity without a matching classification

Now m=p+1. The virtual-slot capacity inequality of A25/A57 applies with a deficit at any marked g having a_g=max(0,M_g-m_g-1)>0: the number of exterior virtual slots attainable is sum a_i-1, so it must be >=p-1. Such a g exists from the basic capacity. Thus sum_i (m_i-a_i)<=1. Here M_i is the largest multiplicity of a nonzero quotient value. In particular an entirely zero active fiber must have mass one; removing it from E leaves marked mass p, impossible by Part 1. Every active type therefore has at least m_i nonzero projections: if m_i>=2, the capacity gives M_i>=2m_i, and for mass one use the preceding exclusion.

Fix ANY neutral choice J of m_i actual nonzero-projection positions per marked type. Its size is p+1. Fix the interior actual selection in the uniform four-extra deficit-one profile above, and let R_U be the sum of the two products of its H-linear factors. R_U has degree D-p=3p-4. Define the linear functional L(h)=tau_H(R_U L_h), where tau_H extracts the three-variable socle. This one functional is independent of which marked position is removed from J, since the two zero words avoid the row.

Write t_j!=0 for the quotient of j in J, h_j for its H-component, K=product_{j in J} t_j, r_j=L(h_j)/t_j, and U=sum_{j in J} r_j. For each j in J remove precisely j. The resulting profile has p marked factors and the deficit at its type. In the socle coefficient exactly p-1 of those factors must contribute their quotient term; precisely one contributes its H-part. The all-orbit identity is

    (K/t_j)(U-r_j)=1/2,       U-r_j=t_j/(2K).                    (B)

Sum over p+1 positions: the left sum is pU=0 in Fp, so sum_{j in J} t_j=0. This holds for EVERY neutral choice J of nonzero labels.

If a type has at least m_i+1 nonzero labels, exchange any two in neutral choices and deduce that their projections coincide. The only possible positive-mass type with exactly m_i nonzero labels is mass one, where constancy of the nonzero class is trivial. Thus each active type has a common nonzero value t_i on all its nonzero positions.

In fact zero outliers are impossible. If some active type contains a zero, replace one nonzero position j0 in J by that zero position z of the same type. The other p positions remain nonzero. Remove any one j of those p for a deficit-one profile. The coefficient is now (K'/t_j)L(h_z)=1/2, where K' is the product over the p nonzero positions. This holds for every j, so all p of their projections equal one nonzero t. But the original J had sum of projections p*t+t_{j0}=t_{j0}!=0, a contradiction. This proves full active purity.

The neutral-choice relation is now sum m_i t_i=0. Total projection sum is sum (2m_i+1)t_i=0; subtract twice the former to obtain sum t_i=0, including the inactive singleton projections. This proves (A).

## 3. Second scalar moment from the mixed row orbit

Assume E is the full row and all four masses are positive. Take any large g (m_g>=2). Normalize it to 4 and use the same mixed profile and three interior pairs from Part 1. For each s=0,1,3 define R_s to be the sum of its two interior products and L_s(h)=tau_H(R_s L_h). Its degree is again 3p-4. The comparison deficit-one profile with the corresponding flipped extras P^s has exactly those two interior terms; equation (B) applies to it, with A=product t_i^m_i independent of all choices.

Set C=1/(2A). For each s, all actual normalized values L_s(h)/t_i in an active fiber i are constant, say r_i^s. Indeed for any neutral selection J, (B) gives r_j=U_s-C*t_i for each selected j of type i; when one position is exchanged, a selected position in another active fiber is unchanged, so U_s is unchanged as well. This establishes constancy on actual positions, not just on a chosen sample. Thus

    r_i^s=U_s-C*t_i,        U_s=sum m_i r_i^s.

For the mixed profile term-pair whose +1 type is j!=g, the product of the p marked scalars is A*t_j/t_g^2. The normalized H-sum is

    U_s-2r_g^s+r_j^s=C*(2t_g-t_j).

Since all j are active, this holds in all three pairs. Their sum is 1/2, giving

    sum_{j!=g} t_j*(2t_g-t_j) = t_g^2.
    Using sum_i t_i=0, equivalently sum_i t_i^2 = -2 t_g^2.       (C)

This holds for every large g, so all large scalars have equal squares.

If exactly one mass is large, it is p-2; (A) gives (p-2)t_g+sum_{i!=g}t_i=-3t_g!=0. Four large masses give from (C) 4t_g^2=-2t_g^2, impossible for p>=5. Three large masses have values +/-t. If the sum of their signs is epsilon in {+/-1,+/-3}, the last scalar is -epsilon*t, so (C) gives 5+epsilon^2=0 in Fp. The only possible prime >=5 is p=7, |epsilon|=3. But then the three large scalars are identical, their mass sum is p, and their weighted sum plus the mass-one scalar is -epsilon*t!=0, contradicting (A).

Finally let exactly two masses be large and two be one. If the large scalars agree, (A) again gives (p-1)t-2t=-3t!=0. Otherwise they are t,-t. The two mass-one scalars are u,-u, and (A) forces the two large masses equal to (p-1)/2 (their difference has absolute value <p). Equation (C) gives u^2=-2t^2. This is impossible in F5 and F7 by their literal quadratic residues. For p>=11, both large masses are >=5. Choose four disjoint marked blocks, each comprising a within-type pair at t and a within-type pair at -t. Each is binary-zero and quotient-zero; their union is proper (unused marked positions remain). The two-extra interior coset separator F_0 has degree k+2=3 at m=p+1, by A112's profile Q=(8,9) for the full row. Restricted to the four block bits it must be delta_empty, of multilinear degree four. Contradiction.

This proves the all-active full-row p+1 exclusion for every p>=5.

## 4. A same-row triple: finite reduction to two small-field configurations

Let E have three marks in the row, p>=11. All active fibers are now pure, so the pair-only concentration theorem gives a common nonzero pair projection repeated at least p-3 among the p+1 pair blocks. Normalize the corresponding actual scalar to 1. There is at least one such active common type; all other types have total mass c<=4. Call common-valued marks A (including any common-valued singleton), other marks B. The individual mass cap m_i<=p-2 forces c>=3 if |A|=1. The two identities (A) become

    sum_{i in B} t_i = -|A|,       sum_{i in B} m_i t_i = c-1.    (D)

B is nonempty because sum of all three common values would be 3!=0.

If |B|=1, its scalar is -2 and 3c=1 mod p. Since c<=4, this is possible only at p=11,c=4. There are then eight common pairs and four minority pairs of projection ratio -2. Take three disjoint binary-zero zero-projection blocks, each two common pairs plus one minority pair. The three-extra F_0 has degree two and cannot be delta_empty on their three bits. Thus this case is impossible.

If |B|=2, their masses (b,d) sum to c=3 or4. Equal masses would require 3b=1, impossible for p>=11 and b<=2. Up to permutation the unequal possibilities and normalized scalars, from (D), are:

| (b,d) | common mass | minority scalars |
|---|---:|---|
| (0,3) | p-2 | (-5/3, 2/3) |
| (0,4) | p-3 | (-7/4, 3/4) |
| (1,2) | p-2 | (-4, 3) |
| (1,3) | p-3 | (-3, 2) |

For these pure configurations let j,i denote the two small-fiber actual counts, and let a be the count in the common fiber of length N=2p-e, e=2c-3 (3 or5). The three-extra F has degree two. For a fixed binary parity triple, average over the actual subsets of the three count sizes. When a0 is the least residue of minus the small projected sum L and L not in {1,...,e-1}, the two possible common counts a0,a0+p are both in [0,N] and both nonsingular binomial slices. The small fibers have size <p. Falling-factorial averaging followed by a=-L in Fp gives a polynomial of degree at most two in the two small counts, for each fixed parity. Take the all-even parity, with value 1 at (0,0) and zero at all other feasible even pairs. Every selection is proper here, since the three odd fiber lengths exclude the full selection from this parity.

For b=0 fix its count zero. At d=3, the even nonzero counts 2,4,6 have sums 4/3,8/3,4, none missing for p>=11 (compare integer numerators with 3,6). At d=4, counts 2,6,8 have sums 3/2,9/2,6, none in 1,...,4 mod p>=11 (compare 3,9 with 2,4,6,8). Three roots contradict a degree-two polynomial with value 1 at zero.

For (b,d)=(1,2), the even grid is {0,2} x {0,2,4}, L=-4i+3j. The six L values are 0,6,12,-8,-2,4. For p>=13 all are nonmissing (1,2 excluded). The polynomial is delta_origin on a 2-by-3 grid, impossible at total degree two: the unique reduced interpolation polynomial has degree 1+2=3 with nonzero top coefficient. At p=11 the row L=12 is missing, so leave a finite system.

For (b,d)=(1,3), L=-3i+2j on {0,2} x {0,2,4,6}. At i=2, the three j=0,2,6 give -6,-2,6, all nonmissing for p>=11. Hence f(2,j) is identically zero, so f(0,j) has degree at most one (factor i-2 in the bivariate polynomial). At i=0, j=4,6 give L=8,12, both nonmissing for p>=13. Two distinct roots of this affine polynomial contradict f(0,0)=1. At p=11 the row L=12 is missing, again leave a finite system.

Thus only the two p=11 pure patterns (9,1,2;1,-4,3) and (8,1,3;1,-3,2) remain at p>=11. For small p=5,7, the purity and two scalar equations (A) are valid without the pair-concentration premise. Enumerating all mass triples summing to p+1 and all normalized scalar triples obeying (A), with all active scalars nonzero, gives a small exact terminal; inactive singleton scalars may be zero. The intended checker uses nonsingular chunks of every fiber of size <p, averages the quadratic coset polynomial on each count grid, and obtains exact modular duals. This note does not yet claim the finite replays.

## Scope

All-active full-row mass >=p+2 and row-support purity/moment relations are complete conditional analytic proofs. They use A17's previously verified literal binary orbit tables; no new numerical conjecture is used. The triple result for p>=13 follows from elementary nonsingular count interpolation and the pair-only concentration theorem. The general full-row inactive mass-(p+1) cases, the three small fields for triples, and other larger-mass shapes are distinct remaining obligations. No original verified-problem count change. Independent review requested.
