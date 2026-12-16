# Endpoint-gap simplex theorem (Agent55)

Issue #4169. Author-level all-order proof; independent review and external priority pending. Twelve left laws and twelve reversal-complements, all positive integral length<=4 and distinct from the prior 162 explicit laws, give at least 186 long narrow Mahonian functions. No unrestricted classification or original count increase.

## General diagonal-slice transfer

For w=(a,v,d) with standardized interior v of length m=n-2>=2, let M(v)=MAK(v), A=#(v<a), D=#(v<d), e=[a<d], x=rank of the first letter of v, I_A=[x<=A], I_D=[x<=D], J_D=[last rank of v<=D], h_D=number of maximal nonempty runs of letters with rank>D. Consider

    F(w)=M(v)+1-h_D-D J_D+(1-e)(1-I_A-I_D)+g_e(A,D).

Here g_0,g_1 may depend on m. For fixed v the endpoint pairs are uniquely parameterized by e=1,0<=A<=D<=m and e=0,0<=D<=A<=m, including both choices at A=D. Use formal q as generating variable, [i]=sum_{j=0}^{i-1} q^j, P_i=product_{j=1}^i [j], W_i(z)=product_{j=0}^{i-1}(1+q^j z). We prove that the diagonal-slice identity

    sum_{D=0}^i q^{i-D+g_0(i,D)} = sum_{A=0}^i q^{g_1(A,i)}       (DS)

for i=0,...,m implies the exact distribution

    sum_{w in S_{m+2}} q^{F(w)}=P_m (1+q) sum_{0<=D<=A<=m} q^{g_0(A,D)-D}.    (1)

Consequently any g_0 with triangular sum [m+1][m+2]/(1+q), together with a matching diagonal g_1, gives a Mahonian law.

Proof. Use the ordinary increasing-rank slot-history model and its combinatorial bijection, weights and four-state product formulas proved in [A32 final shell laws](final-shell-laws-agent32.md), Section 2; also [A55 two-ended cut](two-ended-cut-mak-agent55.md). Write T_i=(1+z)(1+q^i z)D_q, D_q f=(f(z)-f(qz))/((1-q)z), first-left attachment Lf=(1+z)f/z. At cut D>=1 the ordinary vectors for (I_D,J_D)=(11,10,01,00) are B_D,zB_D,q^D zB_D,q^D z^2B_D, where B_D=P_D product_{j=1}^{D-1}(1+q^j z). Weight by q^{1-h_D-DJ_D}, implementing q^{-h_D} by z->z/q. Summing over right state gives left-filled vector q^{1-D}P_D W_D and left-pending vector P_D zW_D. At D=0 only pending z occurs, also given by the second formula.

For D<i the weighted vector with left sentinel still pending just before first left attachment at rank i is q^{i-D-1}P_{i-1} zW_{i-1}, since (T_i-L)(zW_{i-1})=q[i]zW_i. At D=i with left sentinel filled, every A>=i in the e=0 branch has I_A=I_D=1, so define

    S_f(i)=sum_{A=0}^i q^{g_1(A,i)}+q^{-1}sum_{A=i}^m q^{g_0(A,i)}.

If D<i and attachment rank is i, I_D=0, I_A=[A>=i], hence

    S_p(D,i)=sum_{A=0}^D q^{g_1(A,D)}
           +q sum_{A=D}^{i-1} q^{g_0(A,D)}
           +sum_{A=i}^m q^{g_0(A,D)}.

Put H_i=sum_{D=0}^{i-1}q^{-D} S_p(D,i), for 1<=i<=m+1 (the final index is formal; no extra letter is inserted). Incrementing i changes only A=i at previous cuts and adds the new cut i. Thus

    H_{i+1}-H_i-q^{1-i}S_f(i)
      =(q-1) [sum_{D=0}^i q^{-D+g_0(i,D)}
                -q^{-i}sum_{A=0}^i q^{g_1(A,i)}]=0

by (DS). Let Z_i accumulate all marked-cut histories after rank i in the filled-left state, with endpoint digit already incorporated. Disjoint paths either were already filled at i-1, become filled at i after cut D<i, or acquire cut D=i with filled-left state:

    Z_0=0,
    Z_i=T_i Z_{i-1}+(1+z) P_{i-1} W_{i-1} q^{i-1}H_i
                        +q^{1-i} P_i W_i S_f(i).

Using T_i W_{i-1}=[i-1](1+q^iz)W_{i-1} for i>=2 and

    [i-1](1+q^iz)+q^{i-1}(1+z)=[i](1+q^{i-1}z),

induction gives Z_i=P_i W_i H_{i+1}. For i=1 the prior term is zero and the same calculation holds because [0]=0. At completion every history has filled left sentinel, so Z_m(0)=P_m H_{m+1}. In H_{m+1} every e=0 term is multiplied by q. By (DS), the sum of all e=1 terms is exactly the triangular sum of q^{-D+g_0(A,D)} after interchanging the marked diagonal index. This proves (1).

## Twelve simplex laws and characterization

Let (lambda_0,lambda_1,lambda_2) run over the six permutations of (0,1,2). Define

    g_0(A,D)=D+lambda_0(m-A)+lambda_1(A-D)+lambda_2 D,
    g_1(A,D)=D+lambda_0(m-D)+lambda_1(D-t)+lambda_2 t,

where t=A or t=D-A (two choices). The diagonal identity holds term by term after D is identified with t in the i-th slice. The three nonnegative gap sizes m-A,A-D,D sum to m; permutation preserves the triangular sum. Therefore it is T_m=sum_{u,v>=0,u+v<=m} q^{u+2v}. The increment T_m-T_{m-1}=q^m[m+1], with T_0=1. The same increment is obtained by dividing [m+1][m+2]-[m][m+1]=[m+1](q^m+q^{m+1}) by 1+q. Hence T_m=[m+1][m+2]/(1+q). Equation (1) is precisely P_{m+2}. Reversal-complement F*(w)=binom(n,2)-F(reverse(w)) gives twelve more.

This characterizes the simplex weights within the homogeneous affine diagonal-balanced class: if g_0-D is a real linear function of the three gap sizes with no additive constant and (1) is the inversion polynomial for all m>=2, the triangular distribution at m=2 has minimum 0 and maximum 4, forcing minimum and maximum weights 0 and 2. Its mean is 2, forcing the sum of weights to be 3 and remaining weight 1. An affine g_1 with (DS) must match the arithmetic progression on the diagonal, either forward or reversed (the slope has the same absolute value; min/max fix the intercept). Thus exactly the twelve displayed homogeneous affine balanced forms arise. No assertion that every narrow law satisfies (DS).

## Exact coordinates and positivity

The [24-row packet](../sims/EndpointGap55.txt) records row index, macro q (1440 lim E H_n^2/n^2), three weights, reflection flag, 34 integral A7 correction coordinates, and 884-column positive integral certificate (index:coefficient, same convention as A32). Rows 0..11 are left formulas; 12..23 reversal-complements. Left rows lie in the rank-27 span P,S,T,E,LB,RB,EP plus LA231; right rows in its reversal-complement domain with RA132. [Literal C++ verifier](../sims/verify_endpoint_gap_agent55.cpp):

    g++ -O3 -std=c++17 verify_endpoint_gap_agent55.cpp -o checkgap
    ./checkgap EndpointGap55.txt

PASS 9,818,496 pointwise score comparisons and 144 exact histograms S4-S9. Every score formula is itself a signed flagged expression of length <=4: endpoint gap counts and orientation gates use at most three letters, I_A,I_D,J_D are anchored comparisons, h_D is initial high indicator plus low-to-high adjacent transitions in v, D J_D is a free count times the last-interior/last-endpoint comparison, M(v) uses internal descent triples. Exclusion of actual endpoints uses finite inclusion-exclusion. Reversal-complement has the same degree bound. Pointwise equality extends to all n>=4 by A32's separated-deletion theorem (final-shell-laws, Section 1). The analytic distribution proof is independent of these finite checks.

Exact narrow coordinate comparison with the prior 162-law set finds 24 different signatures and no previous member. Macro q values for left rows: 408,408,432,456,384,408,408,432,360,384,408,408; right rows identical norms. The LA231 census yielded 41 new candidates outside rank26, of which 29 are prior laws and twelve exactly these left simplex laws. The exhaustive proof and per-domain packets are separate. At least 186 proved laws relative to repository family, no external novelty claim or global upper bound.

## Lean-checked algebraic core

[EndpointGap55.lean](../sims/EndpointGap55.lean), Lean 4.36.0-rc2 with `import Std` only, passed kernel checking. Fourteen `#print axioms` declarations report only propext, Classical.choice, Quot.sound (or subsets), no sorryAx. The checked statements include finite diagonal-balance step and terminal sums, the triangular Gaussian factor, both division-free q-difference and pending-transfer identities, the scalar slot mix, the endpoint coefficient convolution and both first marked-cut scalar recurrences. The combinatorial identification of permutation histories and the flagged-pattern interpretation remain mathematical proofs in the manuscripts, not a fully formalized Mahonian theorem.
