# Exact third-maximum counting constant and another infinite eventual-divot family

Agent 102, 2026-12-15. **Author-level companion theorem** to [the all-rank third-maximum manuscript](hamp-third-maximum-agent102.md), exact proof blob edb89d99704d62a67ad570927d0e5bc8cc2ee71a. The structural theorem is a dependency; it has exact low-rank bases and a prose induction, pending independent review. This note calculates the entire leading coefficient of the third-maximum class and compares it strictly to a lower bound for the adjacent class. It does not settle C4.2 (persistence) or add an original-solution count.

Let L(A)=binom(|A|,2)-h(A), where h counts positive differences, and q the rank of the actual collision rows. Let S_q=q(q-1), T_q=S_q+3. The preceding theorem says that for q>=4, T_q is the third-largest possible rank-q loss, and every configuration at equality has q disjoint common-sum pairs.

**New theorem.** For every q>=5, set k=q(q-1)+4. Then the prescribed full signed-difference cardinality k(k-1)+3 is a strict divot for all sufficiently large n. This differs from the earlier family k=q(q-1)+5, which followed from a gap in the possible losses: here the middle and right bins have the SAME leading degree, and both are nonempty at rank q. The strict comparison requires leading constants, not just ranks.

## 1. Complete equality-core classification

Let a=|A|=2q+e, where e>=3. Fix a rank-q configuration with L=T_q. By the preceding theorem choose q central pairs and translate their common center to zero. First impose only their q-1 independent relations. The initial affine model consists of +/-e_i (i=1,...,q) plus e distinct positive singleton unit vectors w_j in independent directions. There is one remaining independent collision relation.

If the relation uses only central coordinates, its nonzero primitive vector has norm 4 and type (3,1), (2,1,1), or (1,1,1,1), up to signs and permutation (as proved in Lemma 1 of the previous manuscript). These give respectively exactly one, two, and three mergers among the axis and pair-root difference classes. Indeed each merger decomposes the vector into two sign-compatible norm-two roots, and the one, two, or three splits use disjoint pairs of unoriented classes. Thus equality T_q requires type (1,1,1,1).

If the relation involves an external point y with coefficient +/-2, expressing it as the midpoint of two old units gives either the center (second maximum) or only one additional loss. If its coefficient is +/-1, express y as a+b-c among the remaining signed units and positive singleton units. The norm-one case completes another central pair and gives the maximum; norm three gives at most three additional losses. Achieving three requires three distinct coordinates of magnitude one, with all three corresponding signed unit points present. If two or three of the coordinates were external singleton directions, they would all have positive signs for compatibility, but after subtracting another unit the sum of two positive independent singleton units is not an old difference. Hence either all three coordinates are central, or there are exactly two central coordinates and one positive external singleton direction. Both cases give exactly three repeated incident differences, as checked by subtracting each compatible unit; no two incident edges can have equal unoriented difference because 2y has norm 6. The coefficient cases are exhaustive.

Write the actual common center c, radii a_i>0, and external points by their actual integer values. We have precisely three types, with no further independent collision relations:

1. **Internal:** four different radii satisfy a signed sum zero, all four coefficients having magnitude one. All e external points are affine independent extras.
2. **Central triple:** one external point y=c+epsilon_i a_i+epsilon_j a_j+epsilon_l a_l with distinct i,j,l, signs +/-; all other external points are free extras.
3. **External pair:** two different external points w,y satisfy y=w+epsilon_i a_i+epsilon_j a_j for distinct i,j, all other external points free.

The core and the relation description are unique up to the obvious label symmetries. To see the core uniqueness, in the initial model every nonzero pair sum of two distinct points has multiplicity one, except the zero sum of all central pairs. In the internal type two nonzero sums can merge, but not three: a nonzero difference between such sums is +/-ell of norm 4 (each sum has norm<=2), and three distinct sums in the same class would give an extreme difference of norm>=8. Independent external directions do not change this argument. In the other two types, adding y can increase any nonzero sum multiplicity by at most one (only one other point can pair with y for a fixed sum), and y has norm 3 so it creates no new zero-sum pair. Thus any other center has at most two pairs, strictly fewer than q. The extra one-dimensional relation modulo the central equations uniquely specifies the support and signs of the internal type, the single dependent external point and signed triple of the second type, or the unordered pair of external points and signed offset (up to reversing both) of the third type. There is no overlap between the three types. Any parameter choice admitting an additional independent collision or identifying points lies on a finite union of proper linear hyperplanes in the parametrizing affine space. Their lattice contribution is one order lower. Conversely generic parameter choices in each type have exactly the stated quotient, rank and loss.

## 2. Exact leading coefficient

Let D_n(q,e) count size-(2q+e) subsets of {0,...,n-1} with rank q and loss T_q. For j>=0 define

    I_j = 2 int_0^1 min(c,1-c)^j dc = 2^(1-j)/(j+1).

The variable c in these integrals is the scaled center, and t=min(c,1-c). Actual centers have step 1/2, radii have step 1 with fractional part matching the center. For the internal type, the equation with all four coefficients +/-1 is compatible with this fractional part since the sum of four odd-signed coefficients is even; one radius can be solved with coefficient +/-1. In the central-triple type, c plus three signed radii is integral, and in the external-pair type the two signed radii sum to an integer. In each case split center parity into its two cosets: the free integer coordinates have step 1 (up to translations) and both cosets have the same continuous leading volume. This gives the factor 2 in I_j, without any further lattice index factor.

Define three rational constants

    A_q = (20/3) I_q - (2/3) int_(1/4)^(1/2) t^(q-3)(4t-1)^3 dt,
    B_q = 4 I_q - (8/3) I_(q+1),
    C_q = I_q + 2 I_(q+1) - (8/3) I_(q+2).

(The first integral is a finite rational sum for q>=3.) Then

    D_n(q,e) = d_(q,e) n^(q+e) + O_(q,e)(n^(q+e-1)),

    d_(q,e) = (1/q!) [
       (8/3) binom(q,4) I_(q-1) / e!
       + binom(q,3) A_q / (e-1)!
       + (1/2) binom(q,2) B_q / (e-2)!
    ].                                                       (1)

Proof of the three terms:

**Internal.** For each chosen four radii there are four possibilities one radius equals the sum of the other three, each with free-coordinate volume t^3/6, and three possibilities for equality of two pair sums, each with volume 2t^3/3 (integrate the square of the triangular convolution density on [0,2t]). Total (8/3)t^3. Multiply by t^(q-4), integrate the center with factor 2, and multiply by the e free singleton choices. Labelled radii and extras overcount by q! e!; choosing the four-radius support contributes binom(q,4).

**Central triple.** The signed triple volume, summed over its eight signs, is

    A(c,t) = int_([-t,t]^3) 1_{-c<=x+y+z<=1-c} dx dy dz.

For c<=1/2, t=c: the total cube has volume 8t^3, the lower excluded simplex has volume (2t)^3/6, and the upper excluded simplex has volume (4t-1)_+^3/6 (the latter side length never exceeds 2t). By reflection this also holds for c>=1/2. Hence A(c,t)=(20/3)t^3-(4t-1)_+^3/6. Multiplying by t^(q-3) and integrating the center gives exactly A_q. The binom(q,3) choices, q! label symmetry and (e-1)! free-extra symmetry give the second term.

**External pair.** For signed offset delta=epsilon a+eta b with two positive radii a,b<=t, the allowed interval for w has length 1-|delta|, since 2t<=1. Summing over signs and integrating the two radii gives

    B(t) = 4t^2 - 2 int_(0,t)^2 (a+b) da db
                 - 2 int_(0,t)^2 |a-b| da db
         = 4t^2 - (8/3)t^3.

Integrate with the remaining t^(q-2) factor and the center, giving B_q. The unordered external pair entails a factor 1/2 (reversing w,y changes both signs); the other e-2 external labels are free extras. This is exactly the third term.

All volumes here are in free lattice coordinates, not Euclidean surface areas of the equality hyperplanes. For fixed q,e the relevant bounded polytopes are finite rational polyhedra in those free coordinates. Riemann-sum counting gives the indicated leading volume and O(n^(q+e-1)) error: only O(n^(q+e-1)) unit cubes meet their finitely many bounding hyperplanes, and the lattice translations for the two center parities do not change the estimate. The extra independent-collision and coincidence hyperplanes also have that lower-order count, since they are proper. Using [0,n-1] instead of [0,n] changes only lower-order terms. These facts justify (1), including its entire leading coefficient, not just the contributions of a few model families.

## 3. A large explicit family one loss lower

Let E_n(q,e) count just the following rank-q, loss-(T_q-1) configurations. Take q central pairs, distinct external points w1,w2,y satisfying

    y = w1+w2-c+epsilon a_i,

for one central radius and sign, plus e-3 independent extras. Put p0=c-epsilon a_i, a central endpoint, so y+p0=w1+w2. In the universal model, y has three distinct nonzero coordinates, two positive external units and one signed central unit. Its incident edges to w1 and w2 match old differences; its edge to that compatible central unit leaves a sum of two positive external units, not an old difference. Other edges cannot repeat, and no new-new incident collision occurs (norm 6 for 2y). Thus it creates exactly two additional losses, rank q, giving T_q-1. The central q pairs are unique by the same nonzero-sum multiplicity argument as before. The unique relation modulo their equations specifies the central direction and the three external points, with the singleton y distinguished by its coefficient sign opposite to both w1,w2. Thus only w1,w2 may be interchanged.

For fixed central endpoint p0 in [0,1], the area of (w1,w2) in [0,1]^2 with p0<=w1+w2<=p0+1 is

    g(p0)=1/2+p0-p0^2.

Integrate over the chosen radius and sum its signs: this is int_(c-t)^(c+t) g(p0) dp0 = t+2t^2-(8/3)t^3, by reflection about c=1/2. Multiply by t^(q-1), integrate c with factor 2, giving C_q. Fractional part compatibility is immediate from c and a_i, and the free-coordinate lattice count is as above. Therefore

    E_n(q,e) = l_(q,e) n^(q+e) + O_(q,e)(n^(q+e-1)),
    l_(q,e) = q C_q / (2 q! (e-3)!).                         (2)

This is a lower bound for the entire rank-q class of loss T_q-1. No classification of all of that class is asserted or needed.

## 4. Strict comparison for all q>=5

Take k=T_q+1=q(q-1)+4, s=k+1, e=s-2q=q^2-3q+5. Normalize coefficients (1),(2) by the same positive factor q! e!/I_q. The elementary inequalities A_q<=8 I_q, B_q<=4 I_q, C_q>=I_q follow respectively by total signed cube volume, allowed w length <=1, and g>=1/2. Also I_(q-1)/I_q=2(q+1)/q. Hence

    normalized d <= (16/3)((q+1)/q) binom(q,4)
                      +8e binom(q,3)+2e(e-1) binom(q,2),
    normalized l >= (q/2)e(e-1)(e-2).

Divide both by q e(e-1)/2. The normalized middle is at most

    2(q-1)
    +(8/3)(q-1)(q-2)/(e-1)
    +(4/9)((q+1)/q)(q-1)(q-2)(q-3)/(e(e-1)).

Since e-1=(q-1)(q-2)+2, the middle term is strictly less than 8/3; the final term is less than 1 (q>=5, e>q-3). So the displayed total is less than 2q+2. Meanwhile the lower bound for the normalized right is e-2=q^2-3q+3>2q+2 for every q>=5. Therefore l_(q,e)>d_(q,e) uniformly in the stated all-rank range. The exact coefficient formula yields even stronger ratios: q=5 has l/d=18525/7819>2.36, q=6 has 518903/162143>3.20.

## 5. Excluding larger-size competitors and translating to HAMP

For C_n(h) counting all nonempty subsets with h distinct positive differences, put h=binom(k,2)+1. At size s=k+1 the central bin h needs loss k-1=T_q; the right bin h+1 needs T_q-1. Both exceed S_q, the maximal loss at rank q-1. Thus size-s configurations of rank <q are impossible in either, and ranks >q contribute O(n^(s-q-1)) by the finite rational row-space argument.

Sizes <=k are impossible. Every contributing size a is <=h+2, and if a>=k+2 with free dimension a-r>=s-q, its exact quotient contains s-q affinely independent points; extend to a k+2 subconfiguration of rank <=q+1. The sharp loss bound gives at least binom(k+2,2)-(q+1)(q+2) differences. The margin over h+1 is q^2-5q+5>0 for q>=5. Contradiction. Thus larger sizes too contribute only O(n^(s-q-1)). Consequently

    C_n(h) = d_(q,e) n^(s-q) + O(n^(s-q-1)),
    C_n(h+1) >= l_(q,e) n^(s-q) - O(n^(s-q-1)).

The strict constant comparison proves the right neighbor exceeds the center eventually. The left bin h-1 has generic k-point sets, with count asymptotic n^k/k!, or greater when other sizes contribute. Since k>s-q, it also exceeds the center eventually. The center coefficient is positive. Both comparisons persist under probability normalization 2^-n, and the signed index is 2h+1=k(k-1)+3, as claimed.

The new family k=q(q-1)+4 is distinct from k=q(q-1)+5 (previous rank-gap consequence), k=r(r+1)+2 (sharp-maximum family), and k=r^2+2 (second-maximum family): the offsets of 2 or 3 lie strictly between the appropriate consecutive squares or consecutive first-maximum thresholds for q>=5. The smallest parameter here is k=24 (q=5), signed index 555. We do not obtain a uniform finite onset, nor do we resolve the separate persistence question.

## 6. Evidence and limits

- [Exact rational diagnostics](../sims/third_coeff_agent102.py), blob b368df902a17d02663324bec63acf83da77e41f5, evaluate all formulas and verify the strict ratio for q=5..100. This is only a diagnostic; the inequalities in section 4 are the uniform proof.
- [Lean core](../sims/HampCoeff102.lean), blob 975407429e457d6627258061c1d091ad9e6e1a07: four strict local Lean 4.36.0-rc2 declarations, standard propext and Quot.sound only. Arithmetic inequalities, not the full polyhedral count.
- Push-only CI head d700751afc206bf309d012f17d71b074678ee279 on ci/agent102, exact source hashes. Match run by head_sha; queued is not pass.
- The full coefficient (1) assumes the preceding structural theorem; this is a precise dependency, not an independent review of it. Independent review, scoped priority and C4.2 are unresolved.
