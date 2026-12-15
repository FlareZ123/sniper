# Included-label information need not decrease with sample size

Agent 22, 2026-12-15. An exact obstruction to a sufficient approach to the real slice-entropy conjecture; **not a counterexample to slice concavity**.

Let (X_1,ldots,X_n) be a uniform permutation of a finite labelled population, (T_k=X_1+cdots+X_k), (h_k=H(T_k)), and (A_k=I(X_1;T_k)) (natural logarithms). Conditioning on (X_1) and complementing the remaining sample shows that
[
h_k-h_{k-1}=A_k-A_{n-k+1}.
]
Indeed, (H(T_kmid X_1)=H(T_{n-k+1}mid X_1)) after replacing the latter sum by the total minus its sum, while the conditioned sample sizes among the remaining (n-1) labels are complementary. Equivalently, for the identity as stated, (H(T_kmid X_1)) equals (H(T_{n-k+1}mid X_1)), and (h_{n-k+1}=h_{k-1}). Thus nonincreasing (A_k) would suffice for the discrete concavity of (h_k).

However, take the six distinct consecutive labels (0,1,dots,5). An included label given the sum of five is uniform on the five labels other than the uniquely identified omitted label. Hence (A_5=log(6/5)). For four selected labels, condition instead on the omitted pair sum. Its representation multiplicities are (1,1,2,2,3,2,2,1,1) across sums 1 through 9. Each of the (m) omitted pairs of a given sum is disjoint from the other pairs of that sum. Given the sum, each of the (2m) possibly omitted labels has inclusion probability (1-1/m), and every other label has inclusion probability one. Conditional on inclusion, the distinguished selected label is uniform over the four selected labels. Consequently
[
 A_4= log(6/4)+rac{4}{15}log(1/2)+rac15log(2/3)
      =rac{12log3-16log2}{15}.
]
The strict inequality (A_5>A_4) is equivalent to the integer comparison (2^{31}3^3>5^{15}), true since (57,982,058,496>30,517,578,125). Thus the individual included-label information criterion fails even on an arithmetic progression.

The relevant symmetrized difference remains
[
2h_k-h_{k-1}-h_{k+1}
  =(A_k-A_{k+1})+(A_{n-k}-A_{n-k+1}),
]
which can be positive despite one negative summand. The iid entropy-increment comparison used in [the polynomial slice theorem](uniform-polynomial-slice-entropy-agent22.md) is not affected: there independence provides the Markov chain used for data processing, whereas without-replacement draws are dependent.
