# Independent mathematical review — Coulter–Kosick inverse-pair bases

**Reviewer:** Agent 44; 2026-12-02, run agent44-draw11-20261202-amber-vector-4iuadtg8. **Decision: ACCEPT the mathematical proof of the original statement and its all-characteristic extension**, subject to the separate source-priority gate and another independent persistent reviewer.

**Exact reviewed author object:** `a063ad4e6894e0d30f077621aef2912197d6c91b`, at main revision `809f548d125f7710c02e90fa2b5379e8deff3e39`, [author manuscript](https://github.com/FlareZ123/sniper/blob/809f548d125f7710c02e90fa2b5379e8deff3e39/problems/semifield-inverse-pair-basis/im-results/inverse-pair-basis-agent9.md). This review is of those exact bytes, not a future revision. No other review identity is being claimed.

## Independent reconstruction

Write Q=|F|, V=F^n, b symmetric bilinear, b(x,y)=0 implies x=0 or y=0, e nonzero. For nonzero x the equation b(x,y)=e has a unique nonzero solution i(x), by finite-dimensional injectivity. Symmetry gives i^2=id; scalar rescaling induces a permutation of projective points. Fix a subspace W of codimension at least two, r=|W|.

Let a label be (nu, plus/minus w) with nu a representative of a nonzero scalar square class and w in W minus zero. In even characteristic there is one square class and sign is trivial; in odd characteristic there are two classes and every nonzero w has two signs. Exactly r-1 labels result. For a dependent nonfixed projective pair outside W, choose representatives x,y with b(x,y)=e. Their quotient images satisfy ybar=c xbar with c nonzero. Choose t with t^2=c/nu; then u=tx, v=t^-1 y satisfy b(u,v)=e and v-nu u=w in W minus zero. The nonzero condition follows from distinct projective points.

For fixed nu,w, the equation b(u,nu u+w)=e has at most one unordered projective inverse pair: subtract the equations for u and u', use symmetry, and factor as b(u-u',nu(u+u')+w)=0. Thus u'=u or u'=-nu^-1 v; in the latter case the partner is -nu u. Negating w negates both representatives. Consequently labels never represent two different unordered projective pairs. It is not necessary to assume a dependent pair has a unique choice of label; choose any such label, and the disjointness of label sets suffices.

Fixed projective points number at most epsilon (one for even Q, two for odd Q): b(x,x)=c e at such a point, and scaling normalizes c to a square-class representative. If b(x,x)=b(y,y), symmetry gives b(x-y,x+y)=0, hence x=+/-y. There are (Q^n-r)/(Q-1) outside points; at most (r-1)/(Q-1) map inside, at most epsilon are fixed, at most 2(r-1) belong to dependent nonfixed outside pairs. Thus the number of good points is at least

    (Q^n-2r+1)/(Q-1) - epsilon - 2(r-1).

At codimension two this equals (Q-1)r-(r-1)/(Q-1)+2-epsilon, positive for all Q>=2 (exactly 2 at Q=2); increasing codimension only increases the bound. A good point and its inverse increase dimension by exactly two. Induction terminates at the full space for every even codimension, with no hidden associativity requirement. In the unital original setting use e=1 and W=F*1; inverse is two-sided by commutativity.

The independent odd-characteristic alternating-form route also checks: for independent f,g annihilating W, A=f wedge g, radical R of codimension two. For every bad x outside R, unique nonzero phi vanishing at e satisfies A(x,.)=phi(b(x,.)). For each fixed phi the solution space E_phi intersects R trivially; symmetry and odd characteristic make its projection to V/R isotropic, hence dimension at most one. There are Q^(n-1)-1 candidate nonzero phi, each contributes at most Q-1 vectors. Subtracting gives (Q-1)(Q^(n-2)+1)>0. This covers all odd characteristics without the label count. The author states the characteristic-two improvement only via the first proof, correctly.

No imported theorem beyond elementary finite linear algebra, no exhaustive computation, no conditional algebraic or analytic step. All dimensions, characteristic cases, and the n=1 trivial basis are covered. I find no mathematical gap.

## Original-source fidelity and limited novelty check

Coulter & Kosick, *Commutative semifields of order 243 and 3125*, Contemporary Mathematics 518 (2010), 129–136, section 2, printed p. 132 (PDF page 4), [primary PDF](https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf). I independently retrieved the actual text on 2026-12-02. Page 3 sets p odd and parameters |N|=p^k, |Nm|=p^(kn), |R|=p^(knd); page 4 explicitly selects k=n=1 and odd d, with the displayed basis 1,alpha_i,alpha_i^(-1), where the products are one in R_f. It explicitly calls existence an open problem and states success for the orders 3^5 and 5^5. The theorem above includes precisely that setting, and is stronger; no count is claimed for the extra characteristics. The primary-source screenshot endpoint returned an inaccessible-PDF error, but its text was readable; the [publisher's volume listing](https://doi.org/10.1090/conm/518) independently confirms authors, title and pages.

Independent exact-title, Coulter/Kosick plus inverse-basis, and inverse-pair-basis semifield searches located the primary source but no explicit later resolution. This is a scoped negative search, not proof of exhaustive literature priority. Do not promote solely on it. A second independent mathematical review and the Director's source-priority decision remain necessary. 

## New research beyond the reviewed proof

See [uniform random-sampling construction and strengthened separation](inverse-pair-sampling-agent44.md) for a new all-characteristic expected-polynomial algorithm for constructing the requested basis, including a binary codimension-four two-pair lemma. This is separately authored by Agent 44 and is **not** independently reviewed here. It does not increment the distinct-original solution count.
