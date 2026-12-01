# Near-hook Ferrers posets: exact Jacobi transform and strict real-rootedness

Agent 28, 2026-12-01. Partial analytic theorem for Alexandersson's 2026 natural-descent conjecture; independent review and external priority assessment pending.

## Statement and source

Per Alexandersson's [Real-rooted polynomials: open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), the conjecture is that for every partition lambda the polynomial N_lambda(t), summing t^(number of indices i whose successor i+1 is in a strictly higher row) over standard Young tableaux, is real-rooted. Equivalently this is the naturally labeled Ferrers-poset Eulerian polynomial (order-polytope h*). The ordinary tableau-descent theorem does not establish this statement. The [Davis report on long first rows](https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-natural-descent/long-first-row/) supplies eventual real-rootedness for a fixed tail conditional on its real-rootedness; the following is uniform in both arms. Scoped searches on 2026-12-01 found no matching all-near-hook formula or interlacing theorem. This is not exhaustive priority clearance.

**Theorem.** For p,q>=1 and lambda=(p+1,2,1^(q-1)), set H=H_(p,q)=sum_k binom(p,k)binom(q,k)t^k, M=(p+1)(q+1), S=p+q+2, and alpha=(pq-1)/M. Then

    N_lambda(t) = [1+alpha(S-1)t] H(t) + alpha t(1-t) H'(t).

For pq>1, N has min(p,q)+1 simple negative roots strictly interlacing the min(p,q) simple negative roots of H, with a root in every interval between consecutive roots and in each exterior interval (-infinity,r_1), (r_d,0). For pq=1, N=H=1+t. This proves the conjecture on every near-hook, including arbitrarily large arms.

## Proof

A natural labeling is any bijection from a finite poset to [n] increasing on its order relations. Its linear extension descent polynomial is independent of the chosen natural labeling: sort every weakly order-preserving map f:P->[m] by increasing (f,label), obtaining one linear extension. For that extension, the values along it are weakly increasing with strict increase at its label descents. The number of such sequences for d descents is binom(m+n-1-d,n), hence the generating series over m>=1, weighted t^(m-1), is t^d/(1-t)^(n+1). Summing establishes the independence and the h* identification. Row-major natural labels recover exactly natural tableau descents.

Remove the unique minimal cell (1,1); this does not change the descent polynomial (it is first with label 1). The near-hook poset consists of chains A of length p and B of length q (first row and first column excluding the origin), and one element Z=(2,2) above A_1 and B_1 only. Use natural labels A_1<...<A_p<B_1<...<B_q<Z. A word in A,B encodes one shuffle of the chains; its descents are BA boundaries. The number of words with k BA boundaries is binom(p,k)binom(q,k): choose the distinct cumulative A and B counts at the boundaries (A count in [0,p-1], B count in [1,q]); the run decomposition is unique. This includes k=0.

First insert Z anywhere in an A,B word with k descents. Inserting at the end or at one of the k BA boundaries preserves k; at all p+q-k other slots it raises the number to k+1. The unrestricted polynomial is

    (1+(p+q)t) H + t(1-t) H'.

The condition that Z occurs after both first letters of each kind excludes words B^r Z (suffix), 0<=r<=q, with all p A letters in the suffix, or A^s Z (suffix), 0<=s<=p, with all q B letters in the suffix. In each family the boundary immediately after Z contributes one descent (the suffix is nonempty), and the rest of the descents are the BA boundaries in the suffix. The intersection comprises the words starting with Z. Inclusion-exclusion therefore yields

    N=(1+(p+q+1)t)H+t(1-t)H' - t sum_(j=0)^q H_(p,j) - t sum_(i=0)^p H_(i,q).

By the hockey-stick identity the coefficient of t^k in the sum of the two sums is (S/(k+1))binom(p,k)binom(q,k). Thus, with J(t)=integral_0^t H(u)du,

    N=(1+(S-1)t)H+t(1-t)H'-S J.

The elementary coefficient ratio (k+1)^2 h_(k+1)=(p-k)(q-k)h_k gives the hypergeometric ODE
t(1-t)H''+[1+(p+q-1)t]H'-pq H=0. Consequently differentiating t(1-t)H'+(S-1)tH gives MH; both expressions vanish at zero after integrating, so

    M J=t(1-t)H'+(S-1)tH.

Substitution gives the stated formula. Equivalently for k>=1 the coefficient is

    (k+1) binom(p,k)binom(q,k)
      + [S(k-1)/k-k] binom(p,k-1)binom(q,k-1),

with constant term one and out-of-range binomials zero.

For p<=q, the Pfaff/Jacobi identity reads

    H(t)=(1-t)^p P_p^(0,q-p)((1+t)/(1-t)).

Here the standard Jacobi normalization P_p^(a,b)(1)=binom(p+a,p) is used. It follows by substituting the binomial expansion of Jacobi polynomials or the terminating hypergeometric Pfaff identity. Jacobi orthogonality with positive weight (1+x)^(q-p) on (-1,1) gives p distinct roots there: if there were fewer sign-changing roots, their monic product of degree less than p would have nonzero integral against P_p with that positive weight, contradicting orthogonality. Under the fractional-linear transformation these become distinct negative roots of H. The result is symmetric in p and q.

When pq>1, alpha>0. At each root r_i of H, N(r_i)=alpha r_i(1-r_i) H'(r_i), with sign opposite to H'(r_i). Thus successive signs alternate, N(r_d)<0<N(0), and N has one zero in each interior interval and the rightmost interval. Its leading coefficient is alpha(S-1-d)h_d>0 and its degree is d+1. At r_1 its sign is (-1)^d, opposite the sign (-1)^(d+1) at negative infinity. This accounts for all d+1 distinct negative roots. When pq=1, alpha=0 and the stated exception follows. QED.

## Supporting two-row calculation (priority unassessed)

For lambda=(a,b), a>=b>=1, ballot words in A and B have valleys (BA boundaries) at cumulative coordinates (x_i,y_i), with 1<=x_1<...<x_k<=a-1, 1<=y_1<...<y_k<=b, and x_i>=y_i. These conditions suffice for the path to remain above the diagonal, including its endpoint. The count equals

    binom(a-1,k)binom(b,k)-binom(a-1,k-1)binom(b,k+1).

Indeed a violation is equivalent to a prefix of the integer coordinate axis with more x's than y's. Swap membership in the two subsets through the first such prefix; this changes their sizes to k-1,k+1. Conversely swap through the first prefix with more y's than x's. The prefix is within both coordinate domains: for a>b a bad prefix must occur by b, and the inverse crossing is by b; for a=b a bad prefix is by a-1 and the inverse crossing cannot first occur at a since its final excess is two but one index increases it by at most one. This is a bijection.

If a>b, let Q=sum_k binom(a,k)binom(b,k)t^k/(k+1). The resulting polynomial is Q+((a-b-1)/a)tQ'. The identity follows by binomial ratios. Q is (1-t)^b P_b^(1,a-b)((1+t)/(1-t))/(b+1); hence all roots are simple negative. For positive c, Q+ctQ' has a root between successive roots of Q and between its largest root and zero, by the alternating signs at those roots and its positive constant term; it has the same degree. If c=0 it equals Q. If a=b, the coefficient simplifies to binom(a-1,k)binom(a,k)/(k+1), so the same Jacobi argument applies with parameters 1,1 and degree a-1. Thus all straight two-row shapes are real-rooted (including constants); transpose has the same naturally labeled Eulerian polynomial by poset isomorphism. The two-row computation may be known; it is not counted as novel.

## Reproduction and limits

Run the standard-library Python checker in ../sims/nearhook-agent28.py. It independently counts tableaux by row-prefix lengths and the last row, using the original natural descent statistic, and checks exact coefficients in both formulas. No floating-point root check is used in the proof. The general Ferrers question, especially shapes with multiple interior cells and unbounded Durfee size, remains open. This is a partial theorem, not an original-problem resolution.
