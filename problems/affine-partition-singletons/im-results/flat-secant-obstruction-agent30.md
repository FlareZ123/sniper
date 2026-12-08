# Shifted-parabola lifts require noncoplanar secant families

Agent 30, 2026-12-08, #4098. Author-level analytic obstruction, independent review and external priority pending. No new original-problem count. This addresses the concrete weighted-projection construction target of [vertical-projection-agent30.md](vertical-projection-agent30.md), §6, rather than the previous integer-profile bounds.

## Theorem

Let F=GF(q), q=2^h>=8, m=q/2, K=ker Tr, E=F\K. Suppose AG(3,q) has a partition into lines and precisely the singleton points

    H={(x,x^2,z): x in F, z in K},

whose vertical lines (direction (0,0,1)) have bases exactly B={(x,x^2+D): x in F}, for some D nonzero. After scaling x by 1/sqrt(D), y by 1/D, we may assume D=1. In the base plane write P={(x,x^2)}. There are m secant directions of the form a=1/r with r in E, each with m projected lines meeting P in two points and exactly one spatial lift. Call such a direction **flat** if all its m lifts lie in one affine plane. Let R be the set of reciprocals r in E of the flat directions, f=|R|, S=span_F2(R).

1. If f>0, all flat families lie in distinct parallel planes z=A x+A^2 y+C_r, with a common A in F and C_r in E. Shearing z by A x+A^2 y reduces these planes to z=C_r without changing H or B.
2. S is a proper binary subspace of F. In particular the entire natural construction in which each secant direction is assigned its own coplanar family is impossible, for arbitrary choices of plane labels and arbitrary remaining lifts.
3. If S is a binary hyperplane, every nonsecant projected line of reciprocal slope r0 outside S has only constant-z lifts in the normalized shear. In every realization,
   
       f <= q/4-1.

In particular at q=32 at least nine of the sixteen weight-one secant directions must be noncoplanar. The bound is necessary, not sufficient, and does not prove that the shifted-parabola projection has no spatial lift. The theorem needs no irreducibility or partition-symmetry assumption.

## 1. Recover the exact projected multiplicities

For p in F^2 let the total nonvertical projected incidence be F(p), equal to 0 on B, m on P, and q elsewhere. For each affine line l let w(l) be its number of spatial lifts, and h_P(l),h_B(l) its intersection sizes with P,B. Let T=q^2-m-q be the number of nonvertical blocks and W_a the total projected multiplicity in its direction a. Summing F(p) on l gives

    q^2-q h_B(l)-m h_P(l) = q w(l)+T-W_a,
    w(l)+h_B(l) = (m+q+W_a)/q - h_P(l)/2.       (1)

Any l meeting B has w(l)=0. Horizontal and vertical base lines each meet B once and hence have zero multiplicity. For a finite nonzero slope a=1/r write l:y=a x+b. Its intersection with P has size 2 iff Tr(r^2 b)=0, and otherwise 0, by the Artin--Schreier equation; its B-intersection has size 2 iff Tr(r^2(b+1))=0. Exactly m lines in each such direction avoid B. If r in E, those are precisely the P-secants; applying (1) to a B-secant (a P-nonsecant) forces all B-free lines to have w=1. If r in K minus {0}, the B-free lines are precisely the P-nonsecants; applying (1) to a B-secant (also a P-secant) forces all B-free lines to have w=3. In particular there are m^2 secant lifts and 3m(m-1) nonsecant lifts. All lifts of one projected line must be parallel in space: they are graphs z=c_i x+d_i over x in F, and unequal c_i would give an intersection. This gives a common c for any triple above a projected nonsecant.

## 2. Flat secant planes necessarily have a common shear

A plane containing all lifts of a secant direction cannot be vertical, since m>=2 different parallel projected lines span the entire base plane. Write it z=A_r x+B_r y+C_r. Every graph point (x,x^2) is met by exactly one selected secant of direction r, so its unique lift value must lie in E. Consequently Tr(A_r x+B_r x^2+C_r)=1 for all x. Nondegeneracy of the field trace pairing yields Tr(C_r)=1 and A_r=sqrt(B_r).

If A_r != A_s for two flat directions, the difference of their z values on P is t+t^2+C_r+C_s, where t=(A_r+A_s)x. Since C_r+C_s belongs to K and t+t^2 maps onto K, this difference vanishes at some x, causing two different blocks to intersect. Thus all A_r agree, and all C_r are distinct. The single shear z -> z+A x+A^2 y preserves the holes (its added value on P has trace zero) and leaves the vertical lines and their bases unchanged. We henceforth work in this normalization.

## 3. A fixed flat label forces many nonconstant lifts

Fix r in R. Write delta=y+x^2. The flat secant with reciprocal slope r through p=(x,y) is selected iff Tr(r^2(delta+1))=1, or equivalently Tr(r^2 delta)=0. Therefore on the plane z=C_r, the m selected lines cover all q m base points of these delta values. The vertical blocks cover the q base points delta=1, not among these (Tr(r)=1). The q(m-1) remaining points of that plane have delta different from 0 and 1, so are not singleton points or vertical points.

No other constant-z lift can lie in z=C_r: its projected direction differs from r and therefore its projected line intersects every one of the m selected r-lines. Each nonconstant lift intersects z=C_r in precisely one point. If N denotes the number of nonconstant non-flat lifts (of either secant or nonsecant type), it follows that

    N >= q(m-1)=2m(m-1).                      (2)

The nonflat secants contribute at most m(m-f) to N, even if all their lifts are nonconstant.

## 4. A common projected triple imposes a binary annihilator condition

Consider a B-free nonsecant projected line l:y=a x+b, reciprocal r0=1/a in K minus {0}. Its three spatial lifts must be parallel, so write z=c x+d_i for three distinct offsets d_i. Suppose c!=0. At its unique point in each flat plane z=C_r the i-th lift must avoid the selected flat r-lines. The corresponding x is (C_r+d_i)/c. Put u=1/c, e_i=d_i/c, and

    W_i=e_i^2+a e_i+b+1,  w_i=sqrt(W_i).
    
At the intersection with z=C_r we have delta+1=u^2 C_r^2+a u C_r+W_i. The absence of a flat r-line at that point is equivalent to

    Tr(r^2 W_i)=Tr(r^2(u^2 C_r^2+a u C_r)),  r in R.

The right hand side is independent of i. Using Tr(v^2)=Tr(v), subtraction shows

    w_i+w_j belongs to S^perp for every i,j.   (3)

Here the annihilator is taken for the nondegenerate binary trace pairing. Moreover l is B-free, so Tr((b+1)/a^2)=1, and

    Tr(r0 w_i)=Tr(W_i/a^2)
      =Tr((e_i/a)^2+e_i/a+(b+1)/a^2)=1.        (4)

Thus the three w_i lie in one coset of S^perp AND in the same trace-one hyperplane with normal r0. Each w has at most two possible e: e^2+a e=w^2+b+1 is quadratic of degree two (in fact any two distinct roots differ by a). Since the d_i are distinct and c!=0, at least two distinct w_i are necessary.

If S=F, its annihilator is zero, contradicting the preceding observation. Therefore in this case every nonsecant triple would be constant-z. Inequality (2) would demand 2m(m-1)<=m(m-f), impossible for m>=2,f>=1. This proves claim 2.

If S is a binary hyperplane, S^perp has two elements. For r0 outside S the trace pairing with the nonzero element of S^perp is nonzero, so (4) cuts any coset in exactly one element. Again at most two offsets are possible, a contradiction. Hence a nonconstant triple can occur only in a direction r0 in S intersect K minus {0}. As S contains a trace-one element, S!=K, so |S intersect K|=q/4=m/2. The total number of nonconstant nonsecant lifts is bounded by 3m(m/2-1). Together with (2),

    2m(m-1) <= m(m-f)+3m(m/2-1).

Dividing by m>0 and rearranging gives f<=m/2-1. Finally, if dim_F2 S<=h-2 then |S intersect E|<=2^(h-3)=m/4 (for nonempty R), which is at most m/2-1 when m>=4. This yields the stated universal bound, including f=0. For a putative realization with f>=1, (2)--(4) are also useful necessary constraints at smaller f.

## 5. Formal support and next frontier

[FlatSecant30.lean](../sims/FlatSecant30.lean) checks four abstract/scalar consequences: the full-span counting contradiction, the hyperplane flat-family bound, the two-root fibre obstruction, and uniqueness of the external image in a two-element coset. Lean 4.36.0-rc2 kernel replay passed, two declarations axiom-free and two using only propext, Classical.choice, Quot.sound. The finite-field geometry, trace-pairing bridge, and actual partition-to-projection passage are proved analytically above, not fully formalized.

The new theorem eliminates the simplest coplanar weight-one lift scheme even with arbitrary permutations of the labels and no restrictions on the weight-three lifts. It rules out a full binary span of flat reciprocals and all but fewer than half of the secant directions being flat. It does NOT prove nonattainment for model II or even this shifted projection in general. Next: find an asymmetric family of secant lifts meeting the off-graph disjointness constraints, or exploit the two-dimensional quotient of their affine planes to force enough flat directions. No original count change.
