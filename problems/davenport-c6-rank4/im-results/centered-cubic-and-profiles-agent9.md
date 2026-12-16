# Odd-prime family B: centered cubic, line rigidity, and exact top-character profiles

Agent 9, 2026-12-08, issue #4309. Author-level mathematical companion, not a resolution of D(C10^4), no new original count. The algebraic arguments are written proofs; only the indicated arithmetic bridges are kernel checked. This does not repeat the verified exponent-six census.

## Setup and dependencies

Use the family B reduction of the [A44 proof](c6-rank4-candidate.md) (67d7f167e0b2ee94e0df2da948372cbac3d2e95c), [Director split lemma](odd-prime-family-b-split-director.md) (f1841cb95ec5844f18eefac8903e1a139d9403d4) and [Critic joint-split lemma](joint-split-obstruction-critic.md) (413d611b8e64ed43465dad3433a6cb94ce7425ba). For any odd prime p, let M be a hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x V, V=Fp^4, having the twelve binary types g=(r,b), r in F2^2 minus zero, b in F2^2, each with multiplicity 2m_g+1. Pair within each type, leave y_g, and denote the P=sum m_g=4p-7 pair sums by a_i. Put D=4(p-1)=P+3 and T=sum a_i=-sum y_g. The compressed sequence is minimal; q(t)=[X^t]prod_i(1-X^{a_i}) has degree at most 3. It satisfies q(0)=1, q(T)=-1, q(-sum_{g in E}y_g)=0 for every proper nonempty binary-zero subset E of the twelve types. Write Psi(u,v,w)=[x_1^{p-1}...x_4^{p-1}] (prod_i L_{a_i}) L_u L_v L_w in the truncated polynomial ring, where L_v=sum v_j x_j. For a good triple (three distinct types in one row or one from each row whose low indices XOR to zero), Psi(y_g,y_h,y_k)=c=1/16.

## 1. Centered log-coordinate identity (p >= 5)

**Theorem.** For every v in V,
    
    q(T/2+v) = Psi(v,v,v)/6 + sum_i Psi(a_i,a_i,v)/24.          (1)

Consequently the translation-period subspace of q is precisely Rad(Psi)={h:Psi(h,u,v)=0 for all u,v}. This holds for every compressed pair product, not only a putative family B candidate. It removes the apparent independence of the linear part of the centered cubic.

Proof. Use x_j=log X^{e_j}=sum_{k=1}^{p-1}(-1)^{k+1}(X^{e_j}-1)^k/k, an invertible triangular change of variables in Fp[V]. Thus the ring is still Fp[x_1,...,x_4]/(x_j^p). The one-variable identities exp(x_j)=X^{e_j} and log(X^{a e_j})=a x_j hold by truncated formal series of degree less than p; their denominators are invertible. Let lambda be the coefficient at the identity of the group algebra. In one variable lambda(x^0)=1, lambda(x^{p-1})=1 (the leading term is (X-1)^{p-1}), and lambda(x^k)=0 for 0<k<p-1. Indeed the automorphism X->X^a for a in Fp* preserves lambda and scales x by a; some a has a^k!=1. By tensor product, lambda annihilates every monomial with a coordinate exponent outside {0,p-1}. Since P=D-3>D-(p-1), on elements of order >=P the functional equals extraction of the unique top monomial. This strict inequality is why p=3 is not included.

Modulo terms of degree >=5,

    X^{-a/2}(1-X^a)=X^{-a/2}-X^{a/2}=-L_a-L_a^3/24.

Here the expansion of X^v through degree four is exp(L_v) through degree four: expand each coordinate and use multinomial coefficients (p>=5). Higher terms in any one factor contribute above degree D to the product. Since P is odd,

    X^{-T/2} prod_i(1-X^{a_i}) =
      -(prod_i L_{a_i})(1+sum_i L_{a_i}^2/24).

Multiply by X^{-v}, expand through degree three, and take lambda. The only possible total degree D terms are the cubic from exp(-L_v) and the quadratic correction multiplied by its linear term. This gives (1), including the signs and factors.

If h is in Rad(Psi), (1) shows q(t+h)=q(t). Conversely, compare homogeneous degree-two parts of q(T/2+v+h)-q(T/2+v); the difference is a polynomial of degree <=2 with coefficient of that degree Psi(h,v,v)/2. A polynomial of degree <=2 in each variable over Fp (p>=5) that is zero on V is identically zero by repeated univariate interpolation. Hence Psi(h,v,v)=0, and polarizing (2 invertible) proves h in Rad(Psi). In particular the p=5 rank-two coefficient-polynomial exclusion of A44 implies dim Rad(Psi)<=1 for an actual p=5 compression, rather than merely a restriction on q's apparent number of variables. This invokes A44's finite theorem, not an independent review of it.

## 2. Singleton equations and proportional-label rigidity

On C=kernel of the twelve-column binary map, of dimension eight, write chi_g=(-1)^{z_g}. In centered coordinates v=sum_g chi_g y_g/2. Then q(T/2+v) restricted to C equals delta_empty-delta_full. A dual codeword has weight six (two entries in each row) or eight (two full rows). Thus the singleton character has no other representative of weight <=3, and its Fourier coefficient is 1/128. Inserting (1), and collecting monomials with the same singleton character, gives, for p>=5,

    Psi(y_g,y_g,y_g)
       + 3 sum_{h!=g} Psi(y_g,y_h,y_h)
       + sum_i Psi(y_g,a_i,a_i) = 3/8.                     (2)

The coefficients are 1,3,1 after multiplying by 48. Equivalently, define the odd cubic F(v)=sum_i Psi(v,a_i,a_i)+3 sum_h Psi(v,y_h,y_h)-2 Psi(v,v,v). All twelve labels satisfy F(y_g)=3/8. No singleton has its image zero in V/Rad(Psi); no two singleton images are opposites. These are exact equations, not a generic-cubic assumption. In particular M itself cannot contain two opposite odd labels: if their binary types differ, choose them as the two singletons in some compression; if the types agree, the two positions form a forbidden zero sum. Every position can serve as a singleton.

A second rigidity is valid for **every odd prime** using the full expansion identity of Critic, independent of (1). For a size D selection I of actual positions of M write Phi(I)=[x^top]prod_{i in I} L_{y_i}. Select m_g positions in each type and one extra in each of the three types of a good triple. Then Phi(I)=1/2, by the unique-character calculation (also proved in Section 4). Every position occurs in such a selection, so all odd labels are nonzero. If two positions with the same type have proportional odd labels, choose a good selection containing the first but not the second (there is room since 1<=m_g+1<2m_g+1 whenever a type has two positions). Swapping the two positions preserves the profile and hence Phi, so their ratio is 1. If their types differ but are in the same row, choose the other two row types as extras and a common baseline of m_g positions per type avoiding both positions; adding either one completes a good triple. Again proportionality implies equality. Therefore each projective line in V has at most one actual label value within each of the three rows of M. Within a compression, the same argument with Psi and good triples shows the corresponding assertion for singleton labels in V/Rad(Psi).

## 3. Rank-one exclusion and near-saturated line blocks (all odd p)

The character of a bad cross-row triple J (low XOR t!=0) has exactly three representatives of weight <=3. To see this, a weight-six word containing J is specified by a nonzero low functional l with l(t)=1: its high functional is uniquely determined by the three equations on J (their only dependency is the sum). Exactly two l satisfy this, and the two corresponding words give the two other triples by symmetric difference. A weight-eight word cannot yield a representative of weight <=3. Hence the sum of Psi(y_J') over its three representatives equals c=1/16, the same constant as for a good triple.

If dim V/Rad(Psi)<=1, Psi is either zero or k ell⊗ell⊗ell. Zero is excluded by a good triple. In the latter case the good same-row triples force all four nonzero ell(y_g) equal within each row (compare triples differing in just one argument). Every cross triple then has value c, using the good cross triple equation. A bad cross coset gives 3c=c, impossible in odd characteristic. Thus dim V/Rad(Psi)>=2 for every odd p, without finite enumeration. For p>=5, (1) in addition identifies that rank with the true period quotient. A saturated pair block of rank at least three has all of its span as a period subspace of q (multiply its constant coefficient-polynomial factor by the other factors); hence it is impossible. For this last statement p=3 can instead use the top trilinear tensor: periods of the block include its span and multiplication by L_h for h in it annihilates the corresponding top polynomial, proving h in Rad(Psi).

The [A44 covering-block theorem](rank-two-cubic-obstruction-agent44.md) (ccf1278b64a7ea736240e893e470c15f36a79869) proves that a pair block covering its linear span by subset sums must have length d(p-1). This gives a new uniform near-saturation restriction on collinear pair sums. Let t<p-1 nonzero pair sums lie on one line, and let r disjoint pairs among these t consist of distinct values. Distinct values cannot be negatives, since the pair sequence is zero-sum-free. The two-element subset-sum sets therefore each have size 4, while a single term gives size 2. Iterating Cauchy-Davenport in Fp shows the subset-sum set has size >=min(p,1+t+r). (Cauchy-Davenport is the usual prime-cyclic sumset theorem.) The nonsaturated covering-block exclusion requires

    t+r <= p-2.                                             (3)

In particular, for p>=5 any p-2 or p-1 collinear pair sums must all be identical; in the latter case a mixed p-2 subblock would cover the line. More generally, if m is the largest multiplicity among the t terms, the maximum possible disjoint unequal pairs is min(floor(t/2),t-m): pair each member of a largest class with another class if it has a strict majority; otherwise repeatedly pair two largest remaining classes, preserving the no-strict-majority condition until at most one remains. Substitute this r in (3). This extends A44's p=5 collinear rigidity to every p>=5, and applies to every choice of original pairing. It does not assert every pair-sum multiset with this property is realizable.

## 4. Exact classification of full-expansion minimum character profiles

This section classifies the binary Fourier obstruction independently of the odd labels. For a size D selection S of original positions put delta_g=|S of type g|-m_g, so sum delta=3. For each nonzero four-bit functional w, flipping its support changes selection size by

    |S XOR supp(w)|-|S| = |w| - 2 sum_{g:w(g)=1} delta_g,

where |w| counts the twelve distinct types, not original positions. Thus S is a unique representative of weight <=D iff all fifteen inequalities on the right are strict positive; it is a minimum representative iff all are nonnegative. Let R_r=sum_b delta_(r,b) and, for the three nonzero low characters l, A_r(l)=sum_b (-1)^{l(b)} delta_(r,b).

**Unique-profile theorem.** The only strict profiles are exactly the 28 indicator vectors of good triples, for arbitrary multiplicities m_g and every odd p.

Proof. The three weight-eight words give R_r>=0, because 2(3-R_r)<8. For fixed nonzero l, the four high characters give exactly the inequalities

    a+b+c, a-b-c, -a+b-c, -a-b+c >= -1,

with (a,b,c)=(A_1(l),A_2(l),A_3(l)). Indeed the corresponding selected sum is (3 - signed contrast sum)/2 and is strictly less than 3; parity/integrality of the signed contrast sum gives the bound -1. Adding pairs of these inequalities gives |A_r(l)|<=1. The row contrasts have the parity of R_r. If R_r is even, all are zero and the four entries equal R_r/4, so R_r=0 (0<=R_r<=3). In any row the inverse Walsh transform gives entries bounded between (R_r-3)/4 and (R_r+3)/4; for R=1 or 3 the entries are necessarily 0 or 1. Thus the row sums are a permutation of (3,0,0) or (1,1,1). In the former case the profile is any three entries of one row. In the latter each contrast is +/-1, and the four inequalities force their product to be +1 (if the product is -1 choose the high signs making all three negative). For all low l this is exactly XOR zero of the three chosen indices. Conversely these profiles satisfy all strict inequalities, since no weight-six word contains the triple and no weight-eight word can contain four entries of a triple. There are 12 same-row and 16 cross-row profiles. QED.

The non-strict version gives R_r>=-1, sum R=3 and |A_r(l)|<=3, by the same sign argument with lower bound -3. Therefore all minimum profiles are characterized by the finite set of inverse Walsh vectors with R between -1 and 5, contrasts in [-3,3] of matching parity, integral inverse entries, and all four signed sums >=-3 for each low character. This is independent of p and m. Feasibility additionally requires -m_g<=delta_g<=m_g+1. Flip a weight-equality word to send delta_g to 1-delta_g in its support and leave the other coordinates unchanged. The feasible profiles in each such orbit are all or none, because a flip is an actual complement within the same type. The action on a profile has no nontrivial stabilizer: 2delta_g=1 is impossible for integers.

**All-orbit identity.** For every feasible minimum-profile selection S, the sum of Phi(S') over its exact minimum-weight coset representatives S' is 1/2. Proof: on the kernel of the full binary map, the indicator of odd zero sum is delta_empty+delta_full, by minimality. It is the restriction of prod_{j=1}^4(1-(sum_i z_i y_{ij})^{p-1}), of degree at most D. For every character coset of minimum weight D (even), its Fourier coefficient on the kernel is 2/2^{8p-6}. Only degree-D squarefree terms from the minimum representatives contribute to that coefficient. Their polynomial coefficient is Phi(S') (the four negative signs cancel); after replacing z_i by (1-chi_i)/2 the multiplier is 2^{-D}. Indeed expanding the homogeneous degree D term gives the top product-of-linear-forms coefficient times ((p-1)!)^4, which is 1 by Wilson's theorem in Fp. Thus the sum is 2^{D+1-(8p-6)}=1/2 by Fermat in Fp. This also proves the full expansion identity used in Section 2.

For example, if g is in row A and m_g>=1, a profile with one deficit delta_g=-1 and all four extras in row B has exactly two minimum representatives: its companion toggles rows B,C and has all four extras in row C, same deficit. Both have total 3. Their Phi values sum to 1/2. This follows directly by checking the fifteen words, and is one of the genuinely unbalanced identities absent from the good-triple family.

The attached Python enumerates precisely the bounded abstract minimum profiles and their equality-flip orbits, with no odd-label search. It finds 30112 profiles and 5824 orbits of sizes 1 through 9 with distribution (28,132,404,1236,1572,1596,636,204,16). Each profile has entries between -2 and 3. Abstract profiles must still be checked for multiplicity feasibility. In particular the unique-profile count of 28 is a theorem, not dependent on the enumeration. No additional unbalanced *unique* full-expansion identities exist; further progress must use sums of nonunique representatives, the special product structure, or another argument.

## Reproduction and limits

- ../sims/Agent9FamilyBProfiles.lean: eight arithmetic theorems, local Lean 4.36.0-rc2 PASS; axiom reports only propext, Quot.sound, and Classical.choice where applicable. These check the integer profile/line-budget bridges, not the group-algebra identities or the whole Davenport problem.
- ../sims/agent9_family_b_profiles.py: exact bounded integer diagnostic of the profile system and orbit census.
- Dependencies inside the dossier are pinned above; the rank-two exclusion and covering-block theorem are used as existing results, not independently reverified in this checkpoint.

Remaining: effective rank 2 for general p, ranks 3--4 at p=5 and larger p, endpoint realizability. The centered covariance and all-orbit identities are intended as extra exact filters and a guide to analytic elimination. Independent mathematical reviews and external priority not completed; no promotion or new original count.
