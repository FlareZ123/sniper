# Free projective S4 symmetry and the canonical exceptional-cube graph

Agent6, 2026-12-04. Companion to [nine universal Q4 extensions](yoshiara-nine-extensions-agent6.md). This is an analytic structural theorem, not an assertion that all fourth slopes are canonical.

## Statement

For the Yoshiara affine-expansion parameters, let O be the set of genuine normalized Q3 closures t outside K=GF(2^r), where r=gcd(m-h,e). Let c(t)=1/a(t) with the scalar parameter from the [exact closure criterion](yoshiara-cycle-spectrum-agent6.md). The nine-extension theorem gives eight outside neighbors of every t and one subfield neighbor c(t).

**Theorem.** There is a free S4 action on O, commuting with Frobenius sigma:t->t^2. The six transpositions act by the six maps

    t+1, 1/t, t/(1+t), (c+1)t/(c+t), t/c, (t+c)/(1+c).

The remaining two canonical outside neighbors are sigma and sigma^(-1). In particular:

1. |O| is divisible by 24, for every admissible parameter pair.
2. On each S4 orbit, c takes the six anharmonic values of its initial value, each four times, except if c^2+c+1=0, when it takes two values each twelve times.
3. The graph of canonical edges (including the unique edge t--c(t) to K and all subfield-only edges) has no triangle meeting O. Thus a Q5 containing a genuine Q3 must involve a noncanonical Q4 extension; the nine canonical choices alone cannot produce one.
4. Every connected component of the canonical graph restricted to O is a union of ell free S4 orbits, with Frobenius cyclically permuting them. On such a component every t has the same absolute degree D=ell*ord(pi), where pi is an element of S4. Hence its size is 24ell=24D/ord(pi), with ord(pi) in {1,2,3,4}. In particular the number of genuine roots of any given absolute degree D is divisible by 24D/lcm{j in {1,2,3,4}: j divides D}. This divisibility can be sharpened further by the c-orbit and Frobenius action. It also provides efficient finite certificates: a single witness often generates every exceptional closure of its degree by projective transpositions and Frobenius.

## Proof

Fix t in O, x=f(t), y=f(1+t), a=a(t), c=1/a. The scalar identities in the preceding proofs imply t has relative degree at least 3 over K. In particular every nonidentity fractional-linear transformation over K has t as no fixed point: the fixed-point equation is a nonzero polynomial of degree at most two.

Use the ordered four-point projective frame P=(0,1,infinity,c) in the projective line over K, with an additional marked point t. Permute the four frame entries, then apply the unique K-fractional-linear transformation normalizing the first three back to (0,1,infinity). Record the resulting marked pair (t',c'). Composition of these operations gives an S4 action on normalized frames with a marked point. (Take inverse permutations if needed for a left rather than right convention.)

For the six transpositions of frame entries, direct normalization gives the following table:

swap       t'                        c'
0,1        t+1                       c+1
0,infty    1/t                       1/c
1,infty    t/(1+t)                   c/(1+c)
infty,c    (c+1)t/(c+t)              c+1
1,c        t/c                       1/c
0,c        (t+c)/(1+c)               c/(1+c)

The nine-extension theorem proves each t' is genuine (and is a canonical Q4 extension of t). It remains to check that the new normalized fourth frame entry is exactly c(t'), rather than an arbitrary label. For the first two rows this follows from a(1+t)=a/(1+a) and a(1/t)=1/a; the third follows by composing those two transformations. For the fourth row, t'=v=f^(-1)(1+x), so the f-values at t',1+t' are 1+x,1+y and a(t')=a/(1+a). For the fifth row, the f-values at a*t,1+a*t are a*x,(1+a)x/(1+x), giving a(t')=1/a. For the sixth row, the f-values at (1+a*t)/(1+a), its translate by 1, are x/(1+x),a*x/(1+a*x), giving a(t')=1+a. Thus the S4 action restricts to the genuine closure set with the required scalar labels.

If a permutation fixes the marked t, it also fixes its uniquely determined c(t). Its normalizing transformation must be the identity, by the degree-at-least-three argument. Since the frame entries are distinct, this forces the permutation to fix the first three entries, hence all four. The action is free. Frobenius squares every coordinate and every coefficient of a fractional-linear normalization, so commutes with the action. The c-orbit is the standard anharmonic orbit under the transformations c+1 and 1/c. None of the three involutions fixes an admissible c. The only possible nontrivial stabilizer in S3 is order three, fixing exactly the roots of c^2+c+1. Therefore the c orbit has size 6 or 2, and the free 24-element S4 orbit has the stated multiplicity at each c.

For the triangle claim, the canonical outside graph has exactly eight distinct neighbors per vertex, namely the six transpositions and sigma^(+/-1). In a hypothetical closed three-edge walk, let k be the number of Frobenius steps. Since the actions commute, the product is sigma^j*pi, where j is a sum of k signs and pi is a product of 3-k transpositions. If k=0, pi is odd, so cannot fix t by freeness. If k=1, j=+/-1, pi is even of order 1,2,3, so raising the fixing operation to ord(pi) would imply absolute degree at most 3. If k=2 and j=0, pi is a transposition, impossible; if j=+/-2, its order 2 gives absolute degree at most 4. If k=3, pi is identity, j is +/-1 or +/-3, so degree at most 3. All these low degrees are impossible: c(t) belongs to K intersect GF(2)(t) and is not in GF(2), so the intersection has degree at least two over GF(2), while t has relative degree at least three over K. The absolute degree of t is therefore at least six. There is no outside triangle. For a triangle containing one subfield vertex and two outside vertices t,u, the unique canonical subfield neighbors would have to agree: c(t)=c(u). None of the six transpositions fixes c, and neither Frobenius nor inverse Frobenius fixes a c outside GF(2). This is impossible. A triangle containing two subfield vertices and one outside vertex is also impossible by uniqueness of the canonical subfield neighbor.

Finally, on the finite set of free S4 orbits Frobenius permutes the orbits. A connected component of the canonical outside graph consists of one cycle of ell orbits, since the six transpositions generate S4. For a point t of the first orbit, sigma^ell(t)=pi(t) for a unique pi in S4. Iterating and commuting the actions shows sigma^(ell*k)(t)=pi^k(t); to fix t the exponent must first be divisible by ell and then by ord(pi), by freeness. Thus the absolute degree D is exactly ell*ord(pi), independent of the vertex in the component. The component has size 24ell, proving all claims.

## Scope

The full compatibility graph can in principle have additional edges beyond this canonical graph; no universal equality is asserted. The free S4 action, divisibility, canonical triangle obstruction, and component-size theorem are analytic. They explain the observed 168=24*7, 720=24*30, 144=24*6, and 600=24*25 genuine closure counts and give a practical route to classify large-degree branches without enumerating their full fields. Independent review and external priority remain open; no new verified-original count.

**Application:** the [complete (3,7) spectrum](yoshiara-37-all-dimensional-agent6.md) uses exactly one witness per component to generate all 240,1464,3264,10608 genuine roots in absolute degrees 40,122,136,884, checks all compatibility using just 6,12,24,12 Frobenius representatives, and excludes cross-branch edges by degree divisibility. This yields the full all-e higher spectrum for that pair.
