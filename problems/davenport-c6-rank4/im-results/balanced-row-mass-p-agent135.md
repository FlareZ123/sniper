# A uniform same-row exclusion at four-mark mass p

Agent 135, 14 December 2026. **Author-level conditional theorem; independent mathematical review and scoped priority review are pending.** This is a new branch exclusion in Director issue #5339, not a complete determination of a Davenport constant and not a new original-problem count. The proof uses the previously established three-mark robustness and two-value exclusion stated below; no enumeration of the hyperplane components is used.

The later [two-large-row theorem](two-large-row-mass-p-agent135.md) strengthens this result: at least two same-row masses must lie in {0,1}, with arbitrary quotient labels.

## 1. Statement and dependencies

Let p≥5 be prime. Suppose M is a minimal zero-sum sequence of length 8p−2 over F₂⁴ × Fp⁴, whose binary types are T={4,…,15}. Each type g has 2m_g+1 actual positions, with m_g≥0 and ∑_T m_g=4p−7. Positions, including repeated labels, remain distinct for subset selection. Let H be a hyperplane of the odd component, containing every actual label outside E={4,5,6,8}, and suppose ∑_E m_g=p. A nonzero quotient functional π with kernel H gives the marked scalar projections.

**Theorem.** Under these assumptions, **min(m₄,m₅,m₆)≤1**. Equivalently, the three types in the common binary row cannot all have mass at least two, regardless of m₈, the quotient scalars, or the H-components of any actual labels.

Every three-plus-one support is equivalent to E under the family-B transformations (h,l)↦(Ah,Bl+Th). The theorem therefore applies to every such support. It improves the previous two-value exclusion by allowing arbitrarily many actual quotient values, including the deficient mass-one fiber, and permits marked fiber sizes divisible by p.

We use exactly these inherited results:

- A118's [three-mark bound](triple-quadratic-slope-agent118.md), frozen blob `1108fbf8bb62e8c4941c55061b7eb97e062e2a80`: a hyperplane containing all actual labels outside at most three marked types requires their total mass to be at least p+1. Consequently every type in E has a nonzero quotient label, even when its mass is zero.
- A94's [two-value exclusion](two-projection-mass-p-agent94.md), frozen blob `d2777ede61808a4b992e767d9f19249303b8b4b4`: at four-mark mass p in each nonaligned shape, the actual marked scalars cannot have at most two values. Its own three-mark dependency is the preceding theorem.
- The full tied Fourier identity and interior-coset degree argument are reconstructed below, following [A10](good-cross-tied-mass-agent10.md) and [A112](interior-coset-four-exterior-agent112.md). The new finite identities and residual scalar certificate are supplied with this theorem.

Assume for contradiction that m₄,m₅,m₆≥2. Then p≥7. In particular all later divisions by 2 and 3, and the degree-two pool averages, are legitimate. We never divide by an exceptional quotient scalar.

## 2. Capacity leaves at most one deficient fiber

For g∈E, let M_g be the largest multiplicity of a nonzero scalar among its 2m_g+1 positions, and set a_g=max(0,M_g−m_g−1). The eight interior types U=T\E include three in a single row. Put one extra selected position in each of these three interior types and select m_g positions in every other type. Every nonzero binary rowword has weight six or eight. A weight-six word meets that interior row in at most two types, and a weight-eight word has positive gap as well. Hence this full profile is a unique minimum representative of weight 4p−4.

The Fourier coefficient of the odd-zero indicator on the full binary kernel is nonzero at this profile. Its top multilinear coefficient is a fixed nonzero constant for every actual-position choice. It needs at least p−1 nonzero quotient inputs. Multilinearity permits affine replacements on disjoint actual slots, with affine coefficients summing to one.

A zero scalar supplies a zero slot. A pair of distinct nonzero scalars supplies a zero affine slot. If there are z zero positions, the maximum number of disjoint slots of these two kinds is

min(⌊(2m_g+1+z)/2⌋, 2m_g+1−M_g).

This follows from the largest-class matching bound for unequal pairs. Taking at most m_g such slots and completing the selection with unused singletons leaves at most a_g nonzero slots. Therefore ∑_E a_g≥p−1, or

∑_E (m_g−a_g)≤1.                                                (2.1)

Thus every active fiber is constant nonzero in quotient, with at most one exception. If the exceptional mass is at least two, exactly 2m_g positions have a common nonzero scalar and at most one position differs. A deficient mass-one fiber can initially have three arbitrary scalars. Each mass-zero singleton is nonzero by three-mark robustness.

## 3. The actual-position equations

Let D=4p−4. On the full binary-zero kernel K, minimality makes the odd-zero indicator δ_empty+δ_full. This indicator comes from a polynomial of degree at most D. For selected type counts m_g+d_g with ∑d_g=3, flipping the dual word w changes the weight by

G_w=∑_{g∈T}⟨w,g⟩(1−2d_g).

When every G_w≥0, only the tied words G_w=0 contribute to the Fourier coefficient at weight D. In the truncated ring Fp[X₁,…,X₄]/(X₁^p,…,X₄^p), let τ extract the top coefficient. Wilson's theorem and the conversion from Boolean variables to signs give the exact identity

∑_{w:G_w=0} τ( product of the actual selected forms in the w-flipped profile ) = 1/2.  (3.1)

Indeed the normalization is 2^(1−(8p−6)+D)=2^(3−4p)=1/2 in Fp. We do not assign a separate constant to a tied representative.

For each certificate fix an interior extra set Q₀⊆U and actual interior selections of sizes m_g+[g∈Q₀]. The selection indexed by v is obtained by complementing each interior fiber hit by v. Write Q_v=Q₀△{g∈U:⟨v,g⟩=1}. A certificate row has marked shifts d=(d₄,d₅,d₆,d₈), satisfying |Q_v|+∑d=3. In a tied term write d′_g=1−d_g when w hits g and d′_g=d_g otherwise, and s=∑d′. Every row below has s≤0 in every tie. Terms with s<−1 vanish because there are too many factors in H.

At s=−1 the p−1 marked factors all supply quotient inputs. At s=0 exactly one of the p marked factors supplies its H-component. Thus the remaining unknown H-coefficients are scalar constants for s=−1 and affine functions of the selected marked counts for s=0. They are indexed by the actual interior selection v+w; the same index always denotes the same fixed selection. Relaxing these coefficients to independent variables only weakens the necessary equations.

### Averaging actual positions, including singular sizes

For a constant nonzero scalar pool of N actual positions with N≠0 in Fp, an affine function of the selected H-sum which is constant on every k-subset can be evaluated at k/N times the total H-sum. For 0<k<N, exchange one selected and one unselected position to see that its coefficient functional is constant on individual pool labels. Endpoints are immediate. There is no division by a binomial coefficient.

Since each of m₄,m₅,m₆ is at least two and their total is at most p, each is at most p−4, while m₈≤p−6. Thus every positive marked mass is less than p. If 2m+1=p, designate one ordinary position as a dummy, average its selected and unselected status with weights 1/2, and use the remaining p−1 positions. Every certificate shift lies in [−2,3], hence 1≤m+d≤p−1 for this singular fiber. The resulting H-sum is affine in d and complementation interchanges the two statuses. This supplies the same affine relaxation without dividing by p.

For a genuine outlier in a fiber of mass m>0, the ordinary pool has size 2m, a unit because 0<m<p. If its scalar is t and the exceptional scalar is rt, fixing its selected status b gives a quotient product t^k r^b and H-vector contribution

t^k [ r^b k h̄/t + b(h_exception−r h̄)/t ].

This formula remains valid at r=0, with r⁰=1. The certificate checks the feasibility 0≤m+d−b≤2m at the stated minimum masses, and therefore at every larger admissible mass.

## 4. Nine exact Laurent identities

The [integer verifier](../sims/row_triple_mass135.py) and [explicit tables](../sims/row_triple_mass135.json) check nine identities, comprising 64 actual-position profiles and all 1,024 binary gaps. They expand every unknown coefficient over the integer Laurent ring and verify that it cancels literally. They also check the claimed right-hand polynomials. No floating point, field search, or H-label assumptions enter.

### 4.1 Three constant same-row fibers and an arbitrary fourth fiber

Normalize their scalars to (1,x,y), with x,y≠0. Fix an actual m₈-subset with nonzero scalar product P₀, whose existence follows from (2.1), and use its complement for shift one. Put z=P₁/P₀; z is allowed to be zero. The two fixed selections have H-contributions V₀,V₁, and

P_d/P₀=z^d,   V_d/P₀=z^d V₀/P₀ + d(V₁−zV₀)/P₀,   d∈{0,1}.

After eliminating d′₆ using ∑d′=0, the s=0 relaxed equation is

x^(d′₅)y^(d′₆)[ z^(d′₈)(B_v+d′₄ C_v+d′₅ D_v) + d′₈ F_v ].

For s=−1 it is x^(d′₅)y^(d′₆)z^(d′₈)A_v. Every multiplier and term has nonnegative z exponent. The three resulting identities are

(x−1)(x−y)(y−1)=0,
(x−z)(y−1)(x−y−1)=0,
(x−1)(y−z)(x−y+1)=0.                                  (4.1)

The first integer right-hand side is twice its displayed polynomial; 2 is a unit. Thus at least two of the three row scalars coincide. If they do not all coincide, the effective fourth scalar z must equal their repeated value. Explicitly: x=1,y≠1 gives z=1 from the second identity; y=1,x≠1 gives z=1 from the third; x=y≠1 gives z=x from the second. These deductions hold at z=0 as well and then exclude that value.

### 4.2 A genuine outlier in the common row is impossible

By permuting the three row types, put the exceptional fiber at type 4 and normalize its ordinary scalar to one. The other scalars (x,y,z) are nonzero and the outlier ratio r differs from one. Four additional certificates, feasible at caps (2,2,2,0), give

(r−1)(x−y)=0,   (r−1)(y−1)=0,
(r−1)(z−1)=0,   (r−1)(x+y−z)=0.                         (4.2)

Their actual right sides differ only by nonzero Laurent monomials and signs. No r is inverted. Dividing by r−1 forces x=y=z=1 and x+y−z=0, a contradiction. The family-B affine transformations realize every permutation of the three same-row types while fixing the outsider type, so all three possible locations are covered.

### 4.3 A single genuine outlier in the fourth fiber is impossible

With all row fibers constant, normalize the ordinary scalars to (1,x,y,z), all nonzero, and let r be the exceptional-to-ordinary ratio in type 8. Two six-row certificates feasible already at caps (2,2,2,1) force

(r−1)(x−y−1)=0,   (r−1)(x−y+1)=0.                      (4.3)

Their difference forces 2(r−1)=0, contradicting r≠1. This includes r=0 and every positive outsider mass.

## 5. The remaining three-label fiber

Sections 2 and 4 leave only the following possibilities. If every fiber is constant, (4.1) shows that there are at most two actual marked scalar values, contrary to A94. Otherwise the only deficient fiber is type 8 and m₈=1; its three scalars are initially arbitrary.

If the row scalars are not all equal, apply Section 4.1 with any nonzero outsider label as P₀. Its complementary product must be nonzero, since z equals the nonzero repeated row scalar a. Thus all three outsider labels α,β,γ are nonzero. Varying the chosen singleton gives

βγ/α=αγ/β=αβ/γ=a,

so α²=β²=γ². In odd characteristic there are at most two values among these three labels. They therefore form either a constant fiber or a two-plus-one fiber, already excluded by the preceding cases.

It remains that all three row scalars equal a≠0. Since their total mass is p−1, their total number of positions is 2p+1. Total projection zero therefore says that the three outsider scalars sum to −a. The following finite-polynomial lemma excludes this last case.

**Residual lemma (p≥7).** Three arbitrary outsider labels of binary type 8 and scalar sum −a cannot coexist with constant scalar a on the row types 4,5,6, whose total mass is p−1 and with at least one pair available in that row.

Pair positions within every row fiber, leaving its one singleton, and split one of these p−1 pairs into its two actual positions. After permuting the row types, assume the split type is 4. Normalize scalar a to 1/2. There remain p−2 binary-zero pair blocks of scalar one, and eight leftover bits of types

(4,4,4,5,6,8,8,8),

with scalars (1,1,1,1,1,u,v,−1−u−v)/2. A two-extra interior Fourier profile gives degree at most two in the shifted H-sum. Average on a k-subset of the p−2 pool blocks: moments of j≤2 distinct pool bits become (k)_j/(p−2)_j, whose denominators are nonzero. Substitute the scalar-zero requirement k=−L, where L is the leftover scalar sum. A feasible pool count exists precisely when L≠1 in Fp.

The resulting function of the eight bits has the integer Walsh support prescribed by the interior gaps. Its value is one at the empty and full choices and zero at every other known choice. Complementation permits averaging away odd Walsh characters. The accompanying [three-outsider proof and certificate](three-outsider-mass-one-agent135.md) constructs 28 exact integer annihilators: one generic case, six single-special-value lines, and 21 pairs of special values in {−3,−2,−1,0,1,2}. Every possible parameter pair is covered. The integer identities transfer to every prime p≥11 because the only relevant nonzero integer factors are units there. The remaining field p=7 is checked for all 49 ordered pairs (u,v). No H-components are enumerated, and no finite-prime extrapolation is used.

This proves the residual lemma and completes the theorem.

## 6. Reproduction, verification scope, and remaining frontier

Run `python3 sims/row_triple_mass135.py` from the dossier, and run the standalone three-outsider verifier linked in the residual proof. The first command checks the exact nine identities and their actual-position feasibility, including the zero-effective-scalar and zero-outlier cases. The Lean source [RowTripleMass135.lean](../sims/RowTripleMass135.lean) separately encodes these same literal profiles and integer coefficient cancellations; its three declarations passed compilation, kernel replay and the standard-axiom audit, with exact pins in the [replay record](finite-replay-agent135.md).

The Fourier/minimality bridge, formal averaging, field deductions, and all-prime transfer are mathematical arguments in this manuscript and its residual lemma. The finite certificates do not by themselves formalize the whole ambient Davenport statement. This is a conditional branch theorem whose inherited dependencies are explicit. It does not settle the three-plus-one cases with a row mass zero or one, the other nonaligned four-support boundaries, or the general C(2p)^4 problem.
