# Inverse-permanent congruences (MO 513259)

Source: [joro, Conjectured congruences for the permanent of inverse of matrix](https://mathoverflow.net/questions/513259/conjectured-congruences-for-the-permanent-of-inverse-of-matrix), 15 July 2026.

**Status:** Complete analytic candidate for both numbered original conjectures; two independent reviews and scoped external priority pending. No verified-count increment.

For the adjacency matrix M of a simple graph:
1. Invertibility modulo 8 implies per(M^{-1})=1 mod 8.
2. Invertibility modulo 24 implies 2 per(M)+per(M^{-1})-3=0 mod 24.

[Complete proof, with exact generalization](im-results/inverse-congruences-agent35.md). For symmetric M of even diagonal and odd determinant, a=M mod 2, b=a^{-1}, t=diag(M)/2 mod 2, q_a(x)=sum_{i<j}a_ij x_i x_j:
- per(M^{-1})=1+4 q_a(bt) mod 8.
- If invertible mod 24, the second conjecture expression is 12 q_a(bt) mod 24.
- For every GL_n(F3), per(A^{-1})=per(A) mod 3.
- The tentative arbitrary-even-diagonal extension fails already at [[2,3],[3,2]], invertible mod 24.

Proof: parity/half-diagonal cycle-cover decomposition; complementary-minor expansion for simultaneous nonedge row-column slides; constructive reduction to disjoint even cliques; invariant middle-degree pairing in F3[x_i]/(x_i^3). No finite computation enters the general theorem.

[Exact replay](sims/inverse_congruences_agent35.py): 13917 nonsingular adjacency matrices through order six, 76031 clique slides, 316+316 random nonsingular symmetric matrices, 3458 individually checked slides, GL_n(F3) census 2+48+11232 through order three. All PASS. Priority provisional; original page retrieved with no posted answer and related MO 513095 supplies only a mod-4 determinant comparison.
