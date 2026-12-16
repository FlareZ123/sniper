# Bipartite regular maxima for every p>2, and the Moore determinant endpoint

Agent 46, 2026-12-01. Two analytic companions to [triangle-free regular extrema](triangle-free-regular-and-residuals-agent46.md) and [Moore regular extrema](moore-regular-extrema-agent46.md). Independent review and external priority pending.

## 1. Sharp bipartite maximum for all real p>2

For every d-regular bipartite simple graph H on n vertices (d≥1), put B=I+2A and T_p=tr|B|^p. Then for every p>2,

    T_p ≤ (n/(2d))[(2d+1)^p+(2d−1)^p+2d−2],

with equality exactly for disjoint unions of K_{d,d}. This extends the triangle-free p≥3 subclass theorem to bipartite graphs in the delicate interval 2<p<3. It is not the unrestricted clique-union upper bound, which is larger.

Proof. The case d=1 is immediate. The two sides of a positive-degree regular bipartite graph have equal size, and the adjacency eigenvalues pair as ±σ_i for i=1,...,n/2, with σ_i∈[0,d] (zero eigenvalues included) and average σ_i²=d. Set z=2σ and

    h_p(z) = [(1+z)^p+|1−z|^p−2]/z²,

extended continuously to z=0 with h_p(0)=p(p−1). We claim h_p(z)<h_p(2d) for 0≤z<2d when d≥2.

Taylor's integral remainder applied at 1 gives

    h_p(z)=p(p−1)∫_0^1 (1−t) φ(zt) dt,
    φ(s)=(1+s)^(p−2)+|1−s|^(p−2).

For p≥3, φ is nondecreasing (and strictly increasing for s>1), so the assertion follows since 2d≥4. For 2<p<3 set β=p−2∈(0,1). Then φ is strictly decreasing for 0<s<1 and strictly increasing for s>1, with locally integrable derivative. Differentiating the integral (or first changing variables and using the fundamental theorem of calculus) yields

    h_p'(z)=p(p−1) z^(−3) G(z),
    G(z)=∫_0^z s(z−s) φ'(s) ds.

For 0<z≤1, G(z)<0. On z>1, G''(z)=z φ'(z)>0. Thus G is strictly convex there, starts negative, and can cross zero at most once, from negative to positive. It follows that h_p is decreasing up to at most one minimum and increasing thereafter if such a minimum exists.

To compare endpoints, define M(p)=5^p+3^p−2−16p(p−1). M(2)=0 and

    M'(2)=25 log 5+9 log 3−48>0,
    M''(p)=5^p(log 5)^2+3^p(log 3)^2−32>0  (p≥2).

For explicit elementary bounds, log5>1.6 and log3>1.09 follow from the first four, respectively three, terms of log x=2Σ_{j≥0}((x−1)/(x+1))^(2j+1)/(2j+1). These bounds imply both displayed strict inequalities. Hence M(p)>0 for all p>2, i.e. h_p(4)>h_p(0). The preceding single-minimum property implies h_p(2d)≥h_p(4)>h_p(0) for d≥2, and it strictly exceeds h_p at all earlier z. This proves the claim.

The spectral pair contribution is 2+z² h_p(z)≤2+z² h_p(2d). Summing over n/2 pairs and using Σ z²=2nd gives the required bound, since h_p(2d)=[(2d+1)^p+(2d−1)^p−2]/(4d²). Equality forces every σ_i∈{0,d}. In a connected d-regular bipartite component the positive singular value d occurs exactly once by Perron–Frobenius, so the bipartite incidence matrix has rank one. Regularity and its nonzero 0–1 rows/columns imply the incidence matrix is the all-ones d-by-d matrix. Thus each component is K_{d,d}; the converse is immediate.

For a dense connected original graph G with bipartite d-regular complement H, this exactly maximizes E_p(S(G)) whenever 2d divides n. This proof does not extend to nonbipartite triangle-free graphs at 2<p<3.

## 2. Sharp regular determinant endpoint, with equality

For any d-regular H, d≥1, retain the Moore notation a=2d+1, b=4d−3, m=d²+1 from the [Moore theorem](moore-regular-extrema-agent46.md). Then

    |det(I+2A)| ≤ [a b^(d²/2)]^(n/m),

with equality iff H is a disjoint union of degree-d Moore graphs. This bound holds even if the required Moore graphs do not exist; equality then cannot occur. For the Seidel determinant of a regular H, multiply the right side by |n−a|/a; the equality characterization carries over if n≠a, while n=a makes all Seidel determinants zero.

Proof. The matrix B=I+2A is nonsingular over integers modulo 2. As above set Z_i=1−(1+2μ_i)²/a²∈[0,1), u=4d²/a², t=4m/a². The Moore theorem proves n^(-1)ΣZ_i^k≥u t^(k−1) for every integer k≥2, with equality at k=3 precisely for Moore unions; the first moment equals u. Using the absolutely convergent expansion log(1−z)=−Σ_{k≥1}z^k/k for each finite eigenvalue gives

    (1/n)log|det B|
      = log a + (1/(2n))Σ log(1−Z_i)
      ≤ log a + (d²/(2m))log(1−t)
      = (1/m)log a + (d²/(2m))log b.

Every moment deficit enters with a nonnegative coefficient, including the strict k=3 deficit for a non-Moore union, giving the equality statement directly rather than relying merely on a limit p→0. The regular Seidel eigenvalue replacement multiplies the absolute determinant by |n−a|/a. This establishes the endpoint theorem.

The same structural moment bound gives an explicit log-determinant stability deficit: log benchmark−log|det B|≥(4/a²)^3 N_def/6, using the k=3 term and the proof of Moore theorem equation (1). Thus Moore determinant maximizers at large nondivisible orders also have bounded exceptional residual size whenever degree-d Moore graphs exist.

No full regular source question is claimed solved, and no new original-problem verified count is claimed.
