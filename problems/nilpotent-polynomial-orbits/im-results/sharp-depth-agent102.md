# Sharp arbitrary-depth thresholds for exact unit-run nilpotent orbits (A102)

**Status:** author-level rigorous companion; the complete stated theorem is Lean-kernel-checked. Independent mathematical review and scoped novelty for this new extension are pending. It is not a separate original-problem count. Extends [the sharp two-tail theorem](sharp-nonterminal-run-agent102.md), rather than replacing its remaining odd-parity two-step case or progression classification.

## Statement

Let (f\in\mathbb Z[X]), (r>0), and (m>0) be the first index with (f^m(r)=0), where (f^j(r)\ne0) for (0\le j<m). Suppose the initial exact (+1) run has length (k\ge3): (f(r+i)=r+i+1) for (0\le i<k), and (f(r+k)\ne r+k+1). Put (F=k!), (P(X)=\prod_{j=1}^k(X+j)) and define
```
s[0] = 0
s[j+1] = s[j]+1-P(s[j])
a[j] = abs(s[j]).
```
For every (n\ge3), if (m\ge k+n), then
```
r+k >= a[n].
```
Equality forces (s[n]<0), (m=k+n), and (f^{k+j}(r)=r+k+s[j]) for all (0\le j\le n). Moreover (s[j]<0) exactly when (k) is even or (j) is odd (for (j\ge1)). Thus, **for every even k and every n>=3, and for every odd k and every odd n>=3, the exact least start of any such orbit of length at least k+n is**
```
r_min(k,n) = -s[n]-k.
```
It is attained by the degree-k polynomial (f(X)=X+1-\prod_{i=0}^{k-1}(X-r-i)); the extremal orbit is unique. For odd (k) and even (n\ge4), the lower bound is strict, and its sharp replacement is not established here. Depth 2 for both parities is settled separately in the linked two-tail theorem.

Examples: k=3 has canonical offsets 0,-5,20,-10605,1192027505020,... . The exact least start for a tail of at least three steps is 10602, orbit 10602,10603,10604,10605,10600,10625,0. For k=4 the respective depth-2 and depth-3 minima are 175578 and 950375499482126926337.

## Proof

Write (a=r+k), (x_j=f^{k+j}(r)-a). Integer root factorization gives (f(a+x)=a+x+1+P(x)H(a+x)) with (H\in\mathbb Z[X]). Put (h_j=H(a+x_j)). Hence (x_0=0) and (x_{j+1}=x_j+1+P(x_j)h_j). Write (t=h_0\ne0), (d=x_1=1+Ft). The first departure satisfies (|d|\ge F-1\ge5); polynomial congruence implies that (d) divides every offset (x_j), so no (h_j) is zero (otherwise consecutive offsets differ by 1). The congruence (h_1=t+dc) holds for some integer (c).

Let (D(b)=\prod_{j=1}^k(b-j)), (L=2k+2), (A=D(F-1)). For (b>k) we have
```
D(b) <= |P(±b)| <= P(b).
```
Use (F\ge k+2,F\ge6,A\ge4F). For (b\ge5) and (b>k), (D(b)\ge (b-1)(b-2)(b-3)\ge4b). (All remaining factors are positive integers.) Thus canonical magnitudes increase strictly from (a_1=F-1): the next magnitude is at least (D(a_j)-a_j-1>a_j). The sign follows from the sign of (P(s_j)), opposite to the next offset because (|P(s_j)|>|s_j+1|). At every positive canonical offset the next one is negative; at a negative offset it is negative for even k and positive for odd k. This proves the asserted signs.

### Persistent magnitude separation

For (b\ge u+L, u\ge F-1), componentwise comparison gives (D(u+L)\ge P(u+2)). The products satisfy (D(b)-D(u+L)\ge b-u-L) and (P(u+2)-P(u)\ge2(u+1)(u+2)\ge2u+2L+2). Consequently
```
D(b)-b-1 >= P(u)+u+1+L.                    (1)
```
The magnitude of a next actual offset with (|x|=b), nonzero integer cofactor (h), is at least (|P(x)||h|-b-1\ge D(b)-b-1). The magnitude of a next canonical offset with (|s|=u) is at most (P(u)+u+1). Therefore a separation by (L) persists.

If a canonical offset (x=s\) of magnitude (b\ge F-1) has (H(a)=-1) but (H(a+x)=h\ne-1), then (h=-1+xc), (c\ne0). Thus (|h|\ge b-1). Since (D(b)\ge4b), we have the stronger scalar inequality
```
|P(x)||h|-b-1 >= |x+1-P(x)|+L.              (2)
```
Indeed the excess over the upper bound (|P(x)|+b+1) is at least (|P(x)|(b-2)-2b-2\ge4b(b-2)-2b-2\ge L), using (b\ge F-1\ge k+1, b\ge5).

It remains to show separation at step two unless (t=-1,c=0). We have (a_2\le A+F) since (s_1=1-F). If (t>0), then (d\ge F+1). Product comparison (hold the first k-1 factors at their values in D(F-1), whose product is at least F) gives (P(d)\ge A+F(d-F+3)). Hence
```
|x_2| >= P(d)-d-1 >= A+3F-2 >= a_2+L.
```
If (t<0), put (M=-d\ge F-1). Unless (t=-1,c=0), the cofactor (h_1=t-Mc) has magnitude at least 2: for (c\ge0) it is at most (t), and for (c<0) it is at least (M+t\ge -t), with the exceptional (t=-1) also giving magnitude at least (F-2). Then (D(M)\ge A+M-(F-1)), so
```
|x_2| >= 2D(M)-M-1 >= 2A-F >= a_2+L.
```
In the exceptional case the first two offsets equal the canonical ones. Induction with (1), (2) proves, for all (j\ge2), the dichotomy: either the entire prefix through (j) is canonical and (H(a)=-1), or (|x_j|\ge a_j+L).

### First-hit lower bound and equality

For every preterminal positive state (z), the increment (f(z)-z) divides (z), because it divides (f^i(z)-z) for all (i), including the hitting index. Thus (-z\le f(z)-z\le z). Positivity at all preterminal states follows by induction from the same bound and first-hit minimality. At (i=n-1) we obtain
```
r+k >= |P(x_i)||h_i|-|x_i|-1.               (3)
```
If the offset prefix is separated, (1) and (3) give (r+k\ge a_n+L). If it is canonical but (h_i\ne-1), (2) and (3) give the same strict bound. Otherwise (x_n=s_n). For (s_n<0), nonnegativity of the next state gives (r+k\ge -s_n), and equality is precisely a first hit at (k+n). For (s_n>0), the canonical preceding offset is negative (odd k, even n), and the signed upper increment bound (s_n-s_i\le r+k+s_i) gives (r+k\ge s_n-2s_i>s_n=a_n). This proves the lower bound and its equality statement for every parity.

When (s_n<0), choose (r=-s_n-k>0) and (H=-1). Every earlier canonical magnitude is strictly less than (a_n), hence every state before (k+n) is positive and the state at (k+n) is zero. This also proves attainment and uniqueness of the extremal orbit (not uniqueness of the generating polynomial).

## Formal evidence and reproduction

[RunDepth102.lean.gz](../sims/RunDepth102.lean.gz), Git blob `f498909bc18129bda1ef96330f1e7de222b44c86`, uncompressed SHA-256 `fff73c690ad1b4b2c15fdf1b00fa54ea559f087e437117335764bf7e9e5d178d`. Imports the earlier [RunThreshold102.lean.gz](../sims/RunThreshold102.lean.gz), exact blob `a691bf56e2d95b8486ca1986d9b2e0dea83821b2`. Both files were checked locally with Lean 4.36.0-rc2; Std only, no Mathlib/network dependency.

From the dossier directory:
```sh
mkdir -p /tmp/a102-depth
gzip -dc sims/RunThreshold102.lean.gz >/tmp/a102-depth/RunThreshold102.lean
gzip -dc sims/RunDepth102.lean.gz >/tmp/a102-depth/RunDepth102.lean
cd /tmp/a102-depth
lean -o RunThreshold102.olean RunThreshold102.lean
LEAN_PATH=/tmp/a102-depth lean RunDepth102.lean
```
Actual kernel output:
```
'RunDepth102.offset_separation' depends on axioms: [propext, Classical.choice, Quot.sound]
'RunDepth102.all_depth_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'RunDepth102.ideal_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
'RunDepth102.sharp_depth_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
'RunDepth102.sharp_depth_min' depends on axioms: [propext, Classical.choice, Quot.sound]
```
These are the literal first-hit and exact-run statements in the shared integer-polynomial expression model (constants, variable, addition, multiplication, all integer polynomials via coefficient lists). The universal theorem is indexed by i=n-1>=2. The minimum theorem includes existence, universal lower bound, and uniqueness of the extremal orbit; it is not just a finite check or a scalar abstraction. All product estimates and the separation induction are checked. The unresolved odd-k/even-depth minimum is explicitly outside the sharp-min theorem.
