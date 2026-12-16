# Exact binary double-class resonance (A81)

Status: author-level analytic companion to Lehtonen P7.4; independent review and external priority pending. No new original count.

## Statement

Let a,b>=2 be distinct, s>=1, and consider the weighted symmetric binary deck with s unit slots, s slots of weight a, and 2s slots of weight b. Write d=a-1, L=b^2-1, D=gcd(d,L). Let S be the exact full unit/a-swap criterion at p=2s from [the one-unit exchange theorem](resonant-unit-swap-agent81.md) and [the all-smaller-fixed theorem](sharp-fixed-agent81.md):
* if b>a, S is gcd(a+1,b)=1 and s>=a-1+floor(b/(a+1));
* if b<a, S is gcd(a+1,b)=1, s>=b-1, and 2s>=P, where P=1 for s>=d, otherwise write d-s=kb+u (0<=u<b) and take P=2k+1, 2k+2, 2k+3 for u=0,1,>=2 respectively.

**Theorem.** The whole symmetric binary deck reconstructs exactly when S holds, D divides b-1, and it is not the case that s=b-1 and b divides a. This is the entire p=2s resonance, for both weight orders. In combination with the full-swap results the only remaining three-class multiplicity resonance is p=s. The theorem is for symmetric binary reconstruction, not arbitrary competitors.

## Reduction and lower bounds

The equal-weight incidence graph has rows and columns of degrees s,s,2s. Each connected component may permute its slots freely (the common symmetric minor is invariant under the generating row and column permutations). If the b-classes are in the same component, align them first; the remaining two classes are either aligned or exchanged. Otherwise their components each contain one b-class on one side and both smaller-degree classes on the other, by equality of the total degrees. Aligning slots inside these components gives the canonical double exchange
```
F(i+a*j+b*(k+l)) = G(b*(i+j)+k+a*l),  0<=i,j,k,l<=s.
```
These three alignments suffice, and both exchanges are actual weighted permutations, so failure of either disproves reconstruction. Identity is covered by S: full-swap alignment implies visibility of all counts. Let N=(1+a+2b)s. The double exchange is symmetric under (i,j)<->(k,l), so use its undirected graph on 0..N with an edge between the two displayed counts. Even walks preserve the F (and G) value, and an odd closed walk forces F=G at every vertex of its connected component. The vertices 0,N have loops.

Write x,y for the two counts. Then
```
y-b*x = -d*b*j + (1-b*b)*(k+l)+d*l.
```
Hence y=b*x modulo D. If D does not divide b-1, the indicator functions F(x)=[x=1 mod D], G(y)=[y=b mod D] satisfy every equality and differ at 1 (b is a unit modulo D).

There is an extra genuinely digit-dependent obstruction. If s=b-1 and a=b*m, m>=2, write each count x uniquely as i+b*t with 0<=i<b. Set phi(x)=m*i+t modulo m^2-1. In every double-exchange edge x=i+b*(m*j+k+l), y=k+b*(i+j+m*l). Thus
```
phi(y)-m*phi(x)=(1-m*m)*(i+j) = 0 mod (m*m-1).
```
Multiplication by m is a nonidentity involution modulo m^2-1. The indicators F(x)=[phi(x)=1], G(x)=[phi(x)=m] satisfy the equalities and differ at count 1. This obstruction may survive the ordinary modular test.

## Even transfers and aggregate graph

For fixed u=i+j and v=k+l, where 0<=u,v<=U=2s, the possible two counts form the entire biclique between the arithmetic progressions
```
x=u+b*v+d*j, max(0,u-s)<=j<=min(s,u);
y=b*u+v+d*l, max(0,v-s)<=l<=min(s,v).
```
Consequently an even transfer x->x+d is available whenever x=i+a*j+b*v with 1<=i<=s, 0<=j<=s-1, 0<=v<=2s. Its partner y is unchanged by (i,j)->(i-1,j+1). The aggregate digit swap has counts X=u+b*v,Y=b*u+v, total W=(b+1)U. Its edges satisfy Y=b*X mod L. The aggregate even transfer X->X+L is realized by (u,v)->(u-1,v+b) with 1<=u<=U, 0<=v<=U-b, preserving Y. Complement sends every count x to N-x (aggregate X to W-X) and preserves both the undirected graph and walk parity.

We use the following graph argument repeatedly. If all relevant actual counts in a residue modulo d are even-connected, then a realizable aggregate edge supplies an odd edge between those d-residue classes. All abstract aggregate positions with the same d-residue may therefore be identified by even walks, even if they are represented by different actual counts. Equivalently, adjacent d-shifts on an aggregate interval are even edges. If equal aggregate residues modulo L are connected by even walks, the quotient on Z/LZ has odd reflection R(t)=b*t and even edges t->t+d at residues of available shift starts. All abstract walks lift to walks of their stated parity between actual core classes. If the d-shift edges connect each residue modulo D, and D divides b-1, the reflection stays inside each even class, providing an odd closed walk there. It suffices that every actual interior residue class is represented in the abstract graph; endpoints have loops.

## Upper bound: b<a and s>=b

Assume S and D|(b-1). We have W>=2d+b: for s<=d this follows from b*(2s)>=b*P>=2*(d-s)+b (directly from the formula for P); for s>d it is immediate. The transfer starts i+b*v cover [1,(2b+1)s] because s>=b, and translating by a*j for 0<=j<=s-1 covers [1,N-a] since (2b+1)s=W-s>=a (if s<=d use W>=2d+b, and otherwise s>=a). Therefore all interior actual counts 1..N-1 in each residue modulo d are even-connected.

All aggregate interior counts 1..W-1 are visible since U>=b-1. Those in the same residue modulo L are even-connected: the aggregate transfer starts [1,U]+b*[0,U-b] cover [1,W-1-L], because U>=b. Interior aggregate edges give actual interior edges; only the two aggregate corners have endpoint counts. Thus we can use the quotient described above. The d-shift starts 1..W-1-d contain at least L consecutive integers: if d>=L use W>=2d+b, otherwise W>=2b(b+1) gives W-1-d>=L. They supply every d-edge in Z/LZ, completing the proof.

## Upper bound: b<a and s=b-1, b does not divide a

Write a=q*b+r, 1<=r<=b-1. From S, q<=b-1 when r=1, and q<=b-2 when r>=2 (apply the formula for P to a-b=(q-1)b+r). In particular b>=3: if b=2 then S with s=1 and p=2 forces a even and a<=3, impossible for a>2. Set U=2b-2, W=2L, W0=(2b+1)(b-1)=2b^2-b-1. We have W0>=2a-1 since a<=b^2-b+1.

**Actual core.** For a transfer start x and a fixed j in [0,b-2], availability is exactly
```
a*j+1 <= x <= a*j+W0,    x-a*j != 0 mod b.
```
This follows by the unique nonzero base-b digit i in [1,b-1] and v in [0,2s]. The intervals cover [1,N-a]. At least two eligible consecutive j guarantee a transfer, because b does not divide a. The first-only region lies in [1,a]; its absent starts are exactly b,2b,...,qb. The last-only region is its complement under x->N-d-x. If an interior j is the only interval containing x, the previous end and next start force x=a*(j+1) and W0=2a-1; then x-a*j=a is not divisible by b. Thus the only possible absent steps are the first-only bad starts and their reflected steps.

Delete the bad low vertices B={b,2b,...,qb} and their complements N-B from the interior counts. These are extreme vertices in their respective d-chains: qb<=d, and N-qb>=N-d. The remaining core vertices are even-connected within each residue modulo d. Every residue has a core representative, since N-2a-1>=d (use b>=3 and N=(a+1+2b)(b-1)). Each low bad vertex bv has an edge to v, using k=v and i=j=l=0, because v<=q<=s; v is a good core vertex (v<b). Complements handle the upper bad vertices. Hence suffices to align the core.

**Aggregate core.** For 1<=u<=U-1, the x progression of the biclique has at least two entries; at least one is a core count, since no adjacent interior d-pair consists of two deleted vertices. Indeed each bad low count is at most d, each bad high count is at least N-d, with N-2d>d by the above bound. The same holds for y when 1<=v<=U-1. On the axes u=0 or U the x progression is a singleton, bad exactly for 1<=v<=q or its complement, respectively (excluding corners); the corresponding assertion holds for y at v=0 or U. Thus aggregate edges between good actual counts are precisely all pairs except the low axes (u=0,1<=v<=q or v=0,1<=u<=q), their complements, and the two corners.

Their visible aggregate interval is I=[q+1,2L-q-1]. Counts outside I have no such representation; within I every count has some allowed representation: ordinary coverage follows from U>=b-1. If a representation on the low axis u=0, v<=q was deleted, replace it by (b,v-1), which is allowed and preserves X; the other low axis only represents excluded counts. The high-axis cases follow by complement. For each X in [q+1,L-q-1], find a representation with 1<=u<=U and 0<=v<=b-2 (these ranges cover [1,L-1]). It and (u-1,v+b) are both allowed. For the first, the only possible low deletion would be v=0,u<=q, contradicting X>=q+1; the upper axis cannot be deleted because U-v>=b>q. For the second, v+b>=b>q, and a possible upper deletion v+b=U,u-1>=U-q would imply X>=L-q. Hence all repeated L-residues in I have even paths, and every L-residue occurs in I (its length is 2L-2q-1>=L). Also I contains at least d consecutive integers, since d<=L, so the aggregate graph represents every core residue modulo d.

In the resulting quotient on Z/LZ the odd reflection is R(t)=b*t and the even d-edges have starts in [q+1,2L-q-1-d], of length M=2L-2q-1-d. If q<=b-3 then M>=L, by substituting d=qb+r-1 and r<=b-1. If q=b-2, M=L+3-r, so r<=3 is also complete.

It remains to handle exactly two incomplete patterns.

* q=b-2, r>=4: the missing starts are H=[b+2-r,b-2] modulo L and d=L-(2b-r). Let C=bd mod L=br-2. For t in H, R(t)=bt lies outside H; R(t+d)=b*(t+r-b)-1 lies outside H; and t+C lies outside H, all represented in [0,L-1]. Indeed t+r>=b+2 and t+r<=b+r-2, hence the second expression is >=2b-1, and t+C<L from r<=b-1 and t<=b-2. Conjugating a present d-edge by R twice gives an even C-edge. The two conjugated edges at t and t+d are available by the first two exclusions. The d-edge at t+C is present by the third exclusion. Thus the rectangle t -> t+C -> t+C+d -> t+d restores the missing d-edge by an even walk. Restore all such edges. The even components are again residues modulo D, with R inside each.

* q=b-1, r=1: d=L-(b-1), D=b-1. The missing starts are exactly 0,1,...,b-1. Each d-cycle loses one edge except the residue-0 cycle, which loses two contiguous edges at 0 and b-1, isolating vertex 0. The remaining part of that cycle stays even-connected. R is a permutation preserving residues modulo D and fixing 0, so it preserves each of these components, including the singleton 0. Every component has an odd reflection edge, yielding an odd closed walk.

This proves core alignment and therefore all counts align. The digit obstruction proved earlier shows that the excluded divisible case is necessary, rather than an artifact of the proof.

## Upper bound: b>a

Assume S and D|(b-1). Write b=(a+1)q+r, 1<=r<=a by coprimality. Since b>a, q>=1 and S gives s>=a-1+q>=a. The actual transfer starts from i+a*j alone cover [1,(a+1)s-a], since s>=a. Translate by b*v. For a>=3, the interval length is at least b+a^2-a-1-r>=b. Hence all interior counts in each d-residue are even-connected. For a=2 the same holds except when r=2 and s=q+1, in which case the length is b-1.

In the complete-transfer case the aggregate bicliques on residues modulo d realize every pair (x,y) with y=b*x modulo D: choose v mod d solving (1-b*b)*v=y-b*x mod d, then u=x-b*v mod d. Both u,v may be represented in [1,d], hence strictly interior because s>=a. Each actual residue has such representatives. The residue graph restricted to a D-class is complete (including loops) when D divides b-1, and the core even transfers lift its odd loops. This proves alignment.

In the remaining a=2, b=3q+2, s=q+1>=2 case, d=1 and N=b(2s+1)+1. Even transfers cover each interval [bv+1,b(v+1)] for v=0,...,2s. These are all interior counts. For 1<=u,v<=2s-1, any actual digit sum i+2j with i+j=u lies in [1,b], and similarly k+2l lies in [1,b]. Thus the aggregate edge gives an odd edge between the v-th and u-th intervals. All internal intervals are aligned, using u=v for odd loops. The v=0 interval connects to an internal interval by choosing u=2,k=l=0: its opposite count is 2b in interval 1. The final interval follows by complement. Endpoints have loops. This completes the proof for all weight orders.

## Verification and scope

The analytic proof is independent of finite diagnostics. [Python checker](../sims/DoubleResonance81.py) directly enumerates the literal bipartite graph for 1,292 small parameter cases, compares an exact biclique-star compression, tests the full-swap formula, and checks 83 larger S-positive cases (288 total positives, 35 digit obstructions and 14 modular obstructions among larger cases). All PASS. [Lean scalar bridge](../sims/DoubleResonance81.lean) checks eight algebraic identities with standard axioms only; the combinatorial proof is analytic, not a fully kernel-formalized result. The incidence-component reduction is the same as in the two earlier full-swap papers. Independent review and scoped priority remain pending.
