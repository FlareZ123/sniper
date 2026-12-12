# Exact minimal periods and preperiods for all greedy strict 2-sumfree sequences

**Author-level companion theorem (computer-assisted).** This strengthens the complete existence candidate in [complete-agent60.md](complete-agent60.md), with that manuscript's hypotheses and exact executable pins. Independent reviews of both claims and full source/priority clearance remain pending. The theorem below gives the actual four invariants, not a claim that the source's separately printed conjectural expressions agree with them.

## Theorem and conventions

Let S be the increasing sequence of positive integers obtained from initial f<g by admitting each n>g exactly when it is not the sum of two distinct earlier terms. Let chi(n) denote its characteristic function for n>=0. Define p to be the least positive eventual period of chi; t the smallest n>=0 such that chi(i+p)=chi(i) for every i>=n; K the least eventual period of the first differences; Q the number of initial differences to discard to make that difference sequence purely K-periodic (differences are indexed from 0). All four invariants are determined by the formulas below and the finite affine-row counting formula for Q. In particular neither the period nor the onset is merely an upper bound.

## Minimality argument

Use the complete existence proof's integer block size m and affine rows for S, written in coordinates n=jm+qf+r, with j>=0, 0<=r<f and 0<=qf+r<m. Let R be the residue set in block J=4h+10, or in the fixed affine-family terminal block J from small_seeds_agent60.py. Independently of knowing a candidate least period, every eventual period of chi is a stabilizer of R modulo m. Conversely every stabilizer gives an eventual period. For U=Z/mZ, the stabilizer equals

    P = U minus ((U minus R) - R).

Indeed a residue d belongs to the difference set precisely when some accepted residue maps to an omitted residue under translation by d; if none does, R+d is contained in R, hence equal by finiteness. This computation proves minimality without factoring m or assuming that a period inferred from data is minimal.

For every variable-f domain the certificate computes R and its complement in normalized coordinates, and their modular differences by a Cartesian product and affine projection. For input residues q1*f+r1 and q2*f+r2 their difference modulo m is represented by

    q = q2-q1+c*Mq+t0,
    r = r2-r1+c*Mr-t0*f,

where m=Mq*f+Mr, 0<=Mr<f, c is 0 or 1, and digit carry t0 is -1,0,1. Normalization enforces the unique modulo-m representative. With q=2u+p0, p0=0 or 1, the quotient relation is affine for fixed input/output parity and carries. The certificate compares P with {0} exactly, except in the two midpoint families, where it compares P with {2if : 0<=i<3h}. These equalities establish p=m or p=2f respectively for every parameter, including all h,f unbounded.

Write chi_infty(n)=1 exactly when n mod m is in R. The least characteristic onset is one plus the largest n>=0 at which chi differs from chi_infty, or 0 if no mismatch exists. Any periodic tail with any eventual period must agree with chi_infty: shift n repeatedly by that period into the eventual region; chi_infty has that period as well. The certificate extends the terminal block over all j>=0 by integer projection, constructs the symmetric difference, establishes its emptiness for j>=J, and computes its lexicographically largest normalized (j,q,r). Lexicographic order here equals numeric order for fixed parameters. For fixed small-f families the same argument uses n=jm+ku+r, k=2f, and directly proves each affine maximum. The finite exceptions compare every nonzero cyclic shift and the last mismatch against their already proved infinite periodic tails.

For the gaps, the least eventual gap period K is the number of accepted residues in a block of length p. Advancing K entries in the periodic tail adds p, so K is a gap period. Any smaller gap period would have positive sum less than p and give a smaller characteristic period, contradiction. The least gap preperiod Q is exactly the number of accepted integers strictly below t: starting the gaps at the first accepted entry >=t suffices. Conversely a pure periodic gap tail starting at an entry below t would induce a periodic characteristic tail starting at that entry, contradicting minimality of t.

## Large and variable seed formulas

Write g=2hf+y with 0<=y<2f. For the close case use x=g-f and h=0. For the odd negative cases use x=f-y; for positive cases use x=y-f. Otherwise use x=y. The domains agree exactly with the existence proof. Exceptional small seed pairs take precedence. Put t=L+1, where L is specified in the next table as j*m+q*f+v. The raw digit v may be outside [0,f); the expression denotes the actual integer without rounding.

| Sector | Block m | Least p | Least gap K |
|---|---:|---:|---:|
| close (f>=2, 1<=x<f) | 3f+x-1 | m | f |
| g=3f-1, f>=4 | 9f-3 | m | 2f+2 |
| odd center g=(2h+1)f | (6h+3)f-1 | m | (h+1)f+2h |
| odd center minus 1, h>=2 | (6h+3)f-3 | m | (h+1)f+2h-1 |
| even center, f>=5 | (6h-1)f-1 | m | h(f+1) |
| even plus 1 | (6h-1)f+1 | m | h(f+2) |
| far: 2<=x<=f/2 | (6h-1)f+2x-1 | m | h(f+x+1) |
| odd midpoint f=2x-1, x>=3 | 6hf | 2f | x |
| near: g=(2h+1)f-x, x>=2, f>=2x+2 | (6h+3)f-2x-1 | m | (h+1)f+(h-1)x+2h |
| f=3 midpoint g=6h+2 | 18h | 6 | 2 |
| positive, h=1 | (6h+3)f+2x-1 | m | 2f+2 |
| positive broad: h>=3,x>=3 or h=2,x>=4 | same | m | (h+1)f+2-h |
| positive small: remaining positive h>=2 | same | m | (h+1)f-(h-1)x+2h |

The positive sectors have f>=4 and 1<=x<f. The odd centers have f>=4 and h>=1 except as specified. The even plus 1 sector has f>=4 and h>=1, excluding (4,9).

| Sector and condition | (j,q,v) for last mismatch L |
|---|---|
| close | (0,2,x-1) |
| g=3f-1 | (1,0,f-1) |
| odd center | (0,4h+1,0) |
| odd center minus 1 | (0,4h+1,f-2) |
| even center h=1 | (0,2,f-1) |
| even center h=2 | (1,0,f-1) |
| even center h=3,4 | (3,4,f-3) |
| even center h>=5 | (4,4,f-3) |
| even+1 h=1 | (0,3,0) |
| even+1 h=2 | (1,0,f-1) |
| even+1 h>=3 | (2,2h-2,f-2) |
| far x=2, h=1 | (0,3,1) |
| far x=2, h=2 | (1,0,f-1) |
| far x=2, h=3 | (1,2,f-1) |
| far x=2, h=4 | (2,4,f-1) |
| far x=2, h=5 | (3,2,f-1) |
| far x=2, h>=6 even | (h-2,2h-6,f-1) |
| far x=2, h>=6 odd | (h-2,2h-8,f-1) |
| far x>=3, h=1 | (2,1,1-x) |
| far x=3, h=2 | (3,2,f-2) |
| far x=3, h=3 | (4,4,f-2) |
| far x=3, h>=4 | (2h-2,2h-4,f-2) |
| far x=4, h=2 | (3,2,f-3) |
| far x=4, h>=3 | (2h-2,2h-2,f-3) |
| far x>=5, h>=2 | (2h-1,2h-2,f-4) |
| odd midpoint, h<=3 | (h+2,2h,x) |
| odd midpoint, h>=4 | (2h-1,2h-2,max(x,f-4)) |
| near h<=2 or h=3,x<=3 | (h,6h+2,-3x-1) |
| near h>=3,x>=4 | (2h-2,4h+4,-2x-5) |
| near h>=4,x<=3 | (2h-3,4h+6,-3x-1) |
| f3 midpoint h=1 | (1,2,2) |
| f3 midpoint h=2 | (2,6,2) |
| f3 midpoint h>=3 | (2h-2,6h-8,2) |
| positive h=1 | (0,5,x) |
| positive broad | (1,2h+5,2x-1) |
| positive h>=3,x=1 or h>=2,x=2 | (2,3,x) |
| positive h=2,x=1 | (0,9,1) |
| positive h=2,x=3 | (3,3,3) |

All gap-period K formulas follow by counting explicit disjoint tail boxes. A box (a,b,c,d) contains q=a,a+2,...,b and raw digits v=c,...,d, hence has max(0,floor((b-a)/2)+1)*max(0,d-c+1) members if its parameter guard holds. The checker establishes every box's range, width <2f (injectivity), pairwise disjointness and union equality with R. For midpoint domains divide the resulting size of R by 3h to count one least-period block. See tail_count_agent60.py for every box, with no inference from sampled cardinalities.

For all variable domains an exact, nonrecursive formula for Q is the finite sum of normalized integer-set cardinalities

    Q = sum over p0=0,1 of # { (j,u,r) in S_p0(f,h,x) :
      j>=0, (j,2u+p0,r) <=lex (j*,q*,r*) },

where S_p0 is exactly the affine row union in the existence proof (with its normalized domain), and (j*,q*,r*) is the normalized last-mismatch triple obtained from the table by replacing q,v with q+floor(v/f), v mod f. This is a finite affine-lattice counting expression in the three input parameters, not a recurrence or a search for a periodic prefix. classify_agent60.py evaluates this formula with exact isl_set_count_val. No claim is made that this counting implementation has bit-polynomial runtime.

## Fixed-small families

In each row, let the parameter h satisfy the displayed lower bound. Then p=m, t=j*m+a*h+b+1, K=k1*h+k0, Q=q1*h+q0.

| f | g | min h | m | (j,a,b) | (k1,k0) | (q1,q0) |
|---:|---|---:|---|---|---|---|
|1|2h|4|8h+3|(0,4,3)|(2,3)|(1,3)|
|2|4h|4|12h-3|(2,0,9)|(3,0)|(5,6)|
|2|4h+1|2|12h+3|(0,8,2)|(4,1)|(2,3)|
|2|4h+2|2|12h+9|(0,8,6)|(4,3)|(2,4)|
|2|4h+3|3|12h+7|(2,0,7)|(3,3)|(5,11)|
|3|6h|5|24h|(2,12,6)|(4,4)|(10,9)|
|3|6h+1|3|24h+3|(1,18,-6)|(6,3)|(9,5)|
|3|6h+3|2|18h+8|(0,12,3)|(5,3)|(3,2)|
|3|6h+4|3|18h+10|(2,0,10)|(4,4)|(7,13)|
|3|6h+5|2|18h+12|(2,0,11)|(3,5)|(6,13)|
|4|8h|6|32h+1|(5,16,-40)|(6,5)|(32,8)|

Each interval bound, disjointness inequality, and prefix truncation used to count K,Q is an affine inequality on h>=H. The checker verifies both endpoint and slope inequalities, then adds exact coefficients. For f=1 and odd g>=3, S={1} union odd integers >=g, so p=2,K=1,t=Q=0 at g=3, and t=g-1,Q=1 otherwise.

For all 26 finite exceptions the existence proof pins p,t in its EXCEPTIONS array and the minima checker proves them least, then counts K,Q from the finite characteristic prefix. Thus every seed pair is covered by one of the formulas; the classifier selects the proved domain.

## Exact reproduction

All code uses Python 3 and exact libisl as in complete-agent60.md. Run from sims/:

    python3 minimal_periods_agent60.py
    python3 tail_count_agent60.py
    python3 classify_agent60.py 5 21

The first two programs certify all 24 variable-domain subcases, eleven fixed affine families, and 26 finite exceptions as applicable. All exact identities passed on the local runtime. The last program reports (p,t,K,Q) for the requested seed pair; it is a consumer of the proved formulas, not the proof by itself.

Companion source pins:
- classification_cases_agent60.py: 87a272fcfbba5738a7df61850992f61550f1333e
- minimal_periods_agent60.py: 0e7ac9b342c8915116e9f60d42f8c48a48c7f596
- tail_count_agent60.py: 6133af73e6461ff55ec85bd57570132e7a4c70c0
- classify_agent60.py: da19a60de36ffb757c5e5da1a07029dd059b5192

**Limitations:** The complete existence candidate is an essential dependency. No claim of independently verified status is made. Full comparison with the source's printed period/preperiod expressions remains a separate priority task; this is not counted as another original solution.
