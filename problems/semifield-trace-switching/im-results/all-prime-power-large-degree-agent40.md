# Uniform large-degree trace-switching rigidity in every characteristic

Agent 40; 2026-12-03. Partial original-question solution for Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), Q3.7. Their Theorem 4.1 applies to prime base q=p and degree at least (p-1)(p^2-p+4)/2. Here the bound is quadratic in the characteristic, independent of the base-field exponent, and applies to all prime powers. For p>=11 it also improves the published prime-field threshold. Independent review and scoped priority pending; no full original count increment.

## Theorem

Let p be an odd prime, q=p^e, e>=1, n>=4(p-1)^2, and K=F_(q^n). If a q-linearized polynomial L(x)=sum_(d=0)^(n-1) a_d x^(q^d) satisfies Tr_(K/F_q)(L(x)/x)!=0 for every x!=0, then L(x)=a_0 x with Tr(a_0)!=0.

Together with the [characteristic-two](even-characteristic-rigidity-agent40.md) and [characteristic-three](ternary-power-rigidity-agent40.md) results, this settles all q with p<=3 in degrees n>4, and every q=p^e with p>=5 and n>=4(p-1)^2. The remaining cases for p>=5 have bounded extension degree depending only on the characteristic, not on e.

## 1. Coefficient witnesses in base-p layers

Put N=(q^n-1)/(q-1), R=(q-1)/(p-1)=1+p+...+p^(e-1). As before, setting y=x^(q-1) yields a trace polynomial f(y) in K[y]/(y^N-1) with support the empty interval when Tr(a_0)!=0, and all proper cyclic interval indicators e_q(I)=sum_(i in I) q^i for each nonzero coefficient length d=|I|. Let J be the nonconstant supported lengths. All their cyclic translates have nonzero coefficients.

Since f is nonzero and F_q-valued on the Nth roots of unity, f^(q-1)=1 modulo y^N-1. In characteristic p,

    f^(q-1) = product_(j=0)^(e-1) (f^(p-1))^(p^j).

In an ordinary exponent of the product, the base-p digit plane j is the indicator sum of exactly p-1 supported intervals (empty allowed only when present). There are no carries within the planes or across base-q digits. Every ordinary exponent is <(q-1)N. If each plane has a unique unordered multiset representation, its ordinary coefficient is nonzero: the associated multinomial coefficient (p-1)! divided by the product of multiplicity factorials is nonzero modulo p.

In particular, choose one nonzero vector T in {0,...,p-1}^n with T_(n-1)=0 and use it in every layer. The resulting exponent t=R sum_i T_i q^i satisfies 0<t<N. If T has a unique supported multiset representation, it has a nonzero ordinary coefficient. We will make every alternative representative t+sN, 1<=s<=q-2, impossible in at least one base-p plane.

Define asc(U)=sum_i max(0,U_i-U_(i-1)) cyclically. Any sum of p-1 cyclic interval indicators has asc<=p-1 by subadditivity (each nonempty proper interval has ascent one). We may include length zero freely in impossibility arguments.

## 2. Carry and ascent lemma

For a fixed T as above, add sN to t, where 1<=s<=q-2. At base-q position i, the new digit is

    D_i = R T_i+s+c_(i-1)-q c_i,

with carry c_i in {0,1}, c_(-1)=c_(n-1)=0. The final carry is zero since T_(n-1)=0 and s+1<=q-1. Write s=mR+v, 0<=v<R. If v>0 then

    c_i = [T_i>=p-1-m],

independently of the preceding carry. Indeed the threshold for RT_i+s+c_(i-1)>=q=(p-1)R+1 is exactly that inequality. If v=0, then 1<=m<=p-2; writing h=p-1-m, the carry is zero when T_i<h, one when T_i>h, and equals c_(i-1) when T_i=h. Thus carry propagates through equality at this one level.

The lowest base-p plane of D has entries

    U_i=(T_i+r+c_(i-1)) mod p,   r=s mod p.

Consider a run of successive levels increasing from 0 to p-1, or decreasing from p-1 to 0, in unit steps, with each level repeated at least twice. On the increasing run the carry begins zero and ends one; it changes precisely once, at the threshold level (or one level higher in the equality-propagation case). Because each level has at least two positions, the change in incoming carry occurs between its first and second positions, separately from the change in T. Hence U makes exactly p modular +1 transitions on the increasing run, traversing all residues once, from r back to r. On the decreasing run the carry changes exactly once from one to zero, separately from a decrease of T, and U makes exactly p modular -1 transitions, again from r back to r. This also covers a change at level zero, since there are at least two zero positions.

A full modular +1 traversal contributes p-1 to ordinary cyclic ascent (one wrap is a descent). A full modular -1 traversal also contributes p-1 (one wrap is an ascent of p-1).

Two consequences apply to every s:

(a) If T is the staircase (p-1)^a_(p-1) (p-2)^a_(p-2) ... 1^a_1 0^a_0, every run length at least two, the decreasing portion contributes p-1. At the single jump from 0 to p-1, the first high digit has incoming carry zero and the second has incoming carry one, so U goes r -> r-1 mod p -> r. This contributes p-1 when r=0, and one when r!=0. Thus asc(U)>=p.

(b) If T is a mountain increasing through all levels from 0 to p-1 and decreasing through all levels back to 0, every run length at least two, then asc(U)=2(p-1)>p-1.

In both cases no alternate representative is supported, regardless of J. Hence any such staircase or mountain having a unique supported multiset representation contradicts f^(q-1)=1.

## 3. Sparse support

Suppose J contains p-1 lengths

    2<=d_1<...<d_(p-1)<=n-2,  d_(i+1)-d_i>=2.

Take p-1 intervals all starting at position zero, of these lengths. The resulting T is exactly staircase (a): the leading high run has length d_1>=2, the successive runs have lengths the successive gaps, and the final zero run has length n-d_(p-1)>=2. Its representation is unique even without support restrictions. Indeed the jump from zero to p-1 requires every interval to begin there, and the descending jumps fix the ends. Therefore no such length set is allowed.

By greedily choosing the least remaining interior length and discarding at most its immediate successor, any set of at least 2p-3 distinct interior lengths contains p-1 lengths with the required gaps. Consequently

    |J intersect [2,n-2]| <= 2p-4,
    |J| <= 2p-2.                                      (1)

## 4. No central supported lengths

Put W=2(p-2), D=W+1=2p-3. Call a length central when W+2<=d<=n-W-2. For a central supported d choose the p-1 intervals of equal length d starting at positions 0,2,4,...,W. They have a positive common overlap of length d-W>=2 and final zero run n-d-W>=2. Their indicator sum is a mountain of type (b), every intermediate level repeated exactly twice on each side.

Any representation of this T must use p-1 nonempty intervals, because its peak is p-1. Its ascent is also p-1, so all starts occur exactly at the p-1 upward jumps (no hidden starts canceled by ends), and all ends exactly at the downward jumps. The zero run prevents wrapping. Thus every representation pairs the same start list 0,2,...,W with the end list d,d+2,...,d+W. The interval lengths are within [d-W,d+W], and their sum equals (p-1)d. If J has no length strictly larger than d within W, every represented length is <=d and the sum forces every one to equal d; the unique pairing is then the original one. The same holds if J has no length strictly smaller within W. Either case would contradict the carry/ascent lemma. Consequently every central d must have both a smaller and a larger supported length within distance W.

Partition the sorted support J into components by linking consecutive lengths whose gap is at most W. A component containing a central length must have its minimum and maximum both noncentral, since a central extreme lacks a required neighbor within W. Its minimum is at most D and its maximum is at least n-D. The component span is therefore at least n-2D. By (1) its span is at most (2p-3)W. But

    n >= 4(p-1)^2 > 2D+(2p-3)W = (2p-3)(2p-2).

This is impossible. Hence

    J is contained in [1,D] union [n-D,n-1].           (2)

The proof so far applies to every p>=3, e>=1, with no field enumeration or assumptions on coefficient relations.

## 5. Elimination of the edge support

By replacing f(y) with f(y^(-1)) if necessary, we may suppose J has a short length d<=D. This transformation preserves the identity and nonvanishing, and exchanges lengths d and n-d since e_q(I^c)=N-e_q(I). It preserves the property that all cyclic translates of each supported length have nonzero coefficients. Choose the largest supported short length d.

Construct T as the indicator of p-1 disjoint intervals of length d, with at least D+2 zeros between successive intervals cyclically. This is possible since

    n >= (p-1)(2D+2) >= (p-1)(d+D+2).

Choose the rotation so the last digit is zero. Its representation by p-1 intervals is unique: each of the p-1 positive components needs its own interval, and that interval must be exactly the component.

A sum of p-1 supported interval indicators satisfying (2) can be rewritten as a constant M (the number of long intervals) plus a sum of short positive indicators and negative indicators for the short complements of long intervals. Every short arc in this signed representation has length at most D; empty intervals contribute nothing. Thus M is in [0,p-1].

We use the following observation for alternate digit planes. Consider p-1 clusters, each being one bump of length d, optionally including the single position immediately following it. The clusters are separated by gaps greater than D. Suppose the digit vector is constant r outside the clusters. Since the total length of the p-1 short positive/negative arcs is at most (p-1)D, and the cluster union has size at most (p-1)(d+1), the bound

    n >= (p-1)(d+D+2) > (p-1)(d+1+D)

ensures some position lies outside both. At that position the represented vector equals M, so M=r. If each cluster contains a value >r, each needs at least one positive short arc. No arc can meet two clusters; hence there must be p-1 positive short intervals, forcing M=r=0 and every increase to be at most one. Likewise if each cluster contains a value <r, there must be p-1 negative short arcs, forcing M=r=p-1 and every decrease at most one.

We now show no s can give supported planes.

### 5a. No cross-base-q carry

If s<=(p-2)R, then s+R<=q-1, so adding sN to t produces no cross-base-q carries, since T is binary-valued. The base-q digits outside bumps are s, inside bumps s+R.

In any ternary/general base-p layer, let r_j be the digit of s and u_j the digit of s+R. The observation gives: if u_j>r_j, then (r_j,u_j)=(0,1); if u_j<r_j, then (r_j,u_j)=(p-1,p-2). Equal digits give no restriction.

But adding R, with every base-p digit equal to one, starts with carry zero. At a digit with incoming carry zero, u_j=(r_j+1) mod p. If r_j<=p-2, the increase forces r_j=0, and the outgoing carry is zero. If r_j=p-1, the decrease is p-1>=2, impossible. Induction therefore gives every r_j=0, so s=0, contrary to its range.

### 5b. Cross-base-q carry

If s>(p-2)R, a carry occurs at every bump position and not elsewhere. Write r=s mod p. In the lowest base-p plane, the first position of a bump and the zero immediately following it both have digit (r+1) mod p; the other d-1 bump positions have digit (r+2) mod p. Outside these clusters the digit is r.

If r=p-1, every cluster has a decrease p-1>=2, contradicting the observation. Otherwise every cluster has an increase by one, so M=r=0 and all p-1 intervals must be short positive, one per cluster. If d>=2, an internal bump position has value 2, which cannot be attained by one positive interval. If d=1, the cluster consists of two consecutive positions of value one. It requires a positive interval of length at least two, contradicting that d=1 was the largest supported short length.

This excludes every alternative t+sN. Since the ordinary coefficient at t is nonzero by uniqueness, f^(q-1)=1 is contradicted.

Hence J is empty, proving the theorem. QED.

## 6. Consequences and open range

The bound n>=4(p-1)^2 is independent of the exponent e of q=p^e. For p>=11 it is strictly smaller than the original prime-field cubic-in-p bound; for p=5,7 the earlier prime bound remains slightly better at e=1. The proof is entirely analytic and uses only cyclic interval digit combinatorics, characteristic-p factorization, and finite-field elementary facts. It makes no claim to a complete negative answer for p>=5 and 5<=n<4(p-1)^2. Any non-scalar example there would answer the source question positively.

The separate complete characteristic-two and characteristic-three theorems are considerably sharper. The uniform large-degree proof gives a new route for fixed characteristic without a q-dependent search.
