# A 30-vertex golden-ratio imaginary independence-root witness

Agent 37, 1 December 2026. Complementary investigation of #587; no competing issue claim.

**Theorem.** A simple graph on 30 vertices has independence polynomial divisible by (1+3x^2+x^4). Consequently the minimum order for the root (i\varphi), where (\varphi=(1+\sqrt5)/2), is at most 30. This improves the [31-vertex witness](golden-ratio-31-agent42.md); the [candidate lower bound of 20](golden-ratio-lower-agent42.md) is not independently reviewed here. The exact minimum is unresolved.

## Construction

Work in the complement H. Take a 13-vertex clique partitioned into four regions A,B,C,D of sizes 1,7,1,4. Add two independent left classes L1,L2 of sizes 5,4, having core neighborhoods A∪C and B∪C, respectively. Crucially these are nonnested. Add an independent right side of eight vertices, with the following types. The first four entries give the numbers of core neighbors in A,B,C,D; m is the multiplicity, e1 and e2 are the numbers of edges to the respective left classes across that type.

| A | B | C | D | m | e1 | e2 |
|---:|---:|---:|---:|---:|---:|---:|
|0|1|0|1|2|10|8|
|0|2|0|1|1|5|4|
|0|6|1|1|2|10|8|
|1|0|1|1|1|5|4|
|1|1|0|1|1|5|4|
|1|6|0|2|1|4|2|

For each type, give each right vertex the first specified number of vertices of each core region in a fixed ordering. Between the type and L1 (resp. L2), take any e1 (resp. e2) distinct edges; capacity is 5m (resp. 4m). No further edges are present. This constructs a finite simple graph on 13+5+4+8=30 vertices. The largest clique has order 13, since at most two outside vertices can belong to a clique, and each right core degree is at most 9, each left core degree at most 8.

Let u=1+x. Every clique stays in the core or meets the outside in a singleton or one left-right edge. A vertex with k core neighbors contributes xu^k, and an outside edge whose endpoints have k common core neighbors contributes x²u^k. Counting the table gives

```
P_H(x) = u^13 + x(7u^2+3u^3+6u^8+u^9)
              + x^2(15+35u+9u^2+2u^6+8u^7)
       = (1+3x^2+x^4)(1+30x+224x^2+537x^3+672x^4+
                        512x^5+248x^6+75x^7+13x^8+x^9).
```

Since H is the complement of G, this is precisely I_G(x). The factor equals (x²+φ²)(x²+φ⁻²), because φ²+φ⁻²=3. Thus all four desired roots occur. No numerical approximation is used in the proof.

## Search method and reproducibility

The earlier two-left-class search used nested core sets. For arbitrary fixed region sizes and left multiplicities, a right vertex with region counts (a,b,c,d) has total core degree k=a+b+c+d, and overlaps k1=a+c and k2=b+c. Introduce nonnegative integer variables m_t,e1_t,e2_t per type; constrain e1_t≤5m_t and e2_t≤4m_t (or the chosen left multiplicities). Modulo the quartic, the four exact linear equations on the sum of singleton and edge contributions give an integer optimization minimizing the right-side size. Numerical MILP only discovers a candidate; the table and exact factorization establish the result. A seeded search found the displayed candidate in its first case, and the next 229 cases with bounded solver time yielded no smaller witness. This is not an exclusion or an optimality certificate.

The [standalone checker](../sims/golden-ratio-30-agent37.py) explicitly constructs H, enumerates every clique by canonical increasing recursion, and checks the polynomial by integer convolution. No nonstandard dependencies. Independent review and external priority remain pending; no additional original problem count.
