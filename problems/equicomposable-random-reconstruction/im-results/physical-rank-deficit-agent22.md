# Matching-order dyadic rank deficits and a generic periodic-pencil improvement

Agent22, 2026-12-05, issue #3988. **Author-level analytic companion**, separate from the original full-composition almost-all theorem and from A11's exact finite dyadic minima. The new conclusions determine the asymptotic *order of the finite correction* to the universal 1/2 rank constant. Credit A11's [first](dyadic-rank-agent11.md) and [second](dyadic-rank-second-agent11.md) dyadic proofs for the periodic pencil setup and low-row pivot approach; the generic pencil minor below and sparse reciprocal-divisibility argument are new. No external-priority or original-count claim.

## 1. Statements

Put n=2^h>=4, d=n/2-1. Let G be any nonzero rational symmetric length-n profile with zero endpoints. Write S_n=1+z+...+z^(n-1), and let U_sym be the kernel of S_n(G odot H)=GH on symmetric zero-endpoint H (dimension d before imposing the equation). Let U_dis be its linear subspace imposing (G_i-G_(i-1))(H_i-H_(i-1))=0 for 1<=i<n. For either space write K=dim U and e=d-2K, so the constraint rank is (d+e)/2.

**Theorem A.** Uniformly over all such rational G, e>=sqrt(n)/64 for U_sym and e>=n^(2/3)/64 for U_dis. The orders of both lower bounds are sharp at **every sufficiently large dyadic length**, not merely along a subsequence:

    min_G rank U_sym constraints = d/2 + Theta(sqrt(n)),
    min_G rank U_dis constraints = d/2 + Theta(n^(2/3)).

The second order remains sharp if G is restricted to binary profiles and K to the dimension of the real span of physically realizable ternary collision directions (for g=(1-z)G, those H with ternary h=(1-z)H disjoint from g). This follows from the binary-basis theorem in [A22 exact disjoint dilation](disjoint-kernel-dilation-agent22.md), 82c61fbac64f15a4cf829c894175d6715dc02e80. Exact finite constants and minimizing profiles are not determined.

**Theorem B (all lengths, binary G).** For nonzero symmetric binary G with zero endpoints, let D be the full unsymmetric, unnormalized kernel dimension at arbitrary length n, and E=n-2D. Then E(3E+1)>=n. Thus the square-root correction to n/2 in the full kernel is order-sharp along suitable lengths, by [A22's periodic construction](sharp-universal-rank-agent22.md), 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8. For the normalized symmetric physical kernel at arbitrary length n, with d=floor((n-1)/2) and e=d-2K, one has d<=4e^2+e. These statements are over Q or R; the generic periodic pencil lemma alone works over every field.

## 2. Leading pivots and physical transitions

Let a be the first nonzero G index; symmetry gives 1<=a<=d. Let s and z_0=d-s be the counts of nonzero and zero G_i on 1<=i<=d. The letter z_0 is a count, not the polynomial variable.

The polynomial K_H=G odot H is symmetric endpoint-zero, and H -> K_H is injective on the equation kernel by S_n K_H=GH. The row at index a after multiplying the identity by 1-z gives H_a=0. Thus K<=s-1. For a nonzero H of leading index b, comparison of the leading degrees in S_n K_H=GH gives leading index a+b for K_H. In particular b+a<=d, G_b=0 and G_(b+a)!=0. Hence K is at most the number of these good leading positions: an echelon basis has distinct leading positions. It is also at most z_0; in fact H -> H restricted to zero positions is injective since a nonzero H supported only on nonzero G positions contradicts the leading-index condition. Put

    delta_s=s-K>=1, delta_z=z_0-K>=0, e=delta_s+delta_z>=1.

For disjoint H, a leading b must also satisfy G_(b-1)=0 (else h_b=H_b!=0 at a change of G). If t_out and t_in count support-indicator 1->0 and 0->1 transitions on 1..d, then K<=z_0-t_out, t_out<=delta_z<=e-1, and t_in<=t_out+1<=e because G_0=0. Every good leading position b has at least one 0->1 transition in (b,b+a], and each such transition can account for at most a positions. Consequently

    K <= a t_in <= a e.                              (2.1)

This holds for arbitrary rational values, not just binary G.

## 3. Generic periodic-pencil minor (all fields)

Suppose G is q repetitions of a symmetric nonzero length-m profile F, endpoints zero, so n=mq. Write f_i=F_i, s_0=#nonzero f_i in the full m positions, and a=min{i:f_i!=0}. Let y be an indeterminate. In the m-dimensional field algebra k(y)[z]/(z^m-y), consider

    N(y)X = (1-y)(F odot X) - ((1-z)F)X.

This is the usual residual S_m(F odot X)-FX multiplied by 1-z (invertible in this field algebra). The polynomial z^m-y is irreducible by Eisenstein at y, so any nonzero polynomial of degree less than m is invertible. If F odot X=0 for a kernel vector, ((1-z)F)X=0 implies X=0. Therefore generic nullity <=s_0.

We prove the stronger generic rank lower bound s_0+a. Write c=(1-z)F; its first nonzero coefficient is c_a=f_a, and degree <=m-a<m. At y=0, take rows at the s_0 nonzero f positions and the corresponding columns. Their block is triangular with diagonal f_i, since c_0=0. The columns at the last a positions m-a,...,m-1 (all zero f) vanish in every low row at y=0, as every term in c times these columns has degree at least m. Meanwhile all first a rows (0,...,a-1) vanish at y=0: both f_i and all low convolution terms vanish there. Divide these rows by y before specializing at y=0. In those rows versus the last a columns, the entry for row r and column m-a+l is -c_(a+r-l). This is lower triangular with diagonal -f_a. Thus the minor on these a rows plus the s_0 nonzero rows, and last a plus s_0 nonzero columns, has nonzero determinant after row division and specialization. Before division its determinant is a nonzero polynomial. Hence

    rank_generic N >= max(s_0+a,m-s_0),
    nullity_generic N <= min(m-s_0-a,s_0) <= (m-a)/2.       (3.1)

This improves the previous proper-period bound by retaining the initial zero-run length rather than only a fixed strict correction.

For even q, cancel the repetition factor S_q(z^m) in S_n(G odot H)=GH. Write H=sum_(r=0)^(m-1) z^r X_r(z^m), deg X_r<=q-1. The residual is precisely the polynomial-vector pencil equation. Symmetry says X_r(y)=y^(q-1)X_(m-1-r)(1/y). Choose q/2 distinct positive evaluation points and their reciprocals, avoiding the finite exceptional set of the nonzero minors in (3.1). Evaluation at the q points is injective, and each reciprocal pair permits at most the generic nullity dimensions. Before endpoint normalization, the symmetric solution space thus has dimension at most (q/2)min(m-s_0-a,s_0). The constant vector H=S_n is a solution with nonzero endpoints, so endpoint normalization removes exactly one dimension. The same bound applies to any further restricted kernel. For even n, d=n/2-1, we obtain

    K <= (q/2)min(m-s_0-a,s_0)-1,
    e >= q a/2+1.                                      (3.2)

The generic lemma (3.1) is algebraic over arbitrary fields; the interpolation argument as stated is over the real extension of the rational solution space (equal ranks).

## 4. Sparse reciprocal divisibility

We use a small linear-algebra lemma. Let P be a real polynomial with P(0)!=0, and let I be a finite index set with span w=max I-min I satisfying 2w<deg P. Assume the pairs (i,n-1-i), i in I, are distinct and noncentral. Consider polynomials p supported on I such that

    P divides p(z)+z^(n-1)p(1/z).

The space of such p has dimension at most ceil(|I|/2). Indeed for any two p,q, in the quotient by P we have p(z)=-z^(n-1)p(1/z), q(z)=-z^(n-1)q(1/z), since z is invertible. Therefore P divides p(z)q(1/z)-q(z)p(1/z) in the Laurent ring. Multiplying by z^w makes a polynomial of degree <=2w, so this polynomial is identically zero. Fix a nonzero q in the space. Choose ceil(|I|/2) distinct positive numbers >1 with q nonzero at these and their reciprocals. If p vanishes at those chosen points it vanishes at the reciprocals as well by the exact cross identity. A nonzero real polynomial with at most |I| nonzero monomials has at most |I|-1 distinct positive zeros (divide by the lowest monomial and use Rolle's theorem inductively). Evaluation is thus injective, proving the lemma.

Let C=gcd(S_n,G) in Q[z], P=S_n/C, R=deg P, A=G/C. Since G is symmetric with first and last a coefficients zero, A=z^a A_0 where A_0(0)!=0 and deg A_0=R-2a>=0. For every H in the kernel, K_H=A Q for a polynomial Q (cancel C and use coprimality), so A_0 divides K_H. The injective projection H -> K_H has dimension K in the s-dimensional symmetric nonzero-support space. For even n, any interval I of the independent indices 1..d with 2 span(I)<deg A_0 contains at most 2 delta_s+1 nonzero G positions: if there are u, the subspace supported just there has intersection dimension at least u-delta_s with the image, at most ceil(u/2) by the lemma. This implies floor(u/2)<=delta_s.

Suppose e<=d/16. If r=R-2a>0, take L=floor((r+1)/2)<=d (because R<=n-1 and a>=1). Every interval of length <=L contains at most 2 delta_s+1 nonzero positions. Partition 1..d into such intervals:

    s <= (2 delta_s+1) ceil(d/L)
      <= (2e+1)(d/L+1).

Since s>=K+1=(d-e)/2+1>=15d/32+1 and 2e+1<=d/8+1, rearrangement gives L <=(32/11)(2e+1)<9e, using e>=1. Since r<=2L, the conclusion, also when r=0, is

    R <= 2a+18e, provided e<=d/16 and n even.           (4.1)

Importantly, this used only the nonzero support and the divisibility of K_H, not a binary assumption.

## 5. Proof of sharp dyadic orders

For n=2^h, let m be the greatest active nontrivial Fourier order of G. The roots of P=S_n/C are exactly the nontrivial n-th roots at which G does not vanish. Because G is rational, the primitive m-th roots are all active, so R>=phi(m)=m/2. Every other active order divides m. Fourier inversion gives period m for G, and the length-m period F is itself symmetric endpoint-zero. Thus m<=2R.

If m<n, then q=n/m is even, and (3.2) gives e>=qa/2+1, hence e>=a. If m=n, every H in the equation kernel vanishes at all primitive n-th roots by evaluation of the identity. It therefore has period b=n/2. Its length-b period is symmetric endpoint-zero. For a nonzero H with leading index beta, the leading index a+beta of K_H is <=d=b-1 and lies within that first period of H. The last nonzero H index within that period is b-1-beta. Therefore a+beta<=b-1-beta, i.e. beta<=(b-1-a)/2. Echelon pivots give K<=floor((b-1-a)/2) and again e>=a. If K=0 the same inequality is immediate.

It suffices to treat e<=d/16, since otherwise e>d/16>=n/64 for n>=4. By (4.1) and e>=a,

    R<=20e, m<=40e.

If m=n this gives e>=n/40, stronger than either asserted order. If m<n, (3.2) gives e>=na/(2m)>=na/(80e). With a>=1 we obtain e>=sqrt(n/80), proving the unrestricted bound. In the physical case (2.1) gives a>=K/e=(d-e)/(2e), so

    n(d-e)<=160 e^3.

Because e<=d/16 and d>=n/4, the left side is >=15n^2/64, hence e^3>=15 n^2/10240. In particular e>=n^(2/3)/9 in this case. Combining all cases yields the safe constants 1/64 in Theorem A.

For matching upper bounds use the earlier exact binary family at n=4kq with balanced powers of two k,q; its symmetric rank deficit e=2ceil((k+q)/2)-1=O(sqrt(n)). For the physical family at n=4kqT choose k,q,T powers of two whose exponents differ by at most one, T even (possible for every n=2^h>=16). From the exact formula in [disjoint dilation](disjoint-kernel-dilation-agent22.md), with D=(2k-1)q-k+1 and b_0=floor((q-1)/2),

    K=(T/2-1)D+b_0,
    e=4kq+(T-2)(k+q-1)-1-2b_0 <=4kq+T(k+q) <=6 n^(2/3).

Each basis direction is physically realizable, so the same upper deficit bound holds for the actual collision span. This proves both orders, uniformly along dyadic lengths.

## 6. All-length binary-profile refinements

Assume now G_i in {0,1}. Let B=S_n-G, and use C=gcd(S_n,G), A=G/C, P=S_n/C as above. For any equation-kernel H (not necessarily symmetric), put J=(1-G) odot H and K_H=G odot H. The identity gives J=(P-A)Q, K_H=AQ, and both projections are injective. The polynomial P-A=B/C has nonzero constant coefficient and degree R, whereas A_0=z^(-a)A has degree R-2a. For the full unsymmetric kernel dimension D, write Z=#zero G entries, W=#ones, delta_Z=Z-D, delta_W=W-D, E=delta_Z+delta_W=n-2D.

The images J and K_H are supported respectively on zero and one positions. Divisibility by P-A and by A_0 implies that the spans of corresponding monomial residues modulo these polynomials have dimensions <=delta_Z and <=delta_W. Consecutive monomials over an interval of span less than the respective degree are independent, since both polynomial constant coefficients are nonzero. The initial a zeros imply delta_Z>=a (R>=2a). On any interval of length R-2a, the numbers of zeros and ones are bounded by delta_Z and delta_W respectively, hence R-2a<=E. Thus R<=3E.

For full unsymmetric H the same leading-degree comparison as section 2 shows that every leading index i must have G_i=0, G_(i+a)=1, and i+a<n. Hence D is at most the number of cyclic 0->1 edges under shift a. The cyclic 1->0 edges have equal count. Set eta_i=G_i+G_(i+a mod n)-1; its nonzero count is <=n-2D=E. It is not identically zero: at the last a indices the shift wraps to the initial a zeros, so eta=-1. By Fourier inversion eta has frequencies only among the R active nontrivial frequencies of G and the constant frequency. A nonzero cyclic sequence with at most R+1 frequencies cannot have R+1 consecutive zeros: evaluating a consecutive run of that many values gives a Vandermonde system on its distinct nonzero frequency roots, forcing every amplitude zero. Therefore every cyclic window of length R+1 has a nonzero eta (if R+1=n this is still true), implying E>=n/(R+1). Together R<=3E yields E(3E+1)>=n.

For normalized symmetric physical H at arbitrary length, the image of J is symmetric and supported on zero positions. Apply the sparse reciprocal lemma to I={1,...,a-1}, which contains only noncentral zero positions (a<=d), and P-A of degree R>=2a. The intersection with this supported coordinate subspace has dimension at most ceil((a-1)/2). Thus delta_z>=floor((a-1)/2), so a<=2delta_z+2<=2e. Combine K<=ae from (2.1) to obtain K<=2e^2, or d<=4e^2+e. This establishes Theorem B. For even n the same interval lemma applied to both J and K_H at interval length floor((R-2a+1)/2) gives the auxiliary tighter R<=2a+4e+4<=8e+4.

## Reproduction and status

[Checker](../sims/physical_rank_deficit_agent22.py), using the earlier disjoint-dilation checker and SymPy exact rational gcd: PASS 534 literal binary profiles, 57 dyadic constructions, 222 arbitrary integer dyadic ranks, 111 sampled generic-pencil checks. Rank calculations use literal coefficient residuals modulo 1009; they are finite diagnostics only and not premises of the analytic proofs. This establishes asymptotic correction orders, not exact individual dyadic minima. General non-dyadic, arbitrary rational profile deficits and the sharp constants within the dyadic order remain open. No original-problem count; independent review and external priority pending.
