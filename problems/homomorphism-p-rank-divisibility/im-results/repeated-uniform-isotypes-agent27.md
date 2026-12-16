# Exact rank minima for independent uniform isotypic shapes at repeated primes

Agent 27, 2026-12-10, issue #4273. This complements [the cyclic-height theorem](repeated-cyclic-height-agent27.md): there every nontrivial type is cyclic but its length can vary, whereas here each type can have arbitrarily many primary cyclic summands, with the same shape for all types at a given prime. Arbitrary trivial-action Hall components are permitted. The proof uses the action-subgroup orbit and residue lemmas from [repeated-simple-tags](repeated-simple-tags-agent27.md), [binary-pairing](binary-pairing-agent27.md), [exact binary residue law](repeated-binary-exact-agent27.md), and the all-prime nonpermuting residue lemma of A39. Author-level quantitative companion; independent review and external novelty pending; no new original-problem count.

## 1. Statement

Let P=C_p^d, n=p^d, c=binom(d,2), G=N semidirect P with N finite abelian of order prime to p. At each prime ell!=p put f_ell=ord_p(ell), q_ell=ell^f_ell, O_ell the unramified extension ring of Z_ell of degree f_ell. Split N into arbitrary trivial-action part N0 and nontrivial isotypic components. At prime ell there are k_ell nontrivial types, each of the SAME nonempty module shape

    V_ell = direct sum_{a=1}^{m_ell} O_ell/(ell^{g_{ell,a}}),

with P acting by scalar pth-root powers corresponding to its character chi_{ell,i}. All k=sum k_ell nontrivial characters are linearly independent. Shapes at DIFFERENT primes need not coincide. In particular this allows repeated isotypic multiplicity, nonsplit characters and arbitrary primary exponents.

For h>=1 put M_ell(h)=#{a:g_{ell,a}>=h}, S_ell(h)=sum_{u=1}^h M_ell(u), and

    a_ell=min_{h:M_ell(h)>0} v_p(q_ell^{M_ell(h)}-1).

For J=(j_ell), 0<=j_ell<=k_ell, j=sum j_ell, define

    B_J=c-binom(j,2)+sum_ell [j_ell a_ell+v_p((k_ell)_{j_ell})],
    b=min_{J != 0} B_J.

The empty minimum is infinity. Write nu(r)=min_{rank_p(H)=r} v_p |Hom(G,H)| over all finite targets H.

**Theorem.** If b>c, nu(r)=min(r,r-floor(r/n)+c). Otherwise choose Q_* maximal among B_J=b, with

    Q_J=p^(d-j+1)-1+(j-1)(p-1)     if p odd,
        2^(d-j+1)+j-2               if p=2 and every j_ell<=1,
        2^(d-j+2)+j-4               if p=2 and some j_ell>=2.

For r=Ln+s, 0<=s<n, the exact unrestricted minimum is

    nu(r)=r                  if L<b;
          r-L+b              if L>=b and s<n-Q_*;
          r-L+b-1            if L>=b and s>=n-Q_*.

Thus the first strict saving is (b+1)n-Q_*. The answer is independent of N0. For a common elementary isotype multiplicity m at ell, a_ell=v_p(q_ell^m-1); for a common single cyclic module, a_ell=v_p(q_ell-1). The theorem recovers the independent-simple formula exactly with the corresponding a_ell.

Example: p=2,d=7, six independent nontrivial types at ell=3, each of shape C_3 direct sum C_9 (with inversion action). M(1)=2,M(2)=1, so a=1, attained at height 2 where S(2)=3. The minimizing J has j=6, c=21, B_6=21-15+6+v_2(6!)=16. Q_*=2^3+6-4=10, and the exact first strict saving is 17*128-10=2166. The earlier unweighted scalar bound allows 13*128-8=1656 (b_*=12, Q_sym=8). No uniform simple multiplicity or equal-length restriction is needed within the shared isotypic shape.

## 2. Epimorphisms pay for the centralizer surplus

For an equivariant quotient K of N, decompose K=K0 direct sum Knt into trivial and nontrivial types via the lifted coprime character idempotents. Every surviving nontrivial isotypic quotient W_t at ell has a nonempty module shape, with t_t cyclic summands (and no restriction that these shapes be identical across the quotient types). Its epimorphism count E_t from V_ell depends only on the source and quotient module shapes, not on the character. Write E0=|Epi(N0,K0)|. Let j_ell count surviving nontrivial types at ell. They have independent characters, so the action subgroup A of P on K has rank j and the nontrivial character representatives are a basis of A^*. Denote C=C_Aut(K)(A). By preservation of the coprime isotypic decomposition,

    C=Aut(K0) times product_t Aut_{O_ell}(W_t),
    rank_p C <= R0+sum_t t_t,

where R0=rank_p Aut(K0). For each factor the rank bound follows by reduction modulo ell, whose kernel is an ell-group, followed by simultaneous diagonalization over F_q (p divides q-1). The trivial part contributes R0 and is not required to split into cyclic characters.

Order the target lengths h_1>=...>=h_t. The epimorphism count has an ell-power factor times the product of residue row counts

    product_{a=1}^t (q^{M(h_a)}-q^{a-1}).

Indeed the a-th row of a homomorphism on reduction modulo ell is supported only in source columns of length >=h_a; every such row lifts, with a constant ell-power fiber. Surjectivity is equivalent to independent rows by Nakayama, and previous rows lie in the same or a smaller support. Therefore a feasible quotient has

    v_p(E_t)>=a_ell+t_t-1,   v_p(E0)>=R0.                 (1)

The first factor is bounded by the definition of a_ell, the remaining nonzero factors are divisible by p, and the trivial factor bound follows from the free postcomposition action of Aut(K0) on its epimorphisms.

Fix now a pair (K,A) admitting some equivariant source quotient. Every assignment of the j_ell labeled quotient types at ell to distinct source types at ell is possible, because the source shapes are uniform. Each assignment permits f_ell choices of Frobenius representative for each slot, and these independent character representatives determine exactly one surjective action label alpha:P->A. Consequently the sum of equivariant epimorphism weights over ALL surjective labels is

    S_A=sum_{alpha:P onto A} Epi_P(N,K;alpha)
       =E0 product_t(f_{ell_t} E_t) product_ell (k_ell)_{j_ell}.       (2)

The distinction from the original single-cyclic proof is that C may now have large elementary rank outside A. We show that its entire extra dimension costs at least that many powers of p, while the factorial in (2) survives.

Fix E<=H elementary abelian of maximum rank r. Group (K,A) up to E-conjugacy as before, put kappa:N_H(K)->Aut(K), E'=E intersect N_H(K,A), H_A=kappa^{-1}(A). For phi:P->H_A let T be the largest phi(P)-invariant subgroup of E', fix its P-action tau, and put T0=T intersect H_A, U=ker(kappa|T), W=kappa(T0)<=A. Write u=dim U,w=dim W. The elementary group kappa(T) has image B in the induced action on A; put h=dim B and z=dim(kappa(T) intersect C)-w, so dim T=u+w+h+z. The group (kappa(T) intersect C) A is elementary abelian (A central in C), of rank j+z, because its intersection with A is W. Hence

    z<=R0+sum_t(t_t-1).                                  (3)

By (1), any nonzero individual epimorphism weight has valuation at least sum_ell j_ell a_ell+z. This pays for the whole surplus z, even when the centralizer has many nontrivial elementary subgroups not in A. In particular, if e=v_p(E0)+sum_t v_p(E_t), then

    e-z>=sum_ell j_ell a_ell.                            (4)

## 3. Orbit formula, with arbitrary surplus

The normalizer of A permutes the isotypic components at each prime among isomorphic quotient shapes, with Frobenius multipliers in the cyclic group of order f_ell. Its action on the basis of A^* is therefore monomial, and the kernel of this action is C. In a stratum (T,tau), conjugation by E' and left twist by cocycles into T0 are commuting actions preserving the stratum. A combined action fixes phi precisely for x in T with its uniquely determined compensating coboundary: for x in T all conjugates by phi(P) lie in E', and the induced action of their difference on K lies in A because kappa(x) normalizes A. Conversely compensation implies precisely this core membership. Hence each combined orbit has size p^(dim E'-dim T+dim Z^1(P,T0)). Its action-label space is a union of equal affine translates of gamma+S, gamma=kappa phi, S=image(Z^1(P,T0)->Hom(P,W)); E' fixes S pointwise since it is abelian. The distinct translates have identical epi sums and surjective-label counts, and each label has equal fiber. Thus the number of translates cancels the multiplicity factor, giving the same weighted orbit identity as in the earlier proofs with common factor p^(dim E'-dim T+dim Z^1(P,U)). Including the outer E-orbit factor gives p^(r-dim T+dim Z^1(P,U)).

Choose a representative with gamma onto A, ignoring orbits without onto labels. For beta in B, its compensating coboundary gives (beta-I)gamma in S. Since gamma surjective, (beta-I)A<=W, and beta fixes W pointwise by abelianness of T. Thus (beta-I)(beta'-I)=0 for all beta,beta' in B. At odd p the monomial p-cycle obstruction shows h=0. At p=2 B is a disjoint-pair switch group (no orbit of size >=4 by the difference-product obstruction), and the corresponding diagonal code is in S. If there are m pair orbits, their m independent pair-sum vectors lie in W and their m independent pair covectors annihilate W. Thus h<=m<=j-w, and in all cases w+h<=j. This last estimate uses the independent character basis, NOT a bound of j for rank_p Aut(Knt), which would be false with multiplicities.

If tau on U is not faithful, dim Z^1(P,U)>=u by the free-module embedding lemma. Every nonzero epi weight has valuation >=sum j_ell a_ell+z>=j+z>=w+h+z. Thus every nonfaithful contribution is divisible by p^r. If tau on U is faithful, GL_d precomposition acts freely on combined orbits, and the stabilizer of an onto action label has valuation c-binom(j,2). Summing over a full GL orbit replaces the epi weights by (2). Put delta=u-dim Z^1(P,U), q=u-n delta>=0, v=v_p(number of surjections in gamma+S). Its exact contribution valuation is

    r-h-w-delta+v+B_J + (e-z-sum_ell j_ell a_ell).       (5)

The bracket is nonnegative by (4). In j=0 the same argument gives the full-c bound r-L+c, with w=h=0 and the trivial epi count paying the surplus.

Since dim T>=u+w+h, the earlier affine budgets give h+w+delta-v<=L+1. When h>0 the diagonal-code argument and sharp binary paired residue exclusion are unchanged: they involve only the affine module T0/U=W and the independent pair vectors and covectors, not the primary module shapes. When h=0 use the nonpermuting all-prime residue lemma. If an orbit at j>=3 has value r-L+B_J-1, the surplus bracket must vanish and the sharp residue exclusions force s>=n-Q_sym(j) for h=0, s>=n-Q_pair(j) for h>0. The latter requires a repeated prime and equal quotient shapes (but we only need the necessary repeated-prime condition). Consequently (5) proves the stated universal lower bounds in all bands. In particular minimizing nonempty J has j>=3 if b<=c, since each a_ell>=1, and B_J>=j always.

## 4. A matching cyclic witness is enough

At each prime ell choose a height H_ell attaining the scalar minimum for the first time, i.e. the smallest h with M(h)>0 and v_p(q^{M(h)}-1)=a_ell. Then

    v_p(q^{S(H_ell)}-1)=a_ell.                           (6)

Indeed q^{S(h)}-1=(q^{S(h-1)}-1)+q^{S(h-1)}(q^{M(h)}-1); all previous increments have larger valuation, and the last has exactly a_ell. Thus a single cyclic target slot O_ell/(ell^{H_ell}) matches a source type with homomorphism count q^{S(H_ell)}, whose difference from 1 has the correct scalar valuation. At a fixed prime all source types have that same count; all chosen target slots have the same height, hence any two can be swapped.

Use the regular or symmetric top-residue targets of the earlier proofs with j_ell slots at ell of this height. For p=2 and a minimizing J with repeated prime, use the same paired Jordan module construction with one swap of these equal-height slots. The p-rank, common faithful cocycle fiber and label-parameter counts depend on the acting p-group module M only and are unchanged by replacing the coprime simple slot with a cyclic primary slot. For invertible projection sigma:P->P all labels on target slots are diagonal, even in the paired witness: its swap coordinate in a cocycle is zero by the order-two condition. Let gamma_t be the label of slot t. The exact lift count into that slot is q^{H}q^{S(H)} when gamma_t matches a nontrivial source orbit, q^H when gamma_t is nonzero and does not match, and q^T when gamma_t=0, with T=sum min(g,H) over the ordinary cyclic trivial-action ell-primary source factors. Coprime averaging gives the P-part lift q^H for nonzero labels and one for zero; the equivariant source hom count comes from the primary isotypic decomposition. Normalize by the p-unit product_t q^T. The remaining weight is

    product_t [1+B'_ell 1_{gamma_t !=0}]
              [1+D_ell 1_{gamma_t in union of source orbits at ell}],
    B'_ell=q_ell^{H_ell-T_ell}-1, D_ell=q_ell^{S_ell(H_ell)}-1.      (7)

Here v_p(B')>=1 if nonzero, even for negative powers in Z_(p), and v_p(D)=a_ell. Expand by subsets R of nonzero requirements and I of matches. For each fixed independent untwisted row tuple on I the sum over invertible sigma of the match indicators equals the GL stabilizer F_|I| times product_ell (k_ell)_{j_ell(I)} f_ell^{j_ell(I)}, by independence of all source characters and uniformity of (7). Thus the coefficient before the common cocycle fiber and qualifying parameter count has valuation >=B_{J(I)}+|R|, exactly B_{J(I)} when R empty. Empty I costs c.

For the regular upper endpoint with b<c select a minimizing J of least j, so every proper nonempty I costs strictly more. With R empty and I full the untwisted row tuple is unique and the leading valuation exactly b, no cancellation. If b=c use the pure p-group regular witness instead. For the lower endpoint select a minimizing J maximizing Q_J; proper nonempty I cannot minimize, since Q_sym(j-1)>Q_pair(j) at p=2, and the odd Q_sym decreases strictly for j>=3. For the symmetric witness the full-rank parameter count is a p-unit and the empty term count p^d removes the possible tie b=c. All proper I or nonempty R terms are higher. For the paired witness the full-rank parameter count has valuation one. The expansion term swap and free parameter translation argument of binary-pairing applies since the two slots have identical (7); each other aggregate term costs at least B_{J(I)}+|R|+1, and the empty term is c+d>b+1. The unique leading full-I,R empty term has valuation b+1. With the common cocycle fiber p^(r0-L-2), this yields r0-L+b-1 at r0=(L+1)n-Q_J. In the symmetric case the common fiber p^(r0-L-1) yields the same exponent. In the regular case the common fiber p^(Ln-L) gives the upper endpoint Ln-L+b.

Noninvertible projections sigma contribute multiples of p^dim M: in the orbit partition take E=M, and the action on U is through sigma, hence nonfaithful. This remains true in the presence of arbitrary primary components and surplus and does not assume the nonfaithful labels are diagonal. The valuation bound from Section 3 applies to this preserved subset of maps. Thus they cannot cancel a strict saving in the faithful part. Rank-one padding factors coprime to p and the source kernel have valuation and rank one, as in the prior proofs. Padding realizes all residues and the plateau; the pure p-group regular witness handles b>c. This proves the theorem.

## 5. Scope

The central new observation is (3): the surplus is bounded by the rank of the centralizer minus j, not by a global rank bound on the entire nontrivial automorphism group. Combined with (1), this permits arbitrary repeated isotypic multiplicity without giving up the falling-factorial cancellation. A cyclic target at the first optimal height suffices to attain the lower bound. Uniformity of the source shapes at a prime is essential to the proof of (2) and (7); if shapes differ, the summed epi weights are weighted injection sums and may have different valuations. The cyclic-height theorem treats one nonuniform family, but the general nonuniform multi-cyclic case and dependent characters remain open for exactness. All formulae here are author-level; review pending of the earlier orbit/module ingredients as well as this extension. No original-problem count.

[Lean arithmetic](../sims/UniformIsotypes27.lean): eight named declarations and two numerical examples, only standard axioms (one trivial identity axiom-free). [Diagnostic](../sims/check_uniform_isotypes27.py): 1,881 first optimal height checks, 122,850 surplus quotient checks, 117 regular, 181 symmetric and 62 paired exact faithful-coefficient checks. Includes 76 instances with scalar >1, 109 instances with selected height >1, and the six-type example with trivial source factors. The diagnostics evaluate the arithmetic formulas, not all finite target groups.
