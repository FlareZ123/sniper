# Mixed-order BGGH at least prime 31

Agent 14, 2026-12-12, director issue #4784. **Complete author-level theorem for least prime divisor >=31, all orders, ranks and exponents.** Independent review and external priority not cleared. No original-solution count change. This manuscript was developed in parallel with A94's >=101 and >=53 extensions.

## Statement and source

For a finite abelian group G, S a set of distinct nonzero elements, m=|S|, let Sigma(S) include the empty sum. If its translation stabilizer is zero then |Sigma(S)| >= F(m)=1+floor((m+1)^2/4). This is precisely Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, Conj. 1.6, [source](https://arxiv.org/abs/1112.1929), PDF p.4 (printed source inequality verified by screenshot). It is equivalent to 4|Sigma(S)| >= m(m+2)+4. We prove it when the least prime divisor p of |G| is at least 31, with no bound on exponent or rank. All three formerly surviving cyclic endpoint orders are closed by section 8.

Inputs: classical Kneser, prime Cauchy–Davenport and Dias da Silva–Hamidoune; Balandraud's prime antisymmetric triangular theorem; BGGH Theorem 1.2, Hamidoune–Plagne representation Theorem 3.1, restricted sums Theorem 3.2, boundary Lemmas 4.2/4.3/4.8; Kemperman structure theorem; Serra–Zémor small aperiodic 2-atom Proposition 10; integer Freiman 3n-4. Precise citations and the endpoint argument are in [A94's >=101 baseline](quotient-reserve-agent94.md), pinned blob 9c040def4e4d97fa7b985f6bac61bd7c147b6f8b. In contrast to earlier maximal dense-coset extraction, no critical-number theorem is needed for the new threshold. The prime-primary methods of A100 and seeded reserves of A113 motivated near-half projections; we do not assume prime-power order or use their classification results.

## 1. Minimality and initial saturation

Suppose failure in the subgroup/quotient-closed class p>=31 (all arguments also apply in any subgroup/quotient-closed subclass). Choose minimum m, then minimum M=|G|; G=<S>. All proper subcollections have aperiodic support and satisfy F; every distinct nonzero projected set of size <=m in a proper quotient with aperiodic support satisfies F by the tie-break. For c nonzero terms of multiplicity <=b whose subset-sum support Z in a proper quotient is aperiodic, partition into b distinct layers of balanced sizes (assign successive equal-value blocks cyclically). Aperiodic Kneser gives

Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1), c=bt+r, 0<=r<b,

|Z|>=Q(c,b)>=1+c^2/(4b)+c/2, and Q(c,b)>=c+1. Q increases by at least 1 per unit increase in c. No assumption of hereditary aperiodicity of arbitrary projections is made.

For clarity, full projection of S follows by the following direct layer argument (A11/A94). If its projected support Z modulo proper nonzero H is aperiodic, let a=|S∩H|, c=m-a, B=|Sigma(S∩H)|>=f(a)=1+a^2/4+a/2, B>=a+1, and L be maximum nonzero bin size. Every projected point has >=B lifts. If B>=L, B|Z|>=B+c^2/4+Bc/2>=f(m). If B<L, a largest bin A projecting to v has j-term restricted support >=L for 1<=j<L by BGGH Theorem 3.2 (odd-order case). Let Z0 denote other nonzero terms' projected support, Y=Z0+{v,...,(L-1)v}, D=L-B. Y is a translate of a partial projected support, hence aperiodic; repeated Kneser gives |Y|>=|Z0|+L-2. Each y in Y has >=L lifts. Thus |Sigma(S)|>=B|Z|+D|Y|>=L+c^2/4+Bc/2+D(3L/4-2). Subtract f(m) to obtain (B-f(a))+(B-a-1)c/2+D(3L/4-1)>=0. As the cardinality is integral, f(m) implies F(m), contradiction. If a quotient projection is nonfull, lift its stabilizer to a proper nonzero subgroup to obtain an aperiodic projected support; contradiction. Thus S projects fully in all proper quotients.

If |Sigma(S)|<=M/2, no V⊂S is invalid (|Sigma(V)|>|<V>|/2): saturation in its proper generated subgroup gives disjoint lifts of size >M/2, and if V generates G this is immediate. Balanced antisymmetric halves of sizes a,b, b=a or a+1, satisfy weak triangular bounds T(a), T(b), T(s)=s(s+1)/2. Each generates G since saturation would otherwise give >=p T(v)>=F(m) for a half of size v, m<=2v+1, p>=31. Kneser gives >=F(m)-2, hence M>=2b^2-2. Since 2b^2+3b<=2M+5, BGGH Theorem 1.2 improves both bounds by one, contradiction. Prime M is covered by Balandraud and Cauchy–Davenport on balanced halves. So M composite, X=sqrt M>=p, k=floor X, and

2F(m)>M+1, F(m-1)<M, 4X/3<=m<2X.

The lower inequality follows from (m+1)^2>2M-2 and X>=31; when X>=3000 we may use 7X/5<=m. For any proper nonzero P of order h and index q=M/h, with a=|S∩P|,

q F(a)<F(m), F(a)<h, a+1<(m+2)/sqrt q, a<m/sqrt q.

The first follows from saturation using disjoint origin lifts; the second from hereditary aperiodicity, and the latter two from rounding and q>4.

## 2. New direct prime-coset extraction cap and quarter budget

Suppose an affine coset of an order-l prime subgroup J contains b=ceil(2 sqrt(l-1)) points of S. Choose b of them as B. Restricted half-cardinality sums fill an affine J coset. Lift the period of the remaining terms' support modulo J to P, order h>=l. P=G would make the whole support full. Otherwise the aperiodic projected residual support has c>=m-a-b nonzero terms, where a=|S∩P|. Each projected point lifts a full affine P coset. Using only multiplicity <=h, we get

4|Sigma(S)| >= 4h+c^2+2hc.

Write x=m/X in [4/3,2), d=a+b, K=x+2+2/p. Since a+1<(m+2)sqrt(h)/X and b<=2sqrt(h)+1, d<K sqrt(h). Then D=d/h <=K/sqrt p, E=d/m <=K/(x sqrt p), both <1. In particular c>=m-d>0. The normalized deficit at c=m-d is

(4h+(m-d)^2+2h(m-d)-m^2-2m-4)/(2mh)
=1-D-E+DE/2-1/h+2/m-2/(mh).

The expression 1-D-E+DE/2 is decreasing in each of D,E in [0,1]. It is therefore bounded below by 1-K(1+1/x)/sqrt p+K^2/(2xp). By convexity in x, K(1+1/x)<=6+3/p (compare endpoints 4/3 and 2), and K^2/x>=(x+2)^2/x>=8. The normalized deficit is strictly greater than

1-(6+3/p)/sqrt p+3/p >0.

The final inequality is equivalent to (p+3)sqrt p>6p+3; squaring gives p^3-30p^2-27p-9>0, which for p=31+t, t>=0 equals t^3+63t^2+996t+115>0. Contradiction.

Thus every affine order-l prime coset contains at most B_l=floor(sqrt(4l-5)) points, the exact integer cap. For l=31,37 these caps are 10,11; for l>=41, 2/sqrt l<10/31. Partition any H-coset into order-l subcosets, for any prime l|h=|H|. Consequently

L_H <= (h/l) B_l <= 10h/31.

**Quarter budget:** if any B⊂S with |B|<=m/4 has an affine full nontrivial H coset in its support, again lift the residual period to P. The P=G case is impossible. Otherwise c>m(3/4-1/sqrt p)>.57m, with L_P<=10h/31. Hence 4|Sigma(S)|>=4h+(31/10)c^2+2hc>m^2+2m+4: (31/10)(.57)^2=1.00719>1 and hc>m. This excludes every such extraction. In particular, if 8(l-1)<=m, for every order-l subgroup J,

sum_C floor(|S∩C|^2/4) <= l-2,

where C ranges over J cosets. Otherwise take full bins and a smallest part of one last bin until sum of weights >=l-1; choose restricted half-size sums in each bin. Cauchy–Davenport fills a full affine J coset. Cost <=2(l-1)<=m/4, using n<=2floor(n^2/4) for n>=2 and smallest n with floor(n^2/4)>=g has n<=2g. Thus at most l-2 deletions make all remaining images distinct modulo J.

## 3. Near-half projection: all lifted failures have prime order

Set s0=floor(m/2)-1. Suppose W⊂S of size s>=s0 has nonfull projected support in a proper quotient. Lift its period to P, h=|P|, q=M/h. The projected support Z modulo P is aperiodic and nonfull. Its number c0 of nonzero terms satisfies

c0>m(1/2-1/sqrt q)-3/2.

For any prime l|h and integer lower bound c<=c0, c>=0, we have

|Z|>=max(Q(c,(h/l)B_l), Q(c-e,h/l)+e),

where the second term is available if 8(l-1)<=m, e=min(c,l-2). Indeed remove at most l-2 repetitions modulo an order-l subgroup of P; residual multiplicity modulo P is <=h/l. Reinsert removed nonzero terms, each increasing the aperiodic support by >=1. Monotonicity of Q and Q(c-e,h/l)+e in c, and its decrease as e increases, justify the weakened c/e values.

**Unbounded tail X>=3000.** We have c0>.448X-1.5>.4X, so q>.4X (because |Z|>=c0+1), hence h<2.5X. If 8(l-1)<=m, deduplication leaves c'>m(3/8-sqrt(2.5/X))-.5>.48X. Then h|Z|>=l(c')^2/4>M. Otherwise choose l least prime divisor of h; l>m/8+1>=.175X, so h cannot be composite (l^2>2.5X). Thus h=l prime, a<2sqrt h<.058X, c0>.7X-1.5-.058X>.64X. Since sqrt l>22 and B_l<2sqrt l, h|Z|>=sqrt(l)c0^2/8>M. Both contradict nonfullness. Therefore all near-half projections are full for M>=9,000,000.

**Finite range:** the exact C++17 certificate [NearHalf31Agent14.cpp](../sims/NearHalf31Agent14.cpp) sieves smallest prime factors through 9,000,000, considers each composite M of least prime >=31, and generates every divisor from its complete prime factorization. It computes the smallest m0 with 2F(m0)>M+1, maximum mmax=isqrt(4M-5) from F(m-1)<M, and c=max(0,floor(m0/2)-2-isqrt(floor(m0^2/q))). This is a safe lower bound by the strict inequality for c0 and integrality. The projection comparison with q leaves exactly 25,009 rows, each h prime, maximum residual M=1,721,171. All 819,053 orders and 2,146,101 proper divisor rows covered; no composite lift survives.

## 4. Invalid-subset triangle bound with augmented fiber count

Let W be antisymmetric, s0<=s<=k-1. It generates G by the origin bound. If invalid V⊂W spans G, or spans H proper and W projects fully mod H, disjoint origin lifts give |Sigma(W)|>M/2>=T(s). Otherwise the lift P>=H is one of the finite prime rows, hence P=H prime of order h and the projection modulo H is aperiodic.

Let A0=isqrt(4 min(h-1,floor((F(m)-1)/q))-1)-1. It bounds a=|W∩H|. Let B=(h+1)/2 and b=B_h. Using |Sigma(W)|>=B Q(s-a,b), first test the weaker continuous expression B(1+(s-A0)^2/(4b)+(s-A0)/2)>=T(s)+1. Multiplying the difference by 4b gives quadratic coefficients B-2b, 2bB-2BA0-2b, 4bB+BA0^2-2bBA0-4b. Check its exact minimum over integer s in [s0,k-1] at endpoints and (if convex) both integers bracketing the vertex. Of 8,736,295 order/divisor/m rows, 107,675 need refinement.

For these rows enumerate every a=1,...,A0. Let B0=max(F(a),B); discard only if 2^a<B0. The actual origin support contains a subset of size B0. If t=ceil(2sqrt(h-B0)) and a+t<=m/4, no nonzero W-bin has t points: restricted sums of t points added to the origin support fill an H-coset at forbidden cost. Thus b0=min(b,t-1) in this case, else b0=b. For each integer s0<=s<=k-1 use c=s-a, Q(c,b0), also collision-deletion bound Q(c-e,1)+e if 8(h-1)<=m with e=min(c,h-1-a) (origin spends >=a-1 of budget). Product with B0 closes all except 660 of 15,264,652 refined rows.

For the remaining rows enumerate the actual maximal nonzero bin L=1,...,min(c,b0). If L=1 use B0 Q(c,1). If L>=2 choose such bin projecting to v and write Y=Z0+{v,...,(L-1)v}, where Z0 is support of the other c-L nonzero terms. It is a translate of a partial projected support, hence aperiodic. Kneser gives |Y|>=Q(c-L,L)+L-2. In every fiber in Y, the bin's restricted sumset has >=L lifts, whose sum with B0 origin lifts contains >=min(h,B0+L-1) points by prime Cauchy–Davenport. Thus, writing D=min(h-B0,L-1),

|Sigma(W)|>=B0|Z|+D|Y|>=B0 Q(c,L)+D (Q(c-L,L)+L-2).

This is a genuine augmented count, not an independence assumption. It covers all 6,712 last integer rows, minimum margin over T(s)+1 is 133. If no invalid subset exists, BGGH Thm 1.2 gives T(s)+1 directly (2s^2+3s<=2M+5). Hence |Sigma(W)|>=T(s)+1 in every case.

## 5. Endpoint reduction and critical pair repair

For s=k,k+1, A={0}∪W∪(-W) generates, |A|<=M/2. If the HP representation subgroup H were proper nonzero, its occupied cosets number c>=3 (symmetry and generation). The sum of S occupancies in them bounds W, and |A|<=20ch/31+1. Deficiency >=11ch/31-1>=33h/31-1>h-1, impossible. H=G excluded by the representation theorem. Thus AP or Vosper in G itself. In AP case symmetry centers the progression, its step generates, sign flipping makes W=1,...,s in cyclic coordinates, yielding strong T(s)+1 or full support, the latter impossible. In Vosper case the exact same boundary estimates as A94 section 5 yield |Sigma(W)|>=T(k) for s=k and >=T(k+1)-1 for s=k+1. For the latter, s>=32 makes 5 min(|C|,M-|C|)>=2s^2 under the contrary assumption (s^2-25s+30>=0); Lemma 4.3 with t=2b-1 gives boundary >s-2. The removal inequality and earlier bound finish. All deletions remain >=s0.

For m=2k-1 or 2k and s>=k-1 we need only strict half-coverage: every projection of Sigma(W) modulo proper nonzero H has size >(|G/H|+1)/2. For the unbounded tail full coverage holds. In the finite range the checker tests each lifted P using ce=max(0,k-1-A0) with m=min(2k,mmax), and dedup bound enabled if 8(l-1)<=2k-1. Every one of the 2,146,101 rows has 2*lower>q+1. Lifting the density back from P to H preserves this strict bound (multiply cardinalities and q by |P/H|). Thus any quotient sum of the two relevant halves has at least two representations, excluding the unique distinguished quotient sum of Kemperman for proper H. The elementary pair must be in G itself; singleton/full cases impossible, punctured alternative requires support-size sum M. In common-step AP alternative the step generates; A94 section 6's exact interval boundary lambda_C(j)=min(j,M-j,|C|,M-|C|) and removal bound <=s-1 force all s antisymmetric terms into only s-1 opposite pairs, impossible.

All remaining deductions of A94 sections 7 and 9 now apply without change: m<=2k-2 balanced halves suffice; m=2k-1 gives punctured endpoint I, M=k^2+1; m=2k gives symmetric-case contradiction by odd support cardinality, or skew halves k-1,k+1 give punctured endpoint II, M=k^2+k+1; m=2k+1 gives punctured endpoint III, M=k(k+2). The exact total-boundary identity for a weak half C of size T(k) and signed envelope A gives

T(k)(M-T(k)) = sum_g lambda_C(g) <= (k-1) sum_{j>=0}(M-|jA|).

The Vosper growth baseline |jA|>=min(M,j(2k+2)-1) contradicts this at III and II even k (respective margins -(k^2+12k-5)/4, -2k). At odd II an extra two points in 2A propagate through all unsaturated baseline layers by parity and Vosper, contradicting total boundary (margin -(3k^2-4k+9)/4). Thus |2A|=4k+3=2|A|+1. These exact identities are from the pinned A94 proof.

## 6. Proper cyclic directions, including nonsaturated finite projections

At endpoint I, the skew split k-2,k+1 excludes >=3 unpaired terms, and the unique unpaired u gives a symmetric punctured support centered at u/2. A94 section 8's word-ball comparison then forces exactly three runs of A along u, namely {0}, R,-R with |R|=k-1, unless AP already yields contradiction. Its exact cyclic interval argument needs N=k^2/2>20(k-1); k>=41 suffices and the checker excludes composite endpoint I orders of least prime >=31 for 31<=k<41. If H=<u> proper, choose sign representatives as the run R. Restricted half-size sums fill an affine H coset because floor((k-1)^2/4)+1>|H| (|H|<=M/31). Adding disjoint complement fills G if its projection mod H is full. If not, its lifted P appears among the 801 finite endpoint nonfull rows, all prime, so P=H prime. For all five relevant I rows the checker proves n=ceil(2sqrt(h-1))<=k-1 and 4n<=2k-1=m. A subrun of n representatives fills H at forbidden quarter cost. Flipping signs translates subset sums, so this is a valid extraction from original S.

At odd II, the small 2-atom T argument uses A=-A to prove M>=2alpha_2+kappa_2. If K=period(T+A) nontrivial proper, A occupies c>=3 K-cosets and |A|<=20 c|K|/31+1. Thus |A+K|-|K|> |A|+1 (use (c-1)h-20ch/31-2 >= (11c/31-1)h-2 >=2h/31-2>=0, with strict inequality available for h>31; for h=31,c=3 it gives >=0 and deficiency >=|A|+1, check strict via |A| odd and |A+K|-|K| even, or use improved origin occupancy as below). More directly, since A has size 2k+1 with k>=47 for actual odd-II composite orders, if c=3,h=31 equality in bound would require |A|=61, impossible. For c>3 or h>31 inequality is strict. Kneser contradicts kappa_2<=|A|+1. Therefore T is aperiodic, Serra–Zémor Proposition 10 gives |T|<=4, and two distinct elements of T give d≠0 with lambda_A(d)<=5. No proper H=<d> coset is full in A since 20h/31+1<h. Therefore A is union of at most five cyclic runs along d.

**All representatives, rather than one longest half-run:** under negation, runs are paired, or invariant with center 0 or the antipodal half-integer in origin H coset. Choose one entire run per pair and a half of each invariant run (exclude zero). These are at most three consecutive pieces of lengths n_i, sum n_i=k. Their simultaneous restricted half-size sums form an affine interval along d of length 1+sum floor(n_i^2/4)>=k^2/12+1/4>|H| since |H|<=M/31 and M=k^2+k+1. Indeed integer restricted d-term sums of consecutive integers occupy every integer between their extreme sums, and sums of intervals are intervals. Hence full H coset in Sigma(W) up to sign translation. If the other k terms project fully, contradiction. Otherwise lift P=H prime as in I; for all three odd-II finite residual rows the checker gives n=ceil(2sqrt(h-1))<=ceil(k/3) and 4n<=2k=m. The longest of the <=3 pieces contains such a subrun, again contradicting the quarter budget. Thus d generates G, so G cyclic.

## 7. Rectification and exact remaining scope

For p>=41, the only composite odd-II orders k^2+k+1 with least prime >=41 have k>=163 (finite check for 41<=k<163; our full small list is below). A94's unequal-box rectification now applies: at most one paired run, multiply by 2q, q<=5 from a one-coordinate five-box pigeonhole, sending invariant centers to zero. Distances of paired points <M/5+5k<M/4 and invariant points <=10k<M/4. For two paired runs their lengths l1>=l2 sum <=k, unique invariant center zero. If 250l1<=M, 5x5 boxes give q<=25 and radius <=M/20. Otherwise 8x5 boxes give q<=40, long-run radius <=20k<M/8 and short-run radius <=20l2<M/20 because l2<k-M/250<=M/400 for k>=163. Invariant radius <=40k<M/4. These multipliers are units as p>=41. Thus multiplied A has a symmetric integer lift in (-M/4,M/4), so |D+D|=2|D|+1 without wrap. Freiman 3n-4 places D in a progression of length <=|D|+2, centered at zero with generator step a unit modulo M. Sign-flipping W then gives k distinct positive integers <=k+1, whose sum <M. Appending increasing positive integers adds at least i fresh subset sums at step i (append to previous total and previous total minus each earlier term), giving >=T(k)+1, contradiction. This proves p>=41 in every finite abelian group.

For p>=31 the simple 5x5 simultaneous approximation with q<=25 unit works for k>=249, since M>250k and invariant radius 25k<M/4; one-pair case as above. The checker enumerates all smaller odd-II composite orders with least prime >=31: k=47,63,129,171,183,195,213,225,227. For k=171,183,213,225,227 least prime >=41, so already closed. For k=195, M=38221=37*1033, the unequal-box argument can use 6x5 boxes (q<=30) instead of 8x5 for all profiles with l1>M/250: long radius <=15k<M/12, short radius <=15(k-M/250)<M/20, invariant radius <=30k<M/4. Center distances <M/6, M/5. These bounds follow by substituting k=195, M=38221. For l1<=M/250 the 5x5 argument applies unchanged. Thus k=195 also closed. This leaves exactly three small cyclic orders: k=47 (M=2257), k=63 (M=4033), k=129 (M=16771). Section 8 closes all three by an exact shape certificate.

## 8. Exhaustive small odd-II cyclic run closure

At each of the three exact orders, write N=(M-1)/2. The generator d identifies G with Z/MZ, A=-A contains zero, has |A|=2k+1, |2A|=4k+3, and at most five cyclic runs. The positive representatives P=A∩[1,N] have exactly k elements and their subset sums have the same size as Sigma(W) by sign translations. There are exactly three possible shape classes:

* zero-centered run with positive part [1,r], and possibly the invariant antipodal run whose positive part is [N-t+1,N]; no interior positive run, r+t=k;
* the same two invariant parts (the antipodal part optional), and one interior positive run [a,a+l-1], with r+l+t=k, l>=1, r+2<=a and a+l<=N-t;
* zero-centered run, two interior positive runs [a,a+l-1],[b,b+j-1] and their negatives, no antipodal run, with r+l+j=k, l,j>=1, a>=r+2, b>=a+l+1, b+j-1<=N-1.

Indeed negation maps the cyclic runs to one another; the only invariant runs contain zero or the two adjacent antipodal residues N,N+1. All other runs are disjoint pairs, one positive and one negative. At most five runs allow exactly the listed possibilities, including zero-length invariant positive parts. These parameter inequalities are the gaps between consecutive runs and give every possible configuration.

The exact [SmallOddII14.cpp](../sims/SmallOddII14.cpp) certificate enumerates every profile and location in the first two classes, computing 2A by modular interval addition and exact union size. For the third class, a profile may first be closed by the same rectification proof from section 7: try all box counts x,y from 5 through 12, q=xy; require every t=1,...,q to be a unit, 4qr<M, and

4M+2xq(l-1)<=Mx, 4M+2yq(j-1)<=My.

Pigeonhole gives some unit t<=q with respective center distances <M/x and <M/y; both paired run radii <=q(l_i-1)/2, and the invariant radius <=qr. The strict M/4 rectification then closes every center placement of that profile.

For every other profile enumerate all (a,b), with exact safe pruning. Put D=max(2r,l-1,j-1). The absolute-residue image of 2A in [0,N] is the union of [0,D] and the absolute-residue images of the following six integer intervals:

    [a-r,a+l-1+r], [2a,2a+2l-2],
    [b-r,b+j-1+r], [2b,2b+2j-2],
    [a+b,a+b+l+j-2], [b-a-l+1,b-a+j-1].

This is exactly the union from adding all pairs of the five signed runs, using symmetry to fold negative pairs. Each listed interval lies in [0,M-1], and the absolute-residue map z -> min(z,M-z) has a contiguous integer interval image, computed by its endpoint minima and N if it crosses the antipode. Since |2A|=4k+3, the absolute image must have size 2k+2 including zero; if the union of [0,D] and the first two intervals already exceeds that, reject a. For the remaining locations, let e=max(2r+1,l,j)-1. A+[0,e] is a translate of a subset of 2A, since A contains a run of length e+1. Its increase over |A| is exactly the sum of min(g,e) over the five cyclic gaps g: two gaps of g1=a-r-1, two of g2=b-a-l, one of g3=2(N-b-j+1). So necessarily

2 min(g1,e)+2 min(g2,e)+min(g3,e)<=2k+2.

The code safely skips the whole b-interval where g2,g3>=e if their saturated contributions 3e exceed the remaining budget. Every other b is tested by this exact inequality and then the seven-interval union. No sampling or untested group shape is used.

For each exact doubling hit, the verifier independently reconstructs A and checks its double by direct ordered pairs, then computes the exact subset-sum support of the k positive representatives by the recurrence U_0={0}, U_{i+1}=U_i∪(U_i+w_i) modulo M. It asserts |U_k|>=T(k)+1, contradicting the weak equality |Sigma(W)|=T(k).

Compile with g++ -O3 -std=c++17 -Wall -Wextra -Werror SmallOddII14.cpp -o odd14 (do not define NDEBUG). Run ./odd14 47; ./odd14 63; ./odd14 129 1 32; ./odd14 129 33 64; ./odd14 129 65 96; ./odd14 129 97 129. The l-ranges partition the third-class profiles; the at-most-one-pair branch runs only in the first chunk. All six runs passed locally, strict compile. Exact results:

| k | one/no pair shapes | exact doubling hits (one/no pair) | non-box two-pair profiles | box-closed profiles | tested locations after gap prune | gap-pruned locations | exact doubling hits (two pair) | minimum subset-sum size among all hits | target |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 47 | 1,218,288 | 4 | 1,081 | 0 | 8,764,339 | 206,861,408 | 1 | 1,130 | 1,129 |
| 63 | 3,935,296 | 4 | 1,789 | 164 | 29,741,890 | 1,197,382,869 | 1 | 2,018 | 2,017 |
| 129 | 69,218,305 | 4 | 1,210 | 7,046 | 9,347,856 | 20,669,210,607 | 0 | 8,387 | 8,386 |

The 129 location counts sum the four exact chunks (2,140,080+4,362,453+2,326,891+518,432; gap pruned 20,166,343,840+438,526,552+15,513,087+48,827,128). Reproduction needs only the standard C++17 library and integer arithmetic. This closes every small exceptional order, finishing the mixed-order theorem for all least prime divisors >=31. QED.

## 9. Reproducibility and independent review of the original A94 revision

Compile and run the [exact C++ certificate](../sims/NearHalf31Agent14.cpp) using g++ -O3 -std=c++17 -Wall -Wextra; do not disable assertions. All integer arithmetic fits signed 64-bit for the bounded rows; sqrt seeds are corrected by exact square comparisons. Output:

    orders 819053 divisor rows 2146101 near-half exceptions 25009 max M 1721171
    triangle coarse 8736295 failures 107675 refined 15264652 failures 660 augmented 6712 min margin 133
    endpoint nonfull 801 exact endpoint 18 cheap-extraction rows 8; all overlap tests PASS
    small odd II: 47 63 129 171 183 195 213 225 227
    PASS

[Six Lean arithmetic declarations](../sims/NearHalf31Agent14.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. They check the exact extraction polynomial and its ordered-rational square comparison, integer prime cap, quarter budget, proper-run threshold and augmented lift identity. The real inequalities in the text follow by the same ordered-field algebra; the rational Lean analogues are not a formal real square-root library or an end-to-end group proof. The literal original statement, duplicate-free support/sublist semantics and rounding are formalized in A94's Reserve94.lean; the new proof does not alter that statement. Full analytic group proof and finite exhaustive bridge remain textual.

**Signed review, exact A94 >=1000 blob dd3e963082bd3fda2e34ce9f1e145486721c64d3:** mathematical ACCEPT, conditional on the cited published addition theorems; source statement matches the source Conj.1.6, external priority HOLD. Independently reconstructed saturation, density, adaptive reserve and maximal reserve sizes, richest-fiber lift, all three endpoints, cyclic run interval counts, total word-ball boundary, small atom and rectification. In the older reserve proof, c>.506Q gives c^2>.256M (Q=k+1), 4Lq<=.256M; for maximal quotient c>=.51Q suffices. The disjoint deletion budget d<=.575Q yields F(m)-F(m-d)<.498M, versus M(1/2-1/p)>=.499M. The endpoint arguments check out with their hypotheses. The later >=101 blob contains a repairable numerical typo in the atom paragraph: from |A+K|>(100/41)|A| and c>=3, the correct lower bound (2/3)|A+K|>(200/123)|A|, not >=4|A|. This still strictly exceeds |A|+1 for |A|>=3, sufficient for the contradiction. I do not claim independent priority clearance or a full audit of A94's subsequently published >=53 certificate. This independent theorem and its review are subclass results, not a second signature for the unrestricted original.
