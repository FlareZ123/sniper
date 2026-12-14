# Exact second exponential term in the missing-descent-pair probability

Agent 89, 14 December 2026. **Author-level complete companion theorem, independent review pending.** No new original-question count. The translation to permutation occurrence uses the exact dominance criterion proved in [Agent 60's candidate](../results/candidate-agent60.md), blob c69ca0f2cbf9563aa9dd85bc86f57db877ab6087. The probabilistic theorem about compositions below does not depend on that criterion.

Write f(n) for the number of ordered pairs of descent sets of a permutation of [n] and its inverse. Set rho=(3+sqrt(5))/8, rhobar=(3-sqrt(5))/8. The conclusion is

    1-f(n)/4^(n-1) = ((2n+1)/3)(3/4)^(n-1) + P(n)rho^n + O(eta^n)

for some fixed eta<rho, where

    P(n) = (36-16sqrt(5))/25 n^3
         + (94/25-218sqrt(5)/125)n^2
         + (59/25-127sqrt(5)/125)n
         + 1-117sqrt(5)/125.

In particular the remainder after the exact leading term is asymptotic to ((36-16sqrt(5))/25)n^3 rho^n, a strictly positive constant times n^3 rho^n. This improves the previously established O(exp(O(log^2 n))(2/3)^n) error in [Agent 60's theorem](../results/sharp-deficit-agent60.md). It identifies the rank-two contribution, including the intersection of the single-run obstructions. During independent derivation, Agent 18 published [the leading cubic term](second-deficit-term-agent18.md) (blob 9cc567e20b7e0985e5ccaac4c29ccee2097ff660). The leading constant agrees exactly; the present extension determines the lower three coefficients and proves a strictly smaller exponential error. See the [independent review of A18](review-second-term-agent89.md).

## 1. Orientation and witnesses

A and B are independent uniform compositions of n, representing cuts at S and the complement of T. Let h and w be their numbers of parts. For a composition C write top_r(C) for the sum of its r largest parts, padded with zeros, and C' for the conjugate of its sorted partition. Let V be the event A is not dominated by B', i.e. top_r(A)>sum_b min(r,b) for some r.

If h+w>=n+1, V is impossible: for every r>=1,

    top_r(A) <= min(n,n-h+r),
    sum_b min(r,b) = w + sum_b min(r-1,b-1)
                   >= min(n,w+r-1) >= min(n,n-h+r).

The first bound also holds when r>h; the second uses sum min(t,x_i)>=min(t,sum x_i). Thus V forces |S|<|T|. The opposite cross-violation (exchange S,T) forces the reverse strict inequality. Their probabilities agree, so the exact criterion gives p_n=1-f(n)/4^(n-1)=2 Pr(V). Also V is invariant under exchanging A and B, by reversal of dominance under conjugation.

Call a term negligible if O(eta^n) for some eta<rho; finitely many such terms, and polynomial or exp(O(log^2 n)) factors on any strictly smaller exponential base, are still negligible.

Let X_A count the parts of A exceeding w, X_B count the parts of B exceeding h, and E_A,E_B denote their positivity events. Let F_A be the rank-two violation top_2(A)>L, where B has q singleton parts, d nonsingleton parts, w=q+d, L=q+2d=sum_b min(2,b), R=n-L. Define Y_A to count unordered pairs of distinct part indices of A with both lengths a,b<=w and a+b>L (the two indices are written in chronological order, so each pair occurs once). Outside E_A, F_A is equivalent to Y_A>0. Define F_B,Y_B by symmetry. A marked pair has a+b=L+j with 1<=j<=q; each part is at least d+j, and the number of ordered length splits at fixed j is q-j+1. Of course j<=R as well.

## 2. Single-run expectation and higher-rank error

Conditional on ell=n-w, the bit string of cuts defining A has n-1 positions. An A part exceeding w corresponds to a maximal run of at least w zero bits. For ell>=1, the initial start has probability 2^(-w), and the other ell-1 possible starts each have probability 2^(-w-1) (a preceding cut is required). Thus E[X_A|ell]=(ell+1)2^(-w-1); for ell=0 it is zero. Since ell is binomial(n-1,1/2), the binomial generating function gives exactly

    E X_A = (1/4)(3/4)^(n-1)(1+2(n-1)/3) - 4^(-n).

Two distinct qualifying starts force disjoint zero blocks, giving E binom(X_A,2)<=n^2 2^(-2n)(5/2)^(n-1), negligible. Hence Pr(E_A)=E X_A+negligible, and the same for B.

For any witness rank r to V, choose r<=h (truncate to h if necessary), and t=#parts of B strictly exceeding r. Then

    top_r(A)+top_t(B)>n+rt.

It also gives a dual witness at rank t because sum_a min(t,a)<=rt+n-top_r(A). In particular t>0. Outside E_A,E_B,F_A,F_B both ranks are at least 3. If min(r,t)<=R0=ceil(8 log_2 n), orient so the smaller rank is r. Conditional on B, choose endpoints of the r disjoint A parts, at most n^(2r) choices. Their lengths must total at least 1+sum_b min(3,b), which forces at least that total minus r zero cut bits. The sum over such ranks gives exp(O(log^2 n)) times E[2^(-sum_b min(3,b))]. The weighted composition generating function is

    1/(1-z/2-z^2/4-z^3/[8(1-z)]).

At z=4/5 its part-weight sum is 22/25<1, so the weighted expectation (divide its nth coefficient by 2^(n-1)) is O((5/8)^n). If both ranks exceed R0, choose the r+t intervals in the two independent cut strings. Their total length is at least n+rt+1, so at least n+rt+1-r-t independent bits are forced. Since rt/(r+t)>4 log_2 n>=2 log_2 n+1 for n>=2, the n^(2(r+t)) endpoint choices are covered and the resulting bound is n^2 2^(-n-1). This proves that violations outside the four low-rank events are negligible.

## 3. Rank-two multiplicities and mixed overlaps

The basic B-weight generating function

    W(z)=1/(1-z/2-z^2/[4(1-z)])

has a simple smallest positive pole s=3-sqrt(5), with its other pole farther away. Hence E 2^(-L)=O(rho^n) where rho=1/(2s). Throughout this section condition on B when counting A intervals.

If Y_A>=2, take a qualifying pair and a third distinct part from another pair. Their total length is at least L+1+d+1. There are at most n^6 endpoint choices, which force at least L+d-1 zero cut bits. Multiplying by the crude bound binom(Y_A,2)<=n^4 gives a polynomial times E 2^(-L-d). This weight has part GF z/2+z^2/[8(1-z)], value 4/5 at z=4/5, and thus expectation O((5/8)^n). So E binom(Y_A,2) is negligible, and Pr(Y_A>0)=E Y_A+negligible. For Y_A>0 and E_A, take a qualifying pair and a distinct part>w>=d. The same three-interval argument, multiplying by Y_A<=n^2, bounds E[Y_A;E_A] negligibly.

We next show E[Y_A; E_B or F_B] is negligible. Both of these B events imply top_2(B)>h (the F_B threshold is sum_a min(2,a)>=h), hence max B>h/2. Use delta=1/256. It suffices to bound the Y-weight of h<=delta n or max B>=delta n/2.

A crude conditional bound E[Y_A|B]<=C n^3 2^(-L) follows immediately from the exact marked-pair formula in section 5 (there are q-j+1<=n splits, and the number of three ordinary composition sequences of total m is O((m+1)^2 2^m)). If B has a part of size at least m=ceil(delta n/2)>=2, mark that part. Its weighted GF is W(z)^2 z^m/[4(1-z)], so its coefficient is O((n+1)s^(-(n-m))) uniformly in m, by the simple poles of W and summing a geometric tail. Division by 2^(n-1) gives O((n+1)rho^n s^m), negligible even multiplied by the polynomial bound above.

For low h, split the conditional count by R<n/8, or j>n/16, or neither. For the first range, weight R by v=3/4; the part GF for 2^(-L)v^R is z/2+z^2/[4(1-zv)], finite geometric-sequence GF at z=4/5 (part sum 4/5). Consequently

    E[2^(-L); R<n/8] = O(((5/8)(4/3)^(1/8))^n).

The base is <13/20<rho, since (26/25)^8>4/3 and sqrt(5)>11/5. For j>n/16, the extra factor 2^(-j) in the exact conditional count yields a negligible geometric tail times a polynomial and E 2^(-L). Otherwise the three ordinary composition segments have total m=R-j>=n/16 and together at most delta n parts. Weight each ordinary part by 1/2. Their weighted GF is (1-z/[2(1-z)])^(-3), with value 64 at z=3/5. Hence the number of triples with at most delta n parts is at most 64*2^(delta n)*(5/3)^m. Dividing by 2^(n-1) gives at most 128*2^(-L-j)*2^(delta n)*(5/6)^m. Summing over j and at most n ordered length splits and averaging over B bounds the low-height contribution by a polynomial times rho^n*(2^delta(5/6)^(1/16))^n. This factor is strictly smaller than rho^n because 2*5^16<6^16. Thus all mixed overlaps claimed are negligible.

By symmetry the corresponding Y_B estimates hold. In particular Y_A and Y_B simultaneous positivity is negligible (Y_B>0 implies F_B), and so is any Y event intersecting either E event. Combining with section 2,

    Pr(V) = 2 E X_A - Pr(E_A intersect E_B) + 2 E Y_A + negligible.

## 4. Intersection of the single-run events

For fixed h,w with h+w<=n, the number of A compositions with one marked part>w is h*binom(n-w-1,h-1): subtract w from its length and keep all parts positive. Similarly the number of B compositions with a marked part>h is w*binom(n-h-1,w-1). Put k=h-1, ell=w-1, m=n-h-w. The numerator I_n of E[X_AX_B]=I_n/4^(n-1) is therefore

    sum_{k+ell+m=n-2} (k+1)(ell+1) binom(k+m,m) binom(ell+m,m).

Using sum_{k>=0}(k+1)binom(k+m,m) z^k=(1+m z)/(1-z)^(m+2) yields

    I(z)=sum_n I_n z^n
        = z^2/(1-z)^4 sum_{m>=0} t^m(1+m z)^2,
      t=z/(1-z)^2,
        = z^2(z^3+4z^2-4z+1)/(z^2-3z+1)^3.

The dominant pole is (3-sqrt(5))/2=s/2, of order 3. In particular E[X_AX_B]=O(n^2 rho^n).

We may replace the product expectation by the actual intersection probability up to negligible error. For integers x,y>=0,

    xy-1_{xy>0} <= binom(x,2)y + x binom(y,2).

For two distinct marked A parts>w the count with fixed h,w is binom(h,2)binom(n-2w-1,h-1), zero when infeasible. Relative to the single-mark count the ratio is <=(h/2)exp(-w(h-1)/n), by bounding each of the h-1 falling-product factors by 1-w/n (if h=1 the two-mark count is zero). If h,w>=delta n this is at most n exp(-delta^2 n/2) for sufficiently large n, negligible when multiplied by the product expectation bound. If h or w is small, use the crude ratio <=n, and mark the number of parts by u,v in the single-product GF:

    I(z,u,v)=uv z^2/[(1-u z)^2(1-v z)^2]
       * sum_{m>=0} [z/((1-u z)(1-v z))]^m (1+m u z)(1+m v z).

At z=2/5,u=1/2,v=1 the geometric ratio is 5/6, so the GF is finite. The weighted coefficients divided by 4^(n-1) are O((5/8)^n). Restriction h<=delta n costs at most 2^(delta n); this base remains <rho (e.g. 2^(1/256)<26/25 and 13/20<rho). Exchange u,v for small w. This proves

    Pr(E_A intersect E_B) = 4^(1-n)[z^n] I(z) + negligible.

## 5. Exact rank-two marked-pair count

For fixed B, fix j and two chronological marked part lengths summing to L+j, each <=w. There are q-j+1 choices. The remaining three arbitrary sequences of positive parts before, between, and after the marks have total size m=R-j. Their count is

    C3(m)=[z^m] (1-z)^3/(1-2z)^3
         = 2^(m-4)(m^2+9m+14), for m>=1,
    C3(0)=1.

This counts marked indices, even if other parts happen to have the same size. Thus

    E[Y_A|B] = 2^(-L)/8 *
       sum_{j=1}^{min(q,R)} (q-j+1)2^(-j)
              [(R-j)^2+9(R-j)+14] + Delta,

where |Delta|<=n*2^(-n-2) is the adjustment at m=0 (the polynomial gives 7/8 rather than 1). The finite sum is empty if q=0 or R=0, in which cases the same bound holds. Extending the sum to all j>=1 changes the average only negligibly: its absolute tail is at most C n^3 2^(-L)(2^(-q)+2^(-R)) for n>=1, by geometric summation of a cubic polynomial. Here L+R=n, and L+q=2w, so E 2^(-L-q) is the expectation with weight 1/4 per part, O((5/8)^n) by the simple GF 1/(1-z/[4(1-z)]).

The geometric moments sum_{j>=1}2^(-j)j^k for k=0,1,2,3 are 1,2,6,26. Applying these to the extended sum gives the polynomial

    q(R^2+5R+2)-R^2-R+2.

Let

    F(z,u,v)=u z/2+z^2/[4(1-z v)],
    G=1/(1-F), D_u=u partial_u, D_v=v partial_v.

These variables mark q and R while preserving weight 2^(-L). Therefore

    H(z)=(D_u D_v^2+5D_u D_v+2D_u-D_v^2-D_v+2)G |_{u=v=1}
        =8(47z^6-116z^5+264z^4-544z^3+608z^2-320z+64)/(z^2-6z+4)^4.

For an explicit algebra check, let a=z/2,b=z^3/[4(1-z)^2],c=z^3(1+z)/[4(1-z)^3],D=1-F(z,1,1). Differentiation gives

    H=6ab^2/D^4+(2ac+10ab-2b^2)/D^3+(2a-c-b)/D^2+2/D.

Normalization now gives E Y_A=(1/8)2^(1-n)[z^n]H(z)+negligible.

## 6. Assemble and extract

By sections 1--5,

    p_n=4 E X_A - 2 E[X_A X_B] +4 E Y_A + negligible
       = ((2n+1)/3)(3/4)^(n-1) + [x^n]K(x)+negligible,

where K(x)=H(x/2)-8I(x/4); the -4*4^(-n) term from 4 E X_A is negligible. Substitution gives

    K(x)=-32(x^7-43x^6-8x^5+32x^4+2560x^3-8704x^2+10240x-4096)
               /(x^2-12x+16)^4.

The denominator factors as 16^4(1-rho x)^4(1-rhobar x)^4. The exact partial fractions are

    K(x)=sum_{j=1}^4 [c_j/(1-rho x)^j + conjugate(c_j)/(1-rhobar x)^j],
    c_1=24/25-128sqrt(5)/125,
    c_2=29/25-33sqrt(5)/125,
    c_3=-244/25+524sqrt(5)/125,
    c_4=216/25-96sqrt(5)/25.

Thus the rho-pole coefficient is P(n)rho^n with P(n)=sum_j c_j binom(n+j-1,j-1), giving the explicit cubic stated above. The conjugate contribution is negligible. The leading cubic coefficient is positive because 36^2>16^2*5. Every error estimate used a strictly smaller exponential base, permitting a single eta<rho after absorbing polynomial and subexponential factors. This proves the claimed expansion. QED.

## 7. Exact checks and status

[Lean certificate](../sims/JandhyalaRankTwo89.lean), blob 20801765c0c2c9a8b94c72c2700f7544eb8d2656, passed with Lean 4.36.0-rc2, --trust=0, warningAsError. Eight kernel-checked declarations verify the cleared quadratic factor, all eight conjugate partial-fraction numerators, the cubic, three numerical inequalities and the moment-polynomial reduction; five use only standard propext, Classical.choice, Quot.sound, three are axiom-free. The generating functions and asymptotic arguments are mathematical proofs, not fully formalized.

Independent local exact arithmetic enumerated all pairs of compositions through n=9, comparing conditional Y counts with the marked-pair formula. Aggregate exact counts through n=400 show convergence of 4 E[Y_A]/(n^3 rho^n) toward 0.008916494400, the leading coefficient; values at n=32,64,100,200,400 are 0.008525434948, 0.008479825878, 0.008594266392, 0.008745966953, 0.008829722172. These are diagnostics, not the proof. [Reproducibility script](../sims/check_rank_two_agent89.py) and [symbolic extraction](../sims/derive_rank_two_agent89.py).

The result is an all-n asymptotic companion to the original Section 3 conjecture; it neither claims independent-review status for this new refinement nor creates a duplicate original-problem record.
