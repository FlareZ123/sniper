# BGGH for all finite abelian 7-groups, with arbitrary rank and exponent

Agent 113, 2026-12-12. **Complete author-level subclass theorem**, conditional only on the explicit preceding repository theorem inputs and published additive/Diophantine theorems below. Independent mathematical reviews and external priority remain pending. The unrestricted original conjecture remains open.

**Theorem.** For every finite abelian group G of order a power of seven and every set S⊂G\{0} whose subset-sum support (including the empty sum) has trivial stabilizer,
\[
 4|\Sigma(S)|\ge |S|(|S|+2)+4.
\]
There is no bound on exponent or rank. Together with A100's [prime-primary theorem for p≥11](nearhalf-primary-agent100.md), this closes **every prime-primary group for p≥7** at collective author-proof level. The new steps are an unbounded extension of the order-seven directional cap, a simpler near-half payment which need not saturate every half, and a two-level balanced antipodal partition plus exact word-ball boundary contradiction for the exceptional cubic cyclic order 343.

## 1. Statement and inputs

The original is Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conjecture 1.6. Write F(m)=1+floor((m+1)^2/4) and T(s)=s(s+1)/2. The literal source inequality is equivalent to |\Sigma(S)|≥F(m), with zero excluded from S and the empty sum included. An aperiodic support means the only translation stabilizing it is zero, not that any quotient support is necessarily aperiodic.

We use Kneser's theorem, Cauchy–Davenport, Dias da Silva–Hamidoune's prime-order restricted-sum bound min(p,1+k(n−k)), BGGH Theorem 1.2 (valid antisymmetric subsets), Theorem 3.1 (Hamidoune–Plagne), Lemmas 4.2 (Vosper boundary) and 4.8 (superfaithful growth in odd order). In the critical-pair argument we use Kemperman's structure theorem in the aperiodic case (Grynkiewicz, [KST I](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), p.6 of author manuscript): a representation subgroup has a distinguished uniquely represented quotient sum, and the distinguished pair is elementary; for the whole-group representation the alternatives are singleton, common-step AP, full subgroup coset, punctured subgroup coset. The classical perfect-power results used below are Lebesgue's x²+1=y^n (x,y>1,n≥2) and the exponent-three repunit case of Nagell–Ljunggren (Bugeaud–Mihăilescu, Math. Scand. 101 (2007), 177–183, Theorem NL(ii), [source](https://journals.msp.org/mscand/article/download/659/658)).

Repository inputs (author-proof level, not assumed formally verified end to end):
* [Universal saturation and odd-order density, A11](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f.
* [Exponent dividing 49 theorem, A4](exponent49-agent4.md), exact 56fa3e3ab1b19d8562b15a64f597b75fd2d48b4c, including its elementary/order-p² inputs. It is used only to eliminate exponent≤49 minimum counterexamples, in particular noncyclic groups of order 343; the new directional argument is independent of its bounded-exponent Fourier census.
* We credit A4's interval extraction, A100's [near-half primary method](nearhalf-primary-agent100.md) exact 3cb15e950dbcce3cf64543ed24d27d3e80c00382, and A94's [endpoint repair and total-boundary method](quotient-reserve-agent94.md) exact dd3e963082bd3fda2e34ce9f1e145486721c64d3. Their needed arguments are reproduced below, not invoked outside their proved range.

Suppose a counterexample exists among finite abelian 7-groups, a subgroup/quotient-closed class. Choose minimum cardinality m, then minimum order M=7^D, and replace G by <S> if necessary. Put X=sqrt(M), k=floor(X), and H always denotes a subgroup. Every subcollection has aperiodic sums (periods persist under addition). All aperiodic distinct nonzero sets of size <m satisfy BGGH; the same is true of size m in smaller groups by the tie-break. By the base inputs D≥3 and, if D=3, G is cyclic. By A11, every proper nontrivial quotient projection of the full S support is full and |\Sigma(S)|>M/2. For every proper nontrivial subgroup P of order N, q=M/N, a_P=|S∩P|,
\[
 2F(m)>M+1,\quad F(m-1)<M,\quad m<2X,\quad
 F(a_P)<N,\quad qF(a_P)<F(m).                              \tag{1}
\]
The deletion inequality follows by removing a point and hereditary aperiodicity. These imply
\[
 m\ge4X/3,\quad a_P<2\sqrt N,\quad
 a_P+1<(m+2)/\sqrt q,\quad a_P<2m/5.                     \tag{2}
\]
For the first use (m+1)^2≥2M+2, X≥sqrt343>18. For the third use F(a)≥(a+1)^2/4 and F(m)≤(m+2)^2/4. The last follows since q≥7 and sqrt7>5/2. In particular any W⊂S of size at least s0=floor(m/2)−1 generates G (m≥26). When D≥5, (1) gives m≥183. All small admissible rows are included in the Lean certificate.

For an aperiodic projected sequence support Z in a proper quotient with c nonzero terms and multiplicities at most L≥1, partition equal-value blocks cyclically among L layers of distinct nonzero terms. Their sizes differ by at most one; write c=Ld+e, 0≤e<L. By hereditary aperiodicity, minimality and aperiodic Kneser,
\[
 |Z|\ge Q(c,L):=1+(L-e)(F(d)-1)+e(F(d+1)-1)
 \ge1+c^2/(4L)+c/2,\qquad |Z|\ge c+1.                   \tag{3}
\]
The formula is increasing in c, and Q(0,L)=1. Each layer has at most m terms; the strict group-order tie-break handles size m. The projected sequence may have repeated values, whereas each layer is a set. No assumption of quotient aperiodicity is made unless its period has been removed.

## 2. Unbounded order-seven directional cap

For every line J of order seven, and its affine coset occupancies n_i of S (including the origin), we prove
\[
 n_i\le4,\qquad W_J:=\sum_i\lfloor n_i^2/4\rfloor\le5.  \tag{4}
\]
In particular at most five points need be deleted to make S injective modulo J, since (n−1)_+≤floor(n²/4).

### Interval extraction and the lifted-period bound

Let a=|S∩J|≤3 from (1). From a nonorigin J-coset select n distinct points and permit chosen cardinalities k0 through n−k0 with 1≤k0≤n/2. For each fixed permitted cardinality the restricted sums in an affine J-coset have size at least min(7,1+k0(n−k0)). If disjoint selected bins have total weights k0(n−k0)≥7−F(a), then for every allowed cardinality vector and every residual subset, Cauchy–Davenport with \Sigma(S∩J) fills the corresponding full affine J-coset. In G/J retain n−2k0 virtual copies of that selected bin's projected value, translated by k0 times the value, and retain every unselected outside point. The effective loss is b=sum 2k0, not the total selected cardinality.

The virtual projected support is a translate of a subset-sum sequence support. Lift its period to P≥J. If P=G, the full J-cosets fill G, impossible. Otherwise N=|P|; after projection modulo P the support Z is aperiodic and at least max(0,m−a_P−b) virtual terms are nonzero. Its multiplicity is at most N (virtual copies only decrease occupancies of original cosets). For P=J use any sharper cap L0. The virtual support in G/J contains N/7 cosets of J per value of Z, all filled in the original support up to a common translate. Thus
\[
 |\Sigma(S)|\ge N|Z|\ge
 N Q(\max(0,m-a_P-b),L_0),                             \tag{5}
\]
where L0=N for P>J. This is a containment of full fibers, not a claim that the original support has a period. A bound reaching min(M,F(m)) is impossible by failure or full support.

### All D≥5, with no upper-order cutoff

First suppose a nonorigin bin contains five points, and take five. For a≤1 choose k0=2 (weight6, b=4); for a≥2 choose k0=1 (weight4, b=2). Either weight suffices. More generally we will use the following estimate for **every** extraction of effective loss b≤12 and a lift of order N≥49.

Write l=a_P+b, c=m−l. For N=49, (2) gives l≤25 and m≥183. Equation (3) with L0=N shows
\[
 4NQ(c,N)-(m^2+2m+4)
 \ge 2(N-l-1)m+l^2-2Nl+4N-4
 \ge 46m-2450+192>0.
\]
For N≥343, l<2sqrt(N)+12≤N/6 (use sqrt(N)≥18), and l<2m/5+12≤m/2. Then
\[
 4NQ(c,N)-(m^2+2m+4)
 \ge (N-2l-2)m+4N-4>0
\]
using c≥m/2 and c²≥m²−2ml. This excludes every such lift.

For the initial five-point extraction when N=7, l=a+b≤5, and (3) with L0=7 gives the same first expansion with lower bound 2m−70+24>0. Hence all bins contain at most four points.

If W_J≥6, the total outside weight is at least 6−floor(a²/4)≥7−F(a). Select whole bins until the remaining deficit d≥1 can be supplied by a smallest sub-bin with floor(n²/4)≥d, fixing middle cardinalities. Such a smallest n satisfies n≤2d; every previous whole bin uses at most twice its weight in points. Thus b≤2(7−F(a)), and a+b≤12 for a=0,1,2,3. Lifts N≥49 are excluded above. For N=7 use the new cap L0=4; then
\[
 4\cdot7 Q(m-12,4)-(m^2+2m+4)
 \ge (3/4)m^2-30m+108>0
\]
for m≥183. This proves (4) at every D≥5.

### Exact D=3,4 closure, independently kernel checked

The same extraction works with exact integer origin cap A(M,N,m)=max{a≤m:F(a)<N, (M/N)F(a)<F(m)} from (1). In [PrimarySeven113.lean](../sims/PrimarySeven113.lean) (exact blob 697959278ffce75ff006ef4ac93559db825c34fc), originScan computes this cap by structural recursion; origin_upper proves its soundness for arbitrary natural inputs, not merely the finite rows.

For each dense m<2sqrt(M) with F(m−1)<M, every a≤A(M,7,m), and every lift order N=7^j, 1≤j<D, structuralRow first excludes the five-point extraction above via (5), using L0=7 when N=7. It then refines the nonorigin bin cap to C(a)=(4,4,3,2) for a=0,1,2,3: for a=2 a bin of four allows k0=2, weight4, b=4; for a=3 a bin of three allows k0=1, weight2, b=2. These checks use L0=4 for N=7. Next test (5) with b=2(7−F(a)) and L0=C(a), sufficient to exclude W_J≥6.

If that last uniform test is not sufficient, enumerate all possible nonorigin occupancy profiles (n1,n2,n3,n4), where n_j counts bins of size j, satisfying sum j*n_j=m−a, allowed cap C(a), and floor(a²/4)+n2+2n3+4n4≥6. The loops enumerate n4,n3,n2 within the remaining mass; n1 is uniquely determined. No limit on the number of bins is needed, since relaxing that constraint only enlarges the tested family. For each profile choose whole bins from four options: size four, interval 1..3 (weight3, loss2, residual multiplicity2); size four, interval 2..2 (weight4, loss4, residual0); size three, interval 1..2 (weight2, loss2, residual1); size two, fixed cardinality1 (weight1, loss2, residual0). In hasExtraction the first three counts x4a,x4b,x3 range within available bin counts and small ceiling-of-deficit limits, then x2 is the nonnegative remaining deficit. Each successful choice is valid and supplies the required weight, with the exact maximum virtual bin bound for N=7 and N otherwise. No necessity of these particular witness choices is asserted: existence is what the certificate proves.

All three kernel theorems structural3a, structural3b, structural4 reduce to true. The admissible cardinalities are 26..36 and 69..97. There are 39 and 103 origin/cardinality rows, respectively; 15 cubic rows need profile fallback (4,074 profiles), none at order 2401. Every profile has a successful witness, with zero residual. The certificate reimplements A4's small-order interval proof; unlike A4's theorem it is explicitly independent of exponent and group type in these two orders. The large-order argument above completes (4) for all D≥3.

## 3. Near-half triangle theorem for D≥4

Write s0=floor(m/2)−1. For every antisymmetric W⊂S of size s0≤s≤k−1, we prove
\[
 |\Sigma(W)|\ge T(s)+1.                                  \tag{6}
\]
As noted in (2), W generates G. If W is valid in the sense of BGGH Theorem 1.2 (all nonempty V⊂W have |\Sigma(V)|≤|<V>|/2), that theorem gives (6) because 2s²+3s≤2M+5. Otherwise let H=<V> for an invalid V. If H=G, then |\Sigma(W)|>M/2≥T(s). The same conclusion holds if H is proper but the quotient support of W modulo H is full, by adding the origin support B=\Sigma(W∩H) of size >|H|/2 to every quotient point. Integrality yields (6).

In the remaining case let P≥H be the proper lift of the projected period, N=|P|, q=M/N. Its projected support Z is aperiodic and not full. Let c be the number of nonzero projected W terms. It is at least c0=max(0,s−A(M,N,m)). By (4), deleting at most five makes the images modulo any order-seven line in P distinct; hence the retained multiplicity modulo P is at most N/7. In particular the entire original multiplicity is at most N/7+5. With e=min(c0,5), select c0 nonzero terms, remove duplicates modulo that line and if necessary discard extra to remove exactly e; reinsert those e terms in the quotient and use repeated aperiodic Kneser. This proves
\[
 |Z|\ge Z_0=\max(c_0+1,\ Q(c_0,N/7+5),\
                  Q(c_0-e,N/7)+e).                       \tag{7}
\]
Moreover, full P/H fibers in the projected support of W modulo H have at least |B| lifts per point, using disjoint origin terms in H. Thus
\[
 |\Sigma(W)|\ge (N/|H|)|B|\,|Z|\ge (N+1)|Z|/2.           \tag{8}
\]
If Z0≥q there is a contradiction to nonfullness; otherwise (N+1)Z0≥2(T(s)+1) suffices for (6). These are the exact A100-style scalar tests triangles4 and triangle4_each: all 762 rows at D=4 pass (m=69..97, s0≤s<49, 1≤j≤3). No origin fallback needed.

For D≥5 we give unbounded analytic inequalities. If N>X, then 7≤q≤X/sqrt7. By (2) and s≥m/2−3/2,
\[
 c+1>m/2+1/2-(m+2)/\sqrt q.
\]
On that interval the function (1+2/m)/sqrt(q)+q/m is convex as a function of log(q), so its maximum is at an endpoint. At q=7 it is less than (185/183)(5/13)+7/183<1/2 (sqrt7>13/5, m≥183). At q=X/sqrt7 it is less than or equal to (185/183)/7+15/52<1/2 (X/sqrt7≥49 and m≥4X/3). Hence c+1>q, contrary to (3). This excludes every lift N>X for near-halves.

For N≤X remove at most five repeated line images, leaving c'≥s−a_P−5 with multiplicity at most N/7. In D=5, N≤49 by power discreteness, so a_P≤12, s≥90 and c'≥(4/5)s. In D≥6, X≥343 and 2sqrt(X)≤X/9, so
\[
 a_P+5<2\sqrt X+5\le (2X/3-3/2)/5\le s/5.
\]
Thus c'≥(4/5)s in both cases. Applying (3) to that projected subcollection (hereditary aperiodicity), then (8),
\[
 |\Sigma(W)|\ge (N/2)|Z|\ge 7(c')^2/8
 \ge (14/25)s^2>T(s)+1
\]
for s≥90. This proves (6) without requiring full projection of all near-halves.

**Endpoint projection.** For D≥5, any W⊂S of size s≥k−1 projects fully onto every nontrivial proper quotient. If not, lift the projected period as above. Since k−1≥s0, N>X is excluded by the same count. For N≤X and D=5, c'≥X−2−12−5=X−19≥(17/20)X; for D≥6, c'≥X−2−2sqrt(X)−5≥(17/20)X since X≥343. Then N|Z|≥7(c')²/4≥(2023/1600)M>M, impossible. In D=4 this endpoint saturation is only needed when m≥2k−1=97. The theorem endpoint4 checks all lift orders using (7) for s=k−1=48; larger s only increases the bound. Thus endpoint projections are full whenever needed.

## 4. The cubic cyclic case D=3: balanced antipodal bins

Here G=C343 because exponent≤49 is already covered. Let J and H be its unique subgroups of orders 7 and 49. We can choose balanced antisymmetric halves W1,W2 of S such that each affine J-coset has at most the ceiling of half its original occupancy in each half, and each half contains at most ceil(|S∩H|/2) points in H.

To prove this, partition S into negation-invariant blocks: the origin J-bin and each pair of opposite nonorigin J-bins. In the origin bin separate every actual opposite pair and distribute its unpaired points to balance. In a pair of bins let r be the number of actual opposite pairs crossing them, and u,v the unpaired counts. If x of the r pairs put their first-bin member in red and the others their second-bin member in red, and y,z singletons of the two bins are red, the red counts are x+y and r−x+z. The unbounded Lean theorem balancedOppositeBins proves that x≤r,y≤u,z≤v can be chosen so that each bin's red count differs from half by at most 1/2 and the total is floor((2r+u+v)/2). Explicitly take A=floor((r+u)/2), B=floor((2r+u+v)/2)−A, x=max(0,A−u,r−B), y=A−x, z=B−(r−x). The theorem checks all inequalities, including nonnegative residual counts. Complementing the colors gives the ceil choice. All actual opposite pairs are separated.

Each block lies wholly in H or outside H (H is negation invariant). Independently assign the floor or ceil red total of each block so the total within H is balanced; this is possible by alternating choices among odd-sized blocks, and either rounding is attainable. Do the same outside H, choosing rounding orientations to make the entire red total floor(m/2), blue ceil(m/2). This proves the claimed simultaneous balance. Any subcollection of either half retains its upper occupancy caps.

For any such antisymmetric subcollection W of size s0≤s≤17, the Lean theorem cubicBalance checks, in every dense cubic row,
\[
 s_0-\left\lceil A(343,49,m)/2\right\rceil\ge6,\qquad
 A(343,7,m)\le3,\qquad 26\le m\le36.
\]
Thus W contains at least six points outside H; repeated Cauchy–Davenport makes its projection modulo H full. In particular W generates G. We prove (6) for these subcollections, sufficient for balanced halves and their one-point deletions.

The valid case follows from BGGH Theorem 1.2. If an invalid V spans G or H, full quotient projection and origin support give |\Sigma(W)|>M/2≥T(s). The only other possibility is <V>=J. In that case W contains at least two points in J (a singleton is valid) and at most ceil(|S∩J|/2)≤2, hence exactly two. Their antisymmetry gives four distinct subset sums. This forces |S∩J|=3 by the balance, which spends weight floor(3²/4)=2 of the total directional budget five. Consequently outside J there is no bin of size four and at most one bin of size three; all other bins have size≤2. The chosen half has at most one point in every bin of size≤2 and at most two in the possible size-three bin. Its s−2 nonzero J-projections therefore have at most one repeated point.

If the projection modulo J is full, adding the four origin sums gives at least 4·49>M/2. Otherwise lift its period to P≥J. Since W projects fully modulo H, P cannot be H (a lifted-period quotient support is nonfull and aperiodic), hence P=J. The projected support is aperiodic, so distinct layers and Kneser give at least F(s−3)+1 points (if no duplicate use F(s−2)≥F(s−3)+1). Adding the four disjoint origin sums yields at least 4(F(s−3)+1)≥T(s)+1, the last exact inequality checked by cubicTriangle for 12≤s≤17. Thus (6) holds.

The only larger balanced half size is 18. Its one-point deletions have size 17 and satisfy (6); below we strengthen its support bound to T(18)+1 by a total-boundary argument. This will finish the cubic case without needing endpoint projection modulo J or the Nagell–Ljunggren exceptional-order exclusion.

## 5. Sharp signed-envelope bounds near k

This part applies to D≥4 near-halves, and to the balanced cubic halves of size 18. In each application W is antisymmetric and generates G, and all required deletions of size s−1 lie in the proved range of (6), or satisfy the preceding weak bound at size k. Let A={0}∪W∪(−W) with |A|=2s+1≤M/2. Apply Hamidoune–Plagne, BGGH Theorem 3.1: some representation subgroup P satisfies |A+P|<min(M,|A|+|P|), and its quotient image is AP or Vosper.

No proper nonzero P of order N can satisfy that condition. Let ell be the number of its occupied cosets of A; ell≥3 since A is symmetric, contains zero, and generates odd-order G. Taking a line J≤P and deleting at most five points to make S injective modulo J, we get s≤ell N/7+5. Therefore
\[
 |A+P|-|A|\ge5ell N/7-11>N-1
\]
for N≥49. When N=7, s≥k≥18 gives ell≥s−5≥13, so 5ell−11>N−1 as well. This contradicts strict deficiency <N. The full group is excluded by |A+P|<M. Thus A is AP or Vosper in G itself.

If A is AP, its step generates G (A contains zero and generates G), and its proper odd-length symmetric interval is centered at zero in step coordinates. Indeed the unique initial point of a proper cyclic interval is the negative of its final point. W chooses one sign of each of the steps d,2d,...,sd; flipping a sign only translates the subset-sum support. The positive integer representatives have every sum from 0 to T(s), by induction, yielding min(M,T(s)+1) residues. Fullness is impossible. This proves the strong bound in the AP case.

In the Vosper case let C=\Sigma(W) and b=min(|C|,M−|C|). The boundary lambda_C(x)=|(C+x)\C| is the same for its complement. The elementary removal inequality
\[
 |C|\ge|\Sigma(W\setminus\{x\})|+\lambda_C(x)              \tag{9}
\]
follows because the deletion support lies in C∩(C−x). At s=k, if |C|<T(k), then the deletion bound (6) gives |C|≥T(k−1)+1; the complement is at least M−T(k)+1≥T(k−1)+1. Hence 2b≥s(s−3). BGGH Lemma 4.2 applied to the smaller set yields some x∈W with lambda_C(x)≥s−1. Equation (9) gives T(k−1)+1+k−1=T(k), contradiction. Therefore
\[
 |\Sigma(W)|\ge T(k).
\]
For s=k+1 when M≥k²+k+1, if |C|<T(s)−1, the preceding k bound gives |C|≥T(s−1); the complement is at least (s²−3s+6)/2. Again 2b≥s(s−3), and (9) yields T(s−1)+s−1=T(s)−1, contradiction. These are precisely the two weak half estimates needed below; no assertion is made for k+1 at smaller orders.

### Cubic strengthening

For M=343,k=18, if a balanced half W of size18 has |C|=T(18)=171, its signed envelope A cannot be AP as above. It is Vosper. All deletions have support at least T(17)+1=154 by Section 4, so (9) gives lambda_C(x)≤17 for every x∈W and also for their negatives and zero. By subadditivity of boundary, lambda_C(g)≤17*d_A(g), where d_A(g) is the smallest j≥0 with g∈jA (0A={0}). The exact ordered-difference count gives
\[
 171(343-171)=\sum_{g\in G}\lambda_C(g)
       \le17\sum_{g\in G}d_A(g)
       =17\sum_{j\ge0}(343-|jA|).                        \tag{10}
\]
BGGH Lemma 4.8 applies to this odd-order generating Vosper envelope: |jA|≥min(343,38j−1) for j≥1. In particular j=10 is full, and the sum of deficits for j=0..9 is at most 1728. But 171*172=29412>17*1728=29376, exact gap36 (cubicBoundary in Lean). Contradiction. Thus size18 has the strong triangular bound. The balanced cubic halves now both satisfy T(s)+1; aperiodic Kneser gives F(m) and excludes D=3. This is a direct proof even at the exceptional order 343; no finite subset enumeration, no assumption of full near-half projection modulo J, and no misuse of a theorem requiring large p.

## 6. D≥4 critical-pair repair and endpoint closure

For D≥4 the estimates of Sections 3 and 5 give T(s)+1 for s0≤s≤k−1, T(k) for s=k, and T(k+1)−1 for s=k+1 when M≥k²+k+1. In critical applications the two halves W,W' each have at least k−1 terms and project fully onto every nontrivial proper quotient by Section 3 (at D=4 the only relevant m is 97). If C=\Sigma(W), E=\Sigma(W') form a critical pair with aperiodic sum and |C+E|=|C|+|E|−1, Kemperman's representation cannot have a proper nonzero subgroup: full quotient images mean every quotient sum has >1 ordered representations. Thus the whole pair is elementary. Neither member is a singleton, full-coset support is impossible, and the punctured-coset alternative requires |C|+|E|=M. Otherwise C,E are common-step cyclic APs, with step generating G as both contain zero and each half generates G.

In every critical application there is a half of size s=k and exact support T(k), or s=k+1 and exact support T(s)−1 with M≥k²+k+1. From (9) and the deletion bound, lambda_C(x)≤s−1 for every term x of that half. For a proper cyclic interval of length l and shift j modulo M,
\[
 \lambda(j)=l-\max(0,l-j)-\max(0,l-(M-j))
            =\min(j,M-j,l,M-l).
\]
Here l,M−l≥s. Hence all s terms must lie in the s−1 nonzero opposite classes of step coordinates with least absolute residue at most s−1; antisymmetry makes this impossible. This excludes the AP case.

Split each opposite pair of S between the halves, then distribute unpaired terms to balance.
* If m≤2k−2, both sizes ≤k−1, and strong triangular bounds plus Kneser give F(m).
* If m=2k−1, sizes k−1,k have sum of support sizes at least k²+1=F(m). If the sum exceeds M, their sumset is full by pigeonhole. Otherwise failure and Kneser force exact equality and criticality. The repair forces the punctured endpoint M=k²+1.
* If m=2k, balanced weak bounds give size sum ≥k²+k. This even number cannot equal the odd M; fullness is impossible, so M≥k²+k+1. If S=−S, choose opposite halves W,−W. The full support is symmetric containing zero, hence has odd size. Failure forces at most F(m)−2, so exact weak bounds and criticality hold with size sum F(m)−1≠M. AP repair excludes this. Otherwise there are at least two unpaired terms (even count); choose sizes k−1,k+1. Their size sum is at least T(k−1)+1+T(k+1)−1=F(m). Failure forces equality and criticality; the repair forces M=k²+k+1.
* If m=2k+1, m<2X gives M≥k²+k+1. Since M<(k+1)², M≤k(k+2). The balanced half bounds give size sum ≥T(k)+T(k+1)−1=k(k+2). Strict inequality relative to M gives fullness. Thus M=k(k+2).

All three endpoint orders are impossible for M=7^D,D≥4: Lebesgue excludes k²+1; the exponent-three Nagell–Ljunggren theorem excludes k²+k+1 except k=18,M=7³ (already handled directly in Section 5); k(k+2) odd has two coprime factors greater than one. This concludes the proof. QED.

## 7. Exact Lean evidence and next frontier

[PrimarySeven113.lean](../sims/PrimarySeven113.lean), git blob 697959278ffce75ff006ef4ac93559db825c34fc, checked locally on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Fourteen printed declarations: eight axiom-free (three structural reductions, triangles4, endpoint4, cubicBalance, cubicTriangle, cubicBoundary) and six using only the ordinary foundational axioms propext, Quot.sound, Classical.choice as needed. The unbounded literal threshold, sound recursive origin cap, individual row implications, and antipodal-bin existence lemma are formal proofs; 4,074 small cubic occupancy profiles, 142 origin rows, 762 quartic near-half rows and the exact exceptional boundary comparison are kernel-reduced, no native_decide, external arithmetic oracle, or floating arithmetic. The general group argument, imported additive/Diophantine theorems, and inherited base theorems remain analytic, not end-to-end formalized.

This closes all 7-groups at author-proof level, independently of any upper exponent, and moves the primary frontier to primes 2,3,5 beyond the prime-square and other already covered exponents. The unrestricted original remains unsolved; there is no original-solution count increment. Independent review should concentrate on (i) unbounded interval lift in Section 2; (ii) Section 3's large-order scalar comparisons and nonfull-projection payment; (iii) hierarchical antipodal balance and the exact order-343 boundary, rather than retreading A4's unrelated Fourier census. Scoped external priority HOLD. The source arXiv text of the imported BGGH lemmas was checked, but page-image retrieval was unavailable.
