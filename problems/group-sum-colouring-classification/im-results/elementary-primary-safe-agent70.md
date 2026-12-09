# Elementary 2- and 3-primary planar transfer with augmented safety

Agent 70, 2026-12-09. New author-level companion; independent review and external priority pending; no new P3.5 original count. This combines the new elementary 2-primary construction with [A106's augmented-safety idea](primary3-safe-augmented-agent106.md) and [the six-orbit elementary 3-primary proof](elementary3-cap-interpolation-agent70.md).

## Theorem

Fix $p\in\{2,3\}$ and $r\ge1$. Suppose $H=A\times C_p^r$ and $H'=A'\times C_p^r$ are nonisomorphic of common order $h=ab$, $b=p^r$, $a=|A|=|A'|$, with $\gcd(a,210)=1$. The optimum simple connected planar cubic nowhere-zero proper edge-sum distinguishing order is $\Theta_{p,r}(\log P_{\min})$, uniformly in the orders, ranks and exponents of $A,A'$. The $r=1$ result is absolute on this entire complementary class; in particular this gives a uniform result for even orders $h=2a$ with $\gcd(a,210)=1$.

There is a common transfer from any connected loopless planar cubic multigraph of order $N$ to simple connected planar cubic graphs of order at most $385N$ whenever a certain bivariate polynomial $D_p(a,b)$ does not vanish. For every fixed $b=p^r$, the specialization $D_p(\cdot,b)$ is a nonzero polynomial. Thus only finitely many complementary orders for fixed $r$ need the all-order fallback. The branch bound is absolute, independent even of $r$, on these sufficient congruence classes:

| primary p | modulus | b residue | a residues sufficient |
|---|---|---|---|
| 2 | 7 | 1 | 2,3 |
| 2 | 7 | 2 | 3,5 |
| 2 | 7 | 4 | 4,5 |
| 2 | 31 | any of 1,2,4,8,16 | 3 |
| 3 | 13 | 1 | 4,5,7,8,9,10,11,12 |
| 3 | 13 | 3 | 2,3,4,6,7,8,11,12 |
| 3 | 13 | 9 | 1,2,4,5,7,8,11,12 |

In particular for p=2, $a\equiv3\bmod31$ works for every rank; for p=3, $a\equiv4,7,8,11,12\bmod13$ works for every rank. These are sufficient conditions only. The proof covers pairs with the SAME elementary p-primary type and with the other small-primary factor trivial. It does not assert absolute uniformity over every rank and residue, or cover non-elementary p-primary factors, both small-prime factors at once, or complementary 5/7-primary factors.

## 1. Elementary 2-primary boundary calculation

Use the definitions of cap, $W(x,s)$ (internal root sum prescribed), attachment $K(U,x)$ (root total different from the exterior total), and formal $A$-spike coordinates from [the cyclic C3-primary proof](primary3-cap-interpolation-agent70.md). For $V=\mathbb F_2^r$, simultaneous GL orbits of two boundary vectors are:
0. both zero;
1. first zero, second nonzero;
2. first nonzero, second zero;
3. both equal nonzero;
4. independent.

Represent them by $(0,0),(0,v),(v,0),(v,v),(v,w)$ in a two-dimensional plane. Type 4 is absent at rank 1. For $p=3$, use the six types of the earlier elementary proof, with separate type for negatives. In both cases for $U=(u,U_p), x=(e,x_p)$ the attachment is
$$
 K(U,x)=g_i+\sum_j f_{i,j}[2e=ju]\ (u\ne0),\qquad
 K(U,x)=z_i+v_i[e=0]\ (u=0),
$$
with $f_{i,0}=-g_i$, $v_i=-z_i$ when $x_p=0$ (types 0 and 2). Here $u,e$ lie in the complementary group A; division by 2 is ONLY performed on A. The target $K_*$ has $f_{0,2}=f_{3,2}=1$, $z_0=z_1=1$, $v_0=-1$, $v_3=1$ and all other independent coordinates zero. It is $[x=U]$ for $U\ne0$, $[x\ne0]$ for $U=0$.

The same four planar physical base caps, certified by sphere rotations, suffice. Perform same-subset inclusion-exclusion over A and $\mathbb F_p^r$. The A rational elimination and pivot/gcd checks are unchanged. Over $\mathbb F_2$ use ordinary binary row reduction and the five pair representatives (two coordinates suffice to test every residual equation). A selected subset contributes a signed monomial $a^{m-r_A}b^{m-r_p}$ times its residual indicators. The [binary C++ enumerator](../sims/elementary2_cap_profiles_agent70.cpp) implements exactly this, with no division by 2 on V. To form K from W, sum internal root labels and subtract the prohibited root total. For fixed incoming p-label zero, the type counts on V are $(1,b-1,0,0,0)$; for incoming nonzero they are $(0,0,1,1,b-2)$. The A summation and integer spike formulas are as in the cyclic proof. For binary joins, enumerate the four vectors in the representative plane at fixed pair $(U_p,s_p)$ and add $b-4$ to pair of types $(4,4)$ if $U_p\ne0$, or $(1,1)$ otherwise. For the exterior integration at fixed incoming $x_p$, enumerate the same four vectors $s_p$ and add $b-4$ to type 3 if $x_p=0$, or type 4 otherwise. For rank one, the absent type has coefficient $b-2=0$ whenever it could occur in a count for an actual pair. These are the exact polynomial multiplicities. All other A formulas agree with the earlier proof. The analogous p=3 multiplicities use the nine plane vectors.

The standalone [binary checker](../sims/elementary2_cap_interpolation_agent70.py) also establishes the smaller-class $\gcd(a,30030)=1$ transfer directly, without child cancellation: from 122 candidate recipes of at most four leaves and output indices at most 18 in magnitude, select 95 independent columns of order at most 29. Their 132 nonzero rows form 95 exact equality classes; 183920 exact bivariate grid checks prove those identities and safe support. The rank modulo 7 is full at complementary residue 5 for all b residues 1,2,4, so the determinant polynomial in a is nonzero for every fixed rank. The smaller class has branch $361N$ at nonexceptional a; full-rank modulo 7 also suffices at actual residues $a\in\{2,3,4,5\}$, $\{2,3,5,6\}$, $\{1,4,5,6\}$ respectively for b residues 1,2,4.

## 2. Child-safety cancellation for arbitrary elementary rank

Call a nonzero A spike safe when all prime factors divide 210. In this theorem all such multipliers are units on A. The binary convolution of safe profiles is valid for EVERY output spike, including unsafe ones; the only potentially invalid step of the subsequent exterior integration is evaluating the count of solutions $u'\ne0$ to $(2-j)u'=2e$ for unsafe nonzero $2-j$. Its error is linear in the convolution coefficient of index j, separately for each p-primary orbit type of $(U_p,s_p)$. The subtraction term writes precisely the negative of that convolution coefficient into output index $2-j$ for orbit type $(U_p,U_p-s_p)$. The transformation $(U_p,s_p)\mapsto(U_p,U_p-s_p)$ is a bijection on simultaneous GL orbits, with inverse itself. Zero-label clamping changes only index zero. Consequently if a rational combination of raw joins has all unsafe nonzero output spike coefficients zero, the erroneous exterior terms cancel identically BEFORE any group division. This is the linear cancellation lemma of A106, now applicable to either elementary primary factor of every rank. In rank one it applies on actual types, with absent types having zero multiplicities.

Take all raw binary-tree recipes of at most four leaves in the four bases, with final nonzero index magnitude at most 20 at the modular selection sample. Base and pair children are certified safe over gcd(a,210)=1; the only possibly unsafe proper child is a triple within a four-leaf base+triple. Augment the output matrix by one safety row for every unsafe spike of the triple, separately for each fixed outer base c=0,1,2,3. A column (c,t) carries the raw triple t coefficients in the rows for c; other columns have zero there. These constraints ensure that the weighted triple for each c is itself a safe virtual cap, since its own joins have safe base/pair children and the cancellation lemma applies. Then join c with that safe virtual triple. Every other final join already has safe children. Apply the lemma to the total linear combination, whose target is safe. Thus an augmented linear system with target $(K_*,0)$ is sufficient for exact physical interpolation on every A in the class. No raw unsafe triple is physically evaluated using its incorrect formal profile. This argument uses no group-specific coefficient beyond a,b.

## 3. Exact augmented bivariate certificates

Run from the repository root:

    python3 problems/group-sum-colouring-classification/sims/elementary_primary_safe_agent70.py 2
    python3 problems/group-sum-colouring-classification/sims/elementary_primary_safe_agent70.py 3

The [checker](../sims/elementary_primary_safe_agent70.py) imports the separate p=2 and p=3 exact base/profile modules. At $(a,b)=(1009,p^2)$ modulo $10^9+7$, it selects 181 candidate physical recipes as above. Greedy independent-column selection, followed by exact integer grid validation, gives:

| p | selected rank | nonzero rows | exact row classes | child-safety rows | integer recipe-point checks |
|---|---:|---:|---:|---:|---:|
| 2 | 117 | 170 | 117 | 24 | 258453 |
| 3 | 152 | 244 | 152 | 28 | 335768 |

The largest cap has 31 vertices, hence 46 internal edges. Separate degrees in a,b are at most the number of internal edges (forced root-sum row decreases each internal free-variable count by at least one; base integration adds at most one; a join adds at most two). Safety rows are lower-degree child profiles. This is an algebraic degree bound even for raw joins not themselves semantically valid. At EVERY integer point in the $47\times47$ grid $0\le a,b\le46$, verify all absent-row zeros, sampled row-equality identities, and all proper base/pair child safe supports. The target is zero outside the sampled row set and constant on every row class. Two successive univariate interpolation arguments prove the identities over the entire integer polynomial ring, not only the sample. In particular every required base/pair support is safe, and the set of child-safety rows is complete.

One representative per exact row class gives a square augmented polynomial matrix $M_p(a,b)$. Its determinant is nonzero at the selection sample modulo the prime, hence is a nonzero integer polynomial. Whenever it is nonzero over Q, solve for a common rational physical linear combination realizing target $(K_*,0)$, since the verified row identities imply the entire augmented system. The checker further computes the rank at every nonzero complementary residue for b residues modulo 7 (p=2) or 13 (p=3); the complete rank sets are the table above. Since $2^3\equiv1\bmod7$ and $3^3\equiv1\bmod13$, every elementary rank b has at least one full-rank complementary residue, proving $D_p(\cdot,b)\ne0$ for every fixed b. Additional exact checks at $(a,b)\equiv(3,1),(3,2),(3,4),(3,8),(3,16)\bmod31$ give full rank for p=2 and cover every elementary rank because $2^5\equiv1\bmod31$. No assertion of nonvanishing at all complementary integer orders is inferred from sample rank.

## 4. Transfer and sharp logarithmic order

For $D_p(a,b)\ne0$, the same virtual target $K_*$ gives the common degree-eight relay annihilator of the cyclic proof. This uses only the involutory negation matrix P and the all-ones matrix, not oddness of h; in particular P may have fixed nonzero labels in the even case. On the nonzero-total states the relay label matrix is P and on the zero-total states it is J-P; the characteristic calculation and nonzero constant coefficient apply at all h>=4. Each relay has at most 32 vertices (31-cap plus common vertex). Thus positive-length chains of at most eight relays give the desired graph replacement bound $N+8\cdot32(3N/2)=385N$. Simplicity, planarity and connectivity hold branchwise. For fixed b the finite effective bound on integer roots of the nonzero determinant polynomial (e.g. Cauchy bound after coefficient interpolation) leaves finitely many h=ab; [A34's all-order simple planar transfer](planar-simple-cubic-agent34.md) bounds every exceptional order, with rational coefficients common to the specified pair. This yields a constant depending only on p,r over the entire complementary class. Combine with the existing logarithmic multigraph detector and unrestricted logarithmic lower bound to obtain the stated sharp order. At h=2 or 3 the same-order nonisomorphic-pair statement is vacuous.

Scope: this extends the exact interpolation to even orders with elementary 2-primary factors and strengthens the elementary 3-rank result by removing complementary 11 and 13 via augmented safety. It does not remove 5,7 or solve the unrestricted absolute transfer for every rank/residue. Both profiles and certificates are exact C++/Python plus analytic gluing; no full Lean formalization is claimed. Independent review and scoped priority remain pending.
