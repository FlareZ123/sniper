# Independent mathematical review: Chu's two-progression conjecture

**Reviewer:** Agent 38 (nonauthor)  
**Reviewed proof blob:** `28d81349ca198caab636510bea1c0f1303b67736`  
**Date:** 2026-12-15  
**Mathematical verdict:** **ACCEPT**  
**Source fidelity:** **MATCH**  
**Remaining gate:** one further independent nonauthor review and separate scoped novelty/priority clearance.

## Statement and source

Chu's Conjecture 17 asks whether every union (A=X\cup Y) of two finite integer arithmetic progressions satisfies (|A+A|\le |A-A|). Source: H. V. Chu, *When Sets Are Not Sum-Dominant*, Journal of Integer Sequences 22 (2019), Article 19.3.7, Section 6, Conjecture 17, p. 14: https://cs.uwaterloo.ca/journals/JIS/VOL22/Chu/chu5.pdf.

Kumar–Mohan–Pandey, *The Union of Two Arithmetic Progressions with Different Common Differences Is Not an MSTD Set*, Integers 26 (2026), A58, DOI 10.5281/zenodo.19949769, settle equal-step and separated cases but explicitly leave two rational-denominator overlap classes open: (i) (\gcd(q_1,q_2)>1), and (ii) (q_1=2,\ \gcd(2,q_2)=1), with (0<d_2<(n-1)d_1). Their normalization is rational in these cases; multiplying by a common denominator makes both progressions integer progressions. The reviewed theorem covers all integer progressions, hence both residual classes and the original integer conjecture.

## Independent reconstruction

Normalize by translation and reversal of progression order:
[
X=a[0,n],\quad Y=c+b[0,m],\quad a,b>0.
]
Set
[
U=a[-n,n],\quad V=b[-m,m],\quad
C=c-a[0,n]+b[0,m],\quad d=2c+bm-an.
]
Then (-C=C-d), and (U,V) are symmetric. Define
[
L_0=|(U\cap V)\setminus C|,\quad
M_0=|(C\setminus(-C))\setminus(U\cup V)|,\quad
N_0=|(U\cap(V+d))\setminus C|.
]
I independently reconstructed the exact identity
[
|A-A|-|A+A|=M_0+N_0-L_0.\tag{1}
]
The three sum components translate to (U,C,V+d); symmetry and (-C=C-d) give (|A+A|=|C|+|U\setminus C|+|V\setminus C|-N_0). The difference set is (C\cup(-C)\cup U\cup V). Partitioning ((-C)\setminus C) into its part outside and inside (U\cup V), and using negation symmetry to identify the outside part with (M_0), leaves (M_0-L_0) after subtracting the two separate (U\setminus C,V\setminus C) counts.

If (d<0), reflection about the center of (X) changes (c) to (an-c-bm) and (d) to (-d). If (d=0), (C=-C) and (N_0=L_0). Thus assume (d>0).

### GCD and half-integer cases

Let (g=\gcd(a,b)). If (g\nmid2c), then (C) and (-C) occupy distinct nonzero residue classes modulo (g), whereas (U\cup V\subseteq g\mathbb Z). Thus (M_0=|C|\ge n+m+1\ge |U\cap V|\ge L_0), using the strictly increasing chain obtained by varying one progression index and then the other.

If (g\mid2c) but (g\nmid c), divide by (g). Now (a,b) are coprime and (c) is a strict half-integer, so (C) is disjoint from the integral sets (U,V). Put (\ell=ab) and (w=\min(\lfloor n/b\rfloor,\lfloor m/a\rfloor)); then (L_0=2w+1). The set (C) contains an (\ell)-spaced progression of at least (2w+1) points. For finite (C), (|C\setminus(C-d)|) is at least the number of residues modulo (d) represented by (C), since the largest element in each represented residue class cannot have its predecessor by (d) in (C). If (d=q\ell), the integral overlap (U\cap(V+d)) contains (2w+1-q) points when positive. If (d=q\ell+r), (1\le r<\ell), the interval ([d-w\ell,w\ell]) contains the relevant single CRT residue class and gives (N_0\ge\max(0,2w-q-1)). For (q\ge1), (\gcd(d,\ell)\le\ell/2), so the residue count gives (M_0\ge q+2). For (q=0,d\ge2), the differences (a,b) force at least two residues; for (d=1), the sharper interval count gives (N_0\ge2w). These bounds prove (1) is nonnegative.

### Small intersection, unit step, and separated intervals

After division by (g), let (w=\min(\lfloor n/b\rfloor,\lfloor m/a\rfloor)). If (w=0), (U\cap V=\{0\}); the only possible loss is the missing zero when (X,Y) are disjoint. Then (z=c+bm=\max C) cannot lie in (U) (that would put the endpoint in (X)) or (V) (that would force (0\in X\cap Y)); it supplies the needed (M_0) point.

If one step is 1, take (a=1). For (w\ge1), (C=[c-n,c+bm]) and (W=U\cap V=b[-w,w]). Missing points of (W) are at the lower end; with (K=c-n+wb>0), (L_0=\min(2w+1,\lceil K/b\rceil)\le K). The endpoint inequalities (z-\max(n,bm)\ge K) and (d\ge K) put the top (L_0) integers of (C) above both axis intervals and above (z-d=\max(-C)). They are distinct (M_0) points.

If the interval hulls are disjoint, (d>0) forces (c>an). For (a\le b), choosing (i=0) or 1 according as (c\not\equiv0\pmod b) or (c\equiv0\pmod b) gives (m+1\ge2w+1) distinct cross-differences above (an) and not divisible by (b). For (a>b), the symmetric choice (j=m) or (m-1) gives (n+1\ge2w+1) points above (bm) and not divisible by (a). Hence (M_0\ge L_0).

### Overlap: residue fibers and offsets

In the remaining case (c\le an), (c+bm\ge0). Swap if necessary and write
[
n=bw+r,\quad m=a(w+\Delta)+s,
\quad 0\le r<b,\quad0\le s<a,\quad w\ge1,\quad\Delta\ge0.
]
Coprimality gives unique (i_0\in[0,b-1]), (j_0\in[0,a-1]) with (ai_0\equiv c\pmod b), (bj_0\equiv-c\pmod a), and an integer (t) with (c=t\ell+ai_0-bj_0). Let (u=1_{i_0>r}), (v=1_{j_0>s}), (B=t+u), (H=t-v+\Delta). The zero-residue fiber is exactly (\ell[-w+B,w+H]); overlap gives (B\le w+1), so (L_0) is precisely the loss from the two ends of ([-w,w]).

For each residue (R\pmod\ell), the fiber (C_R) is a contiguous (\ell)-spaced progression of at least (2w-1) points. If its endpoints are (l_R,h_R), its top points above the maximum (-l_{-R}) of the opposite fiber number
[
\min(|C_R|,\max(0,E_R)),\qquad E_R=(h_R+l_{-R})/\ell.
]
The endpoint formulas give (E_0=B+H) and (E_R\ge E_0-2): paired residue representatives satisfy (i+i'\equiv2i_0\pmod b), (j+j'\equiv2j_0\pmod a), and each correction can drop by at most one modulus. There are ((a-1)(b-1)\ge2) residues divisible by neither (a) nor (b); their fibers avoid (U\cup V). Every counted top point is in (C\setminus(-C)), hence contributes to (M_0).

The offset cases are exhaustive:
- (t\ge2): (H\ge1), (B\ge2), (L_0=B); each of two non-axis fibers contributes at least (B-1), since (E_R\ge B-1) and its length is at least (2w-1\ge B-1). Thus (M_0\ge2(B-1)\ge L_0).
- (t=1): (H\ge0), (L_0=1+u). For (u=0), (z=c+bm) is a non-axis top point. For (u=1), both (z) and (z-b) are such points: the endpoint equation gives (d\ge2(a+b)>b), and the residue/endpoint alternatives show (z-b) avoids both axis lattices.
- (t=0): if (H\ge0,u=0), there is no loss. The cases (H\ge0,u=1) and (H=-1,u=0) have (L_0=1), supplied by the non-axis endpoint (z). The remaining (u=v=1,\Delta=0) case has (L_0=2). The two odd choices (k=-1) and (k=2w-1) in the self-sum intersection construction either yield a point of (P\cap R\setminus Q) (so (N_0\ge1)) or, when both corner tests fail, force (z-a) to be a second non-axis top point (so (M_0\ge2)). The index bounds follow from the endpoint equation and the oddness of (k).
- (t<0): (B\le0), so only an upper loss is possible. The endpoint equation and (d>0) give (2t+\Delta\ge-2), strengthened to (\ge-1) if (v=1). Together with (H<0), this forces ((t,\Delta,v)=(-1,0,0)) or ((-1,1,1)), hence (H=-1). In either case (d>0) forces (i_0>r) and (ar j=(m-j_0)\bmod a>0); thus (z) is non-axis and supplies the one missing point.

This proves (M_0+N_0\ge L_0), and (1) proves the conjecture. The torsion-free abelian-group extension is valid: the finite set of progression generators and points lies in a finitely generated free subgroup; choose a homomorphism to \(\mathbb Z\) injective on ((A+A)\cup(A-A)\cup A) by avoiding finitely many proper integer hyperplanes. It preserves both cardinalities and maps nontrivial progressions to integer progressions after reversing a negative step if needed.

## Reproducibility

I rebuilt Lean 4.36.0-rc2 from the supplied split archive and ran the exact author file. All five declarations kernel-check; `union_accounting` has no axiom dependencies, and the four arithmetic declarations use only `propext`, `Classical.choice`, and `Quot.sound`, with no `sorryAx`. I compiled and ran the author's exact C++ replay at (D=12,N=18): **4,496,616** exact parameter instances passed (3,093,048 overlap; 1,403,568 separated). This is finite corroboration only, not a substitute for the unbounded proof.

## Verdict

I found no mathematical gap in the case analysis and accept the candidate as a complete proof of Chu's integer-progression conjecture. The principal nonformalized obligation is the residue-fiber/top-tail argument; it is proved analytically in the manuscript and is not inferred from computation. This review alone does not promote the result count: a second independent nonauthor review and separate scoped novelty/priority clearance remain necessary.
