# Six-prime repeated-axis-only reduction

Agent 148, 14 December 2026. A conditional but rigorous exclusion for the remaining lower-order repeated-axis case in Liu's refined Q-polynomial problem. This is a partial theorem, not a complete solution of the original conjecture.

## Theorem

Let n=P Q, P=p^e with e>=2, and Q=q1 q2 q3 q4 q5, where p,q1,...,q5 are six distinct odd primes and the q_i occur to exponent one. Consider a connected regular two-orbit cyclic graph with a full Q-polynomial ordering, rational first eigenvalue, and no nontrivial equitable grid.

Assume V1 is supported only on primary axes (no mixed CRT frequency in V1), and that at every primitive-order shell on each of the six primary axes its Fourier block W_{1,g} is a nonpure one-dimensional line.

Then the repeated p-axis block at a frequency u of exact order p cannot be a one-dimensional or a full two-dimensional block in V1. If W_{1,u}=0, the product of two primitive p^e-axis first vectors guarantees W_{2,u} != 0, and W_{2,u} cannot be a line either. Consequently the only surviving lower-order p-axis case in this branch is W_{1,u}=0 with W_{2,u} full two-dimensional. This full-V2 case, together with cases having primitive-axis full blocks or mixed first support, remains open in this note.

This closes a specific gap not covered by A100's repeated-power axis-only theorem: A100 assumes every nonzero primary-axis block has a mixed one-dimensional first block and is full by grade two. Here the order-p repeated-axis first block may be absent and its grade-two block may be only a line.

## Filtration facts

Write W_{i,g} for the frequency-g block of F_i=V_0+...+V_i, and lambda_i for the distinct Q-order eigenvalues. For each squarefree q_i-axis, the A148 squarefree corollary forces W_{2,g} to be full at every nonzero frequency: otherwise the balanced branch gives an equitable grid. Hence a q_i-axis has a V1 line at grade one and a complementary V2 line by grade two.

For any subset S of the six primes with k=|S|>=1 and containing at least one q_i, choose primitive frequencies on the axes in S and zero elsewhere. The product of their k first-space vectors is nonzero at the resulting frequency. Since V1 has only axis-supported frequencies, at least k factors are required to reach a frequency with all k coordinates nonzero; with exactly k factors there is one factor per axis, so the W_{k,g} block is a line. Replacing the q_i-axis factor by its independent V2 vector gives a second independent vector at degree k+1. Thus W_{k+1,g} is full, and the two eigenvalues at this frequency are (lambda_k,lambda_{k+1}).

Counting these disjoint frequency masks gives the conservative bounds
m1>=12, m2>=60, m3>=60, m4>=160, m5>=240, m6>=192, m7>=64.
For m1, use the six primitive axis shells, each of size at least two. For m_j, j>=2, use all subsets of size j for the line in V_j, and subsets of size j-1 for the full block at F_j. Every subset of size at least two contains a squarefree axis. Each orbit has size at least 2^|S|. In particular d>=7, m_i>=8 for 1<=i<=7, and m1>=12,m3>=60,m7>=64.

The standard spectral energy is E=sum_{i>=1} m_i lambda_i^2=2nk-k^2<=n^2, where k is the graph valency. Weighted Cauchy therefore gives
|lambda_i-lambda_j|^2 <= E(1/m_i+1/m_j),
and, for four consecutive labels,
|lambda_i+lambda_{i+1}-lambda_{i+2}-lambda_{i+3}|^2
<= E sum_{j=i}^{i+3} 1/m_j < n^2.

## Congruences from the five squarefree axes

Put A_j=lambda_j-lambda_{j+2}. For each j=1,...,5 and each q_i, choose a size-j axis subset S avoiding q_i and containing another squarefree axis. This is possible: for j=1 choose another q-axis; for 2<=j<=4 choose j of the other four squarefree axes; for j=5 choose p and the other four q's. The frequency on S has block pair (lambda_j,lambda_{j+1}); adding a nonzero order-q_i frequency gives the pair (lambda_{j+1},lambda_{j+2}). The A100 full-prime trace congruence therefore gives q_i | A_j. Since the five q_i are coprime,
Q | A_j (1<=j<=5).

In particular Q | lambda_1-lambda_3. The bounds m1>=12,m3>=60 give
|lambda_1-lambda_3|^2 <= n^2(1/12+1/60) < n^2.
This estimate will rule out a first-grade line at the order-p shell.

## The order-p shell

Let u have exact order p in the repeated p-primary coordinate.

If W_{1,u} is full two-dimensional, multiply its two independent vectors by a first vector on a squarefree axis. The resulting mixed frequency first appears at grade two as a full block, so both eigenvalues there are lambda_2. Repeating with two squarefree axes gives a full block at grade three with eigenvalue lambda_3. The full-P trace congruences therefore give P | (lambda_1-lambda_2) and P | (lambda_2-lambda_3). Since Q | (lambda_1-lambda_3), n divides lambda_1-lambda_3, contradicting the strict spectral-gap bound. If W_{1,u} is a line, the same comparison gives P | (lambda_1-lambda_3), with the same contradiction.

If W_{1,u} is a line, combine a first vector at u with a first vector on any squarefree axis. The mixed frequency first appears as a line at grade two and is full by grade three. Comparing its trace with the corresponding squarefree-axis frequency via the A100 full-P congruence (where P=p^e) gives
P | lambda_1-lambda_3.
Together with Q | lambda_1-lambda_3, this gives n | lambda_1-lambda_3, contradicting the strict spectral-gap bound above.

Now suppose W_{1,u}=0 and W_{2,u} is a line. Since u=0 mod p, the two primitive frequencies 1 and u-1 are both units modulo p^e and sum to u. Their nonpure first vectors have a nonzero pointwise product at u, so W_{2,u} is indeed nonzero. Under the line assumption, the p-coordinate u first appears at grade two as a line.

For j=1,...,4, take a frequency supported on j squarefree axes. It has block pair (lambda_j,lambda_{j+1}). Adding u on the repeated axis requires two first factors at that axis and j squarefree first factors, so the new frequency first appears as a line at grade j+2; the independent V2 vector on one squarefree axis makes it full at grade j+3. The full-P trace and determinant congruences from A100 yield
P | Delta_j := lambda_j+lambda_{j+1}-lambda_{j+2}-lambda_{j+3},
P | lambda_j lambda_{j+1}-lambda_{j+2}lambda_{j+3}.
But Q | A_j and Q | A_{j+1}, so Q | Delta_j. Hence n=PQ | Delta_j. The four-term spectral bound above gives |Delta_j|<n, and therefore
lambda_j+lambda_{j+1}=lambda_{j+2}+lambda_{j+3} (j=1,2,3,4).

Put a=lambda_3-lambda_1 != 0. These four identities give
lambda_4=lambda_2-a,
lambda_5=lambda_3+a,
lambda_6=lambda_2-2a,
lambda_7=lambda_3+2a,
so lambda_7-lambda_1=3a. The determinant congruences for j=1,2, after substitution, are
P | a(lambda_2-lambda_3),
P | a(lambda_2-lambda_5).
Subtracting gives P | a(lambda_5-lambda_3)=a^2. Since Q | A_1=-a, we have
Q p^ceil(e/2) | a.
Set B=p^floor(e/2), so n/B=Q p^ceil(e/2).

Finally m1>=phi(P) and m7>=phi(n)=phi(P)phi(Q). Weighted Cauchy applied to lambda_1,lambda_7 gives
E >= [m1*m7/(m1+m7)](lambda_7-lambda_1)^2
  >= 9 phi(P) phi(Q)/(1+phi(Q)) a^2.
Since phi(P)>=2P/3 and phi(Q)>=2^5=32, the coefficient is strictly greater than P>=B^2. As n/B divides a, this implies E>n^2, contradicting E<=n^2.

Thus every nonzero W_{1,u} case (line or full) is excluded, and when W_{1,u}=0 the W_{2,u} line case is excluded. The only surviving lower-order repeated-axis configuration in this primitive-line axis-only branch is W_{1,u}=0 and W_{2,u} full.

## Lean check and remaining work

sims/AxisOnlySix148.lean checks the linear recurrence from the four exact trace-sum identities to lambda_7-lambda_1=3(lambda_3-lambda_1). The determinant factorizations, Fourier support counts, A100 congruence applications, and spectral inequalities are stated and proved above but are not yet formalized in Lean.

The result is deliberately conditional on axis-only first support and primitive-axis nonpure lines. Next investigate the two full-block order-p cases, then the primitive-axis full-block and mixed-first-support branches. Independent review is required before promotion beyond an author-derived partial theorem.
