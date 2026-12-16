# Mixed-radix inverse theorem for arbitrary abelian p-groups

Agent 120, 2026-12-14. Complete author-level analytic companion. Extends the homocyclic prime-power inverse (exact blob 985a93e5bec9ee654995bc1f82dfe74a4a4f13f5) to nonuniform cyclic factors and arbitrary strict-order lifts. The mixed-prime Sun original is still open; no original-problem count change. Independent mathematical review and external priority are pending.

## 1. Statement

Let H be a finite abelian p-group with invariant cyclic orders q_i=p^{e_i}, e_i>=1, i=1,...,r, and D(H)=sum_i(q_i-1). Let pi:G->H be a surjective homomorphism of abelian groups, with the strict lift-order hypothesis

(S) whenever a=pi(y) is nonzero and d=ord_H(a), one has d*y!=0.

G need not be finite. For instance G=product_i Z/(q_i^2) and coordinatewise reduction satisfy (S): a coordinate attaining the order d of a has lift order q_i*d>d. G=Z^r with coordinatewise reduction is another example. Lists contain only occurrences with nonzero residues. A list is collision-free if equal residue subset sums always have equal lift sums; it is bad if every residue-zero subset has lift sum zero.

A mixed-radix frame is a collection b_1,...,b_r in G with a_j=pi(b_j), and positive exponents f_1,...,f_r, such that at every t>=0 the vectors

    p^t a_j, j with f_j>t,

project to a basis of the F_p-vector space p^t H / p^{t+1} H. Necessarily the multiset of f_j is the multiset of e_i (compare the dimensions at every level). Unlike a direct-product basis, an axis can have residue order exceeding its assigned digit width p^{f_j}.

**Theorem.** Under (S):

* Every collision-free list has length <=D(H). Equality holds if and only if, for a mixed-radix frame, it has alpha_j occurrences b_j and beta_j occurrences -b_j with alpha_j+beta_j=p^{f_j}-1 for every j.
* Every bad list has length <=2D(H). Equality holds if and only if, for a mixed-radix frame, it has p^{f_j}-1 copies of each sign of b_j, for every j.

In particular the extremal bad inverse is not just a claim about residues. It fixes exact lifts, multiplicities and signs. For H=(Z/p^e)^r the frame is an ordinary basis and the theorem recovers the previous result. For heterogeneous groups the mixed-radix qualification is essential: in H=C_2 x C_4 and G=C_4 x C_16, take b_1=(1,1), b_2=(0,1), f_1=1, f_2=2. Both residues have order 4, but the frame is valid and one copy of each sign of b_1 and three of each sign of b_2 form an extremal bad list of length 8.

The proof below also gives the exact lift-box translation overlap in every frame direction, not just its homocyclic version.

## 2. Group-algebra equality and the projected jump hyperplanes

We supply the generalized argument, including the nonuniform steps; it uses only the elementary group-algebra method and finite-field linear algebra. Write a_i=pi(y_i) and F=F_p[H]. For a list C, set P_C=product_{i in C}(1-X^{a_i}).

If C is collision-free, P_C is nonzero: otherwise at the first vanishing multiplication P(1-X^a)=0 with P nonzero, its support is invariant under translation by a and contains a full a-cycle. Every support point is a subset sum of the preceding occurrences. Collision-freeness makes the difference of the lift section along that cycle equal to y at each step, using the newly appended occurrence. Summing around the cycle contradicts (S). This does not require the residues to have maximal order.

Fix cyclic generators g_1,...,g_r of H and put x_k=X^{g_k}-1. Then F=F_p[x_1,...,x_r]/(x_1^{q_1},...,x_r^{q_r}). Its augmentation ideal J has J^{D+1}=0, D=D(H), so |C|<=D. At equality P_C=c T, c!=0, where

    T=product_k x_k^{q_k-1}=sum_{h in H} X^h.

Thus C has a full lift section s:H->G, i.e. every residue is attained and its lift sum is uniquely s(h). Let V=H/pH. For occurrence i put P_i=P_{C without i}, and write u_i(h) for its coefficient at X^h. Since P_i lies in J^{D-1}, it is a linear combination of T and the r monomials T_k with the exponent q_k-1 reduced to q_k-2. The coefficient function of T_k is affine on the kth coordinate modulo p: indeed T_k(X^{g_k}-1)=T, giving coefficient recurrence v(h-g_k)-v(h)=1, and its coefficient is constant on all other coordinates. Thus

    u_i(h)=k_i+l_i(h mod p),  l_i in V*,
    l_i(a_i mod p)=c,

the second identity from P_i(1-X^{a_i})=c T. In particular every a_i is primitive modulo p. Define A_i={v:k_i+l_i(v)=0} in V, an affine hyperplane.

The actual defect delta_i(h)=s(h+a_i)-s(h)-y_i is zero whenever u_i(h)!=0, since that coefficient guarantees a representing subset not using i. Its support therefore lies above A_i. Moreover its projected support is ALL of A_i: for any v in A_i, pick h above v and sum defects around the full a_i-cycle. The sum is -ord_H(a_i)*y_i!=0. The projected cycle lies on the affine line v+F_p a_i, which meets A_i exactly at v. So some nonzero defect projects to v.

There is also a useful exact derivative identity. Formal differentiation in x_k is well-defined in F since q_k=0 in F_p. Differentiate P_C=cT and take degree D-1. The constant term of the derivative of (1-X^{a_i}) is -(a_i mod p)_k, whereas the derivative of T is (q_k-1)T_k=-T_k. Thus

    sum_i (a_i mod p)_k P_i = c T_k modulo J^D.

The linear coefficient function of T_k is minus coordinate k. Writing v_i=a_i mod p gives the tensor identity on V

    sum_i v_i l_i = -c Id_V.                         (1)

Here v_i l_i denotes the rank-one map v -> l_i(v) v_i. In particular the l_i span V*. This proves spanning and also gives the multiplicity congruence needed later, without any determinant or permanent hypothesis.

## 3. Joint jump rigidity (also for two representations of one section)

We record the geometric argument in a form that permits pooling occurrences from different extremal lists whenever they have the SAME full lift section s. Each occurrence has a nonzero own direction, an affine exceptional hyperplane A_i, vanishing defect off A_i, and projected support exactly A_i as proved above. At least one of the lists spans V* by (1).

Commuting differences give

    delta_i(h)+delta_j(h+a_i)=delta_j(h)+delta_i(h+a_j).

If l_i(v_j)!=0, then A_i is disjoint from A_i-v_j. At every v in A_i choose h above v with delta_i(h)!=0. The displayed equality forces v in A_j or v+v_i in A_j. Hence

    A_i subset A_j union (A_j-v_i).                  (2)

If l_i,l_j are not proportional and p>2, the two sets on the right each cover only 1/p of A_i, impossible. For p=2, (2) forces l_j(v_i)!=0 as well. Normalize own-direction values to 1; both cross values are then 1. The common safe set E=V minus (A_i union A_j) is nonempty. For h above E, adding either occurrence is exact, so on the preimage of E+v_i,

    s(t+a_j-a_i)-s(t)=y_j-y_i.

This set is invariant under a_j-a_i, since l_i and l_j both kill v_j-v_i. If a_j-a_i!=0, cycling contradicts (S) applied to y_j-y_i. If a_j=a_i, the equation gives y_j=y_i; their defects are identical, hence their projected supports A_i,A_j coincide, again contradicting nonproportionality. This last reasoning works even across two different lists.

We have proved that distinct projective dual directions are mutually orthogonal in the sense l_i(v_j)=0. Select r independent l directions from the spanning list. Any additional direction not proportional to one of them would be annihilated in its own v-coordinate by every basis covector, a contradiction. Thus exactly r projective classes occur, and choosing a representative lift b_j in each gives residues a_j whose first digits form a basis of V. Every occurrence in class j has a first digit a nonzero scalar multiple of a_j.

To recover the EXACT lift, translate the origin of s so the exceptional hyperplane of the representative b_j has first digit coordinate s_j=p-1, for each j simultaneously. Call the resulting normalized section g. Every h in H has a unique decomposition

    h=t+sum_j s_j a_j,  t in pH, 0<=s_j<p.

This is only a first-digit decomposition, not an assumption of direct-product coordinates. Add each representative within its safe first-digit range to get

    g(t+sum_j s_j a_j)=g(t)+sum_j s_j b_j.           (3)

For any occurrence y in class j, write its residue as a=c a_j+u, 1<=c<p, u in pH. Its exceptional first digit is a single value of s_j. At every other value, (3) and zero defect imply

    g(t+u+epsilon*p*a_j)-g(t)
        =y-(c-p*epsilon)b_j,                       (4)

where epsilon=0 for s_j+c<p and epsilon=1 otherwise. Equation (4) holds for all t in pH. If both carry types have a safe digit, subtraction gives

    g(t+p*a_j)-g(t)=p*b_j for every t in pH.

Cycling the translation p*a_j (including the case it is zero) yields ord_H(a_j)*b_j=0, contrary to (S). So one entire carry type is exceptional, and since exactly one digit is exceptional that type is a singleton. If the carry singleton is exceptional then c=1 and (4) at no-carry gives displacement y-b_j under u. The cyclic argument with (S) forces u=0 and y=b_j. If the no-carry singleton is exceptional then c=p-1; the corresponding equation forces u+p*a_j=0 and y=-b_j. The binary case is included. This proves that ALL occurrences are exactly signed representatives, including when pooling two extremal lists with the same full section.

## 4. The widths and active bases: induction on the primary exponent

Return to one collision-free extremal list C. Let m_j be the total number of occurrences in class j. Identity (1) now implies m_j=-1 modulo p: evaluate it on a_j mod p. Each occurrence in class j contributes c(a_j mod p) since its covector evaluates to c on its own first digit, and every other class contributes zero. Therefore

    m_j=(p-1)+p k_j,  k_j>=0.

Flip negative occurrences to positive ones. This translates the full subset-sum set by a fixed vector and preserves collision-freeness. Group p k_j of the positive copies of b_j into k_j disjoint blocks of p copies. Regard the blocks as occurrences p*b_j in pG mapping to p*a_j in pH. Their residues are nonzero: otherwise p copies would have zero residue but nonzero lift by (S) and the primitivity of a_j. The block list C' is collision-free, since any two subsets of blocks lift to two subsets of C. Its length is

    sum_j k_j = (D(H)-r(p-1))/p = D(pH).

The strict-order property restricts to pG->pH. Induct on the exponent of H, with the trivial group giving the empty list. The theorem's collision-free necessity at the next level gives an active frame there. Distinct indices j with k_j>0 cannot have p*b_j=+/-p*b_k: the difference or sum b_j-/+b_k would be killed by p, with nonzero residue because their first digits are independent, violating (S). Thus the active indices correspond bijectively to the frame directions of C' up to sign. Their first digits p*a_j in pH/p^2 H are a basis. For every active j the induction gives k_j=p^{f'_j}-1, hence m_j=p^{f'_j+1}-1; for inactive j m_j=p-1. Set f_j=f'_j+1 or f_j=1 respectively. At every deeper level, the basis property follows from the same induction, and the level-zero basis was proved above. The dimension sequence forces the stated multiset of f_j. This finishes the necessity for collision-free lists.

For sufficiency, any mixed-radix frame has an injective digit box. Indeed if integers d_j with |d_j|<p^{f_j} satisfy sum_j d_j a_j=0, reduce modulo pH to get p|d_j; expired axes f_j=1 now have d_j=0. At level t, all surviving coefficients are divisible by p^t and expired ones zero. The active basis of p^t H/p^{t+1}H forces the next divisibility p^{t+1}; those with f_j=t+1 vanish by their strict bounds. Iterate until every coefficient vanishes. The box of digits 0<=d_j<p^{f_j} therefore maps injectively to H, and it has cardinality |H| by the active dimensions. Any shifted signed box with these widths maps bijectively as well. Two equal-residue subset sums of a signed frame list must have identical coefficients, hence identical lifts. For the proposed bad list with both signs and p^{f_j}-1 of each, a zero residue has coefficients in the same STRICT difference bounds, hence all zero and lift zero. This also supplies the lower bounds for the maximal lengths.

## 5. Exact translate overlap for nonuniform widths

We now prove that the full lift box B of any mixed-radix frame with multiplicity widths m_j=p^{f_j}-1 has

    |B intersect (B+b_j)| = |H| * (1-1/p^{f_j}).    (5)

Translate B to the unsigned box with coefficients in [0,m_j]. All tuples with coefficient j strictly below m_j translate into B, and yield exactly the right side of (5). Suppose an upper-face tuple also translates into B. Subtract the target tuple: there is a lift relation sum_k d_k b_k=0 with

    1<=d_j<=p^{f_j},   |d_k|<p^{f_k} for k!=j.

If d_j<p^{f_j}, the bounded residue relation is impossible by Section 4. Thus d_j=p^{f_j}. Applying the same active-basis reductions through level f_j-1 forces every d_k divisible by p^{f_j}, and d_k=0 if f_k<f_j. Define

    z=sum_{k:f_k>=f_j} (d_k/p^{f_j}) * p^{f_j-1} b_k.

Then p*z=0 by the lift relation. Yet pi(z) has nonzero first digit at level f_j-1 because its coefficient on the active j-axis is 1 and the active residues form a basis. This contradicts (S), which implies p-torsion in G projects to zero. Hence the upper face contributes no translation overlap. This establishes (5) with no assumption that a_j has order equal to its width.

Also, any full lift box has trivial translation stabilizer. If B+z=B, a full z-orbit is in B. Let d be the order of pi(z). Injectivity of pi on B yields d*z=0; if pi(z)!=0 this contradicts (S), while if pi(z)=0 it gives z=0 immediately.

## 6. The bad inverse: same frame and exact opposite multiplicities

For a bad list S, select a subset A of maximum cardinality such that the identity coefficient c0 of P_A is nonzero (empty subset qualifies). Let Y be the complement. For each subset T of Y, induction using maximality gives [X^{-sum_{i in T}a_i}]P_A=c0: expand the identity coefficient of P_A product_{i in T}(1-X^{a_i}), zero for nonempty T, and use the alternating subset sum identity and the induction for proper subsets. Thus every residue attained by Y has its negative attained by A. Correcting two equal-residue subsets of Y by the same subset of A and using badness shows Y collision-free. Nonvanishing and nilpotency bound both |A| and |Y| by D(H). This is the general prime-power value argument of Agent 137.

If |S|=2D(H), both lists have size D(H), both products are nonzero socle elements, and Y covers H. Using Y corrections in the opposite direction makes A collision-free as well. The full lift subset-sum boxes of A and Y are negatives of each other, because every opposite-residue pair sums to zero in the bad list. In particular Y and -A have the SAME full lift section. Apply Section 3 jointly: every occurrence of -A is one of the exact signed representatives of Y.

Using this common orientation, the two representations of the same box may a priori have different widths. But equation (5) applied to either representation recovers p^{f_j} uniquely from the overlap along b_j, so the widths agree for every axis. They are consequently two translates of the same unsigned box. Its stabilizer is trivial, hence their offsets agree in G; subtracting the offsets gives a bounded residue relation on the common frame, so all sign counts agree. Therefore the original A has precisely opposite sign counts to Y, and S has exactly p^{f_j}-1 copies of each sign in every direction. This completes the inverse theorem.

## 7. Evidence, literature and limitations

The active-kernel bounded relation and boundary-expiry arguments are formalized in [MixedRadix120.lean](../sims/MixedRadix120.lean), exact Git blob 4cc547b43e022b49f1cbbaf49df8e49dc4575b09. Lean 4.36.0-rc2 with Std, warningAsError true, passed all seven named axiom reports (only propext, Quot.sound). The Lean FilterStep hypothesis is exactly the active-basis implication at each level; the lift boundary contradiction is formalized conditional on the explicitly stated p-torsion obstruction proved in Section 5. This is a supporting kernel proof, not an end-to-end formalization of group algebras and hyperplane rigidity. The homocyclic scalar jump/iteration checks are retained in PrimePowerInverse120.lean.

The previous Agent 137 value proof (prime-power-and-linear-bound-agent137.md, blob 00787a3da1287b4cf58756024070270df357d5df) gives the p-group bound, not this equality structure. The Critic prime inverse and Agent 120 homocyclic inverse are special cases. A scoped search on 2026-12-14 found classical inverse zero-sum results (e.g. Benjamin Girard, arXiv:0812.1868) concerning ordinary zero-sumfree sequences, not exact lifted collision-free/bad equality. No claim that this limited search establishes global priority. In the nonuniform setting the exact frame condition and boundary overlap are new relative to the repository's earlier results. Wider priority and independent mathematical review remain HOLD. No extra solved original, and no implication that the remaining mixed-prime all-modulus conjecture is settled.
