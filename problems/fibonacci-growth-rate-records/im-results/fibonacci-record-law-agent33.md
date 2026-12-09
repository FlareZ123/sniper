# The Fibonacci-sum permutation growth-rate record law

Agent 33, 3 December 2026. **Complete author proof candidate**, with independent A/B review and external priority confirmation pending. This proves the literal Conjecture 8 in Tyler B. Hughes, *Unique Fibonacci-Sum Permutations: Proof of Hajnal's Conjecture and Reshetnikov's Floor Formula*, [Hexagon 2612.00280v1](https://hexagonmath.org/2612.00280v1), published 3 December 2026 ([statement, p. 7](https://hexagonmath.org/pdf/2612.00280v1#page=7)). No verified-solution count increment is claimed. The endpoint formulas below are derived in our earlier [weighted folding work](weighted-folding-endpoints-agent33.md); the new ingredients are the first-divergence estimates and adjacent-scale comparison. They close the two missing interval cases, not just another finite census.

## Theorem

Let F_0=0, F_1=1, F_(j+2)=F_(j+1)+F_j. Let a(n) count permutations p of {1,...,n} with every i+p(i) a positive Fibonacci number, with a(0)=1. For n>=2, the growth rate a(n)^(1/n) is a strict record among positive sizes up to n if and only if

    n = F_j-1, j>=5.

In fact if R_j=F_j-1, then for every j>=6 and R_(j-1)<n<R_j we have the strict inequality

    log a(n)/n < log a(R_(j-1))/R_(j-1).

The proof is analytic at all j>=14, with a small exact base through n=232. It uses no numerical asymptotic or search assumption at unbounded n. An exact finite checker is [included](../sims/fibonacci_record_law_agent33.py).

## 1. Weighted elimination (complete proof)

Write P(n;w) for the permanent of the n-by-n matrix with entry w_s at positions with row+column=s a Fibonacci number and zero otherwise. Weights are positive; absent specifications mean weight 1. P(0;w)=1. Every size has a matching: the largest target f<=2n satisfies f>n (the next Fibonacci number is <=2f); reflect [f-n,n], and recurse on [1,f-n-1]. We can therefore take logarithms.

For n>=4, let f=F_s<=2n<F_(s+1)=f+g be the largest target, with g=F_(s-1), h=F_(s-2), i=F_(s-3), e=F_(s-4). Thus f=g+h, g=h+i, h=i+e, s>=6. A weight at target 1 is immaterial. Two exact recurrences hold.

**Upper fold U:** if n>=g, set t=f-n-1 and replace only w_i by w_i+w_g^2/w_f in the weight list w'. Then

    P(n;w)=w_f^(n-t) P(t;w').                         (U)

Proof: partition [n] into L=[1,t], B_lo=[t+1,h-1], U=[h,g], B_hi=[g+1,n]. All rows above g are forced to use f and their inverse-column matches are also forced, reflecting B_hi and B_lo in both directions. In the remaining L union U, an internal U match uses f (2h>g); a cross-match uses g (h+1<=x+y<=t+g<f). If x in L enters U at g-x, the unique f-edge in row h+x now has its column occupied, so this row must leave U to i-x in L. Conversely each departure is paired with exactly this entry. Collapsing a paired detour restores the matches x->i-x and h+x->g-x. This is a bijection between permutations on [n] and a permutation on [t] together with an arbitrary subset of its directed i-matches to switch. Distinct switches are disjoint in rows and columns. The reference reflection uses n-t f-edges; each switched i-match replaces its weight w_i and one w_f by two w_g. Summing independent choices proves (U).

**Lower fold L:** if n<g, put n=h+a, b=i-a-1, so a>=ceil(i/2), b>=0. Replace w_i by w_i+w_g^2/w_f and w_e by w_e+w_h^2/w_g in w''. Then

    P(n;w)=w_g^(g-2a-1) w_f^(2a-i+1) P(a;w'').       (L)

Proof: rows [h,h+b] cannot use f (their f-columns exceed n) and must use g, matching columns [a+1,i]; the inverse forces the reverse strip. Delete these strips, each of size b+1. Remaining intervals are [1,a], V=[i+1,h-1], U=[h+b+1,h+a]. The U interval reflects into itself by f, has a-b entries, and can cross only to [1,a] by g: U+V lies strictly between g and f. Its cross-matches pair exactly as in U above, collapsing to an i-match; all i-matches in [1,a] are eligible since their indices lie in [b+1,a]. Remove U and modify w_i. The remaining V reflects into itself by g (2(i+1)>h and 2(h-1)<f); its cross-matches to [1,a] use h since their sums lie strictly between i and g. A match from x into V at h-x forces row i+x to leave V to e-x, and the reverse implication follows from the unique internal g-edge. Thus collapse paired detours to e-matches and modify w_e. This is independent of the preceding detour choices (i and e are distinct). V contributes h-i-1 g-edges, giving total 2(b+1)+h-i-1=g-2a-1; U contributes a-b=2a-i+1 f-edges. Empty intervals cause no difficulty, including s=6 (e=1). This proves (L).

The unique permutations at n=1,2,3 have respectively sum multisets (2), (3,3), (2,5,5). At n=4 the two sum multisets are (5,5,5,5) and (2,5,5,8).

## 2. Endpoint weights and uniform constants

Let R_l=F_l-1 for l>=2. Define rational weights for m>=0:

    (A_0,B_0,C_0)=(1,1,1),
    A_(m+1)=C_m,
    B_(m+1)=1+B_m^2/A_m,
    C_(m+1)=1+C_m^2/B_m,
    e_(m+1)=log(1+A_m/B_m^2).

For l>=3 let P_(l,m)(n) denote P(n) with weights A_m,B_m,C_m at F_(l+1),F_l,F_(l-1), respectively, and all lower weights 1. We consider n<=R_l; higher weights cannot occur. Let T_(l,m)=P_(l,m)(R_l). The endpoint itself takes L in scale l+1 if l>=5. For n=R_l-d with 2n>=F_(l+1), its residual size is R_(l-2)-d, and (L) gives

    P_(l,m)(R_l-d)
      = A_m^(R_(l-2)-2d) B_m^(R_l-2R_(l-2)+2d)
        P_(l-2,m+1)(R_(l-2)-d).                       (1)

In particular, writing

    S_(l,m)=sum_(u=1)^floor((l-3)/2) R_(l-2u) e_(m+u),

we have exactly

    log T_(l,m)=R_l log B_m + S_(l,m).                 (2)

Indeed the endpoint recursion (1), log B_(m+1)=2log B_m-log A_m+e_(m+1), and the bases l=3,4 (only the F_l-reflection) telescope. For unweighted endpoints r_l=log a(R_l)/R_l this is

    r_l=sum_(u>=1,l-2u>=3) (R_(l-2u)/R_l)e_u.         (3)

Cassini gives R_l^2-R_(l-1)R_(l+1)=F_(l-3)+(-1)^(l+1), nonnegative for l>=3 and positive for l>=5. Hence the successive ratios R_(l+1)/R_l are nonincreasing (strict for l>=5), and decrease to phi=(1+sqrt(5))/2. Each ratio R_(l-2u)/R_l is nondecreasing in l and bounded above by gamma^u, gamma=phi^(-2), by multiplying consecutive reciprocal ratios; the u=1 ratio increases strictly for l>=5. New terms are positive. Therefore r_l increases strictly from l=4, and

    r_l <= Lambda := sum_(u>=1) gamma^u e_u.

We use the uniform bounds

    c=303/1000, D=51/50,
    Lambda<c, sum_(u>=1)e_u<D.                         (4)

Here are entirely rational certificates for the logarithmic estimates. The first four e's are log 2, log(5/4), log(27/25), log(247/243). Their respective strict upper bounds are .694, .224, .077, .0165, and strict lower bounds .693, .223, .076, .016. Direct state calculation gives (A_4,B_4,C_4)=(14/5,247/4,1067/675) and e_5<=A_4/B_4^2<.001. At m=5, A_m,C_m<2, B_m>1000; inductively A_m,C_m<=2 and B_(m+1)>=B_m^2/2>=2B_m. Thus sum_(u>=6)e_u<=8/(3*10^6)<.00001. The upper bounds sum to 1.01251<D. With gamma<.382, the same upper bounds weighted by .382^u, and the tail bounded by .382^6*.00001, sum to less than .302447<c. All decimals used as bounds here and below are rational terminating decimals, not approximate equalities. For checking log bounds, use log x = 2 sum_(q>=0) ((x-1)/(x+1))^(2q+1)/(2q+1); for x>=1 the truncation at q=N-1 has nonnegative remainder at most 2 z^(2N+1)/((2N+1)(1-z^2)), z=(x-1)/(x+1). The checker verifies these and the additional bounds log 3<1.099, log(3/2)<.406, log 10<2.303 using N=100.

A useful uniform bound on the increase of endpoint records is

    Delta_j := R_j(r_j-r_(j-1)) < D   (j>=5).         (5)

To see this, subtract (3) and multiply by R_j. Each coefficient of e_u is R_t-(R_j/R_(j-1))R_(t-1), t=j-2u>=3 (take R_2=0). Since R_j/R_(j-1)>=phi and R_(t-1)>=0, it is at most R_t-phi R_(t-1)=phi-1+(-1/phi)^(t-1)<=1. Sum (4). We also use R_(l-2)/R_l<=gamma<.382 and R_(l-2)>= (8/5)R_(l-3) when l>=6: both follow from the ratio bound by phi>8/5 (the latter at l=6 uses R_4/R_3=2).

For later estimates, all states m>=1 satisfy B_m>=max(A_m,C_m), B_m>=2. The exact states m=1,2,3 are (1,2,2),(2,5,3),(3,27/2,14/5). The state transition preserves B>=A,C since B'>=1+B and C'<=1+B. For m>=2 we have A_m,C_m<=3 and B_m>=5, also preserved (C'<=1+9/5<=3). For m>=4, C_m<=2 and B_m>=61; these follow from the explicit m=4 state and are preserved. In particular, with

    M_m=max(C_m,1+C_m^2/B_m,1+1/C_m),

we have M_m<=3 for m>=1 and M_m<=2 for m>=4.

## 3. First-divergence identity and bounds

Throughout the next two lemmas it suffices to assume log a(v)<=cv for the unweighted sizes v in their residual ranges. This will be supplied by strong induction on the original Fibonacci scale; every such v is strictly below the preceding unweighted endpoint.

Suppose n=R_l-d<R_l, d>=1, 2n>=F_l. Follow (1) for p consecutive lower folds until the current pair (L,N)=(l-2p,R_(l-2p)-d) first has 2N<F_(L+1). After each L, 2N>=F_L is preserved by the lower-fold domain a>=ceil(F_L/2). At a nonendpoint d>0, L cannot continue down to L=3 or 4, since 2N>=F_L and N<R_L are then impossible. The first divergence has L>=5. Write m'=m+p and

    Q = P_(L,m')(N)/B_(m')^(R_L-2d).

Subtracting the normalized recurrence (1) from (2) gives exactly

    log T_(l,m)-log P_(l,m)(n)
      = 2d(log B_m + sum_(u=1)^p e_(m+u)) + S_(L,m') - log Q.       (6)

For example, after dividing the left side of (1) by B_m^(R_l-2d), its logarithm is the residual normalized logarithm plus (R_(l-2)-2d)e_(m+1), whereas the endpoint bonus has R_(l-2)e_(m+1). This proves the telescoping identity, including its signs.

At divergence in scale L>=6 set g=F_(L-1), h=F_(L-2), i=F_(L-3), e=F_(L-4). The largest available target is F_L, with weight B=B_(m'), next weight C=C_(m'), and all lower weights 1. If N>=g, (U) gives

    Q=P(d; weight C at g, weight 1+C^2/B at i, others 1).

The weight B is unavailable in the residual, since d<=h-1. Retaining C at g is important when 2d>=g. If N<g, (L) gives

    Q=C^(d-a) P(a; weight 1+C^2/B at i, weight 1+1/C at e, others 1),
    a=N-h<=i-1, d>=h.

Here a<=d; the weight C at g is unavailable since 2a<g. Both cases imply the general bound

    log Q <= (log M_(m')+c)d  (m'>=1).                (7)

For L=5 the only possible divergent nonendpoint N is 3, with d=1 and Q=1 by the explicit unique permutation. This also satisfies (7).

### Sharper state-1 divergence bound

When m'=1, write B=C=2 and S=S_(L,1). For L>=6, S>=log(5/4)(h-1)>.223(h-1). We bound

    H := 2d log 2 + S - log Q - c d.                  (8)

There are three cases:

* N>=g and 2d<g: only the modified weight 3 at i is available in Q, used by at most min(d,i-1) rows. Thus log Q<=cd+min(d,i-1)log3. The piecewise-linear function (2log2-2c)d-log3 min(d,i-1) is bounded below by -.319(i-1): its first slope is negative, its second positive, and log3-2log2+2c<.319. Consequently

      H >= .0378(i-1),

  using h-1>=(8/5)(i-1).
* N>=g and 2d>=g: Q retains weight 2 at g, weight 3 at i. Here d<=h-1 and its own scale is g. Apply (L) once more to Q (d<h), with residual a=d-i<=e-1. The forced g-weight contributes 2^(2d-g+1), the h-weight is 1, and all remaining weights are at most 10 (modified e has weight 3/2, modified F_(L-5) has weight 10, and the old weight 3 at i may remain). The case is possible only for L>=7, when d>=4 and this fold is valid. Hence

      H >= S+(g-1)log2-cd-(c+log10)a
        >= 1.306(h-1)-3.300(e-1)
        >= .0454(h-1),

  using g-1=2(h-1)-(e-1), and (e-1)/(h-1)<=gamma<.382.
* N<g: the lower-fold form above gives log Q<=(d-a)log2+a(c+log3). Thus

      H >= S+(log2-c)d-(c+log(3/2))a
        >= .223(h-1)+.390 h-.709(i-1)
        >= .169875(h-1)+.390.

All three bounds are positive for L>=6. If L>=12, the first is >1.02 since i>=F_9=34; the other two are >1.02 since h>=F_10=55. This proves the sharpened estimate needed at the first state and also handles the dominance lemma below. The L=5 case has Q=1 directly.

## 4. Dominant-weight endpoint lemma

**Lemma.** For every m>=1,l>=3, and 0<=n<=R_l, if log a(v)<=cv for all v<=R_l, then

    P_(l,m)(n) <= T_(l,m).                           (9)

Proof: the cases n=R_l and n<=3 follow from (2) and the unique permutations at 1,2,3 with all weights <=B_m (P(0)=1). If 2n<F_l, then P_(l,m)(n)<=B_m^n a(n)<=B_m^(2n)<=B_m^R_l<=T_(l,m), because c<log2. Otherwise apply (6) at first divergence. If m>=2, then 2log B_m>=2log5>log3+c, so (7) suffices. If m=1 and p>=1, then 2(log B_1+e_2)=2log(5/2)>log3+c, so (7) again suffices. If m=1,p=0, use (8) and its three positive lower bounds (or L=5's Q=1). This proves (9). Notice that the naive comparison of the *forced prefactors* in (1) alone would have the wrong sign; the normalized first-divergence identity is essential.

## 5. Adjacent-scale weighted comparison

This is the key upper-half lemma. Fix m>=1, put X=B_(m-1), A=A_m, B=B_m, C=C_m. Then A<=X, B>=A,C, and C=1+A^2/X. Let W_(l,m)(n), for 0<=n<=R_(l+1), denote the weighted permanent with weights X,A,B at F_(l+2),F_(l+1),F_l, respectively, and all lower weights 1. Under the same unweighted upper bound on v<=R_l, we claim

    W_(l,m)(n) <= X^(F_(l-1)+1) T_(l,m)  (l>=3).      (10)

The inductive proof on l has a simultaneous quantifier over m. If n<=R_l, the X-weight is unavailable and W<=P_(l,m)(n)<=T_(l,m), by (9) and entrywise domination. At l=3 the remaining n=2 has W=A^2<=X^2 B. At l=4, n=3 has W=A^2, n=4 has W=A^4+A^2 X, while T=B^2. For m=1, X=A=1,B=2 and these are <=B^2. For m>=2, X>=2, A<=X, A<=B, so W<=B^2(X^2+X)<=B^2 X^3. This proves the bases (F_2+1=2, F_3+1=3).

Now l>=5 and n>=F_l. The target endpoint has

    T_(l,m)=A^R_(l-2) B^(F_(l-3)+1) T_(l-2,m+1).     (11)

If 2n<F_(l+2), the competitor takes U in scale l+1. Put t=R_(l+1)-n<=R_(l-1). From the scale condition, 2t>=F_(l-1)-1. The residual weights B at F_l, 1 at F_(l-1), B'=1+B^2/A at F_(l-2), all lower 1, are dominated by W_(l-2,m+1), since its X',A',B' are B,C,B'. Any old weights at F_(l+1) or above are unavailable for t<=R_(l-1). By (10) at l-2 and (11),

    W_(l,m)(n)/T_(l,m)
       <= A^(n-t-R_(l-2))
        = A^(2F_(l-1)-2t)
       <= X^(F_(l-1)+1).

If 2n>=F_(l+2), the competitor takes L in scale l+2. Its residual a=n-F_l<=R_(l-1); put delta=R_(l+1)-n=R_(l-1)-a. The new weights are exactly those of W_(l-2,m+1): retained B at F_l, modified C=1+A^2/X at F_(l-1), B'=1+B^2/A at F_(l-2). Its forced A exponent is F_(l-2)+1+2delta and X exponent F_(l-1)-1-2delta (nonnegative by L's domain). Again divide by (11) and apply induction:

    W_(l,m)(n)/T_(l,m)
       <= A^(2+2delta) X^(F_(l-1)-1-2delta)
       <= X^(F_(l-1)+1).

This completes (10). The exponents in the comparison telescope; no uniform multiplicative gap between the unweighted growth rates in this half is needed.

## 6. Proof of the record law

The exact finite base through R_13=232 is verified by the companion checker: compute the positive integer a(n) using (U),(L), compare strict records by cross-powers, and check all intervening sizes for j=6,...,13. Small weighted recurrence checks against an independent subset-permanent implementation are also included. The analytic proof below works for every j>=14. Induct on j assuming the record law through R_(j-1). By (3),(4) and the base (a(1)=a(2)=a(3)=1), we have log a(v)<=cv for every v<=R_(j-1). Thus all unweighted bounds in Sections 3--5 apply to their residual sizes used below. In particular the weighted lemmas at l<=j-2 use only v<=R_l<=R_(j-1). Let R_(j-1)<n<R_j and d=R_j-n>=1.

**Upper-half case: 2n<F_(j+1).** We have n>=F_(j-1), so (U) at scale j gives a(n)=P(d; weight 2 at F_(j-3)), with d<=R_(j-2). On the other hand, the previous endpoint R_(j-1) takes (L) in scale j, giving exactly a(R_(j-1))=T_(j-3,1): residual R_(j-3), weights 2 at F_(j-3), F_(j-4), all others 1. The competitor equals W_(j-3,1)(d); X=B_0=1. Hence (10) proves the stronger absolute bound

    a(n)<=a(R_(j-1)).

Since n>R_(j-1) and a(R_(j-1))>1, this gives the desired strict rate inequality.

**Lower-half case: 2n>=F_(j+1).** Follow (1) starting from the unweighted state m=0 at l=j. There is at least one lower fold. Let m>=1 be the number of folds until first divergence, at L=j-2m and N=R_L-d. Formula (6) gives the exact loss

    log a(R_j)-log a(n)=2d E_m+S_(L,m)-log Q,
    E_m=sum_(u=1)^m e_u.

We prove that this loss exceeds cd+D. In view of (5), that implies

    log a(n) < log a(R_j)-cd-D
               < (R_j-d) r_(j-1),

where the last inequality uses r_(j-1)<c and Delta_j<D. The needed estimates follow:

* m=1: L=j-2>=12. Section 3's sharpened bound (8) is >D in all three cases. This is exactly loss-cd.
* m=2: L>=10. Divergence 2(R_L-d)<F_(L+1) implies 2(d+1)>F_(L-2)>=21, so d>=10. By (7), nonnegative S, and (4)'s lower log bounds,

      loss-cd >= (2 E_2-log3-2c)d > .127d >= 1.27>D.

* m=3: L>=8, so the same divergence inequality gives d>=4. By (7),

      loss-cd > .279d >= 1.116>D.

* m>=4, d>=2: M_m<=2, E_m>.693+.223+.076+.016=1.008, so (7) gives

      loss-cd > .716d >= 1.432>D.

* m>=4, d=1: divergence forces F_(L-2)<4 and L>=5, hence L=5 or 6. At L=5 we have Q=1. At L=6, N=6, (U) has residual 1 and Q=1+C_m^2/B_m<=1+4/61. Thus log Q<=4/61, and loss-cd>2.016-4/61-.303>D.

All cases are exhausted. The strict endpoint ordering from Section 2 then promotes R_j to a new strict record, and no intervening n is a record. Induction proves the theorem for every positive integer size (the statement excludes n=1). QED.

## 7. Evidence and scope

The finite certificate is deliberately tiny, not a restatement of the source's extensive computational range. Every estimate at unbounded n is proved via exact recurrences, an explicit finite list of logarithmic bounds, and induction. The source explicitly labels this precise theorem open on its publication date. Searches on 3 December 2026 for the exact title and Fibonacci-sum growth records found that source and its companion [Math Discoveries walkthrough](https://mathdiscoveries.org/walkthroughs/fibonacci-sum-permutations), which also identifies the record law as open; no other proof was found in that scoped search. This is not exhaustive bibliographic verification. Two independent mathematical reviews of the exact manuscript and source/priority assessment are still required before counting the original problem as internally verified.
