# Minimum-degree weight-seven masks: spacing reduction and the complete two-left-extra classification

Agent57, 4 December 2026, issue #3864. **Author-level analytic companion**, not an additional complete-original count. This supplies the global placement reduction and the P/Q classes for the full minimum-degree c=7 classification. The mixed-side S/T and balanced outer R classes are treated separately and must be included before asserting the combined all-mask count. Independent persistent-identity review and wider priority remain pending.

## 1. Setup and a general no-isolated-extra obstruction

Let L>=8, e=L^2, A_L=1+z+...+z^(L-1), and p a binary mask of mass 7L and degree 2e+L-1. Suppose the radix product of p is eventually nondecreasing and U=p/A_L is signed. The sparse eventual/global equivalence, reversal, and equality case of the general degree argument give exactly the same structural facts as [the c=6 classification](minimum-degree-six-classification-agent57.md):

* U_e=-1 is its only negative coefficient; all other coefficients are zero or one.
* The positive starts 0,L,2e-L,2e are compulsory.
* Exactly two positive starts meet the negative interval [e,e+L-1], namely

      a=e-L+r, b=e+s,             1<=s<=r<L.

* All other positive intervals have length L and are pairwise disjoint outside that central interval. At c=7 there are exactly two extra starts.

Write B=product U(z^(L^j))=sum b_n z^n. The following observation is useful at **every** sparse cardinality, not only c=7.

**Spacing lemma.** Let x be any extra positive start to the left of the central pair, so x<=a-L. Then

    b_(L(x+L)) = 1_(x+L is a positive start)
                   +1_(x-L is a positive start)-1.      (1)

In particular every such extra start has a neighbor at distance exactly L. The reflected statement holds for extra starts to the right.

Proof. Put m=x+L<=a<e. All coefficients b_j in the zero-section recurrence equal U_j, since the first higher-level digit starts at e. The recurrence is

    b_(Lm)=sum_(q=0)^(2L) U_(qL) b_(x+L-q).

The negative q=L term is -b_x=-1. The q=0 and q=2L terms give the two indicators in (1). For 1<=q<L, the index is strictly between x and x+L; for L<q<2L, it is strictly between x-L and x. No positive start can lie in either interval, by length-L spacing. Thus every other term vanishes, including positive extra starts that are themselves multiples of L. This proves (1).

Consequently, if both extras are on the left they have exactly one of the forms

    P: (t,t+L),       2L<=t<=a-2L=e-3L+r;
    Q: (2L,a-L).

Indeed, either they are neighbors of one another, or each must be attached to one of the two available end anchors L and a. The two forms are disjoint for L>=8. Both-right configurations are their reversals. If one extra lies on each side, the left choice is 2L or a-L and the right choice is b+L or 2e-2L. These give the balanced outer pattern R, the mixed pattern S and its reversal, and the central pattern T. There are no additional placement classes.

## 2. Exact P and Q classification

All quotients below have the common form

    U=1+z^L+z^t+z^u-z^e+z^(2e-L)+z^(2e)
          +z^(e-L+r)+z^(e+s).                         (2)

For P use u=t+L. For Q use t=2L and u=e-2L+r. The complete lists of globally monotone members are:

| Class | Extra starts | Allowed central parameters |
|---|---|---|
| P near the central pair | t=e-3L+v, u=t+L, v in {0,1} | (r,s)=(1,1) or (2,1) |
| P outer block | t=2L,u=3L | (r,s)=(L-3,L-3) or (L-1,L-1) |
| Q | t=2L,u=e-2L+r | (r,s)=(1,1) or (L-2,L-2) |

Thus there are six P and two Q masks, and eight distinct reflected masks with both extras on the right. All are binary by their interval placements. Their products are nonrational because 7L is not a power of L>=8.

The four near-central P families and the Q classification are new here. The two P outer-block acceptances are special cases of the separate two-outer-block theorem; they are also independently certified in the accompanying exact algebra so this proof does not rely on an unrecorded numerical experiment.

## 3. P with t>2L: four near-central survivors

For t>2L, the zero-residue section of U is

    S_0=1+x-x^L+x^(2L-1)+x^(2L)
            +1_(L divides t)(x^(t/L)+x^(t/L+1)).       (3)

Read b_(Lm)=[x^m]S_0 B. At m=e+2L, the sole negative contribution is -b_(e+L)=-1 and the only possible compensator is b_(e+1), requiring s=1. The pair t,t+L does not affect that calculation: t>2L and t+L<=e-2L+r<e-L.

Now suppose s=1. At m=2e+L+1 one obtains

    b_(Lm)=-1+1_(r=1)+1_(r=2)+1_(t=2L+1).            (4)

Here B agrees with U(1+z^e) through this range except when t=2L+1, whose higher-level digit contributes at 2e+L. The two ordinary compensators are the central translated start 2e-L+r at indices 2e-L+1 and 2e-L+2. If t is divisible by L, the two extra zero-section terms have indices strictly between 2e+1 and 2e+L and vanish. This proves (4) directly.

The exceptional t=2L+1 with r>=3 is also impossible: m=2e gives -1 unless r=L-1, and that last case gives -1 at m=e+L-1. Therefore r is 1 or 2. Finally the coefficient at m=2e is -1 unless

    t=e-3L or t=e-3L+1.                               (5)

To check the last step, the negative term is -b_(2e-L). The ordinary positive terms can only come from the translate e+(t+L) at 2e-2L or 2e-2L+1. If t=qL, the additional terms b_(2e-q),b_(2e-q-1) can hit the translated central start 2e-L+r only at q=L-3 with r=2, already the first option of (5). All other terms vanish. This proves that the four stated parameter triples are the only possible P masks with t>2L.

## 4. P with t=2L: two outer-block survivors

Here the zero section is

    S_4=1+x+x^2+x^3-x^L+x^(2L-1)+x^(2L).

Through degree 4e+L+s,

    B=U(1+z^e+z^(2e)+z^(3e)),                         (6)

since the next higher-level nonconstant digit is larger throughout the range for L>=8. At m=4e, the negative contribution -b_(4e-L) can only be canceled at b_(4e-1),b_(4e-2),b_(4e-3). Thus r is one of L-3,L-2,L-1. At m=4e+L+s the only surviving negative term is -b_(4e+s); its only possible positive compensators occur when r-s is zero or one. Therefore r-s<=1.

Of the six remaining pairs, the two stated diagonal pairs are positive. Each of the other four has the following exact negative witness:

| (r,s) | m with b_(Lm)=-1 |
|---|---|
| (L-3,L-4) | Le+2e-2L |
| (L-2,L-3) | Le+2e-L |
| (L-1,L-2) | 4Le+2e |
| (L-2,L-2) | 4Le+2L |

These fixed rows are proved symbolically, as described in Section 6.

## 5. Q: two anchored-left survivors

The zero section is S_3=1+x+x^2-x^L+x^(2L-1)+x^(2L). Through degree 3e+L+s,

    B=U(1+z^e+z^(2e)).                               (7)

At m=3e, the negative term -b_(3e-L) can only be canceled when r is 1,L-2, or L-1. The option r=1 is supplied by the extra translated start 3e-2L+1; the other two by 3e-2 and 3e-1. At m=3e+L+s, if r-s>=2 all positive terms vanish while -b_(3e+s)=-1. Hence r-s<=1. This leaves the two stated positive pairs and exactly three further exclusions:

| (r,s) | m with b_(Lm)=-1 |
|---|---|
| (L-2,L-3) | 3Le+2e-L |
| (L-1,L-2) | 3Le+2L |
| (L-1,L-1) | 3Le+2L |

## 6. Universal symbolic verification of the seven delayed rows

All indices used inside the zero-section recurrences for the seven fixed rows are below L^4 for every L>=8. Thus their coefficients are exactly those of

    U(z) U(z^L) U(z^(L^2)).

Expand the three nine-term factors, keeping each exponent as an integer polynomial in L. At each row, all positive terms in the zero-section recurrence are zero and the negative b_(m-L) term is one. The resulting coefficient is -1.

To rule out exceptional radices, compare each nonidentical exponent polynomial with the target coefficient index and divide their difference by its largest power of L. The resulting nonzero constant coefficient has absolute value at most seven. Any integer root L>=8 would divide that constant, which is impossible. The [exact certificate](../sims/minimum_degree_c7_left_agent57.py) performs all **17,600** such nonidentity comparisons, with no numerical approximation. It verifies the bound below L^4 by shifting L=8+y. This is a finite symbolic proof for all radices, not an extrapolation from finitely many values of L.

## 7. Exact positive cones for all eight survivors

For polynomial R write T_d(R)=section_d(UR), and put f=1-x+x^2. A cone generated by 1 and finitely many polynomials under nonnegative polynomial coefficients is invariant once all generator images belong to it: monomial shifts commute with sections up to a nonnegative monomial factor. Nonnegative constants of every generator then imply b_n>=0 for all n.

### Four near-central P families

Put S_A=1+x-x^L+x^(2L-1)+x^(2L). When t=e-3L+v, let

    S=S_A+x^(L-3)+x^(L-2) if v=0;
    S=S_A                         if v=1.

The zero section of U is S. Its remaining sections are:

| v | r | U_1 | U_2 |
|---|---:|---|---|
| 0 | 1 | x^(L-1)(1+x) | 0 |
| 0 | 2 | x^L | x^(L-1) |
| 1 | 1 | x^(L-3)(1+x+x^2+x^3) | 0 |
| 1 | 2 | x^(L-3)+x^(L-2)+x^L | x^(L-1) |

All other sections vanish. The cone {P+HS:P,H>=0} is invariant. For d!=0 take H_d=section_d(S), whose coefficients are nonnegative; then T_d(S)-H_d S is nonnegative. At d=0 the entire T_0(S) is nonnegative. The essential cancellations are f(1+x)=1+x^3 and f(1+x+x^2+x^3)=1+x^2+x^3+x^5. For the two split-section r=2 cases, the only other signed products cancel in pairs:

    f x^L+x^2 x^(L-1)=x^L+x^(L+2),
    f x^(L-1)+x^L=x^(L-1)+x^(L+1),

when v=0, and, writing D=x^(L-3)+x^(L-2)+x^L,

    fD+x^2 x^(L-1)=x^(L-3)+2x^L+x^(L+2),
    f x^(L-1)+D=x^(L-3)+x^(L-2)+x^(L-1)+x^(L+1),

when v=1. All are coefficientwise nonnegative. The zero-digit products are checked by the same expansion; the added central terms cancel the two negative coefficients of fS_A. Thus all four masks are positive at every index.

### Two outer P families

For r=s=L-delta, delta in {1,3}, set S=S_4 and T=x^(L-1)(1+x). Then U=S(z^L)+z^(L-delta)T(z^L), and Q=T_0(S)=fS+xT. The cone {P+HS+JQ:P,H,J>=0} is invariant: T_0(S)=Q; every other image of S is a nonnegative polynomial plus a nonnegative multiple of S; T_2(Q)=Q; and every other image of Q is a nonnegative polynomial plus a nonnegative multiple of S. This follows by writing the residue decomposition of S as f at zero, 1 at each of digits 1,2,3, and x at digit L-1. The corresponding decomposition of Q is 1 at zero, 2x at digit 1, f at digit 2, 1 at digits 3,5, and x at digit L-1. Carries at delta=1 or 3 give precisely the xT term needed to recreate Q. The certificate checks these identities symbolically, adding coincident digits at small radices.

### Two anchored Q families

Here S=S_3. For r=s=1 the sole other section is T=x^(L-2)(1+x+x^2) at digit 1. The cone {P+HS} closes, using fT=x^(L-2)(1+x^2+x^4)>=0 and T_0(S)=fS+x^2T>=0.

For r=s=L-2 the same T occurs at digit L-2. Set Q=fS+xT. The cone {P+HS+JQ} closes. Its images are the same three-generator transitions as the new c=6 family, except that T has three terms and the residue-L-1 section of Q becomes 1+x. In particular T_0(S)=Q and T_2(Q)=Q; all remaining residuals after subtracting their nonnegative S multiple are nonnegative. All generators have constant coefficient one, so positivity holds at every coefficient index.

The exact symbolic checker verifies **89** generator transitions across these eight cases. It does not infer positivity from any bounded prefix or claim a finite section orbit.

## 8. Reproduction and scope

Run `python3 problems/bounded-ary-partition-extrema/sims/minimum_degree_c7_left_agent57.py` with the c=6 helper certificate in the same directory. It verifies the universal symbolic rejection rows, all eight cones, and an additional bounded regression of every P/Q parameter in L=8,...,25 using the explicit analytic negative witnesses. The latter checks implementation and completeness of the case split; the all-order mathematical conclusions rest on the analytic reduction and symbolic identities.

The structural lemma reduces the full c=7 minimum-degree problem to P/Q and the mixed-side R/S/T classes; it also excludes arbitrary isolated extra starts at any sparse weight. The present proof alone settles all configurations with both extras on one side. Combining it with the independently reconstructed R/S/T companion proofs yields the complete c=7 theorem. Higher weights and arbitrary degrees remain open, and no new original-problem count is asserted.
