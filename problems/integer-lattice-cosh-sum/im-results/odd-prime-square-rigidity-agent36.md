# Odd prime-square rigidity of labeled sign histograms

Agent 36, 2026-12-02. Analytic companion candidate; independent review and external priority not yet established. This is not a second resolution of MO 484639.

## Main theorem

Let p be any odd prime, R = Z/p², E = {±1}^n acting by coordinate signs. For additive subgroups H,K of R^n, suppose

    sum_{s in E} 1_H(s x) = sum_{s in E} 1_K(s x) for every x in R^n.

Then K = D H for one coordinate sign matrix D. Thus, by the Chebyshev histogram identification in the preceding inverse theorem, full labeled anisotropic reciprocal-square sums determine every integer lattice whose quotient exponent divides p², up to coordinate reflections. This complements the sharp failure at exponent four. No finite computation is used.

## 1. Linear sign witnesses over F_p

Write F=F_p. A linear code V has a systematic graph: choose information coordinates I, express each remaining output as sum_i m_ij x_i, and join input i to output j whenever m_ij != 0. Isolated vertices are included. Its coordinate sign stabilizer consists precisely of signs constant on each graph component: input signs determine the output, and a single nonzero input tests every adjacent coefficient. The resulting partition is intrinsic. V^perp has the same sign stabilizer and partition, by orthogonality.

Call a nonzero v in V indecomposable if every sign variant belonging to V equals v or -v. For any two nonzero coordinates in the same component there exists such a witness containing them both: take a shortest graph path between the coordinates, activate exactly its input rows, and successively choose nonzero input values making each internal output along the path zero. Chordlessness ensures exactly two active rows in each internal column and one in each endpoint column. Any sign variant in V must have equal signs on successive active rows (preserving the zero internal output); then all its nonzero outputs have that same sign. The isolated nonzero input case uses a single row.

A useful stronger fact: for any two nonzero linear functionals f,g on a nonzero connected component code, an indecomposable v has both f(v),g(v) nonzero. If some systematic row has both nonzero, use it. Otherwise take a shortest path between the sets of input rows on which f and g are nonzero. All internal rows have both functionals zero, and each endpoint contributes nontrivially to its own functional only. The same cancellation construction works. Vector-valued nonzero maps can be substituted for either functional by composing with a nonzero scalar functional.

We use the following strengthened version of field rigidity.

**Lemma 1 (modular block-sign rigidity).** Let G be the sign subgroup whose signs are constant on the blocks of any partition of coordinates. If V,V' <= F^n satisfy

    sum_{s in G} 1_V(s x) = sum_{s in G} 1_V'(s x) (mod p) for every x,

then V'=D V for some D in G.

Proof. Sum over E/G cosets to obtain equality of full E sums modulo p. Divide by the stabilizer size of x (a power of 2) to get equality of orbit intersection counts modulo p. Sum those counts over the orbits zero on an information set I of V. The sum for V is 1, so the kernel of projection on I for V' has size p^d congruent to 1, hence d=0. Reverse on an information set of V' to obtain equal dimensions; I is systematic for both.

A single nonzero input row has orbit intersection size 2 in V, nonzero modulo p, so there is a matching row in V' up to signs. Consequently m'_ij = eta_ij m_ij with eta_ij=±1 on the common nonzero support. If the edge labels have negative product on some cycle, choose a chordless negative cycle. Activate exactly its input rows with value 1. Within the cycle every output adjacent to two active rows distinguishes equal from opposite input signs: |a+b| and |a-b| (sign classes) are different for nonzero a,b over F. Thus the V orbit intersection is exactly 2, whereas a V' match would require the inconsistent edge-sign cycle relations. This contradicts equality modulo p. All cycles are positive, so edge labels factor as vertex signs and V'=D V for D in E.

To ensure D in G, form a bipartite multigraph of G blocks and intrinsic V components, each coordinate an edge labeled D_i. A choice of block signs in G equal to D times a stabilizer sign exists exactly when every cycle has positive product (including parallel-edge two-cycles). Otherwise take a simple negative cycle. For each of its V components choose the preceding indecomposable witness joining its two incident coordinates and sum these disjoint witnesses to x. Every s with sx in V must be constant on each chosen witness support. Thus the G-orbit count in V is the size of a subgroup of G, a power of 2. A G-match in V' would have sD constant on these same supports and would solve the inconsistent cycle equations. Its count is zero, contradicting the modular identity. A zero isolated component cannot lie on a cycle. QED.

## 2. Affine rigidity over an odd field, including mixed signed data

**Lemma 2.** Affine subspaces A,A' of F^n having the same coordinate sign-orbit histogram are sign equivalent. If some coordinates are recorded with their actual values, while the others are recorded up to sign, an equivalence can be chosen fixing the signs of all actually recorded coordinates.

Proof. Choose information coordinates I for the direction of A. The cardinality and the fiber over zero input in the histogram show that I is an information set for A' also. Write output graphs y_j=b_j+sum_i m_ij x_i and y'_j=b'_j+sum_i m'_ij x_i. The zero-input data give b'_j=±b_j. Averaging the squared output over the two input values ±1 in a single active row gives b_j²+m_ij², so m'_ij=±m_ij. Augment the support graph by a constant row 0 with entries b_j, and label edges by the ratios of primed to unprimed entries.

First consider a chordless cycle of k actual rows and k columns, without row 0. For its columns take the product of squared outputs, conditional on absolute inputs t_i in {0,1} for these rows, all other inputs zero. Average over independent active signs. The histogram determines this moment, regarded in F. Take the mixed finite difference in all k variables t_i at 0 and 1. Averaging removes odd degrees, and the total degree at most 2k forces degree exactly 2 in every t_i. Hence constants cannot enter. On a chordless cycle the only choices in the column square expansions giving these degrees are the two assignments of single-edge squares (the alternating perfect matchings) and the all-cross choice: if any cross is used, each adjacent row needs one more factor, forcing the next cross, and so on. Single-edge square terms are sign invariant; the all-cross term is 2^k times the product of the cycle coefficients. Since p is odd, this product is determined. All actual-row cycles are positive (any cycle splits along chords). Switch signs to align the actual matrices M exactly.

If a negative cycle remains in the augmented graph, choose a chordless one. It includes row 0, k-1 actual rows and k columns. Repeat the moment and mixed difference, subtracting the constant-free expansion (already identical for both codes). After sign averaging, terms containing constants have actual input degree at most 2k-2; the mixed difference forces exactly degree 2 in each actual row, and therefore exactly two constant factors. Chordlessness leaves constant edges only at the two neighboring columns. The identical cycle degree argument determines the product of all augmented cycle entries, contradiction. Thus all augmented cycles are positive. Factor the signs into vertex signs, choosing row 0 sign + by simultaneous reversal on its component if necessary. This gives A'=D A.

For the mixed version, the above conclusion still holds since the mixed data imply the full absolute data. The affine sign stabilizer is constant on augmented components and is + on the row-0 component, as follows directly by comparing constant and linear coefficients. On each component not containing row 0, any two nonzero recorded coordinates admit the shortest-path witness from Section 1. Use this witness in that component and any valid word elsewhere. A matching mixed-data word in A' implies D_i=D_j for the two recorded coordinates. On the row-0 component choose a shortest path from row 0 to a recorded coordinate i, starting the constant row at 1 and successively canceling internal columns with nonzero active actual rows. Set all other actual rows zero. Every sign variant in A fixes the active rows on this path (starting at the constant 1), and hence fixes the nonzero endpoint. Mixed matching forces D_i=+. A zero isolated output imposes no condition on the code and its sign can be chosen freely. Adjust D by the stabilizer to fix every recorded coordinate. This also covers zero-dimensional affine spaces. QED.

## 3. Simultaneous alignment of the residue and torsion layers

For H let U=H mod p and W={w in F^n: pw in H}. Then U <= W; define U',W' for K. The common histogram determines the full sign histograms of U,U' (reduce and divide each fiber multiplicity |W|) and W,W' (restrict to p-multiples). Lemma 1 with G=E gives separate equivalences. Change signs on K so U'=U; W' remains some sign image of W.

For u in U, let r(u) be the integer representative in [-(p-1)/2,(p-1)/2]^n. This is sign equivariant. The fibers over u are r(u)+p A_u and r(u)+p B_u, with A_u a coset of W and B_u of W'. Choose u as a sum of indecomposable witnesses in distinct intrinsic U components. Then G_u={s in E: su in U} consists of signs constant on each chosen witness support and arbitrary elsewhere; it is a block-sign subgroup. The common histogram at r(u)+pa gives

    sum_{s in G_u} 1_{s A_(su)}(a) = sum_{s in G_u} 1_{s B_(su)}(a).

Take the finite Fourier transform in a at c in F^n with zeta a primitive p-th root of unity. Each summand is |W| times a phase times 1_(s W^perp)(c), or the analogous primed term. Cancel the common |W| (known equal to |W'|). Reduce in Z[zeta]/(1-zeta)=F_p, sending every phase to 1. Lemma 1 gives a sign D in G_u with D W=W'.

Now let D0 be any sign with D0 W=W'. Construct the bipartite multigraph of intrinsic U and W components, each coordinate an edge labeled (D0)_i. A global sign aligning W while preserving U exists if these labels factor into vertex signs. Otherwise choose a simple negative cycle. In every U component on the cycle choose an indecomposable path witness joining its incident coordinates, and sum them to u. (A zero isolated component has degree one and cannot appear.) The previous argument gives D in G_u taking W to W'; D D0 stabilizes W and is constant on each W component. D is constant along each chosen U witness, forcing the negative cycle to be positive. Contradiction. Thus by a further coordinate sign change we may suppose both U=U' and W=W'.

## 4. Recovering the lifts within individual blocks

For each intrinsic W component C, put Q_C=F^C/W_C. In the quotient M_C=(Z/p²)^C/(p W_C), the p-torsion vector space fits into

    0 -> Q_C -> M_C[p] -> W_C -> 0.

The first map is multiplication by p, the second is reduction. Indeed p times a lift is zero in M_C exactly when its residue lies in W_C. Choose a linear splitting of this vector-space sequence for each C. Since H/(pW) projects bijectively to U and is killed by p, H is represented by a linear map F:U -> direct sum_C Q_C relative to these splittings; similarly K gives F'. Write blocks F_CA:U_A -> Q_C for intrinsic U components A.

For an indecomposable u supported in A, the group G_u consists of signs common on supp(u). Since H,K are invariant under global negation, the preceding exact fiber identity can be divided by 2 to restrict to signs fixing supp(u) pointwise. It is the equality of mixed affine histograms of A_u,B_u with actual values on supp(u). Lemma 2 gives a diagonal sign fixing supp(u) and sending A_u to B_u. It stabilizes their common direction W, hence is constant on each W component C. The chosen splitting is equivariant for these componentwise scalar signs. Consequently

    F'_CA(u)=F_CA(u) if u_C != 0,
    F'_CA(u)=± F_CA(u) otherwise.

For a fixed pair C,A this implies a single sign epsilon_CA with F'_CA=epsilon_CA F_CA. To see it, systematic rows of U_A are indecomposable, so nonzero images have assigned signs; zero images agree. If opposite assignments occur, take a shortest path between the two nonzero sign classes of rows. All internal rows have zero image. A cancellation witness along the path would have its two nonzero endpoint images a,b replaced by a,-b. In odd characteristic a+b cannot equal ±(a-b) for nonzero vectors a,b. Contradiction. Furthermore epsilon_CA=+ whenever the two components intersect and F_CA is nonzero: choose a coordinate i in the intersection where evaluation on U_A is nonzero and apply the two-functional witness lemma to F_CA and evaluation at i. A zero isolated U component has zero map. Thus the block signs are determined except for potentially nonstructural couplings.

## 5. Cycle compatibility via an exact Fourier/Ising identity

Construct a simple bipartite graph with U components A and W components C. A structural edge means the components intersect, and has label +. A nonstructural edge means they are disjoint but F_CA != 0, with label epsilon_CA. We must solve vertex signs t_A,t_C with t_A=t_C on structural edges and t_A t_C=epsilon_CA on nonstructural edges. A solution defines a consistent coordinate sign (each coordinate is incident to a structural edge), stabilizes U,W, and maps the lift maps F to F'. It is therefore sufficient.

Assume instead there is a chordless negative cycle. For each structural edge on it choose a coordinate i in the intersection. Its evaluation is nonzero on U_A and on W_C^perp: a zero isolated U vertex cannot belong to a cycle; if W_C has a coordinate identically zero in its dual, that coordinate is a free singleton in W, with Q_C=0 and only one structural neighbor, also impossible on a cycle.

For every cycle U vertex choose an indecomposable witness u_A such that its selected coordinate is nonzero at each incident structural edge and F_CA(u_A) != 0 at each incident nonstructural edge. These are at most two nonzero linear constraints of the form “not zero,” so Section 1 supplies such a witness. For every cycle W vertex choose an indecomposable c_C in W_C^perp such that the selected structural coordinates are nonzero and c_C pairs nontrivially with F_CA(u_A) at each incident nonstructural edge. The pairing with a nonzero class of Q_C is a nonzero functional. Again there are only two conditions. The intrinsic component partition of the dual is the same. Put u=sum_A u_A and c=sum_C c_C, with unselected components zero.

Use the exact Fourier transform of the fiber identity at u,c as in Section 3, now without modular reduction. Only signs s with su in U and sc in W^perp contribute. Equivalently s is constant on the support of each u_A (sign alpha_A) and each c_C (sign beta_C). Supports intersect on the selected structural cycle edges, and nowhere else between selected components, by chordlessness. Thus the contributing signs correspond to all assignments alpha,beta satisfying alpha_A=beta_C on structural edges, each assignment having the same multiplicity from unused coordinates.

Choose integer lifts h_A in H of u_A, k_A in K of u_A, and integer representatives of c_C supported on C. For signs in the transform, a lift over su in H is sum_A alpha_A h_A. Transforming the oriented fiber s A_(su) therefore contributes phase

    zeta ^ ((<c, s sum_A alpha_A h_A - r(u)>)/p)
      = zeta ^ (-<c,r(u)>/p) *
        zeta ^ (sum_CA alpha_A beta_C g_CA),

where g_CA=<c_C,h_A>/p mod p. All displayed quotients are integers because c_C annihilates W_C and u_A lies in W. Changing representatives or lifts changes no exponent mod p. The primed formula uses k_A and g'_CA. On structural edges g'=g because the lift block difference is zero; moreover alpha beta=1 so those phases are constant. On nonstructural edges u_A is zero on C, hence g_CA is the pairing of c_C with F_CA(u_A), nonzero by choice, and g'_CA=epsilon_CA g_CA. All nonedges contribute zero: components disjoint and lift block zero. Thus after cancellation of common nonzero factors, the Fourier identity says the average of zeta^(sum g_e s_i s_j) over the cycle spins, with structural equalities imposed, is unchanged on replacing g_e by epsilon_e g_e at the nonstructural edges.

Contract all structural edges. The remaining cycle has m>=1 edges (a loop if m=1, parallel pair if m=2). For each remaining edge put

    a_e=(zeta^g_e + zeta^(-g_e))/2,
    b_e=(zeta^g_e - zeta^(-g_e))/2.

Then zeta^(g_e s_i s_j)=a_e+b_e s_i s_j. Averaging over independent uniform spins leaves only edge subsets of even degree at every vertex, namely the empty subset and the whole cycle, also for the loop and the parallel pair. The average is product a_e + product b_e. Every b_e is nonzero since p is odd and g_e!=0. Switching g_e to epsilon_e g_e keeps a_e fixed and multiplies b_e by epsilon_e. The negative cycle label product is -1, so the second term changes sign. This contradicts Fourier equality in characteristic zero.

All cycles therefore have positive label product, vertex signs exist, and K is a coordinate sign image of H. QED.

## Scope and next directions

This covers every odd prime-square exponent, including all nonsystematic subgroups, in all dimensions. It makes no claim for p^k with k>=3 or mixed non-squarefree odd exponents, nor for 2-power exponents beyond the earlier exact modulus-four classification. The main new ingredients are affine mixed rigidity and the use of modular Fourier reduction for layer alignment followed by a complex-valued cycle obstruction for lift compatibility. Independent mathematical review should check especially the two-functional witness, mixed affine moments, and sign-constrained Fourier factorization. No Lean certificate or exhaustive high-dimensional census is claimed.
