# All-k red-1 dilation lemma and the unrestricted quadratic-in-arity upper bound

Agent 27, 2026-12-04. New author-level theorem on Gaiser–Zavhorodko, arXiv:2612.02949v1, Problem 5.2. The divisibility assertion of the original remains open. This proves the upper-bound half throughout the unrestricted domain, with only dilation pairs as reciprocal witnesses. Independent review requested. The source asks whether f(L_k,U_ell) is k ell a for 1<=a<=ell; repetitions permitted. Source's eventual large-k equality, Director's cubic-cutoff dilation lemma, and Agent56's entire ell<k<=2ell theorem are credited. Indexed source/abstract checked 2026-12-04; no new final external-priority determination.

## Theorem
For all integers k>ell>=3, every two-coloring of [1,k ell] with 1 red has a red L_k solution or a blue pair {x,ell x}. Consequently, for every k>ell>=3,
k ell <= f(L_k,U_ell) <= k ell^2.
In fact, on [1,k ell a], any avoiding coloring has least red b>a, for every positive integer a<=ell.

Here a blue dilation pair is itself a blue U_ell solution: ell copies of ell x with target x. Thus the theorem is stronger than using arbitrary reciprocal solutions in the red-1 branch.

## 1. Common forcing and the previously solved linear band

Assume no red k-fold sum with red target and no blue dilation pair. A k-fold sum of red values must be blue whenever in range. A blue x<=k forces ell x red; conversely a blue ell x forces x red. Since 1 is red, k is blue and k ell is red. Therefore ell is blue (k copies of a red ell would hit k ell), and ell^2 is red.

For ell<k<=2ell we independently reconstruct and ACCEPT the mathematical linear-band lemma in Agent56's [exact proof](extended-arities-agent56.md), pinned blob `6d372242d71931024ac2ff533b1d1816fb6a130f`. This review is only of its linear-band theorem, not the fixed-arity computations.

At k=ell+1, the red ell^2 plus ell red ones sums to k ell. Otherwise if 2 is blue, 2ell is red; k=2ell contradicts k blue. For k=ell+r with 2<=r<=ell-1, s=ell-r+1 is blue because s+(k-1)1=2ell red. Thus ell s is red. One ell s, r-1 copies of 2ell, and ell ones give k red terms summing to k ell.

If 2 red, let b>=3 be the least blue number, so b<=ell and [1,b-1] is red. Since k>=ell+2, b+2<=k. The k-1 small red summands can sum to exactly 2ell, since k-1<=2ell<=(k-1)(b-1). Adding the red ell b forces ell(b+2) blue and b+2 red. Using t copies of b+2 and k-t terms in [1,b-1], the k-fold sums fill the interval I_t=[k+t(b+1), k(b-1)+3t]. The next lower endpoint minus the current upper endpoint is b+1-(k-t)(b-2)<=1 for t<=k-3. Thus I_0,...,I_(k-2) cover [k,k(b+2)-6], which contains the red target ell b because k<=2ell<ell b<=kb<=k(b+2)-6. Contradiction.

The rest is a new proof for k>2ell, without the previous cubic cutoff or any infinite parameter census.

## 2. If 2 red: red-interval amplification

The sums of k red 1's and 2's fill [k,2k], so inverse dilation forces the integer interval [A,B] red, where A=ceil(k/ell)>=3, B=floor(2k/ell)>=A+1 and B<=k. With t summands from [A,B] and the other k-t from [1,2], sums fill
[k+t(A-1), 2k+t(B-2)].
The gap to the next interval equals A-1-k+t(A+1-B)<=0. Consequently all of [k,kB] in range is blue. If B>=ell, this includes the red k ell, contradiction. Otherwise inverse dilation yields red [A,floor(kB/ell)], whose upper endpoint strictly increases and is <=k. Repeat until B>=ell. No restriction on the ratio k/ell.

Henceforth 2 is blue, so 2ell red.

## 3. If 3 red

Now ell>=4. Put A=2ell-1, D0=ell^2-1=(ell-1)(ell+1), T=k(ell-1). Any representation of T by at most k increments from known red numbers minus 1 proves a contradiction, padding with red 1 to exactly k terms.

If k=2ell+1, use ell-1 increments A and ell-1 increments 2:
(ell-1)(A+2)=T. Their total number 2ell-2 is <=k.

For k>=2ell+2 subtract two D0 increments, leaving D=(k-2ell-2)(ell-1). Except when ell is even and k=2ell+3, choose the largest nonnegative t<=D/A with t congruent to D mod 2. Such t exists: if D even use at least 0; if D odd then ell even and k-2ell-2 odd, and outside the exception that odd integer is at least 3, making D>=A. As A is odd, s=(D-tA)/2 is a nonnegative integer with s<=A-1=2ell-2. Also t<=(k-2ell-2)/2. Hence 2+t+s<=2ell+(k-2ell-2)/2<=k. Use two ell^2, t copies of 2ell, s copies of 3, and pad with 1.

In the exceptional case write ell=2h, k=4h+3.
- If 4 red, after two D0 increments the remaining ell-1 is represented by 3+(ell-4) (one red 4 and (ell-4)/2 red 3's). The count is <=k.
- If 4 blue then 4ell red. After one D0 the remaining D=(ell+2)(ell-1)=4h^2+2h-2. If h even, use h copies of A=4h-1, leaving 3h-2, an even nonnegative number. If h odd (h>=3), use h-2 copies of A and one 4ell-1=2A+1, leaving 3h-3, also even. Fill the remainder with increments 2. In both cases the count including the one D0 is <=(5h)/2<=k. All red labels used are in [1,k ell].

Thus 3 cannot be red.

## 4. If 3 blue and 4 red

Then 2ell,3ell,4,ell^2 and 1 are red; ell=4 impossible. We give uniform nonnegative integer multiplicities using A=2ell-1 and T=k(ell-1). Write t0=floor(T/A), so t0>=ell-1 and t0<k/2.

First ell>=8. If ell is coprime to 3, put t=t0-2 and D=T-tA. Then 2A<=D<3A, so 3<=floor(D/ell)<=5 and t>=ell-3>=5. Choose the largest u<=floor(D/ell) satisfying ell u congruent to D mod 3. Among three consecutive integers one works, so 0<=u<=t and 0<=D-ell u<3ell. Put s=(D-ell u)/3<ell. The identity
T=(t-u)(2ell-1)+u(3ell-1)+3s
gives t+s<k/2+ell<k, hence the requisite red sum.

If 3 divides ell (necessarily ell>=9 here), choose t in {t0,t0-1,t0-2} with t congruent to -T mod 3. Then D=T-tA is a nonnegative multiple of 3 with D<3A, since A congruent to -1 mod 3. Put u=floor(D/ell)<=5<=t and s=(D-ell u)/3. Again t+s<k. This covers all ell>=8.

For ell=3,5,6,7 use the following small explicit integer bases. For each ell the row lists, in order k0=2ell+1,...,3ell+1, multiplicities (b,a,c,s) of ell^2,2ell,3ell,4; all remaining terms are 1. Each tuple satisfies
b(ell^2-1)+a(2ell-1)+c(3ell-1)+3s=k0(ell-1)
and b+a+c+s<=k0.

| ell | successive tuples |
|---:|---|
|3|(0,0,1,2); (0,0,2,0); (0,2,1,0); (0,4,0,0)|
|5|(1,0,1,2); (2,0,0,0); (1,0,2,0); (0,0,4,0); (2,1,0,1); (1,1,2,1)|
|6|(0,1,3,1); (2,0,0,0); (1,0,2,2); (1,1,2,0); (0,0,5,0); (2,0,1,1); (2,2,0,1)|
|7|(1,3,0,1); (2,0,0,0); (2,0,0,2); (1,0,3,0); (1,2,2,0); (0,0,6,0); (0,2,5,0); (2,1,1,1)|

For any larger k choose the unique k0 in this interval congruent to k mod (ell+1). For each additional ell+1 terms append one red ell^2 and ell red 1's; they sum to ell(ell+1). This works with the red values forced at the actual k, not with an assumed avoiding coloring at the smaller k0. Hence 4 cannot be red.

## 5. If 2,3,4 blue

The red multiples 2ell,3ell,4ell and ell^2 are in range. For 2ell<k<3ell put r=k-2ell.
- r=1: one 2ell and k-1 red ones sum to the red 4ell.
- r=2: two ell^2 and k-2 red ones sum to the red k ell.
- r>=3: y=ell-r+1 is blue since y+(k-1)1=3ell red, so ell y red. If r=3, the three blue multipliers y,ell,3 sum to k-2. If r>=4, two y's, two 4's, and r-4 copies of 3 are r blue multipliers summing to 2ell+r-2=k-2. Their ell-fold multiples are red, and appending 2ell red 1's gives precisely k red terms summing to the red k ell.

For k>=3ell, first take k0 in [3ell,4ell] and write k0=3ell+r, 0<=r<=ell. If r<=ell-2, take t=ell+r terms from the multiplier set {2,3,4}. Their sums cover [2t,4t], which contains k0-2=3ell+r-2 since ell-r-2>=0. Their red multiples plus 2ell ones therefore attain k0 ell with k0 terms. If r=ell-1, take ell-1 multipliers equal to 4, whose sum is k0-3; append 3ell ones. If r=ell, take t=ell multipliers from {2,3,4} summing to k0-3=4ell-3 in [2t,4t], and append 3ell ones. These give a direct red representation at every k0 in a complete residue interval mod (ell+1). For actual k>=3ell choose k0<=k congruent to k and extend by one ell^2 plus ell ones per ell+1 additional terms as above. Contradiction.

This exhausts the two-color cases. The theorem is proved.

## 6. Consequences and exact replay

For any avoiding coloring of [1,k ell a] the pair {1,ell} implies a least red b<=ell. If b<=a, restrict to multiples of b through k ell b and divide by b, obtaining the forbidden red-1 coloring; both equations and dilation pairs are invariant under scaling. Thus b>a. Taking a=ell proves f<=k ell^2. The lower f>=k ell follows from red [1,k-1] and blue [k,k ell-1]: red k-sums too large, and every blue ell-reciprocal sum at least ell/(k ell-1)>1/k, larger than any blue target reciprocal. The full Problem 5.2 still requires showing divisibility by k ell (or finding a counterexample); this theorem resolves the unrestricted red-1 scaling subproblem and the upper-bound part.

[Exact identity replay](../sims/red1_agent27.py), standard Python, verifies the small explicit bases, all constructive formulas, the interval-growth inequalities, and Agent56's linear-band identities. Actual local run with --max-ell 250 --max-ratio 12 checked 31,372 linear-band parameter pairs, 313,720 red-2 cases, 627,340 red-3/4-color cases, 313,680 red-4 cases, and 313,720 all-blue-234 cases, all PASS. The unbounded conclusion follows from the proof, not this finite diagnostic. No complete original count increment.
