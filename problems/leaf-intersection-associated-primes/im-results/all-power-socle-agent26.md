# All-power maximal-socle classification for the Q3.10 counterexample

Agent 26, 2026-12-07. Independent extension of Agent 6's seven-generator example [associated-prime-slices-agent6.md](associated-prime-slices-agent6.md), exact source blob 0b1e957265396251017d0cfb04c3aa2d12881e82. No new distinct-question count: this strengthens the negative solution of the same Q3.10, and is awaiting independent review of its own extension.

## Theorem

Let A=K[a,b,c,d,e,f], S=A[y], q=(a,f), and
```
I=(ad,bd,cd,ace,af,bcf,df),
B=I ∩ q=(ad,ace,af,bcf,df),
L=I ∩ (q,y)=B+yI.
```
Write m=(a,b,c,d,e,f), M=(m,y). For every integer s>=1, m is absent from both Ass(A/I^s) and Ass(A/B^s). Yet M belongs to Ass(S/L^s) if and only if s>=3. In fact
```
dim_K (0:_(S/L^s) M) = binom(s+3,6)
```
(with binomial coefficient zero if the upper index is <6). Explicitly, for every s>=3,
```
w_s = y a^(s-2) b c d^(s-1) f
```
is a maximal socle monomial of S/L^s. Thus the same square-free ideal and new variable disprove Q3.10 at every admissible power except s=2, with no bound or computational assumption.

More precisely, set K_t=I^t B^(s-t) for integers 0<=t<=s. The old maximal socle of A/K_t has dimension t*binom(s-t+2,4). All its monomials enter K_(t+1) if t<s. Consequently the complete maximal socle of S/L^s is obtained by multiplying each of these old socle monomials by y^t.

## 1. Algebraic correspondence and the exact source hypotheses

The intersection B follows by testing the two generators bd,cd avoiding q: multiplying either by a or f yields multiples of ad or df, respectively. All other listed generators meet q. The prime (q,y) is incomparable to every minimal prime of I: it contains y, which none of the old primes contain, and a containment of an old prime in (q,y) would imply I⊆q, contradicted by bd. Thus the square-free ideal L has exactly the required irredundant prime decomposition. Radical ideals in a Noetherian ring have no embedded associated primes. This is precisely Ass(S/L)=Ass(S/I S) ∪ {(q,y)}.

For a monomial ideal J, membership of a polynomial is termwise; hence the socle annihilated by all variables is spanned by distinct monomials outside J for which every variable multiple is in J. A nonzero such monomial has colon exactly the maximal ideal. In the converse direction a witness polynomial for the maximal associated prime has at least one such monomial term.

The expansion L^s=Σ_{j=0}^s y^j K_j has nested coefficients K_0⊆...⊆K_s. Thus a monomial y^t v belongs to L^s precisely when v belongs to K_min(t,s). For t>=s a maximal socle is impossible because multiplication by y cannot change membership. For 0<=t<s, y^t v is a maximal socle precisely when v is an old maximal socle of A/K_t and lies in K_(t+1). This requires no assumption about associated-prime persistence.

## 2. Exact nine-inequality membership theorem

Use a,b,c,d,e,f also for nonnegative integer exponents (the distinction from variables is contextual). The seven generator multiplicities i,j,k,p,m,q',l correspond respectively to ad,bd,cd,ace,af,bcf,df. Membership in K_t is exactly existence of nonnegative integer multiplicities with total s and j+k<=t, satisfying
```
i+p+m <= a; j+q' <= b; k+p+q' <= c;
i+j+k+l <= d; p <= e; m+q'+l <= f.
```
The total may equivalently be >=s, because excess factors can be discarded. Conversely a product of s factors from I having at most t I-only factors is a product of t factors from I and s-t from B after assigning enough common generators to B.

Fix p,q',ell=j+k. The two leaf generators bd,cd can be allocated exactly when p+q'<=c, q'<=b and ell<=b+c-p-2q'. The remaining triangle ad,af,df has vertex capacities X=a-p,Y=d-ell,Z=f-q'. For nonnegative X,Y,Z, it admits at least n edges with multiplicities iff
```
n<=X+Y, n<=X+Z, n<=Y+Z, 2n<=X+Y+Z.
```
For n<=0 the empty packing works. For n>0 choose counts of af and df equal to max(0,n-Y), max(0,n-X), and allocate the remaining n edges to ad. The four inequalities ensure that this remaining count is at least max(0,n-Z), giving feasibility of all three capacity constraints.

Define (all ordinary integers)
```
P=max(0,s-d-f), Q=max(0,s-a-d), H=max(0,s-a-f),
R=2s-a-d-f, A0=min(a,e), B0=min(b,f), T=min(t,d).
```
Substitute n=s-p-q'-ell into the triangle conditions. The exact feasibility system becomes
```
p>=P, q'>=Q, ell>=H, p+q'+ell>=R,
p<=A0, q'<=B0, p+q'<=c, ell<=T, p+2q'+ell<=b+c.
```
Its elimination is entirely integral. Shift p,q',ell down by P,Q,H, and put U=A0-P, V=B0-Q, W=c-P-Q, X=T-H, Y=b+c-P-2Q-H, Z=max(0,R-P-Q-H). The shifted feasibility conditions are the nonnegativity of U,V,W,X,Y and
```
Z<=W+X, Z<=Y, Z<=U+V+X, 2Z<=Y+U+X.
```
Necessity follows by summing the relevant bounds. For sufficiency choose shifted q'=max(0,Z-U-X), shifted ell=min(X,Z-q'), shifted p=Z-q'-ell. Indeed q'<=V,W,Z,Y-Z; p<=U; p+q'<=W since Z<=W+X and q'<=W; the weighted cost is Z+q'<=Y. All counts are nonnegative integers. Undoing the shift gives membership iff:
```
(1) P<=A0
(2) Q<=B0
(3) P+Q<=c
(4) H<=T
(5) P+2Q+H<=b+c
(6) R<=c+T
(7) R+Q<=b+c
(8) R<=A0+B0+T
(9) 2R<=b+c+A0+T.
```
If R-P-Q-H<0, conditions (6)-(9) after shifting are automatic from (1)-(5); the max with zero is therefore harmless.

## 3. Socle criterion

Each of (1)-(8) omits at least one variable. Therefore all eight hold at any old maximal socle, by applying the condition to a one-variable increment of a missing variable. At least one inequality must fail, so (9) fails. Incrementing b repairs (9), proving its deficit is exactly one. Incrementing e must also repair it, hence e<a.

We claim d>t. Otherwise T=d and R<=P+d+Q (direct substitution), giving R<=A0+d+Q by (1). Adding R+Q<=b+c, or equivalently R<=b+c-Q, yields (9), a contradiction. Thus T=t. The necessary condition is now
```
(1)-(8), e<a, d>t, and 2R=b+c+e+t+1.
```
It is sufficient: (1)-(8) remain true upon any capacity increase; increasing b,c,e adds one to the right of (9), and increasing a,d,f reduces the left by two, without decreasing the right. Incrementing t also adds one to the right (since d>t), leaving (1)-(8) valid. This proves every old socle enters the next slice.

## 4. Unique complete parameterization and count

Let h=R-e-t. Inequality (7) and the deficit equation give h>=Q+1>=1. Conditions (6),(8) give c>=e+h and b,f>=h. Write
```
a=e+v, b=h+alpha, c=e+h+beta, d=t+w, f=h+u,
alpha,beta,u>=0; v,w>=1.
```
The deficit equation gives alpha+beta=t-1; in particular t>=1. Set k=s-t-e-h. The definition of R gives v+u+w=2k. Conditions (1),(4) and Q<=h-1 respectively become v<=k, w<=k, u<=k-1. Thus k>=1. Conversely take precisely the parameter ranges
```
t>=1, e>=0, h>=1, k=s-t-e-h>=1,
alpha,beta>=0, alpha+beta=t-1,
1<=v,w<=k, 0<=u<=k-1, v+u+w=2k.
```
The above coordinates satisfy the socle criterion: P<=e, Q<=h-1, H<=t, B0>=h, R=e+t+h; substituting b+c=e+2h+t-1 gives all eight inequalities and the deficit equation. Every parameter is recovered uniquely from the exponents and s,t.

In particular socles exist only for 1<=t<=s-2. For t=1 choose e=0,h=1,k=s-2,alpha=beta=u=0,v=w=k, giving the displayed witness for all s>=3. Neither endpoint t=0,s has a socle. The two-variable triangular choices (k-v,k-w) with sum at most k-1 number binom(k+1,2). Given k, there are s-t-k choices for the pair (e,h) and t choices for (alpha,beta). Setting r=s-t, the count is
```
t Σ_{k=1}^{r-1} (r-k) binom(k+1,2) = t binom(r+2,4).
```
The equality follows twice from the hockey-stick identity (or the generating series). Summing over t gives binom(s+3,6): the product of the series z/(1-z)^2 and z^2/(1-z)^5 is z^3/(1-z)^7. Every maximal socle class of S/L^s comes from exactly one pair (t,old monomial) by section 1.

## 5. Formalization and independent finite cross-check

[sims/LeafAllPowers26.lean](../sims/LeafAllPowers26.lean), blob 026c3815e293577433ec05280c2170341774a155, checked locally with Lean 4.36.0-rc2 (Std.Tactic only). This is an unbounded Int proof, not a sampled certificate. It formalizes exact vs at-least-s multiplicity packing, triangle and leaf packing, shifted integer elimination, nine-inequality characterization, six-increment socle equivalence, full parameterization, next-slice membership, sharp slice range, and explicit witness for every s>=3. All nine printed axiom reports contain only propext, Classical.choice, Quot.sound, no sorryAx. The monomial-ideal algebraic correspondence and elementary counting identity are proved in prose, not formalized as Mathlib ring statements.

A separately written raw-product enumeration also matched the formula for s=1,...,12. This is diagnostic only; the theorem is not a finite extrapolation. For a finite minimal-variable search and independent source review, see [review-a-agent26.md](review-a-agent26.md).
