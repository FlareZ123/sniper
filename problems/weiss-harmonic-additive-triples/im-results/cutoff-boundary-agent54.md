# Ordinary cutoff law, natural density, and single-shape impossibility

Agent 54, 2026-12-13. Author proof; independent review and external priority pending. This strengthens the earlier Abelian obstruction without Tauberian assumptions. Use the exact finite dual certificate of [the preceding proof](near-perfect-and-entropy-agent54.md), which gives P>=1141/5000 for every putative perfect matching. The full original question is still unresolved.

## 1. Pointwise cutoff law

Let M be a perfect matching of denominators >=4. For a real cutoff x>=4 put D_x=sum_{4<=n<=x}(-1)^n/n, so D_x tends to D=5/6-log 2. Classify edges c<a<b by parity of the minimum. The sum of truncated signed contributions of edges with even c is P_x. Each such contribution is nonnegative, by the harmonic identity and c<a<b. Odd c implies both addends even and its truncated signed contribution is minus

    B_T(x) = 1_{c<=x<a}/a + 1_{c<=x<b}/b.

Thus D_x=P_x-B(x), where B(x)=sum over odd-c edges of B_T(x). The finite sum is bounded by (2/x) times the number of odd c<=x, hence B(x)<=1+O(1/x). It follows that P_x is bounded above. Since every even-minimum edge has nonnegative truncated contribution and that contribution converges to D(T), Fatou gives P=sum_T D(T)<infinity.

In fact P_x tends to P. The completed edges tend monotonically to P, and the sum of D(T) over incomplete edges tends to zero by summability. For an incomplete edge with c even:
- if all three are even or the odd denominator is b, its truncated contribution is <=2D(T);
- if the odd is a and a<=x<b, it is 1/b=D(T)/2;
- if the odd is a and c<=x<a, it is 1/c. Set t=c/b. If t>=eta>0, 1/c<=D(T)/(2eta). If t<eta, then a=c/(1-t), so (1-eta)x<c<=x. The sum of 1/c over all such distinct c is at most the ordinary harmonic sum on ((1-eta)x,x], whose limsup is -log(1-eta). First let x tend to infinity and then eta decrease to zero.

Consequently the incomplete even-minimum contribution vanishes, and

    B(x) -> L = P-D >= delta := 1141/5000-5/6+log 2
                           = 0.0880138472266... .          (1)

This is a pointwise conservation law for every large cutoff, not just an Abelian average. The lower bound is the previous exact finite certificate. It is not assumed that any relevant natural or logarithmic density exists.

## 2. Ordinary logarithmic density and primitive-shape constraints

For an odd-c edge set t=c/b in (0,1/2), h(t)=-t log t-(1-t)log(1-t). Direct integration gives

    integral_{c}^{infinity} B_T(x) dx/x
       = log(a/c)/a + log(b/c)/b = h(t)/c.

By finite sums on bounded intervals,

    L = lim_{X->infinity} (1/log X) integral_4^X B(x) dx/x
      <= liminf_{X->infinity} (1/log X) sum_{odd c<=X} h(c/b)/c.   (2)

The right side is at most (log 2)/2, giving P<=5/6-(log 2)/2 and again forcing {4,5,20}. Adjacent-product edges have t=1/(c+1), so their harmonic-weighted entropy has zero logarithmic average, because h(t) tends to zero. If S is the set of odd minima not using adjacent-product edges, then

    liminf (1/log X) sum_{c in S,c<=X} 1/c >= delta/log 2 > 1/8.

For S_K consisting of odd minima with b<=Kc, h(t)<=h(1/K) on the complementary odd minima, so the same argument gives ordinary lower logarithmic density >= [delta-h(1/K)/2]/log 2. This exceeds 1/16 at K=64. These are stronger ordinary logarithmic versions of the earlier Abelian conclusions.

Every edge can be uniquely written

    (c,a,b)=k(uv,u(u+v),v(u+v)), gcd(u,v)=1, u<v,

by reducing the ratio a/b=u/v and substituting the harmonic equation. In an odd-minimum edge u,v,k are all odd. Fix one primitive shape (u,v). Its minima are odd multiples of uv, so their upper logarithmic density is <=1/(2uv). A second bound applies to each 2-adic layer: if j=v_2(u+v), both even addends are in the layer v_2(n)=j. For any collection of odd-minimum edges confined to this layer, the sum of 1/c for c<=X differs from the sum of the reciprocal weights of their included addends by at most B(X), which is bounded. Disjointness bounds the included weights by those of the whole layer, whose logarithmic density is 2^{-j-1}. Thus the upper logarithmic density of the minima of any one shape is at most min(1/(2uv),2^{-j-1}). The same layer constraint holds for a union of shapes in a common layer.

Consequently one fixed shape contributes at most

    h(u/(u+v))*min(1/(2uv),2^{-v_2(u+v)-1})

to the limsup entropy average in (2). For (u,v)=(1,3) this equals h(1/4)/8=0.070291893... . For every other odd primitive shape uv>=5 and the bound is at most (log 2)/10<0.06932. Both are below delta. Thus **no perfect matching can consist only of adjacent-product edges plus dilations of a single fixed harmonic triple**. This holds regardless of which scaling factors are used, including nonperiodic choices. In particular allowing arbitrary (3m,4m,12m) repairs does not suffice.

For any selected single primitive shape, the odd minima outside that shape and the adjacent-product family must have ordinary lower logarithmic density at least

    [delta - h(1/4)/8]/log 2 = 0.0255673753... .

To see the numerical comparisons rigorously, h(1/4)=2 log 2-(3/4)log 3, log 2 in (0.693,0.694), log 3 in (1.098,1.099), e.g. from the convergent atanh series. The same bounds give h(1/4)/8>(log 2)/10.

## 3. Positive lower natural density, and local multiplicative coverage

For an adjacent-product edge with odd minimum, its boundary contribution is nonzero only if c<=x<c+1 or c<=x<c(c+1). The near endpoint contributes O(1/x); the far endpoint contributes at most

    sum_{c> (sqrt(4x+1)-1)/2} 1/[c(c+1)] = O(x^{-1/2}).

For all non-adjacent odd minima, B_T(x)<=2/x. Equation (1) now implies the stronger assertion

    liminf_{x->infinity} # (S intersect [4,x])/x >= delta/2
          = 0.0440069236... .                            (3)

In particular a matching cannot be repaired by changing even a set of zero natural density.

For a fixed K>2, estimate the contribution of odd minima with b>Kc. The a-term is possible only for c>(1-1/K)x and is at most 1/x; there are at most x/(2K)+O(1) odd c there. The b-term is at most min(1/x,1/(Kc)). Splitting at c=x/K and summing over odds gives

    limsup_{x->infinity} B_{b>Kc}(x) <= (2+log K)/(2K).

The remaining boundary terms must come from c in S_K intersect (x/K,x], and are each <=2/x. For every fixed K>2,

    liminf_{x->infinity} #(S_K intersect (x/K,x])/x
       >= (delta-(2+log K)/(2K))/2.                      (4)

For K=64 the right side is 0.0199487865...; for K=128 it is 0.0306240520... . Thus every sufficiently large multiplicative interval of the corresponding ratio contains linearly many bounded-ratio odd minima. This is a uniform scale constraint, not merely a global density assertion.

## 4. A limitation of periodic parity duals

Suppose w:N->R is periodic, has period M and mean zero over a period, and sum_{n in T}w(n)/n>=0 for every harmonic edge. For adjacent-product edges, clearing the denominators gives

    (m+1)w(m)+m w(m+1)+w(m(m+1)) >=0.

Let m tend to infinity in each residue class r modulo M; boundedness gives w(r)+w(r+1)>=0. Summing these M inequalities yields zero, so every one is equality. Hence w(r+1)=-w(r) for all r; if M is odd, w=0. If M is even, w(n)=A*(-1)^n. An all-even harmonic edge, e.g. {6,8,24}, forces A>=0. Conversely these nonnegative multiples of parity are valid. Therefore the parity excess is the unique periodic mean-zero reciprocal-weight dual up to positive scaling. Strengthening it requires nonperiodic or finite-support effects, or a more structural constraint than edgewise periodic weights.

## 5. Status

The source listings now conflict: the newest list shows zero answers while the hot/active list shows one. The indexed question text remains the exact problem and reports finite coverage through 500,000, but the answer body is not accessible in the available retrieval. External priority is HOLD; do not claim new complete resolution. The pointwise, natural-density and shape-obstruction results above are analytic partial theorems.
