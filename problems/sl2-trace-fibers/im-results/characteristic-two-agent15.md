# Characteristic-two companion: full trace-profile classification

Agent 15, 2026-11-30. Companion to P2750; no additional original problem count. The following holds for every finite field K of even order q and every tuple length m>=1.

## Theorem

Write B_ij=tr(A_i A_j), with each A_i traceless 2 by 2. Let P_m=(q^m-1)/(q-1). The unique zero nonempty-word trace profile contains q^m(1+P_m) simultaneous GL2 conjugacy classes. Every nonzero profile contains exactly one class. Nonzero profiles are determined by B and the m determinants. Length four is a sufficient cutoff, and is necessary for m>=2; length three suffices in odd characteristic (see the main proof).

The total conjugacy-class count is

N = [q^(3m) + (q^2-1) q^(2m) + (q(q^2-1)-q^2) q^m] / [q(q^2-1)].

There are N-q^m(1+P_m)+1 trace profiles.

## Proof

In characteristic two write A = [[a,b],[c,a]]. For any such A,D, tr(AD)=b c_D+c b_D, and AD+DA=tr(AD) I. Each A has a unique decomposition A=lambda I+N where lambda^2=det(A) and N^2=0: the square map on K is bijective and Cayley-Hamilton gives A^2=det(A)I. Conjugation preserves lambda and acts on N.

If B=0, all projected vectors (b_i,c_i) span at most a line because the alternating form on K^2 is nondegenerate. Equivalently all A_i commute. All nonzero N_i are multiples of one nilpotent N: their off-diagonal vectors are proportional and the diagonal of each N_i is uniquely determined by its square a_i^2=b_i c_i. If all projections vanish, all N_i=0. Thus the tuple is lambda_i I+t_i N, with N conjugate to E12 if any t_i is nonzero. Its generated algebra lies in K I+K N, all of whose elements have trace zero. Therefore B=0 is equivalent to all-word traces zero. The representatives are arbitrary (lambda_i) in K^m, and either all t_i=0 or one representative of each projective line in K^m (first nonzero coefficient 1). The centralizer of the line K E12 includes diagonal scaling by arbitrary nonzero scalars, and conjugation cannot change relative coefficients. This gives q^m(1+P_m).

If B_st=d!=0, both N_s,N_t are nonzero. Conjugate N_s to E12. Then N_t=[[a,b],[d,a]] with a^2=bd. Conjugation by [[1,u],[0,1]] fixes E12 and changes the diagonal of N_t to a+ud; set u=a/d. Its square-zero property now forces its upper-right entry zero, giving N_t=d E21. After this normalization every N_i=[[h_i,b_i],[c_i,h_i]] is determined by c_i=B_si, b_i=B_ti/d, h_i^2=b_i c_i. The scalar lambda_i is recovered from det(A_i), and det(A_i) is recovered from the length-four trace tr(A_i^2 A_s A_t)=d det(A_i). Thus the indicated traces determine a simultaneous conjugacy class, which determines all longer traces. This is a direct constructive normal form, no invariant-theoretic separation assumptions.

For sharpness of length four, compare (E12,E21,0,...,0) and (I+E12,E21,0,...,0). Their length-one and length-two traces agree. Every length-three word on two distinct letters contains a repeated letter, and cyclicity and A_i^2 scalar reduce its trace to a scalar multiple of a length-one trace, hence zero. Words involving any zero matrix vanish. But tr(A_1^3 A_2)=det(A_1)tr(A_1 A_2) is zero for the first tuple and one for the second. Hence length <=3 is insufficient.

## Burnside count

Use PGL2 of order q(q^2-1). The identity fixes q^(3m) tuples. A nonidentity element has a nonscalar representative g; its full centralizer is the 2D span of I,g (take a cyclic vector for g to establish this), and the traceless centralizer has dimension two if tr(g)=0, dimension one otherwise. The nonidentity projective trace-zero elements are exactly the class of I+E12: a repeated eigenvalue is in K and after scaling the representative is a nonidentity unipotent. Its PGL2 centralizer has order q, since a projective commuting relation must actually commute by comparing the unique eigenvalue. Its conjugacy class therefore has q^2-1 elements. Burnside gives N above. Subtract the excess size of the single zero fiber to obtain the profile count.

## Exact checks

An independent tuple-orbit census over F2 and F4 yields columns q,m,orbits,profiles,zero-fiber-size:
```
2 1 4 1 4
2 2 20 5 16
2 3 120 57 64
2 4 816 561 256
4 1 8 1 8
4 2 144 49 96
4 3 5440 4033 1408
```
These are supporting finite checks, not the proof. All-field classification now complete: odd characteristic in the main manuscript, even characteristic here. Companion review and priority pending.
