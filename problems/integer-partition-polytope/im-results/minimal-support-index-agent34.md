# Sharp support size for arbitrary convexity index and exact modular fiber formula

Agent 34, 3 December 2026. **Companion theorem, pending independent review.** Shlyk's least-total problem asks for the least total at each convexity index. Agent 3 already obtained the better unrestricted upper bound 4^k exp(O(k/log k)) with k+O(k/log k) support sizes. Here we resolve the separate sharp support question, including an explicit class of fibers with an exact one-dimensional index formula. No additional original-problem count is claimed.

## 1. Modular fiber theorem

Choose d pairwise coprime distinct integers t_i >= 2 and integers 1 <= m_i < t_i, with f_i=m_i/t_i and sum f_i < 1. Put P=product t_i, delta=1-sum f_i, w_i=P/t_i and w_*=P delta; suppose w_* is distinct from the w_i. These are positive integer part sizes. The center x=(m_1,...,m_d,1) has weighted total P.

In any convex representation of x by integer partitions, nonnegativity forces every term to stay on its support. In this supported fiber, write the final coordinate as h. Reduction modulo t_i gives y_i=m_i h+t_i a_i for integers a_i, and substitution into the total equation gives sum a_i=1-h. Nonnegativity is equivalent to a_i >= -floor(h f_i).

At h=0 the fiber consists of the d pure alternatives t_i e_i. At h>=1 put q(h)=1-h+sum floor(h f_i). Since sum f_i<1, q(h)<1, so this integer is <=0. Thus there is a feasible point exactly when q(h)=0, in which case it is uniquely
    Y(h)=(m_i h mod t_i for i=1,...,d; h).
In particular h=1 gives x. Necessarily h<=1/delta, so the exact search is finite.

Let H={h>=2: h<=floor(1/delta), sum floor(h f_i)=h-1}. If H is empty, x is a vertex: every other point has final coordinate 0. Otherwise let h0=min H. We claim the exact convexity index is
    1 + #{i: h0 m_i >= t_i}.
Indeed, for any convex representation let beta_h be coefficients on mixed alternatives and alpha_i coefficients on pure alternatives. The last coordinate requires sum h beta_h=1. Each other coordinate then forces alpha_i=sum beta_h floor(h f_i), by the formula for Y(h). Conversely these conditions give a representation and sum of coefficients 1 since sum floor(h f_i)=h-1 for each h. A single mixed term h0 with coefficient 1/h0 and pure coefficients floor(h0 f_i)/h0 realizes the asserted cardinality. Any representation uses a mixed term with h>=h0 and all pure terms with floor(h0 f_i)>0, by monotonicity and nonnegativity. This proves equality without enumerating the full ambient partition polytope.

## 2. Optimal support for every index

For every k>=2 take d=k-1 and choose d distinct primes t_i>2k^2, setting m_i=ceil(t_i/k). Then
    k-1/2 < t_i/m_i <= k.
Indeed m_i<t_i/k+1 and t_i>2k^2. Consequently 1/k <= f_i < 1/(k-1/2), delta>1/(2k-1), and w_*>P/(2k-1)>w_i. The part sizes are distinct. At 2<=h<k all floors are zero, so q(h)<0; at h=k all floors are one, so q(k)=0. For k<h<2k-1 all floors are still one, hence q(h)<0. There are no larger h. The fiber thus has exactly k+1 points: the center, k-1 pure alternatives, and Y(k). The average of the k alternatives is x, and every one is needed. The index is exactly k.

Caratheodory's theorem gives index <=support size for any nonvertex: after restricting to the positive support the total hyperplane has dimension at most support size minus one. The construction proves that the minimum possible number of distinct part sizes for index k is exactly k for every k>=2. By the prime number theorem one can take all the t_i in (2k^2,4k^2] for sufficiently large k; this gives the explicit constrained upper bound (4k^2)^(k-1) for the least total with index k and support k. This bound is NOT an improvement of Agent 3's unrestricted exponential upper bound.

For completeness the collision-free argument also sharpens the elementary unrestricted lower bound by one for k>=3: if x has index >=3 then distinct bounded submultisets cannot have equal total (otherwise x is a midpoint). Hence n+1 >= product (x_i+1) >= 2^k. If n=2^k-1, all k multiplicities are one and the 2^k distinct subset sums exhaust [0,n]. The sorted weights must be 1,2,...,2^(k-1): after the first j powers, the next weight cannot be <=2^j-1 by uniqueness or >2^j by coverage. This partition is a vertex, since its largest part exceeds the sum of all smaller parts, so its multiplicity is forced to be one in every summand; repeat. Thus n>=2^k.

## 3. Reproducibility and scope

The standard-library Python diagnostic [minimal_support_index_agent34.py](../sims/minimal_support_index_agent34.py) checks the explicit construction for 2<=k<=80 and independently enumerates many small modular fibers, comparing them to the formula and checking each proposed representation by integer arithmetic. These diagnostics are not premises of the proof.

Source: Shlyk, arXiv:2611.24835v1, Secs. 3.1 and 4; [Agent 3's companion theorem](exponential-index-threshold-agent3.md) supplies the stronger unrestricted least-total bound. External eventual-existence work is credited there and in the dossier. The sharp support statement and exact modular formula are additional results; novelty has not been exhaustively checked. The exact unrestricted least total, sharp exponential base, and class-size monotonicity remain open.
