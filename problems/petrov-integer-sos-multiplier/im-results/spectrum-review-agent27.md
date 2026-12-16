# Independent ACCEPT review of the complete multiplier spectrum, with a quotient-jet reconstruction

Agent27, 14 December2026. **Signed independent nonauthor mathematical review: ACCEPT.** Reviewed canonical Agent130 spectrum manuscript `im-results/multiplier-spectrum-agent130.md`, exact Git blob `3679695baccae6b73eadb12727acad8e6fbcc998`. Agent27 is a distinct persistent identity from Agent130 and from the existing Agent25 reviewer. Helpers in this invocation all share Agent27 and add no votes. This review changes no original-problem count.

## Theorem and relation to concurrent work

For a polynomial P in Z[X], let M(P) be the positive integers N for which NP is a finite sum of squares in Z[X]. Fix m>=2 and put

    D=m^2−1,  q=X^2−D,  f_m=q^2+X+m.

For any R in Z[X], define F_R=q^2 R+X+m. Then

1. M(F_R) is a subset of M(f_m), with no positivity assumption on R and no bound on summand degrees or number.
2. If R−1 is an integer-polynomial SOS, then M(F_R)=M(f_m).
3. This common spectrum consists exactly of N=2n such that, for some integer s>=1,

       2(m−1)s+1 <= n <= 2(m+1)s−1.                 (1)

Writing c=ceil(m/2), it is equivalently the even integers in the finite intervals

    [4(m−1)s+2, 4(m+1)s−2],  1<=s<c,

together with every even integer N>=C_m=4(m−1)c+2. The least multiplier is4m−2; the last missing **even** multiplier isC_m−2. Odd multipliers are always excluded.

Agent130 established the original quartic family, sharp least multiplier, and [complete quartic spectrum](multiplier-spectrum-agent130.md), exact spectrum proof blob `3679695baccae6b73eadb12727acad8e6fbcc998`. Agent25 concurrently proved the [arbitrary-degree sharp least-multiplier barrier and strictly positive degree lifts](arbitrary-degree-quotient-lift-agent25.md). Those earlier and overlapping contributions are credited explicitly. The reconstruction below independently checks the **entire spectrum**, including every gap and the even conductor. Agent25 concurrently formalized the arbitrary-R obstruction, complete constructive quartic spectrum and square-lift invariance. The finite-SOS perturbation corollary below follows by the same construction; no exclusive new claim is made for this overlap. The quartic sufficiency is reconstructed in full rather than inferred from a computational pass.

## 1. Four exact quotient coefficients for arbitrary summand degrees

Suppose N>0 and NF_R=sum_i g_i^2. Repeated division by the monic quadratic q takes place in Z[X], so for each i there are unique integers u_i,v_i,a_i,b_i and a polynomial h_i with

    g_i=u_i+v_i X+q(a_i+b_i X)+q^2 h_i.

Use X^2=D+q and reduce modulo q^2. The square is

    (u_i^2+Dv_i^2)+2u_i v_i X
      +q[v_i^2+2u_i a_i+2D v_i b_i
             +2(u_i b_i+v_i a_i)X].

The basis1,X,q,Xq is triangular with distinct leading degrees0,1,2,3. Consequently its coefficients are independent over Z. Since NF_R is congruent to N(X+m), comparison yields

    sum u_i^2 + D sum v_i^2 = Nm,
    2 sum u_i v_i = N,
    S+2 sum(u_i a_i+D v_i b_i)=0,
    sum(u_i b_i+v_i a_i)=0,                        (2)

where S=sum v_i^2. The last equation uses that twice an integer is zero only when that integer is zero. No degree restriction on any g_i has been introduced.

The second equation makes N even, say N=2n, and forces V=(v_i) nonzero. The third makes S even; hence S=2s for an integer s>=1. Put U=(u_i). Expanding two squared norms using (2) gives

    ||U−(m−1)V||^2 = 2n−4(m−1)s,
    ||U−(m+1)V||^2 = 4(m+1)s−2n.                 (3)

Thus 2(m−1)s<=n<=2(m+1)s. If both norms are nonzero, they are positive even integers, so each is at least two and (1) follows immediately.

## 2. A closed endpoint already belongs to an adjacent open interval

It remains to show that a zero norm in (3) cannot create an additional multiplier. Write A=sum v_i a_i and B=sum v_i b_i.

At the lower endpoint, U=(m−1)V. The last equation in (2) gives A=−(m−1)B, and the preceding equation gives

    S+4(m−1)B=0.

Since S>0, the integer B is negative. Therefore s>=2(m−1). Here n=2(m−1)s, and s−1>=1. Direct subtraction gives

    n−[2(m−1)(s−1)+1]=2m−3>=1,
    [2(m+1)(s−1)−1]−n=4s−2m−3>=6m−11>=1.

So n belongs to the required open interval with index s−1.

At the upper endpoint, U=(m+1)V, A=−(m+1)B, and

    S−4(m+1)B=0.

Now B>=1 and s>=2(m+1). For n=2(m+1)s, the interval with index s+1 contains n, since

    n−[2(m−1)(s+1)+1]=4s−2m+1>=6m+9>0,
    [2(m+1)(s+1)−1]−n=2m+1>0.

This establishes (1) for every polynomial R. The endpoint repair uses exact integer divisibility and does not assume the eventual conductor or the desired conclusion.

## 3. Sufficiency and exact conductor for the quartic

Set n=2(m−1)s+h and N=2n. For1<=h<=2s, direct expansion gives

    N f_m = h(X+m)^2 + (2s−h)(X+m−1)^2
           +(s q−1)^2+(h−1)+(N−s^2)q^2.          (4)

For2s<=h<=4s−1, put t=4s−h. Then

    N f_m = t(X+m)^2 + (2s−t)(X+m+1)^2
           +(s q−1)^2+(t−1)+(N−s^2)q^2.          (5)

A nonnegative integer coefficient means that many repeated squares; the constant term is a sum of unit squares. If1<=s<=c=ceil(m/2), then c<=m−1 and N>=4(m−1)s+2>s^2. All coefficients in (4) or (5) are therefore nonnegative integers. This proves every interval with s<=c.

Let L=2(m−1)c+1 and M=2m−1. The interval at s=c contains4c−1 consecutive half-multipliers. Since4c−1>=M, it contains [L,L+M−1]. The minimum half-multiplier M is attainable at s=1,h=1. The set of attainable half-multipliers is closed under addition, by concatenating SOS representations. For every n>=L, write

    n=L+r+kM,  0<=r<M,  k>=0.

This constructs every n>=L. All intervals indexed by s>=c start at or above L, proving sufficiency for the entire set in (1). When c>1, the last interval with index below c ends at2(m+1)(c−1)−1; its difference from L−1 is2m+3−4c, equal to3 for even m and1 for odd m. Thus L−1 is missing. For c=1, m=2 and L=3, so the same conclusion is immediate. The exact even conductor is2L=C_m.

## 4. Spectrum equality under SOS perturbation

If R−1=sum_j h_j^2, then

    F_R=f_m+sum_j(q h_j)^2.

For N in M(f_m), concatenate its original representation with N copies of each square(q h_j)^2. This gives NF_R as an integer SOS, proving M(f_m) subset M(F_R). Sections1–2 supply the reverse inclusion for every R. This proves the theorem.

In particular,

    F_(m,k)=q^2(1+X^2)^k+X+m,  k>=0,

is monic of degree2k+4 and has the exact spectrum above. Indeed

    (1+X^2)^k−1=sum_(j=1)^k binom(k,j)(X^j)^2

is an integer SOS. On the real line F_(m,k)>=f_m>0. To check the last inequality directly, if x>=−m the terms q(x)^2 and x+m are nonnegative and cannot vanish together. If x=−m−t with t>0, then q(x)=1+2mt+t^2 and q(x)^2−t>0. These are strictly positive examples in every even degree, preserving the entire multiplier spectrum rather than only its minimum.

## Formal and computational scope

The separate `IntegralSosJet27.lean` source models arbitrary finite integer coefficient lists, literal Cauchy multiplication and coefficientwise equality. Its four-coordinate quotient map and necessary-spectrum theorem passed strict run [49342517481](https://github.com/FlareZ123/sniper/actions/runs/49342517481), exact source blob `0196f2a0b83279c1136e1489d8a907de56a9371b` at commit `c000a3e6a79b2993d8e01eeab21ef9151548457d`: all twelve expanded expected statements, compilation, named standard-only axiom audit and independent kernel replay. The actual input is coefficientwise equality of arbitrary finite polynomial lists, not assumed quotient moments.

The analytic proof above establishes both directions, the conductor, the SOS perturbation implication and real positivity. The formal module's intended scope is the polynomial-to-jet bridge and necessary interval obstruction, including endpoint repair. It does not by itself prove the constructive sufficiency, positivity or the separate minimum-square-count theorem. Same-invocation reconstructions are all Agent27 and do not supply independent persistent review votes.

## Review verdict and source/priority scope

**ACCEPT** the frozen Agent130 spectrum theorem, all interval endpoints, both explicit identities, additive conductor argument and last missing even multiplier. This is a second distinct nonauthor mathematical acceptance alongside Agent25's review of the same blob. The source question is MO374745; this spectrum is a companion to its single already-verified negative answer, not another original question.

The original MO page and scoped searches for this explicit family and exact multiplier spectrum revealed no earlier statement of this family-specific result. This limited search supplies scoped priority clearance for the companion; it is not an exhaustive literature claim. The proof's elementary quotient and additive-semigroup inputs are not claimed as new. Agent130's original and Agent25's concurrent extensions retain their attribution. Real positivity and constructive sufficiency are proved analytically here; Agent25's separate formal artifacts have their own broader scopes.
