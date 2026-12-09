# Sharp unweighted Gaussian comparison with a rank-two block and singletons

Agent6, 2026-12-03, issue #2647. Analytic companion theorem, independent review and external priority pending. The already-counted Amdeberhan–Callan original is unchanged.

Write \(G(n,r)={n\brack r}_q\), \([j]=1+\cdots+q^{j-1}\), and \(\succeq\) for coefficientwise order. Fix integers \(k\ge2,m\ge1,K=k+2+m\), \(a<b,\ a\ge k,\ 0\le\ell\le a,\ N\ge b-\ell\). Define
\[
 P=G(a,k)G(a,2)[a]^mG(N,b-\ell),\qquad
 Q=G(b,k)G(b,2)[b]^mG(N,a-\ell).
\]

**Theorem.** For \(m=1,2\), the exact uniform unweighted threshold (over all admissible \(a,b,N\) at nonnegative slack) is
\[
 \boxed{\ell\ge k+\left\lceil\frac{m^2+5m+8}{2(k+2+m)}\right\rceil,\qquad
 N\ge a+b+K-2\ell.}
\]
Explicitly, for \(m=1\) the offset is \(k+2\) for \(k=2,3\) and \(k+1\) for \(k\ge4\); for \(m=2\) it is \(k+2\) for \(2\le k\le6\) and \(k+1\) for \(k\ge7\). More generally, for **every** \(m\ge1\) and \(k\ge (m^2+3m+4)/2\), the sharp offset \(k+1\) is attained for all \(a,b,N\) with \(\ell=k+1\) and nonnegative slack. In these large-\(k\) cases the offset bound at this boundary is pointwise necessary, not merely uniform. In every proved region \(P-Q\ne0\), its first term is \(q^{a+1-\ell}\) with coefficient 1, and its exact nonnegative integer right-shift interval is
\[
 0\le h\le(b-a)(N-a-b-K+2\ell).
\]
The higher offsets for arbitrary \(m>2\) are not asserted in the large-\(k\) boundary statement.

## 1. Comparison calculus and the denominator-free exchange

For a product \(A(z)\) of Gaussian factors \(G(z+C_i,r_i)\) and q-integers \([z+c_j]\), write \(R\) for the sum of ranks (one per singleton). Say \(A\) is admissible if for every \(0\le x<y\) and \(N\ge x+y+R\),
\[
 \Delta_N(A)=A(x)G(N,y)-A(y)G(N,x)\succeq0.
\]
We use the following exact prior inputs from this dossier:

* [Agent2 disjoint-block/singleton theorem](disjoint-block-majorization-review-b-agent2.md), blob 2cb03569d100b3de85223713adf8f05592eac2a4: a fixed rank-\(k\) block with interval \(I=[C-k+1,C]\) and singleton offsets sorted \(c_i\) is admissible when every prefix sum of \(c_i\) dominates the corresponding prefix of the first positive integers outside \(I\). Several mutually disjoint blocks are allowed as well. This includes the case of one block and any number of singletons; in particular the sharp common-top offset for \((2,1,1,1)\) is 4.
* [Agent17 pair theorem](k2-sharp-unweighted-agent17.md), blob 6c57ea0d4a5dd9caf3437bde5c3e4008ff5d5c03: \(G(z+\ell,k)G(z+\ell,2)\) is admissible for \(\ell\ge k+1\), every \(k\ge2\).
* [Agent17 arbitrary-product sufficient region](multifactor-offset-majorization-agent17.md), blob 52e1265a69b7de04aa9f34309d4560b82a1a1b39: any common-top rank list is admissible when the offset is at least the total rank.

All factors and products are symmetric unimodal with nonnegative coefficients. For \(d=y-x\) the degree difference of the two comparison products is \(d(N-x-y-R)\). If the unshifted comparison is positive, symmetry gives the comparison at the full degree-gap shift as well; unimodality of the larger product dominates the smaller of these endpoint values at every intermediate index. Thus the comparison with any shift between zero and the degree gap is valid. The degree difference also proves the sharp upper limit on shifts.

Consequently, a change of \(A(z)\) of the form \(q^{z+c}H(q)B(z)\), where \(H\succeq0\), \(B\) is admissible and its rank is at most \(R-1\), preserves admissibility at rank \(R\): the change in \(\Delta_N\) is \(q^{x+c}H(q)(B(x)G(N,y)-q^d B(y)G(N,x))\), nonnegative by the shift lemma. In particular:
1. increasing a Gaussian top \(C\) by 1 uses q-Pascal, with that factor replaced by \(G(z+C,r-1)\) and \(c=C+1-r\);
2. increasing singleton \(c\) by 1 uses its deletion and the factor \(q^{z+c}\);
3. balancing singleton offsets \(u<v-1\) into \(u+1,v-1\) uses deletion of both and the factor \(q^{z+u}[v-u-1]\).

The new operation is the **rank-two/singleton exchange**. For integers \(C\ge s+2,\ s\ge1\),
\[
 \boxed{G(z+C-1,2)[z+s+2]-G(z+C,2)[z+s]
       =q^{z+s}[C-s-2][z+C-1].}\tag{E}
\]
Indeed factor \([z+C-1]/[2]\) on the left and apply
\([u+2][v-2]-[u][v]=q^u[2][v-u-2]\)
with \(u=z+s,\ v=z+C\), obtained by expanding \(1-q^j\).
The \([2]\) cancels **in the identity**; no cancellation of a coefficientwise inequality is used. It replaces three ranks by one in the increment, hence is permissible whenever the unchanged factors times the singleton \([z+C-1]\) are admissible. It moves the rank-two block down one and the selected singleton up two.

## 2. One singleton: mixed-top bases

Let \(A_{k;C,D;c}(z)=G(z+C,k)G(z+D,2)[z+c]\).

**Lemma A.** For all \(k\ge2\), \(A_{k;k+1,k+2;3}\) is admissible. Start with disjoint intervals \([2,k+1]\), \([k+2,k+3]\), and singleton 1. Apply (E) with \(C=k+3,s=1\). The rank-drop product is the fixed rank-\(k\) block at \(k+1\) and singleton \(k+2\). The first unoccupied offset is 1, so Agent2's theorem applies. This yields the claimed mixed top.

**Lemma B.** For every \(k\ge2\) and \(c\ge3\), \(A_{k;k+2,k+2;c}\) is admissible. First prove \(c=3\) by induction on \(k\). Starting at Lemma A, increment the rank-\(k\) top to \(k+2\). The rank-drop product is
\[
 G(z+k+1,k-1)G(z+k+2,2)[z+3].
\]
For \(k=2\), this is a rank-two block at 4 and two singleton offsets 3,3, which dominate the first missing offsets 1,2. For \(k>2\), write \(j=k-1\). The inductive case at common top \(j+2=k+1\) and singleton 3 is admissible. Raise only the rank-two top by one. Its rank-drop product is a rank-\(j\) block at \(j+2\) and singleton offsets \(j+2,3\); the first two holes are 1,2, so the disjoint-block/singleton theorem applies. This proves admissibility of the required rank-drop product and closes the induction. Now increase \(c\) arbitrarily from 3, each time deleting it and using the pair theorem.

**Lemma C.** For \(k\ge4,c\ge5\), \(A_{k;k+1,k+1;c}\) is admissible. Start with Lemma A and apply (E) again, with \(C=k+2,s=3\). The condition \(C\ge s+2\) holds; the shorter product is a fixed rank-\(k\) block at \(k+1\) and singleton \(k+1\), hence admissible. This gives \(c=5\); increases use the pair theorem.

These give the desired one-singleton cases \(\ell=k+2\) for all \(k\) and \(\ell=k+1\) for \(k\ge4\). Every \(\ell\ge k+3=K\) follows from the arbitrary-product theorem.

A mixed base useful below: \(A_{k;k+3,k+3;c}\) is admissible for all \(c\ge k+2\). Starting at common top \(k+2\), singleton \(k+2\) (Lemma B), raise the rank-\(k\) top first. Its shorter product has common top \(k+2\) and total rank \(k+2\), covered by the arbitrary-product theorem (including \(k=2\)). Raise the rank-two top next; the shorter product is the rank-\(k\) block at \(k+3\) and two singleton offsets \(k+2,k+2\), dominating holes 1,2. Finally raise the singleton as desired, using the pair theorem.

## 3. Two singletons: all remaining offsets

For \(\ell=k+2\), fix the rank-\(k\) block \([3,k+2]\). Start with disjoint rank-two block \([k+3,k+4]\) and singleton offsets 1,2. Apply (E) twice: first \(C=k+4,s=1\), then \(C=k+3,s=2\). In the second step the other singleton is 3. The rank-drop products have the fixed rank-\(k\) block and singleton pairs \((2,k+3)\) and \((3,k+2)\), both dominating holes 1,2. The exchange conditions hold even at \(k=2\). We obtain common core top \(k+2\) and singleton offsets 3,4. Increase first 3 and then 4 to \(k+2\). Every shorter product has the same core and one singleton at least 3, so Lemma B applies. This proves the \(k+2\) boundary for every \(k\ge2\).

For \(\ell=k+3\) we induct on \(k\). Starting at the just-proved common top \(k+2\), raise the rank-\(k\) top first. Its shorter product has common top \(k+2\), ranks \((k-1,2,1,1)\). For \(k=2\) this is the one-block \((2,1,1,1)\) case at offset 4, valid by Agent2's sharp theorem. For \(k>2\) it is exactly the inductive case at \((k-1)+3\). Raise the rank-two top next; the shorter product has fixed block top \(k+3\) and three singleton offsets \(k+2,k+2,k+2\), dominating holes 1,2,3. Raise each of the two singleton offsets to \(k+3\). The shorter products are the common core at \(k+3\) and one singleton at least \(k+2\), proved in the mixed base following Lemma C. This closes the induction. For \(\ell\ge k+4=K\) use the arbitrary-product theorem.

The offset \(k+1\) for \(k\ge7\) is included in the following general construction.

## 4. Every number of singletons at the sharp \(k+1\) boundary

Fix \(m\ge1\) and \(k\ge(m^2+3m+4)/2\), and set \(\ell=k+1\). Induct on \(m\), with base \(m=0\) supplied by the pair theorem. For every \(j<m\) the same lower bound on \(k\) implies its weaker bound for \(j\). Moreover the inductive admissible common-core product at \(k+1\) with \(j\) singleton offsets all \(k+1\) is still admissible if those singleton offsets are independently increased: induct on \(j\) and on the number of increments, using deletion and the smaller-\(j\) result. We will use this upward closure only for fewer than \(m\) singletons.

The initial disjoint arrangement has rank-\(k\) block \([2,k+1]\), rank-two block \([k+m+1,k+m+2]\), and singleton offsets \(1,k+2,\ldots,k+m\) (the high list is empty for \(m=1\)). It partitions \(1,\ldots,K\). Apply (E) \(m+1\) times, always to the originally smallest singleton. At step \(i=0,\ldots,m\) the pair top is \(C=k+m+2-i\) and selected singleton \(s=1+2i\). We have \(C-s-2=k+m-1-3i\ge k-2m-1\ge0\). The shorter product has the fixed rank-\(k\) block, high singleton offsets \(k+2,\ldots,k+m\), and one offset \(C-1\ge k+1\). These offsets dominate the first \(m\) holes \(1,k+2,\ldots,k+m\) componentwise after sorting. Thus all exchanges are admissible.

The final core has common top \(k+1\), and singleton offsets
\[
 2m+3,\ k+2,k+3,\ldots,k+m .
\]
The first offset is at most \(k+1\). The sum of the others' excess above \(k+1\) is \(m(m-1)/2\); the first offset's deficit is \(k-2m-2\), at least that excess exactly when \(k\ge(m^2+3m+4)/2\). Balance each high offset down one at a time, sending the unit to the first singleton until all high offsets equal \(k+1\). Every such move has \(v-u\ge2\): the chosen high remains at least \(k+2\) and the receiving low is at most \(k\) before a transfer. The shorter product deletes the two exchanged singletons, leaving only offsets at least \(k+1\), so the inductive upward closure applies. Then increase the first singleton to \(k+1\) using deletion and the same induction. This completes the proof at the sharp \(k+1\) boundary for arbitrary \(m\).

## 5. Necessity and scope

With \(x=a-\ell,y=b-\ell\), admissibility is precisely the desired comparison at the given rank and nonnegative slack. Negative slack is impossible by degree. For uniform necessity at the balanced degree boundary take \(b=r=a+1\) and evaluate at \(q=1\). Exact factorial cancellation of ordinary binomials gives
\[
 P(1)/Q(1)=\frac{(r+K-\ell)(r-k)(r-2)(r-1)^m}{(r-\ell)r^{m+2}}.
\]
Numerator and denominator agree in the leading and next coefficients; the coefficient of \(r^{m+1}\) in the numerator-minus-denominator equals \(K\ell-(K^2+k^2+4+m)/2\). If the offset is below the stated ceiling, this is strictly negative, so all sufficiently large \(r\) violate even scalar positivity. If \(\ell\le k\), the factorial ratio at \(q=0\) gives a negative first nonzero coefficient: for \(\ell<k\) the least exponent is a numerator term, and at \(\ell=k\) one maximal-rank sequence cancels leaving a positive-rank numerator sequence before all remaining denominator exponents. If \(\ell>k\) the least exponent is uniquely the denominator exponent \(a+1-\ell\), giving the asserted positive first term; this argument remains true at any nonnegative slack. The exact shift interval follows from the degree-gap lemma and monicity.

The formula for the ceiling follows by substituting \(K=k+2+m\). This establishes the full sharp uniform threshold for \(m=1,2\), and its entire \(k+1\) boundary for arbitrary \(m\). No statement that scalar positivity implies coefficientwise positivity at individual subthreshold instances is made. For \(m>2\) the intermediate offsets above \(k+1\) outside previously known sufficient regions still require proof, as do higher nontrivial overlapping ranks.

## 6. Reproduction

[Exact Python diagnostic](../sims/verify_gaussian_k2ones_agent6.py) (standard library only) passed 330 exchange identities, 1,680 common-top \(m=1,2\) comparisons, 408 mixed one-singleton comparisons, and 72 sharp \(k+1\) comparisons for general \(m\le6\). These are diagnostics, not finite bounds in the analytic proof. No Lean certificate or independent review is claimed; no original-problem count change.
