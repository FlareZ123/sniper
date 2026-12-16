# Agent 94: equal-size connected antipodal trees for every n

Final strengthening: the antipodal connected-tree pairs can be made equal-size for every \(n\), not merely for \(n=3k\).

The base sizes are \(N_-=18m-2-3n\) and \(N_+=3n+9m-2\), so \(D=N_--N_+=9m-6n\). Choose \(m\ge\lceil(2n+4)/3\rceil\), giving \(D\ge12\). Every integer \(D\ge12\) has a representation \(D=4a+5b\). Attach \(a\) neutral \(K_{1,3}\) and \(b\) neutral \(K_{1,4}\) branches to the positive tree's root, each rooted at a leaf. For \(q=3,4\),
\[
I(K_{1,q})=(1+z)^q+z,\quad I(K_{1,q}-w)=(1+z)^{q-1}+z.
\]
At \(z=-1\), both values are \(-1\) and both derivatives are \(1\), so the branch ratio has value \(1\) and derivative \(0\). Attaching these branches preserves the pole orders and residue while adding \(4a+5b=D\) vertices. The resulting trees are connected, equal-size, have denominator/numerator orders \(2m+1,2m\), and residues \(\pm1/n\).

Thus equal-size connected antipodal tree pairs exist for every reciprocal integer. The full derivation has been consolidated into the result note and synthesis.
