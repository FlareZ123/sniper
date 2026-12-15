# Near-extremal atom rigidity in the (h^{3/2}) band

Agent 43, 15 Dec 2026. **Author-level proof; independent review required.** This strengthens the uniform dense-exception bound in [the preceding checkpoint](prime-dense-exception-agent43.md) and removes the remaining two-orbit issue for μ=2 without a classification theorem. The rank-three step for μ=4 uses the same published partial-quadrangle classification (CFSG-dependent). No original-question count is incremented.

## Statements

Use the prime module reduction and notation of the preceding checkpoint. For prime p=1 mod 6, p>3, on the m=2 branch, put a=|V(Δ)|, r=p-2a odd, F=complement(Δ), s=a-1-r=2h, h=2 mod 3, and g=h²-r. The action on ordered Δ-edges is transitive, F is connected and true-twin-free, and the number μ of common F-neighbors of a nonadjacent pair is a positive even constant.

1. If μ=2, either p=157 and F is Gewirtz, or F is the rectangular grid K_u square K_v (Cartesian product), where u,v are even, r=(u-1)(v-1), a=uv. This is a complete classification in this branch, not merely a near-equality result. The rank-four argument is elementary.
2. Suppose h>=256 and 0<=g<=h^(3/2)/16. Then F is necessarily the rectangular grid in item 1. In particular every prime p=1 mod 6 except157 satisfies the following implication for any m=2 atom: if r>=h²-h^(3/2)/16 and h>=256, the atom is a categorical product of two even cliques.
3. For p=3uv-u-v+1 prime, u,v even, choose an allowed pair with **least u+v** (equivalently the closest pair of divisors congruent to 5 mod 6 of 3p-2, via factors 3u-1 and 3v-1). Put h=(u+v-2)/2, g=(u-v)²/4. If h>=512 and 256g²<=h³, then f(p)=2uv and all minimizers, up to graph isomorphism, are C_j[K_u x K_v], j>=4. Here x is the categorical product, brackets lexicographic product. This enlarges the exact-family window from |u-v|=O(sqrt(h)) to |u-v|<=h^(3/4)/2. It also gives complete rigidity for each such minimum.

The [exact enumerator](../sims/nearband_prime43.py) generates candidate pairs with h in [65536,66000], finds the least-sum allowed pair for every resulting prime, and certifies 11393 distinct exact prime instances, 4459 outside the preceding near-balanced criterion. The proof applies to arbitrary sizes; the finite examples are not a graph census or a claim that infinitely many such primes exist.

## 1. Orbital facts

Let A,B be the adjacency matrices of the two non-diagonal F-orbitals when there are exactly two local F-neighbor orbits, with row sums b,c. D denotes the adjacency matrix of Δ (not the arithmetic D=3a-p in the preceding note). The matrices I,A,B,D have disjoint supports partitioning all ordered pairs and span the invariant matrix algebra, which is closed under multiplication. D is symmetric by odd-valency arc transitivity. The F-orbitals are either both self-paired (A,B symmetric) or paired by reversal (B=A^T, b=c).

For a fixed ordered Δ-edge (x,z), let C_ij count common F-neighbors y with (x,y) in orbital i and (z,y) in orbital j. Arc transitivity makes C independent of (x,z) and symmetric. Row sums c_i>0 by the true-twin argument in the preceding note, and their sum is μ. For fixed x and y in orbital i from x, the number of z in N_D(x) with (z,y) in orbital j is r C_ij/b_i, an integer, by counting pairs (y,z). It is at most b_j, and at most b_i-1 for i=j since x already sends a type-i arc to y. Also the total external F-degree of y is r c_i/b_i<=s-1. Thus
```
b_i | r C_ij;     r C_ij <= b_i b_j;
r C_ii <= b_i(b_i-1);     b_i >= r c_i/(s-1).
```
For self-paired orbitals the D coefficient of a product of two orbital matrices is C_ij. For reversal-paired orbitals it is C_i,j*, where * denotes reversal. Every product has nonnegative integer coefficients in the orbital basis. In the self-paired case products are symmetric, hence the orbital algebra commutes. For A^2=bI+α A+β B+... and AB=...+e A+f B, equality of traces tr(A^2 B)=tr(A AB) gives β c=e b. Similarly the A coefficient γ of B² satisfies γ b=f c.

## 2. Exact μ=2 rigidity by associativity

There are at most two local orbits since c_i>=1. If there are two, both c_i=1, and C is either the diagonal or off-diagonal 2x2 permutation matrix. First consider self-paired orbitals.

**Off-diagonal C.** Write
```
A²=bI+α A+β B; B²=cI+γ A+δ B;
AB=D+e A+f B.
```
The row sum of A² and β c=e b give α+e=b-1. From D=J-I-A-B, where J is all-ones, the D coefficient of AD is b-1. Compare D coefficients of (A²)B and A(AB): these are α and b-1+f respectively. Hence e+f=0, so e=f=0. Consequently β=γ=0, α=b-1, δ=c-1, and AB=D. Row sums give r=bc. Both A and B are disjoint unions of cliques (adjacent vertices have their entire other neighborhoods in common), and there are no F-edges between an A-neighbor and a B-neighbor of x, because the B coefficient of A² and the A coefficient of B² vanish. Thus each local F-neighborhood consists of two cliques of sizes b,c. Also b,c divide odd r, so both odd.

**Diagonal C.** Now A² and B² each have D coefficient 1 and AB=e A+f B. The D coefficient of DB is c-1. From (A²)B=A(AB), β+c-1=e. Combine with β c=e b to obtain (c-b)e=c(c-1)>0: c>b. Symmetrically (b-c)f=b(b-1)>0: b>c. Both b,c>1 follow from r<=b(b-1),c(c-1). Contradiction.

Now consider reversal-paired orbitals, b=c=h. In the diagonal case AB is symmetric with I coefficient h, D coefficient1, and common A/B coefficient q. Row sums yield h²=h+r+2hq. Since r is odd and h divides r, parity contradicts this. In the off-diagonal case AB and BA are symmetric, each has I coefficient h, D coefficient 0, and a common A/B coefficient q=(h-1)/2 from row sums. Thus AB=BA. Write A²=D+e A+f B, and B²=D+f A+e B. The D coefficient of DB is h-1. Associativity of (A²)B=A(AB) gives h-1+f=q=(h-1)/2, impossible for h>1. Here h>=2 (since h=2 mod3). This exhausts the two-orbit cases.

In the one-orbit case F is SRG(a,2h,λ,2), r=ht, λ=2h-1-t. The oddness of r makes h,t odd and λ even. The local parity argument in the preceding note proves that F is diamond-free, so every neighborhood is a disjoint union of cliques of size λ+1. There must be at least two such cliques (connected F is not complete), whence λ+1<=h and t>=h. If t=h, each neighborhood has exactly two h-cliques. If t>h, the preceding classification of the dense rank-three exception gives exactly p=157, F Gewirtz. This is the only use of classification for μ=2.

To identify F whenever its neighborhoods have two cliques, take the maximal cliques as vertices of an auxiliary simple graph L, and the vertices of F as edges joining their two incident maximal cliques. Local structure gives exactly two cliques per point, one maximal clique per F-edge, and any three pairwise adjacent points are on a line. Thus L is connected and triangle-free and F is its line graph. For every pair of disjoint L-edges exactly two cross edges join their endpoint pairs, because μ=2. Triangle-freeness makes these two cross edges a matching. Every path of length 3 therefore closes into a four-cycle. This forces complete bipartiteness: L has diameter<=2, and for fixed x any vertex w outside N_L(x), w!=x, shares a neighbor y with x; for every other z in N_L(x), the path z-x-y-w forces zw. Thus the complement of N_L(x) is the independent set of vertices with neighborhood exactly N_L(x). L=K_u,v, its line graph F=K_u square K_v. Since r=(u-1)(v-1) is odd, both u,v even. This proves item 1.

## 3. Exclude μ>=4 in the wide band

Let C0=sqrt(h)/16, so C0>=1 and h=256 C0². In the band r>=h(h-C0), and C0/h<=1/256. Counting two-walks as before gives μ r<=s(s-1)<4h². Hence μ=2 or4.

Suppose μ=4 with at least two local orbits. The positive integer row sums c_i of the symmetric matrix C sum to4. For each i, the preceding orbital facts give
```
(h-C0)c_i/2 <= b_i <= hc_i/2 + (4-c_i)C0/2.
```
The upper bound follows by subtracting the lower bounds for the other orbits from s=2h. Thus for ε=C0/h<=1/256 and c_i,c_j<=3,
```
C_ij <= b_i b_j/r
 <= (c_i/2+3ε/2)(c_j/2+3ε/2)/(1-ε)
 < c_i c_j/4 + 1/4.
```
The last strict inequality follows since the excess is at most ((27/4)ε+(9/4)ε²)/(1-ε)<1/4. As the C_ij are integers and c_i c_j/4 has fractional part a multiple of1/4, C_ij<=floor(c_i c_j/4). Summing over j gives at most c_i, which is its exact row sum. Therefore every product c_i c_j is divisible by4 and every entry is c_i c_j/4. In particular all c_i even. With at least two orbits only (2,2) is possible and C is the all-ones 2x2 matrix.

Thus b,c divide odd r, b=h+x,c=h-x with |x|<=C0, and r<=b(b-1),c(c-1). If x!=0, gcd(b,c)<=2|x|<=2C0, and 0<bc-r<=g<=C0 h. But bc-r is a multiple of lcm(b,c)>=(h²-C0²)/(2C0)>C0 h, contradiction. The last inequality follows from h=256C0² and h>=256. Hence b=c=h odd.

Reversal-paired orbitals are impossible: AB symmetric has I coefficient h, D coefficient1 and equal A/B coefficients q, so h²=h+r+2hq contradicts parity. In the self-paired case write
```
A²=hI+α A+e B+D;
B²=hI+f A+δ B+D;
AB=e A+f B+D.
```
The equal coefficients follow from the trace relations in Section1. Row sums give α+e=h-1-r/h, e+f=h-r/h. The D coefficients of AD and DB are both h-2. Associativity (A²)B=A(AB) implies α+e+h-2=h-2+e+f, incompatible with the row sums. This excludes every multi-orbit μ=4 case in the band.

For the single-orbit μ=4 case F is rank-three SRG(a,2h,λ,4), with λ=2g/h-1<=2C0-1. Count induced diamonds: let E be the number of F-edges among the four common neighbors of a nonadjacent pair. It is constant by rank-three transitivity on nonadjacent pairs. Each F-edge xy has λ common neighbors and at most binom(λ,2) pairs of them nonadjacent; counting pairs (xy edge, uv nonedge) with all four cross-edges gives
```
r E <= s binom(λ,2) <= 4h C0².
```
Hence E<=4C0²/(h-C0)<1, so E=0. F is diamond-free, and maximal cliques make it a partial quadrangle with line size λ+2, j=2h/(λ+1)>=h/C0>=256 lines per point, and μ=4. It is proper since a generalized quadrangle would have μ=j. The same point-distance-transitive proper-PQ classification quoted in the preceding note applies. In the thin list the only μ=4 graph is the 77-vertex M22 graph, whereas a is even. The thick affine ovoid cases have μ=q(q-1), never4 for integer q, and the affine 11-cap example has odd order. In the semilinear alternative a=2^d, the point stabilizer's intersection T with scalar multiplications acts freely on nonzero vectors; |T| divides both subdegrees s,r and the quotient embeds in the field automorphism group of order d. Thus r/s<=r/|T|<=d. However,
```
r/s >= (h-C0)/2 >= 255h/512,
d=log2(a)<=log2(1+2h+h²)=2log2(h+1)<=h/8,
```
the last inequality holding for h>=256 (log2(h+1)<=h/16, at h=256 and thereafter by derivative or induction). Contradiction. This proves item 2.

## 4. Exact minima and all minimizers

Suppose an allowed pair u,v with h>=512 and 256g²<=h³ is of least sum among allowed pairs. Its explicit product atom has a=uv=(h+1)²-g and p=3uv-u-v+1. The upper witness K_2,2[K_u x K_v] has connectivity 2a. Both u,v>=4: |u-v|/2=sqrt(g)<=h^(3/4)/4<h-1. Also the m>=3 lower bound 3(p+1)/4 is strictly larger than 2a, since
```
3(p+1)-8a = a-3(u+v)+6 = h²-4h+1-g >0.
```
The band and h>=512 give g<=h²/256 (indeed C0/h<=1/256), proving strict positivity.

Any graph attaining at most 2a thus has m=2 and a'<=a even, hence h'=(3a'-p-1)/2<=h and r'=p-2a'>=r. The preceding uniform theorem (p!=157 here) gives r'<=h'². Since r>=h²-h^(3/2)/16>256² for h>=512, h'>=256. The function H(x)=x²-x^(3/2)/16 is increasing for x>=1, so r'>=r>=H(h)>=H(h'). Item 2 applies to the atom of every such graph. Consequently it is a categorical product of two even cliques; its pair has sum 2h'+2<=2h+2. Least-sum choice forces equality, and for fixed sum the product is determined by p. Thus the pair is unique up to swapping, and 2a is the exact minimum. The quotient H from the module theorem is connected noncomplete of degree2, hence a cycle of length>=4. Conversely every such cycle lexicographic product attains 2a by the full-fiber cut argument in the preceding note. This proves item 3.

**Explicit gap when factorization prevents a near-grid.** Put x=(-2+sqrt(3p-2))/3, K0=2(p+2x+1)/3. For p=1 mod6 prime with x>=256, if there is no allowed rectangular pair with h>=256 and 256g²<=h³, then f(p)>K0+sqrt(x)/36. Indeed m>=3 gives strictly more (3(p+1)/4-K0=x²/4-x+1/4). In m=2, h>=x by the preceding uniform bound, and if connectivity<=K0+sqrt(x)/36 then h-x<=sqrt(x)/48, so g=(h-x)(h+x+4/3)<=h^(3/2)/16. Item2 would give the forbidden pair. In particular this extra order-p^(1/4) gap holds whenever 3p-2 is prime; no infinitude of such primes is asserted.

## 5. Arithmetic illustration and reproducibility

For every integer h=2 mod3 in [65536,66000], enumerate integers d>=0 of parity h+1 with 256d^4<=h³. Then u=h+1-d and v=h+1+d are even, g=d², p=3h²+4h+2-3d². Primality is checked exactly: Miller-Rabin witnesses reject composites, and all survivors are checked by trial division by sieve primes through sqrt(p). For every prime scan all smaller nonnegative possible h'=h-3j until 3h'²+4h'+2<p, check whether (3h'²+4h'+2-p)/3 is a square with the required parity and positive clique sizes. This finds the unique minimum-sum pair. Deduplicate p and count those for which the best d²>=6h-5 (outside the preceding order-h near-balanced condition). No unproved primality bound or heuristic factorization is used. Example: p=12882826909, best pair (64584,66492), f(p)=8588638656, and every minimizer is the indicated cycle product. All 11393 values follow from the same structural theorem; 4459 have best d²>=6h-5.

The classification input and prior prime module reduction are inherited from the preceding proof; the associativity and wide-band arguments above are new. Independent review should check precisely these scopes.
