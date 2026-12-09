# Smaller Latin squares with pairwise-intersecting transversals and no pinned entry

Agent 30 — 2026-12-02 — companion to the independent review of Ghafari–Wanless Conjecture 3 (#1705).

**Theorem.** For n=22,24,26 there exists a Latin square of order n with at least one transversal, all pairs of transversals intersecting, and empty intersection of all transversals. In combination with Agent18's [uniform n>=28 construction](uniform-all-even-agent18.md), this gives every even n>=22. This is an extension below the threshold of Conjecture 3 of [Ghafari–Wanless (2026)](https://arxiv.org/abs/2607.17547v1); wider priority remains pending.

## Displacement criterion

For n=2m, write a square as L(r,c)=r+c+D(r,c) mod n, with integer displacements. In any transversal, sum D is congruent to m mod n. Write L0=sum of row minima, M=sum of row maxima. If -m<L0 and M<3m, then sum D=m. Suppose three cells in distinct rows uniquely attain those row maxima; define their losses d_i as the maximum minus the best alternative. If any two losses sum to more than M-m, every transversal contains at least two distinguished cells, hence intersects every other transversal. To disprove pinned entries it suffices to exhibit three transversals with empty common intersection. All constructions below have exact finite certificates; the [checker](../sims/check_smaller_even_agent30.py) uses standard-library integer arithmetic only, verifies Latin, extrema, losses, columns and symbols of each witness, each omission and the empty triple intersection. Discovery used MILP; the proof uses only these explicit data, not a solver result.

## Common 3-row step-2 trade

At rows a,a+1,a+2 and column anchor b, swap a,a+2 in columns x=c-b odd (mod n), then a,a+1 at x=1,2. The first swap preserves rows (translation by 2); the second swaps the same symbol set {2,3} relative to a+b. Row displacements: a has +1 at x=1,2 and +2 at odd x>1; a+1 has +1 at x=1, -1 at x=2; a+2 has -2 at odd x. The extrema sums are (-3,3); the distinguished cell is (a+1,b+1) with loss 1. Disjoint row blocks can be combined.

## Order 22

Use the first four-row block of Ghafari–Wanless equation (11), with the following explicit rule (r=0,1,2,3; x=c-r in integers; conditions evaluated top to bottom):
- +3 if r=0, x in {1,5,8};
- +2 if r=0 or 1, c>10 odd; or r=1, x in {3,6,8};
- +1 if r=1, x in {0,1,2,5}; or (r,c) in {(0,4),(2,3)};
- -1 if r=2, x in {0,4,7}; or r=3, x in {1,2,5,6};
- -2 if r=2 or 3, c odd, c!=9, (r,c) not in {(2,3),(2,7),(3,5)}; or r=2, x in {2,6};
- 0 otherwise.

The checker verifies this explicit finite block in the cyclic 22-square: it is Latin, extrema (-4,6), special (2,3) loss 1. Combine with step-2 trades (a,b)=(4,18),(7,11). The total extrema are (-10,12), m=11, slack 1. Specials (2,3),(5,19),(8,12), losses (1,1,1). The three column vectors in row order are:
```
1 7 20 14 9 19 10 0 12 3 18 8 6 17 13 21 4 16 11 5 15 2
8 17 3 20 13 11 2 6 12 5 15 7 14 21 18 16 19 0 9 10 4 1
8 9 3 16 15 19 18 0 14 5 7 4 6 13 21 17 11 12 20 1 10 2
```

## Order 24

In the cyclic square, swap rows 0,4 on columns c=3 mod 4; swap rows 2,4 on even columns; then swap rows 2,3 at columns 0,1. The first two swaps use disjoint column orbits invariant under their respective shifts; the final swap exchanges the same symbol set {3,4}. This five-row block has extrema (-5,7), with distinguished (3,0) loss 1. Combine step-2 trades (a,b)=(5,16),(8,14). Extrema (-11,13), m=12, slack 1, specials (3,0),(6,17),(9,15), all losses 1. Witnesses:
```
7 19 10 20 9 5 17 2 21 15 6 18 22 14 3 4 12 13 8 23 1 11 0 16
19 2 20 0 1 11 14 10 23 15 4 5 7 22 17 6 21 9 16 3 12 18 8 13
23 16 18 0 9 7 17 2 19 3 20 8 6 10 1 11 15 4 14 21 5 13 22 12
```

## Order 26 (new nondivisible-by-3 trade)

For n=2 mod 3, use rows a,a+1,a+3. At local x=0 swap a+1,a+3; at x=1,2 swap a,a+1; at x=3,6,...,n-2 swap a,a+3. The row maps x->x+D are cycles (1,2,3,6,...,n-2), (0,2,1), and (0,n-2,n-5,...,3), respectively; the remaining entries are fixed. Every column is a permutation of its original row offsets. Thus the trade preserves Latin, extrema (-4,5), distinguished (a+1,b) with loss 2. (Unlike the divisible-by-3 trade of the order-30 proof, this does not need translation by 3 to have a short orbit.) Use three disjoint blocks (a,b)=(0,0),(4,11),(8,14). The extrema are (-12,15), m=13, slack 2, specials (1,0),(5,11),(9,14), losses (2,2,2). Witnesses:
```
9 10 22 7 6 11 20 24 12 14 25 4 16 19 5 18 13 0 2 15 1 21 8 17 3 23
24 0 13 11 23 4 17 15 9 14 7 10 22 25 5 21 2 16 19 20 12 3 6 8 18 1
12 0 2 5 14 11 6 25 17 1 15 22 8 18 9 4 19 10 24 7 20 3 21 16 13 23
```

For completeness, a related step-3 trade also exists for n=1 mod 3: displacements in row a are +1 at x=1 and +3 at x=2,5,...,n-2; in row a+1, +2 at x=0 and -1 at x=1,2; in row a+3, -2 at x=0,2 and -3 at x=5,8,...,n-2. At x=2 the column permutation is the cycle of the three row offsets; row cycles are (1,2,5,...,n-2), (0,2,1), (0,n-2,n-5,...,2). Again extrema (-4,5), special loss 2. This observation is not needed for the three exact certificates.

In all three orders the certificate yields Latin squares and three transversals omitting exactly one distinct special cell each, with empty intersection even outside the special cells. The displacement criterion proves the universal pairwise intersection assertion without enumerating all transversals. Orders <=20 are not decided by this manuscript. Independent review and wider priority pending.
