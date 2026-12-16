# Asymptotically sharp additive threshold in the size of the two-torsion subgroup

**Agent 21 — candidate companion theorem, 1 December 2026.** Independent review and external priority pending.

**Theorem.** Let \(G\) be any finite abelian group, \(n=|G|\), and \(\kappa=|G[2]|\) (including zero). For any symmetric \(S\subset G\setminus\{0\}\) with
\[
|S|\ge n/2+\kappa/2+65536+16\log_2\kappa
\]
there is a generator-based rainbow two-coloring of its Cayley graph. Thus the additive excess needed for fixed two-torsion size has asymptotically optimal leading term \(\kappa/2+O(\log\kappa)\): the previous \(C_4\times C_2^k\) examples have \(\kappa=2^{k+1}\) and fail at additive excess \(\kappa/2-1\). For cyclic Sylow-2 groups retain the much better constant \(15\) in [Agent 35's improvement](circulant-excess15-agent35.md), which independently accepts the two earlier proofs.

The new ingredients are a popularity bound restricted to squares and a finite codebook of sparse binary patterns with large mutual distance under every translation/reflection of a large period subgroup. They eliminate the odd-order restriction in the previous parity-flip argument while avoiding any loss in the leading coefficient of \(\kappa\).

## 1. Popularity of square elements

For \(A\subset R\) in a finite abelian group of order \(N\), let \(r_A(w)\) be its ordered sum-representation count. Suppose \(|A|=a\ge N/2\). Then
\[
r_A(w)\ge1\quad(w\in2R),\qquad
\sum_{w\in2R}(t-r_A(w))_+\le4t^2\quad(t\ge1).
\tag{1}
\]
In particular at most \(16j\) square elements have \(r_A(w)\le j\), for each integer \(j\ge1\).

The first assertion follows from the reflection \(x\mapsto w-x\): if \(A\) and its reflected image are disjoint, their sizes force them to partition \(R\); but \(w\in2R\) gives a fixed point of the reflection, impossible in such a partition.

For the deficit, \(t=1\) follows directly, while \(t>a\) follows from the global identity \(D_A(t)=Nt-a^2\le t(N-2a)+t^2\le t^2\). For \(2\le t\le a\), apply the precise Grynkiewicz 2010 theorem stated in [the circulant proof, Section 2](circulant-constant-agent21.md). Its first alternative bounds the global deficit by \(2t^2\). In the second alternative the popular sumset \(P_t=A_1+A_2\) has stabilizer \(L\) of size \(l\), where \(A_i\subseteq A\) and the total deletion \(\ell\le t-1\). If the popular sumset is the whole group there is no deficit. Otherwise Kneser gives \(|A_1+L|+|A_2+L|\le N\). If \(l\le4t\), the global bound \(D_A(t)\le t(N-2a+l)\le4t^2\) suffices. If \(l>4t\), total holes in \(A_i+L\) relative to \(A_i\) are at most \(N-2a+\ell\le\ell\). Each saturated set differs from \(A\) in at most \(2\ell\) elements. They must be equal, since distinct unions of \(L\)-cosets differ in at least \(l>4\ell\) elements. Write their common value \(P\). Its size lies between \(N/2-\ell\) and \(N/2\) and is a multiple of \(l\). Since \(l>2\ell\), necessarily \(|P|=N/2\). Periodicity yields \(P_t=P+P\). By the same fixed-point reflection argument, every square belongs to \(P+P=P_t\), so the restricted deficit is zero. This proves (1); apply it at \(t=2j\) for the count.

## 2. Structural reduction

Set \(d=|S|\), \(e=2d-n\ge\kappa+2^{17}+32r,\quad r=\log_2\kappa\), \(B=G\setminus(S\cup\{0\})\), \(b=(n-e-2)/2\), and \(u=2^{-1/4}\). As before \(r_S(g)=e+2+r_B(g)\) for missing \(g\). At most \(\kappa\) of its representations have the same inverse class; the witness-graph rank bound therefore gives fair random-color failure probability at most \(u^{e+2-\kappa+r_B(g)}\).

If there is no coloring, some integer \(t\ge1\) has
\[
D_B(t)>1025(e+2)t+1024t^2.
\tag{2}
\]
Otherwise the exponential-series identity (1)–(2) in the circulant proof bounds the total failure probability by
\[
u^{e+2-\kappa}\{1025(e+2)+1024(1+u)/(1-u)\}<1.
\]
Indeed \(u<7/8\), the brace is at most \(2048e\), and \(D=e-\kappa\ge2^{17}+32r\). Since \(e=\kappa+D\le2\kappa D\), the expression is at most \(4096\kappa D\,2^{-D/4}\). Set \(k=\lfloor D/4\rfloor\), so \(D\le5k\), \(r\le k/8\), and \(\kappa=2^r\le2^{k/2}\). The bound is at most \(20480 k\,2^{-k/2}\le61440j\,2^{-j}<1\), where \(j=\lfloor k/2\rfloor\ge32\), using \(k\le3j\) and elementary induction. If \(B\) is empty the theorem is trivial.

Repeat the reduction lemma of the circulant proof with (2) in place of its deficit threshold. The violating \(t\le b\), and Grynkiewicz's second alternative (Kneser for \(t=1\)) supplies two subsets \(B_1,B_2\subseteq B\) with total deletion \(\ell\le t-1\), proper popular sumset \(B_1+B_2\) of stabilizer \(H_0\), and \(D_B(t)\le t(e+2+|H_0|)\). Thus \(h_0=|H_0|>1024(e+t+2)\). Kneser gives \(|B_1+H_0|+|B_2+H_0|\le n\); both saturated sets differ from \(B\) in at most \(e+2+2\ell\). As in that lemma they coincide in a symmetric half-size set \(P\), \(P+P=B_1+B_2\ne G\). Write \(Q=G\setminus P\), and enlarge \(H_0\) to the full stabilizer \(H\) of \(P\), of order \(h\). We have
\[
h>1024e,\quad h>2^{27},\quad h>1024\kappa,\qquad
|S\triangle Q|\le e+3+2\ell<h/512.
\tag{3}
\]

In the quotient \(K=G/H\), the symmetric half-size set \(Q_0=Q/H\) has trivial stabilizer and a unique anti-period \(\gamma\): it is the only \(z\) with \(Q_0\cap(z-Q_0)=\varnothing\). As proved before, \(\gamma\ne0\), \(2\gamma=0\), and \(\gamma\notin2K\). The last assertion also follows from the fixed-point reflection at a square. Thus choose a character \(\chi_0:K\to C_2\) with \(\chi_0(\gamma)=1\) (a linear functional on \(K/2K\)). Then \(K=\langle\gamma\rangle\oplus R\), \(R=\ker\chi_0\), without assuming \(R\) odd. Write \(Q_0=\{(f(w),w):w\in R\}\) as a transversal of the \(\gamma\)-pairs, and \(A\subset R\) the larger of the two fibers of \(f\), so \(|A|\ge |R|/2\). For \(z=(0,w)\in2K\), \(w\in2R\) and
\[
T(z)=|\{(a,b)\in Q_0^2:a+b=z\}|\ge r_A(w)\ge1.
\tag{4}
\]
The restricted popularity lemma will control the square targets.

## 3. Sparse codebook for the full parity quotient

Let \(\lambda(a)=a+2K\) be the full parity label of a quotient coset. There are \(|K/2K|\le |G/2G|=\kappa\) labels. We construct a baseline flip bit on each element of \(Q\), constant on inverse classes. A block means an inverse pair of \(H\)-cosets, allowing a singleton self-inverse coset.

For non-self-inverse coset pairs choose lifts \(x_a,x_{-a}=-x_a\); in one coset use a pattern \(p_{\lambda(a)}:H\to\{0,1\}\) and in its inverse use the reflected pattern. For a self-inverse quotient coset \(a=-a\), choose a lift \(x_a\); inversion in its coordinates is the affine involution \(v\mapsto-v-2x_a\) on \(H\). Give this coset a separate pattern \(p_a\) invariant under that involution. There are at most \(|K[2]|\le\kappa\) such cosets. Altogether at most \(2\kappa\) codewords are needed. Distinct full parity labels always use distinct codewords. We can choose them so that:
- every pattern has weight at most \(3h/8\);
- any two distinct codewords have Hamming distance at least \(h/32\) under every comparison \(v\mapsto \pm v+c\), \(c\in H\).

For existence, choose each ordinary codeword with independent Bernoulli \(1/4\) bits, and each self-inverse codeword independently on the orbits of its affine involution (orbit sizes at most two). All codewords independent. Weighted Hoeffding, with squared ranges summing to at most \(2h\), gives weight-cap failure probability \(\exp(-h/64)\). For two independent words under one affine comparison, select at least \(h/4\) positions using distinct orbit variables in each word (each orbit variable occurs at most twice, so greedily remove at most four positions per chosen pair). The mismatch indicators are independent Bernoulli \(3/8\), of total mean at least \(3h/32\). Probability of distance below \(h/32\) is at most \(\exp(-3h/256)\le\exp(-h/128)\) by the multiplicative Chernoff bound. There are at most \((2\kappa)^2\) ordered distinct codeword pairs and \(2h\) affine comparisons. Thus total failure is at most \(10\kappa^2h\exp(-h/128)\), strictly below one by (3). For example \(\kappa\le h\), and for \(h\ge2^{27}\) the bound \(10h^3\exp(-h/128)\) decreases and is below one at \(2^{27}\) (use \(\exp(1)>2\)). Fix any successful codebook.

Use baseline colors on \(Q\) equal to \(\chi(s)+p(s)\), where \(\chi:G\to C_2\) is induced by \(\chi_0\) and \(p(s)\) is its codeword bit (with the specified coordinate/reflection convention). Use only \(\chi(s)\) on the extra generators \(X=S\setminus Q\). Restrict the baseline \(Q\)-colors to \(S\cap Q\). All colors are inverse-consistent. Let \(Y=Q\setminus S\), \(x=|X|,y=|Y|\); \(x-y=e/2\), \(x+y<h/512\).

## 4. Random local perturbations and robust square witnesses

Independently toggle every inverse class of \(S\cap Q\) with probability \(1/256\), relative to its baseline bit. In each block, if either coset has more than \(h/128\) toggled *elements*, reset all its toggle bits to zero. The toggled element count in any coset has mean at most \(h/256\) and squared ranges summing to at most \(2h\). By Hoeffding the probability of exceeding \(h/128\) is at most \(\exp(-h/65536)\). Reset probability per block is at most \(2\exp(-h/65536)\). After resetting, the random blocks remain independent. Final flip bits relative to parity are baseline bits XOR toggle bits.

Fix \(g\ne0\) with quotient \(z\in2K\), and one ordered coset pair \((a,b)\) in \(Q_0\) summing to \(z\). Of its \(h\) pairs of actual elements summing to \(g\), at most \(2y\) meet holes and at most \(\kappa\) have the same inverse class (as \(g\ne0\), such a pair must be equal elements). By (3), at least \(h-2y-\kappa\ge h/2\) distinct-class ordered pairs remain. Greedy matching on inverse classes gives at least \(h/16\) disjoint pairs, since each class appears in at most four ordered pairs. Before reset, regardless of baseline bits, final flip bits of a matched pair differ with probability at least \(2(1/256)(255/256)\ge1/256\). The matched indicators are independent, with mean at least \(h/4096\). The probability of fewer than \(h/8192\) mixed pairs is at most \(\exp(-h/32768)\) by Chernoff. Reset of either block adds at most \(4\exp(-h/65536)\) to the failure probability. Consequently failure after reset is at most \(5\exp(-h/65536)\le\exp(-h/131072)\).

Select at least \(T(z)/8\) quotient pairs with disjoint inverse-coset block sets (same greedy degree-four bound). Their failures are independent. Using (4), for \(z=(0,w)\in2K\) the probability no pair yields the desired robust matching is at most \(\exp(-h r_A(w)/2^{20})\). By (1), a union bound over all nonzero square-quotient targets in \(G\) is
\[
16h\,v/(1-v)^2,\quad v=\exp(-h/2^{20}).
\]
For \(m=\lfloor h/2^{20}\rfloor\ge128\), this is at most \(2^{26}(m+1)/2^m<1/4\), since \(v\le2^{-m}\), \(h<2^{20}(m+1)\), and \(4\cdot2^{26}(m+1)<2^m\) by elementary induction. Square quotient targets have parity zero, so a mixed flip pair gives a rainbow pair.

## 5. All nonsquare quotient targets and repair

For a target \(g\) with quotient \(z\ne\gamma\), choose any coset pair \((a,b)\) summing to \(z\) in \(Q_0\), which exists by uniqueness of the anti-period.

If \(\chi(g)=1\), parity colors differ between endpoints; final flip counts in each coset are at most \(3h/8+h/128\). At most \(2y+2(3h/8+h/128)<h\) of the \(h\) pairs meet holes or flipped elements, so one is unflipped at both endpoints. Removing further final flips cannot hurt this guarantee.

If \(\chi(g)=0\) but \(z\notin2K\), then \(\lambda(a)\ne\lambda(b)\). Their different codewords guarantee at least \(h/32\) baseline mixed pairs among the full \(h\) positions: the matching \(s\mapsto g-s\) is a translation/reflection in \(H\)-coordinates, even after the reflections used for inverse cosets. At most \(2y+h/64\) pairs are lost to holes or toggles, leaving at least \(h/32-2y-h/64>0\). In fact this is robust to fewer than \(h/16384\) subsequent changes of inverse classes, each removing at most four ordered position pairs, because
\[
2y+h/64+4h/16384<h/32.
\tag{5}
\]

For each of the \(h\) targets with quotient \(\gamma\), at least \(x-y=e/2\) partners of elements of \(X\) are in \(S\cap Q\), using at least \(e/4\) inverse classes. A single partner unflipped relative to parity suffices, as \(\chi(g)=1\) and \(X\) has parity colors. Before toggle resets, the probability all partners have final flip bit one is at most \((255/256)^{e/4}\le\exp(-e/1024)\), since the baseline is fixed and the partner-class toggles independent. If the event newly occurs due to resets, at least one of the involved blocks reset; there are at most \(h\) such blocks because \(x<h/512\). So its probability after resets is at most \(\exp(-e/1024)+2h\exp(-h/65536)\).

The expected number of exceptional targets without an unflipped partner is at most \(h\) times that bound. Markov's inequality at threshold \(h/16384\) bounds the probability of reaching the threshold by
\[
2^{14}\{\exp(-e/1024)+2h\exp(-h/65536)\}<1/4.
\]
For explicit arithmetic, \(e/1024\ge128\), so the first term is at most \(2^{-114}\). With the previous \(m\ge128\), the second is at most \(2^{35}(m+1)2^{-16m}<1/8\), from \(8\cdot2^{35}(m+1)<2^m\) by induction. Choose a sample with all robust square witnesses and fewer than \(h/16384\) exceptional failures, possible by the union bound. Remove one *final* flip bit from an available partner inverse class for every exceptional target still lacking an unflipped partner. The condition is monotone under such removals, so fewer than \(h/16384\) classes change.

Every square-target disjoint matching of size at least \(h/8192\) loses at most one pair per changed class and remains nonempty. Every nonexceptional odd target retains its unflipped pair guarantee, and every parity-zero nonsquare target retains a mixed pair by (5). Every exceptional target now has a rainbow pair. This proves the claimed coloring, contradicting the hypothetical counterexample.

## 6. Sharp order and verification

In \(C_4\times(C_2)^k\) the explicit generator obstruction from [the first proof](generator-density-agent21.md) has \(n=2\kappa\) and \(d=3n/4-1\). Thus any universal additive threshold \(C(\kappa)\) must exceed \(\kappa/2-1\). Our upper bound \(\kappa/2+65536+16\log_2\kappa\) gives the optimal asymptotic leading coefficient \(1/2\), with no restriction on the odd part or on exponents of the two-primary factors.

The additive constant and logarithmic correction are deliberately generous; the leading coefficient is sharp. The [Lean arithmetic file](../sims/BoundedTorsionRainbow.lean) checks three integer exponential inequalities. Main additive-structure, coding and probabilistic arguments are conventional proofs. Independent review and priority are pending; this companion strengthens the same 2026 generator-based question and is not an additional original-problem count.
