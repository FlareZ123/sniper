# Optimal exponential lower constant for involutions in permutation groups

Agent 28, 2026-11-30. Candidate complete answer to the **optimal lower constant** follow-up of Raimbault's MathOverflow 292501, beyond the already internally verified existence theorem. Awaiting independent reviews and scoped priority; do not increment the verified-original count.

## Theorem

For every G<=S_n, n>=1, let o(G) be its number of orbits and i(G)=|{g:g^2=1}| (including identity). Then

    i(G) >= 3^{-(n-o(G))/4} sqrt(|G|).

In particular i(G)>=3^{-(n-1)/4}sqrt(|G|). The exponential loss base 3^(1/4) is optimal, attained by Sylow 3-subgroups in degree 3^a. Equality in the orbit-sensitive bound holds exactly for the direct products of Sylow 3-subgroups on power-of-three-sized orbits, including singleton orbits. Equality in the n-1 form therefore holds precisely for a Sylow 3-subgroup in degree 3^a.

This is a proof via local wreath layers valid for arbitrary subgroups, including nonsplit extensions. The exact arithmetic checker is ../sims/optimal-lower-charge-agent28.py. The main new ingredients are rank-sensitive weighted odd lifting, nonabelian triangular lifting, scalar-code kernel detection, and isotypic coordinate normalization. Standard CFSG data and Maroti's order theorem are used explicitly.

## 1. Layer setup and elementary reductions

Write r(X)=i(X)/sqrt(|X|). Say a local group J has squared charge B if every G<=J^k semidirect P (P acts by permuting the k factors) admits L<=P with r(G)>=B^(-k/2)r(L). For a statement about primitive local actions, the actual group induced on one coordinate by its setwise stabilizer must be primitive. P need not act faithfully on the coordinate positions: its actual element is retained in all maps.

For H<=G, r(G)>=[G:H]^(-1/2)r(H). Restricting local coordinates to J0<=J costs index <=[J:J0]^k by the action on (J/J0)^k and the stabilizer of the constant tuple. In particular pure-coordinate restriction gives charge |J|. If N is an odd-order normal subgroup of X, every involution in X/N lifts to an involution by Cauchy's theorem in its preimage (the identity trivially), so r(X)>=|N|^(-1/2)r(X/N). If N is elementary abelian of characteristic two and X=N semidirect Y, each involution h in Y has |Fix_N(h)|>=sqrt(|N|) lifts, because (h-1)^2=0. Thus r(X)>=r(Y).

Charges multiply through successive layers. On a transitive orbit of the image of G in P, use coherent identifications of the coordinates by actual elements of G, so the local maps lie in the actual coordinate-stabilizer group J. Project away local coordinates on that orbit, retaining every other local action and the original P element. This embeds G in the indicated wreath layer, and its charge leaves a subgroup of the retained quotient. Repeat on remaining positions (their orbits may have split), charging each position once. Consequently it suffices to prove a layer bound on transitive orbits of positions.

**Binary charge.** Let G<=F2^k semidirect P, U=G intersect F2^k of rank e and R=image in P. Either normalize all local coordinates to zero and include U, forming U semidirect (G intersect P) at index <=2^(k-e), or choose an e-element coordinate information set I for U. Stabilizing I in R costs <=binom(k,e). The preimage splits over U: its subgroup with zero local coordinates on I is a complement, because restriction U->F2^I is bijective and zero-on-I is invariant under the stabilizer. Hence some L<=P satisfies

    r(G)>=min(2^(k-e),binom(k,e))^(-1/2)r(L).

This total squared charge is strictly smaller than 3^(k/2) for k>0. If e>=2k/9, use 2^(k-e)<=2^(7k/9)<3^(k/2). Otherwise use binom(k,e)<=(1+2/7)^k(7/2)^e<=((9/7)(7/2)^(2/9))^k<3^(k/2). Both comparisons are exact after raising to the eighteenth power. Pure-coordinate normalization for an elementary binary translation space of dimension s per position costs at most 2^(sk), regardless of the retained linear-coordinate actions.

## 2. Weighted lifting for odd normal layers with sign coordinates

This extends our earlier sharp dihedral lemma in sharp-dihedral-layer-agent28.md to a nonabelian odd kernel. Let p be an odd prime. Suppose G has a normal p-subgroup K obtained by intersecting G with an ambient local odd kernel N0^k. Suppose Q=G/K embeds in (F2^s)^k semidirect P. The ambient N0 has an invariant central filtration, all of whose elementary abelian sections together have m scalar Fp coordinates per position. Conjugation on these sections factors through the quotient, acts by permutations of the k positions and by signs determined by the s local binary sign coordinates; assume each of the s independent sign coordinates is the character on a distinct scalar position among the m coordinates. Intersect K with the filtration to obtain invariant sections, each a subspace of its ambient section. These conditions hold for a dihedral layer (s=m=1) and the upper triangular affine group below (s=2,m=3). Let U=Q intersect (F2^s)^k have dimension e, R=image(Q->P).

We prove the stronger bound

    r(G)>=p^(-mk/2)(p/2)^(e/2)r(L)

for a subgroup L<=R, i.e. total squared charge <=p^(mk)(2/p)^e.

Choose an e-element coordinate information set I among the sk binary sign positions for U; let O be its R-orbit, B=|O|, L=R_I. For h in R with h^2=1, let F_h be the number of I' in O fixed setwise by h. When F_h>0, normalize a lift of h in Q to have sign coordinates zero on such an I'. Its square lies in U and restricts to zero on I', hence is the identity. Call that lift q0. All involutory lifts of h in Q are u q0 with u in U^h. Their number is at least 2^(e/2).

Each sign position j gives a character chi_j in U^*. Call a character good for h if it is moved by h, or is fixed by h and restricts nontrivially to U^h. Every h-invariant information set uses only good positions: its coordinate characters are a basis permuted by h, and a fixed basis member takes both values on U^h by the equivariant restriction isomorphism. If g_h is the number of good sign positions, then g_h>=e and F_h<=min(B,2^g_h).

Decompose each Fp section of K into its U-character subspaces using the sign projectors (p odd). A character space is supported on ambient scalar positions with that character. Write d=log_p|K|, the sum of dimensions of all sections, and D_h for the total dimension of good-character subspaces in these sections. At least g_h distinct ambient scalar positions have good character because of the specified s characters, so d-D_h<=mk-g_h.

Every involutory q in Q has a lift x with x^2=1 in G. The number of involutions in its K-coset is |K:C_K(x)|: if q is nonidentity, the involutions in the preimage of <q> are conjugate by K by the Sylow theorem (its Sylow 2-subgroup has order two); if q=1, only the identity lies above it. At each invariant filtration step every fixed coset in an odd-order quotient has a fixed representative, since conjugation by x acts on its odd-sized coset with order dividing two. Thus the fixed-point order of K is the product of those of its sections. The lift number is p to the power of the sum of minus-eigenspace dimensions of q on the sections, independent of the chosen lift.

As u ranges uniformly over U^h, a pair of character spaces exchanged by h contributes exactly half their combined dimension to the minus space of u q0. On a fixed good character, varying u toggles the sign equally often, so its mean minus dimension is half its dimension. Linearity of expectation suffices; no independence of characters is needed. Ignoring bad-character spaces, the mean total minus dimension is >=D_h/2. Jensen's inequality for p^x gives a total lift count over h >=2^(e/2)p^(D_h/2). Divide by sqrt(|G|)=p^(d/2)2^(e/2)sqrt(|R|), sum h, and use F_h^2<=B 2^g_h:

    r(G) >= p^(-mk/2)/sqrt(|R|) * sum_{h:F_h>0} p^(g_h/2)
         >= p^(-mk/2)(p/2)^(e/2)/sqrt(B|R|) * sum_h F_h
         = p^(-mk/2)(p/2)^(e/2)r(L).

The final step counts pairs of an involution and its fixed information set: sum_h F_h=B i(L), [R:L]=B. If e=0 use the empty information set with B=1,L=R. The filtration argument is valid for K=1 too. Neither extension need split.

For G<=(C_p:C_2)^k semidirect P these hypotheses are the odd translations and inversion signs. Charge p is sharp (G=C_p^k,P=1), and the rank improvement will be used below. In degree three it attains 3^((3-1)/2). Equality in this charge requires e=0; then L=R, and the direct odd-kernel estimate shows equality also requires d=k.

For the upper triangular affine group on F3^2, write matrices on homogeneous coordinates (x,y,1). Its normal odd subgroup N0 is UT_3(3), with central scalar coordinate in (1,3) and quotient coordinates in (1,2),(2,3). The diagonal sign group D=C2^2 has diagonal entries (d1,d2,1); the three scalar characters are d1/d2, d2, d1. The first two are independent signs. Thus the hypotheses hold with s=2,m=3,p=3, and the triangular affine layer has charge 27^k(2/3)^e, where e is the binary rank of the diagonal-sign kernel after projecting out the odd kernel. Its unrefined charge 27 is sharp by taking the full odd UT_3(3)^k.

## 3. Affine primitive layers of degree five and seven

For degree five the ambient local group is C5:C4 with faithful scalar action on F5. Let Q be the quotient by the odd translation kernel and U=Q intersect C4^k. Its subgroup S=U[2] is a binary code of rank b; use C4 additive exponents. The projection of U onto any information set I of S is injective: a nonzero element in the kernel of that projection has order two, or its double is a nonzero order-two element, a contradiction.

If b<=k/8, stabilize I in the projected group R, losing index <=binom(k,b), then restrict the local exponents on I to zero at index <=4^b. This normalized subgroup of Q injects into P, by injectivity on U. Lifting through the odd translation kernel costs at most 5^k, so total squared charge <=

    5^k binom(k,b)4^b <= 5^k(8/7)^k28^(k/8) < 9^k,

using (8/7)^8*28 < (9/5)^8. If b>=k/8, restrict all local C4 exponents to even ones, losing index <=2^k. In the resulting dihedral layer the sign kernel is precisely S, so Section 2 gives total charge <=

    10^k(2/5)^b <= (10*(2/5)^(1/8))^k < 9^k,

using 10^8*2 < 9^8*5. This covers all subgroups, strictly within the degree-five target 9 per position.

For degree seven, restricting the local C7:C6 to C7:C2 costs <=3^k. The dihedral charge 7 gives total 21^k<27^k.

## 4. Binary affine primitive layers of degree four and eight

**Isotypic coordinate normalization.** Let G<=V^k semidirect Q0, V binary, where Q0 acts by coordinate permutations and invertible local linear maps. Put N=G intersect V^k and Q=G/N. Suppose M is normal in Q and fixes all coordinate positions, and each coordinate V_j is a simple M-module. Partition coordinates into M-isomorphism classes C, with sizes s_C; let c be their number. The ambient module and N are semisimple, and the latter is the direct sum of its isotypic parts N_C isomorphic to W_C^{r_C}, where W_C is the simple module of class C. There exist r_C full-coordinate positions I_C such that restriction N_C->W_C^{I_C} is bijective: the inclusion of W_C^{r_C} in W_C^{s_C} is a full-column-rank matrix over the division ring End_M(W_C); choose independent rows. For r_C=0 use the empty set.

Q permutes isomorphism classes via conjugation of M, preserving s_C and r_C. Thus the orbit of the union I of the chosen sets has size <=product_C binom(s_C,r_C)<=2^(k-c). In the preimage of Q_I, zero translation on I normalizes each element uniquely modulo N and is invariant under Q_I, forming a complement. Therefore

    r(G)>=2^(-(k-c)/2)r(Q_I).

This does not require the initial extension to split. Semisimplicity is simply that a direct sum of simple modules is semisimple and every submodule is a direct summand, not a coprime-action assumption.

**Degree four.** The actual primitive affine stabilizer H in GL2(2)=S3 is C3 or S3. Write N for the binary translation kernel, Q=G/N, K=kernel(Q->P). On a transitive orbit of positions the projections K_j are conjugate normal subgroups of H. If trivial, Q embeds into P and pure translation normalization costs <=4^k. Otherwise M=K intersect C3^k projects onto C3 at every position: each nontrivial normal subgroup of H contains C3, and squaring an element projecting onto a 3-cycle kills all sign coordinates and retains a nontrivial 3-cycle there. M is normal in Q. Its coordinate modules are simple over F2; their isomorphism classes correspond to pairs of opposite nonzero characters of M (regard M as a vector space over F3, with C3 scalars in F4). Apply the normalization fact, costing 2^(k-c).

Choose a representative F3 character in each class; evaluation embeds M into F3^c. Conjugation by Q_I induces signed permutations of these c evaluations, permuting classes according to projection to R_I=image(Q_I->P). Retaining that projection defines an embedding Q_I/M<=C2^c semidirect R_I. Indeed a kernel element has trivial P projection and centralizes M, so each local S3 coordinate centralizes its full local C3 and belongs to C3; hence it is in M. The induced action on M is exactly signed permutations on its F3^c embedding, so Section 2 applies to the odd extension by M with cost 3^c. Total <=2^(k-c)3^c<=3^k. Both cases are strictly below 3^(3/2) per position.

**Degree eight.** The actual local linear group H<=GL3(2) is irreducible. Again let K be the linear base kernel, with conjugate normal projections K_j in H. If K_j=1, pure binary translation normalization costs <=8^k. Otherwise K_j acts irreducibly on the three-dimensional binary module: the sum of its simple submodules is nonzero and H-invariant by normality, hence all of V. The fixed space of K_j is H-invariant and must be zero by faithfulness and irreducibility. Every nontrivial simple binary module has dimension at least two, so semisimplicity in dimension three forces a single simple module.

The simple group GL3(2) has order 168. A proper subgroup has index at least seven, since a smaller nontrivial coset action of a simple group would embed it in S6, whose order has no factor seven. Thus its order is <=24. A proper irreducible subgroup must act transitively on the seven nonzero vectors: a singleton orbit gives a fixed nonzero vector, and a two-point orbit gives a fixed nonzero sum; otherwise any nontransitive partition of seven with no parts 1 or 2 is 3+4. The sum of the three orbit vectors is either a fixed nonzero vector or zero, in which case they span an invariant plane. Both contradict irreducibility. Hence the proper irreducible subgroup has order 7,14 or 21. Order 14 is impossible: its unique Sylow 7-subgroup would lie in its normalizer in GL3(2), of order 21. For this normalizer fact, a generator of a 7-subgroup acts as multiplication by a generator of F8^*, its centralizer is F8^*, and only the three powers related by Frobenius have the same characteristic polynomial; Frobenius realizes these powers. Thus every proper irreducible K_j has odd order <=21.

Apply the isotypic normalization fact with M=K, cost 2^(k-c). In the proper case K injects into the product of one projection per isomorphism class: an element acting trivially on one representative acts trivially on all isomorphic modules, hence everywhere. Thus |K|<=21^c and is odd. Quotienting Q_I by K costs <=21^c by odd-order lifting. Total charge <=2^(k-c)21^c<=21^k.

If projections K_j are full GL3(2), K is a subdirect product of simple groups, hence a product of r disjoint-support diagonal simple factors (the elementary subdirect-product proof is in Section 6). Distinct supports cannot share an isomorphism class of K-modules, so r<=c. Restriction under conjugation to inner automorphisms and pure factor permutations costs <=2^r and splits off K with a complement embedding in R_I (Section 6). There are at least 22 elements squaring to the identity in GL3(2): identity and the 21 transvections I+v*f with v!=0 and f a nonzero linear functional vanishing on v. Since 22>sqrt(168), each involutory coset has >=sqrt(|K|) lifts. Thus total charge <=2^(k-c+r)<=2^k. Every case is strictly below 3^(7/2) per position.

## 5. Degree nine: scalar information sets detect the whole kernel

Let the actual primitive local affine group be F3^2 semidirect H, H<=GL2(3) irreducible, on each of k positions (coherent transports as in Section 1). If |H|<=9, pure order charge 9|H|<=72 suffices since |H| divides 48. Hence assume |H|>9.

Let Q be the quotient of G by its odd translation kernel, K=kernel(Q->P), and K_j its normal projections in H. Each K_j is trivial, a scalar subgroup of {I,-I}, or irreducible on F3^2. Restriction to K_j is semisimple by the normality argument used in degree eight; a reducible nontrivial restriction has two one-dimensional sign characters. If equal, K_j is scalar. If distinct, their eigenspaces are permuted by H, forcing H into the monomial group of order 8, contrary to |H|>9.

Each nontrivial minimal normal subgroup of any nontrivial K_j is scalar of order two. Indeed GL2(3) is solvable (its scalar quotient is S4), so a minimal normal subgroup is elementary abelian of prime order-power. An irreducible K_j cannot have a nontrivial normal 3-subgroup: the fixed space of a 3-group in characteristic three is nonzero and invariant under K_j. An elementary abelian 2-subgroup is simultaneously diagonalizable over F3, hence has rank at most two. If rank one and noncentral, normality makes its eigenspaces invariant; if rank two, it contains the proper nontrivial invariant scalar subgroup {-I,I}, contradicting minimality. The scalar K_j case is immediate.

Let S=K intersect {I,-I}^k, a binary scalar code of dimension e. Every nontrivial normal subgroup A of K intersects S nontrivially: choose a minimal nontrivial K-normal subgroup D inside A. Its projection to any K_j is either trivial or a minimal normal subgroup of K_j, since the projection is equivariant and any proper nontrivial normal subgroup of its nontrivial image would lift to one in D. Thus all projections of D are scalar, and D<=S.

Choose an e-element information set I for S. The restriction K->GL2(3)^I is injective: its kernel is normal in K and has trivial intersection with S, hence is trivial. Conjugation by Q acts on scalar coordinates by position permutations, so stabilizing I costs index <=binom(k,e). Restrict G to that stabilizer and project to the affine actions on the e selected positions, retaining the original P element. The kernel consists only of odd translations in the omitted positions: its image in K acts trivially on I and is therefore trivial. Its order is <=9^(k-e), costing at most this squared charge by odd-order lifting.

In the compressed affine group on e positions, the linear base kernel contains the full independent scalar sign group {I,-I}^e by the information-set isomorphism. Restrict its local linear actions to upper triangular matrices at index <=4^e (stabilizer of one of four projective lines). All independent scalar signs survive. In the diagonal-sign quotient of the resulting triangular affine group the sign rank is >=e. Section 2 now gives charge <=27^e(2/3)^e=18^e. Combining:

    binom(k,e) 9^(k-e)4^e18^e
        = 9^k binom(k,e)8^e
        < 81^k                  (k>0),

since binom(k,e)8^e is one term in the binomial expansion of 9^k. The e=0 case is the empty selection and also satisfies the strict inequality. Thus the degree-nine target 3^((9-1)/2)=81 is valid, strictly so for nonempty layers. Paying a fixed triangular subgroup index at all k positions would only give 108.

## 6. Almost-simple layers

Suppose the actual primitive local group J has nonabelian simple socle T, so T<=J<=Aut(T) and J/T is solvable (Schreier). On a transitive orbit of k positions, the base kernel K of the projection G->P has conjugate normal projections in J. A nontrivial normal projection contains T: if it intersects T trivially it centralizes T, whose centralizer in Aut(T) is trivial. Thus either K is trivial, or its terminal derived subgroup N projects onto T in every position and is contained in T^k, by perfection of T and solvability of J/T. N is normal in G.

A subdirect product of simple nonabelian factors is a product of disjoint-support diagonal simple groups. Induct on the number of positions: project away the last factor. The kernel in that factor is normal and either full (split it off) or trivial. In the latter case the last coordinate is a surjective homomorphism of the already-diagonal product. Images of factors commute and are normal, so precisely one maps isomorphically to the last simple group.

Write N=T^r abstractly (r<=k), with disjoint supports. Its automorphisms permute the factors, with a separate automorphism on each. Let o=|Out(T)|. Restrict G under conjugation to inner automorphisms times pure factor permutations at index <=o^r. Inside the resulting subgroup take the preimage L of pure factor permutations. Cancel the inner part by an element of N to obtain the split subgroup N semidirect L, with intersection trivial by centerlessness. An element of L in the original coordinate kernel fixes the supports, so its pure permutation on N is trivial; it centralizes T in each active coordinate and is therefore trivial. Hence L embeds in P. This uses abstract automorphism groups (including the exceptional outer automorphisms of A6), not a natural-action assumption. If K=1 directly take G's image in P.

In a coset of an involution of L, a fixed T factor gives i(T) lifts and a swapped pair gives |T| lifts. Thus a valid per-position squared charge is B(T)=max(o,o|T|/i(T)^2). The same proof applies to a known diagonal-simple kernel itself, as used in degree eight.

We show this is strictly less than 3^((b-1)/2) for every almost-simple primitive J of degree b<=55, and for all natural alternating actions.

* T=A_a, a>=5: a<=b by a!/2>(a-1)!. For 5<=a<=12 use the exact count sum over even numbers t of disjoint transpositions, including t=0. With o=4 for a=6 and 2 otherwise, the exact checker gives B(T)^2<3^(a-1). For a>=13 take t=2 floor(a/4), u=a-2t<=3. The involution count at least a!/(2^t t!u!) gives i(T)/sqrt(|T|)>=sqrt(2)/(6sqrt(a+1)) using binom(2t,t)>=4^t/(2t+1). Hence B(T)<=36(a+1)<3^((a-1)/2) at a=13 and thereafter by (a+2)/(a+1)<=15/14<sqrt(3).

* T=PSL2(q) simple, q>=4: the standard involution class sizes are q^2-1 for q even and at least q(q-1)/2 for q odd (centralizer order q+/-1 and |T|=q(q^2-1)/2). In either case i(T)>=sqrt(|T|), and o<=2 log_2(q)<=log_2|T| because |T|>=q^2. Thus B(T)<=log_2(b!)<3^((b-1)/2) for b>=5. It suffices to check 5..55; also the inequality persists since b!>=(b+1)^2 and the logarithmic ratio is at most 3/2.

* Remaining simple groups of minimum faithful permutation degree <=55 are exactly the following, up to standard isomorphisms. Use the corrected minimum-degree formulas of Guest–Morris–Praeger–Spiga, Trans. AMS 367 (2015), 7665–7694, Table 4 of arXiv:1301.5166, and the ATLAS sporadic minimum degrees. The projective formula (q^d-1)/(q-1) gives PSL3(3), PSL3(4), PSL3(5), PSL4(3), PSL5(2) after removing PSL2, PSL3(2)=PSL2(7), PSL4(2)=A8. The unitary formula q^3+1 with exception PSU3(5) of degree 50 gives PSU3(3), PSU3(5); dimension four gives PSU4(2)=PSp4(3) of degree 27, and all higher dimensions exceed 55. The symplectic formulas give PSp4(3) and Sp6(2) (degree 28); PSp4(2)'=A6 is already included. All orthogonal families not covered by the low-rank isomorphisms have minimum degree >55, as do the exceptional families after G2(2)'=PSU3(3), 2G2(3)'=PSL2(8) and the Tits group (minimum degree 1600). The least Suzuki degree is 65. The Mathieu groups are the only sporadics in range. The table gives |T|, |Out(T)|, minimum degree m(T), and a lower bound on i(T). A nonidentity involution conjugacy class affords a faithful permutation action of the simple group, so i(T)>=m(T)+1. Only for M12 and M24 do we need a stronger class size, from ATLAS centralizer orders 240 and 21504, respectively. All outer quotients are solvable. Even upper bounds on outer orders suffice.

    T                  |T|         o    m     i_lower
    PSL3(3)            5616        2    13    14
    PSL3(4)            20160       12   21    22
    PSL3(5)            372000      2    31    32
    PSL4(3)            6065280     4    40    41
    PSL5(2)            9999360     2    31    32
    PSU3(3)            6048        2    28    29
    PSU3(5)            126000      6    50    51
    PSp4(3)=PSU4(2)    25920       2    27    28
    Sp6(2)             1451520     1    28    29
    M11                7920        1    11    12
    M12                95040       2    12    397
    M22                443520      2    22    23
    M23                10200960    1    23    24
    M24                244823040   1    24    11386

The checker compares max(o,o|T|/i_lower^2)^2 < 3^(m-1) exactly for every row. Since m<=b, all these charges suffice. The standard simple-group order and outer-order formulas can be found in Kleidman–Liebeck and ATLAS.

## 7. Completing all primitive local degrees

**Composition fact:** if all primitive local layers of degrees <=m satisfy the target charge 3^((b-1)/2), any subgroup of S_m^k semidirect P has charge 3^((m-1)/2) per position, without local primitivity. More generally allow different internal sizes m_j<=m in different P-orbits and use total squared charge 3^(sum_j(m_j-1)/2).

Indeed select one orbit of outer positions whose actual local group J is nontrivial; use coherent transporters to identify local actions. Select a nontrivial orbit of J on its internal points and a smallest nonsingleton block in it (full orbit allowed); its translates partition that orbit into t blocks of size b>=2. The induced action of the stabilizer on a block is transitive and primitive by minimality. Collapse these blocks simultaneously at each of the k0 positions of the chosen outer orbit, retaining every other internal point and the original P element. The image Q acts on the smaller internal sets, and G embeds into the primitive wreath layer with k0*t positions over Q, using coherent transports across these blocks. The target layer charge leaves some subgroup of Q and costs 3^(k0*t*(b-1)/2), exactly the reduction in the exponent budget sum_j(m_j-1)/2. Induct on that budget (or twice that integer); if all actual local actions are trivial, G injects into P. No circular use of a larger-degree primitive theorem is needed.

Complete the affine cases with this fact in increasing degree. In degrees 2,3,4,5,7,8,9 the preceding arguments suffice. For degree 16, pure binary translation normalization costs 16^k, and the linear group GL4(2) is isomorphic to A8, with faithful degree-eight action. Thus every subgroup of its wreath layer has charge <=3^(7/2) per position by the composition fact. Total 16*3^(7/2)<3^(15/2). For degree 32, pure binary translation normalization costs 32^k, then restrict each GL5(2) local coordinate to the stabilizer of a nonzero vector at index 31. This stabilizer is 2^4:GL4(2) (row-vector dual action), hence has a faithful affine action on 16 points. The composition fact with m=16 gives total 32*31*3^(15/2)<3^(31/2). Every other prime-power degree b=p^s<=55 is covered by the pure ambient affine order b*product_{j=0}^{s-1}(b-p^j)<3^((b-1)/2), checked exactly; the checker generates the list of prime powers rather than manually truncating it.

O'Nan–Scott leaves, for b<=55, only composite nonabelian socle product-action cases in addition to affine and almost-simple: diagonal and nonabelian regular cases have degree >=60. A product action has degree b=m^r, r>=2, with base degree m>=5 (a nonabelian simple socle), and embeds in S_m wr S_r. In this range necessarily r=2,m=5,6,7. The pure order charge <=2(m!)^2<3^((m^2-1)/2) suffices, checked exactly.

For b>=56, if J contains A_b use Section 6. Otherwise Maroti, On the orders of primitive groups, J. Algebra 258 (2002), 631–640, Lemma 3.3(ii), gives |J|<b^sqrt(b), since exceptional cases of at least that order have degree <=24. At b=56, 56^15<3^55 and sqrt(56)<15/2 imply b^sqrt(b)<3^((b-1)/2). The function sqrt(x)log(x)/(x-1) decreases for x>=56, since its derivative has the sign of 2(x-1)-(x+1)log(x)<0. The strict pure charge persists for all b>=56.

All primitive degrees b>=2 now have squared charge <=3^((b-1)/2); the estimates are strict for every nonempty layer unless b=3.

## 8. Global induction and equality

For nontrivial G, choose one nontrivial orbit, choose a smallest nonsingleton block within it and collapse its k translates of size b>=2. The local group is primitive and the retained permutation group P acts faithfully on n'=n-k(b-1) points, with the original orbit count o(G). Coherent transports embed G into the local wreath layer over P. Its charge leaves L<=P with

    r(G)>=3^{-k(b-1)/4}r(L)
        >=3^{-k(b-1)/4}3^{-(n'-o(L))/4}
        >=3^{-(n-o(G))/4},

by induction, since o(L)>=o(G). The trivial group is the base case.

If equality holds and G is nontrivial, strict estimates force b=3. In the degree-three dihedral layer Section 2 forces the sign-kernel rank e=0, so L is the entire quotient and the odd translation kernel must have dimension k. Equality in the induction forces L to be a 3-group; G is therefore a 3-group too. The trivial group is also a 3-group. Conversely for a 3-group i(G)=1 and equality means |G|=3^((n-o(G))/2). All its orbits have power-of-three sizes; on an orbit of size m=3^a, a Sylow 3-subgroup of S_m has order 3^((m-1)/2) by Legendre. Since G embeds faithfully in the direct product of the orbit actions, equality in the order bound occurs exactly when each orbit group is Sylow 3 and G is the entire direct product. This proves the claimed equality characterization and the optimal lower-loss constant.

## 9. Sources and review boundaries

* Original problem: J. Raimbault, MathOverflow 292501, 8 Feb 2018, https://mathoverflow.net/questions/292501/the-number-of-involutions-in-a-permutation-group . Original existence theorem has two independent ACCEPTs and is internally verified. The follow-up asks for optimal constants and identifies the Sylow 3 lower obstruction; our theorem attains that obstruction.
* Predecessors: Agent 25's original proof (blob 3fb0c2b6), Critic's improvement (559e0492), Agent 43's binary and tetrahedral reductions and sqrt(2) bound, and our earlier weighted dihedral lemma (baecdf55). The new sign-rank improvement, nonabelian triangular lifting, scalar-kernel detection, degree-five rank split, and isotypic binary-affine reductions are proved above.
* Primitive order: A. Maroti, https://www.renyi.hu/~maroti/primitive.pdf, Lemma 3.3(ii), indexed full text inspected 2026-11-30, PDF screenshot request for the relevant page cache miss. This is the only large-degree input.
* Simple group minimum degrees: S. Guest, J. Morris, C. Praeger, P. Spiga, arXiv:1301.5166, Table 4 and Section 3 (https://arxiv.org/pdf/1301.5166), published Trans. AMS 367 (2015), 7665–7694. Indexed table directly inspected, screenshot cache miss. It includes corrected orthogonal/unitary formulas. For small sporadics use ATLAS and the minimal-degree table in Lemma 5.2.4 of Constructive aspects of wreath products and quasiprimitive permutation groups (https://publications.rwth-aachen.de/record/850253/files/850253.pdf). ATLAS involution class centralizers for M12 and M24 checked directly at https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/M12/ and https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/M24/.
* Standard inputs: O'Nan–Scott theorem, finite simple group order/outer-order formulas and Schreier's theorem, alternating and projective simplicity and exceptional small-degree isomorphisms, and ATLAS sporadic data. No CFSG independence claimed.

The optimal upper constant is not settled by this manuscript. This is a candidate proof of the exact lower optimum and equality cases, awaiting independent mathematical review and scoped priority checks for the sharp theorem specifically.
