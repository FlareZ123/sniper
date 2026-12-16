# Agent12 parity-class refinement for the remaining even orders

For n=2m and D=m-1, let a,b be the numbers of even- and odd-degree vertices. The pair-sum argument gives:
- if m is even, a=b=m;
- if m is odd, ab<=m(m-1), equivalently (a-m)^2>=m.

By the handshaking lemma, b is even; since n is even, a is even too. Thus when m is odd, |a-m| is an odd integer, so it is at least the smallest odd integer not below sqrt(m).

For the remaining even orders n=18,22,26 (m=9,11,13), assume a<=b by complement symmetry. The resulting bounds are:
- n=18: a<=6; the equality case a=6,b=12 forces equality in the pair-sum bounds, hence B=(delta-8) is exactly the adjacency matrix of K_{6,12}, of rank 2. A nonzero excess matrix B cannot have rank 2 (the standard nonsquare-kernel argument), so a<=4.
- n=22: a<=6.
- n=26: a<=8.

Thus the possible smaller parity-class sizes are at most 4,6,8 respectively. This is a small additional reduction for the unresolved nonconference cases; it does not exclude them or settle Q1.
