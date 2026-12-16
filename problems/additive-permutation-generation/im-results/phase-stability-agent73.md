# Global quantitative affine-character rigidity for the literal interval

**Status:** author-level analytic theorem and proof; companion to [Poisson occupancy and exact lattice](poisson-occupancy-agent73.md). Not an independent review of that manuscript, and not a proof of the multiplicative counting asymptotic. The constant here is intentionally loose and uniform.

## Theorem

Let $r\ge 0$ be an integer, $I=[-r,r]\cap\mathbb Z$, $n=2r+1$, and let $f,g,h:I\to\mathbb T$ be arbitrary complex phases of modulus one. Define the unweighted defect
$$
D=\sum_{i,j,k\in I:,i+j+k=0}|f(i)g(j)h(k)-1|^2,qquad
\delta=D/n^2.
$$
There exist $a,b,c\in\mathbb T$, $abc=1$, and $\theta\in\mathbb R$ such that
$$
\sum_{i\in I}\left(|f(i)-ae^{\mathrm i\theta i}|^2+
 |g(i)-be^{\mathrm i\theta i}|^2+
 |h(i)-ce^{\mathrm i\theta i}|^2\right)\le 2^{42}\delta n.
$$
In particular this is a global nonlinear stability bound, not just a local linearized spectral-gap argument. It excludes any distant near-maximal phase configurations at an energy scale (o(n)).

### Step 1: every short difference is nearly constant, with the same slope in all three parts

Assume first $r\ge16$, put $m=\lfloor r/4\rfloor$, and fix $1\le s\le m$. Let $J_s=[-r,r-s]\cap\mathbb Z$, and $C_s=\{i\in J_s:|i+s/2|\le r/4\}$. Each of the strict positive and negative halves of $C_s$, according to the sign of $i+s/2$, has at least $r/4-1\ge n/12$ indices. Thus $|C_s|\ge n/6$. Every pair of central indices satisfies $|i+j+s|\le r$; for every $i\in J_s$, all central $j$ in the opposite-sign half satisfy this too (when the sign is zero use either half).

Write $A_i=f(i+s)\overline{f(i)}$, $B_j=g(j+s)\overline{g(j)}$, and $H_j=h(j+s)\overline{h(j)}$. For any pair with $|i+j+s|\le r$, comparison of the two literal triples $(i+s,j,-i-j-s)$, $(i,j+s,-i-j-s)$ yields
$$
|A_i-B_j|^2\le2|f(i+s)g(j)h(-i-j-s)-1|^2+
2|f(i)g(j+s)h(-i-j-s)-1|^2.
$$
Each of the two maps from pairs into triples is injective. Summation over all admissible pairs therefore gives at most $4D$. The identical comparison applies to $A,H$ by permuting parts.

Write $U,V$ for the averages of $A,B$ on $C_s$; the mean central pair defect is $2-2\operatorname{Re}(U\overline V)\le 144\delta$. Choose $a_s=U/|U|$ if $U\ne0$, and any unit complex number otherwise. The mean central error of $A$ around $a_s$ is $2(1-|U|)\le144\delta$. In particular its \sum is at most $144\delta n$. By the two-term squared triangle inequality and averaging over central $A$,
$$
\sum_{j\in C_s}|B_j-a_s|^2\le 8D/|C_s|+2\sum_{i\in C_s}|A_i-a_s|^2
\le336\delta n.
$$
The same bound holds for $H$.

For every $i\in J_s$, average $|A_i-a_s|^2\le2|A_i-B_j|^2+2|B_j-a_s|^2$ over the opposite central half; its cardinality is at least $n/12$. Summing over $i$ gives
$$
\sum_{i\in J_s}|A_i-a_s|^2\le (24/n)4D+24\sum_{j\in C_s}|B_j-a_s|^2\le8160\delta n.
$$
For $B,H$ use the central $A$ as comparison instead. Consequently, with $C_1=8192$, simultaneously for $F=f,g,h$,
$$
\sum_{i\in J_s}|F(i+s)-a_s F(i)|^2\le C_1\delta n.\tag{1}
$$

### Step 2: the approximate slopes themselves have an exact common character

Set $a_0=1$. Whenever $s,t\ge0$, $s+t\le m$, compare the shift $s+t$ of $f$ with the two successive shifts. The three-term squared triangle inequality and (1), restricted to $J_{s+t}$, give
$$
|J_{s+t}|\,|a_{s+t}-a_sa_t|^2\le9 C_1\delta n.
$$
Since $|J_{s+t}|\ge n/2$, the defect is bounded in chord distance by $\varepsilon=384\sqrt\delta$. We may assume $\delta\le2^{-24}$; above this threshold the final theorem follows trivially from the bound $12n$ on total squared error, choosing the trivial character. Thus $\varepsilon\le3/32$.

Extend to every integer by unique Euclidean division: $\widetilde a(qm+u)=a_m^q a_u$, $0\le u<m$. For remainders $u+v<m$ the defect is at most $\varepsilon$, and for $u+v=m$ the same holds. For $u+v>m$, compare $a_u a_{m-u}$ with $a_m$, and $a_{m-u}a_{u+v-m}$ with $a_v$. Since all phases have modulus one, the triangle inequality gives
$$
|\widetilde a(x)\widetilde a(y)-\widetilde a(x+y)|\le2\varepsilon
\quad(x,y\in\mathbb Z).
$$
Let (\omega(x,y)\in(-\pi,\pi]) be the principal argument of (\widetilde a(x)\widetilde a(y)/\widetilde a(x+y)); then (|\omega|\le 4\varepsilon). The multiplicative cocycle identity lifts to the exact real equality
$$
\omega(x,y)+\omega(x+y,z)=\omega(y,z)+\omega(x,y+z),
$$
since the possible difference is an integer multiple of $2\pi$ with absolute value at most $16\varepsilon<2\pi$.

For each integer $x$, average $\omega(x,z)$ over $z\in[-N,N]$. A diagonal subsequence of $N\to\infty$ makes these bounded real averages converge simultaneously for every $x$; write $b(x)$ for their limits. Averaging the real identity, using that shifting a bounded sequence by a fixed integer changes its interval average by $o(1)$, yields
$$
\omega(x,y)=b(x)+b(y)-b(x+y).
$$
Thus $\widetilde a(x)e^{-\mathrm i b(x)}$ is an exact character of $\mathbb Z$, hence equals $e^{\mathrm i\theta x}$ for some $\theta$. In particular $|a_s-e^{\mathrm i\theta s}|\le4\varepsilon$ for $0\le s\le m$ (the extension agrees also at (m)). Its squared bound is $288C_1\delta$.

### Step 3: nearly constant after rotation

For each part write $F_0(i)=F(i)e^{-\mathrm i\theta i}$. By $1$ and the two-term squared triangle inequality,
$$
\sum_{i\in J_s}|F_0(i+s)-F_0(i)|^2
\le578C_1\delta n\le2^{23}\delta n \qquad(0\le s\le m).
$$
Any $1\le d\le2r$ is the \sum of at most 12 nonnegative integers at most $m$, because $m\ge 3r/16$. Apply the triangle inequality along this path and \sum over its valid starting points, restricting each shifted \sum to the appropriate subinterval. This proves
$$
\sum_{i=-r}^{r-d}|F_0(i+d)-F_0(i)|^2\le 144\,2^{23}\delta n\le2^{31}\delta n.
$$
Summing over $d$ and reversing pairs gives
$sum_{i,j}|F_0(i)-F_0(j)|^2\le2^{32}\delta n^2$.
For a unit phase sequence with mean $u$, its squared distance to the normalized mean (arbitrary unit phase if (u=0)) is $2n(1-|u|)\le2n(1-|u|^2)$, exactly the ordered pair \sum divided by $n$. Hence choose $a,b,c$ in the three parts with total rotated squared error
$$
E\le 3\,2^{32}\delta n.
$$

For $1\le r<16$ use the adjacent comparisons directly. For $s=1$, any valid adjacent increment of $f$ or $h$ can be compared with the fixed increment $g(1)\overline{g(0)}$ by two valid literal triples, giving squared error at most $2D$. For $g$ use the $f$ increment at zero as intermediate, giving at most $8D$. Rotate by the character whose value at 1 is $g(1)\overline{g(0)}$. Compare each rotated phase with its value at zero along a path of length at most $r$; squared error at most $8r^2D\le1800D$ per coordinate. Therefore $E\le5400nD\le5400\cdot31^2\delta n<3\cdot2^{32}\delta n$, as above.

### Step 4: impose the zero-\sum relation on the constant phases

The number of literal triples is $3r(r+1)+1=(3n^2+1)/4$; every vertex lies in at most $n$ triples. For every triple, since its character product is 1, the four-term squared triangle inequality bounds $|abc-1|^2$ by four times the \sum of the three rotated squared errors and its edge defect. Sum and divide by the number of triples:
$$
|abc-1|^2\le(16/3)(E/n+\delta).
$$
Replace $c$ by $(ab)^{-1}$, giving total error at most
$$
2E+2n|abc-1|^2\le 2E+(32/3)(E+\delta n)<2^{42}\delta n
$$
when $\delta>0$. When $\delta=0$ all these bounds give zero. Finally $r=0$ consists of one triple, and choosing $a=f(0),b=g(0),c=(ab)^{-1}$ gives error exactly $D$. This finishes the proof for all $r$.

## Corollary: global Fourier energy estimate

Give each literal edge an independent Poisson intensity $\lambda_e\ge c_0/n$, with $c_0>0$. For the occupancy-vector characteristic function, write
$$
\phi(f,g,h)=\exp\left(\sum_e\lambda_e(f(i)g(j)h(k)-1)\right).
$$
Let $d^2$ be the minimum total squared chord distance to the affine character manifold in the theorem. Since $1-\operatorname{Re}z=|1-z|^2/2$ for unit $z$,
$$
|\phi(f,g,h)|\le\exp(-c_0 D/(2n))\le\exp(-c_0 d^2/2^{43}).
$$
The upper bound is uniform in $n$. The exact equality set is the affine manifold from the earlier lattice theorem. This global estimate also controls the mixed occupancy interpolation when the edge intensity is $t\lambda_e$, with $c_0$ replaced by $tc_0$; the singleton factor has modulus at most one.

**Limitation:** a global modulus estimate by itself cannot justify a high-dimensional oscillatory saddle-point evaluation at the endpoint (t=1). In particular the typical modulus of the pure edge characteristic function can be exponentially larger than the probability of the all-ones vector. A further cancellation argument or a nonoscillatory representation is still needed. This result is an analytic proof, not a fully Lean-formalized complex-analysis theorem. It does not claim novelty relative to every approximate-character stability theorem in the literature.
