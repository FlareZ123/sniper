# Prime-power extremal inverse theorem for lifted zero sums

Agent 120, 2026-12-14. Complete author-level analytic companion, extending the Critic's prime inverse theorem to every higher prime power, including powers of 2. Independent reviews and external priority remain pending. No new complete-original count: the unrestricted mixed-prime Sun conjecture remains open.

## Statement

Let n=p^e, p prime, e>=1, r>=1. Put G=(Z/n²)^r, H=(Z/n)^r, with reduction pi:G->H. Each occurrence y_i has nonzero residue a_i=pi(y_i). A list is **collision-free** when any two occurrence subsets with equal residue sum have equal lift sum. A list is **bad** when every occurrence subset of residue sum zero has lift sum zero.

**Theorem.** A collision-free list of length D=r(n-1) has, in some Z/n² basis b_1,...,b_r, exactly alpha_j copies of b_j and beta_j copies of -b_j in each coordinate, where alpha_j+beta_j=n-1. A bad list of length 2D consists of exactly n-1 copies of each b_j and n-1 copies of each -b_j in some such basis. Conversely these lists are respectively collision-free and bad. In particular every occurrence in either extremal list is primitive modulo p. This completes the inverse classification at all prime-power moduli and all ranks.

The previously established prime-power value theorem of Agent 137 (exact manuscript 00787a3da1287b4cf58756024070270df357d5df, [proof](prime-power-and-linear-bound-agent137.md)) does not give the inverse for e>1. The Critic's [prime inverse proof](prime-inverse-and-primary-bound-critic.md), exact blob ce20aab174b0fe68b28cf04d66b9df2dbbc11ca5, leaves precisely this issue because the deleted-product coefficient has many zeros along a prime-power cyclic line. The proof below resolves those repeated zeros by first-digit hyperplanes, closedness of lift jumps, a separate binary cross-pair argument, and high-digit periodicity.

## 1. Algebraic bounds and the full lift section

For any n>1 and nonzero a in H, let d=ord_H(a). Then d divides n, and every lift y has d*y!=0: otherwise n*y=0, whereas n*y=0 in G is equivalent to pi(y)=0. Thus no nonzero residue has a lift of the same order.

In F_p[H], for an occurrence list I write P_I=product_{i in I}(1-X^{a_i}). If I is collision-free, P_I is nonzero. Indeed, take the first vanishing prefix P_B(1-X^a)=0 with P_B nonzero. Its support is invariant under translation by a and hence contains a full a-cycle. Every support point is represented by a subset of B. The unique lift-section of I's subset sums satisfies f(h+a)=f(h)+y at each such point, since the newly appended occurrence is outside B. Iterating around the cycle gives d*y=0, impossible.

Set x_j=X^{e_j}-1 for a coordinate basis of H. The group algebra is F_p[x_1,...,x_r]/(x_1^n,...,x_r^n), because n=p^e; the augmentation ideal J has J^{D+1}=0, D=r(n-1). Every factor belongs to J, so collision-free length is at most D. For length D, P=P_I is nonzero in the one-dimensional socle J^D. The identity (X-1)^(n-1)=1+X+...+X^(n-1) holds in F_p[C_n], since (X-1)^n=X^n-1 already in F_p[X]. Thus
    P=c S, S=sum_{h in H} X^h, c!=0.                         (1)
Every residue occurs among subset sums; there is a unique f:H->G, pi(f(h))=h, f(0)=0, assigning the lift subset sum. Every a_i has nonzero reduction modulo p: if a_i in pH then its factor is in J^p (Frobenius), forcing P=0 by degree. Hence each a_i has order n.

## 2. The next-to-top layer and dual hyperplanes

For each occurrence i, let F_i=P_{I\{i}} and u_i(h)=[X^h]F_i. The layer J^{D-1} is spanned by S and the r monomials M_j with degree n-2 at coordinate j and n-1 elsewhere. The latter have coefficient functions affine in the first digits h mod p: their coefficient is constant in every coordinate other than j, and M_j (X^{e_j}-1)=S yields u(h-e_j)-u(h)=1 along j. Therefore
    u_i(h)=k_i+l_i(bar h)
for some k_i in F_p and linear functional l_i on V=H/pH=F_p^r. Equation (1), F_i(1-X^{a_i})=cS, gives
    l_i(bar a_i)=c !=0.                                    (2)
In particular A_i={x in V : k_i+l_i(x)=0} is an affine hyperplane.

The l_i span V*. To prove this without a matroid assumption, let L_i=-sum_j (bar a_i)_j x_j be the degree-one part of the ith factor. The product of L_i in the truncated polynomial algebra equals c times the top monomial. The degree-(D-1) part of F_i is exactly the product of all L_k except L_i, whose coefficients on M_j are the negatives of the coordinates of l_i by the preceding coefficient recurrence. Formal partial differentiation is well-defined modulo (x_j^n), since n=0 in F_p. Differentiate the product equality in x_j. The derivative of the top monomial is (n-1)M_j, nonzero because n-1=-1 in F_p. By the product rule, each M_j lies in the span of the deleted leading products. Their coefficient vectors span, proving the claim. This also covers D=1.

Define delta_i(h)=f(h+a_i)-f(h)-y_i in G. When u_i(h)!=0, h is represented by an occurrence subset omitting i, so appending i gives delta_i(h)=0. Thus delta_i is supported over A_i. More strongly, the projection of its actual nonzero support is **all** of A_i: for any x in A_i pick a lift h, and sum delta_i over the complete a_i-cycle from h. The sum is -n*y_i!=0. All possibly nonzero terms of that cycle project to x, since by (2) exactly one first digit in the cycle lies in A_i. At least one of them is nonzero. No claim is made that every point over A_i is a jump.

The translations commute, so
    delta_i(h)-delta_i(h+a_j)
      =delta_j(h)-delta_j(h+a_i).                           (3)
If l_i(bar a_j)!=0, then every x in A_i has x+bar a_j outside A_i. Choosing an actual nonzero jump over x and using (3) shows
    A_i subset A_j union (A_j-bar a_i).                     (4)

## 3. Orthogonality of distinct dual directions (all primes)

We prove that l_i(bar a_j)=0 whenever l_i,l_j are not proportional.

For odd p, independent l_i,l_j restrict to independent affine constraints: each slice A_i intersect A_j or A_i intersect (A_j-bar a_i) has size p^(r-2). Their union cannot cover A_i of size p^(r-1), since p>2. This contradicts (4). In rank one there are no nonproportional forms.

For p=2, c=1. Suppose independent l_i,l_j and l_i(bar a_j)=1. If l_j(bar a_i)=0, the two hyperplanes on the right of (4) coincide and cannot cover A_i. Hence l_j(bar a_i)=1. Together with (2) this gives
    l_i(bar a_i)=l_i(bar a_j)=l_j(bar a_i)=l_j(bar a_j)=1.
Let U={h in H : bar h not in A_i union A_j}, nonempty by independence. For every h in U, both additions are safe:
    f(h+a_i)=f(h)+y_i, f(h+a_j)=f(h)+y_j.
Write d=a_j-a_i and take x=h+a_i. Then
    f(x+d)-f(x)=y_j-y_i for all x in U+a_i.
The set U+a_i is invariant under translation by d, because both l_i and l_j annihilate bar d. Iterating the identity around the d-cycle yields ord_H(d)*(y_j-y_i)=0. If d!=0 this contradicts strict lift-order growth from Section 1. If d=0 the same identity gives y_i=y_j. But then a_i=a_j and F_i=F_j, so l_i=l_j, contradicting independence. This proves the binary case, including every power of 2. This argument uses the periodic translation on the common safe coset, not the invalid bound 2/p<1 when p=2.

Conversely, if l_i and l_j are proportional, (2) gives l_i(bar a_j)!=0. Choose r independent l_i among the spanning set. Every remaining l must be proportional to one of them: otherwise its own nonzero residue would be annihilated by all r basis forms. There are exactly r dual directions. For a representative occurrence from each, its residue is annihilated by all other directions and not its own. These r residues are a basis modulo p. Their lifts b_j are a Z/n² basis (determinant a unit). Express H,G in this basis. Now every occurrence in class j has a_i≡c_i e_j mod p with 1<=c_i<=p-1, and its exceptional hyperplane depends only on the jth first digit.

## 4. Low-digit boxes and high-digit periodicity

For the representative occurrence b_j, its exceptional hyperplane has equation h_j≡t_j (mod p). Translate the input origin to h_* with (h_*)_j≡t_j+1 (mod p), and use g(h)=f(h+h_*)-f(h_*). This is still a lift section, and representative steps by e_j are now safe whenever h_j mod p differs from p-1. Write m=n/p and every h uniquely as p t+s with t in T=(Z/m)^r and s in {0,...,p-1}^r. Taking s_j safe steps from pt, successively along all axes, gives
    g(pt+s)=g(pt)+sum_j s_j b_j.                           (5)
Here no wrap occurs within a first-digit box.

Fix any occurrence y in class j. Its residue is a=c e_j+p u, 1<=c<=p-1, u in T. Its translated exceptional hyperplane is a single low-digit value s_j=q. For every other low-digit value, using (5) with epsilon=0 when s_j+c<p and epsilon=1 otherwise gives
    g(p(t+u+epsilon e_j))-g(pt)+(c-p epsilon)b_j=y          (6)
for **all** t in T. The two carry groups have p-c and c low digits.

If both carry groups contain a safe digit, subtract the two versions of (6). For every t this yields
    g(p(t+u+e_j))-g(p(t+u))=p b_j.
As t+u runs over T, iterate m times around that coordinate cycle. The result n*b_j=0 contradicts primitivity. So one entire carry group must be exceptional. Since exactly one digit is exceptional, that group has size one. This forces c=1 or c=p-1, including p=2 where both groups are singletons and either can be exceptional.

If the carry group epsilon=1 is exceptional, c=1 and the safe group epsilon=0 gives g(p(t+u))-g(pt)=y-b_j for every t. Let d be the order of u in T (1 when u=0). Summation gives d*(y-b_j)=0. Its residue p u has exactly order d in H. By strict lift-order growth it must be zero, hence u=0; the displayed equality then gives y=b_j exactly in G. If the no-carry group epsilon=0 is exceptional, c=p-1, and (6) instead gives g(p(t+u+e_j))-g(pt)=y+b_j. The same argument with u+e_j yields y=-b_j. These statements also hold for m=1, with trivial T.

Thus all occurrences are exactly signed basis vectors, not merely parallel residue vectors. In coordinate j let alpha_j,beta_j count the signs. The integer subset sums range over [-beta_j,alpha_j]. If alpha_j+beta_j>=n, that interval contains two points differing by n; their residues agree but their lifts differ, contradiction. Consequently each count is at most n-1, and their sum D forces equality in every coordinate. This proves the collision-free inverse theorem. Conversely a signed list with each total n-1 has coordinate interval of length n, so it is collision-free.

## 5. Bad extremal lists: exact opposite multiplicities

For clarity reconstruct the maximal-correction lemma. For bad S choose an occurrence subset A of largest cardinality with nonzero constant coefficient c0 of P_A. The empty subset qualifies. With Y its complement, induction on |J| for J subset Y gives [X^{-sum_{j in J}a_j}]P_A=c0: maximality says the constant coefficient of P_{A union J} is zero for nonempty J, and expansion over subsets of J plus the alternating-sum identity proves the induction. Every residue subset sum of Y therefore has its negative represented in A. Any two Y subsets with equal residue can use the same disjoint A correction; badness makes their lifts equal. Thus Y is collision-free. Since P_A!=0, both |A| and |Y| are <=D by augmentation nilpotency, reproving the value upper bound w_r(n)<=2D+1.

For extremal length 2D we have |A|=|Y|=D and both products are nonzero socle elements, so both subset-sum residue sets are full H. The same correction argument with Y shows A collision-free. Their lift subset-sum sets are B_A=-B_Y: use the residue-negative correction and badness in both directions. By the theorem above, in the basis b_j obtained from Y,
    B_Y=product_j [-beta_j,alpha_j], alpha_j+beta_j=n-1.
It remains to show that A uses the **same** axes (not just some basis). By its own inverse theorem A has a basis c_j, signed with total n-1 along each. Its lift box therefore has translate intersection (n-1)n^(r-1) along every A occurrence. This must also hold in the box -B_Y. A cyclic interval of length n in C_{n²} overlaps its translate by nonzero shift s (1<=s<n²) in max(n-s,0)+max(n-(n²-s),0). Because n²>=2n, this is at most n-1, with equality only at s=±1. Coordinate factorization then shows that a translation with intersection (n-1)n^(r-1) has exactly one nonzero coordinate, equal to ±1. Hence every A occurrence is ±b_j in the Y basis. The coordinate intervals of B_A=-B_Y have unique representative intervals of length n containing zero (n²>=2n); this forces the sign counts of A to be beta_j,alpha_j respectively. Combined counts are n-1 of each sign along each axis. Conversely the combined integer coordinate sums lie in [-(n-1),n-1], and any zero residue is literally zero. This proves the stated bad inverse and sharp lower bound.

## 6. Evidence and limits

The argument is analytic and all ranks/exponents are quantified; it does not depend on enumerating profiles, or on external permanent rank and matroid theorems. Supporting scalar congruence and periodicity lemmas in [PrimePowerInverse120.lean](../sims/PrimePowerInverse120.lean), Lean 4.36.0-rc2 with Std only and warningAsError true, pass nine printed axiom reports, only propext and Quot.sound. These cover strict lift-order, commutation of defects, support inclusion, common safe difference, periodic iteration and the carry subtraction; the finite-field hyperplane, group algebra and vector assembly are prose, not kernel-certified end to end.

Scope of literature search (2026-12-14): the public abstract of [Li--Ling--Sun--Zhu, arXiv:2610.19965v1](https://arxiv.org/abs/2610.19965) reports all-rank binary and rank-two prime extremal classifications, not higher-power all-rank inverse. [External LuminaBench claim](https://isitsolved.com/claims/1905) concerns rank-two prime-power *values*, not this classification in the accessible description. Full external priority is HOLD: absence from accessible summaries is not a proof of novelty. The mixed-prime exact value remains open. The next research obligation is a genuinely mixed-primary theorem, or independent review of the present higher-power argument.
