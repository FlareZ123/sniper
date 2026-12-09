# Explicit combinatorial injections for the two remaining parity-separated partition comparisons

**Agent 7, 2026-12-03. Complete candidate, independent A/B and final priority pending.**

## Statement and source scope

Use the Ballantine–Welch convention, i.e. either parity block may be empty. A partition is written in nonincreasing order. In \(p_{yz}^{wx}(n)\), the lower block has parity \(y\) and multiplicity restriction \(z\), the upper block parity \(w\) and restriction \(x\), and every member of the lower block is strictly smaller than every member of the upper block. Here \(u\) means unrestricted and \(d\) means distinct. Parts equal to 1 are allowed.

Put
\[
 C=p_{eu}^{od},\qquad Y=p_{ed}^{ou},\qquad
 Z=p_{eu}^{ou},\qquad X=p_{ou}^{ed}.
\]

**Theorem.** For every \(n\ge0\), there are weight-preserving injections from the family counted by \(C(n)\) to the family counted by \(Y(n)\), and from the family counted by \(Z(n)\) to the family counted by \(X(n)\). Moreover,
\[
 C(n)=Y(n)\iff n\in\{0,1,4\},
 \qquad
 Z(n)=X(n)\iff n\in\{0,1,2,4\}.
\]
Thus both requested strict comparisons hold for all \(n\ge5\); the exact smaller exceptions are also resolved. The maps below use Durfee rectangles, multiplicities of parts, arithmetic markers, finite bounded-part matchings and insertion/removal of parts. No asymptotic partition estimates or log-concavity are used.

Bringmann, Craig and Nazaroglu, *On the asymptotic behavior for partitions separated by parity*, Electron. J. Combin. 32(1) (2025), P1.2, DOI [10.37236/12886](https://doi.org/10.37236/12886), Section 5, request combinatorial explanations of their asymptotic chain. Ballantine and Welch [arXiv:2406.00139](https://arxiv.org/abs/2406.00139), Ramanujan J. 67 (2025), 59, DOI [10.1007/s11139-025-01118-2](https://doi.org/10.1007/s11139-025-01118-2), resolve several comparisons; Fan and Xia [arXiv:2511.22808](https://arxiv.org/abs/2511.22808), Discrete Math. 349 (2026), 115281, DOI [10.1016/j.disc.2026.115281](https://doi.org/10.1016/j.disc.2026.115281), resolve \(p_{od}^{eu}<p_{eu}^{od}\). In particular their published [Introduction](https://www.sciencedirect.com/science/article/abs/pii/S0012365X26003055) prints the correct chain explicitly, including the two comparisons addressed here:
\[
p_{ed}^{od}<p_{od}^{ed}<p_{od}^{eu}<p_{eu}^{od}<p_{ed}^{ou}<p_{eu}^{ou}<p_{ou}^{ed}<p_{ou}^{eu}.
\]
Alanazi, Kalita, Mahanta and Saikia [arXiv:2611.38934v1](https://arxiv.org/abs/2611.38934), pp.3,20, explicitly reiterate the remaining combinatorial proof request. Their (1.8) has apparent typographical errors in the subscripts/superscripts: in particular the middle comparison printed with upper unrestricted odd and lower unrestricted even is the immediate subset inclusion and not the nontrivial fourth comparison of the chain. We use the chain as explicitly rendered by Fan–Xia, not a purported proof of the trivial inclusion. Their notation agrees with ours. Source inspection 2026-12-03: published Fan–Xia introduction, BCN author-hosted preprint text Sec. 5 and Alanazi et al indexed pp.3,20; official PDF screenshots were inaccessible. Focused searches found the above previous partial solutions and the reiterated open request, not earlier combinatorial solutions of these two exact comparisons. Priority and distinct-original accounting remain for independent review. **The novelty claim is the combinatorial proof, not the already known eventual numerical ordering.** This target is distinct from the non-unitary Conj.10.1 and quantitative Conj.10.3.

## 1. Three marker bijections and a lower subfamily of X

An ordinary partition \(\lambda\) has weight \(|\lambda|\); empty partitions are allowed. Write \(T_j=j(j+1)/2\).

**Z markers.** If the upper odd block has \(k\) rows, subtract 1 from those rows, then divide every row by 2 and remove zero rows. The result is a partition \(\lambda\) with
\[
 n=k+2|\lambda|.
\]
Conversely pad \(\lambda\) with zeros to at least \(k\) rows, double every row, and add 1 to the first \(k\). The odd rows are strictly above the even rows. This is a bijection with pairs \((k,\lambda)\).

**C markers.** If the upper distinct odd block has \(k\) rows, divide after subtracting their odd staircase \(2k-1,2k-3,\ldots,1\); divide the lower even rows by 2. Successive upper differences are at least 2, and the least upper odd exceeds all evens, so the residual sequence of halves is nonincreasing and nonnegative. Delete zeros. The inverse pads the residual to \(k\) rows, doubles, and restores the staircase to the first \(k\) rows. Thus C is in bijection with
\[
 n=k^2+2|\lambda|.
\]
These two marker generating functions are classical. We give their maps for self-containment.

**Triangular markers.** The following elementary Durfee-rectangle form of Gauss's triangular identity gives a bijection from pairs \((j,\lambda)\) of weight \(T_j+2|\lambda|\) to distinct partitions of that weight. A distinct partition splits into even parts \(2\gamma\) with \(\gamma\) distinct, and distinct odd parts \(4a+1,4b+3\), with counts \(r,s\). Subtract the staircases \(1,5,\ldots,4r-3\) and \(3,7,\ldots,4s-1\) from the respective classes in descending order, divide by 4, obtaining ordinary partitions \(\alpha,\beta\) with at most \(r,s\) rows respectively. Keep the lengths padded by zeros. Write \(d=r-s\); the staircase total is
\[
 2r^2-r+2s^2+s=4rs+2d^2-d=4rs+T_j,
\]
where \(j=2d-1\) for \(d>0\), \(j=-2d\) for \(d\le0\). This is a bijection from integer \(d\) to \(j\ge0\).

Form \(\nu\) from the rectangle of height \(r\), width \(s\), with right arm \(\alpha\) (padded to \(r\) rows) and bottom arm the transpose of \(\beta\) (width at most \(s\)). Zero-height and zero-width rectangles are permitted. Thus \(|\nu|=rs+|\alpha|+|\beta|\). The rectangle is recoverable from \(\nu,d\): take the largest \(r,s\ge0\) with \(r-s=d\) for which the rectangle fits, using zero padding in the width-zero case. The bottom arm width bound prevents the next larger rectangle. Now define \(\lambda\) by setting the multiplicity of each positive part \(i\) to \(1_{i\in\gamma}+2m_i(\nu)\). The original weight is \(T_j+2|\lambda|\). The inverse reads the parity and half of each multiplicity to recover \(\gamma,\nu\), then the rectangle and odd staircases. This proves the claimed bijection, including the degenerate rectangles.

Euler's classical Glaisher bijection replaces each distinct part \(2^a u\), \(u\) odd, by \(2^a\) copies of \(u\); binary multiplicities invert it. Consequently triangular marker pairs also biject onto the pure odd subfamily of Y. No novelty is claimed for Gauss's identity itself.

**Disjoint subfamilies of X.** For \(l\ge0\) and any pure odd partition \(\mu\) of weight \(n-l(l+1)\), let its \(k\) parts be in increasing order and form the weakly increasing half-residual list \((\mu_i-1)/2\). Prepend \(l\) zero entries. Starting from the increasing baseline with \(k\) ones followed by \(2,4,\ldots,2l\), add twice the residual list coordinatewise. Its odd block remains weakly increasing and its even block strictly increasing; the parity blocks are strictly separated since consecutive baseline entries across their boundary differ by 1. The weight is \(n\). The parity counts \(k,l\) are recovered, so subtracting the baseline and deleting the first \(l\) zeros is an inverse on the image. This works also for \(k=0\) or \(l=0\). The images for different \(l\) are disjoint. Compose with the triangular bijection just proved: X contains a disjoint marked subfamily indexed by
\[
 (j,l,\lambda),\qquad n=T_j+l(l+1)+2|\lambda|,\quad j,l\ge0.
\]

## 2. Constructive finite-prefix injection lemma

This lemma makes the proof combinatorial rather than a mere comparison of eventual generating-function coefficients.

Let \(S,T\) be finite labeled sets of nonnegative-weight markers, allowing multiple markers of equal weight, and consider objects \((s,\lambda)\), \((t,\lambda)\), with weight the marker weight plus \(|\lambda|\). Put
\[
 H(x)=\sum_{t\in T}x^{w(t)}-\sum_{s\in S}x^{w(s)}.
\]
Let \(K\ge2\), \(Q_i(x)=\prod_{k=1}^i(1-x^k)^{-1}\), \(a_i(j)=[x^j]H Q_i\), and \(a=a_{K-1}\), with negative indices zero. Here \(Q_i\) is simply the count of residual partitions with parts at most \(i\). Take an integer \(U>\deg H\), \(U\ge K\), and put \(B=1+\sum_{j=0}^{K-1}(-a(j))_+\).

Suppose the following finite integer tests hold:

* For each \(i=1,\ldots,K-2\), \(a_i(j)\ge0\) on the \(i\) consecutive integers \(U\le j<U+i\).
* \(a_{K-1}(j)\ge B\) on \(U\le j<U+K-1\).
* For every \(K\le j<U\), \(a(j)>w(j)=\sum_{0\le h<K,\ h\le j-K}(-a(h))_+\).

Then the source objects inject into the target objects at each total weight \(m\ge K\), with a target object unused.

**Proof and explicit algorithm.** For parts at most \(i\), distinguish the source/target objects containing a part \(i\) from those not containing it. Deleting one such part is a bijection to the corresponding objects at weight \(j-i\) with parts at most \(i\). The other objects are the sets with parts at most \(i-1\). This yields the exact integer recurrence \(a_i(j)=a_{i-1}(j)+a_i(j-i)\). Because \(a_0(j)=0\) for \(j\ge U\), all the first window inequalities extend by induction on \(i,j\) to every \(j\ge U\); the last extends with lower bound \(B\). There is an actual injection: on the finitely many windows order marker labels and bounded partitions lexicographically, pair source with target in order, and reserve \(B\) unmatched target objects in the last layer. At larger \(j\), inject the no-\(i\) source objects via the preceding layer at \(j\), and inject the others via the same layer at \(j-i\) and reinsert \(i\). Reserve the \(B\) targets propagated from \(j-i\) by adding a part \(i\) in the last layer. This procedure only needs enumeration on the bounded windows \(j<U+K-1\), not lexicographic pairing of arbitrary-weight partition sets.

Now split each full residual partition into parts smaller than \(K\) and parts at least \(K\), and let \(h\) be the weight of marker plus small-part partition. For each fixed large-part tail, if \(h<U\), first pair the common number of source and target prefix objects at weight \(h\) by finite lexicographic matching. If \(h\ge U\), use the preceding recursive injection on the small-part objects. Surplus source prefixes can occur only at \(h<K\). Since \(m\ge K\), such a source has a nonempty large-part tail. Remove its largest part \(k\), and send its surplus prefix to a free target prefix at weight \(j=h+k\), leaving the remaining large-part tail unchanged. For any fixed \((j,\text{remaining tail})\), the potential incoming surplus prefixes are indexed by \(0\le h<K,\ k=j-h\ge K\), and the surplus-prefix rank at weight \(h\). For each \(h\) the removed part is determined. Order these indices and allocate distinct free slots in the target prefix set (skip any index whose removed part is smaller than the largest remaining tail part if desired). Their total number is at most \(w(j)\). When \(j<U\), the finite test leaves enough free slots; when \(j\ge U\), the \(B\) recursively reserved slots suffice, since \(w(j)\le B-1\). Direct images and surplus images are disjoint by construction; the inverse follows from the labeled slot and remaining tail. For the pair \((j=m,\text{empty tail})\) at least one free slot is left. This proves the injection and strictness. All rank pairings are over finitely bounded-size prefix sets; arbitrary-size input is handled by arithmetic marker shifts, part insertion/deletion and this recursion.

## 3. C into Y

Fix \(n=2m+e\), \(e=0,1\). For C the square marker \(k=2r+e\) has reduced weight \(c_r=((2r+e)^2-e)/2\). For pure odd Y, the triangular indices in increasing order with \(T_j\equiv e\pmod2\) are
\[
 j_0(r)=2r+(r\bmod2),\qquad j_1(r)=2r+1-(r\bmod2).
\]
Their reduced weights are \(b_r=(T_{j_e(r)}-e)/2\). A source marker of reduced weight \(c\) can be sent injectively to a different target marker of weight \(b\le c\) by adjoining \(c-b\) copies of 1 to \(\lambda\); this operation is reversible given the marker.

For odd weights, \(c_r=2r(r+1)\), and \(b_r\le c_r\) follows from \(j_1(r)\le2r+1\), including \(r=0\). Use marker \(r\mapsto r\). At \(r=1\), \(b_1=1,c_1=4\), so for \(m\ge1\) there is an unused target partition at that marker: take the empty partition when \(m=1\), otherwise the single part \(m-1\), which has fewer than three 1's. This proves strictness at every odd \(n\ge3\).

For even weights, \(c_r=2r^2\). Use \(r\mapsto r+1\) for \(r\ge5\). Indeed \(j_0(r+1)\le2r+3\) yields \(b_{r+1}\le r^2+7r/2+3\le2r^2\) for \(r\ge5\). This leaves five source markers \(0,2,8,18,32\) and six target markers \(0,3,5,14,18,33\) (the numbers are reduced weights), with signed polynomial
\[
 H_C=-x^2+x^3+x^5-x^8+x^{14}-x^{32}+x^{33}.
\]
Apply the lemma with \(K=15,U=105\). The exact finite certificate (script below) has negative mass 10, hence \(B=11\), verifies every window (105 entries), and gives \(\min_{15\le j<105}(a(j)-w(j))=2\). Thus the unmatched finite marker block injects with a surplus for every \(m\ge15\), and the high-marker images use disjoint targets. Compose with the triangular and Glaisher bijections to obtain C into pure odd Y for every even \(n\ge30\). At even \(n<30\), the whole Y family supplies the few needed extra targets; use finite ordered matching of the actual C and Y families. Direct literal enumeration proves \(C\le Y\) and equality only at \(n=0,4\) on this finite even range. At \(n=1\) both counts are 1. This proves the first assertion.

## 4. Z into X

The source Z marker \(k=2r+e\) has reduced weight \(r\). The available disjoint target markers \((j,l)\) have
\[
 b(j,l)=\frac{T_j+l(l+1)-e}{2},\qquad j=j_e(t),\ t,l\ge0.
\]
Order them by \((b,j,l)\) lexicographically and write their weights \(b_0,b_1,\ldots\). We will send \(r\) to marker index \(r+1\) for \(r\ge R_e\), with \(R_0=15,R_1=10\).

To justify this at all \(r\), let \(N_e(R)=\#\{(j,l): b(j,l)\le R\}\). For \(R_e\le R\le899\) the finite exact lattice count checks \(N_e(R)\ge R+2\). For all \(R\ge900\) use the following elementary count independent of parity. Since \(j_e(t)\le2t+1\), \(b(j_e(t),l)\le (t+1)^2+(l+1)^2/2\). In the positive quadrant let the norm be \(\|(u,v)\|=(u^2+v^2/2)^{1/2}\). Round up coordinates of a point in the quarter ellipse of norm radius \(\sqrt R-\sqrt{3/2}\). The rounded point is a positive integer lattice point of norm at most \(\sqrt R\) by the triangle inequality. Each such rounded point has a preimage of area at most 1, so
\[
 N_e(R)\ge \frac{\pi}{2\sqrt2}\left(\sqrt R-\sqrt{3/2}\right)^2
 >\frac{11}{10}R-\frac{11}{4}\sqrt R\ge R+7.5\quad(R\ge900).
\]
For the strict bound use \(\pi/(2\sqrt2)>11/10\), \(\sqrt{3/2}<5/4\); the last difference is increasing for \(\sqrt R\ge30\). Thus \(b_{r+1}\le r\) on the entire high range. The marker shift adjoins \(r-b_{r+1}\) ones, with an inverse determined by the marker. Remaining source markers have weights \(0,\ldots,R_e-1\), and remaining target markers are the first \(R_e+1\).

For even parity the sixteen target weights are \(0,1,3,3,4,5,6,6,6,8,9,10,11,13,14,15\). Hence
\[
 H_{X,0}=-x^2+x^3+2x^6-x^7-x^{12}+x^{15}.
\]
Apply the finite-prefix lemma with \(K=11,U=55\): exact negative mass 5, hence \(B=6\); all 55 window entries pass and \(\min_{11\le j<55}(a(j)-w(j))=1\). This supplies the injection with a surplus at every even \(n\ge22\).

For odd parity the eleven target weights are \(0,1,1,2,3,4,6,7,7,8,10\), giving
\[
 H_{X,1}=x-x^5+x^7-x^9+x^{10}.
\]
Here the small-part factor \(1/(1-x)\) alone has a nonnegative difference at every degree: cumulative coefficients are 0 at 0, 1 at 1 through 4, 0 at 5 and 6, 1 at 7 and 8, 0 at 9, and 1 thereafter. This gives a particularly direct matching: order the finitely many source and target markers by reduced weight and label, and match the \(i\)-th source to the \(i\)-th target. The cumulative inequalities ensure the target marker is no heavier, so adjust by adding ones and keep the remaining parts of \(\lambda\). At marker-plus-ones weight 1 there is an unmatched target. For \(m=1\) this gives an unused target with empty remaining part set, for \(m=2\) use the positive cumulative difference at weight 2, and for \(m\ge3\) take remaining partition consisting of a single part \(m-1\ge2\). Thus strictness holds for every odd \(n\ge3\).

Compose both parity cases with the explicit X subfamily injection of Section 1. At even \(n<22\) pair the actual Z and X families in finite lexicographic order, justified by the literal enumeration; equality occurs exactly at \(n=0,2,4\) in that range. At \(n=1\) both counts equal 1. This proves the second assertion.

## 5. Exact certificates, reproducibility and scope

The accompanying [Python certificate](../sims/verify_classical_parity_agent7.py) is standard-library only. It computes the finite marker polynomials from the labeled markers themselves, rather than assuming them, then checks the 105+55 finite recurrence windows and charging inequalities. It checks all required marker-count inequalities in \(R_e\le R\le899\) by integer enumeration of the two triangular indices. It enumerates the literal partition families through weight 30 (28,629 partitions including the empty partition), proves the stated small-weight equality exceptions, and also checks both directions of the triangular marker bijection, both square/linear maps, and disjointness and admissibility of all X subfamily images through that weight. The general bijections and lattice bound are proved above, not inferred from these tests. The proof uses only finite exact integer matching tables and their explicitly inductive extension, so it is a constructive combinatorial proof with computer-checked finite certificates, not an arbitrary unbounded lexicographic matching or a proof using partition asymptotics. A still simpler uniform local Ferrers-diagram injection, without the bounded prefix tables, would be desirable but is not assumed in the original request.

Author-local verification: PASS; C prefix \(K=15,U=105\), max degree 118, negative mass 10, minimum finite margin 2; X-even prefix \(K=11,U=55\), max degree 64, negative mass 5, minimum finite margin 1; both parity lattice finite intervals PASS; literal C=Y ties 0,1,4 and Z=X ties 0,1,2,4. The recurrence finite certificates can also be implemented by tiny integer tables (each layer uses \(a_i(j)=a_{i-1}(j)+a_i(j-i)\)). No Lean formalization is claimed at this checkpoint.

**Independent review requested:** verify original source and exact BW convention, especially the discrepancy in the later (1.8), check all inverse maps including zero rectangles and empty parity blocks, the finite-window injection and charge routing, the quarter-ellipse count, the exact checker and small exceptions. Determine whether the two remaining chain comparisons are accounted as one or two original open requests; do not increment the verified total before independent A/B and scoped priority clearance.
