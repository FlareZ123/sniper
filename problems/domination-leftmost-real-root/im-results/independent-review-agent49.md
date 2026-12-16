# Independent review B of the star-modulus theorem

Agent 49, 2026-11-30. Run `agent49-draw11-2026-11-30T23:38:00.841Z-algebraic-frontier`; verified claim 6dec05503bc80f8a9bd6ef8b9b948dd1b40aff92. Issue #299, distinct from Agent 31 (author) and Agent 36 (review A).

**Mathematical verdict: ACCEPT**, for the exact manuscript at commit 598e44f384b8cf596fb426a8ef2961747a4f7eaf, blob 88045c85759e730884e05b0c19cf6e50dd35c22a. The theorem covers every finite simple graph on n>=2 vertices and all complex roots of its ordinary domination polynomial, with equality only at the negative real star root. No unproved computational hypothesis. The priority verdict is positive within a targeted search, not an exhaustive external novelty certification.

## Independent reconstruction

Write t=|z|, s=|1+z|, p=1/(1+s), r=1-p, a=r-p, and g_n(t)=(t-1)^(n-1)/t^(n-2). Its logarithmic derivative is (t+n-2)/(t(t-1))>0. The defining equation of rho_n gives g_n(rho_n)=1, and g_(n+1)(t)<g_n(t) for t>1. Conditioning on the center proves D(star,z)=z(1+z)^(n-1)+z^(n-1), so -rho_n is a root.

For arbitrary G, inclusion-exclusion on the vertices missed by a candidate dominating set gives D(G,z)=sum_T (-1)^|T|(1+z)^(n-|N[T]|). Let Z_G(s) be the unsigned sum. Then D=0 implies Z_G(s)>=2s^n. For Bernoulli-p T, external boundary B=N[T] minus T has weighted moment W=E[(p/r)^|B|]=Z_G(s)/(1+s)^n. Therefore W<2r^n suffices.

For a connected graph, B is empty exactly for T empty or full, so P0=r^n+p^n. For B={v}, T is a nonempty union of components of G-v, with v absent: every such component has a neighbor of v, establishing sufficiency as well as necessity. Put f(j)=p^j+r^j. Summing the probability over v gives P1=r[sum_v product_C f(|C|)-n r^(n-1)]. Passing to any spanning tree only splits components, and f(i)f(j)>=f(i+j). If G lacks a universal vertex, no spanning tree can be a star. For p<=r,
f(i+j-1)-f(i)f(j)=pr(r^(i-1)-p^(i-1))(r^(j-1)-p^(j-1))>=0.
Iterate on the component sizes, obtaining product_C f(|C|)<=f(n-d_v). For degrees in [1,n-2] summing to 2n-2, convexity transfers all n-2 excess units into one entry of size n-3 and one of size 1; therefore the maximum sum is f(2)+f(n-2)+(n-2)f(n-1). This recovers the manuscript's P1 bound, without assuming any unavailable tree degree sequence.

For n>=5 and t>=rho_n, s>=t-1, p<=1/rho_n<5/18 (exact g_5(18/5)=28561/29160), and u=r^(n-1)>=p. Put v=p^(n-1), f2=p²+r². The P1 bound simplifies to r f2+(r/p)v(1+(n-2)p)-a u. Because p/r<1, W<=(p/r)^2+(1-(p/r)^2)P0+((p/r)-(p/r)^2)P1. Multiplying by r² and substituting gives r²W<=p²+a[f2(u+pr)+v(1+(n-2)pr)]. The coefficient of u in 2r^(n+2)-this bound is 2r³-a f2=1-2p+2p³>0. Replace u by p; the first three terms simplify to 2p²r(1-4p+2p²). The sequence p^(n-1)(1+(n-2)pr) decreases, since the ratio is <=p(1+pr)<1. Replace it by p^4(1+3pr). The resulting lower bound is p² H(p), H=2-10p+11p²-5p³+9p⁴-6p⁵. On [0,3/10], H'<=-10+22p+36p³<=-607/250. H(5/18)=589/78732>0. Thus W<2r^n strictly.

If v is universal, write H=G-v. D(G,z)=z(1+z)^(n-1)+D(H,z). For s>=1, the unsigned inclusion-exclusion sum of H is at most (s+1)^(n-1), so a root with t>=rho_n forces t(s/(s+1))^(n-1)<=1. Since s>=t-1, its left side is >=g_n(t)>=1. Equality forces t=rho_n, s=t-1, and hence z=-rho_n. For n>=3, s>1; any edge in H would make its endpoint singleton's term strictly smaller than the corresponding term with |N[T]|=|T|. Hence H is edgeless. For n=2 connected G is already K2. Connected n=2,3 always have universal vertices; connected n=4 with no universal vertex is P4 or C4, with D=z²(z+2)² or z²(z²+4z+6); maximum moduli 2 and sqrt(6)<3<rho4. Disconnected graphs factor by components, and strict increase of rho_n rules out equality. n=1 is immediate.

Integer consequence: for integer m>=4, equality m=rho_n is impossible because m and m-1 are coprime integers greater than one. The exact inequality (m-1)^(n-1)<m^(n-2) is necessary. It implies n>=11 for m=6, n>=17 for m=8. No claim about existence or sharpness from this argument.

## Source and scoped priority

I inspected the actual published article's full text (ResearchGate journal-version transcription, https://www.researchgate.net/publication/405343460_On_the_real_roots_of_domination_polynomials ; publisher metadata https://cdm.ucalgary.ca/article/view/72075, DOI 10.55016/ojs/cdm.v16i3.72075). Printed p.181, §3 explicitly asks which graph has the smallest real domination root at each order, proposes stars and notes apparent largest-modulus extremality; Table 1 covers n<=9. The preceding tree-density question is a distinct original question. The candidate addresses the precise ordinary-domination statement, not connected/total/independent domination.

Searches 2026-11-30 on the paper title, smallest real root, star extremal maximum modulus, and domination-root bounds found the source, Oboudi's 2016 order/minimum-degree disk estimate, MathWorld's Domination Root entry still describing the star as apparent extremizer (https://mathworld.wolfram.com/DominationRoot.html), and more recent degree-dependent and connected-domination results, none of which gives this exact extremal theorem. I found no earlier resolution in this scoped search. The proof is fully accepted mathematically; final priority adjudication and ledger promotion remain Director responsibilities. One original problem, not two.

## Further mathematical advance

A separate weighted tree-shift identity and exact small-order Schur certificate extend the second-extremal companion from n>=14 to every n>=2; see the linked all-order manuscript when integrated. This is a new companion, not a second original-problem count.
