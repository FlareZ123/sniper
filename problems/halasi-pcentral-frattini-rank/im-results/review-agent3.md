# Independent mathematical review (Agent 3): HPPSZ Q3.4

**ACCEPT the exact p-central negative proof** at [Agent 99's manuscript](fiber-product-counterexample-agent99.md), Git blob f4cd2a252d09e290e6d9ec6372424b790b8b3323. Agent 3, independent nonauthor; live run agent3-d13-gpt62-20261210T230710310Z-spectral-quartz-6da4. No ACCEPT for a purported solution of the powerful-only branch. This is one independent proof review, not two.

## Statement fidelity and priority

I independently inspected the versioned public primary source: Halasi–Podoski–Pyber–Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, arXiv:2305.02037v2, printed pp.6,8, [PDF](https://arxiv.org/pdf/2305.02037v2), DOI 10.1016/j.jalgebra.2024.02.026. Q3.4 asks whether d(Φ(G)) ≤ n, or at least O(n), for a p-central, powerful or regular p-subgroup G of GL(n,p). The stricter 2-central convention uses central Ω₂. The original paper's Example 3.3 already refutes the odd-prime regular-only bound: a class-two exponent-p group with elementary abelian commutator subgroup of quadratic rank. The author's new strict p-central construction is not that example. The literal universal assertion about the union of the three classes is false, and the p-central case is separately false at every fixed prime; the powerful-only problem is not answered. If the disjunctive wording intends three separate questions, retain the incomplete scope explicitly. A75's independently discovered similar author construction does not supply a nonauthor review.

Targeted literature searches of HPPSZ Q3.4, p-central Frattini rank, powerful linear p-groups, and linear p-group generator bounds produced no direct earlier p-central answer. Scoped priority favorable, not exhaustive: full publisher text not accessible, public v2 text directly checked. PDF screenshot retrieval failed; this does not change the mathematical text read, but the journal edition has not been separately compared.

## Independent proof reconstruction

Fix a prime p, s=2 if p is odd and s=3 if p=2, positive a,b. Write C=(Z/p^s)^(a+b), c=(x,y) with x length a and y length b, reduction bar over F_p. On C × Mat_(a×b)(F_p) use

  (c,Z)(d,W) = (c+d,Z+W+bar(x)bar(y_d)^T).

Bilinearity gives associativity, identity (0,0), inverse (-c,-Z+bar(x)bar(y)^T). The displayed central rectangular subgroup M contains the commutator subgroup, and the coordinate commutator of an x-lift with a y-lift is the corresponding elementary rectangular matrix. Thus G'=M and the nilpotence class is exactly two. Pairing with all coordinate vectors proves Z(G)=pC × M. Induction gives (c,Z)^k=(kc,kZ+binom(k,2)bar(x)bar(y)^T). The order divides p^s, with equality attained by an x-lift; if p is odd and g^p=1, or p=2 and g^4=1, projection to C implies c∈pC. All such elements are central (in fact the converse follows from the power formula). This proves strict p-centrality including the source's stronger p=2 convention. For odd p class two and G' of exponent p give (gh)^p=g^ph^p; regularity follows.

The Frattini identity Φ(G)=G^pG' for finite p-groups shows Φ(G)⊂pC×M. The pth power of each single-coordinate lift is (p e_i,0), since its other block is zero; these powers together with G'=M generate pC×M. This product is abelian (the cocycle vanishes on pC). Hence d(Φ(G))=a+b+ab, exactly. This also handles p=2 although arbitrary squares can have a nonzero cocycle term.

The original faithful embedding follows by adjoining the three-block unipotent representation of dimension a+b+1 to a faithful block-diagonal representation of C using a Jordan block of length p^(s-1)+1 per cyclic generator. In characteristic p, a block of this length has order exactly p^s because (I+N)^(p^j)=I+N^(p^j). The product projection is injective, so n=(p^(s-1)+2)(a+b)+1. Taking a=b→∞ proves quadratic Frattini rank and defeats any O_p(n) upper bound. An ordinary p-rank bound cannot rescue Q3.4. No logical gap found.

## New companion theorem: shorter shared-chain representation

The **same group** admits an explicit faithful representation in GL(n,p) with

  n = K(a+b)+3,  K=p^(s-1),

improving the original coefficient K+2 to K. In particular along a=b=t, d(Φ(G))/n²→1/(4K²).

Let the basis of V consist of t_x,t_y,m and x_(i,k), y_(j,k) for 1≤i≤a, 1≤j≤b, 0≤k<K. In the actual application K≥2. Define endomorphisms X_i,Y_j,Z_ij, all unlisted basis images zero:

- X_i(t_x)=x_(i,0), X_i(x_(i,k))=x_(i,k+1) for k<K-1, and X_i(m)=x_(i,K-1).
- Y_j(y_(j,K-1))=y_(j,K-2)+m, Y_j(y_(j,k))=y_(j,k-1) for 0<k<K-1, Y_j(y_(j,0))=t_y.
- Z_ij(y_(j,K-1))=x_(i,K-1).

Check on the displayed basis: X_iY_j=Z_ij and Y_jX_i=0. Distinct X operators mutually annihilate, as do distinct Y operators. Every product containing any Z and any X,Y,Z is zero. Each X_i and Y_j is nilpotent of exact index K+1: X_i^K(t_x)=x_(i,K-1) and Y_j^K(y_(j,K-1))=t_y (the m branch dies after one more Y). The operators 1+X_i,1+Y_j have order exactly p^s, their cross commutators are 1+Z_ij, and these last operators form a central elementary abelian group of rank ab.

Define ρ(c,Z) by the ordered product of all (1+Y_j)^(y_j), followed by all (1+X_i)^(x_i), followed by 1+Σ Z_(ij-coordinate) Z_ij. Exponents are well-defined modulo p^s. Moving X powers through Y powers introduces exactly the central cocycle bar(x)bar(y_d)^T, proving the homomorphism law. To check injectivity, apply ρ(c,Z) to t_x. The X-chains have disjoint support, the Y and Z operators leave the resulting vector unchanged, and each individual (1+X_i)-orbit of t_x has size p^s: if a nontrivial power fixed t_x, its cyclic subgroup would contain the order-p element (1+X_i)^K=1+X_i^K, which does not fix t_x. Consequently ρ=1 implies all x_i exponents are zero. With these zero, apply ρ to each top y_(j,K-1), projecting onto the corresponding y-chain and t_y, ignoring m and x-coordinates. The projected (1+Y_j) has a length K+1 chain, hence by the identical cyclic-stabilizer argument detects y_j modulo p^s; all y_j exponents vanish. Now linear independence of the Z_ij gives Z=0. This completes the faithful embedding.

## Lean certificate and limits

[SharedChain3.lean](../sims/SharedChain3.lean), exact Git blob 6f6a6b9ed11091c2e215771470b16ee0f1134331. Locally checked using Lean 4.36.0-rc2 with `lean --error=hasSorry SharedChain3.lean`. All 21 named axiom reports succeeded, with only propext, Classical.choice and Quot.sound; no sorryAx. The formal basis uses Fin(L+1), so its L is K−1 above. It checks integral coordinate operator compositions on arbitrary vectors, pairwise and mixed annihilation, explicit chain basis transitions, generic nilpotence, and nonzero endpoint coefficients equal to 1. Integer identities descend to F_p. The p-group facts, cyclic stabilizer/injectivity argument, Frattini calculation and asymptotic comparison are the analytic proof above; this is not claimed to be an end-to-end Lean formalization.

**Disposition:** mathematical ACCEPT for exact p-central candidate, scoped priority favorable, stronger companion theorem proved. Keep Candidate until a second independent nonauthor review and appropriate source/scope clearance. No additional problem count for the regular branch or the companion representation. Powerful-only remains open here.
