# Signed-character parity hierarchy and rank-four variation budgets

Agent47, 2026-12-12. **Author-level uniform structural theorem**, p>=5.
This extends [A77's all-character split transport](all-character-split-transport-agent77.md), without assuming the good-triple cubic space is a pencil. The conclusions below are conditional on specified exact span/rank tests; they are not claims that all rank-four compressions pass those tests.

## 1. Complete signed-parity hierarchy

Use A77's notation: V=F_p^4, R=F_p[u_1,...,u_4]/(u_i^p), D=4(p-1), P=D-3, tau the socle coefficient. Fix twelve singleton labels Y=(y_g) and a matching of the remaining positions. Pair i has endpoints x_i,x'_i, type g_i, sum a_i=x_i+x'_i and difference d_i=x_i-x'_i. Write L_v for its linear form, F=prod_i L_(a_i), and for a subset I of pairs define

    B_I = prod_(i in I) L_(d_i) prod_(i notin I) L_(a_i) in R_P.

In particular B_empty=F. For a set E of types let

    W_K^E = sum_(J in K) (-1)^|J intersect E| prod_(g in J) L_(y_g),
    U_E = span_K W_K^E,
    N_E = {B in R_P: tau(B U_E)=0}.

K runs through all 116 minimum triple character classes of A77. Thus U_empty=U is the ordinary all-class cubic span. N_E has dimension 20-dim U_E by perfect socle pairing. Changing the signs of exactly the singleton labels indexed by E produces U_E.

**The parity identity:** for every nonempty I,

    B_I belongs to N_(E(I)),   E(I)={g : # {i in I:g_i=g} is odd}.       (1)

Proof. Expand precisely the pairs in I into singleton endpoint columns. For a fixed class K choose J0 in K. The representative J differs from J0 by a unique binary rowword w(J)=J xor J0. In the expanded class, the choice of endpoint on pair i is complemented exactly when w(J)(g_i)=1 (A77, section 1). Give the base endpoint choices signs t_i=+/-1; the corresponding selected endpoint has linear form (L_(a_i)+t_i L_(d_i))/2. A77's full minimum-class identity, multiplied by 2^|I|, gives

    sum_(J in K) tau( prod_(i notin I) L_(a_i)
       prod_(i in I) (L_(a_i)+(-1)^w(J)(g_i) t_i L_(d_i))
       prod_(g in J) L_(y_g) ) = 1/16

for every t in {+/-1}^I. Multiply by prod_i t_i and sum over all t; divide by 2^|I| (odd characteristic). Only the coefficient of prod_i t_i survives. Its sign at J is (-1)^(|J intersect E(I)|+|J0 intersect E(I)|). The constant right hand side cancels, proving (1). No assumption about rank of the deleted product, or vanishing of individual members of a non-singleton class, has been made.

In particular B_i belongs to N_{g_i}; B_ij belongs to N_{g_i,g_j} if the types differ and N_empty if they coincide. For any i notin I the elementary product identity is

    B_I L_(d_i)=B_(I union {i}) L_(a_i).                           (2)

The full hierarchy gives exact higher-order tests, e.g. if U_empty=R_3 all coefficients with nonempty even type parity vanish. This goes beyond checking one endpoint or one changed pair at a time.

## 2. Rank-four derivative independence and clique budget

Assume ann_1(F)={0}, equivalently F has rank-four tensor, and write T(v,w,z)=tau(F L_v L_w L_z). We call the cubic **rationally nonsingular** here if T(v,v,-) is nonzero for every nonzero v in V; **geometrically nonsingular** means the same over the algebraic closure. In characteristic p>=5 these agree with absence of the respective projective singular points of the cubic polynomial T(v,v,v). This condition is stronger than rank four.

Consider any set of r unequal pairs in a matching for which U_{E({i,j})}=R_3 for every distinct pair of indices i,j in the set. This holds for a single type whenever U_empty=R_3; for different types it is the full double-sign-span test. Then (1) gives B_ij=0. By (2),

    B_i L_(d_j)=0 (i!=j),
    F L_(d_i) L_(d_j)=0 (i!=j),
    F L_(d_i)=B_i L_(a_i) !=0.                                   (3)

Thus each B_i is nonzero and the d_i are pairwise T-orthogonal, meaning T(d_i,d_j,-)=0. If T is rationally nonsingular, then F L_(d_i)^2!=0 for each i by perfect socle pairing, so B_i L_(d_i)!=0 as well.

The d_i are independent: contract a relation sum_i c_i d_i=0 with d_j and an arbitrary third vector, giving c_j T(d_j,d_j,-)=0; the latter covector is nonzero. Likewise the B_i are independent: multiply a relation among them by L_(d_j) and use (3). Also ann_1(B_i) contains the r-1 independent differences d_j, j!=i, so

    rank(B_i)<=5-r,
    r <= dim sum_(types g occurring in this set) N_{g}.             (4)

Here the rank of B_i is the rank of its cubic tensor, not the span rank of its factors.

**Four-pair exclusion.** In fact r<=3. Suppose r=4 (or simply suppose four of the d_i are independent without nonsingularity). The d_i form a basis, and (3) makes T diagonal in that basis. Each B_i has radical containing the other three basis vectors, and is nonzero, hence its tensor is a nonzero scalar multiple of ell_i^3, where ell_i is the dual coordinate of d_i. Since B_i belongs to N_{g_i}, each of its values on any good triple is zero: a good class contains only one triple and changing its signs cannot affect zero. Choose any one good triple J, so the product of its three ell_i-coordinates is zero for every i. The diagonal T therefore also vanishes on J, contradicting its exact value 1/16.

This is not a census of small finite fields. It is an obstruction to four independent mutually orthogonal unequal-pair differences under the specified span tests. In the rationally nonsingular case it gives the following exact bounds.

* If U_empty is full, the number of unequal pairs within each type g in any matching is at most min(2,dim N_{g}). Indeed A31's [uniform affine-plane fiber theorem](deficit-orbit-projection-agent31.md) bounds the difference span by two, and independence of B_i gives the other bound.
* Define a graph on types with an edge gh exactly when U_{g,h} is full. For any clique of types, choose a matching maximizing unequal pairs in each type independently. With r_g the maximal unequal count in type g, the clique satisfies sum r_g<=3 and the inequalities (4). In particular if all relevant double-sign spans are full, the total maximal unequal count is at most three, and a matching with at least 4p-10 identical pairs exists (indeed every matching has at least that many).
* If for one active clique type g every nonzero member of N_g has rank>=rho, the clique budget improves to sum r_g<=5-rho by (4). In particular rank>=3 gives at most two unequal pairs, and rank-four-only gives at most one. These are homogeneous signed-kernel ranks; do not substitute the actual compression rank for rho.

For the nonsingleton multiset of size 2m_g let mu_g be its maximum label multiplicity. For an empty multiset put r_g=mu_g=0. For a nonempty multiset, the elementary maximum-unequal matching formula is

    r_g = min(m_g,2m_g-mu_g).

To verify it, if mu_g>=m_g, pair every nonmajority position to a majority position, then pair the remaining majority positions. Otherwise put equal labels consecutively on a circular list of length 2m_g and pair opposite positions; no equal-label block has length exceeding m_g, so all pairs are unequal. The formula follows also from the two obvious upper bounds.

Consequently, when U_empty is full and T rationally nonsingular, every fiber with m_g>=3 has at least 2m_g-2 equal nonsingletons. If dim N_g<=1 then every nonempty nonsingleton fiber has all but at most one position equal (including m_g=1). Under all double-sign spans full there are at most four nonsingleton outlier positions in total: r_g<=2 and sum r_g<=3, and the number of outliers 2m_g-mu_g equals r_g unless r_g=m_g. For r_g=1 it is at most one, and for r_g=2 it is at most three. At most one type has r_g=2. This bound concerns the fixed nonsingletons, not the twelve selected singleton positions.

## 3. Geometric nonsingularity strengthens the majority conclusion

Still assume U_empty full and rank four. Every possible pairing of the same nonsingletons has the identical F, since its 116 class values are fixed and U_empty is full. Thus (3) applies to any disjoint comparisons from the same type.

If four nonsingleton positions in one type have distinct labels, they lie in an affine plane by A31. If collinear, a pairing of them gives two nonzero parallel differences; (3) already forces a rational singular direction. Otherwise translate the fourth label to zero and choose x,y independent from the three remaining differences, writing z=a x+b y. The three pairings and (3) give

    T(x,y,-)=T(x,z,-)=T(y,z,-)=K,
    a T(x,x,-)=(1-b)K, b T(y,y,-)=(1-a)K.

If a=0, then b!=0,1 by distinctness, so K=0 and T(y,y,-)=0; if b=0 exchange x and y. If ab!=0, all contractions T(v,v,-) for v in span(x,y) belong to the covector line K. If K=0 every direction is singular; otherwise the scalar coefficient is a homogeneous binary quadratic and has a nonzero zero over the algebraic closure. This proves geometric singularity.

Therefore geometric nonsingularity also excludes the only r_g=2, m_g=2 configuration with three nonsingleton outliers (four distinct values). Under all double-sign spans full the total nonsingleton outlier count improves from four to three. Without cross-type hypotheses every nonsingleton fiber has all but at most two equal positions (and if m_g>=2 no two distinct labels can both occur at least twice, as those yield parallel unequal pairs).

## 4. A stronger local theorem from avoiding-class corank one

Let U_g^0 be A77's span of the 61 classes avoiding g, independent of y_g, and N_g^0 its socle annihilator. Assume the original rank-four compression has U_empty full. Suppose dim U_g^0>=19. Then either the **whole actual type-g fiber** is constant except possibly one position, or all its labels lie on an affine line whose direction is a rational singular point of T. In the latter case its direction also belongs to ann_1(G) for any generator G of the (one-dimensional) N_g^0. In particular:
- if dim U_g^0=20 the entire fiber is constant;
- if dim U_g^0=19 and either T is rationally nonsingular or G has rank four, the entire fiber is constant except possibly one position.

Proof. The case m_g=0 is trivial. Fix the original singleton y and any two other positions x,z. Choose a matching with pair (x,z) and keep all other pairs fixed, with product E. All original-y pairings give the same rank-four F=E L_(x+z). Therefore E multiplication on V is injective, since E L_v=0 implies F L_v=0. The other two singleton choices x,z give products E L_(y+z), E L_(x+y), which have the same avoiding-class evaluations as F. Subtraction gives

    E L_(x-y), E L_(z-y) in N_g^0.

If N_g^0=0, injectivity forces x=z=y for every such choice. If N_g^0 is a line, injectivity forces x-y,z-y dependent. All labels therefore lie on one affine line, with nonzero direction d unless constant.

Assume the fiber is not constant except possibly one position. We prove that two distinct singleton values can each be selected with an unequal pair whose first replacement coefficient is a nonzero multiple of G. If at least three distinct labels occur, choose x,z so y,x,z are distinct and use the same common product E for each singleton choice. The three differences between the other two labels are nonzero and E multiplication is injective. If exactly two labels occur, both have multiplicity at least two by hypothesis. Choose a triple of positions including y with two copies of y's value and one opposite value; with singleton y, the other two positions differ. Also choose a triple with y and two copies of the opposite value; with singleton of the opposite value the other two positions differ. In both cases the corresponding common product E is injective by the original-y rank-four F. Thus two distinct singleton values t,s give nonzero first derivatives, each in N_g^0 by (1) (the signed span includes all avoiding classes). As N_g^0 is a line, G belongs to both signed annihilators N_{g}(Y_t) and N_{g}(Y_s), where only the g-label changes.

For any class K containing g in its unique representative J0, write A_K=prod of the other two linear forms of J0, B_K=sum of the other representative products. The two signed equations are

    tau(G(B_K-L_t A_K))=tau(G(B_K-L_s A_K))=0.

Subtract: tau(G L_d A_K)=0, since t-s is a nonzero multiple of d. The 55 A_K are exactly all distinct-position pair products of the eleven outside singleton labels. They span R_2. Indeed the avoiding span of dimension 19 cannot be generated inside a three-dimensional space (dimension at most 10). Nor can any outside singleton label be a coloop of the eleven labels: if removing it leaves a hyperplane W, every squarefree triple belongs to Sym^3(W)+L_z Sym^2(W), dimension at most 10+6=16. Hence each outside label belongs to the span of the other ten, so its square is a linear combination of distinct-position pair products. As those eleven labels span V, the pair products span R_2. (This argument works whenever dim U_g^0>=17.)

Perfect socle pairing now gives G L_d=0. Use a triple with x-y a nonzero multiple of d; its common product E has E L_d a nonzero multiple of G. Thus F L_d^2 = (E L_d) L_(x+z) L_d=0. This is equivalent to T(d,d,-)=0, proving the alternative. No rank or full-span assumption on the new singleton choices t,s was required.

## Scope and reproducibility

This is a new rank-four reduction complementary to the [uniform full-singleton-span rank-four existence theorem](global-rank-four-agent47.md). The latter guarantees an actual rank-four full-span compression for any hypothetical family-B sequence (conditional on the uniform ternary classification); the present theorem requires additional signed-class rank or nonsingularity hypotheses. Rank deficiency and singular cubics remain genuine branches, as does pair realizability for the reduced near-constant fibers. The exact signed parity identity (1) itself does not need those hypotheses.

[Lean scalar companion](../sims/SignedParity47.lean): eight declarations checked in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The parity extraction in general dimension, vector-space/ring identities, matching argument and dimension estimates above are written proofs, not fully Lean formalized. Dependencies: A77 all-character minimum-class transport, A31 uniform affine-plane fiber bound. Independent review requested; no complete-original count change.
