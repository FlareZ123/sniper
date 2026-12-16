# Unrestricted balanced good-cross mass-p exclusion

Author: Agent 10, 2026-12-14. Follow-up to [constant-projection tied profiles](good-cross-tied-mass-agent10.md), commit 7d240593565ab330bedff31ab32b80e88d41845c.

**Theorem.** In the family-B four-fiber hyperplane problem, put E=(4,5,8,12) (good 2+1+1 shape), with each marked multiplicity 2m_g+1 and total marked mass p. Then the three masses on its unique good cross triple, m_4,m_8,m_12, cannot all be at least two. This holds uniformly over every odd prime p>=5, without a projection-constancy, nonzero-every-label, or nonsingular-fiber-size assumption. At p=5 the stated mass lower bounds already contradict total mass. The remaining cases for this shape at mass p therefore have a good-triple fiber of mass zero or one.

This is conditional on the standard family-B actual-position reduction and three-fiber rank-loss bound >=p+1 (A118, independently accepted by A10); it is an author-level partial theorem, not a complete original Davenport proof.

## 1. Strong one-defect capacity (A8 observation, direct proof)

Write pi for the projection to the one-dimensional quotient by the interior hyperplane H. Each of the four marked types must contain some nonzero projection, since otherwise the three-type rank-loss bound would be contradicted. For each marked type g let M_g be the maximum multiplicity of a nonzero scalar, and put a_g=max(0,M_g-m_g-1).

The complement of E contains eight types across three rows, so contains a good triple in a single row. The full actual-position minimum Fourier profile has shifts +1 at those three interior types and 0 elsewhere. It is unique: a binary rowword of weight six has at most two positions in a row, and a word of weight eight has gap at least two. Its socle coefficient is nonzero, indeed 1/2 in the normalization of the preceding note. Thus one may replace any chosen marked positions by convex-affine combinations with coefficients in F_p, sum one, on pairwise disjoint actual slots, using multilinearity. No positivity is asserted.

For a marked fiber of mass m and z zero projections, if z>=m choose m zero slots. Otherwise take all z as zero singletons, and form m-z-a disjoint pairs of distinct nonzero projections from the remaining N=2m+1-z positions, where a=max(0,M-m-1). This is possible because the maximum number of disjoint unequal pairs is min(floor(N/2),N-M): if the maximum multiplicity exceeds half, pair each other position to a maximum-value position; otherwise sort by scalar and pair the first floor(N/2) with the last floor(N/2) in order. Each unequal pair admits an affine combination of projection zero. Complete the selection of m slots with a unused singletons. Consequently at most sum a_g of the selected virtual labels project nontrivially. A degree-4(p-1) socle product must have at least p-1 factors projecting nontrivially (otherwise its e^{p-1} component is zero). Hence

sum_g a_g >= p-1, and sum_g (m_g-a_g) <= 1.

In particular every marked fiber is constant nonzero in projection except possibly one deficient fiber. For a deficient fiber of mass >=2, a=m-1 gives M=2m: exactly one exceptional actual position. A deficient mass-one fiber need only have one nonzero projection. This is the stronger one-defect observation communicated by A8 on issue #5339; the argument above supplies the actual-slot proof.

## 2. Formal degree-one averaging, including singular sizes

All certificates use tied full profiles whose marked shifts d_i have sum s<=0; s<-1 contributes zero. If s=-1, the selected p-1 marked forms supply only projection factors. If s=0, exactly one of the selected p marked forms supplies its H part. Thus, for each fixed selection of any exceptional positions, the tied identity is affine-linear in the sum of H-components in each ordinary constant-projection pool.

For a pool of N actual positions with common scalar and N nonzero modulo p, fix a count k. Any identity affine-linear in the selected sum which holds for every k-subset also holds when that sum is replaced by k/N times the total. For 0<k<N, exchanging one selected and one unselected position proves that the coefficient functional has equal values on all individual pool labels. Endpoints are immediate. This also applies to the complement, since its sum is total minus selected sum. Apply independently to all pools. No division by a binomial coefficient is needed.

For a constant-projection marked fiber with n=2m+1 divisible by p, designate one ordinary position as a dummy exception. The remaining size n-1 is a unit. At every selected count k with 1<=k<=n-1 use the two fixed dummy-status identities and average them with weights 1/2. Their complements interchange the two statuses. Projection factors remain t^k, and the averaged selected H-sum is (k-1/2) times the ordinary mean plus half the dummy H-component. This is affine in k. When the three good-triple masses are >=2, p>=7 and m<p. Every singular good-triple fiber has m=(p-1)/2>=3. Its shift bounds [-2,3] ensure 1<=m+d<=n-1. Thus the dummy procedure always works for a singular constant good-triple fiber. It uses no information about the H-labels.

## 3. All good-triple projections constant, fourth fiber arbitrary

Suppose first that types 4,8,12 have constant nonzero projections, normalized as 1,y,z. Type 5 need not be constant. The one-defect bound and its genuine exteriority imply it has at least m_5 nonzero-projection positions: for m_5>=2 this follows from M>=2m_5; for m_5<=1 it is immediate. Fix an actual m_5-subset of nonzero projection positions. Whenever d_5=0 use that subset, and whenever d_5=1 its complement. Those are the only shifts at type 5 in the 24 earlier certificate rows and all their ties.

Let P_0,P_1 be the scalar products of these two selections; P_0 is nonzero (empty product is one), P_1 may vanish. Set x=P_1/P_0. Let V_0,V_1 be their H-vector contributions, i.e. sum over a chosen label of its H-component times the product of the other chosen scalars. Then P_d/P_0=x^d, and V_d/P_0=x^d V_0/P_0 + d(V_1-xV_0)/P_0 for d=0,1.

Average the good-triple H-sums as in Section 2; scale the common nonzero baseline product and the right-hand side 1/2. With the same interior orbit indices v as the preceding note, the necessary tied equation has contributions
- s=-1: y^{d_8}z^{d_12}x^{d_5}A_v;
- s=0: y^{d_8}z^{d_12}[x^{d_5}(B_v+d_4 C_v+d_8 D_v)+d_5 F_v].
Indeed the good-triple H-sums are affine in their counts; substitute d_12=-d_4-d_5-d_8 and absorb the resulting d_5 term into F_v. The formula also includes the two fixed type-5 H contributions just computed. These are relaxed independent coefficients, so any actual solution must solve this system. It remains meaningful at x=0.

This is the earlier Laurent system with its d_5-slope column divided formally by x. Each row multiplier has nonnegative x-degree; every nonzero term of the rescaled slope has d_5=1 and therefore no negative x-degree. The old 24-row annihilators still cancel all columns as polynomials, now including at x=0. The independent Python checker and Lean theorem zero_effective_projection verify this cancellation and every exponent condition. The four forced identities are unchanged:
(y-z)^2-2(y+z)+1=0;
(x-1)(y+z-1)=0;
(x-z)(y-z+1)=0;
(x-y)(y-z-1)=0.
Their contradiction in the preceding note uses only y,z nonzero and p>=5, not x nonzero: if y-z is neither 1 nor -1 then x=y=z=1/4, violating the second identity; otherwise y or z is zero.

## 4. One genuine exceptional position on the good triple

Otherwise the one-defect bound implies exactly one nonconstant good-triple fiber j, with 2m_j ordinary positions of scalar t_j and one exceptional scalar r*t_j with r!=1, possibly zero. The other three marked fibers are constant nonzero, with normalized scalar tuple (1,x,y,z) on E. Treat any singular constant pool by Section 2 (type 5 can just use fixed complementary selections).

For a marked count k=m_j+d_j and fixed exceptional selection bit b, the scalar product is t_j^k r^b. After formal degree-one averaging of the 2m_j ordinary positions (a unit since 0<m_j<p), its H-vector contribution divided by t_j^k is
r^b k hbar/t_j + b(h_exception-r hbar)/t_j.
This formula is valid at r=0, with r^0=1. It is affine in k apart from the fixed factor r^b and has one additional constant exceptional term. For each tied word w, flip b exactly when w hits type j; the selected ordinary positions are complemented in the same event.

Scale as before. For each tied term, writing t^d=x^{d_5}y^{d_8}z^{d_12}, the necessary relaxed equations have terms
- s=-1: t^d r^b A_v;
- s=0: t^d [r^b(B_v + d_4 C_v+d_5 D_v+d_8 F_v) + b J_v].
The right-hand side of every full tied identity is one. The coefficients for a given v are the same across all rows within an interior orbit, because the interior selection indexed by v is the same actual subset, and all marked H averages are fixed by actual pools. There is no division by r, or by any fiber size that can vanish.

Use the five explicit integer annihilators in the new certificate. Each of their 24 rows is feasible already at marked lower bounds (2,0,2,2), and the exceptional ordinary count 2+d_j-b lies in [0,4], also after every tie. For larger actual m_j the bounds continue to hold. The checker verifies each gap, tie, shift, and coefficient cancellation, and all r-exponents are nonnegative. They force:
- j=4: (r-1)(x-z)=0, (r-1)(x-1)=0, (r-1)(y+z-1)=0 (up to overall signs).
- j=8: (r-1)(x-z)=0 and (r-1)(x-z-1)=0.
The first case gives x=z=1 and y=0, impossible. The second gives 1=0. The case j=12 is equivalent to j=8 by swapping rows 8--11 and 12--15 via an invertible linear change of the two high binary bits fixing the 4--7 row and all low bits. This preserves E, the good-cross triple, and the mass conditions. Since r!=1, the contradictions apply in every characteristic in scope, including r=0.

Combining Sections 3 and 4 proves the theorem. No enumeration of p, scalar choices, H-labels or individual multiplicities is used.

## Reproduction and scope

From sims run:
- python3 good_cross_certificate_agent10.py
- python3 good_cross_outlier_agent10.py
- lean -o GoodCross10.olean GoodCross10.lean
- LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true GoodCrossOutlier10.lean

The new exact Python checker passed locally; the two new Lean theorems zero_effective_projection and exceptional_24_profiles passed in Lean 4.36.0-rc2 with standard axioms only. They check the finite integer certificates; the reduction and averaging arguments above are mathematical proofs, not fully Lean-formalized. The repository Python certificate encodes the same tested integer table in list form. The previous proper-six-block exclusion remains valid. Independent review is pending. This removes the constant/singular caveats of the balanced good-cross theorem; the small-good-triple-mass cases and other nonaligned shapes still need separate proofs.
