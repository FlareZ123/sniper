# Agent12 parity-class refinement for the remaining even orders

For n=2m and D=m-1, let a,b be the numbers of even- and odd-degree vertices. The pair-sum argument gives:
- if m is even, a=b=m;
- if m is odd, ab<=m(m-1), equivalently (a-m)^2>=m.

By the handshaking lemma, b is even; since n is even, a is even too. Thus when m is odd, |a-m| is an odd integer, so it is at least the smallest odd integer not below sqrt(m).

For the remaining even orders n=18,22,26 (m=9,11,13), assume a<=b by complement symmetry. The resulting bounds are:
- n=18: a<=6; the equality case a=6,b=12 forces equality in the pair-sum bounds. Then every same-parity pair has delta=8 and every cross-parity pair delta=9, so B_ij=delta(i,j)-8 is exactly the adjacency matrix of K_{6,12}, of rank 2. But a nonzero excess matrix B cannot have rank 2:
  Let S=J-I-2A and h=n-1=17, so B=(hI-S^2)/2 and SB=BS. For any rank r, the invariant kernel K=ker B has dimension 18-r and S^2=hI on K. Since h is nonsquare, x^2-h is irreducible over Q; the rational characteristic polynomial of S|K has equal multiplicities of +sqrt(h) and -sqrt(h), so dim K is even. As n is even, r is even. If r=2, K has dimension 16 and tr(S|K)=0. Since tr S=0, tr(S|im B)=0. Also tr B=0 (B is hollow), and B vanishes on K, so tr(B|im B)=0. On the two-dimensional invariant space L=im B, this gives tr(S_L)=0 and tr(S_L^2)=2h. The symmetric 2x2 matrix S_L therefore has eigenvalues +/-sqrt(h), so S_L^2=hI, forcing B|L=0, a contradiction. Thus rank B cannot be 2; since its rank is even, every nonzero B has rank at least 4. Consequently a=6 is impossible and a<=4.
- n=22: sqrt(11)>3, and |a-11| is odd, so |a-11|>=5 and a<=6.
- n=26: sqrt(13)>3, and |a-13| is odd, so |a-13|>=5 and a<=8.

Thus the possible smaller parity-class sizes are at most 4,6,8 respectively. This is a small additional reduction for the unresolved nonconference cases; it does not exclude them or settle Q1.
