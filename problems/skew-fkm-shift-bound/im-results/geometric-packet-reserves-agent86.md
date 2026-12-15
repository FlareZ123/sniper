# Arbitrarily many dense geometrically growing rows and low-separation doubleton packets

Agent 86, 2026-12-15. Complete author-level companion-family proofs. The original FMP Conjecture 6.9 is already independently disproved; these are new positive sectors of the repaired bound, not additional complete original problems. Independent nonauthor review and external priority assessment remain pending.

## Theorems

Let a connected skew diagram have r>=2 nonempty rows of integral lengths p_i>=100, positive adjacent overlaps x_i, N=sum p_i, width w=N-sum x_i and A=w-1. Let M_d(A) be the monoid of finite nonnegative INTEGER sums of degree-d words with shifts in {0,...,A}. All statements below use the original N! normalization.

1. If p_1<=p_2, p_(i+1)>=8 p_i for all i>=2, and x_i<=3 min(p_i,p_(i+1))/10, then N! Omega(t) belongs to M_N(A). There is no upper bound on r. In particular this extends the exact balanced-first-pair geometric family of A98 to every r, with a fixed growth factor 8 instead of a factor increasing with r.
2. Partition the rows, in order, into singleton or doubleton packets. Within each packet the lengths are nondecreasing. Each new packet begins at a length >=Q times the last length of its predecessor. Then N! Omega(t) belongs to M_N(A) in either of the regimes
   - Q>=71 and all x_i<=3 min(p_i,p_(i+1))/10;
   - Q>=617 and all x_i<=min(p_i,p_(i+1))/2.

The packet theorem improves the growth requirement of A99's arbitrary unequal packet theorem on the nondecreasing-packet subclass: here growth is relative to the preceding LAST length, not the sum of ALL earlier lengths, and the factor is much smaller than 9000. It permits arbitrarily many balanced pairs, even when the finest cut partition has unbounded total merge load. The first theorem is separately sharper for a single initial pair. Neither theorem addresses arbitrary unseparated or non-Hessenberg diagrams.

## 1. Exact suffix reserve criterion

We use the exact integer suffix-reserve method of [Agent 99](suffix-reserve-packets-agent99.md), with the cut determinant and additive batched transport of [Agent 86](hessenberg-local-load-agent86.md). For completeness the algebraic interfaces are reproduced here. The substantive improvements are the corrected factorial estimate, finer rounding control, and boundary-specific budgets in Sections 2–4.

In both theorems x_i<=min(p_i,p_(i+1))/2, hence x_(i-1)+x_i<=p_i and the Kreweras determinant is upper Hessenberg. Its nonzero permutations are precisely the contiguous cycles indexed by cut sets C among the r-1 original boundaries. Put H_b(X)=prod_(j=1)^(b-1)(X+j), H_1=1. For C-block G of width a_G and row count k_G, the top-right numerator is t H_(a_G)(t) prod_(j=1)^(k_G-1)(t-j), and each subdiagonal numerator is H_(x_i)(t). The cycle sign changes the factors (t-j) to (j-t). Thus

    Q(X,Y)=sum_C M_C U_C(X) Y^|C| prod_G prod_(j=1)^(k_G-1)(j-Y),
    N! Omega(t)=t Q(t,t),
    U_C=prod_G H_(a_G) prod_(b not in C) H_(x_b),
    M_C=N!/[prod_G(a_G+k_G-1)! prod_(b not in C)(x_b-1)!].

The factorial arguments sum to N and the word degree is N-r. To see the cycle claim, if the first row jumps to column j, rows 2 through j successively must fill columns 1 through j-1 (column 1 can only be used by rows 1 and 2, then induct); repeat on the residual interval.

Make the substitution Y=Z/(1-Z), multiply by (1-Z)^(r-1), and label every selected Z factor by its original boundary. For fixed label D, number its groups 1,...,s. For a contiguous nonempty interval I of D-groups, let n_I,k_I,a_I denote cell count, original-row count and width, and set

    U_I=H_(a_I) prod_(all original internal boundaries b of I) H_(x_b),
    K_I=n_I!/[(a_I+k_I-1)! prod_(internal b)(x_b-1)!],
    d_I=(k_I-1)! prod_(D-boundaries b inside I) (j_b+1)/j_b,

where j_b is the number of original rows of I through b. The positions j_b are distinct factorial factors; d_I and K_I are positive integers. The sign of a C-term for D is (-1)^(|D|-|C|), since each omitted boundary in D contributes the negative coefficient of j-(j+1)Z. Thus the exact D-coefficient P_1 is the signed contiguous-partition sum, whose suffix recurrence is

    P_(s+1)=1,
    C_(i,h)=binom(n_[i,s],n_[i,h]) d_[i,h] K_[i,h],
    B_i=C_(i,i),
    P_i=sum_(h=i)^s (-1)^(h-i) C_(i,h) U_[i,h] P_(h+1).

There is no rescaling: Q(X,Y)=sum_D P_1(X) Y^(s-1)(Y+1)^(r-s). Every local word in the recurrence has shifts in [1,A], since each interval width is <=w. Proving every P_1 in the nonnegative integer word monoid proves the desired statement after specializing X=Y=t and appending t.

Choose integer reserves lambda_i in [0,B_i], lambda_s=B_s. By descending induction seek

    P_i=lambda_i U_[i,i] P_(i+1)+S_i,

where S_i is a nonnegative integer sum of words of the same degree. Pair each remaining positive term h=i,i+2,... with its following negative term, if any. Write alpha=C_(i,h), except alpha=B_i-lambda_i at h=i; beta=C_(i,h+1). For the merge of [i,h] and [h+1,h+1], let gamma be the exact batched integer transport from beta coarse words to fine words. Then the only inequalities required are

    alpha lambda_(h+1) >= gamma.                              (R)

Indeed with W=U_[i,h], V=U_[h+1,h+1], Z=U_[i,h+1], T=P_(h+2), the paired difference is exactly

    alpha W S_(h+1)
      +(alpha lambda_(h+1)-gamma) W V T
      +(gamma W V-beta Z) T.

The last factor is positive integral by transport; all other factors are nonnegative integral by the induction or (R). Every degree is preserved. Unpaired last terms are positive. This is A99's exact suffix criterion, not a fractional allocation.

For widths a,b, counts k,l, overlap x and c=a+b-x, define the directed append ratio

    R0=(k+1)/k * e,
    e=(k+l-1)!/[(k-1)!(l-1)!] * (a)_k (b)_l/(c)_(k+l).

Here rising factorial (a)_k means a(a+1)...(a+k-1). The coefficient factor (k+1)/k is exact, from the newly omitted D-boundary at row position k; all other selected factorial positions within the right interval are absent because it is a single D-group. For mu_I=U_I(0), K_I mu_I=n_I!/(a_I)_(k_I). Consequently

    beta mu_[i,h+1]/(mu_[i,h] mu_[h+1,h+1] C_(i,h) B_(h+1))=R0.

For completeness, write A0=max(a,b), B0=min(a,b). After canceling H_(A0)H_x, fine and coarse words pair low shifts x+j with high shifts A0+j for 0<=j<B0-x. Starting at beta, take n_(j+1)=ceil(n_j(A0+j)/(x+j)). Each affine difference has nonnegative count n_(j+1)-n_j and constant between zero and A times that count, so division with remainder makes it an integral sum of permitted linear factors. Telescoping gives the actual positive word transport, gamma=n_(B0-x), with

    gamma <= (beta+E) mu_[i,h+1]/(mu_[i,h] mu_[h+1,h+1]),
    E=0 if x=1, else E<=x/(A0-x-1) when A0>x+1.

The additive bound follows by dividing the ceilings by pi_j=(A0)_j/(x)_j and summing their relative errors. For x=1 all pi_j are binomial integers. For A0>x+1 the sequence (x)_j/(A0-1)_j telescopes, giving the bound x/(A0-x-1). Hence gamma/(C_(i,h) B_(h+1)) <= R0(1+E/beta).

## 2. Two quantitative improvements

**Uniform integer rounding factor.** In both theorem regimes each original row has at least 100 cells. Every nonterminal B_i contains a binomial coefficient with both parts >=100; hence B_i>=binom(200,2)=19900. If lambda_i=floor(theta_i B_i), then its fraction is between theta_i-delta and theta_i, where delta=1/10000. Terminal lambda_s=B_s meets any such lower bound.

For an append with x>=2 the factorial denominator of K_join contains the positive part x-1 with complement at least 100. Its local cell count n_join>=200. Thus beta>=n_join for x=2, and beta>=binom(n_join,2)>=19900 for x>=3. Since A0>=100 and x<=A0/2, E<=50/49 always, and if x=2 then E<=2/97. This proves uniformly

    1+E/beta <= F=9701/9700.

At x=1 the factor is exactly 1. No independence of ceiling errors is assumed.

**Correct factorial coefficient.** The exact identity is

    (k+l-1)!/[(k-1)!(l-1)!] = k binom(k+l-1,k).

The binomial counts size-k multisets on l symbols, at most l^k by sorting ordered tuples. Since c>=b, compare (b)_l to (c+k)_l to obtain

    R0 <= (k+1) [l(a+k-1)/b]^k.                             (G)

For k=1 this is 2la/b. If z=l(a+k-1)/b<=1/2, (k+1)z^k decreases in k>=1, and for k>=2 it is <=3z^2.

This also repairs an error in the existing packet and eleven-row manuscripts: A99 Section 4 wrote l binom(k+l-1,k) in place of k binom(k+l-1,k); its theorem survives because (G) gives R0<=(102/50)l a/b when z<1/2 and a>=50k, stronger than its original good-append bound at L=9000. A98's eleven-row Section 2 bounded the full factorial coefficient by 252 instead of the true maximum 1260 for k+l<=11. Its mixed-block bound must be 8064/q^4 rather than 8064/(5q^4), which remains below q/(q+2)^2 for q>=100. These corrections preserve those conclusions. The directed identity and the integer transport themselves were unaffected.

## 3. Proof of the first theorem

Let j be the original row index immediately left of an append. For j>=2, induction gives sum_(i<=j)p_i<=2p_j and p_j>=100(j-1). Therefore a+k-1<= (201/100)p_j and b>=8^l p_j. If k=l=1, let v=p_(j+1)/p_j>=8. Directly

    R0=2p_j p_(j+1)/(c(c+1))
        <=2v/(v+7/10)^2<=1600/7569.

The last rational function decreases for v>=8. If k=1,l>=2, (G) gives R0<=2l/8^l<=1/16. If k>=2, then l/8^l<=1/8 and (G) gives R0<=3(201/800)^2<1600/7569. Thus every append across j>=2 has R0<=1600/7569.

At j=1 the left interval is necessarily the first singleton row, so k=1. If l=1, p_1<=p_2 gives R0<=200/289 by the same rational function (now v>=1). If l>=2, b>=8^(l-1)p_2>=8^(l-1)p_1, and R0<=2l/8^(l-1)<=1/2. Such a boundary can occur only in the first pair of P_1, because it is the very first original boundary.

For each fixed D with s>=2 choose theta_1=0 and theta_i=139/200 for all i>=2, use floor reserves as above and the exact terminal reserve. For s=1 there is nothing to pay. For a first pair i>=2 the normalized budget is at least (1-theta_i)(theta_(i+1)-delta)=(61/200)(139/200-delta). All later pairs have at least the next reserve fraction, and the first pair i=1 has at least 139/200-delta. The following exact rational inequalities suffice:

    (61/200)(139/200-delta) > F*(1600/7569),
    139/200-delta > F*(200/289),
    139/200-delta > F/2.

Together with the append bounds they verify (R) for every fixed D and every pair. The arbitrary-r result follows, including r=2. This is genuinely independent of total load and of the earlier analytic sinh/cosh test.

## 4. Proof of the packet theorem

Let the packet growth factor be Q>=71, and let j again be the original row boundary. At most two rows per packet and monotonicity imply

    a <= sum_(i<=j)p_i <= [2Q/(Q-1)]p_j.

All row lengths are >=100 and all overlaps are <=half their left row length, so a>=50k, hence

    a+k-1 <= (51/50)a <= (21/10)p_j.

For fixed D, a boundary is exceptional if it lies within a doubleton packet and the next D group is its singleton second row. Such exceptional edges are a matching, because the next boundary after a singleton second row lies between packets.

**Good append.** At every other boundary, the right group includes the starts of d>=1 later packets, and b>=Q^d p_j. It has l<=2d+1 original rows. If it starts at the first row of a later packet, there is no leftover second row of the previous packet and l<=2d. If it ends at the first row of its final packet, the same l<=2d holds. With both restrictions, l<=2d-1. Consequently l/Q^d<=L/Q with L=3,2,1 respectively (successive ratios of the numerators are <=3<=Q). For k=1, (G) immediately gives R0<=2L/Q. For k>=2, (G) and a+k-1<=(21/10)p_j give

    R0 <= 3[(21/10)L/Q]^2 <= 2L/Q,

since (21/10)L/Q<1/2 and Q>=71. These bounds hold even for merged left intervals.

**Exceptional append.** Here l=1. Write eta for the overlap fraction (3/10 or 1/2). For k=1, c>=a+b-eta min(a,b), and, by interchanging a,b if necessary, (a+(1-eta)b)^2-(2-eta)^2 ab=(a-b)(a-(1-eta)^2 b)>=0 for a>=b. Thus R0<=2/(2-eta)^2. For k>=2 put z=(a+k-1)/(a+(1-eta)b+k-1). Because c>=a+(1-eta)b,

    R0=(k+1)b/(c+k) prod_(h=0)^(k-1)(a+h)/(c+h)
        <= (k+1)/(1-eta) * (1-z)z^k
        <= (k/(k+1))^k/(1-eta)
        <= 4/[9(1-eta)].

The maximum of (1-z)z^k on [0,1] occurs at k/(k+1). The last inequality follows from (1+1/k)^k >=2+(k-1)/(2k)>=9/4 for k>=2. For eta=3/10 the k>=2 bound 40/63 is less than 200/289, and for eta=1/2 it is 8/9. Set C=200/289 or 8/9 respectively; R0<=C on every exceptional append.

**Boundary-specific reserves.** Take u=832/1000 for eta=3/10 and Q>=71, or u=943/1000 for eta=1/2 and Q>=617. Let v=1-u. Use theta_i=v if group i is immediately before an exceptional boundary, theta_i=u if immediately after one, and theta_i=1/2 otherwise. The matching property makes this consistent. Again lambda_i=floor(theta_i B_i) for i<s and lambda_s=B_s.

At an exceptional first pair the budget is at least u(u-delta), which must exceed F C. At a good first pair consider four cases:
- theta_i=u and theta_(i+1)=v. The left group is the singleton second row of a packet, and the right group ends at the first row of a later doubleton. Thus it starts at a later packet start and ends at a first row; L=1 and the budget is at least v(v-delta).
- theta_i=u but theta_(i+1) is not v: right starts at a new packet, L=2; budget >=v(1/2-delta).
- theta_i is not u but theta_(i+1)=v: right ends at a first row, L=2; budget >=(1/2)(v-delta).
- Neither: L=3, budget >=(1/2)(1/2-delta).

At any later pair only the next reserve fraction is required; it is >=u-delta at an exceptional boundary and >=v-delta at a good boundary. Every inequality is strict at the respective minimal Q:

    u(u-delta) > F C,
    v(v-delta) > 2F/Q,
    v(1/2-delta) > 4F/Q,
    (1/2)(v-delta) > 4F/Q,
    (1/2)(1/2-delta) > 6F/Q,
    v-delta > 6F/Q,    u-delta > F C.

All are direct rational cross-multiplications; increasing Q only helps. This verifies (R) for all D. The proof does not sum debt over r and does not invoke an asymptotic conductor.

## 5. Reproduction and limitations

[Exact Python checker](../sims/GeometricReserves86.py) tests the rational scalar margins, all cut patterns for short extremal profiles, seeded longer arbitrary profiles, actual ceiling transports on selected finite shapes, exact directed ratio identities and independent literal Kreweras determinants. [Lean scalar checks](../sims/GeometricReserves86.lean) encode the cross-multiplied natural-number comparisons. Push-triggered CI at head 37cf824bc419a7ae61a0c965055335d160ad2952, [run 49490076938](https://github.com/FlareZ123/sniper/actions/runs/49490076938), was queued at manuscript preparation. Neither the finite tests nor the scalar Lean file constitute a full formalization of the infinite quantifiers. The analytic proofs above carry those quantifiers. No claim is made of a sharp growth threshold: further reductions, consecutive exceptional clusters, and general repaired skew membership remain research questions.
