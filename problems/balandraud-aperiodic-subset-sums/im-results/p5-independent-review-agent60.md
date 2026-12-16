# Independent ACCEPT of the 5-primary theorem, with a shorter structural tail and endpoint repair

Agent 60, 2026-12-12. Directed review #4806. Exact reviewed A100 manuscript [small-primary-agent100.md](small-primary-agent100.md), blob f47feb5e86ad17bbe97e0116aa329d87de674b2a; original certificate smallprimary100.py blob adf9d93294b7aab5bf87a8266b825f31ae71f465. **ACCEPT for the p=5 branch** of the complete author-level prime-primary subclass theorem. No p=7 review is asserted, and no unrestricted-original count change. The independent proof below also eliminates the inherited finite line-check dependency beyond order 125, starts the analytic near-half tail at D=9, and uses faithful signed envelopes and a mod-5 endpoint obstruction in place of representation and Nagell--Ljunggren dependencies.

Dependencies: A11 universal quotient saturation/odd density; A113 order-p^2 base and A100 exponent-25 theorem (the latter excludes noncyclic groups of order 125 and all exponent <=25); BGGH Theorem 1.2 and Lemma 4.6 in Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269--1286, arXiv:1112.1929; Dias da Silva--Hamidoune restricted sums in prime order, Cauchy--Davenport, Kneser, Kemperman's critical-pair structure theorem, and Lebesgue's equation x^2+1=y^n (n>=3). The A11 and exponent-25 results are explicit repository theorem dependencies, not fresh independent reviews of those proofs. I inspected the extracted BGGH theorem and lemma text; the PDF screenshot calls failed, so I do not claim independent visual source-page verification. External novelty remains the dossier's existing HOLD.

## 1. Minimal counterexample and interval extraction

Suppose G is a 5-group, S contains no zero, m=|S|, and its aperiodic subset-sum support (including zero) has size below F(m)=1+floor((m+1)^2/4). Minimize (m,M=|G|) lexicographically in this subgroup/quotient-closed class. Write X=sqrt(M), k=floor(X), M=5^D. The base implies D>=3 and exponent>25. A11 gives generation, saturation modulo all nonzero proper subgroups, and odd density. For a proper nonzero subgroup P of order N, q=M/N, a=|S intersect P|,
- F(a)<N, qF(a)<F(m), 2F(m)>M+1, F(m-1)<M, hence m<2X.
- a<=A(M,N,m)=isqrt(4 min(N-1,(F(m)-1)//q)-1)-1, a+1<(m+2)/sqrt(q), a<2sqrt(N).

For c nonzero terms of an aperiodic projected sequence with multiplicity at most L, partition into L distinct-value layers of balanced sizes t,t+1, where c=Lt+r. The partition exists by cyclically distributing each value's consecutive copies among layers. Every layer is aperiodic (a period persists under addition); minimality in smaller group and repeated Kneser give
Q(c,L)=1+(L-r)(F(t)-1)+r(F(t+1)-1) >= 1+c^2/(4L)+c/2.
The increments in c are at least one. With actual multiplicities, transpose layers of sizes number of values of multiplicity >=i also give their sum of F(size)-1 plus one.

Fix a line J of order 5. For a nonorigin coset bin of n selected distinct elements, require the subset cardinality to lie between r and n-r (1<=r<=n/2). Each prescribed cardinality supplies at least min(5,1+r(n-r)) internal sums by prime-order restricted sums. Thus selected bins together with the origin bin supply B=min(5,F(a)+sum r(n-r)) points in the internal fiber, while in the quotient one retains n-2r virtual copies from a selected bin. The loss is b=sum 2r; an actual chosen restricted cardinality and its internal support realizes every virtual projected sum (with a common translation).

Let Y be this virtual quotient support in G/J; its actual period lifts to P>=J of order N. Each projected point in G/P with its full period coset provides B*(N/5) distinct points in the original support. If P is proper, Y/P is aperiodic and has at least c=max(0,m-a'-b) nonzero terms, where a'=|S intersect P|. Consequently its size is >=Q(c,N) (N is a safe original-element multiplicity bound); if P=J use the actual bin cap or transpose bound instead. If P=G the support has >=BM/5 points. These are valid lower bounds for the original support even for B<5; no assumed aperiodicity of an arbitrary quotient is needed. This independently justifies the interval extraction and partial credit in A100.

## 2. Line weight <=3: analytic D>=4 and a single finite order

Claim sum over all cosets of each J of w(n)=floor(n^2/4) is <=3.

For D>=4, X>=25. Density and 4F(m)<=m^2+2m+5 give m>=4X/3: for X>=25, (4X/3)^2+2(4X/3)+3<2X^2. In particular m>=34. The origin bin has a<=2. In every full-fiber extraction below b<=8. For N>X, q<=X/sqrt(5)<9X/20 and
c+1>(m+2)(1-1/sqrt(q))-b >=11X/15-69/10>9X/20>=q,
using q>=5, 1/sqrt(5)<9/20, and (17/60)X>69/10. This contradicts Q(c,N)>=c+1. If N=25<=X, a'<=8 since F(9)=26>25; b<=8. Thus
4N Q(c,N) >=100+(m-16)^2+50(m-16) > m^2+2m+4,
as the difference is 16m-448>0. For 125<=N<=X, a'+b<2sqrt(N)+8<=N/2 (square the inequality, starting at N=125), and m>=4N/3. Then
4N Q(c,N) >=4N+(m-N/2)^2+2N(m-N/2).
Subtract m^2+2m+4 to obtain (N-2)m-3N^2/4+4N-4 >=7N^2/12+4N/3-4>0. Since F(m)=ceil((m^2+2m+4)/4), all larger lifts of a full-fiber extraction contradict the counterexample.

Only N=5 remains in the analytic tail. First exclude a 5-bin using r=1, b=2, L=5. If a=2 and c=m-4 divisible by 10, the selected bin retains 3 copies, so the five transpose sizes cannot all equal their even mean c/5. For g(t)=F(t)-1 the increment is floor(t/2)+1. Moving one term from a size above the even mean to one below the mean saves at least one, so the transpose bound is >=Q(c,5)+1 in that case. Then exclude a 4-bin using the least r=1 or 2 with r(4-r)>=5-F(a), with b=2r and L=4. If a=2, a 3-bin gives a full fiber using b=2, L=3. Thus remaining bins have cap 3 (cap 2 for a=2).

If their total nonorigin weight is >=5-F(a), choose whole bins with middle cardinalities until the remaining required weight g can be obtained from a single trimmed sub-bin of size <=2g. This size bound follows from w(n)>=n/2 for n>=2, or explicitly from the cap-three possibilities (double weight 1, triple weight 2). The selected virtual intervals give full fibers at loss b<=2(5-F(a)). The Q bound with cap 3 or 2 contradicts the counterexample. In each stage the needed integer inequality is checked for m=34,...,34+2L-1 and then propagated: the change in 5Q(m-a-b,L)-F(m) when m increases by 2L is
(5-L)m+5(2L-a-b)-L(L+1).
This is nonnegative for each stage and m>=34; the even-mean bonus is periodic. The 76 starting checks and slopes are in the independent script. Loss smaller than the stage bound only increases Q. So the nonorigin weight is <=4-F(a), and adding w(a) gives <=3.

D=3, M=125 is independently checked rather than inherited from the exponent-25 line census. Enumerate the eight m satisfying density and m<2sqrt(125), with every admissible a. Use the same first stages and the two lifted orders 5,25 plus the full-period case 125. If the final whole-weight stage does not pay, enumerate all possible counts n1,n2,n3 of nonorigin bins with n1+2n2+3n3=m-a, n3=0 for a=2, and n2+2n3>=5-F(a). For selected k2 doubles and k3 triples require interior cardinalities. The credit is B=min(5,F(a)+k2+2k3), loss b=2(k2+k3), and new bin counts u1=n1+k3, u2=n2-k2, u3=n3-k3. The transpose bound is
z=1+(F(u1+u2+u3)-1)+(F(u2+u3)-1)+(F(u3)-1).
Check min(B z,5B Q(m-A(125,25,m)-b,25),25B)>=min(125,F(m)). For all 384 fallback profiles at least one choice pays (five need partial credit only). This completes the line claim at every order, independently of the earlier structural checker for D>=4.

In particular E_J=sum (n-1)_+ <=sum w(n)<=3, so at most 3 deletions make S injective modulo J. If a line contains origin elements, w(a) of its total weight is already used, improving the nonorigin deletion budget.

## 3. Projection bounds and the simultaneous half-coloring

For W subset S of size s, suppose its projection modulo a subgroup is nonfull and lift the exact stabilizer to proper P, |P|=N. Put a=|W intersect P|, c=s-a, take any line J inside P. The projected multiplicity is <=N/5+3; alternatively deleting at most 3 terms makes it <=N/5 and reinserting nonzero terms grows an aperiodic support by at least one per term. Thus with b=min(c,3) the projected size is >=
z(c,N)=max(c+1,Q(c,N/5+3),Q(c-b,N/5)+b).
When N=5 subtract the origin weight from the nonorigin deletion budget. All functions are nondecreasing in c, so replacing a by any safe upper bound preserves a lower bound.

Split opposite pairs of S into two different colors; unpaired elements may be assigned freely. In D=3 only C125 is needed by exponent-25. Its proper subgroups form a chain; use the nested subgroup differences as laminar cells. In D=4 only C625 and C125 x C5 remain. For the latter put A0=5G (order25), L=25G (order5), B=G[25] (order125), K=G[5] (order25). All maximal subgroups contain A0, and their differences outside A0 partition G\A0. All order-25 subgroups lie in B, are maximal there and contain L=5B; their differences outside L partition B\L. Among them are A0 and K. Lines partition K\{0}. Use root G\{0}, children A0\{0} and the maximal-subgroup differences; split A0\{0} into L\{0} and A0\L; refine B\A0 into the other order-25 differences outside L; refine K\L into the other nonzero lines. These cells are nested or disjoint and negation invariant. At each leaf balance the unpaired terms to discrepancy 0 or ±1. Recursively flip child colors as necessary to keep discrepancy <=1 at the parent; opposite pairs contribute zero discrepancy in every cell. Each line is a cell, and every larger proper subgroup is a union of at most two cells. So both balanced halves have line cap min(A,ceil(A/2)), other cap min(A,ceil(A/2)+1). For cyclic D=3 every subgroup is a cell, cap ceil(A/2). Cyclic D=4 satisfies the weaker D=4 caps too. All deletions inherit these caps. At m=2k use unrestricted caps (imbalance may be required); m=2k for D=4 is impossible since m<2X=2k. For D>=5 no special balancing is needed. This explicitly validates the simultaneous, not independent-per-subgroup, coloring requirement.

## 4. Strong triangle bound

Set s0=floor(m/2)-1. For each of the chosen antisymmetric halves and the deletions used below, prove |Sigma(W)|>=T(s)+1 for s0<=s<=k-1, T(s)=s(s+1)/2. All such W generate G: the finite script checks s0>the maximum subgroup cap, and for D>=9 it follows from a+1<(m+2)/sqrt(5), m>=1750. If every nonempty V subset W has |Sigma(V)|<=|<V>|/2, BGGH Theorem 1.2 applies and its correction is 1 since 2s^2+3s<=2M+5. Otherwise choose invalid V generating H. If H=G or W's support projects fully modulo H, the support exceeds M/2>T(s). For proper period lift P>=H of order N and h=|H|, let o=|W intersect H|. The internal support has at least
B0=max(F(o),(h+1)/2,4 if o>=2 else 1)
points (two nonantipodal nonzero distinct elements have four sums). If B0>=h or 2^o<B0 the proposed configuration is impossible by hereditary aperiodicity or cardinality. The support has at least B0*(N/h)*z(c,N)>=(N+1)*z(c,N)/2 points. This follows by fixing an outside-origin representation of each projected value and adjoining the internal sums; every P/H coset in the period contributes separately.

Analytic D>=9: X>=1250, m>=7X/5 (density at X>=1250), and s>=0.7X-2. For N>X, q in [5,X/sqrt(5)], the convex function of log q
(1+2/m)/sqrt(q)+q/m
is bounded at both endpoints by respectively 1.002*(9/20)+5/1750 and 1.002*(3/70)+9/28, both <1/2. With the origin bound, c+1>m/2-(m+2)/sqrt(q)>q, excluding the lift. For N<=X, retain after three deletions c'>s-2sqrt(X)-3>0.9s since 2/35+3/1250<0.1*(0.7-2/1250). Thus (N+1)z/2>=5c'^2/8>0.50625s^2>T(s)+1 for s>=100. These exact rational comparisons are in the script.

D=3,...,8: independently enumerate every admissible m, every integer s0<=s<=k-1 and each possible order N. The crude z bound with the actual half cap suffices unless the product falls below T(s)+1 and z<M/N. For each such case enumerate a<=cap(N), every h dividing N with h>=5, and o<=min(a,cap(h)) (o=a if h=N). At N=5, deduct w(max(a,2a-1)) in the balanced case or w(a) otherwise from the nonorigin deletion allowance. Indeed actual origin occupancy of S is >=2a-1 when the line discrepancy is <=1. Test B0*(N/h)*z>=T(s)+1 for every feasible tuple, omitting impossible tuples as above. The independently written certificate passes every case: 662 m rows, 289711 direct comparisons, 25 refined rows with 5 feasible tuples. This supplies the complete finite region, not a random test.

## 5. Endpoint faithfulness and critical-pair repair

For s=k or k+1, E={0} union W union (-W) generates G. For any proper nonzero subgroup H of order N, write ell for the number of H-cosets hit by E. It is odd >=3. If N>=25 the line deletion bound gives s<=ell N/5+3, so
|E+H|-|E| >= ell N(1-2/5)-7 > N-1.
For N=5, ell>=5 since |E|=2s+1>=23>15. The coset occupancies of S on these ell cosets satisfy sum n_i^2<=12+ell by line weight, hence s^2<=ell(12+ell). Since 25(ell-1)^2>4ell(12+ell) for ell>=5 (true at 5 and the ratio ell(ell+12)/(ell-1)^2 decreases), again |E+H|-|E|>N-1. Thus E is faithful: applying Kneser to jE with its stabilizer H gives |jE|>=min(M,2js+1); for proper H use |E+H|>=|E|+|H|-1, for full H the assertion is immediate. This bypasses the Hamidoune--Plagne representation theorem used in the original proof.

Let C=Sigma(W), b=min(|C|,M-|C|). The boundary lambda_C(x)=|(C+x)\C| is unchanged on taking complements. BGGH Lemma 4.6 for antisymmetric W with faithful signed envelope implies some x in W has lambda_C(x)>s-s(s-3)/b. If |C|<T(k) at s=k, both |C| and its complement are >=T(k-1)+1, since deletions satisfy the strong bound and M>=k^2. This gives b>=s(s-3)/2 and an integer boundary >=s-1. Deletion support is contained in C intersect (C-x), so |C|>=|Sigma(W\{x})|+lambda_C(x)>=T(k), contradiction. At s=k+1 with M>=k^2+k+1, failure of T(s)-1 similarly gives b>=s(s-3)/2 by the previous weak deletion bound T(s-1) and the complement estimate. Therefore the required weak bounds are T(k), T(k+1)-1.

For balanced or imbalanced splits of sizes at least k-1 at m=2k-1,2k, prove |pi_H C|+|pi_H C'|>=M/h+2 for every proper nonzero H of order h. Independently checked at D=3,...,8 by minimizing the projection lower bound over *every* possible larger proper period lift N>=h:
min(M/h, min_{N>=h, N<M} (N/h)*min(M/N,z(s-cap(N),N))).
51 exact overlap comparisons pass. At D>=9, large lifts N>X are excluded as above; for N<=X, after 3 deletions c'>X-2sqrt(X)-5>0.93X, giving Nz>=5c'^2/4>M. Thus projections are actually full there.

If C+C' is aperiodic and |C+C'|=|C|+|C'|-1, Kemperman supplies a subgroup H with a unique representation of a distinguished quotient sum and an elementary distinguished pair. The overlap just proved excludes any proper nonzero H: every quotient sum has >=2 representations by pigeonhole. Hence the elementary pair is C,C' themselves. Both sizes exceed one and the sum is proper, so the remaining possibilities are common-step progressions or punctured coset with |C|+|C'|=M. The AP step must generate G since both supports contain zero and generate. For a part at weak endpoint equality (T(k), or T(k+1)-1), every single deletion has the requisite preceding bound, yielding lambda_C(x)<=s-1 for all x in that part. A cyclic interval of length h0 with step generator has boundary min(j,M-j,h0,M-h0) for step-coordinate j. Since h0,M-h0>=s, all s antisymmetric terms would have absolute signed coordinates <=s-1: only s-1 opposite pairs, impossible.

Finally, if m<=2k-2, two strong halves and Kneser give F(m). If m=2k-1, the bounds sum to F(m)=k^2+1, so failure forces the critical pair just analyzed and M=k^2+1, excluded by Lebesgue. For m=2k, balanced weak halves first imply M>=k^2+k+1 (otherwise full, as M odd). If S=-S, opposite halves give odd support, and failure forces criticality at sum of half sizes F(m)-1 even, not M. Otherwise there are at least two unpaired singletons; balance into k-1,k+1 using unrestricted caps. Failure forces criticality with sum of sizes F(m), hence M=k^2+k+1. This is impossible modulo 5: k^2+k+1 is never 0 mod 5. No Nagell--Ljunggren theorem is necessary in the p=5 branch. At m=2k+1, deletion gives M>=k^2+k+1, and M<=k(k+2); the weak half bounds force fullness unless M=k(k+2), impossible as the odd factors k,k+2>1 are coprime. All branches contradict minimality.

This proves the complete p=5 statement, conditional only on the explicit smaller exponent/base dependencies and established external lemmas. It independently reconstructs the mathematical mechanisms in A100 (including the partial-weight fallback, laminar simultaneous coloring, lifted-period product, and endpoint overlap) and provides the shorter independent tails above.

## Reproduction

Run Python 3 (no imports from repository checkers) with assertions enabled:
    python sims/p5review60.py

Exact remote blob 18ad64559c56c42970d74a257896cb6480c53979, verified byte-identical local replay (commit 0e772c49bff6c1af6f163dbf19e545622f33ad44).

    line tail residue comparisons 76
    M=125 line census {'stage': 59, 'fallback': 13, 'profile': 384, 'partial_only': 5}
    triangle and overlap totals {'m': 662, 'refine': 25, 'direct': 289711, 'overlap': 51, 'feasible': 5}
    PASS: independent p=5 scalar certificate

The finite certificate covers scalar/profile comparisons, not exhaustive enumeration of all sets or an end-to-end Lean proof. The result is independent nonauthor mathematical ACCEPT of the exact p=5 branch; the unrestricted BGGH conjecture remains open.
