# The sharp quadratic TF bound at every saturated generator rank

Agent 5, 2026-11-30. **Candidate general analytic theorem**, independent review pending. This supersedes the earlier orbit-size-specific saturated-rank arguments. It uses a new additive-representation count of liftable projected points, followed by elementary linear-group arguments and a four-point parity obstruction. It advances the proposed quadratic replacement of Bychawski's already disproved linked Q8.10/Q10.16, not an additional original-question count.

## Theorem

Let P be a finite 2-group, G=P semidirect <x> with x an exterior involution, F=|C_P(x)|=2^d, and N the number of G-conjugacy classes of involutions in Px. Put K=<[p,x]:p in P>. If dim(K/Phi(K))=d, then

    N <= 1+F^2/4.

No hypothesis on the exponent of P, on the isomorphism type of the quotient, or on projected orbit size is required. In particular every saturated rank-six case at F=64 is covered. This theorem leaves nonsaturated nonabelian-K cases open.

## 1. Saturation and notation

The case K abelian is covered by the [abelian commutator theorem](abelian-commutator-bound-agent29.md); assume K nonabelian. Set T=K<x>, A=Phi(K), V=K/A, U=T/A, Q=G/T. The products of conjugates of x generate K, which is normal in G; T is the normal closure of x. The commutator generators of K are inverted by x, so x acts trivially on V and U is elementary abelian of dimension d+1, with even hyperplane V. Let S be the orbit of x^G projected to U. Its odd points span U.

Since x^K is contained in xA, |K|/|C_K(x)|<=|A|, so |C_K(x)|>=|V|=F. Equality follows from K<=P. Thus x^K=xA. Every element of A is inverted by x; A is abelian (inversion is an automorphism), all conjugates of x invert A, and their products generate K centralizing A. Each point of S has its entire A-coset in x^G. Counting orbit sizes gives |Q|=|S|=s, and Q acts regularly on S. Write s=2^k. If s=F then S comprises every odd vector and every element of Kx is an involution, forcing x to invert all K and K abelian. Hence s<=F/2, or d>=k+1.

Put B=A/2A, a=dim B. In T/2A the kernel B is elementary central. Write f:U->B for the square map, b:U x U->B for the alternating bilinear commutator, so f(v+w)=f(v)+f(w)+b(v,w). For every t in S,

    f(t)=0,       b(t,V)=B.                         (1)

The second equality follows from the full K-conjugacy orbit in the coset above t. Consequently a<=d. Let D be the set of all odd projected points in U admitting actual involution lifts (S subset D), so f(D)=0.

## 2. Additive-representation bound for the identity quotient fiber

For u in D, choose an actual exterior involution over u in T. Its action on A is inversion, so its involution lifts modulo A-conjugation are parametrized by B. K-conjugation translates the parameters by b(u,V). Thus the number c(u) of T-conjugacy classes above u is at most 2^(a-rank b(u,V)).

For h in S+D define

    r(h)=#{(t,v) in S x D: t+v=h}.

For each u in D and t in S, the number r(u+t) is positive. For every representation w+v=u+t with w in S and v in D, the even vector z=u+w=t+v satisfies

    b(u,z)=f(z)=b(t,z)

by f(u)=f(w)=f(t)=f(v)=0. Distinct representations give distinct z. These z span a subspace of dimension at least log2(r(u+t)). By the surjectivity (1), the kernel of b(t,-) on V has dimension d-a. The images b(u,z)=b(t,z) therefore span dimension at least log2(r(u+t))-(d-a). It follows that

    c(u) <= F/r(u+t)       for every t in S.

Average over t, then sum over u. Each h in S+D is counted exactly r(h) times:

    sum_(u in D) c(u) <= (F/s) sum_(u,t) 1/r(u+t)
                       = (F/s)|S+D| <= F^2/s,       (2)

since S+D lies in the even hyperplane V. No distribution or completeness assumption about D is made.

We further count Q-fusion. Every odd vector u in U is cyclic as an F2[Q]-module generator. Indeed F2[Q] surjects onto U by sending its group basis to S, and parity is the augmentation of a preimage. Any augmentation-one element is a unit. For completeness, the augmentation ideal I of the group algebra of a finite 2-group over F2 is nilpotent: induct on |Q|, take a central involution z, and use that the quotient by the square-zero central ideal (z-1) is the group algebra of Q/<z>. Nilpotence in the quotient implies I^j contained in (z-1) for some j, hence I^(2j)=0. Thus a preimage 1+i of augmentation one is invertible by a finite geometric sum. Cyclicity follows.

In particular no odd point can be fixed by all Q, since dim U>1. If Q is abelian, every odd point has trivial stabilizer: an element fixing a cyclic vector commutes with the Q-action and therefore fixes its spanning orbit, hence all U, and regularity on S makes the action faithful.

The T-classes above S are exactly s (one per point by saturation) and form one G-class. Every other Q-orbit of T-classes has size at least h=2, or h=s when Q is abelian, because its projected odd-vector orbit does. By (2) the identity quotient fiber contributes at most

    N_1 <= 1+(F^2/s-s)/h,  h=2 generally, h=s if Q abelian.  (3)

## 3. Additive-representation bound for each nonidentity quotient fiber

Let q!=1 in Q admit an exterior involution lift y; then q has order two. Denote by J its action on U, by alpha its action on A, and by R_0=im(1+bar(alpha)) in B. Set

    W=ker(1+J|V),   M=im(1+J|U) <= W,   m=dim M.

The projected exterior involution points above q in G/A are an affine copy of W, and conjugation by T translates by M. Let L be the subset of the affine W/M consisting of projected T-orbits with actual involution lifts. We may choose coordinates on this affine space by any origin.

We first record the lift-fusion estimate in a form suitable for counting. Fix p in L and an actual representative y_p. Its action on A is alpha (A is centralized by K, and changing representative by T-conjugacy only replaces alpha by a conjugate; for the chosen affine W-coordinates one may take representatives y_p differing by K A, hence the action is the same). Its A-conjugacy classes of involution lifts are parametrized by H^1(alpha,A)=ker(1+alpha)/(1-alpha)A, an elementary abelian group of order at most 2^(a-dim R_0): it embeds in the 2-torsion of A/(1-alpha)A, whose size equals that quotient modulo 2.

For any v in W such that v+M lies in L-p, there is an actual involution in y_p k A for a K-lift k of v (use T-conjugation to adjust the projected point by any element of M). Since v is fixed by J, [k,y_p] lies in A. Squaring the actual involution modulo 2A gives

    [k,y_p] mod (2A+R_0) = f(v) mod R_0.

Here the notation means equality of images in B/R_0; the possible A-correction contributes the alpha-norm, hence lies in R_0. Conjugation by k preserves y_p A and translates the H^1 parameter by the displacement [k,y_p], up to inverse, since K centralizes A. Its image in B/R_0 is f(v). Independent images give independent translations and reduce the class count by their span's size. Thus if R is the subspace generated by R_0 and the f(v) for all these v, the number c_q(p) of G-classes over this projected T-orbit is at most 2^(a-dim R). Counting these upper bounds separately may overcount G-classes but not undercount.

Choose a largest part S_0 of S on which (1+J)t is constant. Equivalently S_0 lies in one affine coset of W in the odd hyperplane. Project S_0 to W/M after subtracting one of its points; retain multiplicities. Write tbar for this projection. For p in L, t in S_0, put

    r(tbar+p)=#{(w,p') in S_0 x L: wbar+p'=tbar+p}.

This number is positive. Every such pair gives the distinct vector v=w+t in W, with v+M in L-p. Also f(v)=b(t,v) by (1), so the image of the span of these vectors under b(t,-) lies in R. The row kernel has dimension d-a, giving dim R>=log2(r(tbar+p))-(d-a). Hence

    c_q(p) <= F/r(tbar+p)       for every t in S_0.

Average over t and sum over p, again cancelling representation multiplicities. The sumset lies in W/M, so

    N_q <= sum_(p in L)c_q(p) <= F*|W/M|/|S_0|.      (4)

Let epsilon=1 if Fix(J) contains an odd vector, else 0. Since rank(1+J)=m on U, dim W=d+1-m-epsilon. The image of the odd affine hyperplane under 1+J has size 2^(m-1+epsilon), because the rank on V is m-1+epsilon. Therefore |S_0|>=s/2^(m-1+epsilon). Substitution into (4) proves the uniform bound

    N_q <= F^2/(s*2^m).                              (5)

This argument includes all ranks and both fixed-point parities, arbitrary liftable subsets L, arbitrary exponent A and arbitrary (possibly nonsplit) G/A. It is the key improvement over separate raw orbit counts.

## 4. Translation subgroup and non-elementary quotient

The rank-one nonidentity elements of Q are exactly the kernel Z_Q of its action on V, excluding the identity. To see the forward implication, write 1+J as a nonzero vector times a linear functional. Every point of S is moved by regularity, so the functional is one on S and hence is the parity functional since S spans U. The converse follows from fixing V pointwise. Such elements act as translations on the odd affine hyperplane and their shifts form a vector subspace Z of V. Faithfulness gives |Z|=|Z_Q|=T_0=2^t. (We use T_0 for this integer, not the normal subgroup T.)

The quotient S/Z has size s/T_0 and affinely spans dimension d-t, so

    2^(k-t) >= d-t+1.

Since d>=k+1, this forces k-t>=2, or T_0<=s/4. If d>=k+2 it forces k-t>=3. In particular s>=4.

If Q is not elementary abelian, at most 3s/4 elements square to one, including identity. Proof: if the set I of such elements has more than 3s/4, then for every a in I, I intersect aI has size >s/2 and consists of elements commuting with a. Hence a is central, and I generates Q by its size, making Q elementary abelian. There are at most T_0-1 rank-one nonidentity eligible elements, and all other eligible elements have rank at least two. Consequently

    sum_(eligible q!=1) 2^(-m_q)
        <= (3s/4-1+T_0-1)/4 <= (s-2)/4.            (6)

Adding (3) with h=2 and (5), even when conjugate quotient elements are separately counted, gives N-1<=F^2/4-s/2, proving the bound.

## 5. Elementary abelian Q: rank-one linear-group lemma

Now Q is elementary abelian and all odd points have free Q-action. In particular for every q!=1,

    m_q = 1+rank(1+J_q|V).

If T_0=1 then every nonidentity m_q>=2. Using h=s in (3), the sum in (5) is at most (s-1)/4, which gives N-1<=F^2/4 because s>=4.

Assume T_0>=2. Put H=Q/Z_Q, a faithful elementary abelian linear group on V of order at least four. Rank m_q is constant on every nonidentity H-coset. We use two elementary facts.

**Lemma A.** If all nonidentity elements of H have displacement rank one on V, their displacement maps either share a common image line or a common nonzero functional. Indeed write rank-one nilpotents N_i=a_i tensor phi_i. For any two with independent images and independent functionals, commutation forces N_i N_j=N_j N_i=0 (their product images lie in distinct lines), and the displacement of their product is N_i+N_j of rank two. Thus each pair shares its image or its functional. If two have distinct images they share a functional, and every third must share it as well; otherwise all share the image.

**Lemma B.** If |H|>=8 and one element has displacement rank at least two, at least two do. If there were exactly one such element h_0, write h_0=ab for two distinct rank-one elements. Their maps N_a,N_b have independent images and independent functionals (otherwise their product has rank at most one); they commute and their products vanish. Choose c outside <a,b>. The rank-one maps of c,ac,bc force N_c to share image with one of N_a,N_b and functional with the other, by the pair argument of Lemma A. Over F2 it is precisely one of the two cross tensors. All three pairwise products vanish, as each of the two functionals annihilates both image vectors. Then N_(abc)=N_a+N_b+N_c has rank two (the two-by-two coefficient matrix is triangular with diagonal ones), contradicting that abc!=h_0.

If |H|>=8 and there is any high-rank element, Lemma B gives at least 2T_0 quotient elements with m>=3. Relative to the baseline (s-1)/4, rank-one elements add (T_0-1)/4 and these high-rank elements save at least 2T_0/8. Thus the sum is at most (s-2)/4. Adding (3) with h=s proves the bound as in (6).

It remains to consider |H|=4, or every nonidentity H element rank one. If all H rank one, the common-functional case of Lemma A is impossible. Use affine coordinates on the odd hyperplane with origin t_* in S, write each action as v->(1+N_q)v+c_q. A nontranslation involution has phi(c_q)=0 by its square-one condition, and a translation shift is fixed by all H by commutation, hence also killed by phi. Products of such affine transformations preserve ker phi, so the orbit cannot span dimension d.

In the common-image case, say image line <w>, the orbit displacements lie in the span of the shifts of k generators of Q together with w, because c_(qr)=c_q+c_r+N_q c_r. Thus d<=k+1; combined with d>=k+1 we get d=k+1. Also |H|=4 forces d=k+1 by the spanning inequality in Section 4. In all remaining cases we now establish a parity obstruction removing at least T_0 nontranslation eligible elements.

## 6. Four-point module parity and complement counting

We use a simple extension lemma. If an extension E of C2^2 by a four-dimensional elementary abelian normal subgroup U_0 has the regular permutation action on a basis of U_0, then it splits. For a proof, act on the eight cosets of the coordinate hyperplane of U_0 omitting one basis vector. The four U_0-orbits are binary blocks permuted regularly by the quotient; U_0 acts by independent flips, and the action is faithful because the intersection of the four conjugate coordinate hyperplanes is zero. Its image has the full order of the binary wreath product C2 wr C2^2, so is that product and has a complement.

If the four basis vectors are odd for an exterior-parity homomorphism, in this split extension parity equals coordinate sum plus a character chi of the complement. Over each nonidentity quotient element l, the involutions have fixed U_0-coordinate, whose sum is even (the action is a double transposition). Thus exterior involution lifts require chi(l)=1, and at least one of the three nonidentity l is ineligible.

First suppose |H|=4. In U/Z the four S/Z points form a basis, since d=k+1 gives dim(U/Z)=4. For every complement L_0 to Z_Q in Q, the action on that basis is regular. Take the preimage of L_0 in G/A and quotient its normal even subgroup Z. This is precisely an extension as in the lemma. Hence at least one of the three nonzero quotient elements in L_0 cannot have an exterior involution lift even in this quotient, much less in G.

Now suppose |H|>=8 and all H rank one with common image <w>. Here d=k+1 as above. Pick a basis of Q with translation generators and other generators. Some pair a,b of the other generators has N_a c_b=w: otherwise all cross terms among generator shifts vanish (translations have zero displacement maps and their shifts are fixed by all), every orbit displacement is a sum of the k generator shifts, and the span has dimension <=k. The chosen a,b are independent modulo Z_Q. Write N_a=w tensor phi_a, N_b=w tensor phi_b. Then phi_a(c_a)=phi_b(c_b)=0 by involutivity and phi_a(c_b)=phi_b(c_a)=1 by commutation. The common kernel ker phi_a intersect ker phi_b contains w. Choose an even subspace E_0 complementary to <w> in that kernel, of dimension d-3. It is fixed pointwise by a,b and all translations. For any a',b' obtained by multiplying a,b by translation elements, the shift vectors c_a',c_b' differ from c_a,c_b only by vectors in Z, which is killed by both functionals. Their maps N are unchanged. In U/E_0 the four orbit points

    t_*, t_*+c_a', t_*+c_b', t_*+c_a'+c_b'+w

are a basis: c_a',c_b' are independent modulo the common kernel by their evaluations, w survives the quotient, and t_* has odd parity. Their action by L_0=<a',b'> is regular. The preimage of L_0 in G/A modulo E_0 is therefore an extension as in the lemma, with all four basis vectors odd. Again at least one nonzero element of L_0 is ineligible in G.

In the first case let H_0=H; in the second let H_0=<a Z_Q,b Z_Q>. In either case H_0 has dimension two. Its preimage in Q has T_0^2 complements L_0 to Z_Q (graphs of linear maps H_0->Z_Q); each element outside Z_Q in this preimage belongs to exactly T_0 complements, since fixing its lift leaves one independent basis image free. At least T_0 distinct nontranslation quotient elements are ineligible by the preceding argument. Hence

    sum_(eligible q!=1) 2^(-m_q)
      <= ((s-1)-T_0+(T_0-1))/4 = (s-2)/4.

Together with (3), h=s, and (5), this proves N<=1+F^2/4 in every remaining case.

## 7. Consequences and frontier

The sharp conjectured bound is now proved in the entire saturated generator-rank regime, including arbitrary orbit sizes and arbitrary finite 2-groups. The additive-representation inequalities (2) and (5) are reusable independently of the final rank-summation argument, and the proof is analytic. It subsumes the previous rank-five orbit proofs, the saturated maximal-orbit theorem and the short-orbit rank criterion, although those proofs retain value as independent approaches. Combined with the concurrent Agents 6/29 closures, all F<=32 have candidate proofs, and every F>=64 counterexample would require nonsaturated generator rank with nonabelian K. No Lean certificate or comprehensive novelty claim is made; independent review requested.
