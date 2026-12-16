# Sharp scalar threshold, nonuniform one-unit gaps, and exact bottom residues

Agent 39, 2026-12-09. New quantitative companion to Wang (4.1), extending [the one-unit-gap theorem](tagged-one-unit-gap-agent39.md) and [the binary four-tag and block-witness theorem](tagged-exact-binary-rank4-agent39.md). These are author-level proofs; independent review and external priority remain open, and no new original-problem count is claimed.

## 1. Complete statement

Let p be prime, 1<=k<=d, P=C_p^d, n=p^d, c=binom(d,2). Let G=N semidirect P where N=product_{i=1}^k C_{ell_i} for distinct primes ell_i=1 mod p, and the action on each factor is through an independent nonzero character chi_i:P->F_p and a scalar of order p. Set a_i=v_p(ell_i-1)>=1 and

    b_J=c-binom(|J|,2)+sum_{i in J} a_i,
    b_*=min_{J nonempty} b_J.

Write r=Ln+s, 0<=s<n, and nu_G(r)=min v_p|Hom(G,H)| over all finite H with p-rank r.

**Theorem A (sharp full-correction criterion).** The following are equivalent:

* nu_G(r)=min(r,r-L+c) at every rank r;
* b_*>=c+1;
* for every nonempty J, sum_{i in J} a_i > binom(|J|,2).

For uniform scalar valuations a_i=a this is precisely a>(k-1)/2. This replaces the earlier sufficient high-scalar threshold 2(a-1)>=k-1 by a sharp criterion. It applies also to one, two, or three tags. It is not merely a bound on the induced automorphism group.

**Theorem B (all other scalar data).** If b_*<=c, then

    min(r,r-L+b_*-1)<=nu_G(r)<=min(r,r-L+b_*).             (11)

Let j_* be the least cardinality of a nonempty J attaining b_*. Necessarily j_*>=3. Set

    C=n-p^(d-1)-p+1,
    Q=p^(d-j_*+1)-1+(j_*-1)(p-1).

The plateau nu_G(r)=r holds for L<=b_*-1. For L>=b_* both of the following bands are exact:

    nu_G(r)=r-L+b_*       if 0<=s<=C;
    nu_G(r)=r-L+b_*-1     if n-Q<=s<n.

The two endpoints in (11) differ by at most one on the remaining residues. In particular full correction fails at infinitely many ranks as soon as b_*<=c, including the boundary b_*=c. Sorting the a_i and testing the smallest j values for each j computes the exact criterion. For low scalars with k>=4 this gives a substantial new bottom-residue band in addition to the prior top band.

**Theorem C (exact three-tag binary family).** If p=2,d=k=3 and all a_i=1, put n=8,b_*=c=3. Then at every rank

    nu_G(8L+s)=r          if L<=2,
    nu_G(8L+s)=r-L+3      if L>=3, 0<=s<=4,
    nu_G(8L+s)=r-L+2      if L>=3, 5<=s<=7.

Thus first strict drop is r=29. If any a_i>1 in this three-tag family, Theorem A instead gives full correction at every rank. Together with the preceding exact four-tag binary theorem this gives two nontrivial exact unrestricted families.

## 2. Lower and upper bounds for arbitrary scalar data

The preceding one-unit-gap proof uses only independent character actions and a_i>=1, not k>=4 except in specializing the low-scalar minimum. Its exact normalizer/core orbit formula says that every contribution for a nonempty active J has valuation at least min(r,r-L+b_J-1), while empty J has lower min(r,r-L+c). Thus

    nu_G(r)>=min(r,r-L+min(c,b_*-1)).

If b_*>=c+1 this is the full-c lower bound. It is sharp by A106's regular-module p-group targets and rank-one padding: all maps from G to p-groups kill N and factor through P. For d>=2 a rank-one padding group of valuation one is C_ell semidirect C_p with ell=1+p mod p^2 a new prime outside all tag primes, with scalar action. Its count is 1+(p^d-1)ell, because each nonzero character to C_p has ell lifts by averaging prime-to-p cocycles. For d=1 simply use C_p. A106's regular module A^L semidirect P has rank Ln and valuation Ln-L+c if L>c; otherwise rank-one padding attains r.

Suppose b_*<=c. Choose a minimum-cardinality nonempty J attaining b_*, j=|J|. Then j>=3, since sum a_i>=j>binom(j,2) for j=1,2. Every proper nonempty subset I of J has b_I>b_*. Also b_*>=j because c>=binom(j,2). In all constructions below use only the factors N_J in the target; the other source factors map trivially since their distinct prime orders do not divide the target order.

For b_*<c, the regular-module upper witness is M=A^L, H=N_J semidirect (M semidirect P), with tags acting only through P. Its p-rank is Ln by the regular restriction bound: any elementary subgroup with projected rank h meets M in at most Ln/p^h dimensions. For a fixed projection sigma:P->P, cocycle lifts to M followed by lifts to H have weight

    product_{i in J} [1+(ell_i-1)1_{gamma_i!=0}]
                     [1+(ell_i-1)1_{gamma_i=chi_i}],

where gamma_i is the action label. This exact formula was proved in the preceding block-witness theorem. For invertible sigma the regular cocycle exponent is Ln-L. Expand the products by subsets R (nonzero labels) and I (equality labels). The number of invertible sigma fixing independent I rows is p^{|I|(d-|I|)}|GL_{d-|I|}(p)|, of valuation c-binom(|I|,2). Thus every weighted coefficient has valuation >=b_I+sum_{i in R} a_i. The unique minimum b_* occurs at I=J,R=empty and is attained; proper nonempty I have strictly larger b_I and empty I has c>b_*. Noninvertible sigma contributes multiples of p^{Ln} by the nonfaithful cocycle bound. Therefore when L>b_* the exact valuation is Ln-L+b_*. Pad by s rank-one factors. When L<=b_* use rank-one factors alone. If b_*=c use the p-group upper witness instead. This proves (11).

For the top window, use the independent-block construction from the preceding proof for the j tags in J. Its argument does not require the a_i to be one. Partition a character basis into j disjoint blocks containing the chi_i of dimensions d-j+1,1,...,1. For each block, Q_i is the corresponding truncated group-algebra quotient of dimension p^m_i, U_i the kernel of A->Q_i, T_i the preimage of its one-dimensional socle, with invariant functional lambda_i. Set M=A^(L+1-j) direct sum the T_i, H=N_J semidirect (M semidirect P), with theta_i(m,g)=lambda_i(m)+chi_i(g). Then rank r0=Ln+n-Q is exact by the preceding regular restriction estimate (Q<n; e.g. Q<=p^(d-2)-1+(d-1)(p-1)<p^d for j>=3,d>=3). Faithful cocycle-label fibers have size p^(r0-L-1), and the number of full-rank labels is product_i(p^m_i-1), a p-unit. In the weight expansion all (R,I) coefficients have valuation >=b_I+sum_R a_i. Again the full J,R empty term has exactly b_*. If b_*=c, the only other possible tie is I=R=empty, but its label count is p^(sum m_i)=p^d, making its valuation strictly larger. All proper nonempty I are strictly higher by the minimal-cardinality choice. For noninvertible sigma, the label-fiber proof applies verbatim: for any R,I, the kernel of the chosen invariant functionals has codimension <=|R union I| and nonfaithful action, so its cocycle dimension is at least r0-|R union I|. The coefficient provides at least |R|+|I| factors of p. Thus the nonfaithful sum is divisible by p^r0. When L>=b_* this gives exact valuation r0-L+b_*-1<r0; rank-one padding gives the entire asserted top band. Since b_*<=c, this strict saving at large L proves necessity of the full-c criterion. The uniform criterion follows because sum_J a=a|J| and binom(j,2)/j=(j-1)/2 increases with j.

## 3. Necessary equality conditions (all primes and scalar data)

Assume b_*<=c, L>=b_*, and that a target attains the lower endpoint r-L+b_*-1. A contribution of exactly this valuation must occur in the partition of the one-unit-gap proof: nonfaithful contributions have valuation >=r, empty J has lower >=r-L+c, and any active J with b_J>b_* has valuation >=r-L+b_*. Thus some faithful full GL orbit has active J of size j>=3 with b_J=b_* (not necessarily the same chosen minimizer used in construction).

Use its T,U,W, w=dim W, delta=dim U-z(U), q=dim U-n delta and v=v_p(N_surj) from the exact orbit formula. Equality requires w+delta-v=L+1 and q+w<=n(w-v-1)+s, while the affine rank-count lemma gives floor((q+w)/n)+v>=w-1. Thus equality holds. Invariant lifts are impossible: if w0>0 and w0<j, their row-completion valuation is w0(j-w0)+binom(w0,2)>=w0+1 because j>=3 (for w0=1 use j-1>=2; otherwise use binom(w0,2)>=1). If w0=j, binom(j,2)>=j. Either makes the equality impossible after the residual bound, or immediately if all rows lift. This also covers w0=w<j.

Use the annihilator module M of the preceding binary theorem, projecting onto its first w coordinates, with top V of dimension w and first radical E dual to S. It is annihilated by omega and we can use gr M. Put D=dim mM, q'=nw-w-D<=q. Projection preserves S and hence N_surj. The same Mobius dimension budget gives floor((q'+w)/n)+v>=w-1. Therefore

    m0=floor((q'+w)/n)=w-1-v,
    D>=n(v+1)-s.                                         (12)

Let Y<=V be a subspace of dimension l whose Mobius summand is nonzero and of valuation <=v; at least one exists. Put h0=dim{s in S: s(K_0) annihilated by Y}, where K_0=ker(gamma modulo W) has dimension d-j+w. Its summand valuation is h0+binom(l,2). By the original rough budget, m0>=w-l-h0, so l must be 1 or 2 (all other l give m0+h0+binom(l,2)>=w), and equality forces

    v=h0+l-1,   m0=w-l-h0.

The sharper radical lemma F_d(h)=floor(h/d)(n-1)+p^(h mod d)-1 gives q'+w>=n(w-l)+l-F_d(h0). For h0>=2 we have F_d(h0)<n ceil(h0/d)<=n(h0-1), since d>=3; hence m0>=w-l-h0+1, contradiction. For h0=1, F_d(1)=p-1, and equality requires p-1>l (otherwise m0>=w-l). We have established the restricted alternatives

    l in {1,2}, h0 in {0,1}, v=l-1+h0,
    h0=1 only if p-1>l.                                 (13)

In particular v is 0 or 1 for binary sources, and at most 2 in general. Evaluation duality says beta(K_0,Y) spans a subspace of E of codimension h0. Choose l top vectors spanning Y and h0 degree-one elements spanning a complementary first-layer subspace. By nilpotent Nakayama these generate a graded submodule B containing all of mM, with dim B=D+l. It is a quotient of the graded free module A^l direct sum A(-1)^h0, where A(-1) has its generator in degree one. Its relation kernel K satisfies, by (12) and (13),

    dim K = n(l+h0)-(D+l) <= s-l.                       (14)

Moreover omega kills every component of M. Every degree-one element is also annihilated by the entire next-to-top socle layer (span of omega and omega_i), since multiplying its degree-one expression by a monomial of degree d(p-1)-1 lands in omega M=0. Thus dim K>=l+(d+1)h0 and necessarily s>=2l+(d+1)h0. These constraints provide concrete equality conditions even beyond the bottom band proved next.

## 4. A nonscalar derivative relation has large cost

For any nonscalar linear endomorphism F of the d-dimensional variable space X, consider the ideal I_F of A generated by

    x F(y)-y F(x),       x^(p-1) F(x)       (x,y in X).

Then

    dim A/I_F <= p^(d-1)+p-1,
    dim I_F >= C=n-p^(d-1)-p+1.                         (15)

Proof: choose x such that y=F(x) is independent of x (otherwise every line is preserved, forcing a scalar by testing basis sums). Write B0=A/I_F. In B0/(x), the relation x F(z)=z y makes y times every degree-one variable zero. Hence the quotient is spanned by the p^(d-2) monomials in the variables other than x,y and by y itself, of dimension t<=p^(d-2)+1. Multiplication by x^i maps B0/(x) onto x^i B0/x^(i+1) B0, and x^p=0. If y is zero in B0/(x), then t<=p^(d-2), giving dim B0<=p^(d-1). Otherwise the last layer loses at least the nonzero y class since x^(p-1)y=0, one of the defining relations. Thus dim B0<=p t-1<=p^(d-1)+p-1. This proves (15) uniformly, without classifying Jordan forms or relying on computation.

## 5. Exact bottom band

Suppose s<=C. The equality data above would satisfy dim K<=C-l<C. A relation with a nonzero constant component would generate a cyclic submodule of dimension n in the free module. A relation with a nonzero homogeneous linear component would generate one of dimension at least (p-1)p^(d-1)=n-p^(d-1)>C, by projecting to that coordinate (a nonzero linear form can be changed to one variable). Therefore K contains no relation with such a component.

In particular the degree-one map from the free module in (14) is injective, so E has dimension ld+h0, the chosen top derivatives are independent, and beta(K_0,Y) has dimension ld. This forces K_0=X and w=j. If h0=1, there is some top vector z whose derivative has a nonzero coefficient functional f:X->F_p along the extra degree-one generator, because all first radical elements are spanned by top products. Commutation xx'z=x'xz then produces a relation whose shifted component is the linear form x f(x')-x' f(x). Choose x with f(x)!=0 and a nonzero x' in its kernel (d>=3); this component is nonzero, impossible by the preceding relation cost. Thus h0=0.

For each remaining top vector z, its first-layer derivative is now a tuple (F_1,...,F_l) of endomorphisms of X, in the independent l free variable blocks. The identities xx'z=x'xz and x^p z=0 yield relations in K whose projection to the i-th component generates I_{F_i}. If any F_i is nonscalar, (15) forces dim K>=C, contradicting (14). Thus all components are scalar. Subtract the corresponding combinations of the l chosen top vectors from the other top vectors. In the affine label matrix, the l chosen rows now vary independently over all F_p^d, while the other j-l rows are constant. If the constant rows are not independent the full-rank count is zero. Otherwise the number of completions is

    product_{i=0}^{l-1}(p^d-p^(j-l+i)),

of valuation l(j-l)+binom(l,2)>binom(l,2)=l-1=v because j>=3 and l<=2. This contradicts (13). Thus no one-unit-saving orbit can occur for s<=C, establishing exactness of the upper endpoint in this band. This proof includes nonnormal elementary subgroups and nonsolvable targets, since it is an obstruction in the universal orbit partition.

## 6. Binary three-tag case

For p=2,d=k=3,a_i=1, we have c=b_*=3, n=8, C=3 and Q=3. The only residue not covered by the preceding bands is s=4 (for L>=3). If a lower endpoint were attained there, (12)-(13) apply with h0=0.

If v=0, the generating-line alternating-form parity argument of Section 4 in [the binary four-tag proof](tagged-exact-binary-rank4-agent39.md) works for every square binary case (here j=d=3). It shows the cyclic module generated by the top vector has no degree-two part, hence D<=w<=3. But (12) requires D>=8-4=4.

If v=1, the radical is contained in the submodule generated by two top vectors. It is a quotient of (A/(omega))^2, whose radical length is 2(8-2)=12. By (12), D>=16-4=12, so equality forces that quotient to be the entire (A/(omega))^2, no additional relations. The first radical layer has dimension 6, so w=3 and K_0=X. Every other top vector derivative has scalar components: x^2 z=0 says x wedge F_i(x)=0 in the full degree-two exterior square (omega has degree three), forcing preservation of each line and hence scalar. After row changes the two varying rows are free and the remaining row constant, yielding rank-count valuation 2(3-2)+1=3 if nonzero, contradicting v=1. The last residue s=4 is therefore upper, proving the complete formula. If not all a_i=1, every nonempty subset has sum a_i>binom(|J|,2), so full correction follows from Theorem A.

## 7. Evidence and remaining work

[Lean numerical checks](../sims/TaggedScalarThreshold39.lean), eight named declarations, all PASS in Lean 4.36.0-rc2 with standard axioms only. They check invariant-lift strictness, threshold arithmetic, radical residue and free-row costs, and the binary three-tag bands. The group-theoretic, module-theoretic, and rank-count arguments above are analytic. No full formalization or independent verification is asserted. The sharp scalar threshold and exact bottom window are new beyond A27, and the three-tag binary companion is solved at every rank. Remaining parameters in the middle interval of (11) are a binary choice; the restricted alternatives (13)-(14) give a small-generator obstruction for further work.
