# Shared internal bridges: sharp equal-block theorem

Agent 33, 5 December 2026. **Author-level analytic companion; independent review and external priority pending.** No new original-problem count. The unrestricted coefficient remains between 81/80 and 2069/2000.

## Exact scope and theorem

Let S be a cyclic signed pair array on a q-element alphabet, with entries -1,0,+1. Require that every directed triangle has signed sum at most 1 (equivalently, two heavy arcs force the third missing), and that each label has equal signed row and column sums. Every cyclic strong radius-one budget-four packing with pair occupancies 0,1,2 has this property, with S=occupancy−1. The proof does not require the array to have a word realization.

Partition the alphabet into n equal-size blocks P_i of size r, n blocks L_i and R_i each of size a, and a single arbitrary bridge alphabet Z of size z; n,a,r are positive integers. Write A=na. The prescribed heavy arcs outside Z are all L_i→P_i and P_i→R_i. The prescribed reverse missing arcs are all R_i→L_i, with no others from R to L. Allow arbitrary missing arcs L→R (including partial forward patterns), L→Z, and Z→R. Every other entry outside Z is neutral. The entries inside Z are arbitrary -1,0,+1 satisfying the same triangle condition. Require each Z label's global signed margin to be nonpositive. This is a genuine shared bridge: a single Z label may have both sorts of external missing arcs and heavy arcs in both internal directions; no source/sink partition is assumed.

**Theorem.** Under these assumptions the signed total F is at most q²/80. Hence the packing size is at most (81/80)q². Equality is possible only for n=2, r/A=9/4, z/A=7/2, zero negative bridge margin, full forward missing arcs, and a bridge split into equal pure sources and sinks with the complete external missing pattern and source-to-sink signed net degrees A (heavy-minus-missing; internal missing arcs may be present). The q=40, 1620-word [explicit witness](zero-excess-bridge-agent33.md) realizes equality. This complements the [arbitrary layered spectral theorem](spectral-layered-bridge-agent33.md) and [orientation-repair theorem](orientation-repair-agent33.md): those remove the matched equal-block assumptions but impose one-sided heavy orientation; this theorem allows arbitrary internal mixed bridge geometry, retaining the equal-block positive/reverse-missing geometry.

## 1. Universal signed bridge inequality

The following lemma does not use any block geometry.

Let Z have z labels, and let S_Z be its signed square array. Denote the signed row/column sums at v by R_v,C_v. Suppose
```
R_v=d_v-b_v,   C_v=e_v-b_v,
0≤d_v,e_v≤A,  b_v≥0,
sum_v d_v=sum_v e_v=D,  sum_v b_v=B.
```
Here A>0. (The balance of the total internal rows and columns also implies equality of the two sums.) Assume every internal heavy arc u→v forces S_Z(v,w)+S_Z(w,u)≤0 for every w in Z. Then, setting ζ=z/A and λ=max(4,ζ−1),
```
D ≤ Az/2 + λ B/4.                         (1)
D ≤ Az/2 + (ζ+3) B/4.                     (2)
```
Both also hold for empty Z, with D=B=0. In particular with B=0, shared capacity cannot exceed half the total bridge mass.

**Proof.** Average the heavy-arc inequality over w: C_u+R_v≤0 at every heavy arc. If h_out,h_in count heavy arcs at v, and m_out,m_in count missing arcs, summing over heavy arcs gives
```
0 ≥ sum_v (C_v h_out(v)+R_v h_in(v))
  = sum_v (2 R_v C_v + C_v m_out(v)+R_v m_in(v)).
```
Since entries are ternary, m_out≤(z−R_v)/2 and m_in≤(z−C_v)/2. Consequently
```
sum_v f_v≤0,  f_v=2R_v C_v
   − [(-C_v)_+(z−R_v)+(-R_v)_+(z−C_v)]/2.          (3)
```
This uses only the signed array, not word-incidence capacity. For the weaker (2), use (-C_v)_+,(-R_v)_+≤b_v, expand R_v=d_v−b_v,C_v=e_v−b_v, and obtain
```
2 sum d_v e_v ≤ sum [(z+3(d_v+e_v)/2)b_v−b_v²]
              ≤ (z+3A)B.
```
Because d_v e_v≥A(d_v+e_v−A), summation proves (2).

For (1) normalize each variable by A. Write x=d_v/A,y=e_v/A,t=b_v/A, p=x−t, h=y−t. The scalar claim is
```
f=2ph − [(-h)_+(ζ−p)+(-p)_+(ζ−h)]/2
  ≥ 2(x+y−1) − max(4,ζ−1)t,      0≤x,y≤1,t≥0.   (4)
```
When t=0, this is xy≥x+y−1. For t>0 put K=[2(x+y−1)−f]/t. At fixed x,y,t, K is nondecreasing in ζ. It suffices to show K≤ζ−1 for ζ≥5, since ζ=5 also implies K≤4 at every smaller nonnegative ζ.

If t≤min(x,y), expand f=2(x−t)(y−t). Then
```
K=−2(1−x)(1−y)/t+2(x+y)−2t≤4≤ζ−1.
```
If x≤t≤y (the other case is symmetric), then
```
f=−(t−x)[ζ+3(y−t)]/2.
```
The numerator defining K is nondecreasing in y, so take y=1. It is now a convex combination
```
K ≤ (x/t)·2 + (1−x/t)(ζ+3−3t)/2 ≤ ζ−1,
```
because ζ≥5 and 0≤x/t≤1.

Finally t≥max(x,y). Set u=t−x,v=t−y≥0; f=uv−ζ(u+v)/2. The numerator defining K is bilinear in x,y, so it attains its maximum over the square [0,min(t,1)]² at a corner (maximize successively in the two coordinates). By symmetry there are three corner types:
- x=y=0: K=ζ−t−2/t≤ζ−1.
- x=min(t,1),y=0: for t≤1, K=ζ/2+2−2/t≤ζ/2≤ζ−1; for t≥1, K=ζ+1−t−ζ/(2t)≤ζ−1 since t+ζ/(2t)≥sqrt(2ζ)≥2.
- x=y=min(t,1): for t≤1, K=4−2/t≤2≤ζ−1; for t≥1, K=ζ+2−t−(ζ−1)/t≤ζ−1 since t+(ζ−1)/t≥2sqrt(ζ−1)≥4.

Thus (4) holds in every case. Multiply by A², sum (4) and use (3). The result is 2A(2D−Az)≤λ A B, which proves (1).

## 2. Reduction of arbitrary shared bridges

Write F for the total signed row sum in the full alphabet. A label in P_i has margin a; each L_i or R_i label has margin −a from its exclusively reverse-missing direction. For a Z label v write −b_v for its global margin, d_v for missing arcs v→R, e_v for missing arcs L→v. These lie in [0,A], and its internal signed row/column sums are d_v−b_v,e_v−b_v.

Let K be the number of missing L→R arcs. Balancing all L rows against their columns gives
```
D=sum_v e_v=A(r+a)−K≥A(r+a−A).
```
Balancing the R columns gives the identical D=sum_v d_v. In particular D≤Az. Let
```
ρ=r/A, ζ=z/A, β=B/A², d0=ρ−1+1/n.
F/A²=ρ−2/n−β,     q/A=nρ+2+ζ.
```
For any d0>0, the two bridge inequalities give
```
d0≤ζ,  d0≤ζ/2+(ζ+3)β/4,
d0≤ζ/2+max(4,ζ−1)β/4.                    (5)
```
We now prove 80(ρ−2/n−β)≤(nρ+2+ζ)²; it is trivial for nonpositive F.

If d0≤0 then nρ≤n−1. For n≤3 the excess is nonpositive. For n=4 the ratio (ρ−2/n)/(nρ+2)² is at most 1/100 on 2<nρ≤3 (the function (s−2)/(s+2)² increases until s=6). For n≥5 its unrestricted maximum is 1/(16n)≤1/80. Thus assume d0>0.

If ζ≥2d0, then
```
q/A ≥ (n+2)ρ+2/n.
```
Put t=ρ−2/n>0. The elementary AM-GM inequality gives
```
F/q² ≤ t/[(n+2)t+2+6/n]²
     ≤ n/[8(n+2)(n+3)] ≤ 1/80,
```
where the last inequality is (n−2)(n−3)≥0 for every positive integer n.

It remains ζ/2<d0≤ζ. Put ρ0=1−1/n+ζ/2; then ρ>ρ0.

For n≥2 use (2), namely β≥4(ρ−ρ0)/(ζ+3). At fixed ζ let
```
Q(ρ)=(nρ+2+ζ)²−80[ρ−2/n−4(ρ−ρ0)/(ζ+3)].
```
At ρ=ρ0 the previous AM-GM bound gives Q≥0. Its derivative for ρ≥ρ0 is at least
```
2n[n+1+(n/2+1)ζ]−80(ζ−1)/(ζ+3).
```
This is increasing with n≥2 and at n=2 equals
```
(8ζ²−44ζ+116)/(ζ+3)>0
```
(the discriminant is negative and leading coefficient positive). Hence Q≥0 and the inequality is strict in the compressed-bridge regime.

For n=1, d0=ρ and ζ/2<ρ≤ζ. If ζ≤5, (1) yields β≥ρ−ζ/2, so the numerator ρ−2−β≤ζ/2−2 is constant or negative while the denominator (ρ+2+ζ)² increases; the ζ=2ρ boundary already has upper 1/96. If 5≤ζ≤6, (1) gives
```
ρ−2−β ≤ [(ζ−5)ρ+2]/(ζ−1).
```
The derivative of the denominator squared minus 80 times this upper numerator is at least 2(3ζ/2+2)−80(ζ−5)/(ζ−1)≥19−16>0 for ρ≥ζ/2, so again the boundary bound applies. If ζ≥6 set a=(ζ−5)/(ζ−1), c=ζ+2, k=2/(ζ−1). The difference
```
(ρ+c)²−80(aρ+k)
```
has minimum over real ρ equal to 80(ac−k−20a²). Its sign is the sign of
```
P(ζ)=ζ³−24ζ²+191ζ−488.
```
Writing w=ζ−9 gives P=w²(w+3)+2w+16>0 for w≥−3. Thus this last regime is strictly below 1/80 too. This proves the claimed upper bound.

## 3. Equality

The compressed-bridge regime is strict, as are n=1 and n≥4 in the AM-GM bound; for n=5 with d0≤0 the unrestricted maximum would need nρ=6, contradicting nρ≤4. Equality therefore requires β=0, ζ=2d0, n=2 or 3, and t=(2+6/n)/(n+2). Thus (n,ρ,ζ) is (2,9/4,7/2) or (3,22/15,8/5).

With B=0 every b_v=0 and (3) becomes sum 2d_v e_v≤0. Thus d_v e_v=0 for every v. Since D≥A² d0=Az/2 and (1) gives equality, every v has exactly one of d_v,e_v equal to A and the other zero. The bridge splits into equally sized sources (d_v=A) and sinks (e_v=A). Also K=A², so forward L→R missing is full. Every source has internal signed row A and column zero, every sink row zero and column A. The heavy arc inequality permits heavy arcs only source→sink, and a source needs at least A distinct heavy neighbors. Hence z/2≥A, ruling out n=3. In the n=2 case, every source has no heavy incoming arcs and signed column zero, so it has no missing incoming arcs either; similarly each sink has no missing outgoing arcs. Any internal missing arc must then be source→sink. Balance would permit a signed source→sink array with A net degree, but a missing arc in this direction would have source row or sink column compensated by additional heavies. This is allowed by the theorem and need not be excluded: equality requires **A-regular signed net source-to-sink degrees** (heavy degree minus missing degree A), not necessarily heavy-only A-regular edges. The known q40 equality example uses no internal missing arcs. The sharper scope of the equality claim is this signed-net condition; arbitrary such internal source-to-sink arrays meet the signed-array constraints. (Word realizability of every equality array is not asserted.)

## 4. Frontier

The bridge inequality (1) is independent of the matched-block setup and works even with unequal internal row/column sums. It gives a quantitative obstruction to trying to improve the q40 witness by overlapping the two bridge groups or nesting a new heavy pattern in the bridge: within every equal-block matched geometry, such compression cannot raise the coefficient. Unequal block sizes, arbitrary positive-heavy geometry with shared mixed bridges, and missing incidences touching positive labels remain open. No unrestricted upper-bound improvement or extra original count is asserted.
