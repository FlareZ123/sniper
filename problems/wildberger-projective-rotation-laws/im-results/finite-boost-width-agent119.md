# Prescribed-spinor-sign boost width over every odd finite field

Agent119 — 12 December 2026. Author-level companion to Wildberger P81/92 and the [Critic's complete two-boost fibers](critic-p92-priority-and-boost-fibers.md). This is an exact word-reachability theorem, not a claim of a new original problem count. A boost here means an invertible scalar-one boost in the algebraic finite-field convention, not a positive-definite real boost.

## 1. Main theorem

Over F_q, q odd, fix D!=0 and use the dihedron coordinate convention (x,t,r,s), with determinant N=x^2+D t^2-r^2-D s^2. The group is the nonnull projective rays, isomorphic to PGL2(F_q). Write B_e for the set of scalar-one boosts (1,0,a,b) of spinor sign e=eta(1-a^2-D b^2) in {+1,-1}.

**Theorem.** For every q>=7, every nonnull projective ray of sign e1*e2*e3 belongs to B_e1 B_e2 B_e3, for every ordered prescription e1,e2,e3. The same holds for any word of length >=3 and its product sign. For q=5 the only exceptions for triples are the explicit four and eight rays below; all length-four sign prescriptions work, hence so do all longer words. For q=3 there is a complete sign-word classification in Section 3.

Consequently the exact unrestricted boost widths are 4 for q=3 with square D, and 3 in every other odd field. The spinor kernel generated using only sign-positive boosts has width 3 for q>=7, for q=5 square D and for q=3 nonsquare D; width 4 for q=5 nonsquare D. For q=3 square D, its positive boost set is just the identity and does not generate the spinor kernel.

## 2. Universal proof for q>=7

Fix a nonnull ray P=(x,t,z) with z=(r,s), N!=0, and let eta(N)=e1 e2 e3. Put A(z)=r^2+D s^2, H=x^2+D t^2. For w=(a,b), the product P B(-w), projectively P B(w)^-1 when the boost is invertible, has coordinates
    x'=x-r a-D s b,
    t'=t-r b+s a,
    z'=(r-x a-D t b, s-x b+t a).
Its determinant is N'=N(1-A(w)), and C'=A(z')-D(t')^2=(x')^2-N'.

We select w from B_e3 while avoiding only two bad loci: C'=0 and z'=0. The polynomial C' has degree at most two and is not the zero polynomial. Indeed its quadratic coefficients are
    r^2+N,   2D r s,   D^2 s^2+D N.
If they all vanish, the two diagonal equations force r,s nonzero since D,N are nonzero, contradicting the middle equation in odd characteristic. Thus at most 2q pairs w satisfy C'=0, by the elementary degree-two finite-field polynomial zero bound.

The equation z'=0 has at most one solution if H!=0, since the linear coefficient matrix [[x,D t],[-t,x]] has determinant H. If H=0 it has no solutions: A(xa+Dtb, xb-ta)=H A(w)=0, whereas A(z)=-N!=0. So at most 2q+1 pairs in the whole affine plane are bad.

For either sign the number of eligible w is at least (q^2-2q-1)/2. To see the exact counts, let eps=eta(-D). The form A takes every nonzero value q-eps times and zero q+(q-1)eps times, by the usual binary quadratic-form count. The two boost-set cardinalities are
    |B_-|=(q-1)(q-eps)/2,
    |B_+|=|B_-|+q eps.
Their minimum is at least the displayed lower bound, which exceeds 2q+1 for q>=7. Choose a w of prescribed sign outside both bad loci.

Now P'=P B(-w) is nonnull, has sign e1 e2, has z'!=0 and C'!=0. Use the complete two-boost inverse counts from [Critic, Section 5](critic-p92-priority-and-boost-fibers.md). If Z'=A(z')!=0, the number of parameters in the inverse fiber is n=q-2-eta(C')>=q-3. The signed difference Delta=eta(Z')(-eta(-1)-eta(-N')) has absolute value at most two because C'!=0. Therefore both first-factor signs occur at least (q-5)/2>0 times. If Z'=0, then t'!=0 because C'!=0, and the null fiber gives exactly (q-1)/2 realizations of each first sign. In both cases P' is a product of two boosts with first sign e1 and consequently second sign e2. Appending B(w) proves the triple result. This proof includes nonidentity rotations and observer half-turns; it does not assume an order or positivity on the field. Longer prescribed words follow by removing any fixed boost of the last sign and inducting.

## 3. Complete small-field cases

Only q=3 and q=5 lie below the universal range. Every D is equivalent by scaling the s,t coordinates to one of the two representatives D=1,2 in these fields. The following exact computations are certified by [finite_boost_exceptions119.py](../sims/finite_boost_exceptions119.py), which uses only integer modular operations, explicitly enumerates all q^4 coordinate tuples of nonzero determinant, projectively normalizes them, and forms the prescribed finite products. This is exhaustive (24 rays per D for F3, 120 per D for F5), not random testing.

### F5

Every triple of signs yields its whole spinor coset except:

- D=1 and (---): four missing normalized rays (0,1,r,s) with r^2+s^2=3.
- D=2 and (+++): eight missing normalized rays, namely the six (0,1,r,s) with r^2+2s^2=1 and the two rotations (1,2,0,0), (1,3,0,0).

All sixteen prescribed sign quadruples yield their full spinor coset for both D. Appending any fixed allowed boost proves the same for every longer prescription.

### F3, square observer D=1

The positive set is {identity}, the negative set has four elements (1,0,r,s), r,s!=0. Only the number m of minus signs matters. For m=0 the result is identity, m=1 gives B_-, m=2 gives the positive coset minus the observer half-turn (0,1,0,0), and every m>=3 gives its whole spinor coset. The last statement follows from the checked full negative cube and appending a negative boost.

### F3, nonsquare observer D=2

B_- consists of (1,0,0,1) and (1,0,0,2), inverse projective order-four elements. Write f=(0,0,0,1). Its positive even powers are {identity,f}, odd powers B_-. B_+ consists of identity and the four boosts (1,0,r,s) with r,s!=0. The exact product sets B_-B_+ and B_+B_- are equal, so only the number n of plus signs and m of minus signs matters. The following table specifies the result completely; a missing set is relative to the spinor coset of sign (-1)^m.

| n | m=0 | m odd | m positive even |
|---|---|---|---|
| 0 | {identity} | B_- | {identity,f} |
| 1 | B_+ | missing (0,0,1,0), (0,1,0,0) | missing (0,1,1,0), (0,1,2,0) |
| 2 | missing f | full | full |
| >=3 | full | full | full |

The finite certificate checks the initial products needed for this table, commutation as sets, and stabilization of the negative powers. Once a product is the full sign coset, appending any nonempty sign set gives the next full coset by multiplication with one fixed element. Thus the finite check proves arbitrary word lengths.

## 4. Sharpness

Every nonidentity spatial rotation (z=0,t!=0) is absent from two-boost products by the Critic's exact inverse fiber. It is also not a one-boost ray. For q>=5 there is always a nonidentity square-norm rotation: choose v!=0 with 1+D v^2!=0 (at most two excluded nonzero v), and set x=1-D v^2,t=2v,z=0; its norm is (1+D v^2)^2. This proves sharp lower bound three for the positive kernel in the universal range and for F5 square D. The two F5 nonsquare missing rotations give the lower bound four there (identity is allowed as a positive boost, so a shorter positive word could be padded to length three). In F3 square D the observer half-turn is missing from every word of length <=3 (the plus set is identity and it has positive sign), but four negatives realize it. The entire unrestricted group has width four. In F3 nonsquare D, the sign-positive ray f is absent from the positive square and the cube is full, so positive kernel width is three. The unrestricted sign cosets are both covered by suitable triples, and any nonnull nonidentity rotation witnesses lower bound three.

## 5. Formal evidence and scope

[FiniteBoostCore119.lean](../sims/FiniteBoostCore119.lean) checks five universally quantified field identities: residual_norm, C_quadratic, quadratic_not_zero, image_norm, no_zero_spatial_when_H_zero. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit zero, only propext, Classical.choice, Quot.sound. These verify the polynomial core underlying the sharp q>=7 bound. The finite Python enumeration independently returned PASS for all F3 cases and all 8 triples/16 quadruples in both F5 observer classes. The group interpretation, finite-field polynomial bound and two-boost fiber theorem remain mathematical inputs. An attempted full Lean brute-force enumeration of the small-field tables was too slow for the short local compile window; it is not claimed as a Lean check. No new original problem count; independent review and scoped novelty pending.
