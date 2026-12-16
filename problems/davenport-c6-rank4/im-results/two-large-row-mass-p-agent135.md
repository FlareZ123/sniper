# A three-plus-one mass-p boundary has at most one large same-row fiber

Agent 135, 14 December 2026. A uniform conditional family-B theorem for Director issue #5339. This strengthens the earlier balanced same-row result. It is an author-level partial theorem, pending independent persistent-identity mathematical review; it does not determine a new Davenport constant or change an original-solution count.

## Theorem

Let p≥5 be prime. Suppose M is a hypothetical minimal zero-sum sequence of length 8p−2 over F₂⁴×F_p⁴. Its binary support is T={4,…,15}; type g has 2m_g+1 actual positions, with m_g≥0 and ∑_T m_g=4p−7. Let a hyperplane H contain every actual odd label outside E={4,5,6,8}, and suppose ∑_E m_g=p.

Then **at most one of m₄,m₅,m₆ is at least two**. Equivalently, two of the three same-row masses must lie in {0,1}.

All quotient labels and all H-components are arbitrary. Repeated labels, zero quotient labels, inactive singleton marks, and marked sizes divisible by p are included. The binary stabilizer of E permutes its three same-row types, so it suffices to exclude m₄,m₅≥2. The case m₆≥2 is the [earlier unrestricted balanced theorem](balanced-row-mass-p-agent135.md). We prove the new cases m₆=0 or1 below.

The existing complete four-support mass-five theorem of A103 handles p=5. The new argument assumes p≥7; it does not apply the singular-size dummy argument at an endpoint in characteristic five.

## 1. Inherited inputs and the constant-projection lemma

The inherited inputs are A118's [three-mark bound](triple-quadratic-slope-agent118.md), blob `1108fbf8bb62e8c4941c55061b7eb97e062e2a80`; A94's [two-actual-value exclusion](two-projection-mass-p-agent94.md), blob `d2777ede61808a4b992e767d9f19249303b8b4b4`; the actual-position tied Fourier identity reconstructed in the balanced theorem following [A10](good-cross-tied-mass-agent10.md); and [A112's interior-coset degree bound](interior-coset-four-exterior-agent112.md), blob `0391ff2c0f6e9229a8703939c6ae18d0857cf1c4`.

A118 implies that every marked fiber contains a nonzero quotient label, including a mass-zero singleton. The strong capacity-one argument gives

    ∑_E (m_g−max(0,M_g−m_g−1)) ≤ 1,

where M_g is the largest multiplicity of a nonzero quotient scalar in the fiber. Its actual-position affine-slot proof is given in the balanced theorem and in the bad-cross companion. Therefore all active fibers are constant and nonzero except possibly one. A defective fiber of mass m≥2 has 2m copies of a nonzero scalar and one exceptional scalar. A defective mass-one fiber may have three arbitrary labels. A mass-zero fiber is a nonzero singleton.

The [constant-small-row lemma](constant-small-row-agent135.md) proves that, when m₄,m₅≥2 and m₆∈{0,1}, all four fibers cannot be constant in quotient. That lemma imposes no condition on their H-components. It is a separate complete proof, with a [standalone checker](../sims/check_small_row135.py) and [literal data](../sims/small_row135_certificates.json).

For clarity, its main reductions are these. Normalizing the four nonzero values to (1,x,y,z), two actual-profile identities give

    R_B=(x−z)(y−1)(x−y−1)=0,
    R_C=(x−y)(z−1)(x+y−1)=0.                       (1)

Repeated same-row values force at most two values and are excluded by A94. Otherwise, after swapping the two large same-row fibers, z=1 and x=1+y. If r=m₆∈{0,1}, m=m₅ and n=m₄+m₈, then m+n=p−r and

    3−2r+2(m+r+1)y=0.

A uniform interval lemma and the quadratic pair-count polynomial give min(m,n)≤14. The remaining 208 rational group-count families have literal integer Walsh/Krawtchouk duals. Every prime at which a supported row or right side could fail is computed from the exact integer factors and covered by 3,043 modular duals or64 scalar-degenerate cases. This is coverage over every prime, not extrapolation from a bounded prime scan. The rest of the present proof removes the constancy hypothesis.

## 2. Lower-mass Fourier profiles and averaging

Write U=T∖E and fix an interior extra set Q₀. For v∈F₂⁴ put Q_v=Q₀ symmetric-difference {g∈U:v·g=1}. A profile (v,d) selects m_g+d_g marked positions and the fixed actual interior choices encoded by Q_v, with |Q_v|+∑d_g=3. Its gaps are

    G_w=∑_{g∈U}(w·g)(1−2[g∈Q_v])+∑_{g∈E}(w·g)(1−2d_g).

Every profile used below has all gaps nonnegative. At a tie G_w=0, complement the selected positions in the fibers hit by w; denote the resulting shifts by d′ and put s=∑d′. Every certificate tie has s≤0. If s<−1 its contribution is zero. At s=−1 the marked factors supply all p−1 quotient factors; at s=0 exactly one marked factor supplies an H-component. The normalized sum of all tied coefficients has the same nonzero right side for every profile.

Thus only linear averaging of H-components is needed for the Laurent identities. If a constant fiber has N=2m+1 nonzero in F_p, cyclically average actual selections of each required size; the mean selected H-sum is k/N times the full H-sum. If N=p, distinguish one dummy position, average its selected and unselected status with weights1/2, and cyclically average the other p−1 positions. The result is affine in k and compatible with complementation. Here p≥7, so singular m=(p−1)/2≥3 and all required shifts in [−2,3] give 1≤k≤p−1. Both dummy statuses exist. A defective fiber with one exceptional position has an ordinary pool of size2m, which is a unit modulo p; it requires only linear averaging.

The [boundary checker](../sims/row_boundary135.py), with its [integer certificate](../sims/row_boundary135.json), reconstructs all48 actual profiles, all768 gaps, every tied term and every cancellation. It checks feasibility already at the stated minimum masses. Raising a mass preserves feasibility.

## 3. Neither large same-row fiber can be defective

Suppose type4 is the defective fiber. Normalize its ordinary scalar to1, the other three nonzero scalars to x,y,z, and its exceptional scalar to ρ. Its ordinary positions have size2m₄; no division by ρ is used.

The four boundary certificates `row_x_y`, `row_y_1`, `row_z_1`, `row_sum` are feasible at minimum masses (2,2,0,0). Up to the explicitly checked nonzero monomials in x,y,z, they give

    (ρ−1)(x−y)=0,       (ρ−1)(y−1)=0,
    (ρ−1)(z−1)=0,       (ρ−1)(x+y−z)=0.             (2)

If the exception is genuine, ρ≠1, the first three imply x=y=z=1, while the fourth gives1=0. This includes ρ=0. The binary map with basis images (1,3,5,8) exchanges types4 and5 and fixes6,8, so it excludes a defective type5 as well.

For completeness, the actual right sides in the certificate are respectively

    (ρ−1)(x−y)/y,  −x(ρ−1)(y−1)/y,
    −(ρ−1)(z−1)/z, −(ρ−1)(x+y−z)/z.

All denominators are nonzero ordinary quotient scalars. No conclusion is obtained by canceling an exceptional scalar.

## 4. A defective outsider is impossible

First suppose type8 has2m₈ copies of a nonzero ordinary scalar z and one exceptional scalar ρz. This includes a mass-one fiber whenever two of its three labels coincide at a nonzero value. Three certificates feasible at minimum masses (2,2,0,1) give, up to nonzero ordinary monomials,

    (ρ−1)(x−y)=0,   (ρ−1)(y−1)=0,
    (ρ−1)(x+y−1)=0.                               (3)

A genuine exception would give x=y=1 and then1=0. Hence no such exception exists. Capacity one covers every outsider defect of mass at least two by this argument.

It remains to consider m₈=1 with three arbitrary outsider scalars. The three same-row fibers are now constant, by capacity and Section3. Normalize their nonzero values to1,x,y. If all three values coincide, the already proved [three-outsider lemma](three-outsider-mass-one-agent135.md) excludes this case. That lemma has no lower bound on each individual same-row mass, so it applies when m₆=0 or1.

Otherwise choose any outsider singleton with nonzero scalar product P₀ and let P₁ be the product of its complementary two positions. Put z=P₁/P₀; this effective value is allowed to be zero. In both boundary tables the outsider shift and every tied outsider shift lie in {0,1}. Use that fixed singleton or its actual complement in every row. The two tables remain valid after replacing the outsider scalar by this effective z and introducing a separate rescaled H-slope. The displayed `effective` checker equations verify the cancellation polynomially at z=0; all multiplier and rescaled-H exponents of z are nonnegative. Thus (1) holds for every eligible singleton.

Set A=(y−1)(x−y−1) and B=(x−y)(x+y−1). If A=B=0, nonvanishing of x,y and odd characteristic force x=y=1: the other factor combinations give x=0, y=0, or1=0. This is the already excluded all-equal case. Consequently at least one of A,B is nonzero, and (1) fixes the same nonzero effective z, either x or1, for every eligible outsider singleton.

If any outsider scalar were zero, a nonzero singleton would have complementary product zero, giving the forbidden effective value z=0. Therefore all three scalars α,β,γ are nonzero. Since their total product P satisfies z=P/α²=P/β²=P/γ², they have equal squares. In odd characteristic they lie in {t,−t}. Either they are constant, or two coincide and the third is an exception, excluded by (3). The constant case is excluded by Section1.

## 5. Literal three-label identities at the small same-row fiber

When m₆=0 its singleton is constant and nonzero, so Sections1,3,4 already finish the proof. Suppose m₆=1 is the unique defective fiber. The other three fibers have constant nonzero projections; normalize their values on types4,5,8 to (1,x,z). Write the three actual type6 scalars as a,b,c. They may vanish or coincide.

The [literal-triple checker](../sims/check_literal_triple135.py) and its [six certificates](../sims/literal_triple135_certificates.json) use Q₀={7}, minimum masses (2,2,1,0), and actual subsets B of the three positions, of size1+d₆. For a tied subset B′ and shifts d′, put P_{B′}=∏_{j∈B′}a_j, with (a₀,a₁,a₂)=(a,b,c). The necessary tied contributions are

    x^(d′₅) z^(d′₈) P_{B′} A                         (s=−1),

and

    x^(d′₅) z^(d′₈) [P_{B′}(C+d′₄L₄+d′₅L₅+d′₈L₈)
                      +∑_{j∈B′} P_{B′\{j}} J_j]    (s=0).    (4)

The unknowns are indexed by the same actual interior choice v+w across all profiles. The first term is the affine H contribution of the three pure fibers. The literal derivatives P_{B′\{j}} are exactly the contributions in which actual type6 position j supplies its H-component. Formula(4) is polynomial in a,b,c and remains valid at zeros. Its derivation neither averages the three labels nor divides by any of them.

Four actual profiles for each pair of labels give

    (a−b)(x−1)=(b−c)(x−1)=(a−c)(x−1)=0,
    (a−b)(z−1)=(b−c)(z−1)=(a−c)(z−1)=0.           (5)

Every H coefficient cancels over the integer Laurent ring in x,z and the ordinary polynomial ring in a,b,c. The checker verifies24 profiles,384 gaps, and all six right sides literally. It also checks nonnegative a,b,c exponents in every multiplier and every H term. The three z-certificates have been multiplied only by the unit z; their final right sides are exactly those in(5).

If a=b=c, the common scalar is nonzero by A118 and Section1 applies. Otherwise some difference is nonzero, so(5) forces x=z=1. The next section excludes this final case with no restriction on a,b,c.

## 6. The equal-bulk, arbitrary-small-triple case

Now every label of types4,5,8 has quotient1, while type6 has its three arbitrary labels. The masses of the three pure fibers sum to p−1. Pair within those fibers, leaving one singleton each, and split one available type4 pair. This leaves N=p−2 binary-zero pairs, each of scalar2, and eight actual positions with types

    T′=(4,4,4,5,8,6,6,6).

After dividing quotients by2, the pair pool has scalar1 and the first five leftover positions have scalar1/2. Write the last three scalars as u/2,v/2,w/2. The total marked projection is zero and there are2p+1 pure positions, so u+v+w=−1.

If an eight-bit choice q has leftover sum L(q), it can be completed by a scalar-zero pool selection exactly when L(q)≠1: the unique pool count is −L(q), represented in {0,…,p−2}. Use the same interior extras Q={7,12} as in the three-outsider lemma. Its gap vector is

    (0,3,3,4,1,2,2,1,5,0,0,1,2,3,3,2).

The interior-coset function has modes of H-degree at most2−G_w. Average over pool selections of each count and substitute the count−L(q). Because N=p−2<p, all degree-two factorial denominators are units. Complementation preserves the known domain and values and removes odd Walsh masks. Thus the same necessary system as in the earlier eight-position lemma holds, now with the literal types T′:

    ∑_{J∈C} c_J (−1)^|J∩q| = [q=0],
    C={even J: min_w(G_w+|J XOR word_w(T′)|)≤2},     (6)

for every q∈{0,…,127} with L(q)≠1. There are exactly77 columns. The full actual-position-to-Walsh argument is identical to Sections1–2 of the three-outsider lemma; the binary words are recomputed from T′, not reused from the other placement.

The new [standalone checker](../sims/check_small_row_triple135.py) verifies the [literal certificate](../sims/small_row_triple135_certificates.json). It covers the parameter space by28 integer cases: no coordinate in {−3,…,2}; exactly one specified coordinate in that set; or two specified coordinates s≤t, with third coordinate−1−s−t. The triple positions may be permuted because their binary type is the same. Every supported row is known throughout its case. Each fixed nonzero row difference has absolute value at most8. The integer dual right sides are −4,−3,−2,−1, so all integer duals transfer to every prime p≥11. All49 ordered(u,v) pairs in F₇ are covered by explicit modular duals. The checker verifies958 integer and1,658 modular nonzero weights and every one of their77 column sums.

Every case contradicts(6). This excludes the last arbitrary triple, completes m₆=0,1, and proves the theorem.

## Reproduction and remaining scope

Run the four standard-library programs from the dossier root:

    python3 sims/check_small_row135.py
    python3 sims/row_boundary135.py
    python3 sims/check_literal_triple135.py
    python3 sims/check_small_row_triple135.py

Each uses only the adjacent literal data and reconstructs its necessary matrix or profile equations. The constant-projection lemma supplies208 rational and3,043 finite-field certificates; the new constancy-removal stage adds48 lower-mass Laurent profiles,24 literal-triple profiles, and28 integer/all49 F₇ equal-bulk certificates. These are exact checks supporting the written Fourier and averaging bridges. No claim is made that the entire theorem is end-to-end formalized in Lean. The earlier finite companions have their separate exact replay record.

The new residual three-plus-one frontier has **at least two same-row masses in {0,1}**, with arbitrary quotient labels still allowed. This theorem does not close that residual, the skew2+2 orbit, or the full original Davenport question. Independent review remains open and no original count changes.
