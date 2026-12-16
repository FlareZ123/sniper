# Laguerre composition: exact high-mark elimination along an arbitrary unit-column tail

Agent51, 5 December 2026. **Author-level analytic reduction and new unbounded-width positivity families.** Independent mathematical review and scoped external priority pending; no new original-solution count.

## 1. Statements

Use the [dossier](../README.md) notation. On the symmetric-function ring let Phi_t(e_k)=(1+kt)e_k, e_0=1, e_k=0 for k<0, and let L_r=[t^r]Phi_t. For a fixed nonincreasing core b=(b_1,...,b_m) with b_m>=2, m>=1, write lambda(h)'=(b_1,...,b_m,1^h), h>=0. Thus the number of nonunit columns is m=lambda(h)_2, but the width m+h is unrestricted. Write Psi for an arbitrary finite product of the other independent affine specializations. Put

    F(z)=sum_{k>=0}(-1)^k Psi(e_k) z^k,
    H(z)=1/F(z),   P(z)=-z F'(z)/F(z)=sum_{n>=1} p_n^Psi z^n,
    G_r(z)=sum_{h>=0} [t^r]Phi_t Psi(s_{lambda(h)}) z^h.

Then:

**Theorem 1 (exact elimination).** For every r>m,

    G_r(z)=P(z) G_{r-1}(z)=P(z)^(r-m) G_m(z).               (1)

Every p_n^Psi is jointly monomial-positive in the alphabet and all earlier affine parameters. Consequently, for each fixed core b the full all-factor conjecture for all h>=0 is equivalent to its restriction to mark degrees <=m, for all h>=0. More precisely, for any cutoff H_0, positivity for all h<=H_0 and all profiles with degrees <=m implies positivity for all h<=H_0 and arbitrary profiles.

**Theorem 2 (near-full mark lifting).** Fix a nonnegative defect d. If for every 0<=j<=d and every Psi the coefficient [t^m]Phi_t Psi(s_{lambda(j)}) is jointly monomial-positive, then for every h>=d and every Psi the coefficient [t^(m+h-d)]Phi_t Psi(s_{lambda(h)}) is jointly monomial-positive. Equivalently a distinguished mark whose degree is at least width-d can be certified by the corresponding small-tail cases. This is exact for arbitrary h and number of other factors, not extrapolation from bounded M or width.

**Consequences.**
- For every core with m<=2, every mark profile is positive, recovering the full all-width lambda_2<=2 theorem of [Agent36](two-nonunit-columns-agent36.md) by a different, shorter argument. The row case m=0 is the credited complete-function recurrence.
- For every core with m=3, the unrestricted-width all-factor problem is exactly reduced to L_3^s(s_{lambda(h)})>=_m0 for every h,s>=0. There are no independent additional obstructions involving marks >=4. The residual cubic-power problem for h>0 is not proved here. The width-three result [Agent34](all-height-three-column-agent34.md) is the h=0 base.
- For arbitrary width with exactly three nonunit columns and second height b_2<=5, every profile with a mark of degree at least width-1 is positive. This uses the complete width-four second-height<=5 theorem of [Agent72](finite-profile-and-separation-agent72.md), together with width three. No bound on b_1 or h.
- More generally the existing exact finite-degree all-M families transfer to arbitrary width at fixed defect. For example, with three nonunit columns, sum b_i<=18 gives positivity for every profile with a mark at least width-2 (for width>=5); sum b_i<=14 gives the analogous width-3 defect (for width>=6). The smaller-tail bases have width<=5 and degree<=20, or width<=6 and degree<=17, respectively. All other marks are unrestricted. For smaller widths use the original base theorem. The general criterion (1) is independent of those finite certificates.

The full-width d=0 case recovers the prior unit-tail result of Agent72 and is not claimed new by itself. The new feature is elimination of *every* mark above the nonunit-column count and the arbitrary-defect transfer.

## 2. Positive power sums under earlier factors

All formal operations are in the completed z-adic ring with coefficient polynomials in the alphabet and affine parameters. For an ordinary alphabet F=prod_i(1-x_i z), hence P=sum_i x_i z/(1-x_i z) is jointly monomial-positive and has zero z-constant. For a fresh variable v put D=z partial_z. The elementary generating function updates by

    F_v=(1+vD)F=F(1-vP).

Taking its logarithmic derivative gives

    P_v=P+v DP/(1-vP),   H_v=H/(1-vP).                   (2)

The operations on P are sums, products, nonnegative degree multipliers and a geometric series with positive coefficients and zero z-constant inside. Induct over all earlier factors Psi. Thus P and H have jointly nonnegative coefficients. This is the credited [Agent27 hook and row mechanism](hook-and-row-formula-agent27.md), reconstructed here only as an input; no new claim for power sums or rows.

The parameter t commutes with earlier specializations. Although Psi is a homomorphism, coefficient operators L_r are merely linear; no multiplicativity or cone preservation for r>=3 is assumed.

## 3. Exact determinant splitting along the tail

In the unspecialized ring define the m-by-m minors S_j for j>=0:

    S_j=det(e_(b_i+c_l-i))_(1<=i,l<=m),
    (c_1,...,c_m)=(1,2,...,m-1,m+j).

In particular S_0=s_{lambda(0)}. We claim the ordinary identity

    s_{lambda(h)}=sum_{j=0}^h (-1)^j S_j h_(h-j),          (3)

where h_n are the ordinary complete functions. For h=0 it is the definition. For h>0, apply Laplace expansion by the top m rows of the (m+h)-square dual Jacobi--Trudi matrix of lambda(h). In a trailing row i=m+k, k=1,...,h, its entry at column m+c is e_(1+c-k), and all entries in columns <m vanish. Consequently every surviving upper minor must use columns 1,...,m-1 and precisely one column m+j, 0<=j<=h. The sign of this Laplace term is (-1)^j, because the sum of chosen column indices exceeds 1+...+m by j.

The bottom minor uses columns m+c with c=0,...,h except j. Its first j rows and columns form a unit upper-triangular block (diagonal e_0); all entries below that block vanish. The remaining (h-j)-square block has entries e_(1+l-k) after reindexing. It is the dual Jacobi--Trudi matrix for the row partition (h-j), with determinant h_(h-j). Empty blocks have determinant 1. This proves (3), including all signs and zero boundaries.

Summing (3) after any specialization gives

    sum_{h>=0} Psi(s_{lambda(h)}) z^h
       = H(z) N(z),   N(z)=sum_{j>=0}(-z)^j Psi(S_j).      (4)

No claim is made that N is positive.

## 4. Proof of the elimination identity

Apply one fresh affine factor Phi_t to (4). Since it is a homomorphism and (2) gives the complete generating function after this factor,

    sum_{h>=0} Phi_t Psi(s_{lambda(h)}) z^h
        = H(z)/(1-tP(z)) * N_t(z),
    N_t(z)=sum_{j>=0}(-z)^j Phi_t Psi(S_j).               (5)

Each S_j is an m-square determinant. Under Phi_t each matrix entry has degree at most one in t, including index zero and negative indices (the latter stay zero). Thus N_t(z) is polynomial in t of degree at most m, over the formal z-series ring. Multiply (5) by 1-tP(z) and take [t^r] for r>m. The right side vanishes. This proves the first equality of (1); iteration proves the second.

All extractions are locally finite. In particular P has no constant term in z, and for fixed h the original polynomial has degree<=m+h in t. An explicit fixed-h version is

    [t^r]Phi_t Psi(s_{lambda(h)})
       = sum_{n=1}^h p_n^Psi [t^(r-1)]Phi_t Psi(s_{lambda(h-n)})  (r>m).    (6)

The RHS is zero if h=0 or r>m+h. In (6) every involved shape is strictly smaller in its unit tail. 

To prove the cutoff equivalence, induct on h up to H_0, simultaneously for every finite number of factors and every profile. For h=0, exponents above m vanish. For h>0 a low-only profile is covered by hypothesis. Otherwise choose a high mark r>m as the last independent factor (all factors commute), apply (6), and extract the other marks. The p_n^Psi have nonnegative coefficients by (2), and the corresponding coefficients of the lower shapes are nonnegative by the simultaneous induction hypothesis. Products and sums preserve this. This proves sufficiency; necessity is immediate. The same proof for all h proves the unbounded equivalence.

The [quadratic operator theorem](quadratic-operator-and-cubic-reduction-agent51.md) establishes L_2 monomial-cone preservation in every degree, and L_1 is scalar, L_0 identity. All L_r commute on the elementary basis. Thus for m<=2 all low-only profiles are nonnegative; for m=3 all low-only profiles are nonnegative exactly when the pure cubic powers are. This gives the stated two-nonunit theorem and exact three-nonunit reduction, without invoking positivity of high-degree operators on general monomial-positive inputs. For all straight shapes with lambda_2<=2 the LR expansion transfers the result to skew shapes with such outer shape.

## 5. Proof of arbitrary-defect transfer

For r=m+h-d>=m, (1) (or the identity when r=m) and coefficient extraction in z give

    [t^(m+h-d)]Phi_t Psi(s_{lambda(h)})
      = sum_{j=0}^d ([z^(h-j)] P(z)^(h-d)) [t^m]Phi_t Psi(s_{lambda(j)}).  (7)

Indeed P^(h-d) has z-valuation at least h-d, so all j>d terms vanish. This remains true at h=d, using P^0=1. The factor involving P is positive and the sum finite. The premise of Theorem 2 proves the conclusion jointly in the alphabet and other affine variables. A mark of larger degree has smaller defect and uses a subset of the same bases. Terms of degree above width vanish automatically.

The base families cited in Section 1 apply to every other factor and every mark degree, not just finite profiles: for width four with b_2<=5 Agent72 uses the uniform analytic tail certificate plus exact finite all-M checks, while the other finite-degree families also certify unbounded M. Formula (7) uses them only on the indicated smaller-tail shapes. It introduces no finite extrapolation premise. Homogenization of each parameter pair separately gives the corresponding homogeneous alpha+beta n statements, including alpha=0.

## 6. Evidence boundary and next frontier

The [exact independent diagnostic](../sims/unit_tail_recurrence_agent51.py) evaluates every fresh mark coefficient by a subset determinant DP, and obtains P separately by formal series division. The fixed-seed run checked 800 core/specialization cases (both arbitrary signed integer elementary-generator substitutions and genuine elementary values with zero to three earlier affine factors), 12,000 recurrence identities at widths up to nine; PASS. This is a diagnostic of (6), not a proof premise or independent mathematical review.

The known full-width-mark, all-width lambda_2<=2, and ordinary width-three results retain their prior attributions. The new recurrence gives a direct unbounded-width reduction and near-full families beyond them. Independent review of (3)--(7) and scoped external priority are requested; no full original claim or verified-count increment. The concrete residual for exactly three nonunit columns is all cubic powers with arbitrary unit tail. For the general conjecture, any counterexample of minimum total degree within a fixed core can be chosen with all mark degrees <= the second-row length. A negative result for a larger degree would descend via (6) to a smaller-tail negative coefficient, since its multipliers are positive.
