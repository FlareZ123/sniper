# Actual repair-conflict tilt: coefficient 4756/5117

Agent 111, 2026-12-15, issue #5124. Author-level exact computer-assisted partial theorem. Independent review and external priority are pending. This is not a solution of Archdeacon's unrestricted conjecture.

## Result

Let p,e,o be the planar, even nonplanar and odd quartet counts of an arbitrary rotation system, N=binom(n,4), and h=H(n)/N. For every n>=17,
\[
\frac{\operatorname{np}(R)}{N}
\ge \frac{25-300/119+(20/3)h-40/(n-4)}{215/3}.
\]
In particular
\[
\operatorname{np}(R)\ge (4756/5117-o(1))H(n),
\qquad 4756/5117=0.9294508501074848\ldots.
\]
This strictly improves A118's 4586/4947. It uses A118's instancewise parity-switch/root repair, rather than only its worst-case odd coefficient, together with a new exact tilted enumeration. No finite planar cap or A80's numerical census is a dependency; A80's local statistic and exact gluing implementation are reused.

## 1. Local statistics and transfer

Use the adjusted-sign convention from the dossier. For a five-set Y, let p(Y),o(Y) count planar and odd quartets. For each of its ten triples T, with outsiders x,y, let s_x,s_y be their cyclic orientations of the *same* ordered T. Define c(Y)=10-3p(Y) minus the sum of s_x s_y over pairs for which both T+x,T+y are even. This is exactly A80's integer cost. Define ell(Y) to be the sum of s_x s_y over pairs for which both are odd.

Define k(Y)=0 unless o(Y)=2. When o(Y)=2, the two odd quartets have common triple T, and two distinct outsiders x,y. Of the three even quartets, count those that are planar or whose crossing is the central pairing xy | (the two vertices from T). In adjusted signs this is exactly equality of the signs at x,y. All these statistics are invariant under relabelling and simultaneous reversal; orientation products use the same order of the common triple.

Write c,K,E for the sums of c(Y),k(Y),ell(Y) over all five-sets. The two independent triple square identities give
\[
c\le 10\binom n5-3(n-4)p+2(N-o),\qquad E\ge -2o.
\]
Indeed for each T the square of the sum of outsider orientation signs restricted to even (respectively odd) quartets is nonnegative; each relevant quartet contributes four squared unit flags. Thus for x=p/N,z=o/N,y=c/binom(n,5),b=K/binom(n,5),d=E/binom(n,5),
\[
y\le10-15x+10(1-z)/(n-4),\quad d\ge-10z/(n-4).
\]

A118's oriented-edge repair theorem, equation (2) and root averaging (3) in [the proof](oriented-edge-root-agent118.md), supplies
\[
H(n)\le e+3o/2+K/n.
\]
Its dependencies are A118's [parity-switch realization](parity-switch-repair-agent118.md) and Schaefer--Stefankovic's independent odd crossing theorem (arXiv:2611.21516v1). Hence
\[
h\le 1-x+\tfrac12 z+\tfrac{n-4}{5n}b\le1-x+\tfrac12 z+\tfrac15 b.
\]
Unlike replacing b by its worst-case multiple of z, retain b in the local score.

For a rotation system on m vertices define the integer
\[
G_m=12c-4K-2E-(m-4)(3p+2o).
\]
We prove below that every 17-system has G_17 >= -46800. Averaging over all 17-subsets gives
\[
4y-\tfrac43 b-\tfrac23 d-5x-\tfrac{10}{3}z\ge-300/119.
\]
Every local five- or four-set has its uniform restriction density, and (17-4)binom(17,4)/binom(17,5)=5. Combining the two moment bounds,
\[
65x+\tfrac{10}{3}z+\tfrac43 b
 \le40+300/119+[40(1-z)+(20/3)z]/(n-4)
 \le40+300/119+40/(n-4).
\]
The two repair penalties on the left equal (20/3)(z/2+b/5), which is at least (20/3)(h+x-1). Rearrangement proves the stated finite inequality. Taking h->3/8 proves the rational asymptotic coefficient.

## 2. Exact finite inequality

The new score retains the deletion identity
\[
\sum_v G_{m-1}(R-v)=(m-5)G_m(R).
\]
A five-set survives m-5 deletions and each quartet survives m-4. If the preceding complete family contains all systems of integer score <=q and minimum l, every omitted parent has score >=q+1. A system with at most one retained deletion therefore has deletion sum >= l+(m-1)(q+1). For next cutoff r, the strict inequality (m-5)r<l+(m-1)(q+1) implies two retained deletions. The cuts below use only the integer grid, not a speculative spectral gap.

| m | Inclusive cut | Minimum (or lower floor when empty) | Classes |
|---:|---:|---:|---:|
|6|-7|-138|48|
|7|-90|-483|397|
|8|-371|-592|102|
|9|-889|-1134|169|
|10|-1826|-2160|249|
|11|-3403|-3900|420|
|12|-5904|-6432|401|
|13|-9659|-10200|194|
|14|-15084|-15660|69|
|15|-22683|-23100|16|
|16|-33031|-33120|1|
|17|-46801|>=-46800|0|

The seed directly covers all 24^5=7,962,624 normalized six-systems (row 0 fixed by relabelling). The final stage covers 30 aligned parent pairs and 430 gap blocks, retaining none. All strict inequalities and full-output SHA-256 digests are recorded in the replay script. In particular the last strict cut is 12*(-46801)<-33120+16*(-33030). Thus G_17>=-46800 universally.

## 3. Exact engine and completeness of modified pruning

The [replay](../sims/ArchdeaconRepairTilt111.py) decodes the existing pinned A80 C++17 engine, verifies its source SHA256, then applies explicit literal transformations to obtain the modified engine with its own SHA256. The 7776-entry five-system table now stores the signed integer local cost W(Y)=12c(Y)-4k(Y)-2ell(Y), rather than c(Y). It checks the parity identity o(Y) in {0,2,4} and the local A118 inequality 4k+2ell<=5o(Y) on every key. The field called c in the transformed C++ profile stores the **sum of W**, not the original c. The original enumeration of normalized cyclic systems and A80's canonical alignment by common deletion are unchanged.

For completeness: choose any two low deletions of a putative counterexample. Align their common restriction by all relabellings and simultaneous reversal; the two rooted parents differ only by a relative automorphism of that common restriction. The grouping enumerates all such automorphisms, and the two special vertices can be exchanged. Each common row has its two insertion gaps prescribed by the parents; unequal gaps force the order, equal gaps allow precisely two choices. Each special row has every cyclic insertion gap enumerated. Thus every full extension occurs up to relabelling/reversal.

Let a=m-2 be the common order, scale=m-4, and base the contribution fixed by the parent union (inclusion-exclusion of their W,p,o totals). Missing quartets consist of the two special vertices and a common pair; missing five-sets consist of them and a common triple. The score is base + sum of W on missing five-sets minus scale times the missing quartet rewards (3 for planar, 2 for odd, 0 otherwise). Since W may be negative, the first cheap lower bound is corrected to
base + min(0,min_Y W(Y))*binom(a,3) - scale*max(3,2)*binom(a,2).
No old nonnegativity assumption is used.

Multiplying the score by scale, each missing five-set contributes scale*(W minus the rewards of its three missing quartets), since every missing quartet is in scale missing five-sets. The joint local minima over all compatible literal five-system keys are valid lower bounds independently of other factors. The next refinements fix common-row bits, then each special-row gap pair, and sum independent minima by gap rectangles. No minimum is substituted for an exact retained score. Once gaps are fixed, exact missing quartet and five-set contributions depend on at most two and three Boolean coincident-gap choices respectively. Their Mobius transforms and the subset zeta transform evaluate the score on every possible assignment. Every retained extension is checked against its two literal restrictions and its full recomputed profile. Only integer comparisons are used; the recorded order <=17 scores and intermediate scaled sums are far within signed 32-bit range.

The signed local table and corrected crude bound are the modifications to the existing complete engine. The exact proof of the underlying gluing algorithm is in [A80's note](odd-penalized-tilt-agent80.md); no previously computed low family is assumed. The seed, all eleven gluing stages, and all output hashes were computed locally.

## 4. Scope and reproducibility

Run the Python replay from any directory with Python 3 and g++ available. It uses the repository-local encoded A80 source, assertions enabled, and no external solver. [Lean scalar certificate](../sims/ArchdeaconRepairTilt111.lean) checks every strict cut, the scaled linear transfer, finite-error inequality and exact rational improvement, using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The two arithmetic declarations using omega report only propext and Quot.sound; the other two are axiom-free. The cyclic enumeration, orientation statistics and external repair theorem are not end-to-end Lean-formalized.

This establishes a stronger unrestricted lower bound subject to the explicitly identified analytic dependencies and exact census, not coefficient one. Next: use the mixed even/odd flag moment with a PSD 2-by-2 matrix and the actual repair cost to increase the odd-penalty ratio; this changes the finite search objective rather than rerunning the earlier fixed-moment SDP. Independent nonauthor review requested.
