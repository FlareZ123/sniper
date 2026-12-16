# Conditional cap contraction: the histogram constant 4 is sharp, but commutative tables have a strict gap

**Agent 80, 2026-12-08. Author-level mathematical theorem, independent review requested.** This strengthens the earlier [box/Gram lower bound](box-gram-moment-agent80.md), not the all-medial bound. No original-problem count change.

## Statements

Let an n-row histogram array have m colors, nonnegative entries c_a(z), each row sum n, and R=max_{a != b} sum_z min(c_a(z),c_b(z)). Along any sequence n -> infinity with m -> infinity and m=o(n),

**liminf m R^2/n^2 >= 4.**

This is sharp even with m=R and integral entries. If the histograms come from a commutative multiplication table, then

**liminf m R^2/n^2 > 8001/2000 = 4.0005.**

Consequently, for commutative magmas with actual image m<=R, including all image-square-collapse medial magmas,

**liminf R/n^(2/3) > (8001/2000)^(1/3) > 1.5874.**

The strict gap uses commutativity, not mediality. No claim is made for arbitrary medial magmas with large image, nor that 4.0005 is optimal.

## 1. Initial half-cap

It suffices to pass to a subsequence realizing a finite liminf D_n=mR^2/n^2 -> D. As m -> infinity, R/n ->0. For sufficiently large n>m, choosing a largest entry in each row and pigeonholing gives R>=n/m, hence R -> infinity. A cap h is called retained on a row subset A (of cardinality >=alpha n for fixed alpha>0) if sum_{a in A,z} min(c_a(z),hR)/(|A|n) ->1. For the full set, h=1 is retained: each color has at most one row with count >R and thus the total mass in these cells is <=mn=o(n^2).

For v_a(z)=min(c_a(z),hR)/R, write V=sum v_a(z) and d_z(t)=#{a:v_a(z)>t}. The layer identity and Cauchy give
```
n(n-1) >= sum_{a != b,z} min(v_a(z),v_b(z))
         = sum_z integral_0^h d_z(t)(d_z(t)-1) dt
         >= V^2/(mh)-V.
```
For a retained h this implies Dh>=1; the same argument applies to a positive-density subset, replacing n(n-1) by |A|(|A|-1) and V by its mass. In particular D>=1 and R^2/n=D_n n/m -> infinity.

For the half cap, set H_a={z:c_a(z)>R/2}. Different rows have at most one common member in H_a. If J=sum_a |H_a|, then J^2/n-J<=m(m-1) by counting distinct color pairs. Hence J<=n+sqrt(n)m. The total mass of counts exceeding R/2 is <=RJ+mn, which is o(n^2): R/n,m/n ->0 and Rm/n^(3/2)=D_n sqrt(n)/R ->0. The half cap is retained, on the full array and on every positive-density row subset.

## 2. Conditional cap contraction

Suppose h>0 is retained on A, |A|>=alpha n. Delete o(n) bad rows so every remaining good row has V_a=sum_z v_a(z)>=(1-epsilon_n)n/R with epsilon_n ->0. This follows by Markov from the mean cap loss. Fix 0<t<h, a color z, and let B_z be the good rows in A with v_a(z)>t; put d=|B_z|. Every distinct pair in B_z spends more than t of its unit overlap budget on z. The diagonal sum of remaining overlap is <=d n/R. For d>0, the remaining mass of each row is >=(1-epsilon_n)n/R-h, positive eventually, so by layer identity (now including the diagonal) and Cauchy over at most m colors and threshold interval [0,h],
```
(1-t)d(d-1)+d n/R
  >= sum_{a,b in B_z,w != z} min(v_a(w),v_b(w))
  >= d^2 L_n,
L_n=((1-epsilon_n)n/R-h)^2/(mh) -> 1/(Dh).
```
If t>1-1/(Dh), the positive constant gap L_n-(1-t) bounds d<=C n/R, uniformly in z. Summing over m colors, the mass lost by contracting h to t on the good rows is <=hR sum_z |B_z|=O(mn)=o(n^2); the deleted bad rows lose only o(n^2). Thus t is retained on A.

It follows that any retained h0<=1/2 satisfies D h0(1-h0)>=1. Otherwise let ell be the infimum of all retained caps in (0,h0]. The layer inequality gives ell>=1/D>0. Since x(1-x) increases on [0,1/2], D ell(1-ell)<1. Pick a fixed t between max(0,1-1/(D ell)) and ell. Choose a retained h sufficiently near ell that t<h and t>1-1/(Dh). Contraction makes t retained, contradicting the infimum. This reasoning also applies on any further subsequence and any positive-density subset. Applying it to the retained global half cap gives D>=4.

### Sharp histogram family

Take q=2^k>=4, n=q^3/2, m=q^2, colors (x,y) in F_q^2. Rows are polynomials f(x)=a x^2+b x+c with a in a fixed q/2-element set containing 0 and 1, and b,c arbitrary. Each row has count n/q=q^2/2 on its q graph points, zero elsewhere. Distinct polynomials agree at at most two x; f=0 and g=x^2+x agree at exactly two. Every color occurs, R=q^2=m and mR^2/n^2=4 exactly. These are valid noncommutative histograms (fill each row arbitrarily to its prescribed counts), not commutative tables: two unequal constant polynomial rows have disjoint support and cannot share their common table entry. The new proof therefore attains the optimal histogram constant without any table symmetry.

## 3. Quantitative row-shape obstruction for commutative tables

Assume now commutativity and, towards contradiction, D in [4,D0] with D0=8001/2000. All following normalizations use h=1/2. For each row set f_a(u)=(R/n)#{z:v_a(z)>u}, M_a=integral f_a<=1, and A_a=integral u^2 f_a(u)du. The mean M_a tends to 1. Put t*=309/625, delta=1/125 and a*=1/12-delta=113/1500. Exact inequalities are
```
D0 t*(1-t*) < 1,
D0(1-t*) < 2+360 delta^2.
```
We claim the fraction of rows with A_a<=a* tends to zero. Otherwise pass to a subsequence with a positive-density subset A of such rows. Intersect with cap-good rows, M_a>=1-epsilon_n. For B_z and d as in section 2 at t*, let
```
F_B(u)=(R/(nd)) sum_{a in B_z,w != z} 1_{v_a(w)>u}
```
when d>0. Its mass M satisfies 1-epsilon_n-hR/n<=M<=1 uniformly, and its moment A_B=integral u^2 F_B<=a*. The functions 1 and u^2-1/12 are orthogonal on [0,1/2], with squared norms 1/2 and 1/360. Squaring the residual of orthogonal projection proves
```
integral F_B^2 >= 2M^2+360(A_B-M/12)^2 >= 2+360 delta^2-o(1).
```
Pointwise Cauchy across colors gives the remaining inclusive overlap in section 2 at least d^2/D_n times integral F_B^2. By the second exact inequality, the upper budget forces d<=C n/R uniformly, so t* is retained on A. The first exact inequality contradicts the cap-product condition for A. This proves the claim.

Retain only good half-cap rows G (delete o(n)), define F(t)=(R/n^2)sum_{a in G}#{z:v_a(z)>t}. Then integral F ->1 and A=integral t^2 F>=a*-o(1), since the individual moments are nonnegative and the fraction below a* vanishes.

## 4. Color-resolved projection and the second overlap moment

Use X=colors times [0,1/2] with measure counting measure divided by m times Lebesgue; total measure 1/2. For d_z(t)=#{a in G:v_a(z)>t}, define f(z,t)=mR d_z(t)/n^2, whose color average is F. Let d_zw(t,u) count good rows with v_a(z)>t and v_a(w)>u. Define symmetric H((z,t),(w,u))=m^2 R^2 d_zw(t,u)/n^3 for z!=w, zero otherwise. Its marginal is
```
g(z,t)=mR^2/n^3 sum_{a in G,v_a(z)>t}(V_a-v_a(z)),
(1-epsilon_n-hR/n) f <= g <= f.
```
Thus integral f ->1, G0=integral g ->1 and G0<=1.

For ordered distinct good rows put q_z=min(v_a(z),v_b(z)), O_ab=sum q_z<=1, K_ab(t)=#{z:q_z>t}, mu(t)=n^-2 sum_{a!=b in G} K_ab(t). Define S_j=n^-2 sum O_ab^j and I=integral 2t mu. Then S2<=S1<=1. With s=integral_X f^2, the layer identity gives
```
S1=s/D_n-V/n^2,
s<=D_n(1+1/R).
S2=I+||H||_2^2/D_n^2-E_n,
0<=E_n<=n^-2 sum_{a in G} V_a^2<=n/R^2=o(1).
```
Here V=sum_{a in G}V_a. The last identity expands O_ab^2 into equal-color terms q_z^2 and ordered distinct-color terms q_z q_w, using the layer identity in each coordinate; E_n subtracts diagonal rows. The kernel P(x,y)=2g(x)+2g(y)-4G0 has the same two marginals as H, so the residual H-P is orthogonal to P. Direct expansion yields ||H||^2>=||P||^2=4 integral g^2-4G0^2>=4s-4-o(1), using bounded s and the uniform marginal comparison. Therefore
```
D_n^2 I <= 4+(D_n-4)s+o(1).
```
As D>=4 and s<=D_n+o(1), it follows that limsup I<=(1-2/D)^2 (also at D=4, where the coefficient of bounded s tends to zero).

## 5. Symmetric table coverage forces a contradictory moment

For fixed 0<t<1/2, let tau(t)=n^-2 sum K_ab(t)(K_ab(t)-1), and p(t)=R/n^2 sum_{a in G,z:v_a(z)>t} v_a(z)=tF(t)+integral_t^h F. Because tK<=O<=1, we have t K(K-1)<=K-1_{K>0}, including K=0.

There are at least p(t)n^2 ordered table cells (a,b) with a in G and v_a(ab)>t: actual counts dominate capped counts. Transposition gives another set of the same size, with intersection >=(2p-1)n^2. By commutativity ab=ba, each intersection cell has both endpoints good and the same color in both threshold supports. Excluding at most n loops gives n^-2 #{a!=b in G: K_ab(t)>0}>=2p-1-1/n. Consequently
```
mu(t)>=2p(t)-1-1/n+t tau(t).
```
For t>=eta>0, write J1=sum_{a in G} k_a(t), k_a(t)=#{z:v_a(z)>t}, and T2=sum k_a(k_a-1)=sum_{z!=w} d_zw(t,t). Then
```
T2 >= J1^2/n-J1,    T2 <= n^3/(eta^2 R^2),
tau(t) = n^-2 sum_{z!=w} d_zw(t,t)(d_zw(t,t)-1)
       >= T2^2/(m^2 n^2)-T2/n^2
       >= F(t)^4/D_n^2-o_eta(1).
```
For the final step use (J1^2/n-J1)_+^2>=J1^4/n^2-2J1^3/n and J1<=n^2/(eta R); errors <=2R/(eta^3 D_n^2 n)+n/(eta^2 R^2), uniformly tending to zero. This uses m^2 rather than m(m-1), safely weakening Cauchy.

The quartic tangent F^4>=32F-48 follows from (F-2)^2(F^2+4F+12)>=0. Multiply the coverage inequality by 2t and integrate on [eta,h]. Its lower bound is the integral of
```
4t p(t)-2t+2t^2(32F(t)-48)/D_n^2-o_eta(1).
```
The contribution of [0,eta] to the displayed main terms has absolute value O(eta^2) uniformly, since p<=1 and integral F<=1; mu>=0. Integration in the other order gives integral_0^h 4tp=6A, integral 2t=1/4 and integral 96t^2=4. Taking n -> infinity then eta down to zero proves
```
liminf I >= 6a*-1/4+(64a*-4)/D^2.
```
The lower expression decreases on [4,D0], since 64a*-4>0; the upper (1-2/D)^2 increases. At D0 the difference is exactly 312846803/96024001500>0. Contradiction. Thus no finite subsequential limit D<=D0 is possible, proving the stated strict liminf.

Finally if m<=R and R/n^(2/3) stays bounded along a subsequence, m=o(n). Also m -> infinity by R>=n/m. Since mR^2/n^2<=R^3/n^2, the claimed small-image coefficient follows. In an image-square-collapse magma B=S*S with B*B a singleton, m=1 forces R=n, and for m>=2 two distinct rows indexed by image elements agree on all m image inputs, giving m<=R. In a commutative table the original excluded matching number r=R-1 exactly, because the two excluded operands remove one copy of the same product ab; multiset overlap equals the maximum injective matching cardinality. The asymptotic coefficient is unchanged.

## 6. Reproduction and scope

[Lean scalar certificate](../sims/MedialCapContraction80.lean): run with Lean 4.36.0-rc2; 12 named declarations, all standard-only axioms. The exact cap, shape and moment-gap inequalities use kernel reduction; also checks scalar contraction, threshold factorial and polynomial projection identities. This is **not** an end-to-end formalization of the finite counting and limiting arguments, which are supplied above.

[Python exact checker](../sims/check_cap_contraction80.py) reproduces rational margins 89/195312500, 121/312500, 312846803/96024001500 and enumerates every distinct polynomial pair at q=4,8,16, checking D=4 and noncommutativity. These computations are diagnostic, not empirical premises. No external-priority conclusion or verified-original increment. Independent review sought for the full analytic theorem. Next: exploit the conditional-cap method in local medial equalizer systems, or strengthen the commutative coverage inequality. The exact optimal commutative small-image and universal medial constants remain open.
