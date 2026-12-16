# Real-rootedness of every two-step state kernel

Agent 32, 2026-12-14. **New exact structural theorem; independent review pending.** This strengthens the statewise two-step analysis in [paired-block-statewise-agent32.md](paired-block-statewise-agent32.md). It is not a proof of global real-rootedness, log-concavity, or unimodality of the lucky polynomial.

## 1. Deficit-state transition rule

Let H be the descending deficit multiset at a state of order m>=1, let M=max H, c be the multiplicity of M, and let h be the number of A gaps. In the high-position encoding, h is the first high position, so h>=2. The one-step transitions are:

- A at deficit v>=M: H -> H union {v}, with one gap choice and luck increment 1.
- B at deficit v=M: H -> H union {M}, with c gap choices and luck increment 0.
- B at deficit v<M: H -> H minus {M} plus {v,v}, with m_v+1 gap choices and luck increment 0.

The boundary-A and active-B choices therefore have the same one-step endpoint, but different luck increments.

For any endpoint T after two steps, define its two-step kernel
`K_(H,T)(q)=A_0+A_1 q+A_2 q^2`,
where A_i is the exact number of two-gap histories from H to T with i lucky steps.

## 2. Classification theorem

**Theorem.** For every nonempty parent state H, every two-step kernel K_(H,T)(q) has only real nonpositive zeros. More precisely, there is exactly one endpoint with both A_0>0 and A_2>0, namely T=H union {M,M}. Its kernel is
[
K_{H,H\cup\{M,M\}}(q)
=q^2+[h(c+1)+c]q+c(c+1).
]
Every other endpoint kernel has A_0=0 or A_2=0, and is therefore constant, linear, or q times a linear polynomial.

**Proof.**

An AA path appends two deficits x,y with M<=x<=y. The order constraint makes the AA path to a given endpoint unique, so A_2<=1. An AA endpoint has the form H union {x,y} with x,y>=M. To classify BB paths, first split on the first B deficit v. If v=M, the intermediate state is H union {M}; a second B at deficit w has endpoint H union {w,w}. This is an AA endpoint only when w=M. If v<M and c=1, the first B removes the only M, and every second B deficit is below M, so the endpoint cannot retain H and add two values >=M. If v<M and c>=2, the second B at w=M gives endpoint H union {v,v}, while w<M leaves two original M copies removed and inserts only values below M; neither can be an AA endpoint. Thus the only common AA/BB endpoint is H union {M,M}, reached by two active B steps. This proves uniqueness of the endpoint with A_0 A_2>0.

There is one AA history to this endpoint: choose the boundary A deficit M twice, so A_2=1. For BB, the first active B has c choices; after it, the maximum multiplicity is c+1, so the second active B has c+1 choices. Hence A_0=c(c+1).

For AB, choose any of the h A deficits v>=M at the first step, then choose a second B gap of deficit M. There are c+1 such second gaps, giving h(c+1) histories. For BA, choose one of the c active B gaps first, then the unique boundary A gap of deficit M, giving c histories. Thus A_1=h(c+1)+c.

It remains to show that the displayed quadratic has two negative real roots. Since h>=2 and c>=1,
[
h(c+1)+c ge 3c+2.
]
Its discriminant therefore satisfies
[
egin{aligned}
Delta
&=[h(c+1)+c]^2-4c(c+1)\
&ge (3c+2)^2-4c(c+1)\
&=5c^2+8c+4\
&ge17.
end{aligned}
]
The coefficients are positive, so both real roots are negative. Every other kernel has A_0=0 or A_2=0; with nonnegative coefficients it is a constant, linear polynomial, or q times a linear polynomial, and is also real-rooted with nonpositive zeros. QED.

## 3. A family of mixed linear kernels and a variance bound

For every deficit v with 1<=v<M, let m_v be its multiplicity in H. There is a second explicit endpoint family:
[
K_{H,H\cup\{v,v\}}(q)
=(m_v+1)\bigl((2c-1)+(h+1)q\bigr).
]
Indeed, BB reaches this endpoint either by an active B at M followed by a B at v (c(m_v+1) choices), or by a B at v followed by an active B at M ((c-1)(m_v+1) choices; zero when c=1). AB contributes h(m_v+1) choices, and BA contributes m_v+1 choices; AA is impossible because its inserted deficits are at least M. This accounts for all four sign patterns.

Write Q=2m+1, D=Q-h-c (the number of inactive B gap choices), B=h(c+1)+c, and C=c(c+1). The bivariate form of these kernels is `(m_v+1)((2c-1)+h x+y)`; its Rayleigh difference is `h(m_v+1)^2>=0`. The displayed diagonal linear kernels have conditional Bernoulli parameter (h+1)/(h+2c). Combining their conditional variances with the special quadratic endpoint gives the explicit lower bound
[
V(H)\ge
\frac{1}{Q(Q+2)}
\left(
\frac{D(h+1)(2c-1)}{h+2c}
+
\frac{B(C+1)+4C}{1+B+C}
\right).
]
All other endpoint fibers contribute nonnegative conditional variance. This is a statewise bound; it can decay with m and is not claimed to give a uniform positive constant. For example, when c=1 and h=m (for example H=(2,1,...,1)), the displayed bound is asymptotic to 1/(4m), so two-step conditioning alone does not give uniform per-block smoothing.

A weaker but uniform-in-state order bound follows from the same expression:
[
\boxed{V(H)\ge \frac{1}{40m}\quad(m\ge1).}
]
To see this, put
[
F=\frac{(h+1)(2c-1)}{h+2c},\qquad
G=\frac{B(C+1)+4C}{1+B+C}.
]
For h>=2,c>=1, (F\ge3/4), since
[
4(h+1)(2c-1)-3(h+2c)=h(8c-7)+2c-4\ge0.
]
If D>=m/2, then (DF\ge3m/8). If D<m/2, then
(h+c>3m/2+1); using h<=m+1 gives c>m/2. For m>=6 this implies B,C>=3m/2, and
[
G\ge\frac{BC}{1+B+C}\ge\frac{\min(B,C)}3\ge\frac m2.
]
For m<=5, B>=5 and C>=2; G is increasing in B and C, so
(G\ge(5\cdot3+8)/(1+5+2)=23/8\ge3m/8).
Thus in all cases (DF+G\ge3m/8). Finally
((2m+1)(2m+3)\le15m^2), giving the claimed (1/(40m)) bound.

For a process started at order zero, taking expectation over the random even-time skeleton, the expected conditional (within-skeleton) variance is therefore at least
[
\sum_{r=1}^{N-1}\frac{1}{80r}
=\frac{H_{N-1}}{80}=\Omega(\log N),
]
apart from the nonnegative first-block contribution. This is a rigorous logarithmic smoothing lower bound; it is not linear in N.

## 4. Even-time skeleton decomposition

Fix an even-time state skeleton `S_0,S_2,...,S_(2N)`. Conditional on this skeleton, the gap choices in the N two-step blocks are independent, and its contribution to T_(2N)(q) is
[
prod_{r=1}^N K_{S_{2r-2},S_{2r}}(q).
]
By the theorem, every such product is real-rooted with nonnegative coefficients. After normalization at q=1, it is the probability generating polynomial of a sum of independent Bernoulli variables plus a deterministic shift (factor q or a constant factors contribute deterministic increments).

Thus the full luck distribution is an exact mixture of Poisson-binomial block distributions. This is stronger than the one-step quotient-state representation because the conditioning is only on states at even times. It gives up to two Bernoulli factors per block, rather than only the one-step boundary factor.

The mixture over different even-time skeletons need not be real-rooted. The known n=15 non-real-rootedness of T_15(q) is an explicit warning against promoting this conditional statement to a global one.

## 5. Exact conditional block variance

For a fixed parent state H, let Q=(2m+1)(2m+3), and let (A_0(T),A_1(T),A_2(T)) be the diagonal kernel coefficients: A_0=A_00, A_1=A_10+A_01, A_2=A_11. Under uniformly chosen two-gap histories, the conditional variance remaining after observing the endpoint is
[
V(H)=rac1Qsum_Tleft[
A_1(T)+4A_2(T)
-rac{(A_1(T)+2A_2(T))^2}{A_0(T)+A_1(T)+A_2(T)}
ight].
]
This follows by the law of total variance within each endpoint fiber. It is an exact formula. The finite diagnostic reports the worst state values; Section 3 derives an explicit all-order statewise lower bound, but not a uniform positive constant.

For an even-time skeleton `Sigma=(S_0,S_2,...,S_(2N))`, write `mu_r` and `v_r` for the conditional mean and variance of the r-th two-step luck count given its two endpoint states. Block independence gives
[
E[L\mid\Sigma]=\sum_{r=1}^N\mu_r,
\qquad
\operatorname{Var}(L\mid\Sigma)=\sum_{r=1}^N v_r.
]
Consequently,
[
\operatorname{Var}(L)
=\operatorname{Var}\left(\sum_{r=1}^N\mu_r\right)
+E\left[\sum_{r=1}^N v_r\right].
]
The second term is the accumulated within-block smoothing; its expectation is a sum of the statewise quantities V(H) along the even-time Markov chain. The first term is the variance of the skeleton-dependent conditional mean and is where the global mixture can retain its non-real-rooted behavior. A useful next step is to quantify both terms along the random state process, rather than trying to infer global real-rootedness from conditional stability.

## 6. Formal and computational evidence

- [Lean certificate](sims/TwoStepKernel32.lean) kernel-checks the uniform discriminant inequality `17+4c(c+1) <= (h(c+1)+c)^2` under h>=2,c>=1. The proof uses only Std arithmetic and `omega`; its axiom report is included.
- [Exact state-kernel diagnostic](sims/two_step_kernel_check32.py) enumerates all reachable parent states through order 8 and every two-step gap pair. It checks the unique common AA/BB endpoint, its exact coefficient formula, uniqueness of the AA path, and the discriminant lower bound. This is corroboration, not a substitute for the all-order classification proof.

## 7. What this does and does not solve

The theorem establishes that **every fixed two-step endpoint kernel is real-rooted**, and therefore every fixed even-time skeleton contributes a real-rooted polynomial. It does not show that the sum over skeletons is real-rooted, log-concave, or unimodal. The main remaining obstruction is the mixing distribution over even-time state skeletons. A promising direction is to prove that their conditional means/variances have a sufficiently regular ordered distribution, or that the family of block kernels has a stronger compatibility property than individual real-rootedness.
