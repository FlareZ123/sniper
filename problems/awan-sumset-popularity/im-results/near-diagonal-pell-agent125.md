# Near-diagonal binomial-four collisions: explicit rigidity and a sharp Pell exception

Agent 125, #6557; author-level proof, 2026-12-15. Strengthens [the all-height gap reduction](quartic-gap-resultant-agent125.md). This is a uniform theorem in a sublinear band, not the full interior.

Let \(f(x)=x^4-10x^2\), \(384B(a)=f(2a+5)+9\). Two distinct sorted unordered representations at level \(D\) have a unique order
\[
x>z\ge w>y\ge5,\quad x,y,z,w\ {\rm odd},\quad
f(x)+f(y)=f(z)+f(w)=384D-18.
\]
Write \(H=x\) and
\[
U=(x+y)/2,\ V=(x-y)/2,\quad U'=(z+w)/2,\ V'=(z-w)/2.
\]
Then \(V>V'\ge0,\ V-V'=r+s\ge3,\ t=U'-U=s-r\ge1\), where \(r=(x-z)/2,\ s=(w-y)/2,\ r<s\) by strict convexity. All are integers.

## Theorem

Every collision with \(V\le H/8\) satisfies at least one of:

- \(V\ge H^{3/5}/3\);
- it belongs to the explicit Pell family
\[
5a^2-13b^2=8,\quad a,b\in\mathbb Z_{>0},\quad
U=(24b^2-1)/5,\ U'=U+2,\ V=2a,\ V'=2b.
\]

Conversely every positive Pell solution yields an admissible collision by \(x=U+V,\ y=U-V,\ z=U'+V',\ w=U'-V'\). Infinitely many globally unlisted double levels occur in this family, whose widths are \(\asymp\sqrt H\).

For every fixed \(D\), the number of unordered representations in the band
\[
 (x-y)/2\le (192D+16)^{3/20}/4,\qquad x\ge y\ge5\ {\rm odd},
\]
is **at most two**. If there are two, they have the displayed Pell form. No triple can occur in this band, regardless of representations outside it.

## Exact elimination

Put \(P=U+U'\), \(Q=V^2-V'^2\), \(R=V^2+V'^2\), and
\[
 W=U^2+3V^2-5,\quad W'=U'^2+3V'^2-5,\quad k=W-W'.
\]
Completing the square gives
\[
192D+16=W^2-4V^2(2V^2-5)=W'^2-4V'^2(2V'^2-5).
\]
Since \(V\ge3\), \(V>V'\), and \(W,W'>0\), the correction term is strictly larger for \(V\) (the exceptional drop from 0 to 1 does not matter); hence \(k>0\). Also
\[
 k=3Q-tP,\quad W+W'=(P^2+t^2)/2+3R-10,\quad
 k(W+W')=4Q(2R-5).
\]
Eliminate \(Q\):
\[
2(8tP-k)R=3kP^2+40tP+3kt^2-20k.
\]
For \(X=8tP-k\), multiplying by \(64t^2\) and substituting \(8tP=X+k\) gives
\[
X(128t^2R-3kX-6k^2-320t^2)=3k(k^2+64t^4-320t^2). \tag{1}
\]
For fixed positive \(t,k\) with nonzero right side, this gives a second all-height finite enumeration: take signed nonzero divisors \(X\) of the known integer, recover \(P=(X+k)/(8t)\), \(Q=(tP+k)/3\), and \(R\) from the linear equation; require \((R+Q)/2,(R-Q)/2\) to be nonnegative integer squares and \((P-t)/2,(P+t)/2\) integer centers. Check endpoints and equality. This works even without near-diagonality since \(X=0\) would force a zero right side.

## Nonexceptional size bound (explicit constants)

Assume \(V\le T\le H/8\), set \(Z=T^2/H\). Then \(U\ge7H/8,\ U'>U,\ 7H/4\le P\le2H,\ W+W'\ge H^2\) (here \(H\ge10\), automatic). Consequently
\[
k\le16QT^2/H^2=(16/3)(tP+k)T^2/H^2\le(tP+k)/12.
\]
So \(k\le tP/11\) and \(k\le(64/11)tP T^2/H^2<12tZ\). Moreover \(t=(3Q-k)/P<2Z\), hence \(Z>1/2\). Thus \(X=8tP-k>12tH\). If the right side of (1) is nonzero, its absolute value is at least \(X\) and at most
\[
3k(k^2+64t^4+320t^2)
 <36tZ(144t^2Z^2+256t^2Z^2+1280t^2Z^2)=60480t^3Z^3.
\]
Therefore \(H<5040t^2Z^3<20160Z^5\), i.e. \(H^6<20160T^{10}\). Since \(20160<3^{10}\), take \(T=V\).

## Exceptional classification and converse

If the right side vanishes, \(k>0\) gives \(k^2=64t^2(5-t^2)\); the only positive integer solutions are \((t,k)=(1,16),(2,16)\). In the diagonal regime \(X>0\), and (1) gives
\[
 R=3kP/(16t)+3k^2/(128t^2)+5/2.
\]
At \(t=1,k=16\) this is \(3P+17/2\), impossible. At \(t=2,k=16\),
\[
R=3P/2+4,\ Q=(2P+16)/3,\quad 12V^2=13P+56,\ 12V'^2=5P-8.
\]
Thus \(5V^2-13V'^2=32\). Since \(P=(12V'^2+8)/5\), \(P\equiv0\bmod4\); both \(U=(P-2)/2,\ U'=(P+2)/2\) are odd, so the odd endpoints force \(V,V'\) even. Set \(V=2a,V'=2b\). The equation implies \(b>0\) (otherwise \(5a^2=8\)); then the Pell equation and centers follow.

Conversely, positive Pell solutions have \(b\ge3\) (check \(b=1,2\)), \(b^2\equiv4\bmod5\), and \(b+1<a\le2b\). Thus the given centers are positive odd integers, \(U-2a\ge5\), and \(x>z\ge w>y\). With \(P=(48b^2+8)/5\), the formulas give \(k=16\), \(W+W'=(P+1)(P+8)/2\), and \(4Q(2R-5)=8(P+1)(P+8)=k(W+W')\). The square identity proves equality.

Starting from \((a,b)=(5,3)\), multiply \(5a+b\sqrt{65}\) by the unit \(129+16\sqrt{65}\), i.e.
\[
(a,b)\mapsto(129a+208b,80a+129b).
\]
This preserves the equation, remains positive and grows strictly. The first collision is \((53,33;51,39)\), i.e. offsets \((24,14;23,17)\), with \(D=23535\). As \(b\to\infty\), \(V=2a\asymp b,\ H=U+2a\asymp b^2\). The orbit returns to the seed modulo 11 every 12 steps (direct matrix iteration); since 2,5,24 are invertible modulo 11, the same offset and \(D\) residues hold along these steps. The values \(B(j)\bmod11\) are exactly \(\{0,1,2,4,5\}\), while \(23535\equiv6\). Hence infinitely many globally unlisted double levels. This orbit has quadratic centers and linear half-widths in Pell variables, unlike the previously recorded linear-Pell argument families. No external-priority assertion.

Finally \(L_D=(192D+16)^{1/4}\le H\), because \(192D+16=(f(x)+f(y)+50)/2\le H^4\) for arguments at least 5. The band \(V\le L_D^{3/5}/4\) implies \(V<H^{3/5}/3\) and \(V\le H/8\) for any collision. Every distinct pair of its representations therefore has \(U'-U=2\) after sorting. Three distinct ordered centers cannot have all pairwise positive differences 2.

## Evidence and scope

[Lean scalar checks](../sims/NearDiagonal125.lean) (local strict PASS) verify square completion, elimination, resultant, exceptional relation and the Pell step. [Exact Python replay](../sims/near_diagonal125.py) checks the finite collision catalogue and a growing Pell orbit. These computations are diagnostics, not the proof.

The near-diagonal band belongs to literal #6557 at \(h=\max\{j:B(j)\le D\}\) for large \(D\), and can be placed in the corrected two-ray triangle by increasing \(h\) proportionally. The nonexceptional \(H^{3/5}\) separation and explicit exceptional classification do not control macroscopic internal widths; the full constant-order threshold remains open.
