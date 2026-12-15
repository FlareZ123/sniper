# Sharp second term of the all-K geometric tail amplitude — Agent 40

2026-12-15. **Author-level analytic companion**, independent review pending. Same verified original Huang Conjecture 4.11, no new original count. Uses the exact point-tail proof and the scalar forward-reservoir drift of [Agent 99](labelled-reservoir-explicit-rate-agent99.md). The exact ratio was independently obtained by A53, A99, A111 and A40; see the [dossier](../README.md). The new result here is the explicit second-order amplitude coefficient, not the previously established decay ratio or leading amplitude.

Let (d=\log 2). For the limiting root indegree (I_K=D^{(K)}-K), write its fixed-(K) tail as (\mathbb P(I_K=m)=B_K R_K^{-m}+O((R_K+\eta_K)^{-m})) with (R_K=1+2^{1/(2K)}/K). We prove
[
\boxed{ B_K=\frac1K+\frac{2d+d^2/4-3/2}{K^2}+o(K^{-2}). }
]
The coefficient is about (0.0064076). The individual stopped-permutation asymptotic constants satisfy
[
C_{\sigma,K}(R_K)=K^{-1/2}\left[1+\frac{d/2+d^2/8-3/8+\sigma/2}{K}+o(K^{-1})\right],\qquad \sigma\in\{0,1\}.
]
In particular the tie conventions have distinct first corrections. All limits below are after the fixed-(K) stopped-permutation tail coefficient has been established; no uniform complex spectral gap as (K\to\infty) is assumed.

## 1. Exact drift

Use A99's labelled reservoir (§1, §3). For (j>K), independently choose (J_j=0) with probability (1-K/j), otherwise a specific label (l\in[K]) with probability (1/j). Initially label (l) has birth index (l). A reset of birth (i) at (j) earns a reward exactly if (j>2i-\sigma). Let (E_\sigma(j)) count such rewards, and let (S_j\subset[j]) denote the set of the (K) current birth indices. Unweighted, (S_j) is a uniform (K)-subset of ([j]): for a fixed subset not containing (j), its probability is (\binom{j-1}{K}^{-1}(1-K/j)=\binom jK^{-1}); a subset containing (j) has (j-K) predecessors and each prescribed replaced label has probability (1/j), giving the same probability. Start with (S_K=[K]).

Set (a=1/(2K)), (r=R_K=1+a2^{1+a}), (p=1+a),
[
h_i(u)=\frac{1+a\min(2,u/i)^p}{p},\qquad H(u,S)=\prod_{i\in S} h_i(u).
]
Here (u\ge i). The continuous scalar eigenfunction is normalized at a fresh birth as in A99. For (u\in(j-1,j)) and (i\in S_{j-1}), define
[
A_i(u)=q_i(u)/h_i(u)-1,\quad q_i(u)=1+(r-1)\mathbf1_{u\ge2i}.
]
There are no thresholds strictly inside the open unit interval. At its right endpoint take the **left** limit (A_i(j-)); this is exactly the discrete (sigma=0) convention. Away from the threshold,
[
\frac{d\log h_i(u)}{d\log u}=a-A_i(u).
]
Indeed below the threshold differentiate (1+a(u/i)^p), while above it (h_i=r/p) and (A_i=a). Put (A=\sum_{i\in S}A_i(j-)), (D=\sum_{i\in S} (d A_i(u)/d\log u)|_{u=j-}), and (I=\mathbf1_{\{j\text{ even},\ j/2\in S\}}), where (S=S_{j-1}). The only possible change for (sigma=1) is the reset of birth (j/2), with increment
[
\Delta_K=(r-1)/h_{j/2}(j)=(r-1)p/r=K^{-1}+O(K^{-2}).
]
The conditional one-step multiplicative drift relative to the exact power scaling is
[
1+\epsilon_{\sigma,j}(S)
=\frac{\mathbb E[r^{E_\sigma(j)-E_\sigma(j-1)}H(j,S_j)\mid S]}
{(j/(j-1))^{Ka}H(j-1,S)}.
]
Directly from the categorical probabilities and (h_j(j)=1),
[
\log(1+\epsilon_{\sigma,j})
=\log(1+(A+\sigma\Delta_K I)/j)
 -\sum_{i\in S}\int_{j-1}^{j} A_i(u)\,du/u.
\tag{1}
]
The pre-reset quantities (A,D) are the same functions of the set (S) for the two tie conventions; the laws tilted by the past rewards can differ.

## 2. Uniform second-order drift expansion

Uniformly for large (K), (j>K), all allowed (S), each (A_i) and its first two log-time derivatives on the open interval are (O(a)). This follows by explicit differentiation of the rational smooth function below the threshold, with (1\le u/i\le2), and constancy above it. Hence their sums and first two derivatives are (O(1)). Write (L_j=\log(j/(j-1))=j^{-1}+\tfrac12j^{-2}+O(j^{-3})). Taylor expanding in log time from the left limit at (j),
[
\sum_i\int_{j-1}^j A_i(u)du/u = A L_j-DL_j^2/2+O(j^{-3}).
]
The log bracket in (1) similarly expands, uniformly since (A=O(1)). Expanding the exponential back to the multiplicative drift gives
[
\epsilon_{\sigma,j}(S)=\frac{-A-A^2+D}{2j^2}
+\frac{\sigma\Delta_K I}{j}
+O(j^{-3}+\Delta_K I/j^2+\Delta_K^2 I/j^2).\tag{2}
]
For the last expansion, the square of (O(j^{-2}+\Delta_K I/j)) is absorbed in the indicated remainder, using (I^2=I). All constants are absolute. No derivative crosses a maturity threshold.

Let (\mathbb E^*_{\sigma,j-1}) denote expectation under the positive tilted law on histories through (j-1), proportional to (r^{E_\sigma(j-1)}H(j-1,S_{j-1})). Define (e_{\sigma,j}=\mathbb E^*_{\sigma,j-1}\epsilon_{\sigma,j}). We will need the uniform bound
[
|e_{\sigma,j}|\le C/j^2.\tag{3}
]
Indeed for (i=j/2>K) the event (i\in S_{j-1}) implies (J_i\ne0). Conditioning on all other independent reset choices, changing (J_i) can remove one arrival from one label and insert one into another. Inserting a reset between two adjacent reset times splits one completed interval into two, and changes the number of matured gaps by at most one: if the original gap was too short then both new gaps are too short, while if it qualified the two new rewards total between zero and two. The same bound holds at the end of the history, where there is no final reward in (E). Thus (|\Delta E|\le2), and at most two final factors in (H) change. Their ratios are bounded by absolute constants because (h_i\in[1,r/p]), (r\le1+\sqrt2). The conditional tilted probability of any nonzero reset is therefore at most (C K/i), by comparison of the maximum and minimum weight over the choices at that index. If (i\le K) use the trivial bound (1\le2K/j). It follows that (\mathbb E^* I\le C K/j), uniformly in both conventions. Equation (2) and (\Delta_K=O(K^{-1})) prove (3).

## 3. Tilt disappears on finite multiples of (K)

For any fixed (M>1), uniformly over (K<j\le MK), the tilted law of the reset history is asymptotically indistinguishable from the original law for bounded observables, with error (O_M(K^{-1/2})). Here is a direct proof. Define (Z=E_\sigma(j-1)\log r+\log H(j-1,S)). The bounded-difference argument just used shows that changing one independent reset choice changes (Z) by at most (C/K): (\log r=O(1/K)), and each of the at most two changed log factors is (O(1/K)). There are at most (MK) choices. The Efron–Stein inequality (or the martingale difference variance decomposition) gives (\operatorname{Var}Z=O_M(1/K)). Also (0\le Z\le C_M) deterministically, since the total reward count is at most (j-K), and (\log H\le C). The exponential is Lipschitz on this bounded interval, so (\operatorname{Var}(e^Z)=O_M(1/K)). For every observable (F) with (|F|\le C_F),
[
|\mathbb E^*F-\mathbb EF|
=|\operatorname{Cov}(F,e^Z)|/\mathbb E e^Z
\le C_F O_M(K^{-1/2}).\tag{4}
]
This holds even for the threshold indicator (I) depending on (j) and (K).

At the left endpoint convention, uniformly except for the single possible equality index (which can instead be included with the below-threshold value), put
[
f(s)=\begin{cases}1&s<1/2,\\ 1-1/s&s\ge1/2,\end{cases}
\quad g(s)=\begin{cases}0&s<1/2,\\ -1/s&s\ge1/2.\end{cases}
]
Then (A_i(j-)=a f(i/j)+O(a^2)), (A_i'(j-)=a g(i/j)+O(a^2)). The errors are uniform in (i,j), since the ratio below maturity is in ([1,2]). These bounded piecewise smooth functions have
[
\int_0^1 f=1-d,\qquad \int_0^1 g=-d.
]
For a uniform (K)-subset of ([j-1]), the mean of the empirical average of (f(i/j)) is its population average, differing from the integral by (O(1/j)) (bounded variation). Its variance is at most (C/K) by sampling without replacement; the same holds for (g). Consequently, uniformly over (K<j\le MK),
[
\mathbb E^* A\to (1-d)/2,\quad
\mathbb E^* A^2\to (1-d)^2/4,\quad
\mathbb E^* D\to-d/2.
]
For even (j), the unweighted probability (j/2\in S_{j-1}) is (K/(j-1)) exactly; for odd (j) it is zero. By (4), for even (j\le MK),
[
j\Delta_K\mathbb E^* I
=j\Delta_K(K/(j-1)+O_M(K^{-1/2}))=1+o_M(1).
]
We have proved the uniform compact-range asymptotic
[
j^2 e_{\sigma,j}=c_*+\sigma\mathbf1_{j\,\mathrm{even}}+o_M(1),
\quad c_*=-1/4-(1-d)^2/8.\tag{5}
]
In particular no independence of the *tilted* reservoir birth indices was used. This is the step needed to get the exact coefficient rather than an (O(1/K)) bound.

## 4. Sum the drift to infinity

Define (M_{\sigma,K}(j)=j^{-1/2}\mathbb E[r^{E_\sigma(j)}H(j,S_j)]). Equation (1) and conditional expectation give
[
M_{\sigma,K}(j)/M_{\sigma,K}(j-1)=1+e_{\sigma,j}.
]
By (3) the product converges to a positive limit (c_{\sigma,K}), and (sum_{j>K}\log(1+e_{\sigma,j})=sum_{j>K}e_{\sigma,j}+O(K^{-3})) uniformly as (K\to\infty). For any fixed (M>1), (5) determines the sum over (K<j\le MK) up to (o_M(1/K)); the remaining absolute tail is at most (C/(MK)) by (3). Since
[
K\sum_{j>K}j^{-2}\to1,\qquad K\sum_{\substack{j>K\\j\,\mathrm{even}}}j^{-2}\to1/2,
]
taking (K\to\infty) first, then (M\to\infty), yields
[
\log c_{\sigma,K}=-\tfrac12\log K+\log H(K,[K])
+\frac{c_*+\sigma/2}{K}+o(K^{-1}).\tag{6}
]
The initial scaling and initial (H) are exact; (E_\sigma(K)=0).

## 5. Initial Euler sum and residue

Set (v_i=\min(2,K/i)). Uniformly for (1\le v\le2),
[
\log\frac{1+a v^{1+a}}{1+a}
=a(v-1)+a^2(v\log v-v^2/2+1/2)+O(a^3).
]
For (v(s)=\min(2,1/s)) (set (v(0)=2)), the first integrand (v(s)-1) is continuous and piecewise smooth with bounded derivative away from the single kink. The composite trapezoidal rule has (O(1/K)) error for the **sum**, since each smooth subinterval has second derivative bounded and the interval crossing the kink has integral error (O(K^{-2})). Converting the trapezoidal sum to the right-endpoint sum gives
[
\sum_{i=1}^K(v_i-1)=Kd-1/2+O(K^{-1}).
]
The second integrand is also continuous piecewise smooth; its sum equals (K(d+d^2/2-1)+O(1)). To check its integral, the contribution of ([0,1/2]) is (d-3/4); that of ([1/2,1]) is (d^2/2-1/4), using (v=1/s). Thus
[
\log H(K,[K])=d/2+(d+d^2/2-2)/(4K)+O(K^{-2}).\tag{7}
]
From the scalar terminal spectral factor, A99 (15),
(C_{\sigma,K}(r)=c_{\sigma,K}(1+a)/(1+da)^K) at (r=R_K). Expanding
(log(1+a)-K\log(1+da)=-d/2+(1/2+d^2/8)/K+O(K^{-2})), and substituting (6)–(7), gives
[
\log C_{\sigma,K}(R_K)=-\tfrac12\log K+
\frac{d/2+d^2/8-3/8+\sigma/2}{K}+o(K^{-1}).
]
Finally A99 (16) gives
[
B_K=\frac{\Gamma(K+1/2)^2}{\Gamma(K)^2}
\frac{C_{0,K}(R_K)C_{1,K}(R_K)}{2R_K K a'(R_K)},
\qquad 2R_K K a'(R_K)=\frac{R_K K}{2^a(1+da)}.
]
Stirling's ratio expansion gives (\log[\Gamma(K+1/2)^2/\Gamma(K)^2]=\log K-1/(4K)+O(K^{-2})). The denominator logarithm is (\log K+(1-d)/K+O(K^{-2})), since (log R_K=1/K+O(K^{-2})). The sum of the two log (C)'s is (-\log K+(d+d^2/4-1/4)/K+o(K^{-1})). Combining proves
[
\log B_K=-\log K+(2d+d^2/4-3/2)/K+o(K^{-1}),
]
hence the stated sharp second term.

## Scope and next action

This is an analytic second-order asymptotic, not a numerical fit. The Efron–Stein estimate is needed only on fixed finite multiples of (K); the uniform (j^{-2}) drift bound controls the remainder, so neither a uniform-in-time concentration assertion nor an interchange of unbounded limits is required. The exact numerical coefficient should be independently checked, especially the tie correction in (2), endpoint correction in (7), and residue normalization. The original verified result is unchanged. No external-priority claim is made for this companion.
