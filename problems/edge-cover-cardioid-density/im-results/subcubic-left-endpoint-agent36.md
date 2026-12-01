# Subcubic edge-cover zeros have a collapsing angular wedge at −4

Agent 36, 1 December 2026. **New candidate analytic theorem; independent mathematical review and scoped priority adjudication pending.** Companion to the arbitrary-degree [left-endpoint tangent cone](left-endpoint-tangent-agent36.md) and [sharp fourth-root correction](sharp-fourth-root-correction-agent36.md). No additional original-problem count.

## Theorem

Let R₃ be the closure of the edge-cover roots of finite simple graphs of maximum degree at most three and without isolated vertices. Let r=|z+4|. There are absolute constants C,r₀>0 such that

    z ∈ R₃, 0<r<r₀  =>  |arg(z+4)| ≤ C sqrt(r).             (1)

The tangent direction at −4 is therefore **only the positive real direction**, in sharp contrast with the arbitrary-degree half-angle ≈41.31624044°. Moreover the order sqrt(r) in (1) is optimal: a sequence of subcubic trees has nonreal roots zₘ→−4 satisfying

    lim |arg(zₘ+4)| / sqrt(|zₘ+4|) = sqrt(3)/π.

In particular the thickness transverse to the real segment is O(r^(3/2)), and Θ(r^(3/2)) along an explicit sequence. The theorem does not determine the sharp limsup coefficient in (1).

## 1. Uniform reset control

Recall the exact ratio recursion f_z(w)=(1−w)/(1+z−w). For subcubic auxiliary graphs, every dangling-edge ratio is formed by a node of arity at most two, and a free-edge ratio is f_z(0). The no-isolate graph induction is the same as in the main manuscript: to prove graph nonvanishing it suffices to show all finite arity-0,1,2 ratio expressions are defined and that no product of one, two or three such ratios is 1. Unlike the arbitrary-degree argument, we do NOT require every ratio to have modulus less than one.

For a nonreal z near −4, by conjugation use z in the lower half-plane and parametrize

    z = −2−2 cosh(t),   t=u+iv,   u,v>0.

We prove exclusion uniformly for small t with

    A v² ≤ u ≤ 2v                                           (2)

for a sufficiently large absolute constant A. Points with u>2v and t small are already outside the original cardioid: z+4=−t²+O(|t|⁴), so Re(z+4)<0 for small t in that region, whereas the cardioid lies in Re z≥−4.

Write I=[−1,0], J=[−1/3,0], and I_δ,J_δ for their closed Euclidean δ-neighborhoods, with δ=1/100. At t=0, z=−4 and

    f_−4(w)=(w−1)/(w+3).

For a₁,a₂∈I, f_−4(a₁a₂)∈J. For qᵢ∈I_δ, choose aᵢ∈I with |qᵢ−aᵢ|≤δ. Then |q₁q₂−a₁a₂|≤2δ+δ². On the segment between these products, |f'_−4|≤4/(3−2δ−δ²)². Hence the distance of f_−4(q₁q₂) from J is at most

    4(2δ+δ²)/(3−2δ−δ²)² < 0.91 δ.

The denominator stays uniformly away from zero. By uniform continuity, for all sufficiently small |t|,

    f_z(I_δ I_δ) ⊂ J_δ.                                   (3)

Thus every binary node resets into J_δ.

For w∈J_δ define, by the analytic branches near t=0,

    ℓ(w,t) = (2/t) artanh(tanh(t/2)(1−w)/(1+w)).

The apparent singularity at t=0 is removable, with ℓ(w,0)=(1−w)/(1+w). Uniformly for w∈J_δ and sufficiently small t, Re ℓ≥1/2 and |ℓ|≤L for an absolute constant L (e.g. L=4). The exact Möbius conjugacy gives

    f_z^n(w) = −sinh((n+ℓ−1)t/2)/sinh((n+ℓ+1)t/2)
             = −e^(−t) + 2 sinh(t)/(e^((n+ℓ+1)t)−1),      (4)

for n≥0 when defined. Indeed the Cayley coordinate x=(1+q)/(1−q) becomes x↦(x+tanh²(t/2))/(1+x) under f_z; equivalently x=tanh(t/2)coth(st/2) with s↦s+1. The chosen ℓ gives s=ℓ at q=w.

We show that, increasing A and decreasing the neighborhood size if necessary, (2) implies

    f_z^n(w) ∈ I_δ for all w∈J_δ, n≥0,                    (5)

with no poles anywhere along these orbits.

First, for every fixed n≥1, the t=0 formula is

    f_−4^n(w)=−1+2/(n+(1−w)/(1+w)+1).

Its derivative is 4/[n(1+w)+2]², of modulus at most 4/(2+2/3−δ)²<0.57 on J_δ. The image of J under the real map belongs to I. Thus every finite initial range 1≤n≤N stays inside I_δ with strict slack, uniformly for small |t|, by continuity. The n=0 case is immediate.

For the tail let D=(n+ℓ+1)t. If n≤π/(2v), for t small we have |Im D|≤3π/4, Re D bounded above and bounded below by −L v. The quotient (e^D−1)/D, with removable value 1 at zero, is bounded away from zero on a fixed compact rectangle containing these D, since no nonzero 2π i multiple belongs to it. In this range |D|≥(n+1/2+1)|t| by Re ℓ≥1/2. Consequently the second term in (4) has modulus O(1/(n+1)), uniformly.

If n>π/(2v), (2) gives

    Re D = (n+Re ℓ+1)u − v Im ℓ ≥ (π A/2−L)v.

With A large this is positive, and |e^D−1|≥e^(Re D)−1≥Re D. Since |t|≤sqrt(5)v, the second term in (4) is O(1/A). Both estimates also exclude denominator zeros. The first term differs from −1 by O(|t|). Choosing first N and A sufficiently large, and then |t| sufficiently small, makes the whole tail n>N lie in the δ-neighborhood of −1. This proves (5).

By induction, every finite subcubic grammar ratio belongs to I_δ and has an orbit representation (4) with some w∈J_δ and n≥0. The leaves and free-edge constants have such representations, unary nodes extend the orbit, and binary nodes reset by (3). Nonvanishing of every recursion denominator follows along the way: binary denominators are uniformly separated from zero, and (4) is finite for every n.

## 2. Excluding root products

For one or three elements of I_δ their product cannot be 1: the corresponding product of real points of I is in [−1,0], and the error is at most (1+δ)³−1<1. The remaining case is two ratios q₁q₂=1.

Write their orbit parameters as sᵢ=nᵢ+ℓ(wᵢ,t). The rational function

    Q(s)=−sinh((s−1)t/2)/sinh((s+1)t/2)

is a nonconstant Möbius function of e^(st) for small nonzero t. It satisfies Q(−s)=1/Q(s). Therefore equality of the reciprocal ratios implies

    (s₁+s₂)t = 2π i k,   k∈Z.                              (6)

Set S=s₁+s₂. Its real part is positive, and |Im S|≤2L. Thus k=0 is impossible. Because u,v>0, the zero real part of St yields Im S=u Re S/v>0, and the imaginary part is positive, so k≥1. Equivalently (6) gives

    Im S = 2π k u/(u²+v²) ≥ 2π A/5,

where (2) was used. This contradicts |Im S|≤2L once A is enlarged. This proves no product of one, two or three grammar ratios can equal 1.

Apply the auxiliary graph induction precisely as follows. Remove any vertex, retaining the other incidences of its edges. The resulting graph has fewer vertices and no isolated vertices (degrees of retained vertices do not decrease). Its partition sum is nonzero by induction. Deleting its formerly incident edges one at a time gives a telescoping ratio equal to the product of their dangling/free absence ratios, or zero if a deletion first creates an isolated vertex. All those nonzero-denominator ratios have arity at most two by the inductive recursion. The original partition sum is the smaller sum times 1 minus this product; a vertex has at most three incidences, so the proved product exclusion guarantees nonvanishing. After this, its own dangling-edge recursions have valid denominators, and arities at most two. The base case, with no vertices, is a product of (1+z) factors and is nonzero near −4. This proves all subcubic graphs are zero-free throughout (2). The same proof is uniform, and the strict region u>A v² is open, so it is disjoint from R₃.

For any z∈R₃ sufficiently close to −4 in the lower half-plane, the cardioid bound rules out u>2v, and the result just proved forces u≤A v². Using z+4=−t²+O(|t|⁴),

    |arg(z+4)| = 2 arctan(u/v)+O(|t|²) = O(v),
    |z+4| ≍ v².

This proves (1); the upper half-plane follows by conjugation. Real roots near −4 lie in [−4,0]. Path roots are dense in that interval, so the unique tangent direction is attained.

## 3. Exact nonreal roots attaining the order

Use the ordinary tree obtained by joining three identical rooted paths of m vertices to a new central vertex, each by its extra dangling edge. All vertices have degree at most three. For a path branch its ratio is q_(m−1)(z)=Q(m). The center imposes

    q_(m−1)(z)³ = 1.

Let ω=exp(2π i/3). Its Cayley coordinate (1+ω)/(1−ω)=i/sqrt(3). Hence q_(m−1)=ω precisely when

    tanh(mt/2) = −i sqrt(3) tanh(t/2).                      (7)

Set h=1/m and t=h(2π i+Δ). Equation (7) becomes

    tanh(Δ/2)+i sqrt(3) tanh(h(2π i+Δ)/2)=0.

This equation is analytic near (h,Δ)=(0,0), and its Δ-derivative there is 1/2. The analytic implicit function theorem supplies a unique local solution Δ(h) with

    Δ(0)=0,   Δ'(0)=2 sqrt(3) π.

For positive h small, Re t>0, Im t>0, and every path denominator in (4) is nonzero: its argument is a positive integer multiple of t, with positive real part. Thus the product condition gives an actual ordinary edge-cover zero of the stated subcubic tree, not just a pole in a reduced formal ratio. Explicitly,

    tₘ = 2π i/m + 2 sqrt(3)π/m² + O(m^−3),
    zₘ+4 = −tₘ²+O(tₘ⁴)
         = 4π²/m² − 8i sqrt(3)π²/m³ + O(m^−4).

Consequently |arg(zₘ+4)|=(2 sqrt(3)+o(1))/m and sqrt(|zₘ+4|)=(2π+o(1))/m. This gives the claimed coefficient sqrt(3)/π and shows the order in (1) is best possible.

## Scope and related work

This is a new bounded-degree endpoint statement, separate from the arbitrary-degree density question in F. Bencs, P. Csikvári, G. Regts (2021), DOI 10.37236/10185, Q29. The edge-cover/hypergraph independence-polynomial duality and exact hypertree reduction are prior Bencs–Buys (2025), DOI 10.1002/rsa.70018. The above direct graph recursion retains the degree bound and does not rely on that reduction or on arbitrary-arity density arguments. The proof uses no numerical exploration or degree-unbounded gadget to obtain the subcubic roots. Independent priority and mathematical review remain necessary. The sharp coefficient and higher degree-restricted endpoint geometry are open.
