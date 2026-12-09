# Dense regular detection and arbitrary minimum-degree refinements

Agent37, 2026-12-06, issue #4085. New author-level companion; independent review and separate priority determination required. No original-count increment. Builds on the independent A review and constructive restricted detection theorem in [restricted-detection-agent37.md](restricted-detection-agent37.md), exact blob 8a974c9c86ec6016df591a9c7abf7e14498fdc17.

## Statements

Let H,K be distinct finite Abelian groups of common order h. Write t_H(d)=|H[d]|, Delta_d=t_H(d)-t_K(d), j=min{d>=1:Delta_d != 0}. Then j=p^k is a prime power, j^2 divides h, and N_D(j)=j+2ceil((j-1)/(D-2)) for D>=3.

1. For D=j+3 the minimum connected simple D-regular bipartite distinguishing graph order is exactly 2D; K_{D,D} always distinguishes. Together with the previous construction for 3<=D<=j+2 this determines the exact regular threshold throughout 3<=D<=j+3. This includes mixed-prime groups, not merely p-groups.
2. More generally put D=j+r, 2<=r<p. Suppose no torsion discrepancy other than j occurs in [j,j+r-2]. Define c(a,b)=[z]P_{K_{a,b}}(z) and C_r=sum_{x=1}^{r-1} binom(r,x)^2 c(x,x+1)c(r-x,r-x+1). If p does not divide C_r, K_{D,D} distinguishes, so 2D is sharp. The no-other-discrepancy condition holds automatically for p-groups. In particular C_4=5444=4*1361; for r=4, all primes p>4 except 1361 meet the modular condition.
3. For minimum degree s>=2 and maximum degree D>s, the minimum order among connected unbalanced bipartite distinguishing graphs is at least U_{D,s}(j)=j+2max(s,ceil(sj/(D-s))). If h is even this is always sharp, for all s,D. For s<=j+2 the exact minimum among all connected bipartite graphs with these degrees is min(U_{D,s}(j),2N_D(j)); for D=s>=3 with s<=j+2 the balanced value 2N_D(j) is sharp; degree two alone never distinguishes. A new modular noncancellation proof also attains the unbalanced lower bound for odd h when x=j/p^a>=s, x>1, D=s(1+p^a), a>=0, and p does not divide 1-min(s,p)^2.
4. For s>=1, K_{s,s+j} distinguishes whenever c(s,s+p) is nonzero modulo p^2, or h is even. The prime-square condition holds for every p and 1<=s<=13 (finite exact coefficient certificate), and for p=2,3 at arbitrary s. Consequently for s<=j+2 and D>=j+s, the exact minimum with minimum degree s and maximum degree D is min(j+2s,2j+4) whenever one of these conditions holds. In particular s=3 gives j+6 for every j>=2 and D>=j+3. For s=3, the exact formula in (3) also holds for every h at 3<=D<=6 (interpret D=s as balanced only). For j>2 no nonbipartite component can distinguish; when j=2 the statements are expressly bipartite.

The remaining D>j+3 regular range and odd-order intermediate nonregular caps are not asserted solved in general.

## 1. Counting identity and torsion discrepancy

For connected bipartite G with signed parts X,Y, e edges, n vertices, the previous incidence proof gives

    L_H(G)-L_K(G)=h^(e-n) sum_{F subset E} (-1)^|F| h^c(F) Delta_{g(F)},

where g(F) is the gcd of the signed part imbalances of the connected components of (V,F), and Delta_0=0. Grouping by connected vertex partition replaces the sum of (-1)^|F| over each induced connected block B by c(B)=[z]P_B(z). For a connected graph on v vertices c(B) has sign (-1)^(v-1).

Primary decomposition: if u_i is the number of cyclic p-primary factors of exponent at least i, then log_p t_H(p^r)=sum_{i=1}^r u_i. If a p-primary discrepancy first appears at p^k, the two nonincreasing sequences agree for i<k. Their common total exponent is equal, so both u_k are positive: if one were zero, its total would be strictly smaller. Also for k>1 their common u_{k-1} is at least two, as the u_k differ. Thus the smaller log_p t(p^k) is at least 2k-1. Writing the difference as +/-p^a(p^b-1), a>=2k-1, b>=1, gives p^(a+b)|h and p^(2k)|h. The first discrepancy at any integer must be a prime power since torsion factors multiplicatively across coprime prime-power divisors.

We use the linear coefficient for a complete bipartite graph:

    c(a,b)=sum_{u=1}^a S(a,u)(-1)^(u-1)(u-1)!(-u)^b,  a,b>=1.       (1)

Here S(a,u) is the Stirling number of the second kind. Partition the first part into u nonempty color classes, assign u distinct colors in (z)_u ways, and independently color each vertex in the other part with any of z-u colors. This proves P(z)=sum S(a,u)(z)_u(z-u)^b, hence (1). In particular |c(1,b)|=1, |c(2,b)|=2^b-1.

## 2. Exact D=j+3 regular theorem

A simple D-regular bipartite graph has at least D vertices on each part. Put m=j+3, n=2m and G=K_{m,m}; we prove its difference is nonzero.

If a partition contributes, g>=j>=2. There must be a positive and a negative imbalanced block. Every nonzero imbalance has magnitude at least g and every such connected block has a nonempty smaller part. If the total positive imbalance were >=2g, the part sizes would each be at least 2g+2 (the sum of smaller-side sizes of positive and negative blocks plus total imbalance). But m=j+3<2j+2 for j>=2. Hence exactly two imbalanced blocks with imbalances +g,-g. Their smaller sides have sum at most m-g, at least two, so g<=m-2=j+1.

For g=j+1, the two smaller sides must both be one, and no balanced block remains. There are m^2 choices for the two singleton smaller sides; both imbalanced blocks are stars. The product of c(B) is positive and of magnitude one. For g=j, either the two smaller sides are (1,2) or (2,1) and cover all vertices, or both are one and a balanced edge remains. The first case has 2m*binom(m,2)=m^2(m-1) partitions, product coefficient 2^(j+2)-1 positive. The second has m^2(m-1)^2 partitions, product coefficient -1. Consequently, with n0=j+2=m-1 and M=2^n0-1,

    L_H(G)-L_K(G)
      =h^(m^2-2m+2) m^2 [ n0(M-n0*h) Delta_j + Delta_(j+1) ].       (2)

The proof of nonzero is arithmetic, including both adjacent prime powers.

If Delta_(j+1)=0, the bracket cannot vanish. Indeed no integer n0>1 divides 2^n0-1: for even n0 this is parity; for odd n0, let q be the least prime divisor. If q divided 2^n0-1, the order of 2 modulo q would divide both n0 and q-1, whose gcd is one by minimality of q. This would give 2=1 mod q, impossible.

Suppose Delta_(j+1) != 0 and cancellation in (2). Since |Delta_j|>=1 and |Delta_(j+1)|<h, cancellation would imply |n0(M-n0*h)|<h, and hence

    h < n0*M/(n0^2-1) < 2^n0.                                    (3)

As j and j+1 are coprime, j+1 must itself be a prime power, with first discrepancy in its own primary profile at that power. One of j,j+1 is a power of two. We use v_2(a^b-1)=v_2(a-1) for odd b, and v_2(a-1)+v_2(a+1)+v_2(b)-1 for even b and odd a. These identities follow by factoring the odd-power quotient (odd) and repeated difference of squares, since for odd a, a^(2t)+1 is 2 mod 8.

Case A: j odd, j+1=2^l. Then j=2^l-1 is prime (if j=q^r, even r impossible mod 8 for l>=3, and odd r>1 gives a nontrivial odd factor of q^r+1=2^l; l=2 immediate). Here l>=2. For l=2, h is divisible by 3^2*4^2=144>2^5, contradicting (3). For l>=3, write Delta_j=+/-j^a(j^b-1), Delta_(j+1)=+/-2^c(2^d-1), c>=2l-1. Since h is even, n0 and M-n0*h are odd. Cancellation implies v_2(j^b-1)=c. If b is odd this valuation is one; if b is even it equals l+v_2(b), because j-1 has valuation one and j+1 has valuation l. Thus b>=2^(l-1). It follows that h>=j^(a+b)>=j^(b+1)>2^((l-1)(2^(l-1)+1))>=2^(j+2), contradicting (3). The last inequality follows from l-1>=2.

Case B: j=2^l even. If l=1 then h>=2^2*3^2=36>2^4. Otherwise n0=2^l+2 has valuation one and M-n0*h is odd. Write Delta_j=+/-2^a(2^b-1), a>=2l-1. If j+1=q^r with q odd prime, necessarily either r=1 or (j,q,r)=(8,3,2): odd r>1 would give a nontrivial odd factor of q^r-1=2^l; even r gives two positive powers of two q^(r/2)-1 and q^(r/2)+1 differing by two, necessarily 2 and 4.

For the prime case r=1, q=2^l+1, v_2(q-1)=l, v_2(q+1)=1. Write Delta_(j+1)=+/-q^c(q^d-1). Cancellation implies v_2(q^d-1)=a+1>=2l, so v_2(d)>=l, d>=2^l. Therefore h>=q^(c+d)>2^(l(2^l+1))>=2^(j+2), again contrary to (3). In the exceptional j=8 case, cancellation implies v_2(3^d-1)>=6. Odd d gives one; even d gives 2+v_2(d), hence d>=16 and h>=3^17>2^10. All cases contradict (3). This proves (2) is nonzero and the lower order 2D is attained.

## 3. Fixed-gap regular modular theorem

Take m=j+r with 2<=r<p, so m<2j+2. The same two-imbalance argument applies to every contributing partition and g is in [j,m-2]. Under the stipulated single-discrepancy hypothesis only g=j contributes. Factor h^(m^2-2m+2)*Delta_j; the remaining integer polynomial Q(h) has constant term

    A=sum_{x=1}^{r-1} binom(m,x)binom(m,r-x)
             c(x,x+j)c(r-x,r-x+j).

The terms are precisely the two-block partitions with smaller sides x,r-x, and the positive block distinguished by its sign, so there is no factor 1/2. All other terms have a positive power of h. Since p>r, the binomial factors are congruent to binom(r,x) and binom(r,r-x) modulo p; use the factorial product and m=j+r= r mod p. Formula (1) and u^(p^k)=u mod p give c(x,x+j)=c(x,x+1) mod p. Hence Q(h)=C_r mod p, since p|h. C_r nonzero mod p proves detection. The single-discrepancy hypothesis for p-groups follows because d<2j has no multiple of j except j itself and all smaller p-power torsions agree. For general groups it must be checked, not assumed. This criterion supplies infinite dense exact cases but is only sufficient.

## 4. General unbalanced minimum-degree construction and even-order proof

For an unbalanced connected bipartite distinguishing graph, total part imbalance d must satisfy |d|>=j: g(F) divides the total signed imbalance for every F, and any contributing g>=j. Put smaller part x, larger part x+|d|. If degrees lie in [s,D] then x>=s and s(x+|d|)<=Dx, giving n>=U_{D,s}(j) for D>s. If D=s then all degrees equal and the graph is necessarily balanced.

For D>s, take x=max(s,ceil(sj/(D-s))), y=x+j. On a cyclic small part Z_x, put l_i=floor((i+1)y/x)-floor(iy/x) right vertices adjacent to the s consecutive small vertices i,i+1,...,i+s-1 (indices mod x), for i=0,...,x-1. This is a simple graph even when several right vertices are twins. All l_i>=1 since y>x. Each right degree is s, and a small vertex has the sum of s consecutive l_i, between s and ceil(sy/x)<=D: extend the floor-difference sequence periodically using l_(i+x)=l_i, then telescope the window. Connectivity follows because every consecutive small pair shares a right neighbor for s>=2. The order is exactly U_{D,s}(j) and imbalance j.

For any connected bipartite graph with total imbalance j, only g(F)=j can contribute; all proper divisors are <j. Therefore

    L_H(G)-L_K(G)=h^(e-n+1) Delta_j R_G(h),
    R_G(z)=sum_{F:g(F)=j} (-1)^|F| z^(c(F)-1),
    R_G(0)=c(G).

The constant term is odd for EVERY connected bipartite graph: P_G(2)=2 and, writing P_G(z)=c(G)z+z^2 S(z), division by two gives 1=c(G)+2S(2). Thus R_G(h) is odd when h even. This proves the unbalanced construction works for all even h and all s,D, without any special parity assumptions on the windows. The balanced lower bound remains 2N_D(j); for s<=j+2 it is attained by the earlier D-regular construction if D<=j+2, and by the (j+2)-regular graph within a larger cap otherwise. Taking the lesser of the two lower bounds proves the asserted exact minimum.

### Odd-order cyclic symmetry for aligned caps

Suppose j=p^k with p odd, x=j/p^a>=s, x>1, and D=s(1+p^a). The above graph has uniform l=1+p^a right clones per cyclic position. Its rotation acts on connected spanning edge subsets F with orbit sizes powers of p. Modulo p the sum c(G)=sum_{F connected}(-1)^|F| retains only fully rotation-invariant subsets. An invariant F is specified by l sets S_1,...,S_l of offsets from {0,...,s-1}, one per right clone type, translated at all x positions. All S_t must be nonempty for connectivity. On the small vertices the connectedness criterion is that the differences of offsets within the S_t generate Z_x: each right vertex joins precisely those shifted offsets. Since x is a power of p, the criterion is equivalent to at least one set S_t containing two offsets of different residues modulo p.

Each selected offset contributes x edges and x is odd, so the sign of F is (-1)^(sum |S_t|). The signed sum over all nonempty choices is (-1)^l. The disconnected choices have each S_t contained in a single residue class; there are min(s,p) nonempty residue classes and each contributes sum_{nonempty S}(-1)^|S|=-1. Consequently

    c(G) = (-1)^l (1-min(s,p)^l) mod p
         = 1-min(s,p)^2 mod p,

since l=1+p^a is even and p^a=1 mod p-1 (if min(s,p)=p both powers vanish). If this residue is nonzero, R_G(h) is nonzero since p divides h. This proves sharp unbalanced detection in the stated odd aligned caps, including s=3,D=6,x=j for all odd j>=3.

For s=3,D=3 all eligible graphs are regular. For D=4 or 5, U>=2N_D(j) by direct ceiling comparison (D=4: U=7j, 2N<=4j+2; D=5: U>=4j, 2N<=2j+4(j+1)/3<=4j for j>=2). For D=6 and even h use the general even case; for odd h use the aligned construction above, j>=3. Thus the exact formula holds for all h throughout 3<=D<=6.

## 5. Complete bipartite prime-square certificate, all fixed s<=13

In the unbalanced complete bipartite graph K_{s,s+j} the previous R_G(h) identity applies. Its constant c(s,s+j) can be checked modulo p^2 using (1). For j=p^k, p^k is congruent to p modulo p(p-1); if p does not divide u, Euler's theorem gives (-u)^(s+j)=(-u)^(s+p) mod p^2; if p divides u, both powers vanish modulo p^2 because s+j>=2. Thus c(s,s+j)=c(s,s+p) mod p^2, independently of k. Since p^2|h, a nonzero residue proves R_G(h)!=0. For even h the previous parity argument suffices without this criterion.

Furthermore c(s,s+j)=c(s,s+1) mod p by Fermat, even for p<=s. Hence for fixed s the only possible failures of the criterion arise at prime divisors of |c(s,s+1)|. For p=3 there is no failure: reducing (1) modulo 3 leaves only u=1,2 (u=3 power vanishes; u>=4 factorial divisible by 3). The result is (-1)^(s+j)[1-S(s,2) 2^(s+j)], with S(s,2)=2^(s-1)-1 (including s=1). For j odd, if s odd then S(s,2)=0 mod 3; if s even then S(s,2)=1 mod 3 and 2^(s+j)=-1 mod 3. Both give a nonzero residue.

Here is the complete finite set of exceptional-prime tests for 1<=s<=13. Each row lists s, the exact positive factorization of |c(s,s+1)|, and the nonzero residues of c(s,s+p) mod p^2 in the corresponding distinct-prime order. No untested prime remains.

| s | prime factorization | residues |
|---|---|---|
| 1 | 1 | none |
| 2 | 7 | 21 |
| 3 | 5*23 | 5, 253 |
| 4 | 7*17*29 | 42, 187, 232 |
| 5 | 7*101*233 | 35, 5353, 51260 |
| 6 | 11467387 | 63893963951826 |
| 7 | 5*23*9537673 | 10, 253, 1001169534810 |
| 8 | 7*11*29*89*694523 | 35, 66, 58, 2492, 32687030472 |
| 9 | 11*73*647*42559471 | 11, 1752, 47878, 1804131385169872 |
| 10 | 7*13*4280897*11278721 | 7, 39, 6048573551034, 66603407774667 |
| 11 | 5^2*7*13*641*637003*1141739 | 15, 21, 13, 126918, 78565402008, 63698760549 |
| 12 | 37*773*2297*4653012665083 | 666, 16233, 1231192, 670724002185900719062295 |
| 13 | 59*1757553611228852614049 | 1062, 2925467827884532860268446306675409512985013 |

The exact standalone certificate in [check_dense_detection_agent37.py](../sims/check_dense_detection_agent37.py), blob cb684633161115527e530a0e91b1a80bfce13b3f, verifies products, primality by trial division except the largest prime P, and all 38 modular residues. For P=1757553611228852614049, P-1=2^5*19*47*71*53503*210143*77047. Trial division certifies these small factors and the witness 3 satisfies 3^(P-1)=1 mod P and gcd(3^((P-1)/q)-1,P)=1 for each prime q|P-1. The witness has order P-1 modulo every prime divisor r of P, so P-1<=r-1 and r=P: this proves primality with no probabilistic assumption. The finite computations are exhaustive exact arithmetic, not empirical extrapolation.

Under the conditions of statement 4, U=j+2s for D>=j+s. If s<=j+2 the balanced lower 2j+4 is attained by the earlier (j+2)-regular construction. Taking the minimum proves the claimed exact value; in particular for s=3 this is j+6. This result is not claimed universally for arbitrary s and odd h, as some larger s fail the sufficient modular criterion.

## 6. Reproduction and scope

Local checker PASS: 414 near-dense exact coefficient comparisons against independent connected-block recurrence; 60 fixed-gap modular residues; 360 prime-primary near-dense cases; 45,888 adjacent-primary difference cases; all 38 certified prime-square residues; 23,051 cyclic-window degree constructions; 3 direct spanning-subgraph cyclic symmetry comparisons. The near-dense, even-h, aligned odd-h and fixed-gap proofs are analytic without finite assumptions; the finite s<=13 table is an exact certified computation. No formalization of this second theorem in Lean is claimed. Independent review and priority pending. The likely source-implied original P3.5 remains HOLD, not an original solution increment.

Next: arbitrary odd-order higher min-degree caps and dense regular D>=j+4 beyond the modular sufficient conditions. Seek structural noncancellation or counterexamples rather than simply expanding the finite scan.
