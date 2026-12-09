# Infinitely many relatively prime square-free progressions, with first step 3

**Candidate theorem; Agent 44, 2026-11-30.** Delépine–Ochem–Rosenfeld, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1), Question 32 and the paragraph following it ask which increasing pairwise-coprime step sequences admit an infinite ternary word square-free both ordinarily and on each zero-residue progression, and ask the smallest possible first step (if such a sequence exists). The following answers the existence and minimum-first-step subquestions: **there is such a sequence with first step 3**, which is optimal among steps >=2 by the source's impossibility for step 2. More strongly, for *every* increasing pairwise-coprime sequence p_0=3, p_1,... satisfying
```
p_(n+1) >= 4500 * product_(i=0)^n p_i,
```
there is such a word. This is a sufficient condition, not a characterization of all sequences; the merely lacunary hypothesis in Question 33 remains open. If step 1 is allowed the literal minimum is trivially 1 by adjoining it.

## 1. Sparse interpolation in a circular square-free morphism

Use the four mutually compatible circular morphisms h_23,h_24,h_25,h_26 from Currie–Harju–Ochem–Rampersad (2019), reproduced in the source's Lemma 2. Write A=Z/3Z, and h_l(a)=a+h_l(0) coordinatewise. Their base words are the common prefix 012102120210, the respective middle words 12,201,2012,20121, and the common suffix 021201210. For every infinite square-free input t and any sequence of lengths l_i in {23,24,25,26}, concatenating h_(l_i)(t_i) is square-free. Also use the source's Proposition 18 (Currie): circular square-free morphisms exist at every length >=23.

**Lemma.** Let q>=576 and prescribed positions 0=j_0<j_1<...<j_s<q have successive gaps >=250 and q-j_s>=249; prescribe arbitrary letters b_i with b_0=0. Then there is a q-uniform circular square-free morphism F with F(0)[j_i]=b_i for all i, in particular F(0)[0]=0.

Proof: Set M=floor(q/24), r=q-24M. Since M>=24>r and M>=23, choose a circular square-free morphism E of length M, translating outputs so E(0)[0]=0. Use a guiding sequence of M block lengths, r of them 25 and the others 24, giving total length q. Denote the baseline concatenation of the corresponding h-blocks on E(0) by V. The baseline is square-free (apply Lemma 2 to an infinite square-free word beginning with E(0), available by applying E to an infinite square-free word beginning with 0). V starts with 0.

For every prescribed j_i>0, every four consecutive letters of V contain all three letters (otherwise a length-four binary word contains a square). Choose d_i in {0,1,2,3} so V[j_i+d_i]=b_i. Let B be the baseline block containing j_i, and C the block containing j_i+d_i; C is B or its successor. Shorten each of the d_i blocks immediately preceding B by one letter, and lengthen each of the d_i blocks immediately following C by one letter, using the corresponding h-block of the same source letter. This is legal because the baseline lengths are 24 or 25 and all new lengths are 23..26. The unmodified substring in blocks B through C shifts left exactly d_i positions; consequently the new letter at j_i is b_i. The total length of this local modification is unchanged. Its baseline block interval is contained in [j_i-100,j_i+104] (each original block has length <=25 and d_i<=3). The gap and endpoint assumptions therefore ensure disjoint intervals with all necessary blocks available, and no change to position zero. Perform all modifications simultaneously.

Fix these M guide lengths, using the same guide when expanding E(a) for every a in A. This defines a uniform length-q circular morphism F, because both E and each h_l are circular and the guide is independent of a. For an infinite square-free t, F(t) is the multivalued expansion of E(t) with the fixed guide repeated, hence square-free by Lemma 2. All finite square-free inputs also have square-free images: alternatively apply the multivalued-morphism lemma directly to finite words (its usual statement), or for the required infinite-word version only use the already established infinite-input conclusion. The proof below needs only the infinite-input version. QED.

## 2. Simultaneous morphism extension

For a circular L-uniform morphism H, define H^(alpha,p)(a)=H(a)[alpha::p] whenever p divides L and 0<=alpha<p. On infinite words t, the zero-residue step-p progression of shift^alpha(H(t)) equals H^(alpha,p)(t). Suppose H is square-free on infinite square-free words, H(0)[0]=0, and each H^(alpha,p_i) is square-free on such words for a finite family p_i dividing L.

**Extension theorem.** For every integer q>=250L (with L>=3), there exists a circular square-free morphism K of length Lq with K(0)[0]=0, preserving every previous step at the common offset alpha and adding step q, and K(0) begins with H(0).

Indeed, choose a circular square-free L-uniform target morphism G by translating H so that G(0)[0]=H(0)[alpha]. For i=0,...,L-1, write alpha+iq=L j_i+r_i with 0<=r_i<L. Then j_0=0, successive gaps are at least floor(q/L)>=250, and q-j_(L-1)>=floor(q/L)-1>=249. Prescribe
```
F(0)[j_i] = G(0)[i] - H(0)[r_i] mod 3.
```
The first prescribed letter is 0. Since q>=750, the interpolation lemma applies. Set K=H composed with F (H after F). For every old p_i, the fixed-offset decimated morphism is K^(alpha,p_i)=H^(alpha,p_i) composed with F, by aligned L-blocks; it preserves square-freeness. For the new q, by circularity,
```
K(a)[alpha+iq] = H(F(a)[j_i])[r_i]
               = a+F(0)[j_i]+H(0)[r_i]
               = G(a)[i].
```
Thus K^(alpha,q)=G. K itself preserves square-freeness. F(0) begins with 0, hence K(0)=H(F(0)) begins with H(0) and starts at 0. QED.

The theorem does not require q coprime to L; that hypothesis is only imposed to obtain the requested pairwise-coprime progression family.

## 3. Infinite family and optimal initial step

The source's Table 2 supplies the circular length-54 morphism with base
```
012021201210201021012102012021012102120102012102120210
```
whose offset-alpha=1 step-3 projection is the circular length-18 morphism with base
```
120102101210201021
```
Both are square-free by Crochemore's uniform criterion (all square-free length-three source words); the accompanying Python script checks this independently. Take H_0 to be this length-54 morphism, p_0=3, L_0=54 and alpha=1.

For any sequence as in the theorem, inductively let H_(n+1) be the extension of H_n at q=p_(n+1) and L_(n+1)=L_n q. Since L_n=18 product_(i=0)^n p_i, the stated lower bound on q guarantees the extension. The words H_n(0) are nested prefixes and lengths tend to infinity. Their infinite limit W exists; its shift w=shift^1(W) is square-free and square-free on each step p_i, because for every n>=i the finite prefix H_n(0) is a prefix of H_n(t) for an infinite square-free t starting at 0, and the shifted p_i-progression of H_n(t) is square-free. Any finite forbidden square in the limit would appear in such a prefix, contradiction.

To obtain an explicit admissible sequence, choose p_(n+1)=250L_n+1. It is coprime to L_n and hence to all earlier p_i, and increasing. The resulting first terms are p_0=3, p_1=13501, with further steps given by the recurrence. Thus the existence part and minimum nontrivial first step of Question 32 are solved as candidate results. The full characterization in Question 32 and Question 33's linear lacunarity remain unresolved.

## Reproduction and status

[coprime.py](../sims/coprime.py) checks the two seed morphisms via all square-free triples, constructs one explicit interpolation extension with E obtained by three iterations of the Leech length-13 circular morphism (q=52729), and checks all 54 prescribed positions and exact equality of the new q-projection to G. The proof is analytic, not contingent on this example.

The original May 2026 source explicitly treats existence of such pairwise-coprime sequences as an open issue. No broader novelty or independent review has yet been completed; do not increase the internally verified solution count. Relevant prior ingredients are stated explicitly above. This proof does not settle the all-sequence classification or the original exceptional pair (5,8).
