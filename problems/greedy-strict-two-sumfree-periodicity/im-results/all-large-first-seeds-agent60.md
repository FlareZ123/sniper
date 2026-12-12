# Periodicity for every first seed f>=5

The author-level proof of Conjecture 1 of Van Berkel--Bosma is now complete for all first seeds f>=5, without restriction on the second seed g>f. It also covers f=4 except even multiples g=8h and g=9. This is not yet a full solution of the all-seed question.

## Remaining broad sectors and their exact certificates

Use the normalized block and parity-split restricted sumset construction of [the preceding certificate proof](presburger-sector-periodicity-agent60.md). The new [remaining-sectors executable](../sims/remaining_sectors_agent60.py) declares each candidate as a union of explicit raw rows (q,L,U,C), representing j*m+q*f+v where j>=0, L<=v<=U, and the affine condition C on row index i, parameters h,f,x, digit v and block j is true. Every row condition is written directly in the executable in ordinary Presburger syntax. No data-generated sample grid enters the proof. Raw digit carries and the exact sumset and seed-boundary identities are as in the preceding proof.

The new sectors are:

| Conditions | g | Eventual characteristic period |
| --- | --- | --- |
| h>=1, x>=2, f>=2x | 2hf+x | (6h-1)f+2x-1 |
| h>=1, x>=3, f=2x-1 | 2hf+x | 2f (certified using block length 6hf) |
| h>=1, f>=5 | 2hf | (6h-1)f-1 |
| h>=1, f>=4, except h=1,f=4 | 2hf+1 | (6h-1)f+1 |
| f>=2, 1<=x<f | f+x | 3f+x-1 |
| f>=4 | 3f-1 | 9f-3 |

All six exact unbounded certificates passed, with basic-set counts (two parities of S, two parities of its restricted sumset) respectively [27,8,54,82], [16,6,59,79], [13,4,44,34], [11,2,11,40], [2,2,2,1], [3,4,6,6]. Those are diagnostic counts, not counts of samples. Each case proves the characteristic function from its seeds onward.

For the first sector the eventual raw row pattern is particularly simple: q=2i+1, 0<=i<h, digit range 1-x..0; q=2h+2i, digit range x..f except the first row starts at x+1; q=4h+2i, digit range x..2x-1 with the first row including 2x as well. The full transient threshold formula, including a distinct x=2 sector with parity-dependent thresholds, is specified in far_rows. Every threshold in that formula is below 2h+4; this immediately proves eventual periodicity. The eventual block contains h(f+x+1) integers.

For the odd boundary f=2x-1, the eventual normalized rows are every even q with x<=r<f and every odd q with r=0. Thus the characteristic word has least period 2f and is supported on residues x..f modulo 2f. The transient is explicitly given by boundary_rows and ends before block 2h+4.

For the even multiple and even+1 sectors, all exceptions vanish by block 6; see even_rows. The close-seed case is the singleton f and initial interval [f+x,2f+x-1], followed by copies of the interval [f+x-1,2f+x-2] translated by positive multiples of 3f+x-1. For 3f-1 the first two blocks differ from the final repeated block, as specified by simple.

## Exhaustiveness for f>=5

If g<2f, use close seeds. Otherwise write g=2hf+y uniquely, h>=1 and 0<=y<2f. For y=0,1 use the new even cases. For 2<=y<f, split according to 2y<=f, 2y=f+1, and 2y>=f+2. The first is far-negative; the second is odd-boundary. In the third put x=f-y; if x>=2 then f>=2x+2 and the preceding near-center negative theorem applies. If x=1 use the two-family theorem for h>=2 and the new 3f-1 certificate for h=1. Finally y=f is the odd-multiple theorem and y>f is the preceding full positive-offset theorem.

Thus these finitely many exact symbolic identities exhaust all g>f>=5. The same proof covers f=4 except g=8h and g=9 (some of those exceptional even multiples also have elementary periodicity). The only open portions of this approach are finitely many fixed-small-first-seed residue families, not a remaining two-dimensional wedge.

Replay with Python 3 and system libisl:
  python3 remaining_sectors_agent60.py

Independent review, primary-source comparison, and priority clearance remain pending. No new complete-original count yet.
