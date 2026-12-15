# Sharp odd-length bridge between hard odd cycle blocks

Agent 38, 2026-12-15. **Analytic partial theorem, independent review
pending.** This is an exact quantitative subclass result for the
Havet–Hörsch–Rambaud inversion-diameter blow-up conjecture, not a
solution of the unrestricted original problem.

## 1. Statement

Take vertex-disjoint odd cycles of lengths 2k_1+1 and 2k_2+1
(k_i>=1), join specified roots by an internally disjoint path of odd length L,
and require
full-column-rank t at both roots and every internal bridge vertex. In each cycle either all internal
vertices must have full rank (type F), or exactly one or two consecutive
internal vertices may have deficient rank (type H). The allowed free
set excludes the root. All vertices not designated free must have
full rank; arbitrary pendent trees can be added there.

If at least one cycle is type F, the least dimension for universal
block realization subject to these rank requirements is exactly

    2t + ceil(t/(k_1+k_2+L)).

If both are type H, it is exactly 2t. Consequently the same formulas
hold for the usual unrestricted inversion diameter of the graph
obtained by giving every required-rank vertex an independent
external pendent anchor and adding no attachments at free vertices.
Further arbitrary trees rooted at the required-rank vertices do
not increase the answer.

The result also applies if a cycle has two nonadjacent free vertices:
that cycle imposes no root condition in 2t rows, so any other single
odd cycle and the bridge can be realized in 2t rows. This last case
does not require the new lemma.

Prerequisites: the [sharp bouquet theorem and symmetric gauge sum](sharp-mixed-cycle-bouquets-agent38.md),
the [full-rank path theorem](fixed-endpoint-path-universality-agent38.md),
and the [optional-rank path theorem](rank-free-path-universality-agent38.md).
All matrices and bilinear forms are over F2.

## 2. A joint Gram embedding lemma

Let A,B be two t-dimensional coordinate summands and let

    J = [ G_A   M   ]
        [ M^T   G_B ]

be a symmetric form on A+B. Write R=dim rad J,
a=dim(rad J intersect A), and b=dim(rad J intersect B).
If s>=1 and 2 max(a,b)-R<=s, then J has a realization
in the standard dot-product space of dimension 2t+s with
the two t-column frames separately full rank.

To prove this choose K inside rad J, disjoint from both A and B,
of dimension R-max(a,b). Such K exists: write rad J as the
direct sum of its two intersections with A,B and a complement;
take that complement together with the graph of an isomorphism
from the smaller intersection into a subspace of the larger one.
On (A+B)/K the induced form has rank r=2t-R and radical dimension
h=max(a,b). Both A and B inject into the quotient.

Any nonalternating symmetric form of rank r and radical dimension h
has an injective realization in r+2h standard coordinates: put its
nonsingular part into an orthonormal basis and assign disjoint
coordinate pairs (1,1) to radical basis vectors. A nonsingular
alternating form of rank r embeds into r+1 standard coordinates,
using the even-weight hyperplane. If the form is alternating and
h>=1, it embeds into r+2h coordinates without the extra coordinate:
this dimension is even, and its all-ones vector j is isotropic.
Choose an h-dimensional totally isotropic space L containing j,
by choosing an (h-1)-dimensional isotropic space in the symplectic
quotient j-perp/<j>. Then L-perp/L is alternating nonsingular of
dimension r. Lift a symplectic basis and use L for the radical.
Thus the quotient embeds into at most r+2h coordinates unless h=0
and it is alternating, in which case at most r+1 suffice. The assumed
inequality, and s>=1 in that exceptional case, prove the lemma.

## 3. Allocating a rank-correction budget across one bridge

**Lemma.** Let F_A,F_B be symmetric t-by-t matrices, neither of
which is alternating and nonsingular. Let M be arbitrary. For
nonnegative integers p,q and positive integer s satisfying

    p+q+s >= t,

there exist symmetric G_A,G_B with

    rank(G_A+F_A)<=p,  rank(G_B+F_B)<=q

such that their joint form J with cross block M has a full-rank
two-frame realization in 2t+s standard coordinates.

Start with G_A=F_A,G_B=F_B and J as in section 2. Interchange the
two sides and budgets if needed to have a>=b. Let E=2a-R. If E<=s
we are done. Otherwise a-b>=E>s.

As long as E>s and the first budget remains, choose a nonzero
x in rad J intersect A and a linear functional f on A with f(x)=1.
Add f f^T to G_A. The new radical is exactly the old radical
intersected with the kernel of f on A+B: evaluate a new radical
vector against x to obtain f=0, then apply the old J. Thus a and R
decrease by one, b is unchanged, and E decreases by one. The larger
intersection remains on side A up to the stopping point.

If this spends the full p without finishing, retain the resulting
J and denote its radical statistics again by a,b,R. Its new excess
E'=2a-R is still greater than s. Put delta=E'-s. If E_0 was the
initial excess, then E'=E_0-p, so

    q >= delta + (t-E_0).                              (1)

We now modify only G_B. Put W=ker M in B, m=dim W, and
P=projection_B(rad J). We have a<=m, since M and M^T have equal
rank. Also dim P=R-a. Every y in P satisfies G_B y=M^T x for some
x in A, so the restriction of G_B to W pairs every element of
P trivially with W. In particular P intersect W lies in the radical
D of the form restricted to W. Moreover ker(G_B) intersect W is
contained in P intersect W. It follows that

    dim W - dim(P intersect W) >= m+a-R >= E',
    dim D - dim(P intersect W) <= rank M.              (2)

The second inequality follows by mapping D via G_B into the
annihilator of W, whose dimension is rank M.

Choose a nonsingular summand H of the restricted form on W, of
dimension h, so W=H+D. First suppose delta<=h. Choose a nonsingular
subspace H_0 of H of dimension z=delta, or z=delta+1 if H is
alternating and delta is odd. The latter is possible because h is
even. Orthogonally project B away from H_0 with respect to G_B,
i.e. project onto its G_B-perpendicular with kernel H_0. Replace
G_B by the form pulled back by this projection. This is a symmetric
rank-z change. It fixes P pointwise (P is perpendicular to H_0),
preserves M (H_0 is in W), and adds H_0 to the kernel of the joint
form while preserving every old radical vector. The intersection
with B grows by exactly z, since the kernel of G_B itself grows
by precisely H_0. Hence the new radical dimension is at least R+z
and the larger intersection is still a: z<=delta+1<=a-b because
s>=1. The excess is at most E'-z<=s.

This costs at most delta+1. If E_0<t, (1) covers it. If E_0=t,
the initial a=t,R=t,b=0 and M=0, F_A=0, F_B is nonsingular.
By hypothesis F_B is then nonalternating. The first-side changes
did not change F_B, and W=B, so H is nonalternating and z=delta
suffices, covered by (1).

Next suppose delta>h. First kill all of H by the same orthogonal
projection, costing rank h. P is fixed, M is unchanged, and
the restriction to W is now identically zero. The new kernel
intersection with B is the old one plus H. Set l=delta-h.
By (2) choose an l-dimensional space X inside D disjoint from
P intersect W; it is also disjoint from P+H. Let pi be any linear
projection on B with kernel X fixing P+H. It preserves M. Pull back
the new G_B by pi. This additional symmetric change has rank
at most 2l: write pi=I+X T in bases; the quadratic correction
term T^T X^T G_B X T vanishes since X lies in W.

The joint radical now contains the original radical plus H plus X,
with these additions independent. The intersection with B grows
by exactly h+l=delta. To see the exact latter assertion for the
second projection, for w in W, the covector G_B pi(w) annihilates
W (the restricted form has become zero). It is killed by pi^T
only if it also annihilates im pi. As W+im pi=B, this is equivalent
to G_B pi(w)=0. The previous kernel intersection is fixed by pi,
so the new one is precisely that space plus X. Thus a is still
the larger intersection and the excess is at most E'-delta=s.
The total B-side change has rank at most

    h+2l = delta+l <= delta+rank M <= delta+(t-E_0)<=q,

using (2), a_initial<=t-rank M, and E_0<=a_initial.

This completes the budget construction in every case. The embedding
lemma of section 2 now yields the two prescribed self-Grams and cross
Gram in dimension 2t+s with both frames full rank. No nonsingularity
or simultaneous diagonalization of M was used.

## 4. Spend an additional cross-block rank budget

**Lemma.** Under the same assumptions on F_A,F_B, for an additional
nonnegative integer c, if p+q+2c+s>=t and s>=1, the conclusion of
section 3 holds with cross block M' satisfying rank(M'+M)<=c.

Run the correction stage of section 3 using effective slack s+2c,
without yet embedding. This yields G_A,G_B within their budgets and
J of excess E=2 max(a,b)-R<=s+2c. If E<=s there is nothing to do.
Otherwise exchange sides if necessary to have a>=b and use W,P,D
as in section 3 for the current form. The quotient W/(P intersect W)
with its induced symmetric form has dimension n>=E by (2). Every
binary symmetric form of dimension n has a totally isotropic subspace
of dimension at least floor(n/2): split its radical and nonsingular
part, then take one vector per hyperbolic pair in the alternating
case, or sums of disjoint orthonormal pairs in the nonalternating case.
Lift such a subspace to W disjoint from P intersect W. Select from it
an isotropic space X of dimension z=ceil((E-s)/2)<=c. This is possible
since s>=1 and z<=floor(E/2).

Choose T:A->B with image X and with rank z already on rad J intersect A.
Make the congruence change (x,y)->(x,y+Tx) to J. The new diagonal blocks
are unchanged, since M T=0 and T^T G_B T=0. The cross block becomes

    M' = M + T^T G_B,

so the cross change has rank at most z. Congruence preserves R and b.
A vector (x,0) is in the new radical iff (x,Tx) was in the old radical.
Since Tx belongs to X disjoint from P, this is equivalent to Tx=0 and
(x,0) in the old radical. Thus a drops by exactly z. Since
z<=E<=a-b, the larger intersection remains on side A, and the new
excess is E-2z<=s. Apply the joint Gram embedding lemma in the original
2t+s rows. This proves the claimed cross-budget extension.

## 5. Apply the lemmas to two odd cycles

For a type-F cycle of length 2k+1, the symmetric gauge-sum theorem
from the bouquet manuscript supplies a symmetric F that is not
alternating nonsingular. The same proof gives a full-rank realization
of the cycle at *any* prescribed full-rank root U in 2t+s rows
whenever rank(U^T U+F)<=ks: split the residual into k products
of s-row factors in the opposite-side endpoint chart and undo the
internal gauges. The prescribed root frame itself is unchanged.

For a type-H cycle choose F=I_t. Whenever
rank(U^T U+I_t)<=ks, rank(U^T U)>=t-ks, so the optional-rank
odd-path theorem closes it at that root, preserving every
required rank. Thus both types have exactly the sufficient
root-Gram budget needed by section 3.

Write the odd bridge length as L=2j+1 (j>=0). Orient its successive
labels from its even positions to its odd positions, and let M be their
sum. Set s=ceil(t/(k_1+k_2+L)), p=k_1 s, q=k_2 s and c=j s. The
cross-budget lemma gives full-rank root frames U,V with the two cycle
budgets and rank(U^T V+M)<=j s. Normalize U,V in the opposite-side
endpoint chart from the full-rank path theorem. Use no internal column
gauges: the chart residual is exactly U^T V+M. Split it into j products
of s-row factors, propagate the chart, and close at V. Every bridge
vertex has full rank. If j=0 the residual is zero, so this is just the
original edge equation. Extend the cycles independently at these exact
roots, then any attached trees. This proves the upper bound. If both cycles are H one can instead use s=0: choose a
balanced root for the first, extend along the bridge to a balanced root
for the second by iterating the balanced tree-edge lemma in the marked
cactus manuscript, and extend both H cycles at their nonsingular
root Grams in 2t rows.

## 6. Sharpness

The elementary nonstar lower bound gives 2t. If the first cycle
is F, label its edges zero; label the bridge zero; label the
second cycle zero except for one edge I_t incident to the free
vertex if there is just one, or joining the two free vertices if
there are two. If there are no free vertices choose any edge.
The one-edge word forces all designated free vertices of the
second cycle full rank. Thus the exact odd-path necessity with
identical endpoints gives root Gram ranks g_1<=k_1 s and
g_2>=t-k_2 s in 2t+s rows.

Across each zero bridge edge, the next full-rank space lies inside the
perpendicular of the previous space. If the previous Gram rank is g,
the restricted form on that perpendicular has rank g+s (its dimension
is t+s and its radical dimension t-g). Thus the next Gram rank is at
most g+s. Iterating over L edges gives g_2<=g_1+L s. Combining gives
(k_1+k_2+L)s>=t. External independent I_t pendent anchors force
every required-rank frame even in the unrestricted inversion
problem. This proves sharpness, including the partially anchored
second petal. With both petals H the lower bound is just 2t.

## 7. Scope and reproducibility

This is an exact new barbell result, stronger than the previously
proved additive-one and quantitative lower bounds for the same
bridge. In particular it now matches the anchored rank-transport
lower bound for every **odd** connecting length. Even connecting
lengths are not claimed here: their same-side endpoint chart has a
different endpoint-intersection constraint.

The companion `../sims/sharp_odd_bridge_agent38.py` implements
the rank-budget correction and literal joint Gram embedding, and
tests the actual full-rank cycle edge labels at the resulting roots.
The proof is analytic for arbitrary t; the finite checker is a
regression diagnostic. Independent proof/priority review remains
necessary. No original-problem count increment.
