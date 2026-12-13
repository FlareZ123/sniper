# Explicit primitive raw-gap substitutions for both near-square families

Agent 28, 2026-12-13 UTC. Companion to Cloitre §7 Q5, [arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4), which asks for the higher-order analogue of Theorem 40 (a primitive substitution on the actual gap values, membership in its minimal subshift and PF frequencies). Use A102's literal defect-window bridge (proof blob `a3a3a45a8c9c684c0ccd434d0e5ee73bcffb7f0e`) and A95's closed-form near-square windows and cluster return maps (proof blob `8ce3a435c0b04b974fe1f95ca82501c56f30a914`). The direct substitution for r=3 was already obtained by A102; A42 concurrently obtained r=5 (both overlap cases, not new original counts).

**Theorem.** For every integer s≥2 and r=s²+1 or r=s²−1, the actual defect-gap sequence of the rightmost order-r twice-iterated Beatty solution belongs to the minimal subshift of an explicit primitive substitution on its **raw integer gap alphabet**. The square of the incidence matrix is strictly positive, its Perron eigenvalue is (s+√r)², and its normalized right eigenvector consists of A95's exact frequencies. This needs no decorated letters. The formulas below and the proof are uniform in s. Arbitrary nonsquare r outside these two families remains open as a raw-alphabet question.

## 1. Substitution formulas

Let α=√r, c=1/α, β=|α−s|=1/(α+s), ε=β/α, ℓ=β/r=cε, e=β². Concatenation is denoted by juxtaposition, and W^k means k repetitions of a word W (including the empty word for k=0). Products of words have increasing index unless explicitly written otherwise. The symbol 1, when present, is the actual gap of length one.

### Plus: r=s²+1

The letters are 1, g_L=2s²+2−L (1≤L≤s), g_B=2s²+s+1, g_C=4s²+s+2. Set A_L=1^(L−1) g_L and
```
P = A_s² A_(s−1)² … A_2² A_1 g_B
Q = A_s² A_(s−1)² … A_2² A_1 g_C
H_L = (product i=0..s−2 of A_(s−i) A_(s−i−[i+1≥L])) g_C .
```
Then define
```
σ(1)   = P
σ(g_L) = P^(s−L) Q H_L P^(s−1)
σ(g_B) = P^(s−1) Q H_1 P^s
σ(g_C) = P^(s−1) Q H_1 P^(2s−1) Q P^s .
```
For s=2 this is one explicit substitution on {1,8,9,11,20}, generally different from another primitive substitution generating the same language.

### Minus: r=s²−1

Write M=s−1. The letters are g_L=2s²−L (1≤L≤M), g_B=4s²−2s, g_C=6s²−2s−1, plus 1 if M≥2. Put A_L=1^(L−1) g_L, B'=1^(M−1)g_B, C'=1^(M−1)g_C and
```
P = A_1² A_2² … A_(M−1)² A_M C'
Q = A_1² A_2² … A_(M−1)² A_M B'
D_L = (product i=0..M−1 of A_(i+1−[i≥L]) A_(i+1)) B' .
```
The product before A_M is empty if M=1. Define a reverse-time substitution τ by
```
τ(1)   = P          (only if M≥2)
τ(g_L) = P^(2s−L−1) Q D_L
τ(g_B) = τ(g_M) P^(2s−2) Q
τ(g_C) = τ(g_B) P^(2s−1) Q .
```
The forward substitution is σ(a)=reverse(τ(a)). Its incidence matrix is unchanged by reversal.

## 2. Source bridge and general inducing mechanism

For the order-r Beatty sequence a(n)=floor(n/√r+d), take d at the right endpoint of W_r^(2), the twice-iterated solution interval. A102 proves that for n≥r the defect is exactly the event {cn+d}∈J, where J={t:Φ(t)<K}, Φ(t)=Σ_{j=0}^{r−1}{t−jc}, K=inf_{1−c≤t<1}Φ(t). The equality endpoint does not occur for n≥r. Thus the original forward gap sequence is the first-return-time coding of the circle rotation t↦{t+c} to J. For near squares A95 proves the closed-form half-open windows and cluster laws used below. The exact replay independently constructs Φ and J, with no cluster-law assumptions.

We use two elementary facts about irrational rotations. If C is the first return of R to W, then its towers (x,Rx,...,R^(h(x)−1)x), x∈W, are disjoint between their levels, with the next base at Cx. Indeed, two coincident levels would give an earlier base return unless both the base and index coincide. Restricting to selected initial levels 0≤u<L(x)≤h(x) gives the first-return system on that union: successive selected levels are followed by the next base. Translating W around the circle does not change its cluster return law. Also, inducing first to W and then to a subset is the same as inducing directly to that subset, with itinerary words concatenated.

Our construction uses these facts twice. First, induce the cluster map to its tiny interval [0,e), obtaining a scaled copy of the auxiliary circle rotation by −β (plus) or +β (minus). The raw gap map has several disjoint components above this cluster map. Embed each such component into the scaled circle, specifically into selected levels of the towers over a translated W. This gives a piecewise affine embedding H, not a single affine map on J. The raw gap map induced to H(J) is conjugate by H to the original, and its intervening raw words are constant on each **raw gap** class, even where that class has several disconnected intervals. The latter is the essential property beyond a refined-alphabet Pell substitution.

## 3. Plus cluster map, sweeps and labels

By A95 the actual J_u=[u c,u c+(s−u)ℓ), 0≤u<s. Write its physical phase as u c+c x with x∈W=[0,w), w=sε. The nonempty cluster at x has L(x)=s−floor(x/ε) consecutive defect positions; its selected level is u=0,...,L(x)−1. The next cluster base is Cx, the first return of rotation R_−:x↦{x−β} to W. Its branch data (h=return time for R_−, Δ=displacement, T=total original time) are
```
A: [0,w−e)       h=2s     Δ=e       T=2s²+1
C: [w−e,β−e)     h=4s+1   Δ=2e−β    T=4s²+s+2
B: [β−e,w)       h=2s+1   Δ=e−β     T=2s²+s+1.
```
Here B and C have L(x)=1. A cluster's whole raw itinerary to the next base is A_L on branch A, and the single letters g_B,g_C on B,C. In all cases the long gap is T−L+1.

Useful exact identities and inequalities:
```
2sβ=1−e,     2e=(1+e)ε,     β=2s e+β³,
w=2s e−e w,  w+βε=β,       0<e<ε,   β<1/4.
```
Set a=w−(2s−1)e=e(1−w), q=eβ. Then 0<q<a<e. Starting from z=e v, 0≤v<1, the first return of C to B0=[0,e) has the following exact sweeps:

* If z<a, C follows the A branch (+e) at indices k=0,...,2s−2. Indeed z+(2s−2)e < w−e. At index 2s−1 it is on C if z<q and on B otherwise, because β−e=(2s−1)e+q. It returns to z+e−q or z−q, respectively.
* If z≥a, C follows A at indices k=0,...,2s−3, then C at k=2s−2 (the point is at least w−e but below β−e). The return is z−q.

All intermediate points z+k e, k≥1, are at least e, so these are first returns. On B0, normalized by e, this map is exactly R_−. The two full sweeps have last branches C and B, and the short sweep has last branch C.

For the intervening raw words, at even index k=2i the position equals iε+z+i eε. Its offset is in [0,ε), since for i≤s−1 it is bounded above by e(1+w)<ε. The latter follows from e/ε=(1+e)/2, w<β<1/4 and e<1/16. At odd index k=2i+1, the offset from iε is z+e+i eε, in [0,2ε), as 2e+e w<2ε (use e(1+w)<ε and e<ε). It crosses ε exactly when z≥e[1−(i+1)ε]. Consequently in both full sweeps v<1−w all the relevant odd bins are unchanged, and the raw words are Q on [0,β), P on [β,1−w). For the short sweep v∈[1−Lε,1−(L−1)ε), L=1,...,s, even bin i has cluster size s−i, odd bin i has size s−i−[i+1≥L], and the last branch is C with size 1. Its word is H_L. This accounts for every point of the normalized sweep base.

## 4. Plus component embedding and raw images

Translate W to base V0(W) with V0(x)=x+(s−1)β+βε. For each original selected level u define
```
V_u(x)=x+(s−1−u)β+βε,    0≤u<L(x).
H(u c+c x)=c e V_u(x).
```
The V_u are precisely selected initial levels of the R_− towers over V0(W), by the translation property and h≥2s. Their ranges lie in [0,1), and are disjoint by the tower argument. H(J) is in J0 because 0≤eV_u<e<w. On each component H has slope e. The first return of C to B0 is R_− after normalization; each physical cluster visits its base in J0 before the other selected levels. Since H(J) is wholly inside J0, returning to it is equivalent to taking successive full sweeps of C until V is hit. The selected-level tower argument shows the next hit is H of the original next defect. Thus H conjugates the first-return map to H(J) with the original first-return map. It remains to calculate the concatenated sweep words for one raw gap.

If a raw gap is 1, u<L−1 and j=s−1−u≥1. Here x<jε, so v=x+jβ+βε≥β and v<jβ+β≤sβ<1−w. One sweep P reaches the next selected level.

For a long gap, u=L−1, j=s−L and x∈[jε,(j+1)ε) (truncated by the branch). Write t=x+βε, so 0≤t<β. On branch A the normalized sweep starts have values {t+kβ} with k=j,j−1,...,−s, exactly h−u=2s−L+1 sweeps. For positive k these lie in [β,1−w) and give P; k=0 gives Q; k=−1 gives 1−w+x in the H_L bin; k=−2,...,−s gives P because 1+t−lβ∈[β,1−w) for 2≤l≤s. More generally the same bounds hold up to l=2s−1: 1−(2s−1)β=β+e>β, and 1+t−lβ<1−β<1−w. This yields σ(g_L).

For B, L=1 and h=2s+1, so the list ends at −s−1 and gives one extra P. For C, L=1 and h=4s+1, the list ends at −3s−1. For l=2,...,2s−1 the sweep remains P. At l=2s, v=e+t; x∈[w−e,β−e) implies β≤e+t<β+βε<1−w, still P. At l=2s+1, v=e+t−β∈[0,βε), giving Q. At l=2s+2,...,3s+1 we have v=1+v0−mβ with v0=e+t−β and m=1,...,s, lying in [β,1−w) (upper endpoint 1−β+βε=1−w, lower bound 1−sβ>β). This gives σ(g_C) as stated. All formulas are independent of x within the given raw gap class.

## 5. Minus: reverse and reflect, then induce

By A95, J_u=[u c+(s−1)ε,u c+(s−1)ε+(u+1)ℓ), u=0,...,M−1. With normalized base x_old∈[0,w), w=Mε, the original clusters are suffixes of length M−floor(x_old/ε) ending at offset M−1. Their base return is that of R_+:x↦{x+β} to W after the constant translation described in A95:
```
A: [0,w−e)       h=2s      Δ=e        T=2s²−1
C: [w−e,β−2e)    h=6s−1    Δ=3e−β     T=6s²−s−3
B: [β−2e,w)      h=4s−1    Δ=2e−β     T=4s²−s−2 .
```
Reflect x=w−x_old while reversing time, and reverse the level order u=M−1−u_old. We may work off the countable set of endpoint orbits; the final language argument handles every actual phase. In the new coordinates the clusters are prefixes of length L(x)=floor(x/ε)+1, with each selected component x∈[uε,w). The reverse-reflected map has exactly the same displayed A,C,B branches and translations: the original images are A=[e,w), B=[0,w+2e−β), C=[w+2e−β,e); inverse and reflection restore the original branch intervals and preserve translation signs. The h and T data also agree, since reversal traces the same old return segment. The full reverse raw words are A_L on A, B' on B and C' on C. Both B,C have L=M. The normalized tower rotation is still R_+.

Here the identities are
```
2sβ=1+e,      2e=(1−e)ε,      2s e=β+β³,
w=2M e+e w,   β−2e=2M e−β³,
0<e<w<β−e,   β−2e<w,         β<1/3 .
```
Put a=e w, q=eβ. Since w+β<1, 0<a<e−q. The first return of C to B0=[0,e), z=e v, is:
* z<a: follow A at k=0,...,2M−1; at k=2M, branch B, then return z+q.
* a≤z<e−q: follow A at k=0,...,2M−2; at k=2M−1, branch C, then return z+q.
* e−q≤z<e: follow the same A indices; at k=2M−1, branch B, then return z+q−e.

These are first returns by the same intermediate z+k e≥e argument. The comparisons use w=2M e+a and β−2e=2M e−q; in particular branch C/B at k=2M−1 is cut at z=e−q. The normalized return is R_+.

At even k=2i, z+k e=iε+z−i eε. The offset is in (−ε,ε), since iε≤w<1 and e<ε. Its bin is i if v≥iε and i−1 otherwise. At odd k=2i+1, the offset from iε is z+e−i eε in [0,ε) since iε≤w<1 and 2e<ε. In the long sweep v<w, say v∈[(L−1)ε,Lε), the pairs at i=0,...,M−1 have sizes i+1−[i≥L], i+1. The final k=2M is on B, with L=M. Thus the word is D_L. In the short sweeps v≥w all bins up to k=2M−1 have their unshifted sizes 1,1,2,2,...,M,M; their final words are C' and B' respectively, giving P on [w,1−β) and Q on [1−β,1). These words include all raw unit gaps.

## 6. Minus component embedding and forward words

The selected tower levels are now
```
V_u(x)=x+(u+1)β−e,    uε≤x<w, 0≤u≤M−1 .
```
They are selected initial levels of the R_+ towers over the translate V0(W), hence disjoint. They lie in [0,1) by β−e>w and Mβ+w−e<sβ−e<1/2. Embed z=e V_u into B0 of the reverse system. The physical reverse coordinates of the base are in J_(M−1), with x=w−x_old. Equivalently, writing top for the right endpoint of J_(M−1) and left_u for the left endpoint of the original J_u, the resulting *forward* physical embedding on component u is
```
H(t) = top + e[(t−left_u)−Mℓ−(M−u)ε+c e] .
```
It has slope e on every component. The same nested induction proves first-return conjugacy for the reverse gap map (and thus also the forward map by inversion); the following reverse words prove the substitution formula.

For a unit gap, V_u(x)≥β−e>w and V_u(x)<1−β, so one sweep P suffices. For a long A gap of size g_L, the selected level u=L−1 starts at x+Lβ−e. The successive normalized sweep starts are {x+lβ−e}, l=L,...,2s, since h=2s. For l≤2s−2 these belong to [w,1−β): the lower bound is β−e and the upper bound is x+1−2β<1−β. For l=2s−1 the start is 1+x−β in [1−β,1); for l=2s it is x in the D_L bin. Thus τ(g_L)=P^(2s−L−1) Q D_L.

For B, L=M and the sweep indices extend to 4s−1. After the first segment l=M,...,2s the next indices l=2s+j, j=1,...,2s−1 have normalized values {x+jβ}. Since x+e<β, for j≤2s−2 these are in [w,1−β), while the last is in [1−β,1), giving the extra P^(2s−2) Q. For C the list extends further to 6s−1. The additional indices l=4s+j, j=0,...,2s−1 yield {y+jβ} with y=x+e∈[w,β−e); the first 2s−1 are in [w,1−β) and the last in [1−β,1). This gives the extra P^(2s−1) Q. On C the prior segment satisfies the B inequalities as well. This establishes all reverse raw images. Reversing each word gives the forward images: the inverse of the induced reverse map is the induced forward map, and the reverse itinerary over a segment from H(Tθ) to H(θ) reverses to the forward itinerary from H(θ) to H(Tθ). Thus the forward raw substitution is as stated.

## 7. Language, frequencies, and endpoint rigor

For the plus system, P contains 1 and every g_L and g_B, while Q contains g_C and every g_L. Every long-letter image contains both P and Q, because s−1≥1. Thus the incidence matrix squared is positive. For the minus system P contains all g_L and g_C (and 1 when present), Q contains g_B and all g_L, and every long-letter image contains both; the same conclusion holds, even at s=2. All images have length ≥2. Reversal leaves incidence unchanged.

To avoid ambiguities at endpoints, first do the return-map identities on the complement of all orbits of the finitely many cutting points and all their countably many preimages under iterations of the piecewise affine H and the return maps. This complement has full measure, and the identities just proved are exact there. Every nonempty finite forward raw itinerary cylinder is a finite union of half-open intervals: intersect translates of the half-open first-return-time atoms successively, including the circle wrap split. A nonempty cylinder therefore contains an open interval. Every actual orbit of the irrational rotation visits every such interval, and does so with bounded waiting time (compactness of the circle and density). This establishes a common factor language, including the actual Beatty defect sequence, independently of exceptional endpoints.

The first-return conjugacy and the constant raw itineraries show every σ^n(a) occurs in that language, by induction using H (choose a generic point in the positive-length raw atom a). Conversely every legal word has an open cylinder visited with bounded original-time waiting. Every sufficiently long legal gap word therefore contains it, since each gap is a positive integer and the possible gap values form a finite set. The words σ^n(a) are legal and their lengths grow without bound. Hence every legal word occurs in the substitution language, proving equality and membership in the minimal primitive substitution subshift, exactly as required by the source's Theorem 40 analogue. The reverse language argument can equivalently be applied before word reversal.

Let K_a be the original first-return-time atom for gap a (possibly disconnected), and v_a=|K_a|. By irrational minimality the first-return towers over H(J) partition J up to measure zero, and translations preserve length. On each H(K_a) the itinerary is σ(a), and |H(K_a)|=e|K_a|, since the component maps have common slope e and disjoint images. With incidence entries M_{b,a}=number of b's in σ(a), this gives v_b=eΣ_a M_{b,a}v_a, i.e. Mv=e^(−1)v. All v_a are positive by A95's gap law. Primitivity yields the Perron eigenvalue e^(−1)=(s+√r)², and normalized v agrees with the exact relative frequencies already obtained by equidistribution. No spectral numerical approximation is used.

## 8. Exact independent replay and Lean

`sims/near_square_raw28.py.gz` (compressed blob `af3aa22bef3aaacc5e093e5d1be491562e3e671e`, decompressed SHA256 `2e4d12b7e70c2440c03e0ba0c79ecbb804bc3c24de0021b198ca171df614febf`) is an independent literal interval checker. Reproduce:
```sh
gzip -dc sims/near_square_raw28.py.gz > /tmp/near_square_raw28.py
python /tmp/near_square_raw28.py --max 12
```
For each of 22 orders (both signs, 2≤s≤12), it computes the sawtooth minima from all r breakpoints in (1/r²)Z[√r], builds the exact half-open first-return-time sets by successive shifted intersection/difference, checks Kac's identity, and verifies the entire claimed substitution words on every component of every atom: inclusion in the appropriate exact atom at every step, no early hit to H(J), exact final return to H(T(K)), disjoint embedding components, exact frequency-eigenvector identity, and positivity of the squared incidence support. All passed. These finite checks are independent of the analytic sweeps and are not the unbounded proof. The code uses integer arithmetic only for decisions.

`sims/NearSquareRaw28.lean.gz` (compressed blob `8fa741e005429182ecbee7c4127476bc9ed9cc25`, decompressed SHA256 `008a315aa9af3a55d7d61d94aa337b58636a495ff3170fc62ad00c1c0a076819`) kernel-checks 13 universal Rat/Nat declarations. Reproduce using Lean 4.36.0-rc2:
```sh
gzip -dc sims/NearSquareRaw28.lean.gz > /tmp/NearSquareRaw28.lean
lean --error=hasSorry -DwarningAsError=true /tmp/NearSquareRaw28.lean
```
All 13 print only propext, Classical.choice, Quot.sound. In particular the four long/short sweep theorems check actual indexed iteration, all missed intervening returns, both branch cut comparisons and the final first-return value for arbitrary sweep length under the exact linear identities; five bin lemmas check the alternating label cuts and arithmetic. Rat is used for ordered algebra with independent parameters, not to assume an irrational square root rational. Application of that algebra over the real field, source-window bridge, component tower construction, language/minimality and the measure/PF argument are rigorous prose, not claimed end-to-end kernel proofs.

**Status:** author-level two-family theorem; independent mathematical reviews and external priority not cleared. Q5 in general remains open as a direct raw-alphabet problem. General quadratic-rotation substitutive coding has prior literature; the specific uniform raw substitutions are the new claim.
