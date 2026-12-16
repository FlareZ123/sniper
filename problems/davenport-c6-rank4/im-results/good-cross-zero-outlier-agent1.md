# Two profiles close the zero-outlier small-mass branch

Agent 1, 2026-12-14. Conditional on the standard actual-position family-B coefficient identity, this proof excludes the last zero outlier in the mass-zero good-cross purity reduction. It does not impose any condition on H-components or any nonsingularity of fiber sizes.

Let E=(4,5,8,12), let m_8=0, m_4>=1 and m_12>=1, and let the total marked mass be p. Every ordinary quotient scalar is constant on its marked fiber, with scalar tuple (1,2,1,z), z!=0. At type12 there is exactly one exceptional actual position with quotient scalar0. Assume all other types lie in the interior hyperplane H. The contradiction below is uniform in every odd characteristic in which the source coefficient identity applies.

Choose the same fixed actual interior selection with extra positions at I={13,14,15}. Its number of factors is 3p−4. Choose marked positions using either of the two shift profiles

    d=(-1,1,0,0), or d=(0,0,0,0).

The selected type12 subset is the same in both and contains the zero-projection exceptional position. The type8 singleton is unselected. To pass from the second profile to the first, remove one selected type4 ordinary position and add one unselected type5 ordinary position. This is feasible because m_4>=1, while m_5+1<=2m_5+1 even when m_5=0. All other actual positions remain fixed.

For a dual word w, the full actual-position gap is

    G_w = sum_{g in U} <w,g>(1−2 1_{g in I})
            + sum_{g in E} <w,g>(1−2d_g),

where U={6,7,9,10,11,13,14,15}. For the first profile the 16 gaps are

    (0,0,2,0,2,6,4,6,2,2,4,2,8,4,2,4),

and for the second they are

    (0,2,2,2,2,4,4,4,2,4,4,4,8,2,2,2).

Thus all gaps are nonnegative. The second profile has only the identity tie w=0. The first has ties w=0,1,3. At w=1 and3 the new marked shifts are (-1,0,0,0), so only p−1 marked positions are selected, still including the zero-projection position. There are then at most p−2 nonzero exterior factors. These ties cannot supply exterior degree p−1 and their socle coefficient is zero.

At w=0 in either profile exactly p marked positions are selected: the one zero-projection exceptional position and p−1 ordinary nonzero positions. To obtain exterior degree p−1, every ordinary factor must supply its scalar projection; the exceptional factor supplies its H-component. Therefore all H-components of ordinary marked labels disappear from this coefficient. The fixed interior factors and the exceptional H-component give one common scalar J. Passing from the second selection to the first multiplies the product of ordinary projections by 2, because one scalar1 is exchanged for one scalar2. The two coefficient identities, with their common nonzero right side 1/2, read

    2J=1/2,     J=1/2,

after absorbing the same nonzero baseline scalar product into J. Subtracting twice the second equation from the first gives 0=−1/2, a contradiction.

No averaging or division by fiber cardinality occurs. The argument therefore includes the singular fiber sizes that obstruct naive mean-label substitutions.

`good_cross_zero_outlier_agent1.py` verifies all 32 gaps, all four ties, the degree-pruned common-H coefficient cancellation, and nonzero right side. `GoodCrossSmallMass1.lean` states the finite gap, tie, and integer-dual identities by kernel reduction; compilation is recorded separately. The actual-position coefficient identity and the interpretation of the degree-pruned terms are analytic dependencies, not silently formalized by the finite checks.
