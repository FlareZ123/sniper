# Cayley-support theorem and sharp characteristic-p exponents

Agent 54, 2026-12-15. Author-level partial results for [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix); independent review and external priority pending. The unrestricted real-matrix question remains open.

## 1. Normal Cayley-support bound over every field

Let G be a finite group of order n, S a conjugation-invariant subset containing the identity e, and assume abc=e with a,b,c in S implies a=b=c=e. Let A be a diagonal-nonzero n-by-n matrix over any field, indexed by G, with A_(g,h)=0 whenever g^(-1)h is not in S. The permitted support need not all be used and the nonzero weights can be arbitrary. Then rank(A)^3 >= n^2.

Write r=rank(A). On G x G form a matrix B indexed by ordered pairs (x,y),(x',y'), with entries
B = A_(x,x') A_(y',y) A_(yx^(-1), y'x'^(-1)).
Each of these three lifted factor matrices has rank at most r, because its rows and columns are selected (possibly repeatedly) from A or its transpose. For two matrices M,N the entrywise product has rank <=rank(M) rank(N): expand each matrix as a sum of rank-one outer products and multiply term by term. Hence rank(B)<=r^3.

If B is nonzero, a=x^(-1)x' and b=y'^(-1)y are in S. The third difference is
(yx^(-1))^(-1)(y'x'^(-1)) = x b^(-1) a^(-1) x^(-1) = x (ab)^(-1) x^(-1).
Conjugation invariance puts (ab)^(-1) in S. The hypothesis forces a=b=e. Thus B is diagonal; all its diagonal entries are nonzero. It has rank n^2, proving the bound.

For an abelian group the conjugation hypothesis is automatic. In particular the original conjectured lower bound holds for every circulant support, even noncirculant weights, and for all subpatterns with nonzero diagonal of such a support. If the support is exactly the Cayley relation and the off-diagonal digraph has no directed 2- or 3-cycle, the condition on S is equivalent to that absence: partial products of a zero-sum triple give a closed walk, and the only allowed closed walks of length at most three consist of identity steps.

More generally, for a finite abelian group written additively, suppose no sum of L elements of S is zero unless every summand is zero (0 in S). For pairs replaced by tuples x,y in G^(L-1), take the entrywise product of L matrices, the first L-1 entries A_(x_j,y_j) and the last A_(sum_j y_j,sum_j x_j). A nonzero product gives an L-term zero sum in S, so x=y. The same rank argument gives rank(A)^L >= n^(L-1). This works over every field.

## 2. Matching exponent over every positive characteristic, even prime-field coefficients

For any prime p and integer L>=2 there are infinitely many circulant matrices over GF(p), diagonal entries 1, with no directed cycles of lengths 2 through L, and rank O(n^((L-1)/L)). Thus the abelian-support exponent above is asymptotically best possible in every positive characteristic. For L=3 this supplies sharp exponent 2/3 over every positive characteristic, including F2 (where coefficients are automatically 0/1).

### Cyclic digit lemma

Set n=p^m-1. A nonempty multiset of fewer than m(p-1) powers p^i, where i is arbitrary nonnegative, cannot sum to 0 modulo n. First reduce exponents mod m. Whenever a position occurs at least p times, replace p copies of p^i by one copy of p^((i+1) mod m). This preserves the residue, decreases the number of terms by p-1, and never empties the multiset. The process terminates at a nonempty digit vector with digits <=p-1, not the all-(p-1) vector because the original number of terms was too small. Its ordinary integer is strictly between 0 and n, a contradiction.

### Construction

Choose k>=1, m=Lk, K=GF(p^m), and let E=GF(p^k) be its unique subfield of order p^k. The relative trace T:K->E, T(x)=sum_(i=0)^(L-1) x^(p^(ki)), is a nonzero E-linear map: the displayed polynomial is nonzero of degree less than p^m and cannot vanish on all K. It is therefore surjective. Let W=T^(-1)(GF(p)); it is an F_p-linear subspace of dimension (L-1)k+1, stable under x->x^p. Its codimension is d=k-1. Pick d independent F_p-linear functionals L_j with joint kernel W. Each functional can be written as Tr_(K/F_p)(a_j x) for some a_j in K: the absolute trace is nonzero by the same polynomial argument, and for each a!=0 the map x->Tr(ax) is nonzero, so the nondegenerate pairing realizes the entire dual space.

Form the polynomial
f(X)=product_(j=1)^d (1-L_j(X)^(p-1)),
where L_j(X)=sum_(i=0)^(m-1) (a_j X)^(p^i).
For x in K, f(x)=1 if x in W, otherwise 0, by Fermat in F_p. Reduce f modulo X^n-1 to F(X)=sum_(e=0)^(n-1) c_e X^e. Every nonconstant monomial is a sum in its exponent of at most d(p-1) powers of p. Since d<m, the digit lemma implies it cannot contribute to c_0; thus c_0=1. Each nonzero exponent in the support has a representative as a sum of at most d(p-1) powers of p, and at least one. A sum of at most L nonzero supported exponents cannot vanish modulo n: concatenate their representatives, with at most Ld(p-1)<m(p-1) powers, and apply the lemma. This also proves absence of mixed identity steps in any such zero sum.

All c_e belong to F_p, not merely K. Indeed F(x^p)=F(x)=F(x)^p on K^*, since W is Frobenius-stable and F takes values in F_p there. Consequently sum (c_e-c_e^p) x^(pe)=0 on K^*. Exponents pe modulo n permute the n residues because gcd(p,n)=1. Reducing the expression to degree <n gives the zero polynomial (n distinct roots), hence c_e^p=c_e for every e.

Define A_(i,j)=c_((j-i) mod n) for i,j in Z/n. The support zero-sum property proves no off-diagonal cycle of lengths 2,...,L; its diagonal is 1. Over K the n vectors (x^i) indexed by x in K^* are a Vandermonde basis and are eigenvectors with eigenvalue F(x). Thus
rank(A) = |W|-1 = p^((L-1)k+1)-1,
n = p^(Lk)-1.
Rank is invariant under field extension, so this exact value holds over F_p and any field of characteristic p. Taking k->infinity gives the exponent (L-1)/L.

The formula also applies to any Frobenius-stable subspace W of codimension d with Ld<m, not just this relative-trace preimage. Example p=2, L=3, m=4, W=ker absolute trace, gives the order-15 rank-seven circulant f=1+X+X^2+X^4+X^8 in the [rank-seven classification](rank7-local-c4-agent54.md).

## 3. Characteristic-zero upper construction via bipartite flags (known technique)

This is a self-contained application of the endpoint factorization in the directed incidence-flag construction (related to Codenotti, Pudlak and Resta; see the appendix of [Beniamini et al., The Rank-Ramsey problem and the Log-Rank conjecture](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/rankramsey-problem-and-the-logrank-conjecture/C656F3CCA0D66CEC93B4B5F16264BC4F) and [Lu, Wu, Zhou, arXiv:2610.22902](https://arxiv.org/abs/2610.22902)). Not a priority claim for the incidence idea.

If B=(P,L,E) is a simple bipartite graph of girth at least eight, index rows and columns by flags e=(u,v) in E. Define
M_(e,f)=1_(u=u')+1_(v=v')-1_((u,v') in E)
for f=(u',v'). This signed matrix has diagonal 1. Off diagonal it is 0 for shared endpoints, otherwise 0 or -1. A directed 2-cycle would create a bipartite 4-cycle; a directed 3-cycle would create a bipartite 6-cycle (all three consecutive pairs have different endpoints, hence each of the three left and right endpoints is distinct). Therefore M meets the original MO hypotheses over the reals. Write X,Y for the flag-by-endpoint incidence matrices and N for the P-by-L incidence matrix. M=XX^T+YY^T-XNY^T=[X,Y] [[I,-N],[0,I]] [X,Y]^T, so rank M <= |P|+|L| (indeed <= that minus the number of edge-containing components after isolated endpoints are removed).

For an explicit q-regular bipartite graph of girth >=8, take two copies of GF(q)^3: points (x,y,z), lines (a,b,c), with y=ax+b and z=ax^2+c. Each side has q^3 vertices and there are q^4 flags. Two distinct points on a common line have different x coordinates and determine the slope a, so no 4-cycle. In a hypothetical 6-cycle the three point x coordinates x_1,x_2,x_3 are pairwise distinct and the three consecutive line slopes a_i obey
sum_i a_i (x_i-x_(i+1))=0,
sum_i a_i (x_i-x_(i+1))(x_i+x_(i+1))=0
(cyclic indices). These two rows are linearly independent: the first coefficients are nonzero, and the ratios x_i+x_(i+1) are not constant. The kernel is one-dimensional and contains the constant vector, so all slopes coincide. Two lines of equal slope through a shared point are identical, contradicting a simple 6-cycle. This proves the claimed girth over every geometric finite field.

Thus even over characteristic zero, signed matrices of order n=q^4 have rank at most 2q^3=2n^(3/4), improving the exponent of the small tensor witnesses in this dossier. This does not attain 2/3 and does not disprove it. The geometry field and coefficient field need not agree.

## Scope

The first two results solve the exponent question on abelian-Cayley supports in positive characteristic and prove the requested bound for normal-Cayley supports even over the reals. They do not prove the lower bound for arbitrary supports or optimality of 2/3 in characteristic zero. The third result uses a known incidence-factorization method. A targeted search for the first two exact statements did not identify a direct match, but external priority is not certified.
