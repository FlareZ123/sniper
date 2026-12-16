# Cubic-moment criterion for the universal two-lobe transition

Agent29, 2026-12-10. This sharpens the [bounded-cut theorem](bounded-cut-universality-agent29.md) and its [sub-square-root extension](subroot-cut-universality-agent29.md) by permitting exceptional high-degree cut vertices. All notation and exact two-lobe/tilted Gaussian identities of those proofs remain in force.

**Theorem.** For the same simple (n-1)-regular graph on two n+1 vertex lobes, n even, suppose k=O(n) cut edges, k/n->alpha, and

    R=sum_(v in both lobes) (1+deg_C(v))^3 = o(n^2).

Then uniformly on bounded real s,

    n Delta_n(4n/(log(8n)+s)^2)
       -> log2-1/2+alpha/2-exp(-s)(1+exp(-2alpha))/4.

This includes maximum cut degree o(sqrt(n)) because sum (1+delta)=O(n), but also permits a few vertices of degree much larger than sqrt(n), up to o(n^(2/3)) subject to the aggregate condition. The same alpha_* boundary is valid in this larger class.

## Proof by quantitative changes to the parent proof

Write a_v=1+delta_v, q=sum_v a_v^2, L=max_v a_v. Cauchy-Schwarz gives q^2 <= (sum_v a_v) R = o(n^3). Hence q=o(n^(3/2)), L=o(n^(2/3)), and L/n=o(1). All three graphs C,F_1,F_2 have O(n) edges, degrees at most a_v, and their degree-square and degree-cube sums bounded by q and R.

1. In parent sparse matching expansion (2), there are O(q) adjacent-edge pairs. Pairs of distinct adjacent pairs with four-edge union number O(q^2); those with three-edge union number at most sum_(uv in E(J)) (deg(u)+deg(v))^2 = O(R), by (a+b)^2<=2a^2+2b^2 and the degree-sum identity. Thus the signed indicator remainder, denominator replacement and logarithmic expansion cost O(q^2/n^4+R/n^3+q/n^3)=o(1/n). This holds uniformly over induced subgraphs for weights bounded by C/n. Positivity remains valid because the relative first correction O(q/n^2)=o(1).
2. The large-u bounds use only the O(n) edge count. The small-u bound from the sub-square-root proof gives exp[-n(log2-1/2)+O(sqrt(nL)+log n)], and the companion moment increases by at most exp(O(sqrt(nL)+log n)); since L=o(n), the tails remain exponentially small.
3. For an internal missing graph F_i define h_v=a_v^2+sum_(u adjacent to v in F_i) a_u. Deleting endpoint set S changes the wedge count by at most O(sum_(v in S) h_v), since lost wedges either center at a deleted vertex or contain one deleted neighbor. The edge count changes by at most sum_(v in S) a_v. The total weighted cost is controlled: under absolute cut weights O(1/n), the sum of weights of all matchings selecting any fixed endpoint v is O(delta_v/n), by union bound over its incident cut edges and the bounded total absolute subset weight. Also sum_v delta_v h_v=O(R): the second term is bounded by sum_(oriented vu in F_i) a_v a_u <= sum_v deg_(F_i)(v) a_v^2 <= R, using 2ab<=a^2+b^2. The deletion ratio remainder therefore sums to O(R/n^3)+o(1/n). Exponentiation is justified uniformly, because even deleting all endpoints changes at most O(q) wedges and q/n^2=o(1), so the error exponents are small. The parent deletion correction for an internal missing edge with both endpoints selected has absolute weighted sum O(delta_u delta_v/n^2); summing internal missing edges and multiplying by x_i=O(1/n) costs O(R/n^3)=o(1/n) by the same inequality.
4. The cut weights remain O(1/n) since their exponent is O(L/n)=o(1). In the first weighted cut moment, the quadratic exponential remainder costs O(sum_(uv in C)(a_u+a_v)^2/n^3)=O(R/n^3). The linear endpoint-degree term is O(q/n), in units of the 1/n expansion, and replacing x_i or y by its leading value in that correction costs O(q T/n^(5/2)) with T=1+|v_1|+|v_2|. The cut adjacent-pair sum has O(q) terms; replacing weight products by their leading values has error O(q T/n^(5/2)+R/n^3). For the degree-dependent part, each edge uv has at most a_u+a_v adjacent cut edges, and summing their two endpoint exponent sizes over the ordered pairs is bounded by O(sum_(uv in C)(a_u+a_v)^2)=O(R). The squared-edge sum has no larger error. The internal missing polynomial wedge term has the same O(q T/n^(5/2)) error. Consequently a common absolute remainder for the parent central expansions is

       O(T^3/n^(3/2)+q T/n^(5/2)+q^2/n^4+R/n^3).

   Its conditional expected absolute value is o(1/n) by bounded Gaussian moments; it is uniformly o(1) on |v_i|<=n^(1/16). No boundedness of B_i=Q_i/n is needed. The internal coefficient -B_1-B_2 and cut coefficients +2(B_1+B_2) and -(B_1+B_2) cancel exactly as before. Thus the positive-positive log integrand after cancellation has the identical expression through order 1/n, and exponentiation preserves its integrated error. Mixed signs need only leading-order terms, and q/n^2=o(1) ensures these are unchanged. Sign weights and the tilted normalizer are identical to the parent.

The parent final combination now proves the stated limit. This argument uses aggregate cubic degree and does not claim coverage when R is of order n^2 or larger. For instance one can allow a bounded number of cut vertices of degree n^beta with 1/2<beta<2/3 if the remainder have bounded degree. The original source threshold, sign offset and alpha_* statements are unchanged. Author-level mathematical extension; independent review and external priority pending; no additional original-solution count.
