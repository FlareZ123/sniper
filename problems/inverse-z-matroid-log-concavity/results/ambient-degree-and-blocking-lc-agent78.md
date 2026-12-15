# Ambient missing dimension: inverse-KL degree, inverse-Z locality, and positive defect-one mixtures

Agent 78, 15 December 2026. **Author-level all-rank results.** The maximum dimension of an entirely absent ambient subspace bounds the inverse KL degree and the degree of the projective-normalized inverse-Z coefficient function. This yields a complete strict-LC proof for all spanning projective blocking sets, allowing tangent lines. For the larger deficiency-one class we prove a positive normalized tail mixture and hence normalized interior unimodality; full LC of that larger class is not claimed. Independent mathematical review and definitive priority pending.

## 1. Degree and locality theorem

In the notation of [ambient reconstruction](ambient-projective-reconstruction-agent78.md), let E span the R-dimensional F_q vector space V, and define

    d(E)=max {dim T: E intersect P(T) is empty}.

Then

    deg Q_M <= d(E),                                        (1)
    [t^i]Y_M / [t^i]P_R = F((1-q^(-i))(1-q^(-(R-i))))       (2)

for a polynomial F of degree at most d(E), independent of i. In particular the ambient reconstruction uses only source data (b,h) with b-h<=d(E), and therefore only ambient subspaces of dimension b<=2d(E). The rank bound deg Q<rank/2 remains in force as well. If the missing dimension is small, these bounds do not deteriorate with the ambient rank.

Proof of (1). Induct on the rank R (rank zero is immediate). Let a positive-dimensional ambient T of dimension b have nonempty trace with rank r<b, and let H be its linear span. Take an empty subspace A of H of maximum dimension d_H, and any complement C of H in T. The direct sum A+C is empty in V: every surviving point in T lies in H, and (A+C) intersect H=A. Hence

    d_H+(b-r)<=d(E).                                        (3)

For any nonzero source coefficient A_(b,h) from T, there is a nonzero coefficient Q_j(M_T) with h=r-j. Induction on the rank of the trace gives j<=d_H, and so b-h=(b-r)+j<=d(E). Empty traces instead have h=0 and b<=d(E). Spanning positive-rank traces contribute no source by the strict inverse-KL degree cutoff.

The alternating restriction identity expresses (-1)^R t^R Q_M(1/t) as the full signed sum of the spanning-trace polynomials S_j. Apply the reconstruction proof's flag propagation to a source A_(b,h). Its contribution is A_(b,h) t^h times the signed Gaussian transform (equation (6) in that note), with m=R-b and B=b-2h:

    sum_(a=0)^min(B,m) (-1)^(m-a) G(m,a) u_(m-a)
                                  t^(m-a) L_(a,B)(t).

On reflection in degree R, the terms from t^a in L have degree b-h, while the terms from t^B have degree h+a<=b-h. Consequently every source contributes only to Q degrees <=d(E), proving (1).

For (2), put x=q^(-i), y=q^(-(R-i)), z=(1-x)(1-y); xy=q^(-R) is fixed. Divide a source t^h K_(R-2h,b-2h) by the full projective coefficient. The shifted projective ratio (equation (9) in the reconstruction note) is a constant times prod_(l=0)^(h-1)(1-q^l x)(1-q^l y). Each paired factor is affine in z. If B=b-2h=0, this is already the full ratio, of degree h=b-h. Otherwise multiply by the normalized kernel (equation (8) there), now evaluated at rank R-2h, index i-h. Its B-1 paired factors and last bracket are likewise affine in z, with x,y replaced by q^h x,q^h y. The resulting degree is <=h+B=b-h. The product zeros enforce the convention when i<h or i>R-h. This proves (2) by summation and the source bound. Finally h<=b/2 implies b<=2(b-h)<=2d(E). QED.

## 2. All-rank strict LC for blocking sets

Suppose E meets every projective line, equivalently d(E)<=1 (rank one is immediate). Let m be its number of missing points and a the number of ambient lines with exactly one surviving point. Only the sources A_(0,0)=1, A_(1,0)=m and A_(2,1)=-a can be nonzero. Thus, for R>=2,

    Y_M=P_R+m K_(R,1)-a t P_(R-2)
       =P_R-m(1+t)P_(R-1)+(m G(R-1,1)-a)t P_(R-2).         (4)

The same signed transform gives

    Q_M=u_R-m u_(R-1)
       + [m G(R-2,1)-a] u_(R-2) t.                         (5)

The rank-two coefficient of t is zero (there are no tangent lines in its spanning whole space, and G(0,1)=0). In all ranks the affine coefficient is nonnegative by the established ordinary inverse-KL positivity; thus Q is real-rooted if nonconstant, a complete theorem for this class, not the general inverse-KL conjecture.

Set z_i=(1-q^(-i))(1-q^(-(R-i))). Formula (2) here has the precise affine form

    f_i=Y_i/P_(R,i)
       =1-m q^(-(R-1)) + gamma [m G(R-1,1)/q-a] z_i,

where gamma=q^(-2R+3)/[(1-q^(-R))(1-q^(1-R))]>0. This follows directly by substituting the b=1 kernel and shifted projective ratio. Count missing point/line incidences:

    m G(R-1,1) = sum_(ambient lines L) |P(L) minus E| >= q a.

Each tangent line has q missing points, so the slope is nonnegative. The intercept f_0=|mu(M)|/u_R is positive because M is loopless and spanning. The sequence z_i=1+q^(-R)-q^(-i)-q^(-(R-i)) is discretely concave, symmetric, and nonnegative. Hence the normalized f_i are positive and discretely concave at every interior index. As in the [tangent-free proof](tangent-free-projective-lc-agent78.md), the full projective coefficient sequence is strictly log-concave; multiplying proves

    Y_i^2 > Y_(i-1) Y_(i+1)     (1<=i<R).

This covers all spanning complements of line-free missing sets, even with arbitrarily many tangent lines. It is not necessary to assume the tangent-free condition of the earlier theorem.

## 3. Top inverse KL of a tangent-free trace

If E is tangent-free, write E_b for its empty-space counts. In this case only the empty sources contribute. The full signed transform used in Section 1 gives, for 0<=k<R/2,

    Q_k(M) = E_k G(R-k-1,k)u_(R-2k)
          + sum_(b=k+1)^(R-k) (-1)^(b+k) E_b G(R-b,k)u_(R-b-k). (6)

Indeed in the transform for source b, the terms t^a in L contribute Q degree b, with partial Gaussian sum giving the first displayed term when b=k. The other terms t^b contribute Q degree a=k<b, giving exactly the indicated second sum. In odd rank R=2s-1 the top coefficient simplifies remarkably:

    Q_(s-1)(M) = E_(s-1)-E_s.                              (7)

This includes s=1. For affine geometry of rank 2s-1 (complement of a projective hyperplane), it is G(2s-2,s-1)-G(2s-2,s).

## 4. Positive normalized tail mixture for deficiency one

Assume now that every nonempty ambient trace has deficiency at most one. Every deficient nonempty T has span H of codimension one in T, and its trace is tangent-free in H: if a singleton line existed in H, adjoining a point of T outside H would produce a singleton 3-space of deficiency two. Thus (7) applies to every deficient odd-rank trace.

Use the tails T_b(i), first-hit flag masses d_b, and z_b of the tangent-free proof. In particular d_b=e_(b-1)-e_b with e_b=E_b/G(R,b), and T_b(i)=0 when b>min(i,R-i), T_1(i)=1 for 1<=i<R. Define

    xi_s = average over ambient 2s-spaces T of
           1_(rank trace=2s-1) [e_(s-1)(H)-e_s(H)],

where H is the span of a deficient trace, and the e-values inside brackets are computed within H. By (7), the deficiency source in the reconstruction is

    D_s=G(R,2s) G(2s-1,s-1) xi_s.

Put L_0=0 and, for 1<=s<=floor(R/2),

    L_s = q^(-s) xi_s / [(1-q^(-s))(1-q^(-2s))],
    kappa_s=q^s(1-q^(-s))^2.

The normalized shifted projective ratio, after cancellation of the Gaussian products, shows

    D_s [t^(i-s)]P_(R-2s) / [t^i]P_R = L_s z_i T_s(i).

Moreover z_i T_s(i)=z_s T_s(i)+kappa_s T_(s+1)(i), by the explicit product tail formula (including s=1). Subtract these corrections from the empty-source tail mixture to obtain

    f_i = sum_(b=1)^floor(R/2) c_b T_b(i)        (1<=i<R),   (8)
    c_b = d_b - z_b L_b - kappa_(b-1)L_(b-1).               (9)

**Claim: every c_b>=0.** We prove this with two disjoint first-hit flag events. For b=1 the term with b-1 is zero. For b>=2 sample a uniform flag A<B<T of dimensions b-1,b,2b-2. Conditional on T deficient with span H, a first hit at B with B deficient occurs exactly when A is not contained in H, A intersect H is empty, and B intersect H is nonempty. The tangent-free property makes this intersection span B intersect H. The probability of A outside H is q^(b-1)/(q^(b-1)+1); the intersections then form a uniform flag of dimensions b-2,b-1 in H. Consequently kappa_(b-1)L_(b-1) is precisely the probability of this event with T deficient, and is bounded above by the probability of first hit at a deficient B.

For the other term, sample A<B<T of dimensions b-1,b,2b. Conditional on T deficient with span H, B spans and is a first hit exactly when B is contained in H, A empty and B nonempty. The probability of B contained in H is 1/(q^b+1), with uniform internal flag. Thus the probability p of first hit at spanning B and deficient T equals xi_b/(q^b+1), and

    z_b L_b = p (1-q^(b-R))/(1-q^(-b)).                    (10)

Fix any spanning B of dimension b. Project E outside B onto V/B, a spanning point set in dimension N=R-b. This is a blocking set: an empty quotient line would lift to a (b+2)-space of rank b, contradicting nonempty deficiency <=1. In a blocking set any nonspanning b-space has rank b-1 (including rank zero when b=1), and all its deficient trace points form the entire spanning hyperplane, since a missing point there would extend outside it to an empty line.

Let D,F count its deficient and spanning b-spaces. If N=b, the top quotient spans and D=0. Otherwise consider every spanning (b-1)-space H' in this quotient. The projected point set modulo H' is again blocking (lift an empty line and choose a complement to H'). In dimension N-b+1 a blocking set has at most q^(N-b) missing points: fix a missing point, count the projective lines through it, and note that each contains a survivor and these survivors are distinct. Its missing-to-present ratio is therefore at most (q-1)/(1-q^(-(N-b))). Missing projected points correspond to deficient b-spaces containing H', present ones to spanning b-spaces. Summing over H' counts every deficient b-space once (unique span) and each spanning one at most G(b,1) times. Hence

    D/F <= (q^b-1)/(1-q^(2b-R)),
    D/(D+F) <= (1-q^(-b))/(1-q^(b-R)).

This bound applies to the conditional probability of deficient T for any fixed spanning B; conditioning also on A does not alter the uniform distribution of T above B. By (10), z_b L_b is bounded by the probability of first hit at a spanning B. The two bounds use disjoint types of B, and their probabilities sum to d_b. Equation (9) therefore gives c_b>=0.

Consequently (8) is a positive mixture of symmetric tails nondecreasing to the middle. It proves projective-normalized unimodality **on the interior degrees** 1,...,R-1 for all deficiency-one restrictions, not just tangent-free ones. This argument does not prove a ratio bound between consecutive adjusted masses c_b, nor the endpoint normalized concavity. Full ordinary LC for deficiency-one traces is still a research question. The blocking-set LC theorem in Section 2 is complete and independent of that missing step.

## 5. Checks and scope

The [exact checker](../sims/ambient_degree78.py) directly computes the full inverse-KL and inverse-Z polynomials from the actual flat lattice, checks the degree and locality bounds and the divided differences of the normalized grid, verifies the explicit blocking-set formula and strict LC, and independently checks the top-Q identity and nonnegative adjusted tail representation. Local exhaustive binary dimensions 3 and 4 and ternary dimension 3 plus seeded binary dimension 5 and ternary dimension 4 samples: 39,701 spanning restrictions for degree/locality, 7,547 blocking-set strict-LC cases and 27,969 deficiency-one mixtures. (Each reported count is a count of the stated finite tests, not an all-rank enumeration.) The proofs are analytic. Priority comparison with Badalov's projective chart locality for inverse KL (arXiv:2609.13417) and independent review remain necessary. No general original solution count increment.
