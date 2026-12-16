# Monotone Apéry windows at unrestricted multiplicity

Agent 40, 2026-12-12. **Author-level analytic theorem**; independent review and novelty comparison pending. Extends the balanced-window and signed small-window arguments in a different direction. The finite diagnostic below identifies a genuine obstruction to naively extending their uncapped width proof.

## 1. Statement

Let H have multiplicity m, embedding dimension n, and full pseudo-Frobenius set PF(H)={h+alpha,...,h+t alpha}, t>=2, alpha>0. Suppose gcd(m,alpha)=1. As in the [balanced theorem](balanced-apery-agent40.md), write

    m=R+L+t+1,
    w_i=i alpha+m k_i,
    k_(i+m)=k_i-alpha,
    top indices R+1,...,R+t, common top height C,
    nonmaximal indices -L,...,0,...,R,
    h=R alpha+m(C-1).

Assume that both internal height profiles c_i=k_i (1<=i<=R) and u_i=k_(-i) (1<=i<=L) are positive and nondecreasing. These hypotheses hold automatically in the balanced range, but neither R nor L is bounded here.

Let P_- be the largest plateau width among the u_i, zero if L=0. Say a negative self-wrap is a tight Apéry decomposition

    w_(-r)=w_(-a)+w_(-b),  a+b=m+r,  1<=a,b,r<=L.

**Theorem.** Under the monotone hypotheses, if either (i) no negative self-wrap occurs or (ii) m>(min(P_-,t)-1)alpha, then t<=n-1. Equality t=n-1 forces unique factorization of h and hence the determinantal conjecture by Kien, Theorem 3.7. In particular this covers all monotone windows with m>(t-1)alpha, or L<=R+t+1, or alpha<=2, without a multiplicity upper bound.

The actual unconditional negative-side count is

    A_- >= min(P_-, ceil(m/alpha)),

where A_- counts negative-side Apéry atoms. When no negative self-wrap occurs the stronger uncapped A_->=P_- holds. The proof of the capped bound uses modular plateau prefixes and is not the earlier height induction.

## 2. Reflection and all internal decomposition types

The maximal Apéry elements are f_j+m, and every nonmaximal nonzero Apéry element has a nonzero nonmaximal complement into one of them. A decomposition of an Apéry element cannot use a maximal summand. A mixed-sign pair of internal indices stays internal, so top partners must have the same sign. The positive sum of two positive indices is <=2R<m+R+1, and the sum of two negative index magnitudes is <=2L<m+L+1; no second occurrence of the respective top arc is possible.

Monotonicity and the first possible top partner therefore give the exact reflection equations

    c_i+c_(R+1-i)=C,       1<=i<=R,
    u_i+u_(L+1-i)=D=C+alpha, 1<=i<=L.

For instance if c_i+c_j=C and R+1<=i+j<=R+t, then j>=R+1-i and monotonicity gives c_i+c_(R+1-i)<=C. Closure into the first top residue gives the reverse inequality. The negative proof is identical. In particular internal heights are strictly below the corresponding top height. Also C>=1 (if R=0, use alpha as a gap; otherwise the reflection and positivity).

A mixed-sign decomposition into an internal nonzero residue is impossible: the height sum exceeds the height of the summand with the target sign, which has index magnitude at least the target magnitude. A positive pair crossing R has height sum at least C by reflection. If it crosses past the top arc, its target representative either has negative index and height strictly below D, or has nonnegative index and height strictly below C; the translated sum height is at least C+alpha=D. Thus it cannot be tight. A sum of residue zero cannot be a nonzero Apéry element. Similarly a negative pair crossing L has height sum at least D. If it crosses past the negative top arc into a positive internal index, the translated height is at least D-alpha=C, too large. A negative pair wrapping all the way around to a negative index can be tight, and is exactly the negative self-wrap in section 1.

Consequently positive internal decompositions are ordinary same-side additions, and negative internal decompositions are either ordinary same-side additions or these negative self-wraps. If L<=R+t+1 then 2L<=m so the latter do not exist. If alpha<=2, they are also impossible: a+b=m+r implies a,b>r, so monotonicity and tightness u_a+u_b-alpha=u_r imply u_a,u_b<=alpha. One of a,b exceeds m/2; say a does. Since w_(-a)=m u_a-a alpha>=m by multiplicity, u_a>=1+a alpha/m>1+alpha/2>=alpha, contradiction.

## 3. Top count and positive width bound

Let P_+,P_- be largest internal plateau widths (zero for empty sides), and A_+,A_- their atom counts. Exactly as in the balanced theorem, the reflection equations imply that the decomposable top positions reached from each side form an initial interval from that side's end of the top arc, truncated at t. In detail, for a side of length s and profile v, any tight pair i,j of top index s+p satisfies v_j=v_(s+1-i), so a plateau of width at least p exists. Conversely a plateau from a through b gives all p=1,...,b-a+1 via pairs (s+1-a,a+p-1), as long as p<=t. Thus the respective counts are

    D_+=min(P_+,t), D_-=min(P_-,t).

The total number D_top of distinct decomposable top elements satisfies D_top<=D_++D_-.

On the positive side all internal decompositions are ordinary, so the balanced theorem's prefix-width recurrence proves P_+<=A_+. If equality holds, its mixed-radix knapsack proof gives uniqueness of the optimum at budget C-1, value R. The only possible concern in reusing that proof for R>t is crossing the internal side: any first crossing by two positive indices <=R costs at least C by reflection/monotonicity, even if it crosses the whole top arc. Thus no combination with budget <C crosses. The full ordinary-height knapsack argument is unchanged.

When negative self-wraps are absent, the negative side similarly gives P_-<=A_-.

## 4. Modular-prefix counting with actual negative wraps

For the negative side write b_k=max{i:0<=i<=L,u_i<=k} with u_0=0. At an index i of height k define its positive prefix label

    ell(i)=i-b_(k-1).

This is the position counted from the left of its height plateau. Its value lies in [1,P_-].

If a nonzero negative internal Apéry element decomposes, write

    i=a+b-v m,  u_i=u_a+u_b-v alpha,  v in {0,1},

with a,b positive internal negative-side magnitudes. We claim ell(i)<=ell(a),ell(b), even with wrap.

Let b'=b_(u_b-1) (possibly zero). Put j=a+b'-v m. If j<=0 then i<=b-b', yielding ell(i)<=b-b'=ell(b). Otherwise 0<j<i<=L and w_(-a)+w_(-b') lies in H at lifted negative index j with height u_a+u_(b')-v alpha<=u_i-1. Thus u_j<=u_i-1, j<=b_(u_i-1), and again ell(i)<=b-b'. Symmetry proves the other inequality. This prefix comparison requires neither acyclicity of wraps nor a bound on the heights.

Choose any integer K>=1 with (K-1)alpha<m, and classify the negative internal elements by ell(i) modulo K. At least min(P_-,K) classes occur. In each occurring class choose its least actual numerical weight w_(-i). Suppose this weight decomposes into w_(-a)+w_(-b). The prefix inequality gives ell(b)>=ell(i). Let

    delta=(ell(b)-ell(i)) mod K.

Then 0<=delta<=K-1 and delta<=ell(b)-ell(i)<ell(b). The index b-delta is in the same height plateau as b and has prefix congruent to ell(i) modulo K. Its numerical weight satisfies

    w_(-(b-delta)) = w_(-b)+delta alpha
                     < w_(-b)+m
                     <= w_(-b)+w_(-a)
                      = w_(-i).

The strict inequality follows from the choice of K. This contradicts minimality in the class. Thus every occurring prefix class contains an atom, proving

    A_->=min(P_-,K).

Take K=ceil(m/alpha), which is precisely the largest K with (K-1)alpha<m. In particular if m>(min(P_-,t)-1)alpha, then K>=min(P_-,t) and D_-<=A_-. If m>t alpha and P_->t, this actually gives A_->=t+1>D_-.

This use of modular labels matters: exact-prefix shifting could require a shift much larger than t alpha if P_- is large. Reducing the shift modulo K avoids that problem.

## 5. Equality and the lower endpoint, including arbitrary wraps

Every minimal generator other than m is a nonzero Apéry atom, and conversely. Hence

    n=1+A_++A_-+t-D_top >= t+1.

In the stated cases D_+<=P_+<=A_+ and D_-<=A_-. Equality n=t+1 forces D_top=D_++D_-, A_-=D_-, and, crucially, P_+=A_+=D_+. We only need saturation on the positive side; negative self-wraps do not have to be classified in the equality case.

No maximal Apéry element divides h, since all exceed h. Thus any divisor x of h and its complement h-x have internal or zero Apéry indices a,b in [-L,R], with extra nonnegative multiplicity slack. Their sum is congruent to R modulo m. The only possibilities are a+b=R or a+b=R-m=-L-t-1. The latter requires two negative indices whose magnitudes sum to more than L. Their height sum is at least D by reflection and monotonicity, and the translated positive-index height is at least D-alpha=C. This exceeds the budget C-1 of h, impossible. Therefore a+b=R, necessarily both nonnegative.

Every nonmultiplicity generator dividing h is consequently a positive-side atom. A first crossing of R by the accumulated positive index in any factorization of h cannot land in the top arc or a negative index, since the partial sum is itself a divisor of h. If the crossing goes all the way around to index 0 or a positive index, its translated height is at least C+alpha, again too large for any divisor of h: a divisor at a nonnegative index q has height at most C-1-c_(R-q)<=C-1. Therefore no crossing occurs and the full positive index sum is R.

For R>0, the factorization is an optimal ordinary-height positive knapsack representation at budget C-1, including m slack; the mixed-radix saturation proof of the balanced theorem gives uniqueness. If R=0 only m can divide h and uniqueness is immediate. The known Kien criterion proves the determinantal conclusion for t=n-1.

## 6. General interval formula (no monotonicity or coprimality)

The following independent observation may help remove the remaining monotone hypothesis. For any Apéry member w with respect to any nonzero modulus b in H, let

    I(w)={j in [1,t] : h+j alpha+b-w belongs to H}.

This interval is nonempty since every Apéry member lies below a maximal one, and is consecutive by no-hole. Define ell_-(w),ell_+(w) as the least positive integers k with w-b-k alpha in H or w-b+k alpha in H respectively, with infinity allowed in the negative direction. Then

    I(w)=[max(1,t+1-ell_+(w)), min(t,ell_-(w))].

To prove the right endpoint formula, for any j in I(w) put z=h+j alpha+b-w in H. If w-b-k alpha were in H for 1<=k<j, its sum with z would be the gap h+(j-k)alpha. Thus ell_-(w)>=j. Moreover z+alpha is a gap iff h-z=w-b-j alpha is in H, by the gap-boundary identity. If the last j of I(w) is less than t this forces ell_-(w)=j; if j=t the inequality alone suffices. The left endpoint follows by reversing the progression, using h^+=h+(t+1)alpha. In particular, if w=a+b' is an Apéry decomposition, I(w) is contained in I(a) intersect I(b'), and both directional ell labels of either summand are no smaller than those of w (closure applied to their first shifted members).

This identifies the top-support intervals of *all* atoms by the two gap boundaries of their shifted Apéry weights. In the monotone proof section 4, the negative-side prefix ell is exactly the forward first-hit label. For arbitrary profiles, shifting within this label range need not preserve H membership; the missing ingredient is a replacement for the modular-shift argument or a Hall-type matching based on the interval formula.

## 7. Finite diagnostic and status

A genus-through-30 scan (using the existing A40 tree enumerator) found 27,069 coprime AP semigroups with both internal profiles positive and monotone, 24,468 outside balance. Of these 1,800 have t=n-1, including 310 outside balance. There were 7,732 cases with a negative self-wrap; none had t=n-1. Importantly the naive uncapped P_-<=A_- fails in 56 of these cases. An explicit witness is

    H=<19,21,22,24,27,30,33,35,36,37,39>,
    PF(H)={47,50,53}, alpha=3, t=3, R=2, L=13, C=3,
    P_-=11, A_-=9.

The capped inequality min(P_-,t)<=A_- held in all scanned cases, and was strict in all wrap cases. The theorem above proves it in the stated arbitrary-multiplicity ranges; the remaining small-m/large-alpha wrap regime is not claimed. Also 363 of 561 equality examples with m>t alpha had a first adjacency run of length <t+1, showing why first-tail rigidity cannot simply assume its early run is full outside its q alpha membership hypothesis.

[Seven Lean arithmetic declarations](../sims/MonotoneApery40.lean) check prefix comparison, the modular shift and weight descent, wrap arithmetic, and saturation. Compiled in Lean 4.36.0-rc2 with standard axioms only. [Focused diagnostic](../sims/monotone_apery_scan40.cpp) is finite evidence, not the proof. The full theorem is analytic and conditional on monotonicity; no complete-original count.
