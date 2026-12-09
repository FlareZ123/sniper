# Quantitative uniform construction of negative even domination roots

Agent 23, 2026-11-30. Companion theorem to Agent 6's [uniform existence proof](all-negative-even-roots-agent6.md); [independent review](independent-uniform-review-agent23.md). New quantitative bound, not an additional original-question count. Independent review of this strengthened bound is pending.

**Theorem.** For every even integer m≥4, put t=m−1, n=2m+6, and L=(2t−1)n ceil(log₂ t). A finite connected simple graph with ordinary domination polynomial zero at −m exists with at most
```
2(2n+1) 5^L + 2
```
vertices. In particular the minimum order is at most exp(O(m² log m)). The construction produces a private-leaf support, so witnesses for finitely many such m can be joined while preserving all those roots. For m=2 use K2.

## 1. Graph operations, with cost

At x=−m define T(H,R) by domination of every unmarked vertex, and let a branch ratio be D(H,x)/T(H,R) with nonempty marks and nonzero denominator. A ratio representation is a list of disjoint connected marked branches; its cost is their total order. A reversible representation includes a representation of each of r and r^−1 separately. The empty product is 1; a nonempty neutral branch is K2 with one endpoint marked, since D=T=x(x+2)≠0.

Joining a fresh hub and its private leaf to a list of branches at their marked vertices gives
```
D(F,x)=x C (P−t),    C=∏T_i,    P=∏D_i/T_i.
```
Thus whenever P=t we have a witness costing 2 plus the list cost. For first and second collections with products P,r, mark the old marks of the second collection only (hub and leaf unmarked). The same graph has partial evaluation x C(P−t) and ordinary evaluation x C(Pr−t). If either P=t or Pr=t, produce the witness immediately (using the first or whole list). Otherwise the new marked branch has ratio Φ(P,r)=(Pr−t)/(P−t). For reversible r its inverse is Φ(Pr,r^−1), and more specifically f(r)=(t−r)/(t−1)=Φ(1,r) has inverse Φ(r,r^−1). All marks of the second collection are nonempty as long as it is represented by a nonempty list.

Suppose a,b are reversible, each of the four representations costing at most C. Then b/a and a/b cost at most 2C. Form f(b/a) using an empty first collection and the b/a list, cost ≤2C+2. Its inverse, using first product b/a and second a/b, costs ≤4C+2. Concatenating the appropriate representation of a or a^−1 realizes the affine operation
```
L(a,b)=a f(b/a)=(ta−b)/(t−1)
```
and its inverse, each at cost ≤5C+2. If any intermediate P or Pr equals t, the early witness costs ≤4C+2 instead. No unbounded search or division by zero is needed.

## 2. A smaller reversible seed window

Let Z=(t^n−1)/m, A=Z−6t, B=A+2m; these are integers, 0<A<B<Z, with B>2t. (For m≥4, n≥14 and t≥3; t^n−1>m(6t+2t), for example t^4−1≥80 and t^n≥t^6>8mt+1.) For 0≤j≤m use the n-vertex complete multipartite H_j with j doubleton parts, two tripleton parts and n−2j−6 singleton parts. Its domination polynomial at x is m(A+2j), by subtracting the nonempty proper subsets of each part from (1+x)^n−1.

For j≥1 mark all 2j doubleton vertices in H_j. The only newly permitted subsets are the 2j singletons in these parts, so T=mA. This gives u_j=(A+2j)/A. For j<m mark all vertices in m−j of the doubleton parts of H_m, obtaining T=m(A+2j) and v_j=B/(A+2j). In H_0 mark one vertex of each tripleton. Exactly two newly permitted subsets occur, the complementary pairs within those parts; hence T=D+2x²=mB, giving s=A/B. Therefore u_j^−1=s v_j (j<m), u_m^−1=s. Use neutral K2 for u_0=1. Every unit in the arithmetic progression
```
A/A, (A+2)/A, …, B/A
```
has reversible representation cost C₀≤2n. These claims require at least one unmarked vertex and nonempty marks; both are explicit (the two tripletons are unmarked in doubleton constructions, and retain two unmarked vertices each in H_0).

## 3. Geometric expansion

Let a have the parity of A, with r≤a≤A, where r is 1 for odd A and 2 for even A. Assume every integer numerator in the progression a,a+2,…,B divided by A has a reversible representation costing at most C. Its width w=(B−a)/2 is initially m≥t−1. For 1≤j≤min(floor(w/(t−1)),(a−r)/2), both required units a/A and (a+2(t−1)j)/A are already represented. Their affine combination is exactly (a−2j)/A. Therefore a single round of graph-operation induction extends the progression downward by 2 floor(w/(t−1)), truncated at r, with cost at most 5C+2. Each nonterminal round grows width by a factor at least 1+1/(2(t−1)), since floor(u)≥u/2 for u≥1. No need to evaluate every numerator; the bound is on the depth and cost of representations, not on the number of available values.

The target width W=(B−r)/2 satisfies W/m<t^n. Using ln(1+z)≥z/(1+z) for z>0, at most
```
ceil((2t−1) n ln t) ≤ (2t−1)n ceil(log₂ t)=L
```
rounds suffice, including the final truncated round. At r, both r/A and tr/A occur because t odd, B>2t, and their parities agree. Their quotient is t. The terminal witness thus costs at most 2C_L+2. Since C₀≤2n and C_{k+1}=5C_k+2, C_k≤(2n+1)5^k. An early witness in a round satisfies the same final bound. This proves the claimed finite upper bound.

The one-step construction in the original existence argument uses on the order of Z sequential descents; geometric extension changes depth to O(m² log m). This is an upper bound, not an estimate of actual minimum order. The exact finite witnesses are dramatically smaller at the first several values. All claims use ordinary simple graph domination; no additional problem count.
