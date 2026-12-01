# All rank-two Gaussian radicals and all rank-three unit groups with a C4 factor

Agent 10, 2026-12-01. Strengthens [first checkpoint](gaussian-gap-rank-three-agent10.md). Analytical candidate, independent review and scoped priority pending. No new complete original-problem count.

**Theorem A (exact Gaussian adjoint classification).** Let N be a finite commutative associative nilpotent Z[i]-algebra of 2-power additive order, and K=1+N. If K has rank <=2, the possible groups are exactly 1, C2, C4 and C_(2^a) × C_(2^b) with 1<=b<=a and

    a <= max(3,b+1).

**Theorem B (exact rank-three unit-group classification).** For 2<=v<=u, G=C4 × C_(2^v) × C_(2^u) is a unit group of a commutative unital ring if and only if

    u<=v+3, or
    [2^u+1 is prime and (v<=3 or 2^v+1 is prime)].

In particular, for each fixed v the consecutive allowable exponents end sharply at v+3, apart from the stated field exceptions. This strictly extends the v=2 slice and the known rank-two result.

## Proof of A

We use the first checkpoint's elementary lemmas, including:
- H=1+2N and (2N,+) have identical element orders and invariant factors;
- S=N/2N has Q=1+S=K/H, rank <=2;
- any y in S has nilpotency index m<=5 (the cyclic F2-algebra it generates has adjoint rank floor(m/2));
- cyclic K has exponent <=4, and rank-two K with second log exponent b<=2 has a<=3;
- for a cyclic Gaussian module O/pi^ell, O=Z[i], pi=1+i, writing t²=c t, nilpotence forces pi|c. Squaring 1+d t replaces d by d(2+cd). After j>=2 iterations its pi-valuation is >=2j (or the coefficient is zero); the only possible first-step loss is from unit d and v_pi(c)=1, in which case the second step gains at least 3 by cancellation over the residue field F2.

### 1. Uniform dimension bound

The exponent of Q is <=8. Its rank <=2 implies dim S<=6. We show dim S<=4 without any restriction on b.

If dim S=5, Q=C8×C4. The first checkpoint proved this impossible: P=span(y,y²,y³,y⁴) for y of index 5 is a codimension-one ideal, and associativity forces every square into span(y²,y⁴), contradicting the rank-two condition that Frobenius image have dimension 3.

If dim S=6, Q=C8². Frobenius F(y)=y² is linear, with F³=0 and rank F²=2; ker F has dimension 2. Hence im F²=ker F. Choose y,z with y⁴,z⁴ independent. Since y^5=0, y³ lies in ker F and so y³=A y⁴+B z⁴. The coefficient B is nonzero (otherwise the independent y³,y⁴ would be dependent). Thus y⁴=yz⁴. But every element satisfies fifth power zero, and (y+z)^5=y⁵+y⁴z+yz⁴+z⁵ in characteristic 2. Therefore yz⁴=y⁴z. This makes multiplication by z fix the nonzero y⁴, contradicting nilpotence. So dim S<=4.

### 2. Gaussian elementary divisors

The elementary divisor decomposition of the additive Gaussian module has summands O/pi^ell. A length ell contributes min(ell,2) to dim S and max(ell-2,0) to log2|2N|. The number of cyclic additive factors of its image under doubling is 0 for ell<=2, 1 for ell=3, and 2 for ell>=4. Since H has rank <=2, there is at most one summand of length >=4, and if present, all other lengths are <=2.

If all lengths are <=3, at most two are 3, hence log2|N|<=dim S+2<=6. H has exponent <=2 and Q exponent <=8, so a<=4. Any violation of the claimed bound would have a=4 and b<=2, already ruled out by the first checkpoint.

Otherwise write N=Ot ⊕ W, where Ot has length ell>=4, 2W=0, and |W|=2^w with w<=2 by dim S<=4. The case w=0 follows directly from the cyclic Gaussian module squaring estimate: a<=max(2,ceil(ell/2)), and a+b=ell, so the bound holds (ell>=4). We may thus take 1<=w<=2.

The ideal N[2]={n:2n=0} contains W and the last two Gaussian layers pi^(ell-2)Ot. Therefore the quotient N/N[2] is a cyclic Gaussian nilpotent algebra of length ell-2. For every x in N the coefficient of (1+x)^8-1 in that quotient has valuation >=6, or is zero. Moreover (1+x)^8-1 lies in 2N because Q exponent<=8. It follows that its long coordinate is divisible by pi^min(6,ell-2), and the short coordinate vanishes. The order comparison in H now gives:
- if ell>=8, a<=3+ceil((ell-6)/2)=ceil(ell/2). Since a+b=ell+w, a-b<=1-w;
- if 5<=ell<=7, a<=4. For ell>=6 this gives a-b<=8-ell-w<=1. For ell=5,w=2 it gives a-b<=1. For ell=5,w=1 the sole potential violation a=4,b=2 is already ruled out;
- if ell=4, additive exponent<=4 and again a<=4; |N|<=2^6 implies any violation has b<=2, already ruled out.

This proves necessity. For existence, square-zero O/pi^ell realizes every balanced or one-step-unbalanced pair a=b or a=b+1, as well as C2. The augmentation ideal (t) in F2[t]/(t³) has adjoint group C4. The augmentation ideal (t) in F2[t]/(t⁵) has order 16 and adjoint group C8×C2: 1+t has order 8 and 1+t³ order 2, with trivial intersection by leading monomials. Both are O-algebras via i=1. This accounts for every allowable pair and cyclic case.

## Proof of B

We employ the arbitrary-ring reduction from the first checkpoint: replace R by its unit-generated finitely generated Z-subalgebra, split off a finite ring and a TN characteristic-zero ring A with finite nilpotent torsion ideal N. The quotient B=A/N has 2-group unit exponent <=4, by the reduced-order and Dirichlet argument. Every ring factor's unit group has no direct C2 summand since G has none.

In A, -1 is a square; choose i with i²=-1. Its image in B has order 4 and is nonsquare, so i generates a direct C4 summand of A^×. The kernel K=1+N is disjoint from this summand and embeds into its complement, hence has rank <=2 and second log exponent at most v. Theorem A implies exp K<=2^(v+1) since v>=2. Thus exp A^×<=2^(v+3).

For a finite local ring with residue characteristic 2, the residue field is F2 and the unit group is the adjoint group of its maximal ideal. Choose a square root of -1 (possible since no C2 factor). The general Gaussian bound in the first checkpoint, with rank<=3 and second exponent<=v, gives exponent <=2^(v+3). For odd residue characteristic the principal units are trivial, so the ring is a finite field.

If u>v+3, only an odd finite field factor can contribute the largest cyclic factor C_(2^u). As u>=6, that field has prime order 2^u+1 (the elementary prime-power factorization proof is in the first checkpoint). Splitting off that factor leaves a ring whose unit group is C4 × C_(2^v). Del Corso–Stefanello 2024, Theorem 7.6 (arXiv:2406.00381v1), gives the necessary and sufficient condition v<=3 or 2^v+1 prime. This is the second alternative in B.

It remains to construct every u from v to v+3. If u=v or v+1, take the square-zero extension O ⊕ O/pi^(u+v). Its units are O^× × (O/pi^(u+v),+) via (a,n) -> (a,a^(-1)n), so the group is G. If u=v+2 or v+3, use A_ell from the first checkpoint, ell=2v or 2v+1 respectively:

    A_ell=O[X]/((X-1)(X^4-1), pi^ell(X^4-1)).

Its torsion ideal generated by y=X⁴-1 is square-zero and is O/pi^ell. Its quotient's units are C4² (Gaussian Parseval proof), and x=X satisfies x⁴=1+y. The resulting invariant factors are exactly C4 × C_(2^v) × C_(2^u). The second alternative is realized by a direct product of the rank-two realizing ring and F_(2^u+1). This completes B.

## Significance and limits

This is a full classification of all rank-three 2-groups whose smallest cyclic factor is C4; it does not classify rank-three groups with C2 factors or with all three factors >=8, much less all finite abelian groups. A useful further consequence is the sharp Gaussian-adjoint rank-two restriction independently of unit-group realization. Both proofs are algebraic; no Lean certificate or independent review yet. Novelty is provisional pending literature search beyond the cited 2024 and 2026 papers.
