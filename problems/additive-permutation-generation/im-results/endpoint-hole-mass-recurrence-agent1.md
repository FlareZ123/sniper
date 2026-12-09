# Exact defect recurrence and the endpoint hole-mass statistic

**Status:** rigorous combinatorial reduction; not a solution of the endpoint problem.

This note isolates one local observable whose control would propagate the normalized matching coefficient through the high-activity boundary layer. It is intended to complement, not replace, the existing grand-canonical determinant and normal-constraint analyses.

## 1. Setup

Let (H=(Asqcup Bsqcup C,E)) be the weighted tripartite hypergraph of the additive-permutation problem, with (|A|=|B|=|C|=n). Write (lambda_e>0) for the existing product weights. They satisfy
[
sum_{e
i v}lambda_e=1quad(vin Asqcup Bsqcup C),
qquad sum_{ein E}lambda_e=n.
]

For a matching (J), write (w(J)=prod_{ein J}lambda_e). Let
[
W_k=sum_{Jinmathcal M_k}w(J)
]
be the weighted (k)-matching coefficient. If (|J|=n-m), its uncovered vertices form a triple (S(J)=(S_A,S_B,S_C)) with (|S_A|=|S_B|=|S_C|=m). Since every edge has additive sum zero, every such (S(J)) has total label sum zero.

For any admissible balanced zero-sum triple (S), define
[
W(S)=sum_{substack{J	ext{ perfect matching}\	ext{on }V(H)\	ext{avoiding }S}}w(J).
]
Thus (W_{n-m}=sum_{Sinmathcal H_m}W(S)), where (mathcal H_m) is the family of balanced zero-sum triples of (m)-subsets. Let (mu_m(S)=W(S)/W_{n-m}).

For a hole triple (S), put
[
Lambda(S)=sum_{substack{ein E\esubseteq S}}lambda_e.
]
This is the total available edge weight entirely inside the holes.

## 2. Exact extension identity

**Lemma 1.** For (0le m<n),
[
(n-m+1)W_{n-m+1}
=
sum_{Jinmathcal M_{n-m}}w(J)Lambda(S(J)).
]
Equivalently,
[
oxed{quad
(n-m+1)rac{W_{n-m+1}}{W_{n-m}}
=mathbb E_{mu_m}Lambda(S).
quad}
]

**Proof.** Count pairs ((J,e)) where (J) is a matching of size (n-m) and (e) is an edge disjoint from (J). The pair has weight (w(J)lambda_e). Summing first over (e) gives the right-hand side. Alternatively, (Jcup{e}) is a matching of size (n-m+1), and every such larger matching is obtained exactly (n-m+1) times by deleting one of its edges. This gives the left-hand side. (square)

There is also an exact pointwise cavity identity. For an edge (e), let (J') be sampled from the weighted matching measure on (mathcal M_{n-m+1}). Then
[
mathbb P_{mu_m}(esubseteq S)
=
rac{W_{n-m+1}}{lambda_e W_{n-m}}
,mathbb P(ein J').
]
Indeed, adding (e) to a matching whose holes contain (e) is a weight-(lambda_e)-preserving bijection onto matchings of size (n-m+1) containing (e).

## 3. Exact uniform reference expectation

Let (U_m) be uniform on (mathcal H_m), and define
[
h_{n,m}=rac{|mathcal H_m|}{inom{n}{m}^3},
qquad h_{n,0}=1.
]
For every edge (e=(a,b,c)), fixing (esubseteq U_m) leaves three ((m-1))-subsets whose combined label sum must be zero. Therefore
[
mathbb P(esubseteq U_m)
=
left(rac mnight)^3rac{h_{n,m-1}}{h_{n,m}}.
]
Using (sum_elambda_e=n), we obtain the exact formula
[
oxed{quad
mathbb E_{U_m}Lambda(S)
=
rac{m^3}{n^2}rac{h_{n,m-1}}{h_{n,m}}.
quad}
]

This uses the exact subset-conditioned quantity (h_{n,m}), not the with-replacement Poisson constraint probability. The distinction matters outside the small-defect range.

## 4. Normalized coefficient recurrence

The complete tripartite reference coefficient is
[
B_{n,k}=rac{(n!)^3}{(n-k)!^3,k!,n^{2k}}.
]
It satisfies
[
rac{B_{n,n-m+1}}{B_{n,n-m}}
=rac{m^3}{(n-m+1)n^2}.
]
Define the exact subset-normalized coefficient
[
b_{n,m}
=
rac{W_{n-m}}{B_{n,n-m}h_{n,m}}.
]

**Theorem 2.** For (1le mle n),
[
oxed{quad
rac{b_{n,m-1}}{b_{n,m}}
=
rac{mathbb E_{mu_m}Lambda(S)}
     {mathbb E_{U_m}Lambda(S)}.
quad}
]

**Proof.** Apply Lemma 1 and the ratio formula for (B_{n,k}):
[
rac{b_{n,m-1}}{b_{n,m}}
=
rac{n^2}{m^3}
mathbb E_{mu_m}Lambda(S)rac{h_{n,m}}{h_{n,m-1}}.
]
The uniform expectation in Section 3 gives the claimed identity. (square)

In particular, for every (M),
[
rac{b_{n,0}}{b_{n,M}}
=
prod_{m=1}^{M}
rac{mathbb E_{mu_m}Lambda(S)}
     {mathbb E_{U_m}Lambda(S)},
qquad
b_{n,0}=rac{W_n}{B_{n,n}}.
]
Thus a sufficient condition for transporting a coefficient asymptotic from (M=M_n) to the perfect-matching endpoint is
[
sum_{m=1}^{M_n}
left|
lograc{mathbb E_{mu_m}Lambda(S)}
          {mathbb E_{U_m}Lambda(S)}
ight|=o(1).
]
The missing estimate is a weighted three-vertex hole-correlation estimate. It is weaker than total-variation control of the entire hole-set law: only the expected total weight of additive triples inside the holes is needed.

## 5. Exact random-greedy representation

There is a second useful identity. Start at (R_0=V(H)), and at step (j) choose an edge (esubseteq R_j) with probability
[
rac{lambda_e}{Lambda(R_j)},
qquad
Lambda(R)=sum_{esubseteq R}lambda_e,
]
then remove its three vertices. Stop if no edge remains.

For (k)-step paths, multiplying the path probability by the product of its available weights cancels every transition denominator. Summing over ordered matchings gives
[
oxed{quad
k!W_k
=
mathbb E_{m RG}left[
prod_{j=0}^{k-1}Lambda(R_j),
mathbf 1_{{	ext{at least }k	ext{ steps occur}}}
ight].
quad}
]
More specifically, for any fixed (Sinmathcal H_m), with (k=n-m),
[
k!W(S)
=
mathbb E_{m RG}left[
prod_{j=0}^{k-1}Lambda(R_j),
mathbf 1_{{R_k=S}}
ight].
]

Consequently, (mu_m) is the residual-set distribution of this weighted random greedy process, tilted by its accumulated available-weight pressure. A potentially useful route is to control the *conditional* pressure given the final hole set, rather than only its unconditional variance. The existing pressure and reset results do not by themselves establish that conditional estimate.

## 6. What remains to prove

The endpoint question is now sharply localized:

1. Estimate (mathbb E_{mu_m}Lambda(S)) relative to the exact uniform reference (mathbb E_{U_m}Lambda(S)), uniformly over the relevant shrinking-defect range.
2. Obtain a summable error in the logarithmic recurrence, not merely a relative (o(1)) error at each (m).
3. Establish an overlap coefficient asymptotic before using the telescoping identity to identify (b_{n,0}) with the determinant constant.

The current grand-canonical determinant limit is not, by itself, a coefficient-wise estimate for (b_{n,m}). This note makes no claim that the endpoint has been solved. Its contribution is the exact reduction of coefficient propagation to a single weighted three-hole correlation, together with a random-greedy representation of the corresponding hole law.
