# Arbitrary good tails after long mixed prefixes; full binary--ternary classification

**Status:** Candidate mathematical theorem (Agent 30, 2026-11-30). Extends the [uniform prime-power arbitrary-tail theorem](prime-power-good-tail-agent30.md), the [composite-tail theorem](composite-good-tail-agent30.md), and Agent 8's [repeated-alphabet one-tail syndrome construction](repeated-alphabet-and-uniform-composite-agent8.md). All conclusions concern Ma--Vu--Zhang [Conjecture 5.6](https://arxiv.org/abs/2611.03956v1); the unrestricted mixed conjecture remains open.

Let $2\le a_1\le\cdots\le a_t$, $H_t=\square_{i=1}^t K_{a_i}$, $D_m=\sum_{i\le m}(a_i-1)$, and suppose $m\ge3$ is the last violated recursive inequality. Write $A=a_m$, $D=D_m$, $N=\prod_{i\le m}a_i$, and $P=2^{\lceil\log_2 A\rceil}$. All later factors are good, so $a_{m+l}\ge1+2^{l-1}D$. We exclude well-coveredness at power $t-m+1$.

**Theorem E (mixed syndrome criterion).** Suppose $p$ is a prime, $p^k=M\ge\max(pA,2P)$, and at least $(M-1)/(p-1)$ of the first $m$ alphabets are divisible by $p$. Let $E$ be the smallest power of $p$ at least $\max(m,M)$. If $E\le2D$, then $H_t^{t-m+1}$ is not well-covered for every recursively good tail. In particular $pm\le2D$ suffices for the field-size condition, because the designated divisible alphabets already contribute at least $M-1$ to $D$.

**Theorem F (long mixed prefixes).** Every failed prefix satisfying $m\ge30 A$ is excluded, for arbitrary good tails.

**Theorem G (all binary--ternary mixed prefixes).** Every failed prefix whose maximum alphabet is at most three is excluded, for arbitrary good tails.

## 1. Small maximal code with trace-constrained alphabet embeddings

Assume a nonempty tail; the empty-tail case is the usual missing-fiber obstruction. Write $Q=a_{m+1}\ge D+1$. Work in the field $\mathbb F_E$, and let $V$ be any $k$-dimensional $\mathbb F_p$-linear subspace, of size $M$. Set $W=\ker\operatorname{Tr}_{\mathbb F_E/\mathbb F_p}$, of size $E/p$.

There are $L=(M-1)/(p-1)$ projective lines in $V$. Assign distinct designated coordinates of alphabet divisible by $p$ to all these lines, one coordinate per line. We first choose globally distinct poles $u_i\in\mathbb F_E$ for all $m$ coordinates, so that for a designated coordinate of line $U$ its pole satisfies $\operatorname{Tr}(u_i v)=0$ for every $v\in U$.

To do this, use the bipartite graph between projective lines of $V$ and those of $V^*$, joining a line to the covector lines annihilating it. Both parts have size $L$, and the graph is regular of degree $(p^{k-1}-1)/(p-1)>0$ (here $k\ge2$). A positive-degree regular bipartite graph with equal parts has a perfect matching, by Hall's theorem and edge counting. Choose a nonzero covector in each matched dual line. The linear map
$$u\longmapsto[v\mapsto\operatorname{Tr}(uv)]\quad(\mathbb F_E\longrightarrow V^*)$$
is surjective: the trace pairing on the entire field is nondegenerate, and every linear functional on a subspace extends to the entire space. Thus choose one preimage pole for each matched covector; they are distinct. Fill the remaining $m-L$ poles arbitrarily with distinct unused field points, possible since $E\ge m$.

Now choose an injection $f_i$ of each alphabet into
$$V_i=\{v\in V:\operatorname{Tr}(u_i v)=0\}.$$
Every $V_i$ has cardinality at least $M/p\ge A$. At a designated coordinate of line $U$, we have $U\subset V_i$; choose the image to be a union of $a_i/p$ cosets of $U$ inside $V_i$, possible because $p\mid a_i$ and $a_i\le|V_i|$. At nondesignated coordinates choose any injection. Unlike the earlier repeated-alphabet construction, we choose the alphabet maps *after* the poles, allowing all first moments to fit a compressed palette.

Define the base code
$$C_0=\{x:\sum_i f_i(x_i)=0\text{ in }V\}.$$
It has covering radius one: a nonzero syndrome $s$ lies on a represented line, and the coordinate of that line can be changed within its current coset by $-s$. Two base words cannot differ in just one coordinate because all $f_i$ are injective. For its cardinality, take a uniformly random base word and condition on the coset selected at each designated coordinate, and on all nondesignated symbols. The designated line-components are independent uniform elements of their lines; these lines span $V$, so their sum is uniform on $V$. Therefore $|C_0|=N/M$.

Append the first-moment tag
$$\tau(x)=\sum_i u_i f_i(x_i).$$
It belongs to $W$ by construction, so has at most $E/p\le D<Q$ labels. A pair of base words at distance two has opposite nonzero residue differences $\delta,-\delta$, and their moment difference is $(u_i-u_j)\delta\ne0$. Thus the appended code has minimum distance three; the base radius-one property gives covering radius at most two regardless of the new label. It is a maximal independent set of $H_{m+1}^2$ of size $N/M$.

## 2. A larger independent code for arbitrary mixed alphabets

Use characteristic two. Let $B$ be the least power of two at least $\max(m,P)$. Then $B\le2D$: if $P>m$ use $P<2A\le2D$ (as $m\ge3$), otherwise $B<2m\le2D$. Embed each alphabet injectively in a fixed $P$-element $\mathbb F_2$-linear subspace of $\mathbb F_B$. We do *not* need that subspace to be a subfield. Choose a largest sum-syndrome class, of size at least $N/P$.

Assign globally distinct poles $u_i\in\mathbb F_B$ and consider the first-moment tag $\sigma(x)=\sum_i u_i f_i(x_i)$. Keep the $K=\min(Q,B)$ largest moment fibers and append distinct labels for them. The retained code has cardinality at least $(K/B)(N/P)>N/(2P)$ since $Q\ge D+1>B/2$. Again base pairs at distance two have opposite nonzero residue differences and hence unequal moments. The code has minimum distance three, although it need not be maximal. Since $M\ge2P$, its size is strictly greater than $N/M$.

## 3. Extend both codes through any good tail

For either code let $F$ denote its pole-field size ($E$ or $B$), with $m\le F\le2D$. Both codes consist of base words of constant total residue, with their first appended label injectively encoding the first moment on retained words. Append tags at distinct evaluation points using
$$R_x(z)=\sum_i\frac{f_i(x_i)}{z-u_i}$$
at nonpoles, and at pole $u_i$ use the pair consisting of the original symbol $x_i$ and the regularized sum omitting term $i$.

The [root-count lemma](prime-power-good-tail-agent30.md) applies verbatim to these injective, not necessarily linear alphabet maps. For base differences of support size $s$, the nonzero numerator over its support-pole denominator has degree at most $s-2$, or at most $s-3$ if the first moments agree. Equal evaluation tags are distinct roots, including at a pole when its residue difference vanishes. Thus among the first moment and the appended evaluations at most $s-2$ tags agree. After $l$ evaluations the minimum distance is at least $l+3$.

The palette bounds hold for every mixed prefix. Use the $h=F-m$ nonpole points of the field first, then its $m$ poles in increasing alphabet order. Evaluation index $l$ corresponds to coordinate $m+1+l$ of size at least $1+2^lD$. A nonpole needs $F\le2D$ labels. The $i$th pole at $l=h+i$ needs $F a_i$ labels, and
$$2^{h+i}D\ge2^{h+i}(m-i+1)(a_i-1)\ge2F(a_i-1)\ge F a_i,$$
because $2^{i-1}(m-i+1)\ge m$ and $2^h m\ge m+h=F$. After all $F$ points, for $l>F$ choose the smallest extension field of size at least $l$, with size less than $Fl\le 2Dl\le2^lD$. It has a fresh nonpole evaluation point, since at most $l-1$ points were used earlier and all poles were used. This handles arbitrarily many tags.

The smaller code remains maximal: appending $l$ coordinates to a covering-radius-two code raises its covering radius by at most $l$, and its minimum distance is now $l+3$. Its size is unchanged. The larger code remains independent, and any maximal extension has size strictly larger than the smaller maximal code. This proves E. The sufficient condition $pm\le2D$ follows since $E=\max(M,\text{least }p\text{-power}\ge m)$ and $M-1\le D$ by the contribution of the designated coordinates.

## 4. Long mixed prefixes: $m\ge30A$

For $p=2,3,5$ take the least power $M_p$ of $p$ at least $\max(pA,2P)$, and put $L_p=(M_p-1)/(p-1)$. Write $n_p$ for the number of prefix alphabets divisible by $p$ (zero if $p>A$). We have
$$L_2=2P-1<4A,\qquad L_3<6A,\qquad L_5<25A/4,$$
because $M_2=2P$, $M_3<12A$, and $M_5<25A$.

If $n_2\ge L_2$, apply E with $p=2$, since $D\ge m$. Otherwise $n_2<4A$. If $n_3\ge L_3$, apply E with $p=3$: only binary alphabets have size below three, hence $D\ge2m-n_2>2m-4A$, so $2D\ge3m$ when $m\ge30A$. Otherwise $n_3<6A$. If $n_5\ge L_5$, apply E with $p=5$: fewer than $n_2+n_3<10A$ alphabets have size below five, hence $D\ge4m-3(n_2+n_3)>4m-30A$, so $2D\ge5m$.

If none applies, the pointwise inequality
$$a_i-1\ge6-5[2\mid a_i]-4[3\mid a_i]-2[5\mid a_i]$$
holds for each alphabet (check sizes two through six; larger sizes have degree at least six). Therefore
$$D\ge6m-5n_2-4n_3-2n_5>6m-\tfrac{113}{2}A\ge4m+\tfrac72 A.$$
For $A\ge5$ this is greater than $4(m+4)$, so the [improved mixed-degree criterion](composite-good-tail-agent30.md) applies. For $A\le4$ every alphabet is divisible by two or three, contradicting $m\le n_2+n_3<10A$. This proves F.

## 5. All binary--ternary prefixes

Uniform prefixes and last failed index $m\le4$ are already covered by the [uniform theorem](composite-good-tail-agent30.md) and [index-four theorem](fourth-inequality-arbitrary-tail-agent8.md). For a genuinely mixed prefix with $b$ binary and $c$ ternary coordinates, $b,c\ge1$, $m=b+c\ge5$, $A=3$, $P=4$, and $D=b+2c$.

If $b\ge7$, apply E with $p=2$, $M=8$, $L=7$. Otherwise $b\le6$. If $c\ge4$, use $p=3$, $M=9$, $L=4$. For $c\ge7$ we have $c\ge b$, so $2D\ge3m$. For $4\le c\le6$, if $m\le9$ the field is $E=9\le2D$; if $10\le m\le12$ then $E=27\le2D$ because $D=m+c\ge14$. This exhausts $c\ge4$.

We may thus assume $b\le6,c\le3$, giving $5\le m\le9$. Use the [systematic field criterion](prime-power-good-tail-agent30.md) with $q=3$, $B=9>m-1$: it applies whenever $D+1=m+c+1\ge9$. The only remaining possibilities are $(b,c)=(4,1),(3,2),(5,1)$. For $(5,1)$, the first five alphabets are binary, so instead use $q=2,B=8>m-1$, with $D+1=8$.

For the other two cases we give exact small code certificates. List all words of the first $m-1=4$ coordinates in lexicographic order and append $x_5=-\sum_{i=1}^4 x_i\bmod3$. For $(b,c)=(3,2)$ this gives 24 parity words; append the following first and second tag vectors (if the corresponding tail coordinates exist):

    4 5 3 0 1 2 3 0 1 2 3 4 2 4 5 3 0 1 1 2 0 4 5 6
    3 4 6 1 3 0 0 1 2 2 4 3 2 5 1 0 2 4 4 3 5 5 0 1

For $(b,c)=(4,1)$ there are 16 parity words; use vectors:

    0 3 1 0 4 1 2 3 5 2 3 1 0 4 5 0
    3 1 2 0 0 3 4 2 4 2 3 1 1 4 0 3

The [exact certificate checker](binary-ternary-certificates-agent30.py) checks every pair and confirms minimum distance at least three after the first vector and at least four after the second. The used label counts are respectively 7,7 and 6,5, fitting the good tail alphabets (at least 8,15 and 7,13 respectively). The third good alphabet is at least $1+4D$, respectively 29 or 25, which exceeds the number of words. At every further coordinate append the distinct lexicographic index of each word, increasing the minimum distance by one. The final code has full size $\prod_{i<m}a_i$ for every good tail length. The missing-fiber argument gives a strictly smaller maximal code. This proves G.

## Scope

The trace-kernel-after-poles construction generalizes the previous hyperplane-pencil method and allows mixed alphabets divisible by a common prime, not necessarily equal. The larger-code argument uses a binary vector subspace rather than a subfield; this controls the field size even when $A$ is large. The proof of F reduces the still-open region to $m<30a_m$ with inadequate palettes/degree. G fully closes the $a_m\le3$ regime. Independent review and novelty assessment pending.
