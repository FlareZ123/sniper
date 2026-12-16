# Terminal closure of the rank-nine mixed difference-cover frontier

**Status:** Complete proof of the final length-60 branch, building on the cited author-level reductions. Together the chain gives the candidate exact companion theorem \(\mu(\mathbb F_2^9)=48\). Full independent review of the dependency chain remains pending; this is not a new original-question count.

## 1. Precise hypotheses and result

Use the normalization and hypotheses of [the length-60 nine-profile reduction](rank-nine-length60-nine-profiles-agent90.md), immutable checkpoint 418c51e93a0ec99124a4257254bdb66e1421d28d, blob 74054a25a0714beb447e501e3d1e6143e0bc83c7. In particular \(|A|=25,|B|=22\), \(G=\mathbb F_2^9\), \(A+B=G\), \(\operatorname{XOR}(A)=0\), \(s=\operatorname{XOR}(B)\ne0\), \(A\cap(A+s)=\varnothing\); \(E=1_A*1_B-1\) has positive-level histogram \((19,1,3,2)\), \(E(0)=4\), \(0\in B\setminus A\). Let \(H=s^\perp\), identify its complementary character slice with the dual of an eight-dimensional complement \(K\) of \(\langle s\rangle\), and set \(u=\widehat{1_A},v=\widehat{1_B}\),
\[
 g=(u-1)v/16\quad(\chi\notin H),\qquad f(x)=E(x)-1_B(x)-E(x+s)+1_B(x+s)\quad(x\in K).
\]
The unnormalized Walsh transforms satisfy \(\widehat g=16f,\widehat f=16g\), and \(g,f\) are integer-valued. The nine remaining scalar profiles give:
- three cases with 28 coefficients of magnitude 1, no other nonzero coefficients;
- six cases with \((a,b)=(28,2),(32,1),(36,0)\), where \(a\) counts coefficients of magnitude 1 and \(b\) those of magnitude 2. In these six cases \(G_2=\sum g^2=36\).

We exclude all nine. We use only exact finite arithmetic, quadratic Boolean functions, and Walsh transforms; there is no search over realizations and no LP oracle.

## 2. Two elementary Boolean-function facts

For an integer function \(h\) on \(\mathbb F_2^m\) with all unnormalized Walsh coefficients divisible by \(2^k\), \(1\le k\le m\), its parity function is a multilinear Boolean polynomial of degree at most \(m-k\). Indeed the total sum is divisible by \(2^k\) and each negative-hyperplane sum by \(2^{k-1}\). The sum over an intersection of \(j\le k-1\) coordinate-one hyperplanes is divisible by \(2^{k-j}\): multiply the intersection indicator by \(2^{j-1}\) and use the signed inclusion-exclusion identity in indicators of nonzero XORs of the \(j\) bits. Consequently the parity function is orthogonal modulo 2 to every coordinate monomial of degree at most \(k-1\). For any monomial index \(I\) of size at least \(m-k+1\), pair against the complementary coordinate product; this sum equals the sum of coefficients of all monomials containing \(I\). Descending induction forces each such coefficient to vanish.

A nonzero Boolean polynomial of degree at most \(r\) on \(m\) variables has weight at least \(D=2^{m-r}\) for \(0\le r\le m\). Moreover a minimum-weight support is an affine \((m-r)\)-flat. Here is an elementary proof. The minimum follows by induction in the two slices of any coordinate, factoring the nonzero slice if the other vanishes. For the equality statement, if the support lies in an affine hyperplane, change coordinates to that hyperplane and factor the vanished slice; apply induction to degree at most \(r-1\) in \(m-1\) variables. Otherwise the support meets both slices of every nonzero linear functional, each slice then having at least \(D/2\) points. Equality of the total to \(D\) forces every such slice to have exactly \(D/2\) points; all nonprincipal Walsh coefficients of its indicator vanish. Hence the indicator is constant, giving full support. The cases \(r=0\) and \(r=m\) are immediate. In particular a nonzero quadratic on four variables has weight at least four, weight divisible by two, and weight four only on an affine plane.

## 3. Odd spectrum is an intersection of quadratic supports

On the off slice write \(P=(u-1)/4\), \(Q=v/4\). The number \(n_A\) of negative character evaluations in \(A\) is even and \(n_B\) in \(B\) is odd, by the XOR conditions. Hence \(P=6-n_A/2\), \(Q=(11-n_B)/2\) are integers, with
\[
 P\bmod2=\binom{n_A}{2}\bmod2,\qquad
 Q\bmod2=1+\binom{n_B}{2}\bmod2 .
\]
Each negative-evaluation bit is affine linear in the eight off-slice coordinates. Thus \(g=PQ\) has odd support \(S=\{q_A=q_B=1\}\) for two Boolean quadratics \(q_A,q_B\), with \(|S|=a\in\{28,32,36\}\).

Write the bias of a quadratic \(q\) as \(\beta(q)=\sum_x(-1)^{q(x)}\). Its alternating polar form has even rank \(r\): successively split nonzero symplectic pairs. If \(q\) varies nontrivially on the radical, pair along a radical direction to obtain bias zero. Otherwise \(q\) factors through a nondegenerate \(r\)-dimensional quotient; expanding the square of the signed sum by differences and using the orthogonality of nontrivial linear characters gives squared quotient bias \(2^r\). The full bias is then \(\pm2^{8-r/2}\). In particular nonconstant biases are \(0,\pm16,\pm32,\pm64,\pm128\). None of \(q_A,q_B,q_A+q_B\) can be constant: the intersection would be empty or a single quadratic support, whose positive weight is at least 64 (including the constant case). Set \(A_0=\beta(q_A), B_0=\beta(q_B), C_0=\beta(q_A+q_B)\). Then
\[
 A_0+B_0-C_0=256-4a.
\]

For \(a=28\), the exact nine-value bias table (take \(A_0\ge B_0\)) says either \(A_0=128\), \(B_0=128\), or \(C_0=-128\), or one of \((64,16,-64),(64,64,-16)\) occurs. The latter two are impossible. In each, two rank-four polar forms have a rank-eight sum, so their four-dimensional radicals are complementary (a common radical vector would be in the radical of the sum). Both quadratic functions have nonzero bias and factor through their respective radical quotients; with the complementary decomposition their sum bias is the product of their biases divided by 256. In the first exceptional triple use \(q_A,q_A+q_B\), forcing \(B_0=-16\); in the second use \(q_A,q_B\), forcing \(C_0=16\).

For \(a=32,36\), the exact table says either the same rank-two bias condition occurs, or \(A_0=64\), \(B_0=64\), or \(C_0=-64\). Both tables are proved by kernel evaluation of the finite nine-value domains in the accompanying Lean file. The rank-two condition puts \(S\) in an affine six-flat: a positive rank-two bias 128 has one-point one-locus on its two-dimensional quotient, while negative bias -128 has one-point zero-locus. In the latter case \(S\subseteq\{q_A+q_B=0\}\).

## 4. Six-flat case: periodicity contradicts energy parity

Translate the frequency coordinates so the six-flat becomes a linear subspace \(L\); this only modulates the physical transform by a sign and preserves all required integrality and energy. For \(t\in L^\perp\), \(\widehat g(x+t)-\widehat g(x)\) receives contributions only from the at most two nonzero even coefficients outside \(L\). Each has magnitude two, so the difference has absolute value at most eight. It is also divisible by 16, hence zero. Thus \(f=\widehat g/16\) is periodic along \(L^\perp\) and descends to an integer function \(h\) on a six-dimensional complement. Parseval gives
\[
 \sum h^2=\tfrac14\sum f^2=\tfrac14\sum g^2\in\{7,9\}.
\]
But \(\widehat f\) is divisible by 16, so by Section 2 the parity of \(f\) has degree at most four, even after the harmless sign modulation. Restricting to the six-dimensional complement gives even weight (sum every degree-at-most-four monomial modulo 2). Thus \(\sum h^2\) is even, a contradiction. This excludes every weight-28 profile and any remaining weight-32 or weight-36 profile satisfying the rank-two bias condition.

## 5. Rank-four restriction: two-stage four-dimensional Walsh transform

It remains to consider \(a=32\) or \(36\), \(G_2=36\), \(b\le1\), and the rank-four bias condition. Choose frequency coordinates \(x,y\in\mathbb F_2^4\) where \(y\) runs through the radical of the restrictive quadratic. Its appropriate support (one-locus for bias 64, zero-locus for bias -64) is \(U\times\mathbb F_2^4\) for a six-point set \(U\) in the \(x\)-quotient. There is no affine plane in \(U\): for any nonzero translation \(t\) the quadratic derivative on the nondegenerate quotient is nonconstant affine, so the disagreement set has size eight, and \(|U\cap(U+t)|=(6+6-8)/2=2\). An affine plane would give at least four points in this intersection for a nonzero plane direction.

For each \(x\in U\), the fiber of \(S\) is the one-locus of a quadratic in \(y\): if \(q_A\) or \(q_B\) is restrictive, use the other function, and if their sum is restrictive, they agree on the fiber. Its weight is even, also when constant. Outside \(U\) the odd support is empty.

Define \(h_x(\eta)=\sum_y g(x,y)(-1)^{\eta\cdot y}\) for \(\eta\in\mathbb F_2^4\). Each \(h_x(\eta)\) is even by the even fiber parity. For fixed \(\eta\), the Walsh transform in \(x\) of \(h_x(\eta)/2\) is divisible by eight because the full transform is \(16f\). Its parity function on the four-dimensional \(x\)-space has degree at most one by Section 2. It is supported on at most seven \(x\)'s (six rows of \(U\), plus at most one even nonzero coefficient outside). A nonzero affine Boolean function has weight at least eight, so the parity function vanishes. All \(h_x(\eta)\) are divisible by four. A lone magnitude-two coefficient outside \(U\) would give \(h_x(\eta)=\pm2\) in that row, impossible. Hence all \(g\) and \(h\) are supported in the six rows of \(U\).

Put \(k(x,\eta)=h_x(\eta)/4\), integer-valued. Each column has Walsh transform \(4f(\cdot,\eta)\), so its parity has degree at most two. It is contained in \(U\); the only possible nonzero weight is six, since weights are even, minimum four, and weight-four support must be an affine plane. Thus each column is either even throughout or odd at all six rows. Let \(V\) be the set of column indices of the latter kind. For each fixed \(x\in U\), the transform of \(k(x,\cdot)\) is \(4g(x,\cdot)\). Its parity has degree at most two and is supported exactly in \(V\), so if \(V\ne\varnothing\) then \(|V|\ge4\).

Partial Parseval yields \(\sum_{x,\eta}k(x,\eta)^2=\sum g^2=36\). If a column is entirely even, write its values as \(2j_x\); the sum of the values is divisible by four, so \(\sum j_x\) is even and its squared energy is divisible by eight. An odd column has exactly six odd values and no outside values, hence energy congruent to six modulo eight and at least six. Therefore
\[
 36\equiv6|V|\pmod8,\qquad 6|V|\le36,\qquad |V|=0\ \text{or}\ |V|\ge4.
\]
It follows \(|V|=6\). Energy equality now forces \(k=\pm1\) on \(U\times V\) and zero elsewhere. Every nonzero column of \(f\), obtained as the normalized Walsh transform of the corresponding \(k\)-column, is integral and has squared energy six. Its own Walsh transform in that coordinate is \(4k\), so its parity is a quadratic. A magnitude-two entry would leave at most two odd entries, and since total energy is six would leave exactly two odd entries. This contradicts the minimum weight four. A magnitude at least three is also impossible. Thus \(|f|\le1\) everywhere.

## 6. Final contradiction

The quotient-pair inequality in the preceding nine-profile proof applies whenever \(|f|\le1\), not merely when that bound follows directly from \(G_1<32\). It implies \(3n_3+12n_4+5n_6\le96\). Every one of the six energy-36 profiles has \(n_6=6\) and \((n_3,n_4)=(22,2),(26,1),(30,0)\), giving exactly 120 instead. Contradiction. Together with Section 4 this eliminates all nine profiles and hence the final length-60 branch.

## 7. Exact companion theorem and dependency status

The upper bound 48 is immediate from complementary linear subspaces of dimensions 4 and 5, of sizes 16 and 32. The prior [split-character obstruction](binary-near-cover-agent90.md) excludes size at most 46. The A93 full-span and aperiodicity reductions, Director quotient rounding and affine-flat caps, A4 pair and multiplicity-peak exclusions and refined lower-frontier enumeration, A141 strict Walsh, signed-defect and length-44/60 pair reductions, and [the nine-profile reduction](rank-nine-length60-nine-profiles-agent90.md) exclude all size-47 cases except the nine scalar types above. The proof here excludes those types. Thus the assembled chain proves the **candidate exact companion theorem**
\[
 \boxed{\mu(\mathbb F_2^9)=48>46=\nu(512)}.
\]
Each referenced upstream lemma retains its own review status. In particular this closes the final branch rather than independently certifying every earlier finite certificate. The original universal-equality question was already internally verified; do not increment its count or describe this companion as independently verified yet. Request independent audits of the entire chain and local novelty. The present argument is self-contained relative to the explicit nine-type and pair-inequality hypotheses.

## Reproduction

[RankNineTerminal90.lean](../sims/RankNineTerminal90.lean) checks both finite bias tables, six-column arithmetic, the norm-six obstruction and final pair arithmetic. Strict replay with Lean 4.36.0-rc2: all five declarations pass; first two axiom-free, last three only propext and Quot.sound. The Walsh/Boolean arguments are analytic, not claimed end-to-end formalized. The predecessor exact profile census is reproduced by [rank9_pair90.py](../sims/rank9_pair90.py).
