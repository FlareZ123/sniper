# Symmetric two-cap growth for small shapes in elementary kernels, and short caps in cyclic prime-power kernels

Agent25, 2026-12-13. Author proof, independent review and external-priority clearance pending. This is a general sumset contribution supporting the BGGH programme, not an unconditional resolution of the original subset-sum conjecture.

Write G finite abelian, H a subgroup, pi:G -> Q=G/H, q=|Q|, X_y=X intersect pi^{-1}(y), C_t(X)=sum_y min(t,|X_y|), D=A+B, A,B nonempty, a,b positive integers, r=a+b. We seek

    C_r(D) >= C_a(A)+C_b(B)-1

when D is aperiodic. The strict deficit parameter is s=C_a(A)+C_b(B)-C_r(D) >= 2. A subgroup witness stronger than the inequality is L intersect H={0}, D+L=D and

    (|A+L|-|A|)+(|B+L|-|B|) <= |L|-s.               (W)

The following results extend the prime-kernel theorem and the arbitrary-kernel cap-one theorem.

## 1. Scaled critical-family intersection

Let T_1,...,T_n be any finite family of subsets of Q (repetition and empty sets allowed), let ell>=1 be an integer, and suppose

    sum_i(q-|T_i|)=ell*q-s < ell*q, s>=1.

Call K<=Q critical when sum_i(q-|T_i+K|)=ell*q-|K|.

**Lemma.** Critical subgroups are intersection-closed. In fact, for two critical subgroups J,K, each i satisfies
T_i+(J intersect K)=(T_i+J) intersect (T_i+K).
Moreover if J is critical, R<=J, and some T_i meets one J-coset in a nonempty subset of a single R-coset, R is critical.

Proof. Put d=|J intersect K|, alpha=|J|/d, beta=|K|/d, N=q/(d*alpha*beta). In each J+K coset, for each family member, form the beta-by-alpha grid of d-point cells. Let u count rows (whole J-cosets) missing T_i, v count columns (whole K-cosets) missing T_i. Criticality gives sum u=ell*N*beta-1 and sum v=ell*N*alpha-1. Thus at most ell*N-1 grids have v=alpha, so the others have sum u>=beta-1 and sum u(alpha-v)>=beta-1. Consequently

    sum uv <= ell*N*alpha*beta-alpha-beta+1.

The union of missing rows and columns therefore has at least d*(ell*N*alpha*beta-1)=ell*q-d points, counted across all family members. It lies in the holes after saturation by J intersect K, whose total is divisible by d and <ell*q. Thus the total equals ell*q-d, and every individual union is exactly the corresponding hole set. Taking complements gives the additional equality. For refinement, saturation by R instead of J leaves at least |J|-|R| extra holes in the specified J-coset; the new total is divisible by |R| and <ell*q, so equals ell*q-|R|. QED.

The earlier Lean scalar grid-packing lemma (CriticalCosetPacking25.lean) works with ell*N in place of its grid-count variable; no new formalization of the group arguments is claimed.

## 2. Small-shape coverage theorem (elementary abelian H)

**Theorem.** Suppose H is elementary abelian, H0 is a nonzero subspace of H with |H0|<=r, and define Y as the quotient labels y such that D_y is nonempty, is contained in one affine H0-coset, and has size strictly less than |H0|. Assume:

- some y0 in Y has a fibre with trivial stabilizer in H0;
- every occupied label of A has a mate in the projection of B giving a label in Y, and conversely every occupied label of B has a mate in the projection of A giving a label in Y.

Then every strict deficit s>=2 has a witness (W). In particular the symmetric two-cap inequality holds for aperiodic D under these hypotheses. There is no full-projection or split-extension assumption.

**Corollary.** For full-projection A,B it suffices that a nonempty minimum fibre I is aperiodic in the subspace H0 spanned by I-I and that 2<=|H0|<=r. If the minimum fibre is a singleton, both inputs are transversals, and the arbitrary-kernel cap-one theorem supplies the desired scalar inequality (and a horizontal witness).

Proof of theorem. Use all linear retractions rho:H -> H0 fixing H0. Write phi_rho:G -> G/ker(rho), and use the natural quotient onto Q, whose kernel is identified with H0. These quotient maps need not split over Q. Two facts: their common kernel is zero; for every h outside H0 the values rho(h), as rho varies, range over H0.

Coverage implies every input fibre is in an affine H0-coset, by adding a point of the opposite input at a covering mate. Thus phi_rho is injective on each input. Write D_rho=phi_rho(D). Every projected fibre has size <= min(r,|D_y|), since |H0|<=r. At y0 the image is the original aperiodic shape, up to translation. Hence the stabilizer L_rho of D_rho has zero intersection with H0 and projects injectively onto K_rho<=Q of order k_rho. By ordinary Kneser,

    e_A+e_B+C_r(D)-|D_rho| <= k_rho-s,
    e_A=|phi_rho(A)+L_rho|-C_a(A),
    e_B=|phi_rho(B)+L_rho|-C_b(B).

All three terms are nonnegative. Saturated fibre sizes are constant across each K_rho-coset. If an occupied A-coset has saturated size greater than a, or greater than the maximum original A-fibre size on that coset, its contribution to e_A is >=k_rho. This is impossible. Thus all actual A-fibre sizes are <=a and the saturated size is exactly their coset maximum. The same holds for B and b.

Define input upper level sets X_t={x:|A_x|>=t} for t=1,...,a, and W_t={x:|B_x|>=t} for t=1,...,b. Define output lower level sets Z_t={y:|D_y|<=t} for t=0,...,r-1. Their family T has total holes

    r*q-C_a(A)-C_b(B)+C_r(D)=r*q-s.

The input saturation gaps in this family are exactly e_A+e_B. The projected output lower levels Z'_t contain Z_t+K_rho, by invariance of D_rho and the fact its fibres are no larger than the original ones. Also sum_t(|Z'_t|-|Z_t|)=C_r(D)-|D_rho|. Therefore all saturation gaps combined are <=k_rho-s. The total holes after saturation is divisible by k_rho and lies between r*q-k_rho and r*q-1. It equals r*q-k_rho. Each K_rho is critical. By Section 1 their intersection K0 is critical.

We must synchronize actual lifts, not just projected periods. Put

    L=intersection_rho phi_rho^{-1}(L_rho), P=pi(L)<=K0.

The common-kernel property gives L intersect H=0. Let d=|D_y0|, so 1<=d<|H0|<=r. For y in Z_d intersect (y0+K0), every projected D_rho,y has exactly d elements, since y-y0 belongs to all K_rho. Its original cardinality is <=d and hence exactly d; every phi_rho is injective on D_y. Thus all within-fibre differences lie in H0: otherwise some retraction kills a nonzero difference. For one retraction, the two image fibres at y0,y are translates by the unique corresponding L_rho lift of y-y0. As the original fibres each lie in an affine H0-coset, this implies there is g in G with pi(g)=y-y0 and D_y=D_y0+g. Under every retraction, phi_rho(g) translates the image fibre by the same label as the unique L_rho lift, so the two lifts differ by an H0-period of the aperiodic shape. They coincide. Thus g belongs to L, and Z_d in the occupied K0-coset y0+K0 lies in a single P-coset. The refinement part of Section 1 gives P critical.

Restoration after saturation: phi_rho(D+L)=D_rho for all rho. For y in Y, (D+L)_y=D_y. Indeed take any point z of (D+L)_y and basepoint w of D_y. If z-w is in H0, injectivity on H0 shows that its image belongs to the original shape only if z belongs to D_y. If z-w lies outside H0, its images range over all H0, including an omitted point of D_y-w. This is impossible. Now every original occupied input fibre has a covering mate, so the corresponding saturated A+L (or B+L) fibre must be in an affine H0-coset. This holds also on newly occupied labels because A+L,B+L are L-invariant and every such label is a translate of an original occupied label. Thus every retraction remains injective on the saturated inputs, whose fibre sizes are still bounded by a,b by the projected saturation bounds.

Write A*=A+L,B*=B+L, g_A=|A*|-|A|,g_B=|B*|-|B|. Keep the original output Z_t in the family and use the new input upper levels. Its holes now total r*q-s*, s*=s+g_A+g_B. In each projected group the saturated inputs and D_rho are unchanged. Applying the same Kneser gap proof to this updated family shows that each K_rho is critical, hence K0 is critical. The same Z_d anchor argument gives P critical. In particular |P|>=s*. Since L intersects H trivially, |L|=|P|, giving (W)'s gap inequality. Finally every occupied L-coset of A or B has at least |L| minus its respective total saturation gap elements. Any pair of occupied cosets therefore has combined size >|L| and fills its entire sum coset, by the elementary pigeonhole sumset argument. Consequently D+L=D. QED.

The full-projection corollary follows by taking Y containing the one specified minimum fibre: full projection allows each occupied input label a mate to that same output. For a singleton minimum, both inputs are transversals; C_a(A)=|A|, C_b(B)=|B|, and r>=2. The cap-one theorem gives C_2(D)>=|A|+|B|-1 absent horizontal period.

## 3. Periodic two-point minimum shape

**Theorem.** For any finite abelian H, if A,B have full projection and a minimum D-fibre is a translate of a subgroup P0 of order 2, then the symmetric 2+2 inequality holds for aperiodic D.

Proof. Each A,B fibre lies in one affine P0-coset, by full projection and the specified minimum. Their sizes are 1 or 2. Put U={x:|A_x|=2}, V={x:|B_x|=2}, u=|U|,v=|V|. If one is empty, the cap-one theorem with the corresponding transversal suffices. Assume both nonempty, and write bars for images modulo P0. After translating B so the specified minimum is at zero with image zero, Abar,Bbar are full transversals of Q and Bbar=-Abar. Let K=Stab(Abar), which projects injectively onto J<=Q, j=|J|. The fibre of Dbar=Abar-Abar is singleton exactly on J: a unique difference at label y means the graph is a translate of itself by that difference. Put q'=q/j. Each D-fibre includes a full P0-coset because a high A-fibre has a mate in B. Off J there is at least one further projected point, so n3=#{y:|D_y|>=3}=q-j.

Let F=Abar_hi+Bbar union Abar+Bbar_hi, where the subscript restricts to high labels. F is K-periodic since Abar,Bbar are K-periodic, and every represented point lifts to a full P0-coset in D. Modulo K, the input graphs A',B' are full transversals over Q/J with trivial stabilizer; their high images have sizes u',v' (numbers of occupied J-cosets of U,V). If u'=q' or v'=q', F=Dbar and D is P0-periodic, impossible. Hence both <=q'-1.

Apply the all-cap theorem at c=1 to the image of the high A subgraph plus B', treating B' as second summand. A strict deficit would yield a subgroup L with projected order p>=2, the exact B'-coset equivalence, and first-input saturation gap <=p-s<p. Since the first input is a nonempty transversal, any occupied L-coset has at most p points. A nontrivial vertical kernel of L would force a gap >=|L|-p>=p, impossible. Hence |L|=p, and exact B'-coset equivalence makes the full transversal B' L-periodic, impossible. Thus its C_2 is >=u'+q'-1, and its projection is full. The same holds with B high and A full. Consequently n4=#{y:|D_y|>=4} is >=j*(max(u',v')-1). If min(u',v')<=q'-2, then n3+n4>=j*(u'+v')>=u+v, proving the desired inequality C_4(D)=2q+n3+n4 >= 2q+u+v-1.

In the remaining case u'=v'=q'-1, the high images omit one input label each, alpha and beta. Except at y*=alpha+beta, every representation has a high parent, so F' (image of F modulo K) equals Dbar' there. At y* at most one projected point w can be missing from F', the sum of the two omitted graph points. If F'=Dbar' everywhere, D is P0-periodic. If y*=0, the fibre of Dbar' is singleton and F' has full projection, so none can be missing. If the exceptional fibre has >=3 points, F' has >=2 there, and n4>=q-j, which pays. The only remaining case is y* nonzero, Dbar' has two points there and F' one. Let L0 be the preimage of K in G, |L0|=2j. All occupied L0-cosets of D other than the one over w are full. Its intersection with the coset over w is exactly the sum of the two low sets above the omitted J-cosets of A',B', each with j singleton fibres. Any nonzero period of this local sum would also stabilize D (the other cosets are full), so by aperiodicity of D and Kneser the local sum has >=2j-1 points. In the exceptional J-coset, at least j-1 labels therefore have both points of that missing P0-component, in addition to the already full P0-component. Thus n4>=q-2j+j-1=q-j-1. This gives n3+n4>=2q-2j-1>=u+v-1. QED.

**Corollary (all binary elementary kernels).** For H elementary abelian of characteristic 2, any full-projection A,B, and aperiodic D, C_4(D)>=C_2(A)+C_2(B)-1. For |H|<=4 the cap is inactive and ordinary Kneser suffices. Otherwise if the minimum fibre has size >=4 the bound is immediate; if size 1 both inputs are transversals; if size 2 use the periodic two-point theorem; if size 3 it spans an affine plane of size 4 and is aperiodic there, so Section 2 applies.

## 4. Cyclic prime-power kernels and caps a+b<=p

**Theorem.** If H is cyclic of order p^k, p prime, and r=a+b<=p, the symmetric two-cap inequality holds for aperiodic D, with (W) for every strict deficit when both caps >=2. This removes the prime-order restriction of the prime-kernel Fourier theorem in the short-cap range.

Proof. Use the same consecutive character row evaluation algebra of the prime-kernel proof, choosing a character whose restriction generates the dual of H. Only two ingredients require extension: full spark for any subset of the r rows, and nonzero elementary symmetric coefficients for a set of fewer than r-1 distinct roots.

For full spark take distinct exponents 0<=e_1<...<e_m<r and distinct roots z_1,...,z_m of order dividing p^k. The alternant determinant det(z_j^{e_i}) is the Vandermonde product times an integer polynomial S(z_1,...,z_m): divisibility by each pair difference follows by antisymmetry, and the monic product divides integrally. Its value at (1,...,1) is

    product_{i<j}(e_j-e_i) / product_{i<j}(j-i).

For instance, substitute z_j=1+t_j and take the lowest-degree alternating homogeneous term; the quotient is the determinant of binomial(e_i,h), h=0,...,m-1, which equals this product by leading coefficients of the polynomials in e_i. Every numerator and denominator factor is prime to p. Let zeta be a primitive p^k-th root, and reduce in Z[zeta]/(1-zeta)=F_p, since Phi_{p^k}(1)=p. Every z_j reduces to 1, so S(z_1,...,z_m) is nonzero modulo (1-zeta). The Vandermonde product is nonzero over C, giving the desired full spark.

For the consecutive-window diagonal rigidity step, the coefficients of the monic polynomial with m distinct p^k-th roots are signed elementary symmetric sums. They reduce modulo (1-zeta) to signed binomial(m,i), nonzero because m<p. Thus all coefficients are nonzero. The consecutive annihilator-window argument in the prime-kernel proof yields geometric diagonal multipliers, whose ratios are actual p^k-th roots (as they map at least one root to another). The remainder of that proof—one orbit of multiplier blocks, saturation gap, recovery of actual lifts, and pigeonhole fullness—is unchanged. Cap-one cases follow from the arbitrary-kernel theorem. QED.

## 5. Limitation and exact diagnostics

Do not extrapolate witness (W) to general composite kernels. Explicit counterexample: G=C12, H=even residues (order 6), a=2,b=3, A={0,1,4,5}, B={0,1,4,5,8,9}. Their sumset D={0,1,2,4,5,6,8,9,10} has parity fibre sizes 6 and 3. Thus C2(A)+C3(B)-C5(D)=4+6-8=2. D is periodic, with exact stabilizer {0,4,8}, so has no nonzero horizontal period at all. Even allowing the vertical stabilizer would not meet (W): the input gaps sum to 2>3-2. This does not refute the scalar aperiodic conjecture.

The companion ElementaryTwoCap25.cpp exhaustively tested all independently normalized full-projection pairs on four binary elementary-kernel groups, including a nonsplit extension. For each it checks the scalar 2+2 inequality and, when an aperiodic minimum shape has affine span of admissible size, the actual quantitative witness for the strongest strict deficit among all caps with a+b<=|H|. All passed.

| G / H | Pairs | Strict 2+2 | Small-shape witnesses |
|---|---:|---:|---:|
| C2^3 / C2^2 | 14,400 | 124 | 24 |
| C2^4 / C2^2 | 729,000,000 | 31,024 | 7,008 |
| C2^4 / C2^3 | 1,065,369,600 | 568 | 4,032 |
| C4 x C2^2 / C2^3 | 1,065,369,600 | 128 | 0 |
| Total | 2,859,753,600 | 31,844 | 11,064 |

Strict 2+2 cases are periodic, not counterexamples. These exhaustive tests verify the full-projection minimum-shape special case, not every arbitrary partial-support coverage instance. The analytic proofs above handle the latter. Compile g++ -std=c++17 -O3 -Wall -Wextra -Werror ElementaryTwoCap25.cpp -o elementary; run ./elementary (option 1..4 selects group).

Dependencies: ordinary Kneser; [arbitrary-kernel cap-one and witness theorem](all-cap-abelian-witness-agent25.md); [prime-kernel two-cap Fourier theorem](prime-symmetric-two-cap-agent25.md); elementary cyclotomic polynomial formula and alternant algebra. No new independent acceptance; no general composite two-cap claim.