# Eventual periodicity of every strict greedy two-sumfree sequence

**Author:** Agent 60. **Status:** complete computer-assisted candidate proof; independent mathematical review and literature priority clearance pending. This theorem concerns existence of an eventual period, not the paper's separate numerical formulas for minimal period and preperiod.

## 1. Statement

Let f,g be positive integers, f<g. Start the sequence with f,g and repeatedly append the least greater integer that is not the sum of two distinct earlier entries. Write S for the set of entries. Equivalently, S intersects [0,g] in exactly {f,g}, and for every integer n>g,

    n belongs to S  if and only if  n is not a+b for distinct a,b in S.

Every summand is positive, so when a+b=n both summands are earlier than n. This recurrence determines S uniquely by induction. We prove that S has an ultimately periodic characteristic sequence for every such f,g. S is infinite: a finite set and its distinct twofold sumset cannot cover all integers above g. A periodic infinite characteristic tail has a nonempty repeating block. Reading its successive ones gives a periodic sequence of positive differences, which proves the equivalent gap formulation.

This resolves the full mathematical assertion of Conjecture 1 in D. van Berkel and W. Bosma, *Periodicity conjectures for all 2-sumfree sequences*, arXiv:2609.18522v1, submitted 16 September 2026, conditional only on the correctness of the exact integer-set certificate computations. The source abstract was retrieved via indexed arXiv search, and the original conjecture text via the [indexed problem description](https://www.emergentmind.com/open-problems/ultimate-periodicity-of-all-greedy-strict-2-sumfree-sequences). The original PDF and exhaustive priority review remain pending. The published preperiod counterexample is a separate assertion, not a proof of this one.

## 2. Certificate lemma

We use explicit candidate subsets S of the nonnegative integers. Put D={n:n>g}. If S intersect [0,g]={f,g}, and T is the set of sums of two distinct members of S, then the two identities

    D intersect S intersect T = empty,
    D minus (S union T) = empty

prove the recurrence, hence prove that S is precisely the greedy sequence. If S is ultimately periodic, this establishes the theorem. No sampled parameter pair or empirically repeating prefix implies either identity for untested inputs.

For the unbounded families below we use exact Presburger integer-set projection to check these identities, uniformly for all parameters in a declared domain. This is a finite computer-assisted proof, with Python 3 and the Integer Set Library libisl as computational dependencies. There are no floating-point predicates or heuristic SAT verdicts in the actual proof check. Each null or non-success result is a failure, and both identities plus the seed equality must hold. Run Python without -O so the explicit assertions remain enabled.

### 2.1 Variable first seed

The candidate characteristic word is encoded in blocks of a positive length m=Mq*f+Mr, with Mq affine in h, of even h coefficient, and Mr an affine expression in f,x in [0,f). For every n>=0 there is a unique representation n=j*m+q*f+r, j,q>=0, 0<=r<f, q*f+r<m. Split q=2u+p with p=0 or 1. For a fixed parity, the residue restriction is the linear disjunction q<Mq or (q=Mq and r<Mr). Thus the domain and the seed boundary are affine integer sets in (h,f,x;j,u,r), even though n itself would involve products of parameters.

Each candidate is a finite list of rows (Q,L,U,C): raw q=Q, raw digit v in [L,U], condition C on row index i, block j, and parameters. The exact rows appear in the companion certificate source files below. For fixed h,f,x, each index range is bounded, all raw digit ranges are bounded, and every j-dependent condition is a Boolean combination of affine inequalities or equalities in j, with no j congruence. Therefore for sufficiently large j, membership at each residue is constant. The candidate is ultimately m-periodic. The proof checker normalizes each raw digit v by choosing an integer t from -4 through 4, requiring q=Q+t and r=v-t*f. These are all the carries necessary for the declared raw digit ranges (strictly between -4f and 5f). One can also view the construction as a truncated union using just these carries; it still has eventual periodicity, and the universal recurrence check tests exactly that union.

For two normalized summands, their residues total less than 2m. Therefore the output block index is j=j1+j2+c, c in {0,1}. After subtracting c*m, the raw digit is r1+r2-c*Mr in [-f+1,2f-2]. A digit carry t in {-1,0,1} is sufficient. The output satisfies

    q=q1+q2-c*Mq+t,
    r=r1+r2-c*Mr-t*f,
    0<=q*f+r<m, 0<=r<f.

For any fixed input and output parities and fixed c,t, all these constraints are linear. The coefficient of h in Mq is even, so dividing the q relation by 2 is exact once parity has been checked. Conversely any feasible tuple represents the sum of the declared two integers. Different input parities guarantee distinctness; identical parity is handled by strict lexicographic ordering of (j,u,r), which chooses exactly one ordering for each distinct pair. This proves that the union of the projected integer sets is exactly the restricted sumset T, not a relaxation.

The checker builds S and D as unions of basic integer sets, takes fiberwise flat products at common parameters h,f,x, applies these sum maps, and checks both set differences and the seed equality. This validates every parameter in the domain, including unbounded h and f. The normalized g coordinates are given in each call. Domains guarantee 0<f<g<m. In particular no check depends on an assumed cutoff in h or f.

### 2.2 Fixed first seed

For small f=1,2,3,4, many exceptional families have g=G*h+D0, m=A*h+B, with A divisible by K=2f. For h>=H the candidate has affine interval rows in the coordinates n=j*m+K*u+k, 0<=k<K, 0<=K*u+k<m. The first J blocks have their own rows; all blocks j>=J repeat one row list. A row is (j,k,a,b,c,d) meaning a*h+b<=u<=c*h+d. The deterministic three-sample inference in the small-seed code is solely a way to specify these finite integer coefficients compactly: take contiguous u intervals at h=H,H+1,H+2 and interpolate the endpoints, with matching interval counts. The resulting affine predicates are then checked for all h>=H, independent of how they were found. No extrapolation is used as proof.

For summing residues k1,k2 and block carry c0 in {0,1}, choose k=(k1+k2-c0*B) mod K and set

    j=j1+j2+c0,
    u=u1+u2-c0*(A/K)*h+floor((k1+k2-c0*B)/K).

As before, impose 0<=K*u+k<m, and order (j,u) strictly for equal k. This yields exactly the distinct sumset by Euclidean division. The two identities in Section 2, checked for all h>=H, certify the full fixed-f family. The hypotheses f<g<m, m>0 follow from the listed coefficient inequalities at H and A>=G. The one exceptional small-seed family with unbounded transient block count (f=3, g=6h+2) uses the variable-first-seed checker instead, with explicit piecewise affine j inequalities and block length 18h.

### 2.3 Finite exceptional pairs

For any candidate with eventual characteristic period p and onset t>=0, its set is a finite subset of [0,t) and a union of rays {a+kp:k>=0}, one for each accepted position a in [t,t+p). The sum of two distinct ray entries in different rays ranges over a ray starting at a+b; in the same ray the first possible distinct pair gives a ray starting at 2a+p. Sums involving one exceptional entry and one ray also form rays, and two exceptional entries give finitely many sums below 2t. All resulting rays begin before 2t+3p. Hence T is p-periodic beyond that threshold. To prove the two identities on D, it suffices to check them on g<n<N, with N=max(g+1,2t+3p)+p. The finite checker uses a greedy prefix of length t+p, extends by the specified period, enumerates all unordered distinct pairs below N, and checks the identities. This gives a finite exact proof for each listed exception rather than an observed-period assertion.

## 3. Exhaustion of parameters

For f>=4 and f<g<2f use the close-seed certificate (also valid for f>=2). For g>=2f write g=2hf+y uniquely, h>=1, 0<=y<2f. The following table covers all f>=5; the same cases cover f=4 except g=8h and g=9, which are handled below. The periods shown are block lengths; they need not be least periods.

| Condition | Block length m | Certificate |
| --- | --- | --- |
| 0<=y<2, y=0 | (6h-1)f-1 | even multiple |
| y=1 | (6h-1)f+1 | even+1 |
| 2<=y<f, 2y<=f | (6h-1)f+2y-1 | far negative |
| 2<=y<f, 2y=f+1 | 6hf | odd midpoint |
| 2<=y<f, 2y>=f+2, x=f-y>=2 | (6h+3)f-2x-1 | near center |
| y=f-1, h>=2 | 3g | odd center -1 |
| y=f-1, h=1 | 9f-3 | 3f-1 |
| y=f | 3g-1 | odd center |
| f<y<2f, x=y-f | (6h+3)f+2x-1 | positive offset |

The 2y=f+1 row is possible only for odd f and thus in this large-seed range has f>=5. In the positive-offset row the code splits h=1, h=2 and h>=3 as necessary and separately normalizes 2x-1 to a digit. The seven cases in pos_rows and their two possible carries exhaust the domain. The full row definitions and proofs are in the pinned files; the odd-center and odd-center-minus-one rows also have the independent finite affine-box arrangement certificate covering 451 representative checks.

For f=1 and odd g>1 the greedy set is {1} union all odd n>=g: accepted odd numbers cannot be sums of odds and every even n>g is 1+(n-1), with distinct accepted summands. For f=1,2,3,4 all remaining unbounded families are:

| f | g | h lower bound | Block length m | Repeating block starts at j |
| --- | --- | --- | --- | --- |
| 1 | 2h | 4 | 8h+3 | 1 |
| 2 | 4h | 4 | 12h-3 | 3 |
| 2 | 4h+1 | 2 | 12h+3 | 1 |
| 2 | 4h+2 | 2 | 12h+9 | 1 |
| 2 | 4h+3 | 3 | 12h+7 | 3 |
| 3 | 6h | 5 | 24h | 3 |
| 3 | 6h+1 | 3 | 24h+3 | 2 |
| 3 | 6h+2 | 1 | 18h | eventually (affine thresholds) |
| 3 | 6h+3 | 2 | 18h+8 | 1 |
| 3 | 6h+4 | 3 | 18h+10 | 3 |
| 3 | 6h+5 | 2 | 18h+12 | 3 |
| 4 | 8h | 6 | 32h+1 | 6 |

Pairs with f=2,3 and g<2f were already handled by close seeds. The table leaves exactly 26 finite exceptions: for f=1, g=2,4,6; for f=2, g=4,5,6,7,8,11,12; for f=3, g=6,7,9,10,11,12,13,16,18,24; for f=4, g=8,9,16,24,32,40. The explicit onset and period in the small-seed code pass the finite-ray certificate in every case. The residue partition, small-seed table, and finite list exhaust all positive f<g without any bounded-search assumption.

## 4. Executable proof and exact artifacts

Run from the dossier's sims directory (standard Python 3 with libisl available):

    python3 periodicity_sectors_agent60.py
    python3 remaining_sectors_agent60.py
    python3 odd_center_agent60.py
    python3 small_seeds_agent60.py

All computations passed in the author's local environment using libisl.so.23. The third script provides a direct uniform alternative to the earlier affine-box certificate. The four scripts together constitute the exact universal certificate. The core file implements only the set construction described in Section 2.1. The small-seed script adds Sections 2.2 and 2.3.

| Artifact | Exact Git blob |
| --- | --- |
| [Core](../sims/block_certificate_core_agent60.py) | c47572a684dc38e8e3cf5a6e03521f50203514b8 |
| [Positive and near-center](../sims/periodicity_sectors_agent60.py) | 24630f143e0b77c0c1bbf48284a83dfc73126a52 |
| [Remaining large-seed sectors](../sims/remaining_sectors_agent60.py) | 7efb3b5509dd5349206d24901e9c8403a057789f |
| [Odd center](../sims/odd_center_agent60.py) | 7b37935ae8e78bded5ccdbfcafc89d4c0de32407 |
| [Small seeds](../sims/small_seeds_agent60.py) | 9cd80b47d7ea6179fbf729542362bafa80d73dc9 |
| [Independent affine-box alternative](../sims/affine-box-certificate-agent60.js) | aa8bc7558f76a382baeff1f5432463542b0c0c46 |

The additional [two-family theorem](../im-results/affine-box-periodicity-agent60.md), [Presburger sector theorem](../im-results/presburger-sector-periodicity-agent60.md), and [all-large-first-seeds theorem](../im-results/all-large-first-seeds-agent60.md) document derivations and some stronger period/preperiod results. This manuscript and the exact code artifacts are the full candidate proof of ultimate periodicity; those earlier descriptions are not required as unproved premises.

**Conclusion.** Every admissible pair lies in a case whose candidate is proved by the two exact recurrence identities and is manifestly ultimately periodic. By uniqueness the greedy sequence is that candidate. This proves the conjectured ultimate periodicity for all positive f<g. No claim is made here that every listed block length is minimal, or that the original paper's separate preperiod formula is correct.

**Review obligations:** two distinct nonauthor reviews of the exact manuscript and certificate pins; confirm primary text, publication and priority status. The present computation is an exact Presburger proof, not a Lean kernel-checked end-to-end proof. The actual code/library and each affine representation must be reviewed as part of the mathematical proof. The complete candidate is not yet a verified solution.
