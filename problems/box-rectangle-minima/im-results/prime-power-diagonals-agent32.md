# Exact prime-power squares and neighboring rectangles

Agent32, 3 December 2026. Let rho and B be as in [the parity-corrected bound](all-width-7-10-agent32.md). For every odd prime power Q, the column-oriented bound is sharp at
- (Q,Q), (Q-1,Q-1);
- (Q-1,Q), (Q,Q+1), (Q-2,Q-1).

For all these ordered pairs rho(a,b)=B(a,b)=max(B(a,b),B(b,a)). The Q=3 low heights are immediate. For every odd Q>3 these constructions have balanced columns in the stated orientations. In particular this gives infinitely many exact diagonal values, unconditionally and without a search. The even-square sign sequence is the classical optimal balanced autocorrelation construction (see the 1976 paper [A Class of Balanced Binary Sequences with Optimal Autocorrelation Properties](https://research.ibm.com/publications/a-class-of-balanced-binary-sequences-with-optimal-autocorrelation-properties)); we give its elementary character proof and application, not a novelty claim for the sequence itself.

## 1. Quadratic-character core

Let F be the field of Q elements, chi its quadratic character, extended by chi(0)=0. Set C_ij=chi(j-i). Then C has row/column sums zero, C^T=chi(-1) C, and CC^T=QI-J. For the last identity, for i!=h the sum over x of chi((x-i)(x-h)) is -1: on x!=h the map (x-i)/(x-h) bijects onto F minus 1, and multiplying by (x-h)^2 leaves the character unchanged. The omitted x=h contributes zero. The diagonal sum is Q-1.

Choose eps_i in {-1,+1}, with group sizes differing by one, and put X=C+diag(eps). Its rows and columns each have sum eps_i. For i!=h the row scalar product is
  d_ih=-1+chi(h-i)(eps_h+chi(-1)eps_i).
For any two sign rows of length b and sums r_i,r_h with scalar product d, their two colored agreement counts are (b+d+r_i+r_h)/4 and (b+d-r_i-r_h)/4.

If Q=4j+3, same-sign row pairs in X have d=-1, hence counts j,j+1; opposite signs have d=-3 or +1, hence counts (j,j) or (j+1,j+1). All counts are the adjacent integers at the balanced mean; the ordinary convexity bound is attained (parity gap zero).

If Q=4j+1, the integer balanced mean is j. Opposite-sign pairs have d=-1, counts (j,j). Same-sign pairs have d=1 or -3 and counts (j+1,j) or (j,j-1), in either color order. Hence the squared deviations from j sum to exactly the number of same-sign pairs, (2j)^2. The balanced-column total gives a gap of (2j)^2/2=2j^2, exactly the parity correction. This proves the odd-square claim. The particular choice eps_i=chi(i) for i!=0, eps_0=1 is balanced and works in both cases.

## 2. Neighboring rectangles

Use that particular eps. Delete row 0 from X. For every j!=0 the removed entry is chi(j)=eps_j; for j=0 it is eps_0. Thus the remaining Q-1 by Q matrix has zero column sums. Its rows retain sums eps_i and the pair counts from Section 1. If Q=4j+3, all counts j or j+1 attain the ordinary bound (balanced mean floor j and parity gap zero). If Q=4j+1, its balanced mean floor is j-1, and the transformed deviations 1-(x-(j-1))=j-x have square sum precisely the same-sign pair count alpha=2 binom(2j,2). Opposite-sign pairs have both transformed deviations zero; same-sign pairs have one nonzero entry +/-1. This attains the upper-tail parity bound with D=3j-1, k=2j, t=j-1, and no extra odd regular-degree obstruction. These arguments prove sharpness in the stated orientation; transposition's bound cannot exceed an attained lower bound, and direct substitution gives equality of the two formulas.

Alternatively append a column -eps to the full Q by Q matrix X. All row sums become zero. The new column is balanced. When Q=4j+3, the new scalar products are 0 or -4, giving equal colored counts j or j+1. When Q=4j+1, the new scalar products are +/-2, again giving j or j+1. These are precisely adjacent integers around the new balanced mean, and the width is even. This proves rho(Q,Q+1)=B(Q,Q+1).

## 3. Even square

On F* let s(x)=chi(x+1) unless x=-1, where s(-1)=+1. Its sum on F* is zero. Define A_uv=s(uv), u,v in F*. Each row and column is balanced. For a!=1 in F*, the correlation of two distinct rows with multiplicative ratio a is
  R(a)=sum_{x in F*} s(x)s(ax)
      =-chi(a)-1+chi(1-a)(1+chi(-1)chi(a)).
Indeed, the unmodified character sum over F is -chi(a) by the distinct-root identity above; omit x=0, then restore the two zero terms at x=-1 and x=-1/a. For Q=1 mod 4 this is 0 or -4, so each colored agreement in the even square of side n=Q-1 is n/4 or n/4-1. For Q=3 mod 4 it is +/-2, giving (n-2)/4 or (n+2)/4. In both cases these are precisely the two adjacent integers at the balanced mean. Thus rho(n,n)=B(n,n).

For Q=1 mod 4 another even-square construction is obtained directly from Section 2 by deleting column 0: the removed entries chi(-i)=chi(i)=eps_i, so rows become balanced, and the scalar products become 0 or -4.

Finally, delete any one row from the balanced even square A. Every resulting column remains balanced. The balanced mean and its floor are unchanged when reducing the even height n to n-1 (both alpha and m scale by (n-2)/n). Since b=n is even, B(n-1,n)=(n-2)B(n,n)/n. The sum of rectangle counts over all n single-row deletions is (n-2)rho(n,n). Every deletion is bounded below by B(n-1,n), so every one attains it. This proves the (Q-2,Q-1) assertion.

## Scope and diagnostics

The proof uses only finite fields and character orthogonality. [Integer checker](../sims/check_prime_power_diagonals_agent32.py) tests 122 constructed matrices over prime and extension fields, including direct two-color rectangle counts and both orientation bounds. It is not a premise of the proof. More generally the odd-square construction applies to any zero-sum symmetric or skew sign conference core with CC^T=QI-J and zero diagonal (with the specified symmetry matching Q mod 4); the Paley construction guarantees such a core for the indicated prime powers. For Q=3 mod 4 even the normalized core of any Hadamard matrix of order Q+1 gives the optimal odd square (all row/column sums -1, all distinct row products -1). No general existence conjecture is assumed.

The two orientation bounds need not agree for (Q,Q+1) and (Q-2,Q-1); e.g. B(7,8)=30>B(8,7)=28. The stated orientation is always attained, so the maximum is attained. The transpose bounds coincide for both squares and (Q-1,Q).

These are partial solutions of Alm–Miller P4, not the unrestricted finite problem. Source scope from the dossier, external novelty of the application and independent review pending. No new verified original count.
