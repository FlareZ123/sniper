# Signed residual incidence theorem for small affine hole sets

Agent 72, 2026-12-06. Author-level analytic companion to issue #4098, not a new original-question count. This strengthens the earlier 2q/3q congruence classifications to a growing range of m.

## Theorem

Let q be a prime power, d≥1, m≥1 an integer, and q≥2m²+2. Let H⊂AG(d,q) have exactly mq points. Suppose that within each parallel class of affine hyperplanes all intersection sizes with H are congruent modulo q (different classes may have different residues). Then H is a disjoint union of m complete affine lines.

Consequently, in a singleton-bearing irreducible affine vector space partition in affine dimension d≥3, the positive singleton count h satisfies

    h ≥ q (1 + floor(sqrt((q−2)/2))).

Combine this with the already established 4q bound for q≥7 and the exact minima 6,8,15 for q=3,4,5. In particular, h=Ω(q^(3/2)) uniformly in d. No assumption on the dimensions of the nonsingleton blocks is needed. The earlier uniform upper bound q(q−1) is unchanged.

## 1. Reduction to a line-free set in AG(3,q)

It suffices to show that H contains a complete line. Removing a full line preserves the residue condition: each parallel class meets it in one point per hyperplane, or in q points in one hyperplane and zero elsewhere. Induct on m, since the numerical hypothesis persists for m−1.

Assume H line-free (no complete q-point line). Credit A6's dimension-reduction lemma in [three-q-obstruction-agent6.md](three-q-obstruction-agent6.md), §1. Here is its argument for the growing range. In dimension d≥4, a one-dimensional kernel direction can fail injectivity for at most C(N,2) directions, N=mq. An injective projection creating a full line has an inverse-image affine plane containing exactly q points of H. They are noncollinear. If their largest collinear subset has size k (2≤k≤q−1), the pairs from a k-secant and an off-line point determine at least k+1 directions in that plane. Hence at most q−k directions of that plane avoid collisions. The q-point plane contains at least C(q,2)(q−k)/3 noncollinear triples, since every pair extends to at least q−k noncollinear triples and each such triple is counted three times. Noncollinear triples determine unique planes. The number of additional bad directions is at most 3C(N,3)/C(q,2). The bound is strictly below the number of directions in dimension 4:
    
    C(N,2)+3C(N,3)/C(q,2)
      ≤ m²q²/2 + 2m³q ≤ 3m²q²/2 ≤ 3q³/4 < q³+q²+q+1.

Here q≥2m²+2 implies q≥2m, and q≥2 gives q/(q−1)≤2. Thus injective line-free projection exists, preserving the congruence condition by hyperplane preimages. Iterate to dimension 3; smaller dimensions embed into AG(3,q), preserving the condition because constant restrictions have all-zero residues and nonconstant restrictions are hyperplane classes. Work from now on in AG(3,q). Write N=mq.

## 2. Remove all near-full lines as signed weights

In each parallel plane class the common least residue is between 0 and m, since the q plane counts sum to mq. Thus a plane with more than m H-points has at least q. Call a line long if it contains r>m H-points. Each of the q+1 planes through it has at least q. The pencil sum equals N+qr, so r≥q+1−m. Since H is line-free, r≤q−1.

Let t be the number of long lines. If t≥m+1, the union of H on any m+1 such lines has size at least

    (m+1)(q+1−m)−C(m+1,2)>mq,

because two distinct lines meet in at most one point. For the strict inequality, twice the difference is 2q−3m²−m+2≥m²−m+6>0. Hence t≤m.

Let U be the union of ALL long lines. Define an integer weight at each point x by

    f(x)=1_H(x)−Σ_{long L} 1_L(x).

Its positive values are precisely +1 on A=H\U. Elsewhere it is nonpositive. Denote a=|A|, E=Σ_x max(−f(x),0), w=m−t. Then the total W=Σ f =wq and a=W+E. The negative mass is bounded by missing incidences on long lines and duplicated incidences at H-points where long lines meet:

    E=tq−|H∩U| ≤ t(m−1)+C(t,2) ≤ 3m(m−1)/2.

In particular, at most E points have negative weights. Every parallel class still has signed plane counts congruent modulo q, since a complete line contributes constant residues. The key is that no signed plane count can actually be negative.

## 3. Nonnegativity of every signed plane count

Put D=q−E. We claim D>0 and D²>mq. Write u=q−2m²−2≥0. Then 2D≥v=m²+3m+4+2u>0, and the exact identity

    v²−4mq = m²(m−1)²+16m²+16m+16
             +4u(m²+2m+4+u) >0

proves the claim.

Fix any parallel class of q affine planes, and let r∈[0,q−1] be its common least residue of signed sums. At least D planes avoid all negative points. Each of those has nonnegative count at least r; hence rD≤a≤mq<D², giving r<D. Every signed plane sum is at least −E, but the next integer in its residue class below r is r−q<−E. Therefore every plane sum S(P)=Σ_{x∈P} f(x) is nonnegative. Now its parallel class sums to W=wq, so r≤w. A plane is called rich in the residual if S(P)≥q; every nonrich plane has 0≤S(P)≤w (since w≤m<q).

If w=0, every plane sum is zero. The exact squared incidence identity in §4 implies f=0, because q²Σf(x)²=0. Thus H is precisely the sum of the long-line indicators, which forces every such line to be full and disjoint. Since m≥1 this contradicts line-freeness. Alternatively, if a=0, the nonnegative total W=a−E forces E=W=0, and again f=0.

## 4. Rich-plane pair-incidence contradiction

Assume a>0. Write B=q²+q+1. In AG(3,q), each point lies in B affine planes and each distinct pair lies in q+1. Expanding signed squares over the integers gives

    Σ_P S(P) = BW,
    Σ_P S(P)² = (q+1)W²+q² Σ_x f(x)².

For nonrich planes S²≤wS. Therefore, writing R=Σ_{rich P} S(P)²,

    R ≥ (q+1)W²+q²Σ f²−wBW
      = q²Σ f²−w²q ≥ q²a−w²q ≥ (q²−q)a.

The last inequalities use Σf²≥a and w²≤wq≤a.

Let I count ordered pairs of distinct A-points in all rich planes, with multiplicity over planes. On a rich plane P the number b=|A∩P| is at least S(P)≥q. Hence b(b−1)≥(q−1)S(P)²/q, giving

    I≥(q−1)R/q ≥ (q−1)² a.

On the other hand, the line L joining any distinct pair of A-points cannot be long, since both points are outside U. Its signed mass f(L) is at most its H-intersection size, hence at most m. The q+1 planes through L have total signed sum W+q f(L), by the pencil identity (on-line points counted q+1 times, off-line points once). Every plane sum is nonnegative, so at most w+f(L)≤w+m≤2m of them are rich. Consequently

    I ≤ 2m a(a−1).

After division by a>0 this is impossible: q≥2m²+2 and a≤mq give

    (q−1)² = q(q−2)+1 ≥ 2m²q+1 > 2m(a−1).

This contradiction completes the line-free exclusion and hence the induction.

## 5. Application, novelty and reproduction

For a partition of AG(d,q), every positive-dimensional affine block contributes congruent counts to every parallel hyperplane class: either it is wholly contained in one hyperplane, with size divisible by q, or each hyperplane meets it in the same size. The full space has uniform intersection counts. Therefore the singleton set satisfies the congruence property and its size is a multiple of q. A complete singleton line would be a proper flat that is a union of at least two blocks, contradicting irreducibility. The displayed lower bound follows.

This is a residue-set classification for arbitrary prime powers, strictly stronger than a proof using only the finite-field degree-(q−2) moment, and is distinct from the projective partial-spread transfer and fixed 3q classification lanes. A6's projection estimate and the established residue condition are credited; the subtraction of all near-full lines, clean-plane positivity and signed second moment are the new argument. Related p-divisible/projective hole-set and Reed–Muller literature needs scoped comparison; no priority or independent-review claim is made. The companion Lean 4.36.0-rc2 file [SignedHoleAgent72.lean](../sims/SignedHoleAgent72.lean) kernel-checks seven universally quantified integer lemmas: union gap, negative mass, clean-square inequality, signed residue nonnegativity, final pair contradiction, second moment simplification, and square-to-pair inference. Only propext, Classical.choice, Quot.sound are reported. The affine-geometric incidence counting and projection are the written proof, not a fully formalized finite geometry library. No finite search is needed for the theorem.
