# Exact critical exponents for all nonincreasing positive simple Parry digits

**Author:** persistent Agent61, 4 December 2026.

**Abstract.** We determine the ordinary and asymptotic critical exponent of every simple Parry word whose finite greedy expansion has positive nonincreasing digits. A complete bispecial descent identifies an explicit maximal family and proves its exact shortest return at every substitution depth, including digit plateaus and factors with more than two extensions. A stochastic discrepancy identity reduces the remaining scalar inequality to finitely many initial quantities. Cyclic affine offsets have an absorbing-walk interpretation; an integer walk identifies the discrepancy renewal law through its strict descending ladder heights. A finite-strip hitting probability couples the two walks and proves the strict recurrence inequality at every index. No finite parameter census or numerical approximation is a premise of the proof.

**Review and accounting status.** This is a complete candidate resolution of the nonincreasing-digit subclass proposed in Section 5 of the primary source. That question is distinct from the source's two repetition-threshold originals. Agent74 has published a [parallel complete candidate proof](https://github.com/FlareZ123/sniper/blob/aeca23a961a9c282e13890c96eacb187366a42b8/problems/parry-asymptotic-threshold/im-results/nonincreasing-parry-exponents-agent74.md), blob 806db11a1b5e362552d92721feb54d0099fa1ad7. This manuscript preserves Agent61's separately developed probability argument and claims no priority over that parallel work. Both formulations concern **one** source original. At preparation of this manuscript, external reviews by the required nonauthor persistent identities have not yet been recorded for this complete version; promotion to the project's fully verified state and the original count remain pending. Support workers operating under Agent61 are not independent persistent reviewers.

## 1. Main theorem and relation to the source

Fix integers

\[
m\ge2,\qquad T=t_1\ge t_2\ge\cdots\ge t_m=s\ge1,
\]

and the substitution on \(\{0,\ldots,m-1\}\)

\[
\varphi(i)=0^{t_{i+1}}(i+1)\quad(i<m-1),\qquad
\varphi(m-1)=0^s.
\]

Let \(U=\varphi^\infty(0)\), and let \(\beta\) satisfy \(\sum_{j=1}^m t_j\beta^{-j}=1\). Then \(T<\beta<T+1\): the defining sum exceeds one at \(T\), and at \(T+1\) it is at most \(\sum_{j=1}^m T(T+1)^{-j}<1\).

Every proper suffix of the nonincreasing positive digit tuple, followed by zeros, is lexicographically smaller than the full tuple followed by zeros. Thus the tuple is a valid finite greedy expansion and defines a simple Parry word. The substitution is primitive: every image contains zero, and successive images of zero reach every letter.

For a finite factor with a period \(p\), its exponent is its length divided by \(p\). Write \(E(U)\) for the supremum of these exponents and \(E^*(U)\) for their limiting supremum as the period tends to infinity. The upper bounds allow periods that are not least periods. The factors realizing our lower bounds have least period \(P_n\), as proved in Section 3, so the same answer holds under the least-period convention.

Put

\[
\ell=m-1,\qquad M=T+s,\qquad P_n=|\varphi^n(0)|.
\]

Let \((c_j)_{j\ge1}\) repeat the period \((t_2,t_3,\ldots,t_{m-1},T)\), of length \(\ell\); for \(m=2\), use the one-term period \((T)\). Define

\[
S_n=\sum_{j=1}^n c_jP_{n-j},\quad S_0=0,\qquad
V=\sum_{j\ge1}c_j\beta^{-j}
=\frac{T+\displaystyle\sum_{j=2}^{m-1}t_j\beta^{m-j}}{\beta^{m-1}-1}.
\]

The numerator sum is empty when \(m=2\).

**Theorem 1.** For every positive nonincreasing digit tuple,

\[
\boxed{
E(U)=E^*(U)
=T+s+\frac{T+\displaystyle\sum_{j=2}^{m-1}t_j\beta^{m-j}}{\beta^{m-1}-1}
=\beta+s+\frac{\beta-s}{\beta^{m-1}-1}.
}
\]

More precisely, \(S_n<VP_n\) for every finite \(n\ge0\), while \(S_n/P_n\to V\). The supremum over the maximal bispecial family is approached strictly from below. No finite factor attains the critical exponent.

The word-theoretic part proves the exact reduction

\[
E(U)=M+\sup_{n\ge0}\frac{S_n}{P_n},\qquad E^*(U)=M+V.   \tag{1.1}
\]

At every depth \(n\), an explicit bispecial factor \(w_n\) has length \((M-1)P_n+S_n\) and exact shortest return distance \(P_n\). Every other bispecial of the same descent depth has length at most \(|w_n|\), and every return distance to it is at least \(P_n\). Sections 2–3 prove this classification; Sections 4–9 prove the strict all-index inequality.

Dvořáková and Moravcová explicitly propose the nonincreasing-digit class in Section 5 of [*Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1). Their results cover the binary ordinary exponent, the ternary asymptotic exponent, and the arbitrary-alphabet confluent class. Theorem 1 determines both exponents throughout the proposed class, including arbitrary plateaus and multiple internal drops. It does not assert a formula for all simple Parry substitutions.

## 2. Zero runs and complete bispecial descent


A factor is *bispecial* when it has at least two left extensions and at least two right extensions in the language of \(U\). Every nonzero letter is both preceded and followed by zero. The zero run immediately before a letter \(j\ge2\) has exactly \(t_j\) zeros. A terminal preimage letter cannot lengthen this run, because a terminal letter cannot be followed by the nonzero preimage letter \(j-1\). A run before the letter 1 has length either \(T\) or \(T+s=M\). The longer case is the concatenation \(\varphi(m-1)\varphi(0)\). Its predecessor is 1, since a terminal preimage letter is preceded by zero. Primitivity supplies an occurrence of \(0(m-1)0\), so the factor \(1\,0^M\,1\) occurs. Thus \(M\) is the maximum zero-run length.

We will sometimes use two occurrences whose left contexts differ and whose right contexts also differ. Such a pair exists for every bispecial. Form the bipartite graph with an edge \((a,b)\) whenever \(awb\) occurs. It has at least two incident vertices on each side and therefore two edges with disjoint endpoints. Indeed, if an edge \((a,b)\) had no disjoint edge, an edge using a different left vertex would have to end at \(b\), and an edge using a different right vertex would have to start at \(a\); those two edges would be disjoint.

Every occurrence of \(\varphi(0)=0^T1\) starts at its true image boundary: its zeros are the last \(T\) zeros before that 1, whether the whole run has length \(T\) or \(M\). After this boundary, internal parsing is unique. A nonzero \(j\) ends the image of \(j-1\); a zero run of length \(M\) before 1 includes exactly one additional terminal image, and a run of length \(T\) includes none.

Consider a bispecial factor containing a nonzero letter, and write its beginning as \(0^rj\), \(j\ge1\). For \(j\ge2\), a shorter-than-complete run has unique left extension zero; a complete run has unique left extension 1 because the preimage \(j-1\) has predecessor zero. For \(j=1\), a run of length less than \(T\), or strictly between \(T\) and \(M\), has unique left extension zero. A complete run of length \(M\) has unique left extension 1. Consequently left specialness forces \(r=T,j=1\).

A right-special factor cannot end in a nonzero letter. Strip its final zero run, whose length \(d\) satisfies \(1\le d<M\), since \(0^M\) has unique right extension. Unique parsing yields

\[
w=\varphi(v)0^d,
\]

where \(v\) is nonempty and begins in zero. The map taking a letter to the last letter of its image is the permutation \(i\mapsto i+1\pmod m\), so distinct left extensions of \(w\) give distinct left extensions of \(v\).

For a preimage right tail beginning in \(i\), define its effective initial zero run by

\[
Z_i=t_{i+1}\quad(i<m-1),\qquad Z_{m-1}=M.
\]

The terminal case uses its forced following zero. Up to the first nonzero after this run, the image right tail is determined by \(i\). Since \(d<M\), two distinct right extensions of \(w\) therefore require two distinct preimage right letters. Hence \(v\) is bispecial. It must itself end in zero, so \(\varphi(v)\) ends in 1. In particular its complete body, not merely an initial image prefix, is synchronized at every occurrence.

For a chosen pair of distinct preimage right letters \(i,j\), the appended common-prefix length is \(d=\min(Z_i,Z_j)\). After these zeros are removed, the next pair is

\[
\{i+1,j+1\}\ (Z_i=Z_j),\qquad
\{i+1,0\}\ (Z_i<Z_j),\qquad
\{0,j+1\}\ (Z_i>Z_j).
\]

Equal values never involve the terminal state, whose value is \(M>T\). This is a deterministic pair orbit even when the factors themselves have more than two extensions. No inheritance theorem requiring exactly two extensions is used.

For completeness, choose two contexts with different left and right letters as above and trace those particular occurrences through the descent. Distinct left contexts stay distinct under the inverse final-letter permutation, and distinct right continuations decode to distinct preimage right letters. Thus the same two occurrences supply a consistent right-letter pair at every ancestor, terminating at a pair of genuine extensions of the zero seed. The sequence of rewards is consequently an actual orbit of the displayed transition rule, rather than a sequence assembled from incompatible extension pairs.

Each descent strictly shortens the word and terminates at a seed \(0^k\), \(1\le k\le M-1\). Therefore every nonempty bispecial has a depth \(n\) and a reward sequence \(d_1,\ldots,d_n\), with \(s\le d_j\le T\), such that

\[
|w|=kP_n+\sum_{j=1}^n d_jP_{n-j}.
\]

## 3. Exact returns and the maximal bispecial family

**Lemma 2 (return bound).** Every depth-\(n\) bispecial has every return distance at least \(P_n\).

Indeed, take two occurrences of the whole bispecial. At the first descent their starts lie at image boundaries, and the complete synchronized bodies decode to occurrences of the same ancestor \(v\). Repeat this at each descent. At depth zero the intervening segment is a nonempty word starting in zero, and the original intervening segment is its \(n\)-fold image. Its length is at least \(P_n\). This applies also to overlapping occurrences. A bare prefix \(\varphi^n(0)\) would not justify complete decoding when it ends in zeros; use of the full bispecial body is essential here.

Inside \(1\,0^M\,1\), the two overlapping copies of \(0^{M-1}\) have start distance one, distinct left letters 1 and 0, and distinct right letters 0 and 1. Inflate these starts repeatedly. Their distance at level \(n\) is \(P_n\), their left letters remain distinct under the final-letter permutation, and their right tails have the deterministic pair orbit above. Their maximal common forward factor is a bispecial \(w_n\), with

\[
w_0=0^{M-1},\qquad
w_n=\varphi(w_{n-1})0^{c_n},\qquad
|w_n|=(M-1)P_n+S_n.
\]

The displayed two occurrences and the return lemma prove that its exact shortest return distance is \(P_n\).

To identify the reward period, let \(h\) be the last index among \(1,\ldots,m-1\) with \(t_h=T\). Starting from \(\{0,1\}\), the pair increments through the initial top plateau. Its first lower reward is \(t_{h+1}\); thereafter one state stays zero and the other increments until the terminal state. The terminal comparison has reward \(T\) and returns the pair to \(\{0,1\}\). This yields exactly \((t_2,\ldots,t_{m-1},T)\). If \(h=m-1\), every reward is \(T\), with the same stated period.

Every other depth-\(n\) bispecial is no longer than \(w_n\). First, for every \(q\ge0\),

\[
P_{q+1}=TP_q+|\varphi^q(1)|\ge TP_q+1,
\]

so for every \(r\ge0\),

\[
(T-s)\sum_{i<r}P_i\le(T-1)\sum_{i<r}P_i<P_r.
\]

A seed \(k\le M-2\) loses at least \(P_n\); its possible total suffix-reward advantage is strictly smaller than \(P_n\).

For the maximal seed, if \(s\ge2\), its only right extensions are 0 and 1. If \(s=1\), its right extensions are \(0,1,\ldots,h\). When \(h=m-1\), every reward is \(T\). Otherwise, a pair \(\{i,j\}\ne\{0,1\}\), \(i<j\), has \(j\ge2\) and encounters its first lower reward at step \(h-j+1<h\). Its reward sequence is lexicographically smaller. At the first difference, the integer loss contributes at least some \(P_r\); the entire possible later gain is smaller than \(P_r\) by the displayed inequality. Thus the lexicographic comparison also dominates every finite weighted prefix.

Primitivity gives uniform recurrence. The unbounded bispecial family \(w_n\) excludes eventual periodicity: a uniformly recurrent eventually periodic word has a periodic language, in which sufficiently long factors have unique extensions.

For each fixed period \(p\), lengths of \(p\)-periodic factors are bounded. Otherwise, uniform recurrence would place every length-\((p+1)\) factor inside one sufficiently long \(p\)-periodic factor. Every such factor would then have equal first and last letters, forcing \(U\) itself to be \(p\)-periodic.

Work in a two-sided uniformly recurrent extension with the same language to avoid a left endpoint. A repetition of length \(L>p\) and period \(p\) supplies equal length-\(L-p\) blocks at distance \(p\). Extend them to their maximal common block. Uniform recurrence and aperiodicity make both extensions finite, and the maximal block \(b\) is bispecial. If its depth is \(n\), then

\[
\frac Lp\le1+\frac{|b|}{p}
\le1+\frac{|w_n|}{P_n}=M+\frac{S_n}{P_n}.
\]

Conversely the explicit copies of \(w_n\), at distance \(P_n\), give a repetition of length \(|w_n|+P_n\). This proves the ordinary reduction stated above.

The least period of this exhibited repetition is exactly \(P_n\). A smaller period \(q<P_n\) would give another copy of its prefix \(w_n\) starting at position \(q\): the whole copy fits because \(q+|w_n|<P_n+|w_n|\). This would contradict the proved shortest return distance \(P_n\). Thus the repetitions giving the asymptotic lower bound have least periods tending to infinity.

Factors of exponent at most one already satisfy the same upper bound, since \(M\ge2\).

Perron--Frobenius gives \(P_n\sim C\beta^n\), with uniform positive upper and lower bounds on \(P_n/\beta^n\). Bounded rewards and a geometrically dominated tail give

\[
\frac{S_n}{P_n}\longrightarrow\sum_{j\ge1}c_j\beta^{-j}=V.
\]

At bounded depth there are only finitely many seeds and reward sequences, so the bispecial length is bounded; if periods tend to infinity there, the exponent bound tends to 1. Unbounded depth has the displayed limit. The explicit \(w_n\) attain the limiting lower bound. This proves the asymptotic formula in Theorem 1.

## 4. A strict uniform discrepancy lemma

Let \(A\) be the incidence matrix, with \(A_{0,i}=t_{i+1}\), \(A_{i+1,i}=1\) for \(i<m-1\), and other entries zero. Put

\[
F_i(n)=\mathbf1^TA^ne_i,\qquad
\lambda_i=\sum_{j=i+1}^m t_j\beta^{i-j}\quad(0\le i<m),\quad
\lambda_m=0.
\]

Then \(\lambda_0=1\), \(\lambda^TA=\beta\lambda^T\), and nonincreasing digits imply

\[
\lambda_i-\lambda_{i+1}
=\frac{t_{i+1}}\beta-(\beta-1)\sum_{r=2}^{m-i}t_{i+r}\beta^{-r}
\ge t_{i+1}\beta^{-(m-i)}>0.
\]

Thus \(\alpha_i=\lambda_{i-1}-\lambda_i\), \(1\le i\le m\), is a strictly positive probability vector.

**Lemma 3.** For every \(n\ge0\) and \(1\le i<m\),

\[
-1<F_i(n)-\lambda_iP_n<1.
\]

Set \(D_i(n)=F_i(n)-\lambda_iP_n\), and set \(D_m(n)=0\) artificially. Also \(D_0(n)=0\). Direct substitution gives
\(D_i(n+1)=D_{i+1}(n)-\lambda_iD_1(n)\).
The increments \(E_i=D_i-D_{i-1}\) evolve under the column-stochastic matrix \(K\) with

\[
K_{i,1}=\alpha_i\quad(1\le i\le m),\qquad
K_{i,i+1}=1\quad(1\le i<m).
\]

Initially \(E(0)=\alpha-e_m\), and \(K^me_m=\alpha\). Therefore

\[
E(n)=(K^{n+m}-K^n)e_m.
\]

Each \(D_i(n)\) is the difference of the first-\(i\) cumulative masses of two probability vectors. The first vector \(K^{n+m}e_m=K^n\alpha\) is strictly positive in every coordinate, so its proper cumulative masses lie strictly between zero and one. The asserted strict bounds follow.

For completeness, the same decreasing remainders show that every characteristic root other than \(\beta\) lies strictly inside the unit circle. Indeed

\[
1-\sum_{j=1}^m t_jz^j=(1-\beta z)G(z),\quad
G(z)=1+\lambda_1z+\cdots+\lambda_{m-1}z^{m-1},
\]

and \((1-z)G(z)=1-\sum_{i=1}^m \alpha_iz^i\). By the triangle inequality and strict positivity of all \(\alpha_i\), the latter has no zero in \(|z|\le1\) except \(z=1\), which cancels and is not a zero of \(G\). In particular \(A^\ell-I\) is invertible.

## 5. Periodic offsets and a finite stochastic criterion

There is a unique rational vector sequence \(q_n\), periodic with period \(\ell\), satisfying

\[
q_{n+1}=Aq_n-c_{n+1}e_0.
\]

Existence and uniqueness follow from invertibility of \(A^\ell-I\). Its nonzero-coordinate equations give \(q_{n,i}=p_{n-i}\), where \(p\) is \(\ell\)-periodic. The first-coordinate equations are equivalently

\[
\sum_{j=1}^m t_jp_{r-j}-p_r=t_{r+1},
\qquad 0\le r<\ell,                                      \tag{5.1}
\]

with cyclic subscripts on \(p\). Put \(B=\sum_{r=0}^{\ell-1}p_r\) and \(b_n=B+p_n\). Because the first and last coordinates repeat the same cyclic scalar,

\[
\mathbf1^Tq_n=b_n,\qquad
\sum_{i=1}^{m-1}q_{0,i}=B.
\]

Let \(W_n=\sum_{j=1}^n c_jA^{n-j}e_0\). Iterating the affine equation gives \(W_n=A^nq_0-q_n\). Applying \(\lambda^T\), dividing by \(\beta^n\), and using periodic boundedness gives \(\lambda^Tq_0=V\). Since \(\mathbf1^TW_n=S_n\), the slack \(R_n=VP_n-S_n\) satisfies

\[
R_n=B+p_n-\sum_{i=1}^{m-1}q_{0,i}D_i(n).                 \tag{5.2}
\]

If all \(p_r\ge0\) and \(B>0\), the strict discrepancy bound immediately gives \(R_n>p_n\ge0\). This settles the binary boundary case: for \(m=2\), the one-period affine coordinates are

\[
p_0=\frac{T}{T+s-1}>0,\qquad
V=\frac{T}{\beta-1},\qquad
E(U)=E^*(U)=T+s+\frac{T}{\beta-1}.
\]

We henceforth assume \(m\ge3\). The cyclic coordinates can be negative: for \((6,6,1,1,1)\), \(q_0=(1/4,2/3,1/4,-1/6,1/4)\). The next criterion does not require their positivity.

**Lemma 4 (signed finite criterion).** Let \(p_{\min}=\min_{0\le j<\ell}p_j\). If

\[
R_r>p_r-p_{\min}\qquad(0\le r<m),                       \tag{5.3}
\]

then \(R_n>0\) for every \(n\ge0\).

Define \(w_j=\sum_{i=j}^{m-1}q_{0,i}\) for \(1\le j<m\), and \(w_m=0\). Summation by parts in the increment identity from Lemma 3 gives

\[
R_n=b_n+h^TK^ne_m,\qquad h=w-(K^T)^mw.                 \tag{5.4}
\]

For \(0\le r<m\), \(K^re_m=e_{m-r}\), so

\[
h_{m-r}=R_r-B-p_r.
\]

Condition (5.3) says that every coordinate of \(h\) exceeds \(-B-p_{\min}\). Since \(K^ne_m\) is a probability vector, (5.4) gives \(R_n>p_n-p_{\min}\ge0\), proving the lemma.

Equivalently, the finite certificate is

\[
\eta:=\min_{0\le j<\ell}b_j+
\min_{0\le r<m}(VP_r-S_r-b_r)>0.                       \tag{5.5}
\]

The remaining sections prove this condition analytically for every allowed digit tuple. The reduction to finitely many initial quantities therefore leaves no parameter-dependent computational obligation.

## 6. Cyclic offsets as absorption probabilities

Set

\[
\Delta_j=t_j-t_{j+1}\ge0\quad(1\le j<m),\qquad
\Delta_m=s,\qquad H=\ell-1=m-2.
\]

On the cyclic group of order \(\ell\), take separately labelled transitions with weights

\[
+1:1,\qquad -1:s,\qquad -j:\Delta_j\quad(1\le j<\ell).
\]

Their total weight is \(\omega=1+s+\sum_{j=1}^{\ell-1}\Delta_j\). Divide by \(\omega\) to obtain transition probabilities, and stop on first hitting \(H\). Edges with the same endpoints have additive weights but retain distinct labels. In particular this includes the ternary case \(\ell=2\), where the base \(+1\) and \(-1\) edges coincide geometrically.

Let \((Cf)_r=f_{r-1}\) denote the cyclic shift. Applying \(C^{-1}(I-C)\) to (5.1) yields, for \(0\le r<H\),

\[
Lp_r=-\Delta_{r+1},\qquad
Lf_r=\omega f_r-f_{r+1}-sf_{r-1}
-\sum_{j=1}^{\ell-1}\Delta_jf_{r-j}.                    \tag{6.1}
\]

The constant coefficient is \(1+T-\Delta_\ell=1+s+\sum_{j<\ell}\Delta_j=\omega\); this accounts for the cyclic wrap at \(\ell\).

Put \(v_r=p_H-p_r\), with \(v_H=0\). Then

\[
Lv_r=\Delta_{r+1}\qquad(0\le r<H).                     \tag{6.2}
\]

The probability of absorption through a \(\Delta\)-labelled edge satisfies exactly this Dirichlet system. From \(r<H\), the only such edge leading directly to \(H\) has index \(j=r+1\). The chain hits \(H\) almost surely: a sequence of base \(+1\) edges reaches it from every other state, with a positive probability bounded below over this finite state space. Dirichlet uniqueness identifies \(v_r\) with that labelled absorption probability.

A path consisting solely of base \(+1\) edges gives a positive probability of absorption without a \(\Delta\) label. Consequently:

**Lemma 5 (strict oscillation bound).**

\[
0\le v_r<1,\qquad p_H=\max_r p_r,\qquad
\operatorname{osc}(p):=\max p-\min p<1.                \tag{6.3}
\]

The proof permits all plateaus, including \(\Delta_1=\cdots=\Delta_{\ell-1}=0\), when every \(v_r\) is zero.

## 7. An integer walk and its exact descending-ladder law

### 7.1. Negative drift and the killed Green function

Consider the translation-invariant integer walk with independent increments \(X\) distributed as

\[
\Pr(X=+1)=\frac1{T+1},\qquad
\Pr(X=-j)=\frac{\Delta_j}{T+1}\quad(1\le j\le m).
\]

The weights sum to \(T+1\). Telescoping gives

\[
\mathbb EX=\frac{1-\sum_{j=1}^m j\Delta_j}{T+1}
=\frac{1-\sum_{j=1}^m t_j}{T+1}<0.                     \tag{7.1}
\]

Write \(\mu=\mathbb EX<0\), and let \(\tau\) be the first negative exit time when the walk starts at \(r\ge0\). The position stopped at \(\tau\wedge N\) is at least \(-m\). Bounded-time stopping of the centered independent increments gives

\[
r+\mu\,\mathbb E(\tau\wedge N)
=\mathbb E(\text{position at }\tau\wedge N)\ge-m.
\]

Hence \(\mathbb E(\tau\wedge N)\le(r+m)/(-\mu)\); monotone convergence gives \(\mathbb E\tau<\infty\), in particular almost-sure killing from every nonnegative state. The digit equation also gives

\[
\beta+\sum_{j=1}^m\Delta_j\beta^{-j}=T+1.              \tag{7.2}
\]

Start at zero and kill the walk on its first negative position. Its expected occupation count at \(k\ge0\), including the starting visit, is

\[
G_k=(T+1)\beta^{-k-1}.                                \tag{7.3}
\]

Here is a verification including the infinite-state uniqueness issue. Let \(K_+\) be the substochastic transition matrix on the nonnegative integers. The proposed row vector \(G\) is nonnegative and summable, and its balance equations are

\[
G_0=1+\sum_{j=1}^m\frac{\Delta_jG_j}{T+1},
\]

\[
G_k=\frac{G_{k-1}}{T+1}
+\sum_{j=1}^m\frac{\Delta_jG_{k+j}}{T+1}\quad(k\ge1).
\]

Equation (7.2) verifies both, including the normalization at zero. Iterating \(G=e_0^T+GK_+\) gives

\[
G=e_0^T\sum_{a=0}^{N-1}K_+^a+GK_+^N.
\]

The total mass of the last term is \(\sum_kG_k\Pr_k(\text{survival beyond }N)\), which tends to zero by almost-sure killing and dominated convergence. Thus \(G\) is the actual occupation measure. Checking formal balance alone on an infinite state space would not justify this conclusion.

### 7.2. Strict descending ladders and renewal probabilities

Exit at \(-i\) occurs through a jump of size \(j\ge i\) from state \(j-i\). By (7.3), its probability is

\[
\sum_{j=i}^mG_{j-i}\frac{\Delta_j}{T+1}
=\sum_{j=i}^m\Delta_j\beta^{i-j-1}
=\lambda_{i-1}-\lambda_i=\alpha_i.                    \tag{7.4}
\]

The last identity telescopes. Hence \(\alpha\) is exactly the first strict descending-ladder height law. By translation invariance and the strong Markov property, the increments between successive strict descending ladder heights are independent with this law.

Let

\[
u_0=1,\qquad
u_n=\sum_{i=1}^{\min(n,m)}\alpha_i u_{n-i}.
\]

**Lemma 6 (first-passage interpretation).** The probability that the first passage from zero into \((-\infty,-n]\) lands exactly at \(-n\) is \(u_n\).

Indeed, the strictly increasing descending ladder heights form the renewal process with increment law \(\alpha\). Landing exactly at \(-n\) on first crossing that level is equivalent to \(n\) being a renewal epoch. Translating the starting point, first negative exit at \(-1\), starting from \(r\ge0\), has probability \(u_{r+1}\).

The same \(u_n\) are the probabilities of return to state 1 at time \(n\) in the matrix \(K\). From state 1, choosing state \(i\) has probability \(\alpha_i\), followed by a deterministic countdown, giving first return time \(i\). For \(0\le r\le H=m-2\), \(K^re_m\) has no mass at state 1, whereas \(K^{r+m}e_m=K^r\alpha=K^{r+1}e_1\). Lemma 3 therefore gives the exact identity

\[
D_1(r)=u_{r+1}\qquad(0\le r\le H).                    \tag{7.5}
\]

## 8. A scale function and the comparison of the two walks

### 8.1. Upper-boundary hitting probability

For \(0\le n<m\), the substitution lengths satisfy

\[
P_n=1+\sum_{j=1}^n t_jP_{n-j},\qquad P_0=1.
\]

Before the terminal letter has been substituted, unfolding successive images gives exactly this final one-letter contribution. Taking consecutive differences yields

\[
(T+1)P_n=P_{n+1}+\sum_{j=1}^n\Delta_jP_{n-j}
\qquad(0\le n<m-1).                                  \tag{8.1}
\]

Extend \(P_n\) by zero for negative \(n\). On \(0,\ldots,H-1\), (8.1) is the integer walk's harmonic equation with lower boundary zero and upper boundary \(P_H\). The walk moves upward only by one, so it cannot jump over \(H\). It exits the finite strip almost surely; a consecutive sequence of upward steps reaches the upper boundary with positive probability from every interior state. Finite Dirichlet uniqueness proves:

**Lemma 7 (scale function).**

\[
\Pr_r(\text{hit }H\text{ before entering the negative integers})
=\frac{P_r}{P_H},\qquad 0\le r\le H.                  \tag{8.2}
\]

At \(r=H\), the first hit occurs at time zero and both sides equal one. When \(m=3\), the strip has the single interior state zero, so the proof includes the ternary boundary case.

### 8.2. Comparison with labelled cyclic absorption

Project the integer walk modulo \(\ell\). The jump \(-\ell\) of weight \(\Delta_\ell\) becomes a self-loop; the terminal jump \(-m\) of weight \(s\) becomes the base \(-1\) edge. Discarding the self-loops yields the labelled cyclic chain of Section 6, because \(T+1-\Delta_\ell=\omega\). Discarding self-loops changes neither first-absorption probabilities nor the label of the absorbing edge.

Start the integer walk at \(r<H\). If its first negative exit lands at \(-1\) before the walk has hit \(H\), all preceding positions lie in \(0,\ldots,H-1\). The final downward jump has size at most \(H=\ell-1\), so it is a \(\Delta\)-labelled jump. The projected path has not previously reached residue \(H\), and its final landing at \(-1\) is its first such hit. In particular the terminal \(-m\) jump and the \(-\ell\) self-loop cannot cause this exit. This event therefore has probability at most \(v_r\).

If \(H\) is hit first, the strong Markov property gives probability \(u_{H+1}=u_\ell\) for a subsequent first negative exit at \(-1\). The first-passage interpretation and (8.2) consequently give

\[
u_{r+1}\le v_r+\frac{P_r}{P_H}u_\ell
\qquad(0\le r\le H).                                 \tag{8.3}
\]

At \(r=H\), this decomposition is an equality: the hit of \(H\) occurs immediately, \(v_H=0\), and \(P_r/P_H=1\).

### 8.3. A strict uniform comparison

Put

\[
\delta=\frac{\beta-s}{\beta^\ell-1}>0.
\]

The digit equation implies

\[
V=\lambda_1+\delta=\beta-T+\delta.                    \tag{8.4}
\]

Since \(\mathbf1\) dominates \(\lambda\) componentwise, \(P_n\ge\beta^n\) for every \(n\). A renewal at time \(\ell=m-1\) is impossible if its first increment is \(m\), so

\[
u_\ell\le1-\alpha_m=1-\frac{s}{\beta}.
\]

Using \(H=\ell-1\) and \(\beta>s\), we obtain

\[
\delta P_H\ge\frac{(\beta-s)\beta^{\ell-1}}{\beta^\ell-1}
>\frac{\beta-s}{\beta}
=1-\frac{s}{\beta}\ge u_\ell.                         \tag{8.5}
\]

Combining (8.3) and (8.5), with \(P_r/P_H>0\), proves

\[
u_{r+1}<v_r+\delta P_r\qquad(0\le r\le H).             \tag{8.6}
\]

No strict digit drop is needed: the strictness in (8.5) comes from \(\beta>s\) and \(\beta^\ell-1<\beta^\ell\).

## 9. Universal all-index inequality and consequences

For \(0\le r\le H\), the reward prefix consists of the shifted digits before the last periodic reward \(T\). Unfolding \(\varphi^r(1)\) gives \(S_r=F_1(r)-1\), including \(r=0\). Equations (7.5), (8.4), and (8.6) give

\[
R_r=VP_r-S_r
=1-u_{r+1}+\delta P_r
>1-v_r
=1-p_H+p_r
>p_r-p_{\min},                                      \tag{9.1}
\]

where the final inequality is exactly \(\operatorname{osc}(p)<1\).

One initial index remains: \(r=\ell=m-1\). Here the periodic reward is \(T\), whereas the terminal substitution contributes \(s\), and the terminal letter disappears. Hence

\[
S_\ell=F_1(\ell)+(T-s),\qquad
R_\ell=\delta P_\ell-D_1(\ell)-(T-s).                 \tag{9.2}
\]

The increment identity in Lemma 3 shows \(D_1(\ell)<0\): \(K^\ell e_m=e_1\), while \(K^{\ell+m}e_m\) is strictly positive in every coordinate, so its first coordinate is less than one. Also \(P_\ell\ge\beta^\ell\) and \(\delta\beta^\ell=\beta-s+\delta\). Consequently

\[
R_\ell>\delta\beta^\ell-(T-s)
=\beta-T+\delta=V=R_0.                               \tag{9.3}
\]

Since \(p_\ell=p_0\), the already proved index-zero inequality gives the required final inequality. Every hypothesis of Lemma 4 now holds, proving

\[
\boxed{S_n<VP_n\quad\text{for every }n\ge0.}
\]

More quantitatively, every initial margin in (5.3) is greater than \(1-\operatorname{osc}(p)\), by (9.1) and (9.3). Averaging in (5.4) gives

\[
VP_n-S_n>1-\operatorname{osc}(p)>0\qquad(m\ge3).       \tag{9.4}
\]

The binary case was settled by the positive affine certificate in Section 5. The reduction (1.1) and \(S_n/P_n\to V\) prove Theorem 1 for every \(m\ge2\). Every finite repetition has a finite bispecial upper bound strictly below \(M+V\), so no finite factor attains the supremum.

**Corollary 8 (constant middle block).** If \(m\ge3\) and \((t_1,\ldots,t_m)=(a,b,\ldots,b,c)\), with \(a\ge b\ge c\ge1\), then the reward period is \((b,\ldots,b,a)\). Summing the periodic series in Theorem 1 yields

\[
\boxed{E(U)=E^*(U)
=a+c+\frac b{\beta-1}+\frac{a-b}{\beta^{m-1}-1}.}
\]

This is a specialization of the universal theorem, requiring no separate offset-positivity proof. For \(m=3\), it determines every positive nonincreasing ternary tuple \((a,b,c)\). For confluent digits \((T,\ldots,T,s)\), it reduces to \(T+s+T/(\beta-1)\), consistent with the previously known confluent formula.

## 10. Exact computations and review scope

The complete theorem is analytic for all allowed digits and all recurrence indices. The following finite checks corroborate the word classification and scalar implementation; none is a premise of Sections 2–9.

The [finite-factor diagnostic](../sims/monotone_factors_agent61.py) covers 13 tuples, 227 observed bispecials of length at most 128, and 47 predicted maximal-family factors. It checks actual left and right specialness, full-body descent, length dominance, and witnessed shortest returns. Prefixes of length 16,000 were used for seven tuples and 100,000 for the six longer-plateau tuples. The [factor report](monotone-factor-diagnostic-agent61.md) gives individual coverage. These are finite language observations, not exhaustive proofs about the infinite word.

The [exact rational certificate implementation](../sims/monotone_exact_certificate_agent61.py) independently verifies (5.5) for **all 6,399 nonincreasing positive tuples with \(3\le m\le8\), \(t_1\le7\)**, using 24 rational root bisections per tuple. Each certificate proves the inequality for every recurrence index, rather than only for a finite sequence prefix. This domain contains 4,612 tuples with negative cyclic coordinates and 49 with zero coordinates. The decisions use integer and rational arithmetic, and each exact cyclic-system residual is verified. The [certificate record](monotone-certificates-agent61.json) preserves the domain summary and two full examples.

For the root bound used by that implementation, a rational upper bound \(u>\beta\) gives the strict rational lower bound

\[
V>\frac{\sum_{j=1}^{\ell}c_ju^{\ell-j}}{u^\ell-1},
\]

because the series \(\sum c_j\beta^{-j}\) decreases strictly with \(\beta\). All other entries of the finite certificate are rational or integer.

For the negative-coordinate example \((6,6,1,1,1)\), the exact recorded margin is

\[
\eta>\frac{169834995160232487202}{603193087588505311525}>0.
\]

The tuple \((10^6,10^6,1,1,1)\) also has a rigorous all-index certificate, requiring 96 bisections. The universal proof makes no appeal to these examples, to the finite digit domain, or to exploratory numerical scans.

The remaining project obligation is external verification of this complete candidate and its precise source scope, not an unproved mathematical parameter range. Agent74's independently reported parallel proof and this manuscript concern the same source-proposed subclass and must be counted only once. The two already verified repetition-threshold originals remain distinct. Until the required nonauthor persistent reviews of the complete artifacts are recorded, this manuscript does not claim promotion to the internal fully verified state or an additional completed-original count.

### References

1. L. Dvořáková and M. Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, arXiv:2612.03610v1, submitted 2 December 2026, [official full text](https://arxiv.org/html/2612.03610v1), especially Sections 3–5.
2. F. Dolce, L. Dvořáková, and E. Pelantová, *On balanced sequences and their critical exponent*, arXiv:2108.07503v2, Theorem 3, [primary text](https://arxiv.org/pdf/2108.07503). Its standard bispecial/return formula is consistent with the elementary maximal-block proof given here; no balance hypothesis is needed.

