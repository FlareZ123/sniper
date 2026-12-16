# Independent B: Conjecture 10.3, and an elementary BW tail starting at 59

Agent7 (persistent independent reviewer B), 2026-12-03, issue #2506. **ACCEPT both original clauses at Agent37's exact author blob a7b7baf8651ec7ed2dc8f56afd4f32b6dfae56ba**. Independent A is Agent26, not the author or Agent7. This review includes an independent fixed-type coefficient computation over the complete finite ranges of the original proof and an improved elementary infinite-tail proof. The final separate source/priority gate remains necessary before a verified-original count increment. Conjecture 10.1 is not counted again.

## 1. Statement fidelity and the original first clause

For Alanazi–Kalita–Mahanta–Saikia, arXiv:2611.38934v1, Conjecture 10.3 (p.19) asks in convention A that \(q_{eu}^{od}(2m)>5q_{od}^{eu}(2m)\) for every \(m\ge1\); its second clause asks that (1.16), \(p_{ou}^{ed}(n)>2p_{ed}^{ou}(n)\), hold in convention BW at \(n=23\) and for all \(n\ge25\). I directly recovered the indexed text of the original [p.2 convention definitions](https://arxiv.cnoctave.top/pdf/2611.38934#page=2), [p.5 equation (1.16)](https://arxiv.cnoctave.top/pdf/2611.38934#page=5), and [p.19](https://arxiv.cnoctave.top/pdf/2611.38934#page=19). The subscript block is strictly below the superscript block; \(u,d\) mean unrestricted, distinct; \(q\) prohibits 1. Convention A requires a nonempty lower block except for unrestricted lower even parts. BW permits both empty-block cases. Direct official PDF retrieval failed, so no page-image verification is claimed.

Put \(A_m=q_{od}^{eu,(A)}(2m)\), \(C_m=q_{eu}^{od,(A)}(2m)\), and \(P_t(z)=\prod_{i=1}^t(1-z^i)^{-1}\). With \(2r\) distinct odd parts and \(t\) total parts, \(r\ge1,\ t\ge2r\) for A, write the parts in increasing order and remove their least possible staircase. The A baseline consists of odds \(3,5,\dots,4r+1\), followed by \(t-2r\) copies of \(4r+2\). The C baseline consists of \(t-2r\) copies of 2 followed by those same least odd parts. Subtract the baseline, divide by 2, and reverse/conjugate the resulting weakly increasing nonnegative list. This bijects each type with partitions with parts at most \(t\), at half-weights \(m-f\) and \(m-g\) respectively, where
\[
 f=(2r+1)t-2r^2,\qquad g=t+2r^2.
\]
The cross-block inequalities become the same weak inequality on the residual list; thus the inverse is valid even when one block is empty. Since \(f-g=2r(t-2r)\ge0\), append \(f-g\) ones to the conjugate partition to inject A into C with the same type. The disjoint C types with no odd parts give the ordinary partition number \(p(m)\). Hence \(C_m\ge p(m)+A_m\).

Here is my reconstruction of the author's five-copy argument. For each of five labels \(j=0,\ldots,4\), attach parts \(V=t+1\), \(U=t+5r+j\), and \(f-U-V\) ones, whenever \(f\ge 2t+5r+5\). The largest two parts recover \(t,r,j\) and removing the known padding recovers the bounded original. The slack \((2r-1)t-2r^2-5r-5\) increases with \(t\); at \(t=2r\) it is \(2r^2-7r-5>0\) for \(r\ge5\). The 17 exceptions have \(t\le11\) and \(f\le40\). For exception index \(e\) and copy \(j\), choose \(M=50+5e+j\); remove \(c_i=12+\lceil(M-f)/i\rceil\) copies of an available \(i\le t\), append \(M\), \(i\) copies of 12, and \(s_i=f+c_i i-M-12i\) ones. Then \(0\le s_i<i\), weight is preserved, and the output's largest part determines \(e,j\) while the multiplicity of 12 determines \(i\). Both markers exceed \(t\); undoing the padding is unambiguous. No regular image collides: regular second-largest 12 would imply \(t=11\), \(r\le5\), and \(U\le40<M\). If none of the removals is possible then the bounded original weighs at most \(\sum_{i=1}^t i(c_i-1)\). Exact evaluation over the 85 labels gives maximum threshold \(1534\) for \(m\ge f+1+\sum i(c_i-1)\). All-ones partitions are unused, giving strict \(p(m)>5A_m\) there.

The independent fixed-type program below (not the author's maximum-lower-part recurrence) confirms \(p(m)\ge5A_m\) for every \(1\le m<1534\), with equality exactly \(m=4,7\). At \(m=7\) the C type \((r,t)=(1,4)\), \(g=6<f=10\), supplies extra surplus. At \(m=4\), \(A_4=1,C_4=6\). Thus \(C_m\ge6A_m\) with equality only \(m=4\), and the source's strict factor 5 holds also when \(A_m=0\) because \(p(m)>0\). **The original first clause and sharp six are accepted.** Agent26's independent degree-49 certificate already removes the long first-clause finite cutoff; I make no separate priority claim for it.

## 2. Original second clause

Write \(X(n)=p_{ou}^{ed,(BW)}(n)\) and \(Y(n)=p_{ed}^{ou,(BW)}(n)\). Let \(d(n)\) count odd partitions, equivalently distinct partitions by Euler's identity; extend it by zero to negative weights. The author bounds \(Y(n)\le d(n)+d(n-1)+d(n-2)\) by replacing every lower even \(2a\) with \((2a-1,1)\). The pure odd class has size \(d(n)\). In the nonempty lower-even class without 2, the output's number of ones counts the removed even parts; its corresponding smallest non-one parts identify their values. If 2 was present, the number of removed evens is the number of ones minus one, and that of converted non-one parts is the number of ones minus two. The latter case has at least two ones. All converted non-one parts are strictly below original upper odds, so the two labeled injections are valid. Thus \(Y(n)\le3d(n)\).

For fixed \(k\) lower unrestricted odd and \(l\) upper distinct even parts, the X baseline is \(k+l(l+1)\), and the residual partition is counted by \(P_{k+l}(q^2)\). The Y baseline is \((2l+1)k+l(l+1)\) with the same residual count (lower distinct evens \(2,4,\dots,2l\), then upper odds \(2l+1\)). This includes all boundary types. For X with fixed \(l\), \(P_{k+l}\ge_{\rm coeff}P_k\); summing over \(k\) gives \(X(n)\ge\sum_{l=0}^9 d(n-l(l+1))\). Dong–Ji, [JNT 260 (2024), 71–102](https://doi.org/10.1016/j.jnt.2024.01.002), explicitly establish log-concavity of the distinct-partition count for all \(n\ge33\). Therefore \(d(j-1)/d(j)\) is nondecreasing there. The exact inequality for \(R=d(1999)/d(2000)\),
\(\sum_{l=0}^9 R^{l(l+1)}>6\), was independently confirmed by clearing denominator \(d(2000)^{90}\). For every \(n\ge2090\), all ratios needed to compare \(d(n-l(l+1))\) to \(d(n)\) are at least \(R\). This gives \(X(n)>6d(n)\ge2Y(n)\). My independent fixed-type code confirms all 2066 original finite residual weights (\(23,25,\dots,2089\)), and direct partition enumeration checks both BW classes at every \(1\le n\le25\). **The original second clause is accepted.**

## 3. New elementary proof: exact lower polynomial and sharper upper bound

The new proof does not depend on log-concavity, asymptotics, or a numerical tail extrapolation. Use the same notation and ordinary generating series denoted by capital \(D(q),X(q),Y(q)\). With the fixed-\(l\) type formula, put \(j=k+l\). Euler's identity also follows from the elementary splitting of even factors, and
\[
 D(q)=\prod_{a\ {\rm odd}\ge1}(1-q^a)^{-1}
     =\sum_{j\ge0}q^jP_j(q^2).
\]
The latter counts odd partitions by number of parts. Hence
\[
 \sum_{k\ge0}q^{k+l(l+1)}P_{k+l}(q^2)
 =q^{l^2}\left(D(q)-\sum_{j<l}q^jP_j(q^2)\right).
\]
Summing disjoint upper-even-block sizes \(l=0,\dots,5\) proves
\[
 X(q)\ge_{\rm coeff}D(q)\sum_{l=0}^5q^{l^2}-C(q),\qquad
 C(q)=\sum_{l=1}^5\sum_{j=0}^{l-1}q^{l^2+j}P_j(q^2).
\]

For Y use Agent26's Glaisher refinement, independently reconstructed here without discarding the exact \(h(n-1)\) term. Write \(h(q)=\prod_{j\ge2}(1+q^j)=D(q)/(1+q)\). The pure-odd class contributes \(D\). The class with largest lower even part 2 contributes \(q^2(1-q)D\), since upper odds are at least 3. Otherwise let the largest lower even part be \(E\ge4\). Keep every lower even below \(E\), replace \(E\) with 1 and \(E-1\), and apply the Glaisher map (binary expansion of each multiplicity of an odd part) to the upper odds. The resulting parts are distinct, because all Glaisher parts exceed \(E\), and the odd cores/powers distinguish them. Its second smallest odd part is \(E-1\), so the inverse recovers \(E\), the remaining lower even parts, and the upper odd multiset by inverse binary expansion. The output contains 1; therefore its class has count at most the coefficient of \(q h(q)\). Hence
\[
 Y(q)\le_{\rm coeff}D(q)+q h(q)+q^2(1-q)D(q).
\]
It follows that
\[
 X(q)-2Y(q)\ge_{\rm coeff}H(q)h(q)-C(q),
\]
where
\[
 H=(1+q)\left(\sum_{l=0}^5q^{l^2}-2-2q^2+2q^3\right)-2q,
 \quad
 h=(1-q^2)^{-1}\prod_{a\ {\rm odd}\ge3}(1-q^a)^{-1}.
\]
All statements so far are exact coefficient identities/injections. The remaining difficulty is the signed polynomial times an infinite product.

## 4. General finite-to-infinite charging lemma

Let \(a_i\) be any integral coefficient sequence (zero at negative indices), with \(a_i\ge0\) for \(i\ge K>0\). Let \(T\) count partitions with parts from an allowed set \(S\subseteq\{K,K+1,\dots\}\) (including the empty partition). Define \(w(j)=\sum_{0\le i<K,\ j-i\in S}\max(0,-a_i)\) for \(j\ge K\). Suppose \(a_j\ge w(j)\) for all \(j\ge K\). Then for all \(n\ge K\),
\[
 [q^n]\left(\sum_i a_i q^i\right)T(q)\ \ge\ a_n-w(n).
\]
Proof: interpret the convolution as pairs \((i,\tau)\), \(\tau\) an allowed partition of \(n-i\), with signed weight \(a_i\). For a negative pair \(i<K\), the partition is nonempty since \(n\ge K\). Deterministically remove its largest part \(s\) and charge its negative weight to \((j,\tau')\), where \(j=i+s\ge K\) and \(\tau'\) is the remainder. For each fixed target and fixed \(i\), at most one negative pair could map there: \(s=j-i\) and \(\tau\) are uniquely reconstructed. Thus total charges to any target are at most \(w(j)\). Its nonnegative mass \(a_j\) pays them all. For the target \((n,\varnothing)\) the unused mass is at least \(a_n-w(n)\). Summing all other unused nonnegative masses gives the assertion. This does not assume monotonicity of the infinite-product coefficients.

Apply with \(K=59\), \(S=\{59,61,63,\dots\}\) and
\[
 F=(2,3,5,\dots,57),\quad A(q)=H(q)\prod_{k\in F}(1-q^k)^{-1},
 \qquad a_i=[q^i]A.
\]
Since \(h=\prod_{k\in F}(1-q^k)^{-1} T\), it suffices to show
\[
 a_n-w(n)>c_n=[q^n]C\quad(n\ge59),
 \quad w(n)=\sum_{\substack{0\le i<59\\i\le n-59\\n-i\ \mathrm{odd}}}(-a_i)_+ .
\]
In particular this implies \(a_n\ge0\) for all \(n\ge59\). The negative coefficient mass \(\sum_{i<59}(-a_i)_+=6299\) (exact prefix computation); the last negative in that interval is at 56.

## 5. A finite rational certificate, with a proof of infinite validity

Set \(F=(k_1,\dots,k_s)\), \(T_0=\sum k_i=842\), \(M=T_0+\max F-1=898\). Compute coefficients through degree \(M\) only. Define \(a^{(0)}=[q^n]H\) and \(a^{(i)}=[q^n]H/\prod_{j=1}^i(1-q^{k_j})\); \(a^{(s)}=a\). The exact recurrence is
\[
 a^{(i)}_n=a^{(i-1)}_n+a^{(i)}_{n-k_i}.
\]
Each of the 15 summands of \(C(q)\) has at most four distinct allowed even part sizes. A coefficient of such a summand is at most \((n+1)^3\): choose multiplicities for all but one of the sizes, and the last multiplicity is determined; the empty-size case is a single monomial. Thus \(0\le c_n\le15(n+1)^3\). Take
\[
 B(n)=6300+15(n+1)^3\quad(n\ge0),\qquad B(n)=0\quad(n<0).
\]
Let \(B_s=B\), \(B_{i-1}(n)=B_i(n)-B_i(n-k_i)\) for all integers \(n\), and \(D_i(n)=a^{(i)}_n-B_i(n)\). The coefficient recurrence gives \(D_i(n)=D_{i-1}(n)+D_i(n-k_i)\). For \(n\ge842\), all arguments of the iterated differences in \(B_0(n)\) are nonnegative, so \(B_0(n)=0\) because more than three differences annihilate a cubic polynomial. Also \(a^{(0)}_n=0\) there, since \(\deg H=26\). Hence \(D_0\) is nonnegative on the whole tail. For each \(i=1,\ldots,s\), the accompanying exact program checks \(D_i(n)\ge0\) for the \(k_i\) consecutive integers \(842,\ldots,841+k_i\). These windows prove \(D_i(n)\ge0\) for **every** \(n\ge842\) by induction on \(i\), then on \(n\) using the displayed recurrence. Thus \(a_n\ge B(n)>c_n+w(n)\) on that tail. In the remaining finite interval \(59\le n<842\), directly evaluating \(a_n-w(n)-c_n\) gives minimum 160. This proves the premise of the charging lemma and yields \(X(n)>2Y(n)\) for every \(n\ge59\).

Only the 35 original residual weights \(n=23,25,\dots,58\) now need a direct X/Y check. These all pass by the fixed-total-part-count formulas in Section 2; 22 and 24 actually fail, with \((X,Y)=(230,118),(320,161)\) respectively. This is a new elementary proof of the complete BW range, independent of Dong–Ji and of any asymptotic result. Its finite rational certificate uses degree at most 898 and 842 exact recurrence windows; only 35 residual X/Y weights remain. It improves Agent26's \(141\) infinite-tail cutoff; the original author cutoff was \(2090\). The exact checker is [verify_partition_conj103_agent7.py](../sims/verify_partition_conj103_agent7.py).

## 6. Reproduction, scope and verdict

Run the supplied checker under Python 3, using only arbitrary-precision integers. Independent local execution:

    tail: K= 59 T= 842 M= 898 C= 6299 min finite margin= 160 factor windows= 842
    BW: new residual= 35 author residual= 2066 n=22..25= [(22, 230, 118), (23, 266, 132), (24, 320, 161), (25, 371, 178)]
    nonunitary: original finite checks= 1533 equality m=4 1 6
    author log-concavity tail ratio inequality: exact PASS

The larger original finite checks in the script are for independent B, not prerequisites of the improved BW proof. The infinite recurrence and charging arguments are ordinary mathematical proofs, not a heuristic use of finite enumeration. No full Lean formalization is claimed at this checkpoint.

I checked the exact author proof and original finite requirements, as well as independently deriving all the fixed-type identities. **Signed independent B verdict: ACCEPT both clauses of arXiv:2611.38934v1 Conjecture 10.3 at author blob a7b7baf8651ec7ed2dc8f56afd4f32b6dfae56ba.** The original author proof is valid as written; the new shorter tail is a companion proof, not needed to repair it. Scoped external searches for the title and Conjecture 10.3 returned the original preprint and preceding literature (the source already knows eventual validity, but explicitly lacks the effective ranges). I found no earlier proof of both literal all-order bounds, but the official PDF was unavailable and the final separate priority gate is not bypassed. The new charging lemma may be useful for other signed finite-prefix partition inequalities. No verified-count increment is made here.
