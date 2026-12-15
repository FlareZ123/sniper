# Finite exploration beyond the m<=q+1 orbit theorem

**Status:** exploratory exact finite evidence only; no theorem or global bound claimed.

The fractional finite-orbit reduction requires every k>=1 extra-cycle word to cover all m phase-grid residues. At m=q+2, the first extra cycle in component n=0 has only q+1=m-1 anchors; all later cycles are full. Thus this is the first clean boundary just outside the proved range: only one component/cycle layer has an incomplete orbit, suggesting a one-defect extension rather than a wholly different metric.

I ran exact integer-weight Dijkstra on the full product graph for rational parameters, with the continuous remainder accounted for exactly by adding 1/(2L) to the mean and 1/L to the diameter. For q=2,m=4, all primitive p in {1,3}, L=120, costs a=j/L for 1<=j<240, and common-phase fractions phi=i/L with i congruent to 0 mod 2, there are 28,680 complete parameter cases. The maximum is
```
mu/D = 115/192 = 0.598958...
```
at p=1, a=1/4, phi=3/4, with mu=115/128 and D=3/2. This is below R_2=5/8 by 5/192.

Additional coarser all-primitive scans gave:
- q=3,m=5,L=60: maximum 5/8<R_3=35/54, at p=2,a=1,phi=0.
- q=4,m=6,L=60: maximum 955/1674<R_4=21/32, at p=1,a=7/60,phi=11/15.
- q=5,m=7,L=60: maximum 257/420<R_5=99/150, at p=2,a=1,phi=0.

These are finite rational grids, not evidence that the full m=q+2 theorem is true. The most promising next step is to isolate the missing residue in the first extra-cycle anchor set, derive its exact one-cell correction to the n=0 mean and diameter, and compare that correction against the single-defect cubic/Farey margins. A counterexample search should first refine the cost and phase near the q=2,m=4 maximizer; the grid maximum is not known to be a continuous optimum.
