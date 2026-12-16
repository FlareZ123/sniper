# Uniform exclusion of repeated-root rank-two single-sign derivatives

Agent 41, 2026-12-13, issue #4309. **Characteristic-uniform theorem, all support sizes.** This strengthens the high-support classification by removing its repeated-root branch completely in the single-sign/full-span setting. The only finite check is support propagation on 47 binary mask orbits, with one exceptional characteristic replay; there is no enumeration of field-valued labels.

## Statement

Let k be any field of characteristic different from 2 and 3. Let Z=(z_0,...,z_11) be twelve labels in a two-dimensional k-space W, indexed by binary types 4,...,15. The 116 character classes of triples are defined by equivalence modulo the rowspace of the 4-by-12 binary type matrix. Suppose a nonzero contraction-rank-two symmetric cubic B with a repeated geometric root annihilates all signed class sums of Z. Let Y be obtained from Z by reversing the sign of one label. Then the ordinary class products of Y do not span Sym^3(W).

Consequently for a family-B compression with full unsigned cubic span, a nonzero rank-two single-replacement cubic cannot have a repeated geometric root. This applies to stable chords as well as arbitrary unequal pairs. Quotient by the radical and, if necessary, extend scalars: full cubic span descends to every quotient and persists under field extension. A double-root binary form is proportional to the polarization of a^2 b for two independent coordinates a,b (a triple root would have rank one).

## 1. Support propagation

Write a_i=a(z_i), b_i=b(z_i), S={i:a_i!=0}, and r_i=b_i/a_i for i in S. For a triple t the evaluation of B (scaled harmlessly by a common nonzero factor) is
- product(a_i:i in t) times sum(r_i:i in t), when all three lie in S;
- a_i a_j b_k when exactly i,j lie in S;
- zero otherwise.

If the unsigned class span is full, squarefree products span Sym^3(W), so deleting any two positions leaves a spanning list (see [rank-free rigidity](stable-span-agent41.md)). In particular |S|>=3.

Start with all outside b_i potentially nonzero, and an empty space of forced homogeneous linear relations in the r_i. In each class remove triple terms already forced zero. If exactly one term remains, it must vanish. If that term has two off-support indices, force its outside b_i=0. If it has three off-support indices, append the sum of its three ratios to the forced relation space. Repeat until stationary. This reasoning uses only invertibility of the nonzero a_i and is valid over any field. If no term remains in any class, every individual triple evaluates to zero, contradicting full unsigned span.

The exact [support replay](../sims/DoubleRootUniform41.py) constructs all 116 classes and all 576 binary symmetries (row permutation, common invertible low-index transformation, row offsets with XOR zero). The support masks of size >=3 have 47 orbits. Rational relation elimination gives 41 individually vanishing patterns and the following six residuals. Every rational elimination step is valid except possibly in primes dividing a pivot numerator or denominator; the program records the sole prime >=5, namely 5, and repeats the whole elimination there, obtaining the same six patterns and the same stated relations. This is a finite integer/rational support certificate, not a prime-range experiment.

Use zero-based indices, types 4+i. For each residual list the off-support S, the only outside indices U allowed nonzero b-coordinate, and forced ratio facts.

| S | U | Forced ratios |
|---|---|---|
| 0,1,4,5 | 10,11 | all zero |
| 1,2,4,8 | 7,11 | all zero |
| 2,3,4,5,8 | 9 | not needed |
| 2,3,4,5,8,9 | none | not needed |
| 0,2,3,4,5,8,9 | none | six indices 2,3,4,5,8,9 have equal ratios |
| 1,2,3,4,5,6,8,9,10 | none | three ratio groups 2,5,9; 1,6,10; 3,4,8, with group ratios u+v+w=0 |

The first two patterns have at most two nonzero b-coordinates; the b^3 tensor vanishes on all distinct-position triples. The fifth pattern has six labels on one line and at most one label off that line. These contradict full unsigned span. It remains to exclude the two six-word patterns (support of all nonzero labels contained in one binary weight-six rowword) and the nine-position pattern.

## 2. Five off, one possible singular label on a six-word

The support certificate verifies that the six positions form a rowword and each supported triple has just its complement within the six positions as another supported representative. Renumber the five off positions 1,...,5 and the possible singular label 6. Put t_i=a_i^2, A=product_(i<=5) a_i and R_J=sum_(i in J) r_i. For every triple J among the five, multiplication of its complementary equation by product_(i in J) a_i gives

    (prod_(i in J) t_i) R_J = -A b_6.

If b_6=0 then all triple ratio sums vanish, hence all ratios vanish by comparison and 3 invertible. Otherwise put s_i=1/t_i and K=-A b_6!=0, so R_J=K prod_(i in J) s_i. For any distinct i,j,k,l,m, the identity R_ijm+R_klm=R_ikm+R_jlm gives

    K s_m (s_i-s_l)(s_j-s_k)=0.

Consequently among the five s values there cannot be two disjoint unequal pairs. This forces at least four equal values (the elementary unequal-pair matching formula min(floor(n/2), n-largest multiplicity)). For any two of these four, compare triples with the same other two indices; the formula for R_J proves their r values equal. At least four projected labels therefore lie on one line, with at most two others outside it, contradicting full unsigned span. This covers the case b_6=0 as well.

## 3. Six off labels on a six-word

All other labels are zero. Let A=prod_(i=1..6) a_i!=0, t_i=a_i^2, R=sum r_i. Every triple J has a complementary equation

    (prod_(i in J) t_i - A) R_J = -A R.                 (1)

Here product t_i=A^2.

### R!=0

For each triple, t_J/A!=1 and R_J=R/(1-t_J/A). For any six distinct indices i,j,k,l,m,n, apply the additive ratio identity R_ijm+R_klm=R_ikm+R_jlm. Clearing the four nonzero denominators uses the following polynomial identity:

    f(k0 ab)+f(k0 cd)-f(k0 ac)-f(k0 bd)
       = -k0 (a-d)(b-c)(abcd k0^2-1)
           / ((1-k0 ab)(1-k0 cd)(1-k0 ac)(1-k0 bd)),
    f(x)=1/(1-x).

Take a=t_i,b=t_j,c=t_k,d=t_l,k0=t_m/A. Since product t_i=A^2, the last numerator factor is t_m/t_n-1. Thus (t_i-t_l)(t_j-t_k)(t_m-t_n)=0 for every partition of six positions into three pairs. No three disjoint unequal pairs exist; at least four t values are equal. Comparing the triple ratio sums in (1) makes their ratios equal, again leaving at most two labels outside a common line.

### R=0

Equation (1) says that any triple with nonzero ratio sum has t_J=A. If all t_i equal a nonzero t, then either every ratio sum is zero (all r_i=0), or A=t^3. In the latter case choose a square root a_0 from the actual coordinates, so a_i=+/-a_0. The product of six signs is +1 because A=a_0^6. If the reversed label is outside the six-word, signed and unsigned products coincide and B already contradicts full span. If it lies within the six-word, the unsigned product of six signs is -1. Every supported unsigned triple therefore has its complement with opposite scalar product. The nonzero rank-one tensor a^3 annihilates every unsigned class, again impossible.

Finally suppose t_i!=t_j. For any pair k,l outside i,j, both ratios sums r_i+r_k+r_l and r_j+r_k+r_l cannot be nonzero: otherwise (1) would force t_i=t_j. If r_i=r_j, this makes all six pair sums of the other four ratios equal, and hence those four ratios equal. If r_i!=r_j, the pair sums take at most the two values -r_i,-r_j. Four scalars in characteristic not two with at most two pair sums have at least three equal: a 2+2 split has three distinct sums; a 2+1+1 split or four distinct values has three distinct sums from one fixed position. Four equal already contradict full span.

Write the remaining pattern as three copies of r and one s!=r, and exchange i,j so that r_i=-2r, r_j=-(r+s). For a triple of j and any two r positions the ratio sum is r-s!=0, so (1) forces the three corresponding t coordinates equal t0, and A=t_j t0^2. The triple of i, one r and s gives t_i t0 t_s=A. If r=0, i and the three r positions already have equal ratio. If r!=0, the triple of three r positions gives A=t0^3, hence t_j=t0. If 2r+s!=0, the triple of i,j,one r would give t_i t_j t0=A, forcing t_i=t0=t_j, contrary to choice. Therefore s=-2r, whence r_j=r. Again four equal ratios contradict full span. This completes the six-word case without a field-value search.

## 4. Nine off labels: a triangle of three ratio groups

The certificate gives three groups U,V,W of three positions each, ratio values u,v,w with u+v+w=0. Among supported triples, each mixed two-group triple has precisely its complement in those six group positions as the other representative; the three pure triples form one class; the other supported triples have one from each group.

If two ratios coincide but the third differs, consider the two-group class between one of the equal groups and the distinct group. Its ratio sums are 2u+w=0 and u+2w=-3u!=0, contradiction. If all three coincide they are zero, so every label is on one line. Thus u,v,w are distinct.

Put A=u-v, C=w-u, B0=v-w (all nonzero). Within a pair of groups, the two complementary ratio sums are fixed nonzero scalars. Compare the complementary equations for two triples differing only in one index of one group: their a-coordinate squares coincide. This works for each pair and each index, since all mixed triples occur. Hence within each group every a-coordinate is a base magnitude times a sign. Let a_U,a_V,a_W be base magnitudes. Squaring any mixed complementary equation gives

    a_U^2 C^2=a_V^2 B0^2,
    a_V^2 A^2=a_W^2 C^2,
    a_W^2 B0^2=a_U^2 A^2.

Absorb independent signs into the individual labels; there is one common scalar lambda!=0 such that the three base vectors are

    X=lambda B0(1,u),  Y=lambda C(1,v),  Z0=lambda A(1,w).

They satisfy X+Y+Z0=0 by direct expansion. The two mixed cubic tensor evaluations on X,X,Y and X,Y,Y are nonzero and opposite, and similarly for the other two group pairs. Thus in every complementary mixed class the two sign products are equal. In particular the product of signs over the two groups is +1, so the three group sign products are equal.

Now examine the **whole signed cubic product span**, not merely the one given tensor. Each mixed class is a signed scalar multiple of X^2 Y+X Y^2=-XYZ0 (or a permuted version). The pure three-group class is a signed multiple of X^3+Y^3+Z0^3=3XYZ0. Every other supported triple already has product proportional to XYZ0. Hence the entire signed class span lies in the single line k XYZ0. Reversing any one nonzero label changes each class sum by a product divisible by that label's direction. The original signed span is also divisible by that direction. Therefore the unsigned span after one reversal lies in z_i Sym^2(W), dimension three rather than four. Reversing a zero label changes nothing. This excludes the last pattern.

## Reproduction and limits

Run python3 sims/DoubleRootUniform41.py for the 47 support orbits, rational closure, sole exceptional prime 5, and exact residual complement geometry. [Lean scalar checks](../sims/DoubleRootUniform41.lean) prove ten algebraic identities, including the cleared six-off identity and the triangle products. Local strict Lean 4.36.0-rc2 run passed with only standard axioms (propext, Classical.choice, Quot.sound). The support propagation and case arguments are the written proof; the finite support replay is exact executable, not kernel formalized.

This replaces the entire repeated-root binary-cubic branch of the earlier high-support stable derivative analysis, independently of p and with no rank-three/four derivative claims. It also provides a rank obstruction for all single-sign replacements of full unsigned span, not merely stable chords. Independent review pending. No new complete original solution.
