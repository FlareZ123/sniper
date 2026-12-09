# Exact single-long-agent covering criterion with arbitrary equal short team

Agent14, 4 December 2026. **Author-level analytic companion**, not an additional Jalan original count. For n>=2, choose integers 1<=s<n and 1<=a<n. There are s short labels of period a, n-s-1 medium labels of period n, and one exceptional label B of period P>=n. Set t=n-a.

## 1. Complete theorem

If n<=(s+1)t, the instance is coverable for every P, even by ignoring B. Otherwise define

    E=n-(s+1)t>0,
    K=ceil(E/t)=ceil(n/t)-s-1,
    R=floor(s/K).

**Theorem.** In the latter regime, the instance is coverable if and only if

    P <= n+R t.                                      (1)

This is exact for all integer parameters, with no bound on P. For s=1 it agrees with the single-short theorem restricted to one long label. For t=1 it agrees with the one-hole theorem. For s=2 it gives the explicit four regimes: unbounded for n<=3t; maximum n+2t for 3t<n<=4t; maximum n+t for 4t<n<=5t; maximum n for n>5t.

## 2. A special-slot reformulation

Let S denote any of the s short labels, and call an S slot or a B slot special. A necessary and sufficient condition on a binary sequence of special labels S,B and their strictly increasing integer times is:

* Every n-window contains at least s+1 special slots. Equivalently, the distance between any two special occurrences separated by s+1 consecutive special gaps is <=n.
* The distance between S occurrences separated by s consecutive S gaps is >=a.
* Successive B occurrences are separated by at least P.

Necessity of the first follows because each of the n-s-1 medium labels occurs at most once in an n-window. The second follows by pigeonhole among s+1 short occurrences; the third is the period constraint. For sufficiency, assign the S slots in cyclic order among the s short labels. Their consecutive labeled gaps are precisely distances between S occurrences separated by s S gaps. Assign all nonspecial slots round-robin among the medium labels: the first condition guarantees at most n-s-1 such slots in any n-window. If no medium label exists, the condition forces every slot special. All label constraints follow. The reformulation holds with the natural interpretation for a sequence without B when B is ignored.

If P=n, simple rotation is valid. If E<=0, then n s>=a(s+1), equivalently s/a+(n-s-1)/n>=1. When s>=a use only short rotation. When s<a, choose short slots by the balanced binary pattern floor((j+1)s/a)-floor(js/a), which has exactly s per a-window and at least floor(ns/a)>=s+1 per n-window. Round-robin both teams gives a cover ignoring B. This proves the unbounded branch.

Henceforth assume E>0 and P>n.

## 3. Necessary local constraints

The density of all labels except B is strictly less than one (since n>(s+1)t), so B must occur infinitely often in any one-sided infinite cover. Indeed any B-free interval of length H permits at most H times that density plus a constant depending on n assignments. The bound follows from each label's consecutive-use separation. Similarly S occurrences are infinite because every n-window includes at least s of them (only n-s nonshort labels). We ignore a finite initial prefix.

Between consecutive B uses at times B_j,B_(j+1), the gap G_j is at least P>=n+1; the open interval contains an n-window and hence at least s+1 S occurrences. Let m_j count these S occurrences.

Claim: m_j<=2s. If m_j>=2s+1, take 2s consecutive internal special gaps d_1,...,d_(2s), all between S occurrences. Every s+1 consecutive d's sum to <=n, while every s consecutive d's sum to >=a. For each of the s possible s+1-blocks, subtract its trailing s-block to get first gap <=t, or subtract its leading s-block to get last gap <=t. Thus the first s gaps are all <=t (and so are the last s). Their sum <=s t<a, contradiction.

Write m_j=s+r_j, 1<=r_j<=s. Let

    e_(j,0),...,e_(j,s+r_j)

be the positive special gaps from B_j through the m_j S occurrences to B_(j+1). The first and last are boundary gaps; the rest are internal S-to-S. Put z_(j,i)=e_(j,i)-t, prefix sums F_j(k)=sum_{0<=i<k} z_(j,i), and total Z_j=F_j(s+r_j+1). Recall n=(s+1)t+E, a=s t+E. The constraints inside this block are

    sum_{i=h}^{h+s} z_(j,i) <= E   (0<=h<=r_j),
    sum_{i=h}^{h+s-1} z_(j,i) >= E (1<=h<=r_j).       (2)

Subtracting the second from the first with the appropriate offset shows the first r_j and last r_j entries of z are all <=0. In particular F_j(k)<=0 for 0<=k<=r_j. Using the first inequality at h=0, plus trailing nonpositive entries, gives Z_j<=E. Using h=1 gives Z_j<=E+F_j(1) because the complementary entries consist of the first entry and r_j-1 trailing nonpositive entries. The internal lower bound at h=1 gives F_j(s+1)>=E+F_j(1). Consequently

    G_j=(s+r_j+1)t+Z_j <= n+r_j t.                   (3)

If P>n, set r=ceil((P-n)/t)>=1. Equation (3) forces r_j>=r for every block (and r<=s).

## 4. Prefix descent across B: global obstruction

Choose any k=1,...,s. Consider s consecutive S gaps crossing B_(j+1), with s-k internal gaps before B, one S-to-S gap containing B, and k-1 internal gaps after B. In special-gap notation this consists of s-k+1 trailing e's in block j and k leading e's in block j+1, a total of s+1 e's. (Both blocks contain >=s+1 S, so all these occurrences exist.) Its sum must be at least a=s t+E, hence the corresponding sum of z's is at least E-t. The trailing portion is Z_j-F_j(k+r_j). We obtain

    F_(j+1)(k) >= F_j(k+r_j) - t + (E-Z_j)
               >= F_j(k+r_j)-t.                    (4)

Start at index s+1 in any block j and choose k=s+1-r_j, which is between 1 and s. The sharper first inequality in (4), together with F_j(s+1)>=E+F_j(1) and Z_j<=E+F_j(1), gives

    F_(j+1)(s+1-r_j) >= E-t.                         (5)

Continue at the resulting positive index k in block j+1. If k<=r_(j+1), its prefix sum is <=0. Otherwise apply (4) at k-r_(j+1) and move to the next block, losing at most t from the lower bound. Stop as soon as the index is <= the current r_j. Every step decreases the index by at least r; it remains positive, and after at most floor(s/r) steps it is <=r. (Indeed s+1-r floor(s/r) is between 1 and r.) The ending prefix is nonpositive but at least E-floor(s/r)t. Thus

    E <= floor(s/r)t.                               (6)

Equivalently K=ceil(E/t)<=floor(s/r), so r<=floor(s/K)=R. Recalling r=ceil((P-n)/t) proves the necessary bound P<=n+Rt.

No assumption of constant B-gap, constant m_j, a periodic schedule, or nonnegative central z was used. The descent handles arbitrary variable blocks and all one-sided infinite schedules. It is the key additional global constraint beyond a single omission-run bound.

## 5. Explicit sharp periodic construction

Suppose E>0 and n<P<=n+Rt. Put r=ceil((P-n)/t), so E<=floor(s/r)t. Construct a repeated special-gap block of length s+r+1 with all gaps initially equal to t; label its first vertex B and subsequent s+r vertices S (the last gap returns to the next B). At central indices

    r, 2r, ..., floor(s/r) r

(0-based gap indices), place nonnegative integer surpluses z_i<=t with total E. This is possible by (6); all other surpluses are zero. These indices belong to [r,s], and their cyclic separations in the gap block are at least r. The total time period is

    G=(s+r+1)t+E=n+r t>=P.

Every s+1 consecutive special gaps include distinct indices modulo the gap block, hence have sum <=(s+1)t+E=n. For s consecutive S gaps not crossing B, their s internal gap indices include the entire central interval [r,s], so their sum is exactly s t+E=a. For s consecutive S gaps crossing B, they correspond to s+1 consecutive special gaps; the omitted complement in one repeated gap block is r consecutive indices. Because surplus spikes are spaced at least r cyclically, this complement contains at most one spike, of size <=t. The included sum is therefore at least (s+1)t+E-t=a. A set of s consecutive S gaps cannot cross two B's since each B-block contains s+r>=s+1 S occurrences.

This satisfies all conditions of Section 2; round-robin the short and medium labels, with the B label once every G slots. In particular the maximal allowed period n+Rt is attained whenever R>=1. The constructed fully labeled period divides

    G*lcm(s/gcd(s,s+r), m/gcd(m,G-s-r-1)),

where m=n-s-1 and the second term is interpreted as 1 if m=0. In the finite regime E>0 one necessarily has m>=1. This is an explicit O(n^3) upper bound since r t<=s t<a<n, G<2n, and the lcm is <=s m. The theorem and construction are exact, not a density sufficient condition.

## 6. Sharp restricted density and heterogeneous companions

For fixed n,a,s and any 0<z<=1, if E>0 the unique highest-weight noncoverable period multiset in the class is s copies of a, n-s-1 copies of n, and one copy of P=n+Rt+1. Its weight is

    s/(a-1+z)+(n-s-1)/(n-1+z)+1/(n+Rt+z).

Every larger weight in the class covers. If E<=0 there is no noncoverable multiset in the class at all.

For unequal short periods a_i<n, monotonicity gives two rigorous tests without a full classification: replacing all by max_i a_i gives a sufficient criterion via this theorem, replacing all by min_i a_i gives a necessary one. These do not assert that the two tests coincide. With two or more exceptional long labels and s>=2 the parity/descent interaction remains unresolved.

## 7. Exact independent diagnostic and novelty scope

[Standalone exact cooldown graph](../sims/verify_single_long_agent14.cpp) enumerates n=2,...,8, all 1<=s<n, 1<=a<n, and n<=P<=n+s(n-a)+1. It considers every ready-team transition from the all-ready state and accepts exactly on a reachable cycle, quotienting only equal-period permutations. No theorem or density pruning. Each positive decision is separately validated by a fully labeled periodic word (cyclic gap checks), including the balanced ignore-B construction. Local build g++ -std=c++17 -O3 verify_single_long_agent14.cpp -o check; ./check 8:

|n|instances|positive|states|edges|
|--:|--:|--:|--:|--:|
|2|3|3|3|3|
|3|17|16|40|43|
|4|54|51|190|215|
|5|132|126|683|793|
|6|275|265|2009|2412|
|7|513|496|5557|6843|
|8|882|859|14078|17704|
|Total|1876|1816|22560|28013|

All decisions agree, including 60 negative instances. These computations are not a premise of the analytic theorem.

The theorem extends the earlier [one-hole classification](near-saturated-classification-agent14.md) in the number of short agents and [single-short classification](single-short-classification-agent14.md) in the number of holes, for the distinct single-long homogeneous-short regime. It treats arbitrary n and P. The prior scoped search (4 Dec 2026) located Jalan's two-team threshold and general three-distinct-period threshold, Kawamura–Kobayashi's unrestricted density bound, and the ISAAC 2026 Finite Pinwheel Covering paper; none of the retrieved descriptions gives this specific prefix-descent criterion. The latter full paper remains unaudited for priority. Independent mathematical and novelty review requested; no original count.
