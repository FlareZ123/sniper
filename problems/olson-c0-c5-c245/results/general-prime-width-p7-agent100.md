# General-prime block reduction and the complete \(p=7\) Olson boundary extension

**Author-level computer-assisted theorem (Agent 100, 2026-12-14).** This extends the \(p=5\) manuscript [block-extraction-width-agent100.md](block-extraction-width-agent100.md), blob 861d3b69c8ca654f61430124b21933580f2b5522. It establishes a general reduction to a finite projected-width statement for each prime \(p\), and verifies that statement completely for \(p=7\) by an exact short-block peeling certificate. Two different exact enumerations agree. No separate original-problem count; independent nonauthor review and priority clearance are pending.

## 1. Statements

Let \(p\ge5\) be prime and \(n\ge p(2p-3)\) an integer with no prime divisor below \(p\). Define the normalized residual profiles to consist of at most \(p-1\) nonzero vectors per direction among the \(p\) lines outside a distinguished horizontal line of \(\mathbb F_p^2\). Signs may be normalized so the vectors are \(a(i,1)\), \(0\le i<p,\ 1\le a\le(p-1)/2\). For a profile \(U\) of length \(r\), define \(W(U,y)\), \(y\in\mathbb F_p\), by the width recurrence in Section 3.

**Finite width criterion \(\mathcal W_p\).** Every such profile of length \(r\ge2p-1\) satisfies \(W(U,y)\ge r-2p+2\) for every transverse residue \(y\).

**Reduction theorem.** If \(\mathcal W_p\) holds then every regular sequence of length \(pn+2p-3\) in \(C_p\oplus C_{pn}\) is an additive basis, and
\[
 c_0(C_p\oplus C_{pn})=pn+2p-3.
\]
Use the known lower bound in Gao–Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1, equation (1.1) / Conjecture 1.1. The proof below treats the kernel-divisible-by-\(p\) case as well.

**Theorem for \(p=7\).** Criterion \(\mathcal W_7\) is true. Consequently
\[
 \boxed{c_0(C_7\oplus C_{7n})=7n+11\qquad(n\ge77,\ \text{every prime divisor of }n\ge7).}
\]
This covers in particular the first mixed boundary \(n=77\) and first coprime composite boundary \(n=121\). The theorem only claims the displayed parameter range; it does not claim a new count for each parameter or assert the criterion for all primes.

## 2. General-prime structural reduction

We give the generalization of the \(p=5\) proof with all constants. Write \(G=C_p\oplus C_{pn}\), \(N=pn+2p-3\), \(K=pG\cong C_n\), \(V=G/K\cong\mathbb F_p^2\). Suppose a regular sequence \(S\) of length \(N\) is not an additive basis. The rank-two Davenport constant is \(pn+p-1\le N\), so zero is a nonempty subsequence sum. Its full subset sumset (including empty) is proper and aperiodic: a nonzero proper stabilizer of order \(h\) would have \(p\le h\le pn\), and by regularity and Kneser's theorem
\[
 |\Sigma_0(S)|\ge h(N-h+2)=h(pn+2p-1-h)>p^2n
\]
(the concave quadratic at both endpoints already exceeds the group order). All subsequence sumsets are therefore aperiodic. The excess \(e(U)=|\Sigma_0(U)|-|U|-1\) is nonnegative, monotone and superadditive on disjoint factors.

Let \(P_i\) be the terms projecting nontrivially onto projective line \(L_i\subset V\), \(H_i\) its inverse image of order \(pn\), and \(Z=S_K\), \(z=|Z|\). Put
\[
 k=(p-1)(p-2),\qquad t=2k+p-1=(p-1)(2p-3).
\]
Choose \(p^2-1\) nonkernel occurrences with at most \(p(p-1)\) from any line. Hall matching assigns them to \(p+1\) blocks \(T_i\) of \(p-1\) terms outside their corresponding \(H_i\): a set of occurrences from one line has at most \(p(p-1)\) eligible slots, while one meeting two lines has all slots as neighbors. The images of each \(\Sigma_0(T_i)\) cover \(G/H_i=C_p\) by Cauchy–Davenport. Assign the remaining terms to line factors \(U_i\), and assign the kernel terms arbitrarily. Then
\[
 |\Sigma_0(S)|\ge p\big(N-(p^2-1)+(p+1)+\textstyle\sum_i e(U_i)\big)-p
 =p^2n-pk+p\textstyle\sum_i e(U_i).
\]
Properness gives \(\sum e(U_i)\le k-1\).

This selection exists: regularity bounds \(z\le n-1\) and gives at least \(2p-2\) outside every line. The total nonkernel count is at least \((p-1)n+2p-2\). If a line has more than \(p(p-1)\) eligible occurrences, select \(p(p-1)\) there and \(p-1\) outside; otherwise select any \(p^2-1\). After deletion there remain at least \((p-1)(n-p+1)>(p+1)(p-2)\) nonkernel terms, so some factor contains \(p-1\) of them. Assign \(Z\) to this factor and choose such \(p-1\) terms \(Y\); their images cover \(H_i/K\). Hence \(e(ZY)\ge(p-1)z\), and the budget gives \(z\le p-3\).

For every line with \(a_i=|P_i|\ge t\), protect a short witness if \(e(P_iZ)\ge k\): the short-witness lemma proved in Section 3 of the [p=5 manuscript](block-extraction-width-agent100.md) produces at most \(2k\) protected terms with excess at least \(k\). It applies unchanged to all odd-order groups with aperiodic nonzero-term subset sums; its proof uses heterogeneous antipodal-class pairings and interval extension, not the particular prime. Outside the protected line at least \(2p-2\) eligible terms remain; outside every other line at least \(a_i-2k\ge p-1\) remain. The eligible total \(N-z-2k\ge p^2-1\) follows from \(n\ge p(2p-3)\ge3p\). Perform the same capped deletion, put \(Z\) on line \(i\), and contradict the budget. Thus \(e(P_iZ)\le k-1\). By the inverse part of that lemma, since \(a_i+z\ge t>2(k-1)+1\), this factor's sumset is a translate of a cyclic interval of length \(a_i+z+e+1<\operatorname{ord}(g)\). Its majority element \(g\) projects nontrivially, as the majority class has more than \(z\) terms.

We now choose a cyclic line with \(a\ge t\) and interval length \(m>pn/(p+2)\). If \(p\nmid n\), all the \(H_i\) are cyclic: the horizontal line has inverse image \(C_p\oplus C_n\), cyclic by coprimality, and the other inverse images project isomorphically to \(C_{pn}\). Choose the largest line, \(a\ge(pn+p)/(p+1)>t\) by the lower bound on \(n\); its interval length exceeds \(pn/(p+2)\). If \(p\mid n\), the horizontal inverse image has exponent \(n\). Its length \(h\le n-2\): for \(h\ge t\) use the preceding inverse argument, and for \(h<t\) use \(t-1\le n-2\). Among the \(p\) nonhorizontal cyclic lines choose a largest, of length \(a\ge((p-1)n+p+2)/p\ge t\) and again \(m>pn/(p+2)\). In a nonhorizontal line the nonzero second-coordinate projection modulo \(p\) means that \(g\) has the full \(p\)-part of the order \(pn\); in the coprime-kernel case its nonzero projection already implies this. Any proper order of \(g\) with this property is at most \(pn/(p+2)\), since every non-\(p\) prime factor is at least \(p+2\). This contradicts the interval length. Thus \(g\) generates the chosen cyclic inverse image \(H_0\), and
\[
 A=\Sigma_0(P_0Z)=u+[0,m-1]g,\quad
 m=a+z+e+1,\quad 0\le e\le k-1,\quad m\ge t+1.
\]

Partition each outside line into \(p\)-term blocks and a remainder of at most \(p-1\) terms. Return one block to the residual sequence \(C\) if its total residual length would be below \(p-1\) (the original outside length is at least \(2p-2\)). If \(q\) blocks remain, \(r=|C|\), we have
\[
 p-1\le r\le p(p-1),\qquad a+z+pq+r=N.
\]
If \(r>2p-2\) there was no returned block, so each residual direction has at most \(p-1\) terms. Its transverse subset sums cover \(G/H_0\) by Cauchy–Davenport.

Every \(p\)-term block has at least \(p+1\) sums (aperiodicity) with only \(p\) projected values in its line, so choose a pair of different sums with the same \(V\)-projection. The chosen pairs sum to a translate of \(T=\sum_B\{0,k_B\}\subset K\), \(k_B\ne0\).

When \(p\mid n\), let \(J\subset K\) be the unique order-\(p\) subgroup. For good blocks (at least \(p+1\) distinct sums modulo \(J\)), choose the pair to have different images modulo \(J\). For a bad block the projected sumset in \(G/J\) has exactly \(p\) points; all \(p\) terms remain nonzero and the line projection is full. One of the \(p\) additions must have zero growth; its nonzero term generates a period of the final \(p\)-point set. This set contains zero, hence equals a subgroup of order \(p\), containing all terms. For valuation \(v_p(n)=1\) there is one such subgroup above each line (the \(p\)-Sylow of \(G/J\) maps isomorphically to \(V\)). Its inverse image has order \(p^2\), so regularity permits at most \(p-1\) whole bad blocks per outside line. For \(v_p(n)\ge2\), order-\(p\) elements of \(G/J\cong C_p\oplus C_n\) all project into the horizontal line, whose length is at most \(n-2\). Writing \(q_g,q_b\) for good and bad counts, these bounds give \(q_b\le p(p-1)\) in the first case, and \(pq_b\le n-2\) in the second.

If the full stabilizer \(D\) of \(T\) has size at least \(p+2\), one coset of \(D\) gives shifts of \(A\) spaced by \(pn/|D|<m\), filling the cyclic coset and hence, using \(C\), the whole group. If nonzero with smaller order, \(D=J\) has order \(p\). Kneser's theorem gives \(|T/J|\ge q_g+1\). From \(m+pq=pn+2p-2+e-r\) we obtain
\[
 m+pq_g\ \ge\
 \begin{cases}
 pn-p^3+3p-2,&v_p(n)=1,\\
 (p-1)n+2p-r,&v_p(n)\ge2.
 \end{cases}
\]
Both bounds are at least \(n\): the first uses \(n\ge p^2+p-2\), implied by \(n\ge p(2p-3)\) and \(p\ge5\); the second follows from \(r\le p(p-1)\). In \(H_0/J\), of order \(n\), the shifts by \(T/J\) are at multiples of \(p\); their maximum cyclic gap is at most \(n-pq_g\le m\). The intervals fill the quotient, and \(J\)-periodicity fills \(H_0\). Again \(C\) gives all transverse residues, a contradiction.

Thus \(T\) is aperiodic, \(|T|\ge q+1\). The starts of the \(m\)-point intervals have cyclic gaps that are multiples of \(p\). Every gap is at most \(pn-pq=m+d\), where
\[
 d=pn-m-pq=r-2p+2-e\le k.
\]
If \(d\le0\), the intervals fill. If \(d>0\), two gaps larger than \(m\) would contribute at least \(2(m+1-p)\) to the excess of the gap sum over \(p|T|\), which is at most \(m+d-p\). This implies \(m+2-p\le d\), impossible since \(m\ge t+1>k+p-2\). Hence the complement, if nonempty, is a single interval of at most \(d\) points. A missing target forces its nonempty prescribed transverse fiber of \(\Sigma_0(C)\) into a translate of that interval (as in the \(p=5\) proof). Here \(d>0\) implies \(r\ge2p-1\), and all residual direction lengths are at most \(p-1\).

## 3. General width criterion and peeling

Choose quotient coordinates with \(\pi(g)=(1,0)\), and outside directions \((i,1)\). Sign-normalizing terms translates the subset sumset, so does not affect a bound uniform in all transverse residues. For a profile \(U\), let \(w_0(U,y)\) be the least cyclic diameter \(j\in[0,p-1]\) of an interval containing the horizontal fiber of its projected subset sums at \(y\), or \(-\infty\) for an empty fiber. Define \(W(U,y)\) recursively as the maximum of \(w_0(U,y)\) and \(W(U_1,y_1)+W(U_2,y_2)\) over nonempty proper multiset splits with \(1\le |U_1|\le \min(p-1,\lfloor |U|/2\rfloor)\), \(y_1+y_2=y\), and both fibers nonempty.

**Soundness:** if the actual lifted fiber is contained in an interval of \(\ell\le k=(p-1)(p-2)\) consecutive generator points, then \(W(U,y)\le\ell-1\). The base is the projection to horizontal residues. For a split, fixing a point in the opposite fiber embeds each summand in a translate of the same interval. Let their integer spans be \(s_1,s_2\). The endpoint sums have circular separation \(s_1+s_2\), since \(2(k-1)<pn/2\) by the bound on \(n\). Both endpoints lie in the total interval, hence \(s_1+s_2\le\ell-1\). Apply induction to the tighter summand intervals of lengths \(s_i+1\). Thus every term in the recurrence is bounded by \(\ell-1\).

If \(\mathcal W_p\) holds, the missing fiber above would give \(r-2p+2\le W\le d-1=r-2p+1-e\), impossible. This proves the reduction theorem including all period cases. Regularity passes to subsequences, so proving the critical length suffices for all larger lengths.

**Peeling lemma.** Call a subprofile \(B\) a paying block if \(1\le|B|\le p-1\) and some transverse residue has \(w_0(B,y)\ge|B|\). It suffices to check \(\mathcal W_p\) on profiles containing no paying block. Indeed use induction on \(r\). For \(r\in[p-1,2p-2]\), every transverse fiber is nonempty by Cauchy–Davenport and \(W\ge0\ge r-2p+2\). For \(r\ge2p-1\) and a paying block \(B\), its complement has length at least \(p\), and \(|B|\le\lfloor r/2\rfloor\). Choose a paying residue \(y_B\) and use induction for the complement at \(y-y_B\); the recurrence gives \(W(U,y)\ge |B|+(r-|B|-2p+2)=r-2p+2\). For profiles without a paying block use the finite certificate. Note that block-freeness is hereditary under deleting terms. This makes an exact small-state census possible even when the complete profile count is enormous.

## 4. Exact \(p=7\) certificate

There are 21 normalized types \(a(i,1)\) with \(1\le a\le3,\ 0\le i<7\); each line's total multiplicity is at most six. The unrestricted number of profiles is \(84^7\). A direct exhaustive DP would be unnecessarily large. We instead enumerate exactly the profiles with no paying block.

**First enumeration (hereditary breadth-first construction).** [Standalone C++17 checker](../sims/olson_p7_peel_bfs100.cpp) stores each profile as 21 three-bit multiplicities, exactly fitting in 63 bits. Its subset sums are a 49-bit mask. Start with the empty profile. From each accepted profile of length \(r-1\), add one term of any type, respecting the line cap, and deduplicate. A candidate is rejected if any immediate predecessor is absent from the accepted states; this is precisely the obstruction that it contains a proper paying subprofile. If all predecessors are accepted, every proper subprofile is paying-block-free. At lengths at most six, also reject if its own maximum base width is at least its length. At larger lengths it cannot itself be a paying block. These tests are exhaustive by induction, including every paying-block-free capped profile. Compute the exact width recurrence over all splits with smaller factor at most six for each accepted profile; all smaller subprofiles are accepted and already processed. All coordinate additions and cyclic intervals are explicit small integer operations.

**Second enumeration (support graph and forbidden multiset list).** [Separate checker](../sims/olson_p7_peel_support100.cpp) independently enumerates all paying-block-free profiles without the hereditary BFS. If two terms have the same normalized scalar \(a\) and horizontal coordinates nonadjacent on the 7-cycle, their singleton sums at transverse residue \(a\) have cyclic diameter at least two: this is a paying pair. Thus in a block-free profile each of three scalar classes uses either no direction, a single direction, or two with \(a(i-j)=\pm1\bmod7\). There are \(1+7+7=15\) support choices for each scalar, \(15^3=3375\) in total. Independently enumerate paying blocks of sizes 2..6 by nondecreasing type lists, stopping descent once a paying block has been found (all descendants already contain one). If a recorded paying subprofile divides a new paying profile, recording the latter is unnecessary. The resulting 12,473 forbidden multiset list entries need not be inclusion-minimal; their upward closure is exactly the paying-block obstruction. For each of the 3375 supports enumerate all positive multiplicities respecting the line cap, rejecting as soon as a forbidden block is contained; each distinct profile has a unique support. Evaluate the width recurrence in increasing total length. This gives a different coverage algorithm and exactly the same state counts and minima.

The complete outputs agree as follows. The sentinel \(-100\) denotes an empty transverse fiber.

| Length \(r\) | Paying-block-free profiles | Minimum \(W\) over all such profiles and all transverse residues |
|---:|---:|---:|
|0|1|−100|
|1|21|−100|
|2|189|−100|
|3|812|−100|
|4|2121|−100|
|5|4368|−100|
|6|7917|0|
|7|12894|0|
|8|18270|1|
|9|22232|2|
|10|24066|3|
|11|24570|4|
|12|23156|6|
|13|19194|6|
|14|13461|7|
|15|8960|8|
|16|5880|9|
|17|3213|10|
|18|1169|12|
|19|0|—|

Total 192,494 profiles, including 51,877 of length at least 13. Once the length-19 layer is empty, every larger layer is empty by heredity. For all lengths 13..18 the reported minima exceed or equal \(r-12\). Every other capped profile is handled by the peeling lemma, proving \(\mathcal W_7\). Both checkers assert the full table and the bound, and passed locally with C++17, -O3, -Wall, -Wextra, -Werror.

## 5. Evidence and limits

The [Lean arithmetic supplement](../sims/OlsonP7Arithmetic100.lean) checks ten named p=7 declarations under Lean 4.36.0-rc2 with --trust=0 and warningAsError; it does not formalize the group or large finite enumeration. Reproduction commands:
~~~sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror olson_p7_peel_bfs100.cpp -o /tmp/p7bfs && /tmp/p7bfs
g++ -std=c++17 -O3 -Wall -Wextra -Werror olson_p7_peel_support100.cpp -o /tmp/p7support && /tmp/p7support
lean --trust=0 -DwarningAsError=true OlsonP7Arithmetic100.lean
~~~
The decisive new mechanism is the paying-block hereditary reduction: it replaces \(84^7\) normalized profiles by 192,494 exact states. The proof is complete subject to the known source lower bound and classical theorems, but author-level, not independently verified. The general width criterion for larger primes remains a concrete mathematical/finite target; one should not extrapolate it from p=5 and p=7 alone.
