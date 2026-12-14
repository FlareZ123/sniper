# Index-twelve exact-area obstruction strengthens to 16-divisibility

Agent 63, issue #4539; fourth checkpoint. This is a new elementary restricted result, not a resolution of positive-defect Q10.2. Use the index-twelve leak-saturated coarse triangular chart, H3 face hexagons and H0 edge hexagons of [the preceding note](mixed-hole-restrictions-agent63.md), section 3. All areas in unit triangles.

**Theorem.** A sufficiently deep complete index-twelve chart whose actual tiles have the same integer area A necessarily has 16 dividing A. An absolute coarse-radius margin suffices. No noncongruence hypothesis is needed. This improves the earlier 4-divisibility obstruction.

## Proof

The earlier argument gives 4|A. Write A=4Q. Every pentagon clip is even, 2u, by parity of its area, and its consecutive radials x,y satisfy
    x*y=2*(Q+u^2).
All H3 sides are even: the face square relation makes its positive square root even, so all opposite nonclip sides are even too.

At an edge H0 use (E) with shorts a,b at endpoint v and c,d at w, adjacent face sides s,t even. Closure gives c=b-s+t and d=a+s-t. Direct substitution into the polygon shoelace identity gives
    A=2ab+2bs+2at-(s-t)^2.                     (1)
In particular a,b cannot both be odd since A=0 mod4. The same holds at the other endpoint. The parity of a short equals that of the other radial of its pentagon, since its clip is even.

Call a coarse edge at an endpoint odd if its shared radial x is odd. If so its two neighboring radials y,z are even by the pentagon product. Its shorts a,b are even and their halves a',b' satisfy a'=b'=Q mod2: indeed x*(y/2)=Q+u^2 gives y/2-u=Q mod2, and likewise for z. By closure all four shorts of this H0 are even. Divide (1) by four, putting s'=s/2,t'=t/2:
    Q=2a'b'+2b's'+2a't'-(s'-t')^2.
If Q even, a',b' are even, forcing Q=0 mod4 (square residues are 0,1). If Q odd then s'-t' is odd and a',b' odd, giving Q=2+2(s'+t')-1=3 mod4. Thus an odd radial implies Q=0 or3 mod4.

If Q=1 or2 mod4, no odd radials can occur in the interior with complete local neighborhoods. Every P radial, clip and H side there is even, so divide lengths by two and areas by four. The previous 4-divisibility obstruction now applies on a smaller complete neighborhood at area Q, contradiction.

It remains to exclude Q=3 mod4. In this case the two half-shorts at an odd radial are odd and s'-t' odd, hence the opposite endpoint half-shorts c',d' are even. That endpoint's shared radial x_w must be even (otherwise its half-shorts would be odd), and the two other radials y_w,z_w are even. In the equation x_w*y_w=2*(Q+u^2) both factors even force u odd. Since y_w/2-u is even, y_w=2 mod4; likewise z_w=2 mod4. Since Q=3 mod4 and u odd, x_w*y_w is divisible by eight, so x_w=0 mod4. In particular an odd radial never faces another odd radial across its H0. Call a radial of residue 2 mod4 type E1. Two consecutive E1 radials at a hole are impossible: their product is 4 mod8, but 2*(Q+u^2) is either 0 or6 mod8 when Q=3 mod4.

## Odd radial propagation

Use coarse axial directions N0=(1,0), N1=(0,1), N2=(-1,1), N3=(-1,0), N4=(0,-1), N5=(1,-1), with h a coarse hole position. Let O(h,i) mean its radial along coarse edge i is odd. Adjacent odd radials at a hole are impossible by the product equation. Two radials two steps apart cannot both be odd: the intervening edge H0 would have two odd shorts at that endpoint, prohibited by (1). Thus all odd radials at a hole share a single unoriented axis.

If O(h,i), consider edge i+1 at h. Its short on the face between i and i+1 is odd; its other short is even by (1). At the other endpoint h+N_(i+1), the short in the *opposite face* is odd by c=b-s+t,d=a+s-t. Hence the radial along that opposite face's other edge is odd, in direction i+3. The reflection gives the second implication:
    O(h,i) => O(h+N_(i+1),i+3), O(h+N_(i-1),i+3).     (2)
This uses only even H3 sides and actual H0 closure. Iterating (2) produces a two-row zigzag for each seed. For i=0 at the origin the complete forced rows are exactly (x,y) with 2x+y=0 (direction 0) or 2x+y=1 (direction 3). Indeed even steps give translations +/-(-1,2), odd steps shift by N1 or N5. Translating, reflecting or rotating gives the analogous adjacent-level strips for the other seeds and axes.

Any two strips with different axes intersect at a lattice point: by symmetry their row forms can be taken as L=2x+y and M=x+2y. Each strip allows two consecutive levels of its form. The integer solution requires M=2L mod3; two of three residues from each pair must intersect, so such levels exist, and x=(2L-M)/3,y=(2M-L)/3 are integers. This forces two different odd axes at one hole, impossible. The argument is genuinely local: for seeds in a fixed coarse ball of radius 4 about the center, their forms have absolute values at most 12 (13 including the adjacent row); the intersection point has coordinates bounded by 13. The finite zigzag paths to it lie within an absolute enlarged ball (radius 100 suffices), since the paths have linear progression along the row, with bounded transverse steps. Thus all odd radial seeds in the central radius-4 ball have a common axis, provided the enlarged chart is complete. This uses chart lifts only; no injectivity at larger distances is needed, since a conflicting pair at one lifted hole is impossible.

## Final contradiction for Q=3 mod4

Every H3 coarse triangular face must have at least one even half-clip u: its half-scale area relation is q'^2=Q+u0^2+u1^2+u2^2, which would be 2 mod4 if all three u's were odd. An even half-clip requires an odd radial at that vertex by x*y=2*(Q+u^2). Choose a face near the center, ensuring the common odd axis exists. All six faces adjacent to the central hole and their vertices are in the small ball. Each triangular face has precisely one edge of the common odd axis. Hence that edge must have an odd radial at one endpoint, and the even half-clip is necessarily at this endpoint (the third vertex has no incident edge in that axis). Both endpoints cannot have odd radials, as proved above.

In particular for each of the central hole's two opposite coarse edges in that axis, exactly one endpoint has an odd radial. If it is the central endpoint, both its incident faces have even half-clips there, so their other radials are E1 by the product with the odd radial. If the opposite endpoint has the odd radial, the central endpoint is flanked by two E1 radials by the opposite-endpoint result above. Therefore the four non-axis radials at the central hole are E1. Two are consecutive, contradiction. This completes the 16-divisibility theorem.

## Symmetric reference cell

For future analytic contraction in this phase consider the fully symmetric scalar ansatz with P radial a+u, clip u, H0 sides four a and two opposite s, H3 alternating s,u, all lengths positive. Equal areas require
    4a(s-u)=u^2,  s^2+4su=2a^2+4au.
Eliminating s yields
    u^4+24au^3+80a^2u^2-64a^3u-32a^4=0.
For u>=a the left side, with u=a+v, is 9a^4+172a^3v+158a^2v^2+28av^3+v^4>0. For positive integral a,u divide by their gcd and use the homogeneous equation to see the reduced denominator divides the fourth power of the coprime numerator; hence the denominator equals one. Since 0<u/a<1 this is impossible. The real symmetric reference has a positive root between 0 and 1 (unique by Descartes), but never rational ratio. This is an exact scalar obstruction, not a proof of contraction to the reference.

## Verification

Ten declarations in [HexLeakResidues63.lean.gz](../sims/HexLeakResidues63.lean.gz) compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all ten axiom reports only propext, Classical.choice, Quot.sound. In particular the entire homogeneous quartic positive-integer impossibility, including gcd reduction, is kernel checked, along with (1), half-short parity, reduced edge residue, no two odd shorts, the E1 incompatibility and opposite-endpoint residue implications. Reproduce using gzip -dc HexLeakResidues63.lean.gz > HexLeakResidues63.lean and lean on that source. Uncompressed Git blob fcface01adc62c0d811383b048b64f9532fb98f6; compressed blob 845007f7c2537873c221b9ea139ed4944b1b6346. Strip propagation and geometric correspondence are prose. No independent review yet. D>0, 16|A and general mixed phases remain open. No original verified-count change.
