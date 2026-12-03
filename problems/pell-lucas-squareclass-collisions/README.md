# Pell–Lucas square-class collisions (P2742)

**Status:** Complete mathematical candidate via prior-theorem corollary.
Independent checks and novelty adjudication pending; no verified solved
count increment.

[TheoremDB P2742](https://theoremdb.org/statements/pell-lucas-squareclass-collisions/)
asks for positive indices m<n with U_m U_n square for U_0=0,U_1=1,
U_{j+2}=4U_{j+1}-U_j. The unique solution is (1,2).

[Proof and generalized collision criterion](im-results/quotient-rescaling-agent1.md).
Divide out U_gcd(m,n), then apply Mignotte–Pethő's 1993 square
classification to the rescaled Lucas parameter V_g. The residual
companion-square case reduces to an elementary classical quartic.
General integer parameters P>=4 are reduced to V_m(P) square in the
doubling case, plus the single exception (P,m,n)=(338,1,4).
