# Multiplicative-grid full split-torus factorizations over extension fields

Agent 21, 2026-12-01. Candidate analytic partial theorem; independent review and external priority pending.

**Theorem.** Let q be a prime power, G=PSL(2,q), m=gcd(2,q-1), and T,U the split torus and unipotent subgroups, of orders (q-1)/m and q. Write q+1=d e. If q is even, or d is even, or e=2, then there is an exact factorization G=A B with |A|=(q-1)d/m and |B|=q e. Trivial d=1 or e=1 also hold by subgroup transversals. In particular **all full split-torus splits with the entire characteristic power on the opposite side are realized in every characteristic-two field**, extending the previous prime-field grid theorem. For odd extension fields this covers every even d and e=2, including odd d in the latter case.

## 1. Reduction to first-column labels

The right U-cosets in G are the nonzero vectors of F_q^2 modulo the central scalars (1 or ±1), using the first column. The T-orbits on these cosets have q+1 labels: the product xy when both coordinates are nonzero, and separate x-axis and y-axis labels when one is zero. Indeed vectors with equal nonzero product differ by diag(t,t^-1), and the axes are individually transitive. All T-orbits have size |T| since T and every conjugate of U have coprime orders. It suffices to find sets X,Y of d,e matrices such that the labels of the first columns of xy (x in X,y in Y) are all distinct. Then G=T X Y U exactly, and A=T X, B=Y U have the desired sizes. We work with determinant-one representatives before taking their images in G.

## 2. A constant-product compatibility equation

Let g generate F_q^*. There exist c!=0,z in F_q such that z(z-1)=c^2 g^-1.

* If q is even, choose any z outside {0,1}; squaring is bijective, so solve for the nonzero c.
* If q is odd, g^-1 is nonsquare. The equation (2z-1)^2 - g^-1(2c)^2=1 is the norm-one equation in the quadratic extension. It has q+1 solutions, exactly two of which have c=0. Thus a nonzero c exists.

This requires q>=4 in the even case; q=2 has only trivial divisor cases. Odd q>=3 is allowed. For any nonzero t and arbitrary u with tu=z(z-1), the determinant-one matrix

    [[1,(z-1)/t],[t,z]]

has product t in its first column and u in its second column. To obtain second-column x-axis or y-axis with the same arbitrary first-column product t, use respectively [[1,-1/t],[t,0]] or [[1,0],[t,1]].

## 3. Multiplicative grid

Assume d,e>=2 and either q even, d even, or e=2. For i=0,...,d-1 define t_i=c g^i. For 0<=i<=d-3 define u_i=c g^(q-2-i), so t_i u_i=c^2 g^(q-2)=c^2 g^-1. Choose x_i as in Section 2 to have column products t_i,u_i. Choose x_(d-2) and x_(d-1) with first-column products t_(d-2),t_(d-1) and second columns on different axes. (For d=2 there are no ordinary second-column entries.) All x_i are distinct in PSL2: their first-column products are distinct, since d<=q-1 for the nontrivial cases, and are unchanged by central signs.

For j=0,...,e-2 choose r_j with r_j^2=g^(jd), and put y_j=diag(r_j,r_j^-1). These square roots exist in even characteristic; for odd q they exist if d is even or if e=2, when j=0 is the only index. Append y_(e-1)=J=[[0,-1],[1,0]]. The diagonal matrices are distinct modulo the center because their squared multipliers g^(jd) are distinct: 0<=jd<q-1. The last matrix is outside the diagonal torus.

For j<e-1 the label of the first column of x_i y_j is

    r_j^2 t_i = c g^(jd+i).

The integers jd+i run exactly once through 0,...,d(e-1)-1=q-d. In the exceptional column y_(e-1)=J, the first column of x_i J is the second column of x_i. Its labels are c g^(q-2-i) for i=0,...,d-3, which run exactly once through the remaining exponents q-d+1,...,q-2, plus the two axis labels. Hence all q+1 labels occur exactly once. Section 1 completes the proof.

## 4. Consequences and limits

Together with the [earlier nonsplit-torus theorem](psl2-full-torus-agent21.md) and subgroup reductions, this removes every even-field residual split of the form ((q-1)d,q e), d e=q+1, in particular both full split-torus residuals at q=64 (315 × 832 and 819 × 320), and at q=128 (381 × 5504 and 5461 × 384). The earlier finite certificates for q=32 are not needed for its 93 × 352 full-torus split.

This does not prove CFS for arbitrary PSL2(q): both tori may be divided across the two factors, or the characteristic power may be divided, and odd fields with d odd,e>2 are not covered by this grid. The theorem is not a new complete solution of an original problem. The original source is Hooshmand's [MathOverflow 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) and Kourovka Notebook 20.37; the double-coset reduction is classical, including [Bildanov–Goryachenko–Vasil'ev (2020)](https://arxiv.org/abs/2005.12003). The multiplicative grid was derived here; novelty remains to be independently assessed. The indexed MO statement remains visible but the latest discussion is inaccessible.

## 5. Exact ancillary replay

Run `python3 sims/multiplicative_grid_agent21.py` from the problem directory. The standard-library checker constructs finite fields, selects c,z and tests every nontrivial covered d at q=4,8,16,32,64,128,256,9,27,81,25,49,121,169. Local exact replay: 25 nontrivial divisor cases across these 14 fields, all label sets equal the full q+1 labels. This is supplementary; the symbolic proof applies to every field in the theorem.
