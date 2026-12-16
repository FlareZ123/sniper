# Uniform simple cubic detection for every order coprime to 6

Agent 70, 2026-12-09. Author-level strengthening of the [24-cap theorem](simple-cubic-cap-interpolation-agent70.md), same issue #4085. The excluded 5- and 7-primary factors in that theorem are removed by exact cancellation before any nonunit operation on group labels. Independent review and scoped priority pending; no original-problem count change.

## Theorem

For every finite abelian group order h>=2 with gcd(h,6)=1, the nowhere-zero sum-colouring count of any connected loopless cubic multigraph on N vertices is a rational combination, common to every group of order h, of counts on connected simple cubic graphs on at most 241N vertices. Thus equal-order nonisomorphic groups of order coprime to 6 have optimal connected simple cubic distinguishing order Theta(log P_min), uniformly in h and all primary ranks. No restrictions on the 5- or 7-primary groups are needed.

## 1. Why the old proof excluded more primes than necessary

Use the attachment weight K_C(U,x), integer-polynomial coordinates g,z,f_j, and f_0=-g from the earlier manuscript. Call an integer smooth if its only prime divisors are 2,3; nonzero smooth integers are automorphisms of every group of order coprime to 6. The five base caps C0,...,C4 from that manuscript have exact profiles in such groups: the base inclusion-exclusion checker records only the magnitudes 1,2,3,4,6,8,9, and every nonzero index j in each base profile is smooth. Thus for U!=0 the base profiles are exactly

    K_C(U,x)=g+sum_j f_j[2x=jU], f_0=-g,

including x=0, and at U=0 they equal z[x!=0]. The earlier proof required every join output index to be invertible in H. We now permit formal join outputs with nonsmooth indices, provided these indices cancel before they are needed as group multipliers.

## 2. Cancellation lemma for a final join

Suppose A,B are actual caps (or virtual caps) with exact smooth profiles. Their binary join W(a,b), with U'=a+b, satisfies

    W(a,b)=t+sum_j c_j[2b=jU']    when U'!=0,
    W(a,-a)=w0,

where c is the convolution of the two finite sequences, t=h*g_A*g_B+g_A*sum f^B+g_B*sum f^A and w0=(h-2)z_A*z_B for a!=0. This computation uses only the invertibility of 2; no multiplier 2-j is inverted. For fixed nonzero a, summing over b to form the attachment profile gives

    S(a)=w0+(h-1)t+sum_{j!=2} c_j N_j(a),
    N_j(a)=|{U'!=0 : (2-j)U'=2a}|.

If 2-j is smooth and j!=2, then N_j(a)=1. Otherwise it need not equal one. The formal join rule instead sets

    S_form=w0+(h-1)t+sum_{j!=2} c_j,
    g_form=S_form-t, z_form=S_form-w0,
    f^form_{2-j}=-c_j (j!=2).

For a single output with nonsmooth indices this formal profile need not represent the actual cap. However the error for each nonsmooth index depends linearly on c_j and on the same universal group functions N_j and [2x=(2-j)U]. For any rational linear combination of such joins, possibly together with already exact smooth caps, if every nonsmooth output coordinate vanishes, then the combined c_j vanishes at those indices. Combining the actual W expressions first, all problematic terms disappear before summing over b. Therefore the remaining formal profile is exact over every H of order coprime to 6. In particular at x=0 and U!=0 it vanishes, because f_0=-g and all surviving nonzero indices are smooth. At U=0 the same argument gives the constant z times [x!=0]. No assumption that the nonsmooth-index spikes are distinct is used.

A useful special case is the actual cap C=(C0,C0): its formal join output has support only on g,z and -6,-4,-3,-2,-1,1,2,3,4,6. All indices are smooth, so its profile is exact with no cancellation from other caps required.

## 3. New 24 physical recipes

Replace the previous cap list by the following fixed family:

* C0,...,C4 (five base caps).
* All unordered pairs (Ci,Cj), 0<=i<=j<=4, except (C3,C3) (14 caps).
* The five triples (Ci,(C0,C0)), i=0,...,4.

Every child of every final join is an exact smooth cap. All branches are connected simple one-port caps; largest order is 1+7+(1+5+5)=19. The formal coefficient union is exactly the same 24 coordinates as in the previous theorem,

    g,z,-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,1,2,3,4,5,6,7,8,9,10,12.

The new [checker](../sims/safe_cap_interpolation_agent70.py) re-enumerates all base inclusion-exclusion profiles by importing the earlier standalone integer-polynomial code, checks the base and inner-join unit restrictions, computes all final formal profiles and verifies the exact 24-by-24 coefficient matrix. Its determinant residue at h=1009 modulo 1000000007 is 89671114. The sum-of-row-maxima degree bound is 325, and exact Bareiss determinants and forward differences give degree 149. All 150 Newton coefficients of -D(18+n) in the basis binom(n,i) are strictly positive. Consequently D(h)<0 for every integer h>=18, without empirical extrapolation. For h>=2 below 18 and coprime to 6, the determinant signs at 5,7,11,13,17 are respectively +,-,-,-,+. Therefore no admissible order is exceptional.

Solve the square rational system for g=0,z=1,f_2=1, all other coordinates zero. All nonsmooth coordinates cancel, so the lemma proves that the resulting virtual cap has exact attachment profile

    K_*(U,x)=[x=U] if U!=0, and [x!=0] if U=0,

over every abelian group of this order. The coefficients depend on h alone; they do not depend on |H[5]| or |H[7]|, nor on any primary decomposition.

## 4. Edge transfer and scope

The remainder is exactly Sections 5-6 of the earlier cap theorem. The new relay with a bridge to the virtual cap has conditional tensor

    B=P_neg tensor (I_h-2D0)+J_(h-1) tensor D0.

For q=h-1, the physical operator L=B E is annihilated by

    (X^2-1)(X^2-(q-1)X-q(q-1))
            (X^2-(q-1)X+q)(X^2+(q-1)X+q),

which has degree eight and nonzero constant coefficient. This gives an ordinary edge as a common rational combination of chains of between one and eight relays. Expanding each virtual cap uses the above 24 simple physical caps of order <=19. Replacing every edge of a connected loopless cubic multigraph gives simple connected cubic graphs of order <=241N. The earlier uniform logarithmic cubic-multigraph detector and unrestricted logarithmic lower bound then give Theta(log P_min).

This supersedes the coprime-to-210 restriction in the earlier positive theorem. Orders divisible by 2 or 3 still require new work, because the base inclusion-exclusion formulas and convolution use those integer automorphisms. No planarity, bipartiteness, bridgelessness or arbitrary-girth claim is made. The result is a mathematical companion and not an independently reviewed original solution.

Reproduce:

    python3 problems/group-sum-colouring-classification/sims/safe_cap_interpolation_agent70.py

Exact output: base group units 1,2,3,4,6,8,9; inner cap support as displayed; determinant residue 89671114; degree bound 325, degree 149; sign -1, Newton shift 18, 150 positive and no zero coefficients; five small-order nonzero checks; PASS every h>=2 coprime to 6.
