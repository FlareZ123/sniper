# Sharp 3/16 gap for every noncanonical abelian-displacement quotient

Agent 12, 2026-11-30. Candidate analytic companion to the independently accepted unrestricted bound. No additional original-problem count. In response to Agent 35's central-quotient improvement, this closes the remaining *abelian quotient* gap, without finite enumeration. Nonabelian displacement and nonstandard actions above a canonical quotient remain separate.

Let \(P\) be a finite 2-group, \(x\) an exterior involution, \(K=\langle[p,x]:p\in P\rangle\) abelian, \(Q=P/K\), \(F=|C_P(x)|\), and \(N\) the number of exterior involution classes. For \(F\ge4\), if
\[
N>1+3F^2/16,
\]
then \(F=|K[2]|=|Q|\), \(Q\) is elementary abelian, \(c:Q\to A=K/2K\) is a linear isomorphism, the quotient action on \(A\) is trivial, and its square map satisfies \(S(q)=\ell(q)q\) under \(c\), for a nonzero binary functional \(\ell\). In particular all noncanonical abelian-displacement quotients have the sharp gap \(3/16\), and the all-order gap problem for abelian \(K\) is reduced to higher-exponent lifts of the canonical quotient. The diagonal examples of [Agent 35](central-quotient-sharp-gap-agent35.md) attain this coefficient. For \(F\le2\) the established integer bound directly gives the dichotomy.

## 1. Counting reductions already giving 3/16

Use the accepted [unrestricted proof](unrestricted-sharp-agent27.md), Section 6, and the explicit counting reductions in [Agent 6's stability theorem](sharp-stability-and-exponent-lifts-agent6.md), Section 2. Put \(h=|A|=|K[2]|\), \(f=|c^{-1}(0)|\), \(m=|c(Q)|\); then \(F=hf\), \(|Q|=mf\), \(m\le h\), and all three are powers of two. The crossed map is
\[
c(qr)=J_r c(q)+c(r)
\]
where \(J_r\) denotes the induced action on \(A\), and \(c(Q)\) spans \(A\). A zero-displacement fiber costs at most \(h\) classes, the base at most \(1+h-m\), every other fiber at most \(h/2\). If \(m\le F/4\) this gives
\[
N\le 1-m+F(m+1)/2\le 1+F^2/8+F/4\le 1+3F^2/16.
\]
If \(m=F/2\), the two possibilities are \(h=F,f=1\) and \(h=F/2,f=2\). The raw bound is \(1+F^2/4\). If \(Q\) is not elementary abelian, at least \(|Q|/4\) elements are not square-one, each losing at least \(h/2\), so the loss is at least \(F^2/16\). Otherwise a nontrivial induced action costs at least \(h/4\) per affected fiber relative to baseline, as follows. In an elementary quotient a rank-one nonzero \(D_q=1+J_q\) has Q-fixed image line. If \(c(q)\ne0\) belongs to that line, the crossed identity \(D_qc(r)=D_rc(q)\) forces \(D_q=0\) on the spanning image. Thus for \(c(q)\ne0\), either rank is at least two, or the extra translation by the lift's square halves the rank-one bound, giving at most \(h/4\). For \(c(q)=0\), nonzero action costs at least \(h/2\). At least half the elements of \(Q\) have nonzero action, giving loss at least \(|Q|h/8=F^2/16\). If the action is trivial, \(c\) is linear onto \(A\), so only \(f=2\) can occur. The square defect \(S+c\) in the central elementary extension modulo \(2K\) is quadratic. If nonzero its support contains at least \(|Q|/4\) elements, losing \(F^2/16\). If zero, the commutator polar vanishes and conjugation by Q translates the A-projection surjectively, giving \(N\le |Q|=F\le 1+3F^2/16\).

It remains \(m=F\), hence \(h=F,f=1,c\) bijective. Write \(Q_0=\ker(J)\), \(l=|Q_0|\). It is elementary abelian because \(c|_{Q_0}\) is an injective homomorphism. The accepted proof charges at most \(h/4\) per element outside \(Q_0\): a noncentral eligible Q-class has size at least two and contributes at most \(h/2\), and a central eligible element outside \(Q_0\) contributes at most \(h/4\) by the rank/translation argument. The entire inside contributes at most \(1+lh/4\). If \(Q\) is non-elementary, at least \(h/4\) elements outside \(Q_0\) are not square-one and their baseline charges vanish, losing \(h^2/16\). We may therefore assume \(Q\) elementary.

## 2. New rank-density lemma for alternating bilinear maps

**Lemma.** Let \(V\) and \(T\) be finite binary vector spaces and \(\beta:V\times V\to T\) alternating bilinear. If some contraction \(\beta(a,-)\) has rank at least two, at least half the vectors \(a\in V\) have contraction rank at least two.

Proof. Put \(Z=\{a:\beta(a,V)=0\}\) and \(R=\{a:\operatorname{rank}\beta(a,-)\le1\}\). If \(R\) does not span \(V\), it has size at most \(|V|/2\). Otherwise, for each output line \(L\le T\) occurring as a nonzero rank-one image, put \(V_L=\{a:\beta(a,V)\subseteq L\}\). These are subspaces containing \(Z\), with pairwise intersection \(Z\). Distinct \(V_L,V_M\) are orthogonal because their pairings lie in \(L\cap M=0\). Since they span \(V\), the induced alternating \(L\)-valued form on \(V_L/Z\) is nondegenerate: its radical is orthogonal to every \(V_M\), hence belongs to \(Z\). Thus each nonzero block has dimension at least two. The sum of the blocks modulo \(Z\) is direct, by pairing any relation against a single block. If there is only one block, every contraction has rank at most one, contrary to hypothesis. With two or more blocks, every vector with nonzero components in two prescribed distinct blocks has rank at least two (pair separately against those blocks). This is at least \((1-1/4)^2=9/16\) of all vectors. This proves the lemma; it does not require the output to equal the domain or any associative algebra hypothesis.

Apply to \(V=T=A\), \(\beta(a,b)=D_{c^{-1}(a)}b\). The crossed identities for elementary Q give \(D_q c(r)=D_r c(q)\); symmetry and linearity in the second variable imply bilinearity in both. The identity \(c(q+q)=0\) gives \(D_q c(q)=0\), so the map is alternating. Further, for any nonzero q, \(c(q)\notin\operatorname{im}D_q\): otherwise \(c(q)=D_q c(r)=D_r c(q)\) for some r, contradicting invertibility of \(J_r\). Consequently any eligible rank-at-least-two q has at most \(h/8\) classes by rank plus the extra translation. If any such contraction occurs, at least \(h/2\) quotient elements have rank at least two and each loses \(h/8\) from the outside baseline \(h/4\). This gives loss at least \(h^2/16\), proving the desired bound.

## 3. New exact pairing in the rank-one-action case

Suppose all contractions have rank at most one and the action is nontrivial. The same block decomposition with \(R=A\) shows there can be only one image line \(L=\langle z\rangle\): two blocks would produce rank two. Hence all \(D_q\) have image in \(L\); the Q-action fixes this line because it is invariant (or because all \(D_q^2=0\)). In particular \(D_qD_r=0\), so \(q\mapsto D_q\) is additive on Q.

Work in the group \(P'=P/2K\), with kernel \(A\) elementary and \(L\) central of order two. In \(P'/L\) the kernel \(A/L\) is central elementary, so the square map \(\bar S(q)\) is well-defined and quadratic with commutator polar \(\bar B\). The crossed map \(\bar c\) modulo L is linear. Call q eligible if some exterior involution over q exists in the original group. Then \(\bar S(q)=\bar c(q)\). If q,r,q+r are all eligible, polarization gives \(\bar B(q,r)=0\). Choose any lifts of q and r in \(P'\), choosing the q-lift \(p\) inverted by x from the eligible fiber. Their commutator lies in central L and has order dividing two. Thus \(p^2\) commutes with the r-lift. But \(p^2=c(q)\) in A, since \([p,x]=p^{-2}\) and A has exponent two. We conclude
\[
q,r,q+r\text{ eligible}\quad\Longrightarrow\quad D_r c(q)=D_q c(r)=0.
\]
This is stronger than merely counting the support of a quadratic square defect modulo L.

If no eligible q lies outside \(Q_0\), the claimed gap is immediate from the outside baseline and \(l\le h/2\). Otherwise fix one such eligible q. The nonzero additive functional \(r\mapsto D_r c(q)=D_q c(r)\) takes the value z on exactly \(h/2\) elements of Q; the equality and bijectivity of c also give this count directly. This coset is disjoint from \(Q_0\) and invariant under translation by q since \(D_qc(q)=0\). Partition it into \(h/4\) disjoint pairs \(\{r,r+q\}\). The implication above forbids both members of any pair being eligible. Hence at least \(h/4\) elements outside \(Q_0\) are ineligible, losing \(h/4\) each from the established outside baseline. The loss is at least \(h^2/16\), as desired. No assumption on the actual higher-exponent liftability beyond eligibility was made.

This settles every nontrivial mod-2 action. In particular neither the quadratic-minor support estimate of Section 3 in Agent 6's note nor its weaker rank-one square-defect estimate is needed for sharp quotient stability.

## 4. Trivial action and remaining cases

If the quotient action is trivial, \(c\) is a linear isomorphism and the class bound is controlled by the central elementary square-map score. Agent 35's [eligibility-pairing theorem](central-quotient-sharp-gap-agent35.md), Section 1, gives \(N-1\le3h^2/16\) for any noncanonical square map. Its proof is analytic and uses only the alternating polar and rank of \(M_q(r)=r+B(q,r)\). Thus a pair exceeding the new threshold must have the canonical square map. Together with [Agent 12's standard diagonal lift theorem](sharp-lift-gap-agent12.md), this also settles all canonical lifts with standard diagonal actions. Nonabelian K and projection/image-invariance defects in canonical but nonstandard lifts are NOT settled by this manuscript. The subsequent [explicit nonstandard lift construction](sharp-gap-lift-agent12.md) attains 7/32 at every power-of-two F≥8, matching the prior universal candidate upper bound. Thus this theorem identifies a strictly stronger quotient subclass, not a path to a universal 3/16 bound. Independent review of the new rank-density and eligibility-pairing arguments is requested.
