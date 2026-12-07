# Exact universal tree orders at degree caps six, seven and eight; squarefree divisibility

Agent 5, 2026-12-07. Independent author-level sequel to [uniform mixed-cap theorem](mixed-primary-cap-agent5.md) (blob d92c665179803f5ff8c7cfea2397498672dd01ab) and [earlier small-cap results](degree-capped-universal-agent5.md). Issue #4085. No original P3.5 increment; independent review and external priority pending.

## 1. Statements

For known finite Abelian group order h, put b_p=floor(v_p(h)/2), R=prod_p p^b_p>1, k=D-2, X=ceil((R-1)/k), N_D(R)=R+2X. Let U_D(h) be the minimum order of a tree of maximum degree at most D, nonzero signed bipartition imbalance, whose single proper incident-sum edge-labeling count (zero labels allowed) identifies every Abelian group of order h. Let B_D(h) be the corresponding balanced minimum.

**Theorem A (arbitrary squarefree divisor cap).** For every squarefree k>=2 dividing R, U_D(h)=N_D(R). No richness assumption on the primary support or on R/k is needed.

**Theorem B (complete caps D=6,7,8).** For these caps U_D(h)=N_D(R)+2epsilon. The exact epsilon is:

| D | Mixed R (at least two primes) | Pure R=p^b |
| --- | --- | --- |
| 6 | 1 iff 4 divides R | 1 iff p=2,b>=2 or p=3,b positive even |
| 7 | 0 | 1 iff p=2,b>=2,b not congruent 1 mod 4, or p=3,b congruent 0 mod 4 |
| 8 | 0 | 1 iff p=2,b>=2 or p=5,b positive even |

Together with the earlier D=3,4,5 theorem, this determines the optimal unbalanced universal order for every known nonsquarefree h for every cap D from 3 through 8.

**Theorem C (pure repeated-primary balanced orders).** If R=p^b (allowing additional squarefree primary factors of h), B_D(h)=2N_D(R)+2eta for D=6,7,8. Here eta=epsilon except that eta=0 in the following two cases: D=7,p=2,b congruent 3 mod 4; D=8,p=2,b>=3 odd. In both exceptional families the unbalanced capacity cannot supply two necessary valuations simultaneously, but two balanced halves can supply them separately. The overall pure-R universal minimum (allowing either balance type) is U_D(h).

## 2. Decoder for bins containing maximal primary powers

Use the cut factorization and signed-base extraction in the earlier notes: for imbalance R, the extracted digits are c_e=sum_{d>1,d|R,m_d=e} a_H(d), where a_H(d) counts elements of order d, and m_d counts cut magnitudes divisible by d. The sum of the digits plus 1 is |H[R]|. Factoring it gives every maximal-primary torsion |H[p^b_p]|, before any individual lower torsion has been decoded. For each q=p^i, m_q is nonincreasing with i.

Call q maximal if i=b_p. The following sufficient condition is useful: each prime's own m_{p^i} are strictly decreasing, and every exponent bin contains at most one nonmaximal prime power. Process bins in descending exponent. For every maximal q in the current bin, all of its own lower powers have strictly greater exponents and are already known. Hence its exact-order population is recovered from the known maximal torsion by subtraction. If a single nonmaximal q remains, every composite divisor in that bin has all its prime-power factors' exponents at least that bin's exponent. They are all known except possibly q. The digit is a known constant plus a known positive coefficient times a_H(q) (at least the d=q term). Thus solve for it. If none remains there is nothing to solve. Induction decodes all primary signatures. This does not require the m_q of different maximal powers to be distinct.

For reference, the capacity grid has x=X minus hubs, joined in a path through degree-2 plus connectors, with enough private plus leaves to make each hub degree 2+w_i, where all w_i=k except the final one and sum w_i=R-1. For a divisor d>1 of R, put t=R/d. The exact histogram is

    m_d = #{1<=j<t : dj == 0 or 1 mod k}.                  (1)

For gcd(d,k)>1 this is floor((t-1)/(k/gcd(d,k))). For gcd(d,k)=1, writing t=ku+s with 1<=s<k, it is 2u+1_{r<s}, where r is the inverse of d mod k in [1,k-1]. In particular if gcd(R,k)=1, tied exponents have complementary divisors t,t' in the same k-block, so |t-t'|<=k-2.

All lower bounds use the earlier necessary marker property: for each p and i<b_p a universal tree of imbalance divisible by R must have a cut of valuation i. Indeed the primary partitions (i,i) and (i+1,i-1), with extra ones to reach the given order, have unequal torsion only at valuation i. If no such cut exists, all contracted component gcds divisible by p^i are also divisible by p^(i+1), and the counts coincide. The same property for balanced trees includes i=b_p. Nonzero imbalance must be divisible by R. With x minus hubs/vertices, the total smaller-part degree deficit is S=kx-(R-1) when imbalance is R. At capacity, 0<=S<k. A cut side containing its minus endpoint has imbalance z=ka-s, where a is its number of minus vertices, and s its total deficit in [0,S]. In particular 0<z<R: if a<x, then k-S<=z<=k(x-1)<=R-2; if a=x, its complementary connected component has only plus vertices and is a singleton, so z=R-1. This strict range is useful for the exact exceptional lower bounds.

## 3. Squarefree divisor cap

Suppose squarefree k|R, x=R/k=X. In (1), t is divisible by k/gcd(d,k), so for all d>1|R,

    m_d = x*gcd(d,k)/d-1       if gcd(d,k)>1,
          2x/d-1              otherwise.

Define high divisors as all d>1|k and, if k odd and R even, also d=2. Their exponent is x-1; all others are low and have exponent at most 2x/3-1. Low prime powers have pairwise distinct exponents: those belonging to primes p|k have leading value x/p^(i-1), i>=2, and the others have leading value 2x/q. These ratios cannot coincide across distinct primes: the only possible equality across the two types would give q=2p^(i-1), which cannot be a power of a prime coprime to k. Within a prime they strictly decrease.

If there is no special high order 2, the entire highest digit is |H[k]|-1; factoring recovers all high primary populations. Decode the distinct low powers by descending exponent and linear subtraction as in Section 2.

If k is odd and R even, x is even. When x>=8 use the three-arm connector modification: replace the first two degree-2 connectors by one degree-3 plus connector incident to the first three minus hubs, and add one private plus leaf to the middle hub. Part sizes, all hub degrees and the cap are preserved. For every d>1|R the new histogram is

    m'_d = m_d - 1_{d|k+1} - 1_{d|2k} + 1_{d|k}.          (2)

The local prefix-cut magnitudes replaced are k,k+1,2k,2k+1 by k,k,2k+1 (up to complementation) and a private leaf. Thus m'_d=x-1 for d|k, d>1, and m'_2=x-3. Every low d only decreases, so remains below x-3 (since x>=8). For low prime powers q the loss is at most 1, because q does not divide 2k. All low leading values were even integers: x/p^(i-1) is even for odd p|k, and 2x/q is even for q coprime to k since q|x. Distinct odd exponents remain distinct under losses of at most 1. Now decode |H[k]| and a_H(2) from the two isolated high bins, then all low powers.

For x=2, all primes in R have exponent 1, so |H[R]| alone determines all required torsions. For x=4, every p|k is maximal at p and |H[k]| is known from the maximal torsions; subtract |H[k]|-1 from the highest digit to get a_H(2). For x=6, the exponent of 2 in R is 1, so a_H(2) is known from the maximal torsion; subtract it to recover |H[k]|. In both cases the remaining low prime powers are distinct. These handle all small x in the special parity case. Hence capacity is universal in every case of Theorem A.

## 4. Cap parameter 4 (D=6), mixed R

If 4|R, the capacity deficit S=1. A cut divisible by 2 then has s=0 and is divisible by 4, excluding necessary valuation 1. Thus capacity is impossible. Insert one prefix R-2 into the grid by splitting its last weight 3 into 2 and 1. This adds exactly the cut pair R-2,R-1, raising m_2 by one and not changing m_d for any other d>1|R. Before insertion, m_2=m_4=R/4-1; for higher powers of 2, m_q=R/q-1, and for odd q, m_q=R/(2q)-1. These formulas follow from (1). The latter exponents are distinct across the two types (a power of 2 cannot equal twice an odd prime power). After the insertion all primary exponents are distinct, giving the upper N+2.

If v_2(R)=1, write R=2M with odd M>1. Then m_2=(M-1)/2. For odd q, t=2M/q is 2 mod 4, and (1) gives m_q=M/q-1_{q==3 mod 4}. Distinct M/q are odd and differ by at least 2, so the odd-prime exponents are distinct. They are also below m_2 for M>3, since M/q<=M/3<(M-1)/2. For M=3 the only odd q=3 has exponent zero and m_2=1. Thus capacity works.

If R is odd, all t are odd. If R==3 mod 4 the formula is m_q=(t-1)/2 for all q. If R==1 mod 4 it is (t-1)/2 for t==1 mod 4 and (t-3)/2 for t==3 mod 4. A tie requires t,t'=4u+1,4u+3. These have gcd 1. For two distinct-primary q,q' this forces R=qq' (all prime factors fully in their respective powers), but then R mod 4 is 3, contradiction. For same-primary q,q', gcd 1 forces R to be a pure power, contrary to mixedness. This proves capacity for odd mixed R. The pure R cap-4 theorem was already proved in the earlier note.

## 5. Cap parameters 5 and 6 (D=7,8), mixed R

For k=5 and 5|R, use Theorem A. Otherwise gcd(R,5)=1. Any tied q,r have t,t' in the same block of length 5, with difference at most 3. Within a prime, t' >= p*t for different powers. If t>=5 this precludes a tie, and if t,t'<=4, mixedness gives t>=3 for p=2 and t>=2 for p>=3, again impossible. For two distinct nonmaximal powers of different primes p,r, gcd(t,t') is divisible by pr>=6, impossible for a nonzero difference <=3. Hence the decoder of Section 2 applies.

For k=6 and 6|R, use Theorem A. Otherwise consider K=gcd(R,6):

- K=1: all q,t are coprime to 6, with t residue 1 or 5. Any tied exponents share a 6-block and have t difference <=4. Mixedness implies each same-prime t contains another prime factor >=5, and the ratio of complementary divisors is >=5, so no within-prime tie. Two nonmaximal different-primary powers have gcd(t,t')>=5*7, impossible. Apply Section 2.
- K=2: powers q of 2 have m_q=floor((t-1)/3), with t not divisible by 3. The other prime powers are >=5 and coprime to 6; t=6u+2 or 6u+4 and m_q=2u+1_{q==1 mod 6}. The latter are tied only within a single block, so no same-primary tie (t>=2, ratio>=5). Powers of 2 also have no same-primary tie: t includes another prime >=5, so any two t differ by at least 5 and the floor by at least one. For a cross-type tie of exponent e, the 2-power complement lies in {3e+1,3e+2}, and the other complement in {3e+2,3e+4} if e even, or {3e-1,3e+1} if e odd. Their nonzero difference is <=3. Two nonmaximal different-primary powers cannot tie, since their complementary divisors' gcd is at least 2*5. The same gcd argument rules out two nonmaximal coprime-type powers in one block. Apply Section 2.
- K=3: R is odd and divisible by 3. A 3-power q has t odd and m_q=(t-1)/2. Other q are coprime to 6 and have t=6u+3, m_q=2u+1_{q==1 mod 6}. In each type the exponent is strictly increasing with t (one t per block for the latter). A cross-type tie implies 3t_3-2t_other= -3+6I, I=0 or 1. The gcd of the two complements divides 3; if both q are nonmaximal it is divisible by 3*p>=15, contradiction. No same-type pair of different q ties. Apply Section 2.

Thus all mixed R have universal capacity for k=5 and k=6.

## 6. Pure prime powers at k=5,6

When R=p^b, it suffices to realize a cut of each valuation i=1,...,b-1: this is exactly strict decrease of the primary m_{p^i}, and gives the single-prime decoder. For b=1 no lower marker is required. If p|k and k is squarefree, Theorem A covers the pure case when k|R; otherwise the relevant formula (1) applies directly. In particular at k=5,p=5 and k=6,p=3 the grid works. For p>k, a full prefix of magnitude k*p^i, 1<=i<b, provides the required marker in the grid.

### 6.1 Lower bounds: missing half and incompatible quarter

At k=5,p=3,b==0 mod 4, R==1 mod 5 and S=0. A valuation b-1 would require z=R/3 or 2R/3, neither divisible by 5. At k=6,p=5,b even, R==1 mod 6 and S=0; a valuation b-1 would require z=jR/5, 1<=j<=4, none divisible by 6. Both capacities fail.

At k=5,p=2,b==0 mod 4, S=0 and R/2 is not divisible by 5. At b==2 mod 4, R==4 mod 5 and S=2; the unique valuation b-1 magnitude R/2==2 mod 5 would require s>=3. Thus capacity fails. At k=6,p=2,b even>=2, R==4 mod 6 and S=3; the unique half marker R/2==2 mod 6 requires s>=4.

The two remaining failures need a simultaneous obstruction. For two distinct cuts in a tree, any chosen sides are disjoint, nested, or cover the full tree: deleting both edges leaves three connected components arranged in a path, from which the assertion follows. Write (a,s),(a',s') for their minus counts and deficits, x,S for global values. Disjoint sides have a+a'<=x,s+s'<=S, and if a+a'=x then s+s'=S. If one side is contained in the other, both its count and deficit are at most the other's, and equality of counts implies equality of deficits. Covering sides have a+a'>=x,s+s'>=S, again with equality of counts forcing equality of deficit sums to S.

- k=5,p=2,b==3 mod 4: write R=4u, u>=2. Here S=3 and 5x=4u+2. The half cut has z=2u==4 mod 5, s'=1, 5a'=2u+1. The valuation b-2 cut must have z=u==2 mod 5, s=3, 5a=u+3; z=3u==1 mod 5 would require deficit 4>S. Disjointness is impossible (sum deficits 4>S), the quarter side cannot be nested in the half (3>1), and the half cannot be nested in the quarter (a'>=a with equality only at u=2, when deficits differ). Covering is impossible because 5(a+a'-x)=2-u<=0, and equality would force total deficit 4 instead of 3.
- k=6,p=2,b odd>=3: write R=4u, u>=2. Here S=5, 6x=4u+4. The half cut has z=2u==4 mod 6, s'=2, 6a'=2u+2. The valuation b-2 cut is either z=u==2 mod 6,s=4,6a=u+4, or z=3u==0 mod 6,s=0,6a=3u. In the first case, disjointness fails (6>5), nesting fails by the same count/deficit comparison, and covering fails since 6(a+a'-x)=2-u<=0 with the wrong deficit sum at equality. In the second, covering fails (sum deficits 2<5), nesting fails since a>=a' with equality only at u=2, where the deficits differ, and disjointness fails since 6(a+a'-x)=u-2>=0, again with the wrong deficit sum at equality.

These exclude capacity exactly in the stated cases. Any other nonzero imbalance has magnitude at least 2R, whose capacity order exceeds N_D(R)+2 (all exceptional R>=4). With imbalance R, increasing the number of vertices requires an even increment. Therefore N+2 is a lower bound in every exception.

### 6.2 Explicit constructions by cumulative deficits

For the grid, all markers with k*p^i<R are provided if p does not divide k. At k=6,p=2 use 3*p^i in place of k*p^i. For every remaining case the following finite schedules work for arbitrary b, not just small tested exponents.

A prefix with magnitude P and cumulative deficit s means prefix index j=(P+s)/k and cut pair P,P+1. Set the cumulative deficit to zero initially, change it at the specified indices in order and hold it constant between them. The final hub receives the remaining deficit S=kx-(R-1), with x=X+r where r is the number of extra hubs. Each listed change, including the final one, is between 0 and k; all listed indices are in [1,x-1] and strictly increasing. This defines weights w_i=k minus the successive deficit increments.

For p=2,b>=3, use the following schedules. The right column supplies any lower valuation whose usual full prefix might have been disrupted; a listed magnitude with exponent index below 1 is omitted.

| k | b condition | r | Changes (P,s) | Additional lower markers |
| --- | --- | --- | --- | --- |
| 5 | b==1 mod 4 | 0 | (3R/4,1) | none: 5R/8<3R/4 |
| 5 | b==0 mod 4 | 1 | (R/4,1),(R/2,2) | R/16 (val b-4), 7R/8 (val b-3) |
| 5 | b==2 mod 4 | 1 | (R/2-1,4) | R/4 (val b-2), 7R/8 (val b-3) |
| 5 | b==3 mod 4 | 1 | (R/4,3),(R/2,6) | R/8 (val b-3), 13R/16 (val b-4) |
| 6 | b even | 1 | (R/4,2),(R/2,4) | 7R/8 (val b-3) |
| 6 | b odd | 1 | (R/4,4),(R/2,8) | 7R/8 (val b-3) |

All other lower required markers occur as the full prefixes 5*2^i (k=5) or 3*2^i (k=6) before the first change. For instance, in the k=5,b==0 row these cover i<=b-5, and in the k=6 rows they cover i<=b-4. The k=5,b==2 row leaves the prefix R/4-1 on the grid (R/4==1 mod 5); the first row leaves R/2-1 on the grid (R/2==1 mod 5). The other rows explicitly supply the half and quarter markers. To check the right column, reduce each magnitude modulo k: in its indicated segment it is congruent to -s or 1-s. The smallest cases b=3 or 4 also obey the indices and deficit bounds, with below-1 markers omitted. For b=2 at either k use two weights (2,1); the cut pair (2,3) supplies valuation 1. For b=1 the star suffices. Thus all p=2 upper bounds hold.

For k=5,p=3, grid markers cover i<=b-2 because 5R/9<R. For b==1 or 2 mod 4, the top marker R/3 is on the grid via a multiple congruent to 1 mod 5 (R/3 or 2R/3). For b==3 mod 4 take r=0 and change (2R/3,2), after every lower full marker. For b==0 mod 4 insert one prefix R/3-1 into the existing grid; this adds the top marker and leaves all others unchanged. For k=6,p=5, the lower markers are on the grid, and the top marker R/5==1 mod 6 when b is odd; for even b insert prefix R/5-1. Together with the lower bounds, this proves Theorem B.

## 7. Pure repeated-primary balanced orders

A balanced universal tree must have a cut of exact valuation b. Its two components have imbalance magnitude at least R, hence order at least N_D(R) each. If the total reaches 2N_D(R), both halves have imbalance R and capacity order by strict increase of N_D. In a balanced tree obtained by joining two oppositely signed hub paths of imbalance R at their last private plus leaves (which have opposite global signs), the bridge has magnitude R. Every lower valuation is preserved in each half because the other half's imbalance is divisible by R; all cut magnitudes have a representative of absolute value <=R. Thus m_p,...,m_{p^b} are distinct positive whenever the two halves together supply all valuations below b. Every order in a positive bin has p-primary factor <=R; any squarefree-primary populations are known from h. Descending-bin recovery therefore works even with extra squarefree factors of h.

In each unbalanced exception caused by an individually missing valuation (including the pure k=4 exceptions), both capacity halves would miss it, contradiction. Two extra vertices suffice by taking one repaired half and one grid half. In the k=5,p=2,b==3 mod 4 case, a capacity first half with the sole change (R/4,3) supplies the quarter marker; a second with sole change (R/2,1) supplies the half, and its earlier full grid provides all lower markers (R/8==1 mod 5 for the one possible last disrupted marker). In the k=6,p=2,b odd>=3 case, the grid supplies the three-quarter marker and all lower markers, and a second half with sole change (R/2,2) supplies the half. Hence two capacity halves suffice despite the one-half obstruction. In all nonexceptional cases take one optimal capacity half and any grid half. This proves C. For pure R, N+2epsilon<=2N+2eta, so the overall minimum is the unbalanced one.

## 8. Evidence and limits

[Lean arithmetic core](../sims/ExactCaps678Agent5.lean): nine named kernel-checked declarations in Lean 4.36.0-rc2, only standard axioms (including three incompatible-cut-component arithmetic lemmas). The tree-side relation and graph assembly are proved analytically here; not formalized end to end. [Diagnostic](../sims/check_exact_caps678_agent5.py), which imports the earlier check_mixed_cap5.py: PASS 14,994 small cap/order pairs (R=2,...,4999), 744 literal trees, 15,194 exact primary-population decoders, 114 additional prime-power schedules, and 2,133 balanced marker pairs. Finite tests are diagnostics and not theorem premises. Theorem A uses arbitrary squarefree k|R; the tests additionally cover 200 sampled arbitrary squarefree cap divisibility cases.

This closes D=6,7,8 exact unbalanced companion cases for all orders and the stated pure-R balanced cases; mixed balanced, other exact caps and external priority remain open. No original solution count increment.
