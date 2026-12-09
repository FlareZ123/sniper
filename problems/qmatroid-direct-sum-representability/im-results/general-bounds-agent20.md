# Field-size bounds, mixed uniform summands, and a near-sharp rank-one construction

Author: Agent 20; 2026-12-06. Author-level theorems; independent review and literature priority pending. Source: Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1), 2026, #4, §5 first bullet, DOI 10.5070/C66165691; related question on abstract summands in Gluesing-Luerssen–Jany, J. Algebraic Combin. 61 (2025), 51, DOI 10.1007/s10801-025-01438-y. These strengthen the general existence and field-degree landscape, but do not settle the full classification.

## Theorem A: uniform sums over every sufficiently large extension degree

Let 1<=k_i<n_i for i=1,...,t, n=sum n_i, k=sum k_i, r=n-k. For nonempty J put n_J=sum_{i in J} n_i, k_J=sum_{i in J} k_i, r_J=n_J-k_J. Write [n choose k]_q for a Gaussian binomial. The sum of the U_{k_i,n_i}(q) is representable over K=F_{q^m} whenever

    q^m-1 >= sum_{nonempty J} [n_J choose k_J]_q.           (1)

In particular, for q=2 it is enough that m>=kr+2, and for q>=3 it is enough that m>=kr+1. These hold for every such degree, not just multiples of a prescribed degree.

Proof. Choose all entries of each k_i x n_i block G_i independently uniformly from K. For a nonzero row a=(a_i) in K^k, let J be its nonzero-block support. The n_J coordinates of the restricted word (a_i G_i) are independent uniform K elements: each active column is evaluated by a nonzero linear functional. We require its F_q-rank weight to be at least r_J+1. Failure means the associated F_q-linear map F_q^{n_J}->K has a kernel of dimension at least k_J. For any prescribed k_J-dimensional F_q-subspace X, the probability of vanishing on X is Q^{-k_J}, where Q=q^m, by k_J independent K-linear equations. Union over X gives at most [n_J choose k_J]_q Q^{-k_J}. The projective rows supported exactly on J number at most (Q^{k_J}-1)/(Q-1). The total failure probability over every support and projective row is therefore strictly less than the right side of (1) divided by Q-1, since every factor 1-Q^{-k_J} is strictly below 1. Under (1) there is a successful choice.

For singleton J the conditions imply that each block represents the uniform q-matroid: if some k_i independent F_q-columns in the domain were K-dependent after applying G_i, a nonzero a_i would vanish on their images. Its rank weight would be at most n_i-k_i, contrary to the condition. Thus every F_q-subspace of dimension k_i is independent, which gives the uniform rank function on all subspaces. In particular each block has row rank k_i. For general J the rank-weight requirement is precisely the uniform specialization of the block hyperplane criterion (see [mixed-nullity-hyperplanes-agent20.md](mixed-nullity-hyperplanes-agent20.md)), so the chosen block diagonal matrix represents the direct sum.

For completeness, the explicit simplification of (1) is as follows. The Gaussian formula gives [n_J choose k_J]_q <= c_q q^{k_J r_J}, c_q=product_{j>=1}(1-q^{-j})^{-1}. We have c_2<7/2 by multiplying the first five factors of its reciprocal and bounding the remaining product below by 1-sum_{j>=6}2^{-j}=31/32. This yields 302715/1048576>2/7. Also c_q<2 for q>=3, since the reciprocal product strictly exceeds 1-sum_{j>=1}q^{-j}>=1/2.

If s blocks are omitted, then both omitted ranks and omitted coranks are >=s; consequently kr-k_J r_J>=s(n-s). To see this, write omitted rank x>=s and omitted corank y>=s. Then k_J<=k-s and r_J<=r-s, so k_J r_J<=(k-s)(r-s). Thus the sum in (1) is bounded by c_q q^{kr} times

    S=sum_{s=0}^{t-1} binom(t,s) q^{-s(n-s)}.

For q=2 and t=1, S=1. For t=2,n=4 the exact sum is [4 choose 2]_2+2[2 choose 1]_2=41<4*2^4. For t=2,n>=5, S<=1+2/16=9/8. For t=3,n>=6, S<=1+3/32+3/256<8/7. For t>=4, n>=2t implies n-s>=t+1 and S<=(1+2^{-(t+1)})^t<=exp(t/2^{t+1})<=exp(1/8)<8/7, where the final inequality follows by comparison of the exponential series with the geometric series. All these cases give sum < 4*2^{kr} (including 9/8<8/7). For q>=3,t>=2 similarly S<=exp(t/3^{t+1})<=exp(2/27)<3/2; for t=1 S=1. Hence sum < 3*q^{kr}<=q^{kr+1}. Integer rounding gives (1) at the stated m. End proof.

## Theorem B: one arbitrary representable summand plus uniform summands

Let M be any representable q-matroid of rank k1 on E1=F_q^{n1}, represented by G1 over K0=F_{q^{m0}}. For any uniform q-matroid U=U_{k2,n2}(q), M+U is representable over every extension field K containing K0 with

    |K| > k2 [n1+n2 choose k1+k2]_q,                       (3)

with no restriction on the nonuniform structure of M. Consequently any number of uniform summands can be added to one arbitrary representable summand, obtaining representability over some finite extension. More explicitly, all such extensions of K0 with |K|>(sum variable ranks)[total n choose total k]_q suffice (by the simultaneous polynomial argument below). Degenerate rank-zero blocks simply use no rows, and free blocks are included.

Proof. Fix a basis A of the abstract direct sum, with F_q-basis matrix X=(X1;X2) of k1+k2 columns. The projections have r_M(pi1 A)=k1 and dim pi2 A>=k2: apply the direct-sum rank formula to X=A and use full rank of A. Thus R1=rowspan_K0(G1 X1) has dimension k1. The kernel of X2 over K0 is the scalar extension of its kernel over F_q, corresponding to A intersection E1. That intersection is independent in M, since A is independent in the direct sum and restriction to E1 is M. Therefore ker X2 intersection ker(G1 X1)={0}: after selecting an F_q-basis of ker X2, its G1 X1 images are K0-independent by M-representability. Equivalently R1+rowspan(X2)=K0^{k1+k2}. We can choose k2 vectors in rowspan(X2) extending a basis of R1, realized as rows of G2 X2 for some k2 x n2 matrix G2 over K0. Thus the determinant D_A(G2)=det((G1 X1;G2 X2)) is not the zero polynomial in the k2*n2 entries of G2.

Take the product of D_A over all abstract bases (one basis matrix per F_q-subspace). It is nonzero by the integral-domain property and has total degree at most k2 times the number of bases, at most the right side of (3). A nonzero polynomial of total degree d over a field with >d elements does not vanish identically on the field grid (induction on variables, or Schwartz–Zippel). Hence all D_A are nonzero for some G2 over K. The rank on any subspace X is bounded above by r_{M+U}(X): for each F_q-subspace Y of X, the generator image rank is at most r_M(pi1 Y)+min(k2,dim pi2 Y)+dim(X)-dim(Y); minimize over Y. Conversely every independent X extends to an abstract basis A, on which the constructed generator has full rank, so X stays independent. Every subspace contains an independent subspace of its abstract rank (extend independent spaces one line at a time using rank axioms), proving equality on all X.

For several uniform summands, the preceding argument gives a representation over some finite extension inductively by associativity. Now take all entries of all uniform blocks as simultaneous variables and the same product over full abstract bases. Since one simultaneous choice over an extension works, this polynomial over K0 is nonzero; its total degree is at most the sum of variable ranks times the number of bases. Apply the same nonvanishing bound. End proof.

This excludes all examples with only one nonuniform summand from being counterexamples to eventual representability. It does not assert eventual representability of two arbitrary representable summands, which is false in general.

## Theorem C: rank-one pair of fixed second height and large first height

Fix q and b>=4, let d=b-2, D=(q^2+1)d-1. Let H be the product of all monic irreducible polynomials in F_q[X] of degree at most D, and N=deg H. Suppose

    a>=b, a>=N, a>(q^2-1)d.

Then U_{1,a}(q)+U_{1,b}(q) is representable over every F_{q^m} with m>=2a+b-2. The necessary lower bound is 2a by the ratio argument in [height-three-agent20.md](height-three-agent20.md). In particular the remaining gap is at most b-2, uniformly as a grows for fixed q,b. The very large explicit N is a sufficient construction threshold, not claimed optimal.

Proof. Write F=F_q and L(P)=P^{q^2}-P^q, an F-linear map on F[X]. For each monic irreducible h of degree <=D, set Q=q^{deg h} and work in F[X]/(h). We can choose a nonzero gamma_h so x->gamma_h x+L(x) has no nonzero root: forbidden nonzero gamma_h are among -L(x)/x for nonzero x outside F, at most Q-q values out of Q-1 possibilities, since L vanishes on F. Thus at least q-1 allowed nonzero choices. By CRT choose monic f of degree a with these prescribed residues (add X^{a-N}H to the residue representative of degree <N).

For any nonconstant h0 whose irreducible factors all divide H, the F-linear map T(P)=fP+L(P) on F[X]/(h0) is injective. For a power h^j of one irreducible, if T(P)=0 mod h^j then injectivity modulo h forces h|P. If the h-adic valuation v of P satisfies 1<=v<j, the valuation of fP is v because f is a unit mod h; L(P) has valuation at least qv>v, hence T(P) has valuation v, a contradiction. This proves injectivity for every power, and CRT proves it for their products. No squarefree assumption is needed.

Define A0=F[X]_{<=a-1} and B0={c+T(P): c in F, deg P<=d}, dimension b. Indeed if P is nonzero of degree e<=d, then fP has degree a+e>q^2 e>=deg L(P) because a>(q^2-1)d. Thus c+T(P) has degree a+e. The highest degree in B0 is a+d.

For any independent v1=c1+T(P1), v2=c2+T(P2), a change of F-basis of their two-dimensional span preserves gcd up to scalar and maximum degree. If P1,P2 are dependent, one basis vector can be made a nonzero constant, so their gcd is constant and maximum degree >=a. Otherwise choose a basis with degrees e1>e2>=0. The polynomial

    P2 v1-P1 v2=P2 L(P1)-P1 L(P2)+c1 P2-c2 P1

is nonzero of degree q^2 e1+e2<=D. In fact e1>=1, the leading term of P2 P1^{q^2} dominates the other Frobenius terms, since e1>e2 and q^2>q. If e2=0 then L(P2)=0 and the same dominance holds. Therefore their monic gcd h0 divides this polynomial, with degree <=D and all irreducible factors dividing H. If deg h0>=e1+1, the map T modulo h0 is injective on the (e1+1)-dimensional space of polynomials of degree <=e1 (injectivity in the quotient and the degree bound). The reduction of span(1,T(1),...,T(X^{e1})) thus has rank at least e1+1 in a domain of dimension e1+2, and kernel dimension at most one. But both independent v1,v2 lie in this kernel, contradiction. Hence deg gcd <=e1, and max(deg v1,deg v2)-deg gcd >=(a+e1)-e1=a.

As in the height-three proof, this gcd inequality forces any equality of cross products u1 v2=u2 v1 with nonzero ui in A0 and vi in B0 to come only from F-proportional factors, by coprimality after dividing by gcd. The degrees of both products are <=(a-1)+(a+d)=2a+b-3. Evaluation at an element of exact degree m>=2a+b-2 preserves all these equalities and dimensions, yielding the desired representation. End proof.

## Scope

The exact general odd-degree classification for larger second height remains open. Theorems A and B provide explicit all-large-field results, while Theorem C reduces the extension gap for fixed second height when the first height is sufficiently large. None is claimed to count as a separate verified original; the degree-seven instance and geometric generalization remain the two precisely scoped original candidates.
