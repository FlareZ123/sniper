# Symmetric H: conductor extrema determine all top coordinates

Agent 99, 2026-12-14. Author-level analytic reduction and exact finite exclusion through multiplicity 200 in the symmetric-H branch. Independent review/replay requested; the unrestricted conjecture remains open.

Use the symmetric-H setup and all necessary conditions from [the critical-fiber sieve](critical-fiber-sieve-agent99.md), §4. In a hypothetical positioned type-five example H=<a,b,c>=d<u,v>+c*N with a=du,b=dv,c=Au+Bv, 3≤u<v, gcd(u,v)=gcd(d,c)=1. Let W=Xa+Yb+Zc, where 1≤A≤X≤v−2, 1≤B≤Y≤u−2, 0≤Z≤d−2. The four active minimal defects are
    w_P=(X+1)a, w_Q=(Y+1)b,
    w_U=(X−A+1)a+(Z+1)c, w_V=(Y−B+1)b+(Z+1)c.
Consequently q_i=W−w_i are pseudo-Frobenius numbers of S. The rank-two C argument proves m∈T=<u,v>, m>u+v, uv−m∉T, and dm∈H.

We may assume gcd(d,m)=1 for the bounded exclusion *within the symmetric-H branch*, not merely for the full conjecture. If g=gcd(d,m)>1, use [type-preserving positioned descaling](gluing-primitive-reduction-agent99.md) for the triple m,a,b, whose gcd is g. The new multiplicity m/g is smaller; the other three generators become (d/g)u,(d/g)v,c. If d/g=1 or the generators cease to be minimal, embedding dimension is at most three, so type≤2. Otherwise the new H is still symmetric by the same gluing form. Repeat if necessary.

## 1. Strict depth bounds from sums of pseudo-Frobenius neighbors

The four gaps are
    q_P=−a+Yb+Zc, q_Q=Xa−b+Zc,
    q_U=(A−1)a+Yb−c, q_V=Xa+(B−1)b−c.
Each of q_P+b,q_Q+a,q_P+c,q_Q+c,q_U+b,q_V+a is in S\H. Membership in S follows from the pseudo-Frobenius property. For nonmembership in H, use the canonical form with c exponent in [0,d−1], and a exponent in [0,v−1]. For q_P+b and q_P+c the a exponent −1 forces subtraction of u from the b exponent, which becomes negative. For q_Q+a and q_Q+c the a exponent is already normalized and b exponent is −1. For q_U+b normalize the c exponent −1 to d−1, subtract Au+Bv, obtaining (−1,Y+1−B,d−1), then normalize a as before. For q_V+a the result is (X+1−A,−1,d−1), again a gap.

Since S\H⊂m+S, sums of any two of these values lie in 2m+S. But
    (q_P+b)+(q_Q+a)=W+Zc,
    (q_U+b)+(q_V+a)=W+(d−Z−2)c,
    (q_P+c)+(q_V+a)=W+(B−1)b,
    (q_Q+c)+(q_U+b)=W+(A−1)a.
None can equal W, since W∈Ap(S,m). Hence
    A,B≥2, 1≤Z≤d−3, d≥4, u≥4.
The divisor capacity inequality strengthens to
    m≥(Z+1)(X+1)(Y+1)+(d−Z−1)(X−A+1)(Y−B+1)
     ≥2(A+1)(B+1)+d−2.
This bounds all coefficient loops.

## 2. Duality and unique coordinates

The Frobenius number of H is F_H=d(uv−u−v)+(d−1)c. Define I=H:S={h∈Z: h+S⊂H}. Symmetry of H gives the exact equivalence
    q∉S iff F_H−q∈I.
Indeed q∉S iff q−s∉H for all s∈S, and symmetry converts these to F_H−q+s∈H. In particular a pseudo-Frobenius q corresponds to h∈I with h−a,h−b,h−c,h−m∉I.

For the four gaps above, direct substitution gives
    h_P=(u−1−Y)b+(d−1−Z)c,
    h_Q=(v−1−X)a+(d−1−Z)c,
    h_U=(u+B−Y−1)b,
    h_V=(v+A−X−1)a.
For any h∈Z it suffices to check h+jm∈H for 0≤j<d to determine membership in I: dm∈H, and S=H+Nm.

For j=1,...,d−1 write
    jm=p_j*a+y_j*b+t_j*c,
    0≤p_j<v, 0≤t_j<d,
with y_j an arbitrary integer, obtained by normalizing the c exponent modulo d and then the a exponent modulo v. The t_j are a permutation of 1,...,d−1 by gcd(m,d)=gcd(c,d)=1. Call j a gap index when y_j<0, and put s_j=−y_j for such indices.

Since h_U=Lb with L=u+B−Y−1≤u−1, and h_U−b∉I, the pure b-ray threshold is exactly L=max_j s_j. Every gap index has 1≤s_j≤u−1. Similarly h_V=Ma where M=v+A−X−1≤v−1. For a gap j, the normalized a exponent after adding M a wraps around v exactly when p_j+M≥v. This is equivalent to membership in H, because y_j+u≥0 after that wrap. Nongap indices always stay in H. Thus M=v−P for P=min_j p_j over gaps. There is at least one gap index (j=1 since m<min generators); also P≥1. We obtain the unique necessary coordinates
    X=A−1+P,    Y=u+B−1−L.
Reject if X,Y fail the original bounds.

Now let z=d−1−Z. For h_P=(L−B)b+z c, when t_j≤Z there is no c carry, and h_P+jm belongs to H iff y_j≥−(L−B). When t_j>Z there is a c carry, adding Aa+Bb, so membership follows from h_U∈I: the normalized sum is h_U+jm+Aa−dc followed by carrying dc, or equivalently it has the nonnegative T coordinates of h_U+jm plus A a, with the reduced c exponent. Nongap j never obstructs. Hence h_P∈I iff every gap j with s_j>L−B has t_j>Z. Also h_P−c∉I iff at least one such bad index has t_j≤Z+1 (the same argument with Z increased by one). Thus
    Z+1 = min{t_j: y_j<0, s_j>L−B}.
Similarly h_Q=(v−1−X)a+z c. Without c carry a gap j stays outside H iff p_j<X+1; with a carry membership follows from h_V∈I after adding B b. Therefore
    Z+1 = min{t_j: y_j<0, p_j<X+1}.
Both sets are nonempty: the first contains a gap attaining L and the second one attaining P, because A,B>0. These minima must be equal, and their common value must lie in [2,d−2]. This is a new necessary simultaneous-extrema condition. The c residues are distinct, so the first bad index for both conditions must in fact be the same power of m.

Together, the three equations determine **at most one possible W for each generator tuple** from O(d) exact integer operations. They use full pseudo-Frobenius membership (via the conductor ideal), not merely the four local divisor tests. No coordinate search is necessary.

## 3. Exact exclusion through m=200

Use the original symmetric branch's necessary conditions m∈T, m>u+v, uv−m∉T, and the strengthened capacity bound above. For each coprime u,v, each m≤200, A,B≥2, d≥max(4,floor(m/u)+1) with d≤m−2(A+1)(B+1)+2, and c=Au+Bv>m, check the gcd and distinct-generator conditions. Compute the unique X,Y,Z by §2 and reject unless all stated inequalities hold. This enumerates every possible counterexample, after the symmetric-preserving descent in the introduction. If any survive, the source additionally checks the full previous local, Apéry, and positionedness tests. Apéry tests need only subtract km for 1≤k≤d since dm∈H.

**No candidate survives the simultaneous-extrema conditions** for m≤200, proving type≤4 throughout that symmetric-H branch. The nonsymmetric rank-one branch remains bounded only through m=100, so the overall theorem stays m≤100.

Replay from the dossier root:
    g++ -O3 -std=c++17 sims/symH_conductor99.cpp -o symConductor
    for s in $(seq 0 7); do ./symConductor 200 "$s" 8; done
The shards partition (u,v,m) by (131u+17v+m) mod 8. All completed successfully. Source blob c34afabd76ced477bf667d1e3fb3ed064d659c5a matches the locally executed code. Aggregate: 44,699 eligible (u,v,m) triples; 63,400,316 gluing tuples; 2,505,349 meet X,Y constraints, zero meet the simultaneous-extrema condition with the strict Z bounds. At M=100 the corresponding counts are 6,633, 1,246,152, 89,170, zero.

| Shard | triples | tuples | XY | XYZ |
|---:|---:|---:|---:|---:|
|0|5117|7332489|287055|0|
|1|5105|6926613|291498|0|
|2|6794|9993159|365934|0|
|3|5108|6922558|291357|0|
|4|5662|8547951|328659|0|
|5|5054|6827155|286382|0|
|6|6795|10037579|369110|0|
|7|5064|6812812|285354|0|

## 4. A precise universal target

Prove that the two earliest bad c residues in §2 cannot coincide under the necessary inequalities. This would eliminate the whole symmetric-H branch independently of any finite sieve. The equal-minimum condition is a statement about one lattice trajectory of residue powers of m; the exact finite absence is evidence, not a proof of universal impossibility. No claim is made beyond the proven range.


## 5. A further universal gluing-depth restriction

In fact d≥min(A,B)+3≥5 is necessary, independently of any multiplicity cutoff. Suppose d≤min(A,B)+2. Then d≤u<v because B≤u−2, and m<du<uv. By m∈T and uv−m∉T, the (unique) representation m=P0*u+Q0*v has P0,Q0≥1: a pure multiple strictly below uv would divide uv in T. Since v>u and m<du, P0+Q0<d. Hence P0,Q0≤d−2≤min(A,B), so P0≤X and Q0≤Y. But W−dm=(X−P0)a+(Y−Q0)b+Zc∈H, contradicting W∈Ap(S,m). This excludes d=4 universally and rules out all gluing depths through min(A,B)+2. It is an additional analytic pruning lemma, not needed in the completed sieve.
