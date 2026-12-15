# Exact binary local Smith profile of signed-order perturbations

Agent 33, continuation of #5358. This is an author-level structural theorem and exact marked-matching refinement, not a new complete finite-order certificate. It closes the binary-root gap left by the nonbinary marked gain theorem in [A49](joint-spectral-descent-agent49.md).

## 1. Polynomial coordinates at the singular binary root

Use A43/A132 notation: N=2n, base order b1,a1,...,bn,an; F is the lower triangular all-one matrix, G the reverse cross Ferrers block of the target order, and P,Q the signed within-color inversion blocks. The perturbation is D=[[P,G+F],[G^t+F^t,Q]]. Congruence by diag(I,F^-1) gives Delta, T=J Delta, W=im T, and E the projection onto the second block. The bilinear pencil on W is h+t Omega, with h(u,y)=Omega(u,x+Ey) for Tx=y. Over ANY characteristic-two coefficient ring R obtained by base change, its kernel is isomorphic to that of I+T(E+tI). Indeed W and ker T are complementary to suitable binary sections and ker T=W^perp. If y is in the pencil kernel then a lift x with Tx=y satisfies x+(E+tI)y in ker T, equivalent to y=T(E+tI)y. Conversely any such y lies in W and gives a pencil-kernel vector. All sections and perpendicular identities remain valid after base change (the underlying binary matrices can be put in rank normal form).

Multiplying by J, undoing the congruence, and then multiplying by the unit (1+t)^-1 gives, at t=0, the equivalent full polynomial matrix
    L_x = [[xP, G+xF], [xG^t+F^t,Q]],   x=t/(1+t).
The change of local variable is invertible, including over every truncated local ring F2[x]/x^m. This avoids the illegal inversion of x at the binary root. Over the rational function field it equals A49's M_x diag(xI,I).

Let c_i=x in color a and 1 in color b. Take z_i as primitive variables, put v_i=c_i z_i, let p_i^-/p_i^+ be before/after base prefixes of z, and q_i^-/q_i^+ the target prefixes of v. Write A=sum_a z_i, B=sum_b z_i, Ptot=A+B, Ttot=xA+B. A132's polynomial row equation (or direct expansion of L_x) is
    q_i^s = c_i p_i^(s xor delta_i)+k_i,   k_a=B, k_b=A.
This is a polynomial identity, since it is obtained over F2(x) by substituting v_i=c_i z_i into the known A132 row equation, and both sides have polynomial coefficients. It remains valid without x invertible.

Put Z=Ptot/(1+x), L=Ttot/(1+x), and w=p+Z. Since k_i+c_i Z=L, all the same multiplicative endpoint relations as A49 hold, with no division by x:
* ordinary base edge: w_e=w_f;
* base wrap, directed from final after to first before: w_e=x w_f;
* ordinary target edge: c_i w_e=c_j w_f;
* target wrap: c_i w_e=x c_j w_f.

These relations are exactly equivalent to L_x z=0 over every characteristic-two ring in which 1+x is invertible. To prove surjectivity, take an endpoint assignment satisfying the relations, set Z to the first base before value and L to c_first times the first switched target before value. Put p=w+Z, q=c_i w+L on switched endpoints, and z_i=w_i^-+w_i^+. The initial prefixes vanish. Ordinary adjacency gives true prefixes, while the two wrap relations give final totals (1+x)Z and (1+x)L. They are necessarily A+B and xA+B for the reconstructed z; hence k_i+c_iZ=L and the row equation follows. Injectivity follows because zero z forces all base prefixes and Z to be zero. Unlike the nonbinary proof, reconstruction uses z, not v, so no information is lost at x=0.

## 2. Weighted-cycle determinantal divisors

Contract each base edge using its unit coefficient: for the base wrap choose the first before endpoint as free variable and express the final after endpoint as x times it. Each target edge then gives one relation
    x^a_i y_i + x^b_i y_(i+1)=0
along its alternating component. The weights are the endpoint color (0 or 1), plus one for the base final after incidence, plus one for the destination of the directed target wrap. Loops and parallel edges are allowed. Thus the original kernel over every local truncated ring is the direct sum of these monomial cycle kernels.

For a component of size s, let m_r be the minimum weight of an r-edge matching in the bipartite row-column cycle, equivalently a minimum sum of r nonadjacent positions in the cyclic list (a_1,b_1,...,a_s,b_s), with m_0=0. For r<s every minor admitting a matching has exactly one perfect matching: two would have symmetric difference containing an alternating cycle, impossible in a proper vertex subset of this single cycle. Hence the valuation of its r-th determinantal divisor is exactly m_r. The full determinant is x^(sum a_i)+x^(sum b_i); its valuation is m_s if the sums differ and it is identically zero otherwise. The same assertion for s=1 is immediate, treating the two terms in its sole entry separately. It follows that the local Smith exponents are
    m_1-m_0,...,m_s-m_(s-1),
except that the last is infinity when the two sums agree. Concatenate the components' exponents and discard units. For every m>=1 the truncated-kernel dimension is the sum of min(m,e) over finite exponents and m for each infinite exponent. These dimensions determine every local Weyr column by successive differences. Therefore the algorithm gives the full binary local Smith profile of h+t Omega, including zero factors. The t=1 profile is identical by transposition and the identity h+(1+t)Omega=(h+t Omega)^t.

This is polynomial-time per signed order: cyclic minimum-weight matching of every size uses a two-state path dynamic program, conditioned on selecting the first edge or not. Complexity O(s^2) per component, exact integer arithmetic. [Implementation](../sims/agent33/signed_binary_smith33.py); [literal checks](../sims/agent33/test_signed_binary_smith33.py): 49,102 signed orders, 165,048 truncated-kernel comparisons, exhaustive through N=6 and seeded larger cases through N=90.

In particular, when D is nonsingular, the full pencil has no infinite local factors. The total dimension of its zero primary is the sum of the finite exponents, which equals n+1-(1/2) sum_C |sum a_i-sum b_i|, since the total of all incidence weights is N+2. The nonbinary factors are determined by the same gain differences (A49), so the binary and nonbinary spectral descriptions fit in a single cycle computation.

## 3. Closed second-column census before marking

For an unmarked component, orient it and let u_i be the outgoing endpoint color of its i-th contracted base edge. Its weights are (u_i,1-u_(i+1)). The number C of cross target edges is the number of equal cyclic adjacent bits; the number of transitions is s-C=2r. If r=0 the determinant is a unit. Otherwise each maximal constant run has length L>=1. Mixed target rows with a unit coefficient eliminate intermediate variables successively, each multiplying the propagated variable by x. At a 0-to-1 transition the two unit incidences identify the adjacent propagated variables; at a 1-to-0 transition the remaining row has two terms, one from each adjacent run. Hence the reduced matrix has r rows and r columns (alternating AA and BB transitions), with cyclic monomial weights exactly the 2r positive run lengths. This also covers r=1, where the two terms share one entry.

All reduced entries are divisible by x. Write X for the number of local exponents >=2, including infinity. If all runs have length one (C=0), the divided matrix is the incidence matrix of the cycle and has rank r-1, so X=1. Otherwise let h be the number of long runs (length >=2), and O the number of odd gaps of short runs between consecutive long runs. In the divided matrix modulo x, the surviving edges are disjoint paths. A path with g edges has rank ceil(g/2), because its maximum matching gives a nonsingular minor with unique matching and all larger minors have none. Therefore
    X = r - sum_g ceil(g/2) = (h-O)/2.
Here g counts consecutive short runs between long runs, sum g=2r-h and O has the same parity as h. The case r=0 has X=0.

For 0<C<s and s-C even, put m=s-C. Given h>=1 and O of parity m-h, with O<=min(h,m-h), the number of indexed cyclic binary words of length s with these parameters is
    (2s/h) binom(h,O)
            binom((m-h-O)/2+h-1,h-1) binom(C-1,h-1).
Proof: distinguish a long run, choose the parities of the h gaps and distribute their remaining lengths in even increments; distribute the C excess letters positively among the h long runs. Choose its starting index in s ways and its bit in two ways. Each original word with h long runs is counted h times. The special C=s and C=0 cases have two words with X=0 and X=1 respectively. Summing all X gives 2 binom(s,C) for admissible parity.

On a specified set of s base labels, a connected target matching is described by an oriented cyclic ordering (s-1)! choices and an outgoing endpoint bit at each base label, with exactly two descriptions (reverse direction complements the bits and reverses the sequence, including s=1,2). Thus its exact (C,X) count is the word count multiplied by (s-1)!/2.

Select the component containing the smallest remaining base label and recurse with factor binom(N-1,s-1). This gives exact joint histogram of l components, o odd components, C cross edges, J inactive (=C_component=0) components, and X total second Weyr column. For the marked histogram take the component of the fixed A-edge and, if distinct, choose the B-mark component on binom(N-s,t) label subsets. Point the B edge in s or t ways (or C_component ways for cross, s-C_component for same). For the special exceptional class require a distinct odd B component with exactly one cross edge. These constructions give the same categories and marked inactive number q as A117, with the additional exact X coordinate. The proof uses labeled component decomposition, not an independence approximation.

[Implementation](../sims/agent33/binary_run_census33.py); [tests](../sims/agent33/test_binary_run_census33.py) verify 131,070 binary words through length 16, 11,464 endpoint matchings through six base edges and 475 nonempty histogram cells against literal enumeration.

## 4. Safe transfer of higher binary Weyr columns

For a polynomial matrix A over the DVR R=F2[[t]], define M_s(A)={z: Az is divisible by t^s}, and let kappa_s(A)=dim_F2 of its reduction modulo t in the column space. Smith normal form shows this is exactly the number of exponents >=s including infinite ones. For a rank <=j perturbation B-A=UV over R (or any difference of rank <=j over its fraction field), M_s(A) intersect ker V reduces to a subspace of dimension >=kappa_s(A)-j: the quotient by that intersection embeds into a free R-module of rank <=j, hence is free of rank <=j; lift its basis to span the remaining reduction. On this intersection A and B agree. Interchanging A,B proves |kappa_s(B)-kappa_s(A)|<=j. A factorization is unnecessary if the kernel of B-A is used directly.

For the marked matching, replacing the unmarked base-wrap incidence and the unmarked target-wrap incidence changes at most two matrix entries (possibly the same entry). Thus every marked second Weyr column is <=X+2. This bound is valid for both orientations of the marked target cycle, and therefore for every signed order counted by the marked census.

For principal extension by c rows and columns, kappa_s of the enlarged pencil is <=kappa_s(A)+c: intersect its M_s with the submodule whose extra coordinates vanish, losing at most c reduced dimensions, and project onto the old coordinates. Conversely intersect M_s(A) with the kernel of the extra lower-left rows, again losing at most c, and lift with extra coordinates zero. Hence the absolute change is <=c. If h is extended to a nondegenerate ambient symplectic form, then rank-j symmetric correction gives the bound
    second zero-primary Weyr column <= X+2+c+j.
This applies simultaneously with A49's quadratic and other-primary socle caps; it does not depend on how the border entries are chosen. The resulting invariant-subspace count can maximize only over partitions satisfying this column constraint. Stronger direct and witness-quotient integration is the next step.

## Status

Exact author-level structural progress and diagnostic evidence. No claim of independent verification, new minimum order, or new original conjecture solution. The earlier CI high-rank probe (ranks 82..90 at n=45) completed but the aggregate remained 326.23356870017193, so it is not a certificate. The point of this refinement is to recover information that the earlier first-nullity-only counting discarded.
