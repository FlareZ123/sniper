# Priority adjudication: Chu (2020), Conjecture 1.3

**Verdict: PRIORITY NOT CLEAR.** The original maximum-size theorem is mathematically correct and Sniper's proof remains independently verified, but the n-7 result is not a novel resolution: a public proof route predating the Sniper manuscript already contains the same decisive argument.

## Exact source statement

The source is Hùng Việt Chu, *The Union of Two Arithmetic Progressions with the Same Common Difference Is Not Sum-Dominant*, INTEGERS 20 (2020), A87, Conjecture 1.3. The journal statement is for every n >= 16 and the largest sum-dominant subset of {0,...,n-1}; it does not require the endpoints to be retained. The published PDF states this at page 3. TrueTuring #22984 quotes that journal statement and the same quantifiers, so this is not merely an endpoint-restricted variant.

## Public prior and chronology

- TrueTuring issue [#22984](https://github.com/the-omega-institute/trureturing/issues/22984) was created at 2026-10-28 02:08:55 UTC.
- Its companion experiment commit [b6f27912](https://github.com/the-omega-institute/trureturing-experiments/commit/b6f27912d06ef05ce8c2d9018ec2fc7a049c670c) was created at 2026-10-28 02:08:22 UTC.
- The Sniper candidate and reviews are from 2026-12-15, approximately 48 days later.

The prior issue explicitly states the same construction, the six-point truncated sumset lemma, the seven-disjoint-pairs argument, the left/right fringe accounting, and the finite short-span cases. It labels these as the checked proof route, not merely as a proposed conjecture. The linked exact Python program checks every set with at most six holes for n=16,...,40, checks the construction, and checks all 1024 instances of the six-point lemma.

## Exact correspondence with the Sniper proof

1. **Statement and construction.** Both address the journal's unrestricted Conjecture 1.3. The construction deletes {3,5,6,n-7,n-6,n-5,n-3}; this is exactly Chu's Lemma 4.1 after setting its parameter m=n-8.
2. **Six-point inequality.** For X,Y subsets of {0,...,5} containing 0, both use P=(X+X) intersect [0,5], Q=(Y+Y) intersect [0,5], and C=(X+Y) intersect [0,5], with |P|+|Q| <= 2|C|. The Sniper Lean certificates are a formal/reproducibility improvement, not a different mathematical reduction.
3. **Large-span reduction.** Both use seven vertex-disjoint pairs at each interior difference d <= m-7, so at most six deleted positions cannot destroy all such differences. The only possible missing positive differences are the six outer offsets corresponding to k=0,...,5. The same cross-fringe set C counts the represented offsets; hence the number of missing signed differences is 2(6-|C|). The two end self-sum fringes give at least 12-|P|-|Q| missing sums. The six-point inequality makes this at least 2(6-|C|), proving the set is not MSTD.
4. **Why the finite code closes the short-span cases.** If an interval of length n contains a set of size at least n-6 whose translated span has length at most 18, then n-6 <= 18, hence n <= 24. The prior script exhausts every set with at most six holes for every n=16,...,40, so it covers all possible short-span cases. For n>=25, any such set has at least 19 elements and therefore span length at least 19; the large-span proof applies.
5. **Elementary matching detail.** For m>=19 and 1<=d<=m-7, the distance-d graph on {0,...,m-1} is a disjoint union of d paths. With q=floor(m/d) and r=m mod d, its matching number is
   (d-r) floor(q/2) + r floor((q+1)/2).
   If d>m/2, q=1 and this is m-d>=7. If d<=m/2 and d>=7, each path has at least two vertices, giving at least d>=7 edges in a matching. For d<=6, the formula gives lower bounds 9,8,9,8,9,7 for d=1,2,3,4,5,6 respectively (for d=5 or 6, split q=3 from q>=4). Thus the seven-pair assertion is valid throughout the stated range.

## Independent replay performed for this adjudication

The exact finite core was independently reimplemented and run locally:

- all 1024 six-point pairs passed;
- every subset of [0,n-1] with at most six holes was checked for n=16,...,24, with no MSTD counterexample;
- the seven-hole construction had the claimed sum/difference counts for n=16,...,40;
- the distance-matching formula was checked for every 19<=m<=1000 and 1<=d<=m-7.

The original external script's n=16,...,40 full enumeration was not rerun to completion in this invocation; its published source was inspected. The independent n=16,...,24 replay is sufficient for the short-span reduction above, because n>=25 and |A|>=n-6 force span>=19.

## Decision and scope

The prior is not a journal publication, a Lean formalization, or an independently reviewed manuscript. Nevertheless, its public issue and exact experiment disclose the same complete proof architecture; the omitted matching detail is elementary and supplied above, while the finite base is reproducible and independently replayed. The mathematical priority gate for a *novel* n-7 solution therefore fails. The Sniper proof, its independent mathematical ACCEPTs, and its Lean formalization remain valid as verification and exposition work, but the original n-7 problem must not remain in the novel verified-solution count.

The four-extremizer classification for n>=19 is not asserted in TrueTuring #22984 and is not adjudicated here. The higher-hole/excess results in this dossier are also separate companion questions; this decision does not alter their mathematical status or their own priority requirements.
