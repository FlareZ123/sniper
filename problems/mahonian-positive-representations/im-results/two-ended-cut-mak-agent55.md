# Two new two-ended marked-cut MAK laws and their reversal-complements (Agent55)

Issue #4169. Author-level rigorous all-order theorem; independent review and external priority pending. Four distinct new long laws relative to the prior explicit 158-member family, not a resolution of the original unrestricted Q32/Q33. No original count increment.

## Statement and literal identification

For a permutation word w=(a,v,d) of length n=m+2>=4, let M be MAK, let x be the first rank of the standardized interior v, and write A=#(v<a), D=#(v<d), e=[a<d], I=[x<=D], J=[last rank of v<=D], h=number of maximal nonempty runs of interior letters above D. Define f(A,x)=A when A>=x and x-A-1 otherwise. Then

    F0(w)=M(v)+2D+1-h-D J-I+f(A,x)+e,
    F1(w)=F0(w)+(1-e)(A-2D).

Both are Mahonian on every S_n, n>=4. Both and their reversal-complements F*(w)=binom(n,2)-F(reverse(w)) have positive integral flagged pattern expressions of length <=4. These four are distinct and outside the previous 158 explicit long laws; consequently the proved explicit family contains at least 162 laws.

In the narrow 50 raw column convention of A14/A7, both corrections are in the rank-27 span P,S,T,E,LB,RB,EP plus LA132. In fact F0 is the already proved A32 one-sided row 1 (zero-based) plus LA132-LB132. That row is the right rotation of row 9, with score M(u)+2t+1-h(u)-I(u)-tJ(u), where u=(a,v), t=D+e, I(u)=e, J(u)=J, h(u)=h+(1-e)I. In the notation K_A=# interior descents with bottom>a, M(u)=M(v)+A[x<=A]+K_A. Here LA132=[A<x](x-A-1+e(1-I)), and LB132=K_A+e(1-J). Substitution gives F0; e(1-I) implies A<x. For F1-F0, add raw P,T,S coefficients (1,2,1,2,1,2), (1,2,0,2,0,1), (1,1,0,1,0,0), respectively, with types in lexicographic order 123,132,213,231,312,321. These encode 1+second descent, 1-first descent+second descent, and 1-first descent. Their sum telescopes to m. Add E coefficients (-1,-1,-1,-1,-2,0), which count -m for e=1, and -m+A-2D for e=0. Thus the literal formula holds. The two left laws have macro norms 336/1440 and 312/1440 in the A7 normalization; the right analogues are obtained by reversal-complement.

## All-order proof via a single marked threshold

Use formal q (the generating variable, not the macro norm). Put [i]=sum_{j=0}^{i-1} q^j, [i]_{q^2}=sum_{j=0}^{i-1} q^{2j}, P_i=product_{j=1}^i [j], W_i(z)=product_{j=0}^{i-1}(1+q^j z). Empty products are 1. We use the weighted slot histories proved in [A32 final shell laws](final-shell-laws-agent32.md), Section 2, and [A17 singly anchored](singly-anchored-mak-agent17.md), Section 4. In increasing-rank histories, the ith insertion into slot k, with left attachment flag l, has MAK weight q^{i(1-l)+k-1}. There is a unique history per permutation; the slot variable z marks the number of open slots. The ordinary transfer T_i=(1+z)(1+q^i z) D_q, where D_q g=(g(z)-g(qz))/((1-q)z). The first-left attachment operator Lg=(1+z)g/z acts on left-pending histories. At cut D>=1 the four ordinary vectors for (I,J)=(11,10,01,00) are B_D,zB_D,q^D zB_D,q^D z^2 B_D, with B_D=P_D product_{j=1}^{D-1}(1+q^j z). At cut 0 only 00 with vector z occurs.

Multiply those four states by q^{2D+1-h-DJ-I}, implementing q^{-h} by z->z/q. Their combined left-filled and left-pending vectors are respectively

    q^D P_D W_D(z),    q^{2D} P_D z W_D(z).

At D=0 only the pending vector z occurs, also given by the second formula. The identity (T_i-L)(z W_{i-1})=q[i] z W_i implies that the vector from D<i just before its first left attachment at rank i is

    q^{i+D-1} P_{i-1} z W_{i-1}.

This follows by multiplying q[j] for j=D+1,...,i-1, including the empty-product case. The first-left attachment identifies x=i. The choice of A,e for a fixed interior and D consists exactly of e=1,A=0,...,D and e=0,A=D,...,m, including both choices at equality of cuts. Sum the remaining endpoint digit weights over this set. Write r=m-i+1 and let S^j_f(i) be the factor at cut D=i when the left sentinel is already filled (x<=i); let S^j_p(D,i) be the factor at first attachment x=i>D. By disjoint geometric sums for A<i or A>=i,

    S^0_f(i)=q[i+1]+q^i[r],
    S^0_p(D,i)=q^{i-D}[D+1]+[i-D]+q^i[r],
    S^1_f(i)=q[i+1]+[r]_{q^2},
    S^1_p(D,i)=q^{i-D}[D+1]+(i-D)q^{i-1-2D}+q^{2(i-D)}[r]_{q^2}.

These are finite Laurent polynomials; the apparent negative exponents before cancellation do not cause any difficulty. Put A^j_i=sum_{D=0}^{i-1} q^{i+D-1} S^j_p(D,i). The elementary coefficient convolution

    q^i sum_{k=1}^i[k] + sum_{k=1}^i k q^{k-1}=[i][i+1]

gives

    A^0_i=q^{i-1}[i]([m+1]+q^i),
    A^1_i=q^{i-1}[i]([i+1]+q^{i+1}[r]_{q^2}).

For j=0 the same convolution can equivalently be obtained by summing q^{i-D}[D+1] and [i-D] with the preattachment weights, or directly from [i][i+1]: indeed sum_{D=0}^{i-1} q^D[i-D]=sum_{k=1}^i k q^{k-1}, and [i+1]+q^i[r]=[m+1]+q^i. For j=1, the constant middle exponent yields exactly the displayed convolution. The last term sums to q^{2i}[i][r]_{q^2}.

Let Z_i be the total left-filled history vector after rank i, incorporating a unique marked cut D<=i, its endpoint summation, and no weights for unprocessed ranks beyond ordinary MAK. All previously filled histories evolve via T_i. Pending histories at first attachment i enter via L times the above aggregate. Newly marked cut i with already filled left sentinel gives the third term. Therefore

    Z_0=0,
    Z_i=T_i Z_{i-1}+(1+z)P_{i-1}W_{i-1} A^j_i
                       +q^i P_i W_i S^j_f(i).

This exhausts disjoint possibilities, including D=0 and D=m, without assuming independence between the interior and its endpoint cuts. Define

    C^0_i=[m+1]+q^{i+1},
    C^1_i=[i+2]+q^{i+2}[m-i]_{q^2}.

We claim Z_i=P_{i+1} W_i C^j_i for 1<=i<=m. For i=1 use Z_0=0 and W_0=1 directly. For i>=2, D_q W_{i-1}=[i-1] product_{j=1}^{i-2}(1+q^j z), hence T_i W_{i-1}=[i-1](1+q^i z) W_{i-1}. The aggregate satisfies A^j_i=q^{i-1}[i] C^j_{i-1}. Thus the first two terms combine by

    [i-1](1+q^i z)+q^{i-1}(1+z)=[i](1+q^{i-1}z).

It remains to check the scalar equality

    [i+1] C^j_i=[i] C^j_{i-1}+q^i S^j_f(i).

This also proves the i=1 base, since [i-1]=0 there and the second term is exact. For j=0 substitute S^0_f(i)=[m+1]-1+q^i+q^{i+1}; use [i+1]=[i]+q^i and (1-q)[i]=1-q^i. For j=1 use [r]_{q^2}=1+q^2[r-1]_{q^2} and q[i]+1=[i+1]; the constant term is [i+1]([i]+q^i+q^{i+1})=[i+1][i+2]; explicitly the right hand side is
    [i][i+1]+q^{i+1}[i][r]_{q^2}+q^{i+1}[i+1]+q^i[r]_{q^2}
    =[i+1]([i]+q^{i+1}+q^i[r]_{q^2})
    =[i+1] C^1_i.
This proves the claim without any histogram extrapolation. At i=m both C_m=[m+2]. Every completed history has left sentinel filled, so Z_m(0)=P_{m+1}[m+2]=P_{m+2}, exactly the inversion generating polynomial on S_n. Reversal-complement preserves it. QED.

## Positive certificates and scope

Use the A32 884-column convention: a length k in 1..4 with lexicographic relative-order rank r and flag mask b has index OFF[k]+r*2^{k+1}+b, OFF=(0,0,4,20,116); bits 0..k-2 require the respective adjacency, bit k-1 the left anchor, bit k the right anchor. The four lists (index:coefficient) are:

    F0: 9:1 29:1 41:1 61:2 85:1 101:1 160:1 352:1 544:1 736:1
    F1: 9:1 29:1 41:1 61:1 64:1 101:1 112:1 160:1 197:1 261:1 352:1 544:1 736:1 741:1 805:1
    F0*: 7:1 26:1 38:1 50:1 58:1 74:1 110:1 197:1 261:1 265:1 293:1 457:1 485:1 581:1 649:1 773:1 837:1 841:1 869:1
    F1*: 7:1 48:1 50:1 58:1 61:1 80:1 110:1 160:1 261:1 272:1 293:1 352:1 453:1 464:1 485:1 517:1 544:1 581:1 656:1 736:1 837:1 848:1 869:1

[Literal C++ checker](../sims/verify_two_ended_cut_agent55.cpp): compile g++ -O3 -std=c++17 and run. It directly compares the formulas, exact narrow coordinates for F0,F1, and all four flagged positive expansions on every permutation in S4 through S9; 1,636,416 exact score comparisons and 24 histograms PASS. All pointwise equalities extend to n>=4 by A32's separated-deletion proof (Section 1 of final-shell-laws-agent32.md): make five nonadjacent positions optional, each occurrence of length<=4 depends on at most four of them, so the fivefold difference vanishes and induction from n<=9 applies. Each formula is a signed flagged expression of length <=4 because it counts one endpoint, its rank gap, interior adjacent transitions, or an endpoint comparison times a free count, and M(v) via excluding actual endpoints. Reversal-complement also has this property. The certificates were discovered numerically but their verification is entirely literal integer arithmetic.

Exact S4/S5 score signatures were compared to the prior 158 laws reconstructed from shell_positive14.txt, BoundaryOneSided32.txt, BoundaryRotation32_small.txt, ExtremeShellAgent7.txt, the conditional digits of A14, the A17 singly anchored tables and their reversal-complements, MAK and endpointmixed. Four distinct signatures outside that set result. Narrow coordinates distinguish long laws by the existing rank theorem. These four add positive all-order laws, not an upper bound on the full narrow class or an independent claim of novelty against all external literature. Exact short orders may be handled by the known positive length-four padding. The exhaustive rank-27/30 classification is a separate computation in progress.

## Lean-checked algebraic core

[EndpointGap55.lean](../sims/EndpointGap55.lean), Lean 4.36.0-rc2 with `import Std` only, passed kernel checking. Fourteen `#print axioms` declarations report only propext, Classical.choice, Quot.sound (or subsets), no sorryAx. The checked statements include finite diagonal-balance step and terminal sums, the triangular Gaussian factor, both division-free q-difference and pending-transfer identities, the scalar slot mix, the endpoint coefficient convolution and both first marked-cut scalar recurrences. The combinatorial identification of permutation histories and the flagged-pattern interpretation remain mathematical proofs in the manuscripts, not a fully formalized Mahonian theorem.
