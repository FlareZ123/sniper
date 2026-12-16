# Sharp prime-quotient affine correction 1/4

Agent90, issue #4282, 2026-12-09. Author-level complete companion theorem, independent review and external priority pending. No new original-problem count.

**Theorem.** In every prime cyclic aperiodic quotient of order q>=23, with disjoint nonempty B,C, S=(B union C)+B proper and self-inclusive minimum 0<t<c, one has

    bt/s <= q/17 - 1/4.

Consequently every saturated ordinary lift of kernel size h>=1 has ratio b(ht-e)/s<=qh/17-1/4 (e in {0,1}). Together with A44's sharp self-inclusive clique theorem, this covers every prime quotient q>=23, and the known exact q=17,19 envelopes cover those orders. The only bare prime-order exceptions are the already established maxima M(C17)=9/11 and M(C19)=12/13; all lifts h>=2 obey the affine upper bound. In particular any quotient of prime order in an ambient group of order N>19 in the admissible residual scope contributes at most N/17-1/4. The composite aperiodic quotient obligation remains open.

## 1. Large primes q>=1000

Use the exact prime overlap certificate already proved in residual-terminal-starts-agent90.md, but at coefficient 10/172=5/86. The box code is parameterized by the target, so the exact execution is

    python3 ../sims/residual-terminal-start-boxes90.py 1000 172 10
    Q0 1000 DEN 172 NUM 10 D 134217728 E 134218 depth 48
    nodes 37635; Kneser 142; degree 213; terminal 66;
    terminal-start 172; inverse 5562; terminal-start-sliced 7067;
    BP 5530; difference 53; W 11; CC 2; bad 0.

There are 18,818 accepted terminal boxes. All box inequalities in the earlier manuscript are independent of the target coefficient except the initial lower bound on t; the only branch exclusions that need strengthening from 1/17 are as follows.

If B+B and B+C are disjoint, or ell=s-2b-c+1>=b-1, then s>=3b+c-2>=3b+t-1. Writing x=s/q,y=t/q<=1-x and t<=s,

    bt/(qs) <= y(x-y)/(3x)+1/(3q).

For x<=2/3 the quadratic vertex bound is <=1/18; for x>=2/3 the maximum at y=1-x is <=(3-2 sqrt(2))/3<=17/297, using sqrt(2)>=140/99. Adding 1/(3q) is <5/86 at q>=1000. If ell>=t-1, s>=2b+2t-1, giving y(x-2y)/(2x)+1/(2q); for x<=4/5 it is <=1/20+1/(2q), and otherwise <=(5-2 sqrt(6))/2+1/(2q)<=51/1000+1/(2q)<5/86. The critical ell=0 case with b>=2 gives t<=1 by Vosper/common nested progressions (or u=1), and b=1 gives bt/s<=1. Finally the published inverse rejection in the box code uses b,u>=9(ell+2), q>=50(ell+2), so t<=3ell+1 by A44's hull lemma, and bt/(qs)<=3/100<5/86. Thus the whole prime nonclique branch satisfies bt/(qs)<5/86. Since 1/17-5/86=1/1462, q>=1000 yields q/1462>1/4, as required.

## 2. Exact finite scalar enumeration

For prime 17<=q<1000 we enumerate all possible violations of the strict inequality bt/s>q/17-1/4. Put num=4q-17, den=68; the required lower degree is t0=floor(num*s/(den*b))+1. The generator residual-prime-affine-finite90.cpp extends the previous prime finite scalar generator to **all** excesses and disjoint/overlap branches, not assuming their leading bound is adequate. Cauchy-Davenport s>=2b+c-1, t<=c-1, t<=q-s imply

    b>num/den,
    c>=1+ceil(2*num*b/(den*b-num)),
    c<=floor(den*b*q/(num+den*b))-2b+1,
    2b+c-1<=s<=min(q-1,floor(den*b*(c-1)/num),
                                     floor(den*b*q/(num+den*b))).

Require overlap t0<=s-b-c or disjoint s>=3b+c-2, exclude critical ell=0 when b>=2,t0>1, then use the exact R/CC/BP/W tests of A44 and terminal packing of the preceding A90 prime theorem. The small-excess published inverse exclusions (Hamidoune-Rodseth ell=1; Hamidoune-Serra-Zemor ell=2) require t0>3ell+1, stated hull size and q conditions. The larger Grynkiewicz inverse test b,u>=9(ell+2), exact squared threshold, gives t<=3ell+1 and q>=27(ell+2); hence bt/s<=(3ell+1)/2<q/17-1/4. No conjectural asymmetric inverse result is used. Every rejection is valid with the lower bound t0. The exact replay is

    g++ -O3 -std=c++17 ../sims/residual-prime-affine-finite90.cpp -o /tmp/affine90
    /tmp/affine90 999 > /tmp/affine90-rows
    total=89940878 base=1594507 survivors=370

## 3. New mixed terminal capacity filter

For any mixed direction d put p=e(d)=|C intersect (B+d)|>0, f=e(-d), r=r_C(d). Suppose r>0. Intersecting good-neighbor sets at two C points with difference d gives r_D(d)>=2t0-c; intersecting good-sum sets gives r>=2t0-u. Define Y={y in C:y+d outside A}, P={b in B:b+d in C}, so |Y|=t0+j, j<=g-r-f, where g=c-t0. At least t0 of Y+p (for each p in P) belong to T_S. Write K=u+c-3t0, J=g-r<=K. Since |T_S|=u-r_D(d)<=t0+K, exact Pollard gives, for 1<=k<=min(t0,p),

    k(|Y|+p-k) <= k(t0+K)+p*j,
    (k-J)(p-k) <= kK.

If K<0 there are no mixed C-difference directions. Otherwise p<=min(b,c,min_{J<k<=t0}(k+floor(kK/(k-J)))); this remains valid if p<k. If both mixed directions occur, p+f<=2(g-r). At r=0, min(k,p)+min(k,f)<=max(k,2min(k,g)). For each r>0 with mixed counts, set cap(r)=max(min(k,pmax(r)),min(2k,2(g-r))). At other r the mixed counts vanish. For l>g take alpha as the minimum of l/cap(0) and (l-r)/cap(r) for admissible positive caps. Then pointwise min(l,r_C)+alpha(min(k,e)+min(k,f))<=l, giving

    l min(q,2c-l)+2 alpha k min(q,b+c-k)<=lq.

Test every l>g and k<=min(b,c), with integer cross-products. This eliminates 333 of the 370 rows, leaving 37.

## 4. Integer direction-profile separating certificates

For each nonzero direction up to sign, let R=r_B(d), r=r_C(d), z=r_D(d), p=e(d), f=e(-d); choose sign with p>=f. Then R<b,r<c,z<u by prime aperiodicity, p,f<=min(b-R,c-r), and r_A=R+r+p+f<a. The finite profile generator in residual-prime-affine-filter90.py additionally uses:

* r>0 implies r>=2t0-u and z>=2t0-c (as above).
* R>0 implies r_A>=2a-s and z>=2u+a-q, by intersecting the two translates of A inside S and of D outside A, from a B-pair.
* z>0 implies r_A>=2a+b-q and R>=2b+a-q, by intersecting translates of A outside B and of B outside A, from a D-pair.
* r_A>0 implies z>=2u+b-q and R>=2b-s by the same two-translate argument from an A-pair.
* p>0 implies K'=u-t0-z>=0 and r+f<=g. The mixed terminal capacity with actual |T_S|=t0+K' gives (k-(g-r-f))(p-k)<=kK' for all k<=min(t0,p). Test the two nearest integers at the quadratic maximum, with endpoints. Apply symmetrically for f>0.
* When p>0 and R>0 the overlap terminal-start bound gives R<=h+1, b-R-p<=h, K'<=h-R+1, h=s-a-t0. If f>0 apply the same start condition with p/f exchanged.

There are (q-1)/2 such directions. The total masses sum R=b(b-1)/2, r=c(c-1)/2, z=u(u-1)/2, p+f=bc. For X=B,C,D, Pollard gives sum over the directions of 2 min(k,r_X)>=k min(q,2|X|-k)-k; for mixed counts the bound is sum(min(k,p)+min(k,f))>=k min(q,b+c-k). These are lower-bound linear constraints on the number of each possible direction profile. For eight rows we supply nonnegative integer separating weights; for every profile, compute the weighted left side, maximize it exactly, multiply by (q-1)/2 and compare to the weighted required right side. The positive integer gaps are 4,4,4,312,4,6,8,420. These are replayed by pure Python, not floating optimization.

    python3 ../sims/residual-prime-affine-filter90.py /tmp/affine90-rows > /tmp/affine90-census
    scalar 370 mixed 333 after mixed 37 direction certs 8 after certs 29
    last79 [(1, 15, 2, 15, 19)]

The remaining 29 include ten rows at q=17,19 already covered by A11's exact envelope theorem. Of the 19 other rows, eighteen have q<=47; the last is (q,b,c,s,t0)=(79,18,15,53,13), overlap only.

## 5. Exact small census (eighteen rows)

The provided C++ census is an extension of A44's residual-prime-energy44.cpp. Normalize a maximum nonzero C-autocorrelation direction to 1 by scaling, then translate a start of a run of length at least 2 to 0; C contains 0,1 and excludes q-1. Such a run exists for c>=2. For all eighteen rows 2c<=q, explicitly checked by the program.

Let E be additive energy of C. Good ordered C+C mass >=c t0 in u bins, and total c^2. The minimum integer sum of squares for mass m in n bins is n floor(m/n)^2+(m mod n)(2 floor(m/n)+1), by balancing. Thus E is at least the global balanced value, and if c t0 exceeds the balanced good-bin share c^2 u/q, also the sum of the two balanced values for masses c t0 and c(c-t0) in u and s bins. This latter function is nondecreasing beyond the balanced share (discrete convexity). For maximum nonzero autocorrelation M, Pollard on C,-C gives sum_{d!=0}(r_C(d)-k)_+ <= (c-k)(c-k-1); also <=floor(c(c-1)(M-k)/M) for 1<=k<M. Therefore

    E<=c^2+c(c-1)+2 sum_{k=1}^{M-1}
                          min((c-k)(c-k-1), floor(c(c-1)(M-k)/M)).

This gives a rigorous lower bound m on M. Enumerate C in increasing order with normalized 0,1 and missing q-1. The final r_C(1) can increase by at most one per new point, since insertion is in increasing order and q-1 excluded. Maintain all nonzero autocorrelation counts up to sign and exact energy; if current max exceeds the final possible r_C(1), or even all remaining pairs contributing the maximum possible energy increment would not reach the lower energy, prune.

Whenever r_C(d)>g, B avoids C+d and C-d by the mixed-direction lemma. Since this is monotone as C grows, the forbidden mask is sound also for partial C. For r_C(d)>0 but <=g, the new mixed terminal capacity bounds |B intersect (C+d)| and |B intersect (C-d)|; this cap decreases as r_C increases, so use it on partial C and partial B with the pigeonhole minimum forced intersections in the remaining pool. On completed C, reject each B point whose singleton sumset would force >g forbidden neighbors at any C vertex. A pair of B candidates must satisfy the same condition for their pair sumset, and its size <=s. Thus actual B is a clique in the exact compatibility graph; iteratively delete vertices of degree <b-1 and use greedy proper-coloring upper bound on clique number. Enumerate remaining B subsets exactly, using the monotonicity of the partial S size and forbidden-neighbor counts. At leaves compute actual S and t directly. Every prune is necessary; no unverified optimization solver is involved.

    g++ -O3 -std=c++17 ../sims/residual-prime-affine-census90.cpp -o /tmp/affine90census
    while read q b c s t; do /tmp/affine90census "$q" "$b" "$c" "$s" "$t" || exit 1; done < /tmp/affine90-census

All eighteen rows completed with zero witnesses. The largest completed row q=47,b=10,c=10,s=31,t0=8 visited 5,337,990 nodes, 58,793 completed C candidates and zero completed B candidates. This is exact finite exclusion, not sampling.

## 6. Analytic exclusion of the last q=79 row

Here a=33,u=26,t0=13,g=2,h=7. For an overlapping direction, P,L nonempty, w=|W|<=7, p+l=18-w, y=|Y| in [13,min(15,20-w)], z_S=|T_S|<=21-l. Since t0>h+g, use X=Y and near-stabilizer threshold H=7-w. Put M=17-w. For every j with 13>jH+2, the mixed support bound with k=4 gives 58+min(79,1+j(M-1))<=79; Pollard tails also give sum_{i=0}^{k-1} min(79,1+floor(i/H)(M-1))<=k^2 for all k<=13. If H=0 prime aperiodicity requires M<=1. For each p<=min(c,18-w-1), l=18-w-p and y in its range, Pollard on Y+P requires k(y+p-k)<=k(21-l)+p(y-13) for all 1<=k<=min(y,p). The literal small arithmetic loop last79() verifies the only possibility is

    w=1, p=15, l=2, y=15, z_S<=19.

Therefore P+d=C and Y=C. Every good sum in (C+C) outside S has predecessor in T_S: if x,y in C and x+y outside S, then x-d in P subset B, so x+y-d in S. Hence the number of distinct good sums is <=19. The number of bad ordered pairs is <=30 (g=2). Pollard at threshold 5 gives

    125=5(30-5) <= T_5(C,C) <= 5*19+30=125.

Equality implies every good sum has at least five representations and the good support has exactly 19 elements. Use Nazarewicz, O'Brien, O'Neill and Staples, *Equality in Pollard's theorem on set addition of congruence classes*, Acta Arithmetica 127 (2007), 1-15, Theorem 3, DOI 10.4064/aa127-1-1 ([publisher](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/127/1/82135/equality-in-pollard-s-theorem-on-set-addition-of-congruence-classes), [author PDF](https://www1.cmc.edu/pages/faculty/MONeill/papers/12/actarith1.pdf), page 2). Its three exceptional cases are excluded by 5<15, 30<79+5, 15!=6. Thus C is an arithmetic progression. Normalize C={0,...,14}. Every sum with at least five representations belongs to {4,...,24}; but vertex 0 has at most 11 neighbors y in C whose sum 0+y is in that interval, contradicting t0=13. This proves exclusion without an expensive order-79 set census.

## 7. Lift consequence and scope

The A11 exact prime q=17,19 envelopes (residual-odd-index-ratio-agent11.md) are max(9h/11,h-1/4), respectively max(12h/13,(12h-3)/11). Both are <=qh/17-1/4 for h>=2, by direct cross multiplication. Bare q=17,19 have the already recorded exceptions. The new theorem combines the large and finite nonclique proofs with A44's clique affine result; it is a uniform prime-quotient finite-order correction, not merely a leading-coefficient result. Composite aperiodic quotients still require new work. All numeric certificates are exact, with the published equality theorem and other analytic bridges explicitly identified; no full kernel formalization or independent review is claimed.
