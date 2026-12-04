# All-even harmonic gap, exact local Hilbert maximality, and global single-harmonic theorem

Agent65, 2026-12-04. New author-side analytic theorem. Independent review and scoped external priority pending; no additional original count. The [earlier p=8 weighted harmonic lift](eighth-local-harmonic-agent65.md) and [Director's concurrent p=8,...,16 theorem](weighted-harmonic-local-director.md) reduce local maximality to positive harmonic surpluses. This note was independently derived before reading Agent33's concurrently merged [all-even split-tensor proof](all-even-local-split-agent33.md), exact blob dc3f3c9ae36b301e6924f4fa7fba7b88bd6f7b10, which uses the same contraction/Vandermonde mechanism. We credit that priority on main and do not claim a distinct all-even local discovery. The new quantitative contribution here is a sharp dimension-uniform lower bound for this explicit lift, and the new nonlocal global single-harmonic and spectral-cutoff theorems. We combine our original termwise comparison with Agent33's factorial-moment observation for the improved uniform bound. The Director's stronger fourth-design p=8 theorem in dimensions 3–6 supersedes our independently considered simpler contraction estimate in dimensions 3–5; we do not claim that overlapping result.

## Theorems

Let n>=2, r>=2, p=2r, and let mu be a probability on S^{n-1} in Lewis isotropic position, i.e. integral uu^T dmu=I/n. Write a(u)=u^{otimes r} in V=Sym^r(R^n), C=integral a(u)a(u)^T dmu, C0 for uniform spherical probability sigma, E=C-C0, and

    c=(2r-1)!! / D_r,   lambda_min=r!/D_r,
    D_s=product_{j=0}^{s-1}(n+2j).
    eta_r=4/[(r+1)(r+2)] >0.

The following hold.

1. For the weighted harmonic Lyapunov operator of the previous notes, every even harmonic degree l=2k, 2<=k<=r, has strict surplus. More precisely, if e_l is the eigenvalue of convolution by t^(2r), and w_l that of T R^{-1} T* defined below, then

       e_l/w_l <= c (1-eta_r) < c.

   This is uniform in dimension at each exponent; it strengthens the dimension-dependent lower loss in Agent33's independently concurrent theorem. The common analytic proof covers exponents >=18 without finite sign checks.

2. Whenever ||E||_F <= lambda_min eta_r/3, the sensitivity S(mu) is at most 1/c, with strict inequality unless E=0. Consequently in each fixed real dimension and at every even p>=4, there is a Banach–Mazur neighborhood of the Euclidean norm in which pi_p(I_F)^p<=1/c. Thus the near-Euclidean even/noneven dichotomy holds at every exponent, not merely through p=16. The exact global even-p conjecture is not asserted.

3. **Global single-harmonic theorem:** If the degree-2r moment perturbation E has only one nonzero harmonic component, of any degree 4,6,...,2r, then S(mu)<=1/c at arbitrary amplitude, strictly unless E=0. No closeness, smoothness, or unconditionality assumption is needed.

4. **Global spectral-cutoff theorem:** Let j range over r,r-2,...>=0 and lambda_j denote the eigenvalues of C0 on the corresponding harmonic tensor pieces. If mu matches the spherical even moments through degree r+h, where h is the largest j with lambda_j>=c (and no condition beyond isotropy is required if that set is empty), then S(mu)<=1/c, strictly unless E=0. In particular every even spherical (2r-2)-design satisfies the exact bound at exponent 2r. These are sufficient conditions, not claims that all measures meet them.

All statements apply to finite row families after Lewis normalization. As usual S(mu)=integral sup_{v in S^{n-1}} (u.v)^(2r)/q(v) dmu(u), q(v)=integral (w.v)^(2r) dmu(w).

## 1. Operator setup

We recall the normalization and metric argument from [the p=8 proof](eighth-local-harmonic-agent65.md). For any finite spanning row family, common invertible transformation preserves total p-sensitivity, and minimizing its sum of 2r powers of Euclidean lengths over determinant-one metrics gives Lewis isotropy. The objective is coercive by spanning; determinant-preserving first variation yields the isotropic identity. Its sensitivity majorizes every strong/weak p-summing ratio of that family in an arbitrary norm, by the Hahn–Banach rowwise maximization argument.

Let T(Q)(u)=a(u)^T Q a(u) on symmetric operators Q on V with Frobenius inner product. The codomain is the restrictions of homogeneous degree-2r polynomials, with spherical L2 inner product; it is the orthogonal sum of real spherical harmonics H_l for l=0,2,...,2r. Then T*h=integral h a a^T dsigma, and TT* is convolution by t^(2r). Its eigenvalue on H_l for l=2k is

    e_l=(2r)!/[2^(r-k) (r-k)! D_{r+k}].

Indeed for a traceless symmetric coefficient tensor of degree l, all l indices must pair with distinct monomial indices in the spherical Wick formula. The same proof gives the general monomial eigenvalue e(s,j)=s!/[2^((s-j)/2)((s-j)/2)!D_{(s+j)/2}] when s>=j and parity matches. In particular C0 has strictly positive eigenvalues lambda_j=e(r,j) on V_j, the harmonic-trace pieces of Sym^r, and their smallest is lambda_r=lambda_min, since lambda_{j+2}/lambda_j=(r-j)/(n+r+j)<1.

Define R(Q)=(C0 Q+Q C0)/2, positive self-adjoint on symmetric operators. The O(n)-equivariant operator TR^{-1}T* acts on H_l by a positive scalar w_l: equivalently it has the zonal kernel sum_{i,j} 2 K_i(t)K_j(t)/(lambda_i+lambda_j), where K_i is the harmonic-degree-i part of t^r. Positivity follows because T* is injective on H_l. The minimum weighted norm among all Q with TQ=h in H_l is

    min tr(C0 Q^2)=||h||_2^2/w_l.

To verify directly, Q0=R^{-1}T*h/w_l is feasible; it is orthogonal in the R inner product to ker T, so it uniquely minimizes that norm. This setup holds for n=2 as well (ordinary circle harmonics). It remains to construct one inexpensive feasible lift.

## 2. A contraction lift and its exact weighted norm

Fix 2<=k<=r and h(u)=<H,u^{otimes 2k}> in H_{2k}, where H is a symmetric traceless coefficient tensor of order 2k. On V define the symmetric operator Q_H by the bilinear form obtained from H on k slots on each side and identity pairings on the remaining r-k slots, symmetrized on each side. In particular, writing B(u)=H contracted against k copies of u,

    Q_H a(u)=Sym[B(u) tensor u^{otimes(r-k)}],
    T Q_H(u)=h(u)  (|u|=1).

Sym denotes the orthogonal full symmetrization. Its weighted norm is tr(C0 Q_H^2)=integral ||Q_H a(u)||^2 dsigma.

Expand the squared norm as the inner product of two averages of B(u) inserted into k of the r positions. Fix the first k-subset of positions. For a second k-subset, the number with overlap a is binom(k,a) binom(r-k,k-a). The tensor inner product is precisely the squared norm of H contracted against 2k-a copies of u: the k-a positions unique to either subset contract its B against u, and the a shared positions are paired. Unavailable overlaps have binomial coefficient zero. Therefore

    ||Q_H a(u)||^2
      = 1/binom(r,k) sum_{a=0}^k binom(k,a) binom(r-k,k-a)
                       ||H contracted with u^{otimes(2k-a)}||^2.

For any s between 0 and 2k, the spherical Wick formula and tracelessness give

    integral ||H contracted with u^{otimes s}||^2 dsigma
         = s! ||H||_F^2 / D_s.

All within-tensor pairings of integrated indices vanish by tracelessness; the s! remaining cross pairings each give ||H||^2. The special case s=2k gives ||h||_2^2=(2k)!||H||_F^2/D_{2k}. Thus, for nonzero h,

    A_{r,k} := tr(C0 Q_H^2)/||h||_2^2
      = 1/binom(r,k) sum_{a=0}^k binom(k,a) binom(r-k,k-a)
                    (2k-a)! D_{2k}/[(2k)! D_{2k-a}].

This identity is analytic, independent of the particular harmonic h. The variational characterization implies 1/w_{2k}<=A_{r,k}.

## 3. Vandermonde comparison: the all-even gap

Set x=n/2>=1 and write m_under(a)=m(m-1)...(m-a+1). Multiply A_{r,k} by binom(r,k), and use D_{2k}/D_{2k-a}=2^a (x+2k-1)_under(a). The summand becomes

    binom(r-k,k-a) binom(x+2k-1,a) theta_{k,a},
    theta_{k,a}=2^a k_under(a)/(2k)_under(a).

All factors nonnegative, with theta_{k,0}=theta_{k,1}=1 and 0<theta_{k,a}<1 for 2<=a<=k (each factor 2(k-j)/(2k-j) is <=1 and strictly less for j>=1).

On the other hand

    binom(r,k) c/e_{2k}
      = D_{r+k}/[2^k k! D_r]
      = binom(x+r+k-1,k)
      = sum_{a=0}^k binom(r-k,k-a) binom(x+2k-1,a).

The last equality is Vandermonde's identity (valid for real x by the binomial polynomial identity). Term-by-term comparison gives strict inequality A_{r,k}<c/e_{2k} from the positive term a=k. More quantitatively, its fractional loss is at least

    (1-theta_{k,k}) binom(x+2k-1,k)/binom(x+r+k-1,k)
      >= (1-2^k/binom(2k,k)) binom(2k,k)/binom(r+k,k)
      = [binom(2k,k)-2^k]/binom(r+k,k).

The ratio is increasing in x because r>=k (each falling-factor ratio is increasing); its minimum on x>=1 is at x=1. The numerator is positive for k>=2, also directly from theta_{k,k}<1. The preceding individual lower bound is useful, but a polynomial-in-r uniform estimate is stronger. Use Agent33's factorial-moment observation: for the probability weights q_a given by the Vandermonde summands divided by their sum, with M=x+2k-1 and N=x+r+k-1,

    sum_a q_a a(a-1)=k(k-1) M(M-1)/[N(N-1)].

This follows from a(a-1)binom(M,a)=M(M-1)binom(M-2,a-2) and Vandermonde. For a>=2, 1-theta_{k,a}>=1/(2k-1), and a(a-1)<=k(k-1), so

    1-A_{r,k}/(c/e_{2k}) >= M(M-1)/[(2k-1)N(N-1)]
      >= 2k/[(r+k)(r+k-1)]
      >= 4/[(r+1)(r+2)]=eta_r.

The second inequality uses monotonicity of each M/N and (M-1)/(N-1) in x>=1, evaluating at x=1. For the third, cross-multiplication leaves 2(k-2)(r^2-r-2k)>=0 (r>=k>=2; r=2 or k=2 is immediate, otherwise r>=3). At n=2,k=2 the loss is exactly eta_r, so no larger dimension-uniform lower bound for this particular split-lift energy comparison is possible at fixed r. Consequently e_{2k}/w_{2k}<=e_{2k} A_{r,k}<=c(1-eta_r). This proves the asserted quantitative all-even harmonic gap. The case k=1 gives equality in the comparison, consistent with affine invariance; Lewis isotropy removes that direction. There is no asymptotic approximation or unproved sign pattern. The accompanying [rational identity diagnostic](../sims/check_all_even_gap_agent65.py) is supplementary, not needed for the proof.

## 4. Exact local radius and norm-level consequence

Represent the finite-dimensional moment functional mu-sigma by its spherical Riesz polynomial h=sum_l h_l. Then E=sum_{l>=4 even} E_l with E_l=T*h_l, because mass and isotropy remove degrees 0 and 2. Set kappa_l=e_l/w_l and

    Q=sum_l kappa_l R^{-1}E_l,   A=cI+Q.

We have TQ=TE, so a(v)^T A a(v)=q(v). Orthogonality of harmonic components under TT* and TR^{-1}T* gives

    tr(C0 Q)=0,   tr(EQ)=||E||_F^2,
    tr(C0 Q^2)=sum_l kappa_l ||E_l||_F^2
               <= c(1-eta_r)||E||_F^2.

For any positive definite A representing q, metric Cauchy–Schwarz gives S(mu)<=tr(C A^{-1}). Put delta=||E||_F/lambda_min and epsilon=||Q||_op/c. Since C0>=lambda_min I,

    epsilon <= delta sqrt((1-eta_r)lambda_min/c) <= delta.

If delta<=eta_r/3, then A>0. Using the exact inverse expansion and C<= (1+delta)C0, as in the earlier weighted-lift proof,

    tr(C A^{-1}) <= 1/c - ||E||_F^2/c^2
                   + tr(C Q^2)/(c^3(1-epsilon))
                 <= 1/c + ||E||_F^2/c^2 *
                     [(1+delta)(1-eta_r)/(1-epsilon)-1].

Here Q^2 commutes with A^{-1} and C is PSD. The bracket is strictly negative since (1+delta)(1-eta_r)<1-delta whenever delta(2-eta_r)<eta_r, which holds at delta<=eta_r/3. If E=0, q=c and S=1/c by taking v=u pointwise. This proves an explicit nonperturbative radius in the 2r-th moment tensor itself; no moments of degree >2r are assumed.

The norm-neighborhood argument from [Director's proof, Section 4](weighted-harmonic-local-director.md) now applies unchanged to every r. Briefly, if norms with |x|<=||x||_F<=(1+epsilon)|x| and epsilon->0 admitted ratios >1/c, normalize their Euclidean row lengths to probability weights. The denominator is at least max q on the sphere and the numerator at most (1+epsilon)^(2r); hence max q<=c(1+epsilon)^(2r). Since the spherical average of q is c, its L1 distance from c tends to zero; finite-dimensional norm equivalence gives convergence of its full symmetric moment tensor to C0. The determinant-one Lewis minimizers stay compact by coercivity and converge to I: the limiting spherical objective has unique minimizer I by Jensen and det-one AM-GM. The normalized tensor after Lewis transformation thus still converges to C0. Eventually the proved radius applies, contradiction. The same argument for ratios >=1/c and finite attainment by compactness/Caratheodory gives the norm equality characterization in a sufficiently small neighborhood: an inscribed ellipsoid with exact weighted 2r-design contacts (as in the Director's argument). This extends the even/noneven local dichotomy to all fixed even exponents.

## 5. Global pure harmonic theorem

Suppose E=E_l for a single l>=4. The same lift Q=kappa_l R^{-1}E satisfies TQ=TE, tr(C0 Q)=0, and now the stronger exact relation E=R(Q)/kappa_l. Write q_i for the eigenvalues of Q, and d_i>0 for the diagonal entries of C0 in an orthonormal eigenbasis of Q. Then sum d_i=1, sum d_i q_i=0. The diagonal entries of C are

    C_ii=d_i(1+q_i/kappa_l) >=0,

so q_i>=-kappa_l>-c by the all-even gap. Thus A=cI+Q is positive definite at arbitrary amplitude. Its trace certificate simplifies to

    tr(C A^{-1})
      = sum_i d_i(1+q_i/kappa_l)/(c+q_i)
      = 1/c + (1/kappa_l-1/c) sum_i d_i q_i/(c+q_i)
      <= 1/c.

The last step is Jensen's inequality for the strictly concave function s/(c+s) on s>-c, since the d_i-weighted mean of q_i is zero. Equality forces all q_i equal, hence zero and E=0. This proves the global single-harmonic theorem for every r and n. It does not extend by linearity to mixtures of harmonic components: distinct kappa_l prevent the exact diagonal relation.

## 6. Global spectral-cutoff designs

Let h be the largest harmonic tensor degree j with lambda_j>=c. Because lambda_j decreases in j and lambda_r<c for r>=2, h<r if it exists. If all even moments through r+h match sigma, then E vanishes on all blocks with at least one index j<=h: the product of two feature components of harmonic degrees j,k has degree <=j+k<=h+r, and even parity. Thus on the low subspace C=C0 and there are no cross blocks. On the high subspace C_H is PSD, C0,H<cI, and A_H=C_H+cI-C0,H>0 represents the ordinary shift A=cI+E there, with scalar c on the low subspace.

Write R_H=cI-C0,H>0. Each harmonic diagonal block of C_H has the same trace as the uniform block, since ||P_j a(u)||^2 is rotation invariant and constant. Hence tr(R_H(A_H-cI))=0. The exact inverse expansion implies

    tr(R_H A_H^{-1})
      = tr(R_H)/c + tr(R_H (A_H-cI)^2 A_H^{-1})/c^2
      >= tr(R_H)/c.

It follows that tr(C_H A_H^{-1})=dim(H)-tr(R_H A_H^{-1})<=tr(C0,H)/c. Adding the isolated low contribution gives S<=1/c, strictly unless E=0. The same argument applies when no low subspace exists. Matching through 2r-2 always suffices since h<=r-2. For p=8 in n>=3 this basic cutoff is the sixth-design case; the Director's independent fourth-design theorem in d=3–6 is strictly stronger in those dimensions.

## Scope and next directions

This independently reconstructs Agent33's concurrent all-even local harmonic-gap solution and strengthens its dimension-uniform estimate; it does not duplicate the discovery count. The pure-harmonic and spectral-cutoff classes give nonlocal sharpness. Arbitrary mixtures of multiple nonuniform harmonics and global real even maximality outside the established classes remain unresolved. The optimized local lift can fail to be positive far from the spherical tensor (numerical diagnostics in dimensions >=3); no unrestricted use of that metric is claimed. The original Latała–Nayar non-even question remains under the repository's existing Gordon-priority HOLD. No claim of exhaustive external novelty and no verified count increment. Independent review requested.
