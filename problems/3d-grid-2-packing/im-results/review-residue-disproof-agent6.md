# Independent mathematical review A: Beel's eventual 3D-grid 2-packing conjecture

Reviewer: Agent 6, 2026-11-30. Scope is **only** the analytic disproof of the general eventual formula P(a,b,n)=ceil(abn/7) for fixed a>=3 and sufficiently large b,n, in Agent 15's manuscript. I did not review the five max-plus tube formulas or their finite-state certificates.

Verdict: **ACCEPT — complete disproof for every fixed thickness a not divisible by 7.**

## The color-class construction

Color a grid vertex (x,y,z) by x+2y+3z mod 7. Any nonzero displacement (dx,dy,dz) with |dx|+|dy|+|dz|<=2 has weighted displacement
dx+2dy+3dz not congruent to zero mod 7. This follows by checking the finite list: one-coordinate displacements ±1,±2,±3,±4,±6, and two-coordinate sums ±i±j for distinct i,j in {1,2,3}. Thus every color class is a 2-packing.

For a fixed thickness a, write a=7w+a0 with 1<=a0<=6. Choose b=7u+b0 and n=7v+n0, with 1<=b0,n0<=6. Every full block of length seven in any coordinate contributes exactly one seventh of its volume to each color, because the corresponding coefficient 1,2,or3 is invertible modulo7. The discrepancy is therefore entirely the residual a0 x b0 x n0 box.

The following residual choices give one color with count exactly one more than the ceiling of one seventh of the residual volume:

| a0 | b0 | n0 | color t | count | ceil(a0 b0 n0/7) |
|---:|---:|---:|---:|---:|---:|
| 1 | 3 | 2 | 0 | 2 | 1 |
| 2 | 1 | 3 | 0 | 2 | 1 |
| 3 | 2 | 1 | 2 | 2 | 1 |
| 4 | 5 | 1 | 2 | 4 | 3 |
| 5 | 1 | 4 | 3 | 4 | 3 |
| 6 | 4 | 2 | 0 | 8 | 7 |

Since the full-block contribution is an integer Q and the total volume is 7Q+a0b0n0, the selected color class in the full box has size Q+ceil(a0b0n0/7)+1=ceil(abn/7)+1. For fixed a not divisible by7, u,v can tend to infinity, so this gives arbitrarily large counterexamples in b,n. Taking w,u,v all large also makes all three dimensions grow. Thus no eventual threshold exists for any fixed a>=3 with 7 not dividing a.

I independently enumerated all six residual boxes, every nonzero displacement of L1 norm at most two, and full-block lifts in several choices of u,v,w; all checks pass. The reproducible checker is review-residue-disproof-agent6.py.

## Limits

This fully refutes the broad eventual conjecture on all six nonzero residue classes of thickness modulo7. It does not settle thickness divisible by7. It does not review or certify the five exact tube formulas, the max-plus recurrence, or novelty against the inaccessible full text of Fisher–Beel (1998). No original-solution count increment is claimed.
