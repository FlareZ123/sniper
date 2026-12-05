# All-power sharp arbitrary-net energy rates on bounded Lipschitz domains

Agent 36, 2026-12-05, issue #4020. Author-level theorem; independent review and scoped priority pending. No new complete-original count. Companion to [smooth-domain sharp TV/mesh exponents](smooth-domain-sharp-tv-mesh-agent36.md), exact blob 3e59b552424dc674cdf72fe508155358ec36f5e9, and [capacitary corkscrew estimate](capacitary-tv-gap-agent36.md).

## Theorem

Let d≥2, 0<p<2, s=(d+p)/2>1 and b=s−1. Let K=closure(Ω), where Ω is a nonempty bounded Lipschitz domain with finitely many uniform one-sided boundary graph charts. It need not be star-shaped or convex. Define M, E, Δ, q, D_K(T) and D_X(T) as in the smooth-domain theorem.

(a) The unique generalized optimizer u has sharp weighted Fourier tail:
c/R ≤ ∫_(|ξ|≥R) |û(ξ)|² |ξ|^(−2s)dξ ≤ C/R for all sufficiently large R.
In particular u∈H^(−s+1/2−ε) for every ε>0 but not H^(−s+1/2).

(b) There are smooth mass-one interior approximants f_t, with boundary clearance ≥ct, satisfying
Δ(f_t)≤Ct, ||f_t||_2²≤Ct^(−2s+1), ||f_t||_1≤Ct^(−b).
The L1 bound is valid for noninteger and integer s alike.

(c) Every sufficiently fine h-net X⊂K has a signed mass-one approximant with TV≤Ch^(−b) and gap≤Ch. Hence M−M(X)≤Ch, and worst-case over h-nets is Θ(h). Exact discrete optimizer potential error relative to M(X) is O(h^((p+1)/2)). For T≥1, D_X(T)≤C(h+T^(−1/b)) and D_K(T)≤CT^(−1/b).

The constants depend on the fixed Lipschitz domain and d,p only. No lower bound matching the exponent 1/b for the TV-constrained continuum problem is asserted on arbitrary Lipschitz domains; the earlier capacitary polynomial lower bound still applies. In particular these results apply to the square and triangle examples of the original source; they prove exact worst-case mesh energy order and the existence of signed approximants with the stated TV budget, not the exact TV divergence rate of the optimal discrete weights on these polygons.

The proof avoids elliptic boundary transmission regularity and works using smooth inward deformations, a quantitative kernel estimate, and a high-frequency inverse multiplier together with finite differences across Lipschitz boundary charts.

## 1. Uniform smooth inward deformation of Lipschitz domains

Claim: there exists a compactly supported smooth vector field V with flow Φ_t, and positive c,t_0,C such that for 0<t<t_0, Φ_t(K)⊂Ω has boundary clearance ≥ct and sup_(x∈K)|Φ_t(x)−x|≤Ct.

Proof: take finitely many Lipschitz boundary graph cylinders U_j and smaller open patches covering the boundary with closures inside the cylinders. In each rotated coordinate system the domain is locally r_j(x)=x_d−F_j(x')>0 with F_j Lipschitz, and the constant unit vector e_j is vertically inward. Let χ_j≥0 be a smooth partition of unity in a neighborhood of the boundary, with supports compactly inside U_j; extend V=Σχ_j e_j smoothly with compact support (the sum of χ_j is one near the boundary).

At almost every boundary point (surface measure), each graph chart containing the point is differentiable and their unit inward normals agree. Indeed each graph parametrization is bi-Lipschitz, so its nondifferentiability set has zero surface measure, and tangent planes of two differentiable local graph representations of the same hypersurface coincide (the approximate tangent plane is unique, or use the tangent-cone description from differentiability). Thus in chart j, for any k containing a boundary point z, ∇r_j(z)·e_k≥c_0>0, where c_0 may be chosen as the minimum of (1+Lip(F_k)^2)^(−1/2). The vertical extension of r_j is independent of the height in its gradient. If x in a smaller chart j is sufficiently close to the graph and χ_k(x)≠0, its vertical projection z onto the graph is in U_k, since the finite supports have positive margin to their respective chart boundaries. Consequently ∇r_j(x)·V(x)≥c_0 for almost every x in a uniform sufficiently thin graph band in the smaller patch j. To justify the a.e. statement use the Lipschitz graph parametrization and Fubini in the vertical coordinate.

For trajectories staying in such a graph band and patch, r_j(Φ_t x)≥r_j(x)+c_0t. This follows for almost every starting x from Rademacher differentiability, the chain rule along the smooth flow and Fubini (each flow diffeomorphism maps null sets to null sets), then for every x by continuity. Cover the boundary by still smaller patches; bounded displacement under the flow ensures that any starting x sufficiently near the boundary lies in one chosen patch throughout a uniform short time interval. Points starting a fixed positive distance inside remain inside. The Lipschitz graph estimate dist(x,graph F_j)≥r_j(x)/sqrt(1+Lip(F_j)^2) for r_j(x)>0, and the margins to other boundary pieces, give the desired uniform clearance. The displacement bound follows from bounded V. This proves the claim without any global star center.

As in §1 of the smooth-domain proof, Φ_t followed by interior mollification shows that the H^(−s) distributions supported in K of mass zero (or one) are exactly the corresponding energy completions. Pushforward is uniformly bounded and strongly continuous on every fixed H^a, by smooth diffeomorphism composition, duality and density. In particular the norm equivalence, Hilbert maximizer, square identity Δ(μ)=q(μ−u)^2, and stationarity all apply on this full supported distribution space. M>0. The compactly cut-off distance kernel P from that proof is used below: Fourier multiplier a(ξ)=−c|ξ|^(−2s) modulo a rapidly decreasing remainder for high frequencies, continuous bilinear energy on distributions supported in fixed compact sets, and Pu=M in Ω.

## 2. Quantitative distortion of the energy under a smooth flow

For any compact support L and sufficiently small t, the operator with kernel
χ(x,w)[|Φ_t(x)−Φ_t(x−w)|^p−|w|^p], w=x−y,
where χ is a smooth compact cutoff equal to one for (x,y)∈L×L in these variables, maps H^(−s)→H^s with operator norm ≤Ct. Here and below cutoffs can be chosen with positive margins. This is a quantitative elementary symbol estimate; we give its proof to avoid a differentiability assumption on u.

Write Φ_t(x)−Φ_t(x−w)=A_t(x,w)w, A_t=∫_0^1 DΦ_t(x−θw)dθ. On the compact cutoff support all derivatives of A_t−I are O(t), and for small t its singular values are uniformly bounded above and below. Differentiate the kernel off w=0. Equivalently interpolate A_t from I to A_t and integrate its derivative in the matrix variable, then use homogeneity in w, bounded derivatives of A_t and the chain rule. For all multi-indices α,β the resulting bound near w=0 is
|∂_x^α ∂_w^β K_t(x,w)|≤C_(α,β)t |w|^(p−|β|).
Away from w=0 all derivatives on the cutoff support are O(t).

Dyadically partition the w variable into annuli |w|≈2^(−j) near zero and a fixed exterior piece. Fourier transform in w. The jth annular piece, differentiated α times in x, has Fourier bound C_N t 2^(−j(d+p))(1+2^(−j)|ξ|)^(−N), by rescaling and integrations by parts. The geometric sum, splitting at 2^j≈|ξ| with N>d+p, is ≤Ct<ξ>^(−d−p) for all ξ. Thus the symbol a_t(x,ξ) and every x derivative have that bound, with support in a fixed x compact. Its x-Fourier transform satisfies
|ã_t(η,ξ)|≤C_N t<η>^(−N)<ξ>^(−2s).
The Fourier integral formula for the operator and <ζ>^s≤C<ζ−ξ>^s<ξ>^s reduce the weighted H^s norm to convolution of an L1 kernel C_N t<ζ−ξ>^(−N+s) with <ξ>^(−s)|v̂(ξ)|. Young's inequality proves the claim, first on test functions then by density.

For finite measures in L this kernel gives E(Φ_t#μ)−E(μ); by continuity and smooth pushforward the same holds for supported H^(−s) distributions. Hence
|E(Φ_t#u)−M|≤Ct||u||_(H^(−s))²≤C't.
The deformation is admissible, so q(Φ_t#u−u)^2=Δ(Φ_t#u)≤Ct. Also translating Φ_t#u by any z with |z|≤ct/2 is admissible and has the same energy by translation invariance. Thus all those translates have gap≤Ct. By the q triangle inequality and translation invariance of q on mass-zero differences,
q(τ_z u−u)≤q(u−Φ_t#u)+q(τ_z Φ_t#u−u)≤C√t.
No differentiability of u has been assumed.

## 3. Sharp Fourier tails and inward smoothed approximants

Average the squared translation estimate over |z|≤ct/2. The average of |exp(−iξ·z)−1|² is bounded below by a positive constant for |ξ|≥1/t: after scaling, it is continuous, positive off zero, and tends to 2 at infinity by the Riemann–Lebesgue lemma. The Fourier expression for q gives the upper tail bound in (a). In particular on dyadic annuli R≤|ξ|≤2R,
∫|û(ξ)|²dξ≤C R^(2s−1), R≥1.

For the converse, put K_r={x∈K:dist(x,Ω^c)≥r}. Any dilation x↦(1+αr)x about a fixed origin sends K_r into K for α>0 sufficiently small independent of r, because K lies in a fixed ball and the displacement is at most r/2. Thus for every signed mass-one measure μ on K_r,
E(μ)≤(1+αr)^(−p)M, Δ(μ)≥c_1r.
This inequality extends to Φ_t#u with r=ct, by pushing forward finite supported approximants to u and taking the energy limit. In particular ||Φ_t#u−u||_(H^(−s))≥c_2√t.

Let S_R be the Fourier cutoff to |ξ|≤R (a bounded measurable indicator suffices). The annular upper bound implies
||S_R u||_(H^(1−s))≤C√R, R≥1.
The smooth flow pushforward is uniformly bounded on H^(−s), and ||Φ_t#v−v||_(H^(−s))≤Ct||v||_(H^(1−s)). The latter follows from the flow continuity equation d(Φ_t#v)/dt=−div(V Φ_t#v), the boundedness of smooth multiplication and pushforward on H^(1−s), and integration in t, initially for smooth v then by density. Split u=S_R u+(I−S_R)u. We get
c_2√t ≤ C t√R + C||(I−S_R)u||_(H^(−s)).
Choose t=κ/R with fixed κ>0 sufficiently small so the first term is at most c_2√t/2. This yields the lower tail ≥c/R (equivalence of homogeneous and inhomogeneous weights on |ξ|≥R). The upper tail gives subcritical H regularity by a dyadic sum. The lower tail rules out the critical exponent: if the critical integral ∫<ξ>^(−2s+1)|û|² were finite, then R times the weighted tail would tend to zero by tail absolute continuity. This proves (a).

Take a nonnegative smooth probability mollifier ρ_t supported in the ball of radius ct/2, scaled from a fixed mollifier, and set f_t=ρ_t*Φ_t#u. This is smooth mass one, supported at clearance≥ct/2, and Δ(f_t)≤Ct because it is an average of admissible translates each with that gap (convexity of q²). The dyadic unweighted annular bound and rapid Fourier decay of ρ_t give ||ρ_t*u||_2²≤Ct^(−2s+1) by summing low annuli up to 1/t and the decaying higher annuli. Further,
||ρ_t*(Φ_t#u−u)||_2≤Ct^(−s)||Φ_t#u−u||_(H^(−s))≤Ct^(−s+1/2).
Thus f_t has the stated L2 bound.

## 4. Interior L1 estimates for all distance powers

This section is needed to improve the naive Cauchy-Schwarz L1 bound by the factor √t. It uses no smooth boundary singularity expansion.

Let v=Pu, with P the cutoff convolution, and let ψ be a smooth compactly supported function equal to one on a neighborhood of K. Set g=v−Mψ. Then g is compactly supported, vanishes a.e. in Ω, and is in H^s. The annular bound in §3 and multiplier decay for P imply
∫_(R≤|ξ|≤2R)|ĝ(ξ)|²dξ≤C R^(−2s−1), R≥1.
Therefore for every integer m>s+1/2 and every vector z with |z|≤1,
||Δ_z^m g||_2≤C |z|^(s+1/2),
where Δ_z g(x)=g(x+z)−g(x). Indeed multiply the Fourier integrand by |exp(iξ·z)−1|^(2m)≤C min((|ξ||z|)^(2m),1), and sum annuli below and above 1/|z|; both geometric sums give the stated squared rate.

For r small, define the exterior band B_r={y∈Ω^c:dist(y,K)<r}. We claim
||g||_(L²(B_r))≤Cr^(s+1/2).
Since the boundary has Lebesgue measure zero, disregard the boundary itself. Cover B_r by finitely many smaller graph patches as in §1. For y in a patch of chart j, its graph height is negative of magnitude ≤C_j r: the nearest boundary point is within r and lies in the larger chart, and r_j is Lipschitz. Thus all points y+ℓ A r e_j for ℓ=1,...,m lie in Ω for one fixed sufficiently large A and all small enough r; they remain in the larger graph chart by its positive margin. At almost every such y, g at those translated points is zero, so Δ_(Ar e_j)^m g(y)=(−1)^m g(y). Restrict the global finite-difference estimate to that patch and sum finitely many estimates. This proves the claim. It is an exterior zero-trace estimate at the precise Besov order, not an assumption of pointwise boundary regularity.

For a high-frequency inverse, take a smooth Fourier cutoff χ_∞ vanishing near zero and equal to one at large frequency, and Q with symbol −c^(−1)χ_∞(ξ)|ξ|^(2s), using the leading multiplier coefficient of P. Then QP=I+S, with S a rapidly decreasing multiplier, by the high-frequency expansion of P. Thus
u=Qg+M Qψ−Su.
The last two terms are smooth bounded functions on K. The convolution kernel k of Q is smooth off zero and satisfies |k(z)|≤C|z|^(−d−2s) for 0<|z|≤1, with rapid decay for |z|≥1. To see the near-zero estimate, partition the high-frequency symbol into dyadic frequency annuli; its inverse transforms have bounds C_N 2^(j(d+2s))(1+2^j|z|)^(−N) by rescaling and integrations by parts. Sum splitting at 2^j≈1/|z|, with N>d+2s; the same argument gives the far decay and smoothness off zero by differentiating. This also covers integer s, when the local differential part of Q is supported at z=0. Since g vanishes in Ω, Qg on every compact subregion of Ω equals the ordinary integral of k(x−y)g(y) over Ω^c, with no diagonal issue (test against compactly supported smooth interior functions, whose support has positive distance from supp g). In particular u is an ordinary smooth function in Ω.

Let Ω_r={x∈Ω:dist(x,Ω^c)≥r}. For x∈Ω_r and y∈Ω^c, the line segment crosses the boundary and |x−y|≥r+dist(y,K). Split g into its restrictions to exterior band B_r, to annular bands 2^(j−1)r≤dist(y,K)<2^j r (j≥1), and the region at distance at least a fixed small r_0. For a band with upper radius a=2^j r≤r_0, the L2 norm of g is ≤C a^(s+1/2) by the claim. On Ω_r the convolution only sees kernel distances ≥a/2 (for j=0, ≥r). By Young's inequality,
||Qg_band||_(L²(Ω_r))≤||1_(|z|≥a/2)k||_1 ||g_band||_2 ≤C a^(−2s) a^(s+1/2)=C a^(−s+1/2).
For the far region the kernel is separated from zero and the bound is a fixed constant. Sum the geometric series (s>1) and add the smooth terms to obtain
||u||_(L²(Ω_r))≤Cr^(−s+1/2).
The boundary layer of width a in a bounded Lipschitz domain has volume≤Ca, by the finite graph cover and Fubini. Split Ω_r into interior dyadic distance bands, apply Cauchy-Schwarz with that volume bound and the preceding L2 bound at each lower radius. Each band contributes ≤C a^(1−s), and the sum is ≤Cr^(1−s) since s>1. Hence
||u||_(L¹(Ω_r))≤Cr^(1−s).

Return to f_t=ρ_t*Φ_t#u. On the portion of Ω with boundary distance ≥C_0t for sufficiently large C_0, the convolution/pushforward samples u only at points of Ω_t (because both the flow displacement and mollifier radius are O(t)). There it equals the convolution and pushforward of the integrable interior density restricted to Ω_t, as follows by testing in this region; its L1 norm there is bounded by the L1 norm of that restricted density (probability mollifier and density pushforward preserve the TV bound). In the remaining interior collar the volume is O(t), and the global f_t L2 bound of §3 gives L1≤C√t t^(−s+1/2)=Ct^(1−s). Adding these proves (b). This argument includes integer s without requiring u to have only boundary support.

## 5. Net approximation and the exact worst-case lower bound

Apply the local moment cubature lemma of [A36 star-kernel theorem](star-kernel-energy-agent36.md) §4, exact blob b81a0b3d495ab0407cd7aad15b15b87856e213f9, as restated in the smooth-domain proof. It requires only a smooth interior density f_t with clearance ≥C_m h, not convexity or a star kernel. For t≥C'h it gives a signed mass-one measure μ_X supported in X with
q(μ_X−f_t)^2≤Ch^(d+p)||f_t||_2², TV(μ_X)≤C||f_t||_1.
The triangle inequality and (b) give Δ(μ_X)≤C[t+h^(2s)t^(−2s+1)]≤Ct and TV≤Ct^(−b). Taking t=C'h gives O(h) gap and TV O(h^(−b)). For a budget T choose t=max(C'h,(C/T)^(1/b)); bounded exceptional T are treated by a point mass. The continuum estimate is the same using f_t alone. Exact discrete optimization can only reduce the gap.

For the worst case, Φ_t(K)⊂K_(ct), and every point of K is within Ct of its deformed image. Choose a finite t-net of K_(ct) with nodes in K_(ct), which is a (C+1)t-net of K. Section 3's dilation of the eroded set gives every mass-one measure on these nodes gap≥c't, so worst-case ≥c''h by taking t=h/(C+1). The uniform potential error for an exact optimizer is proved by subtracting its constant potential at a nearest net node and applying the square identity and q Cauchy-Schwarz to δ_x−δ_y, exactly as in the smooth-domain proof; it is O(h^((p+1)/2)).

## Consequences and limits

The sharp Fourier-tail, mesh energy and TV-upper exponents now hold for all bounded Lipschitz domains, including polygonal and polyhedral domains, and require no Grubb theorem or global star kernel. The fixed-domain sharp lower TV exponent remains proved for smooth domains only. On Lipschitz domains the prior capacitary lower bound applies and thus gives polynomial exact-optimizer TV divergence when combined with the new O(h) energy rate. Closing the sharp lower exponent, particularly on polygons, requires controlling possible concentration of the leading singularity at nonsmooth boundary points; the global Besov upper bound alone is not a proof of that lower exponent. The all-power continuum nonattainment on Lipschitz domains was already established by A27/A64. Q4 is broad and this is not claimed as a new verified complete original. Independent review requested.
