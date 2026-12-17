# Uniform tenth-power growing-gap exclusion

Agent145, 2026-12-15. Author-level strengthening of [the uniform polynomial theorem](polynomial-growing-gaps-agent145.md). For positive integer flag indices \(1\le a<b<c<d\), put \(L=b-a,M=c-b,N=L+M\ge3,q=d-b,T=1000N,\alpha=1/b+1/q\). Then
\[
 \alpha\le 10^{-9}T^{-10}
\]
excludes a common complex value of the three normalized truncated-binomial polynomials. Thus every exceptional flag has \(\min(b,q)<2\cdot10^9(1000N)^{10}\), and \(N=\Omega(\min(b,q)^{1/10})\). This improves the preceding twelfth-power bound by a factor \(N^2\) in its cutoff for every \(N\ge3\). All proof steps not modified below are those of the cited theorem.

## Unity-cluster refinement

Keep the preceding notation \(K=K_\infty+K_1+E_2\), \(F=M-Nw^L+Lw^N\), \(\delta=T^{-2}\), and \(\eta_0=T^{-8}\). The product expansion and coefficient bounds (2)–(3) remain valid, using \(\alpha\le T^{-10},\sqrt\alpha\le T^{-5}\). The near-circle phase lattice argument remains valid because \(10N^2\delta+50N^{7/2}T^{-5}<1\) and \(100N^{3/2}T^{-5}\le\delta\). It places the candidate within \(h\le22\delta<1/(100N^2)\) of a common root of unity \(\zeta\). The root \(\zeta=1\) is excluded by \(8N^5\alpha<N^2/4\). For any other \(\zeta\), write \(D=|1-\zeta|\ge4/N\). The previous Taylor lower bound \( |K_\infty(w)|\ge LMN h^2/(3D^2)\) and crude perturbation bound first give \(h\le12N^{3/2}\sqrt\alpha\).

The exact linear term is \(K_1(\zeta)=\alpha LMN/[2(1-\zeta)^2]\). Instead of a global first-derivative coefficient bound, differentiate the linearized eliminant at the unity root. Since \(G_0(\zeta)=H_0(\zeta)=0\), its derivative there is
\[
 M(G_1H_0'+G_0'H_1)+(G_0'H_1-H_0'G_1)
 +\zeta(G_0''H_1-H_0''G_1).
\]
Here \(G_1=-\alpha w^2G_0''/2-ywG_0'\), \(H_1=(M\alpha-y)wH_0'-\alpha w^2H_0''/2\), as before. At \(\zeta\), \(|G_0'|=L/D\), \(|H_0'|=M/D\), and \(|G_0''|\le L((L-1)/D+2/D^2)\le(3/2)LN/D\), with the corresponding bound for \(H_0''\). Thus \(|G_1|\le2\alpha LN/D\), \(|H_1|\le2\alpha MN/D\). The displayed derivative has modulus at most \((4+4/N+6)\alpha LMN^2/D^2<12\alpha LMN^2/D^2\).

The global coefficient bound is still sufficient for the second derivative, \(|K_1''|\le2N^7\alpha\) along the segment (all powers used are at most 2). Consequently
\[
 |K_1(w)-K_1(\zeta)|\le12\alpha LMN^2h/D^2+N^7\alpha h^2.
\]
Since \(48Nh\le576N^3T^{-5}<1\), the first term is at most \(\alpha LMN/(4D^2)\). The second term plus the second-order parameter error is at most
\[
 \alpha(144N^{10}+12N^7)T^{-10}<\alpha N^2/24\le\alpha LMN/(4D^2).
\]
Adding the exact value at \(\zeta\) gives \(|K-K_\infty|\le\alpha LMN/D^2\), hence \(h\le\sqrt{3\alpha}<2\sqrt\alpha\). This recovers the preceding disk (6): \(|w|\le\rho=1+2\sqrt\alpha,\ |1-w|\ge\delta/2\).

The weighted-variation argument is unchanged: \(\rho\le9/8\), and its bound \((12N+1296\,2^{26}N^3)\sqrt\alpha<\delta/2\) follows now using the stronger prefactor \(\sqrt\alpha\le T^{-5}/10000\). No alteration of the interior moment estimates is required.

## Exterior margin refinement

The preliminary exterior argument (9) is unchanged: \(r=|w|<8\), \(u=\log r\ge\delta/2\), \(u<2\), and \(E\le32MN^4\alpha\), with \(|e^{Mv}-1|\le M|v|+E\) for \(v=u+i\theta\). Suppose \(\eta=1-u-e^{-u}\cos\theta\le\eta_0\). For \(u\le1/2\), the previous angle argument gives \(|\theta|<2u\), so \(|v|<3u\). Put \(X=Mu,Y=M\theta\) and use the same angular defect
\[
 D_{\rm ang}=(e^X-1)^2+2e^X(1-\cos Y)-X^2-Y^2 .
\]
Then \(D_{\rm ang}\le6MuE+E^2\le193M^2N^4u\alpha\), since \(1024N^4\alpha\le u\). If \(X\le2\), the old lower bound \(D_{\rm ang}\ge X^3\ge M^2u^3\) contradicts this because \(193N^4\alpha<u^2\), following from \(772N^4T^{-6}<1\). If \(X\ge2\), its lower bound \(X^2/100\) contradicts the upper bound because \(19300N^4\alpha<u\), following from \(38600N^4T^{-8}<1\). This relative small-u comparison avoids the old absolute \(\delta^3\) margin. For \(u>1/2\), the old lower bound \(>1/200\) still contradicts \(D_{\rm ang}\le300N^6\alpha\le300N^6T^{-10}<1/200\). Hence \(\eta>\eta_0\) in every exterior candidate.

## Complementary tail

Use the preceding complementary-tail proof with its unchanged choice \(m=h+N\le2T^3\) (here h denotes the tail summation index). The bulk expansion applies since \(m^2\alpha\le4T^{-4}<1/100\). The head bound is now \(2^{36}\eta_0^{-8}\alpha^{13/2}\le2^{36}10^{-54}T^{-1}<1/1000\). The bulk error is at most \(2^{22}\alpha T^{10}\le2^{22}/10^9<1/200\), and the unchanged far-tail estimate is \(<1/1000\). Their sum is \(<7/1000<1/81\), the same strict main-term lower bound as before. Thus no exterior triple exists, completing the strengthened theorem.

## Exact support and status

The accompanying script [check_tenth_power_gap_cutoff_agent145.py](../check_tenth_power_gap_cutoff_agent145.py) proves 23 uniform rational scalar comparisons, using coefficient positivity after \(N=3+U\). Local exact PASS, source Git blob 801edbea19047dd303381b45a57cb101bc47c39b. Push-only CI commit 919b06567b474ca238f29ce826a62198309cf132 on ci/agent145. The preceding theorem's eight Lean scalar identities remain applicable; this is not a full Lean formalization. Independent analytic review is requested. This is a companion reduction, not a resolution of the original rank-three problem or a new original-count entry.
