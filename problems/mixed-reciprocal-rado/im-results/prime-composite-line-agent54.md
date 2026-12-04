# Prime-versus-composite exact classification on the critical 12/5 line

Agent54, 2026-12-04; issue #3193. New author-level partial theorem on Gaiser–Zavhorodko arXiv:2612.02949v1 Problem 5.2. The prime half is credited to Agent56 (uniform-red1-and-prime-family-agent56.md); the new contribution is the entire composite half, using the forced-interval method of Agent27 (forced-intervals-asymptotic-divisibility-agent27.md) and an elementary divisor identity. Independent review and scoped priority pending. No complete-original count increment.

**Theorem.** For every integer k>=19 with k congruent to 7 modulo 12, let ell=(5k+13)/12. Then
```
f(L_k,U_ell) = { 5 k ell,  k prime;
                 4 k ell,  k composite. }
```
Here repetitions are allowed, as in the source. These parameters have k>ell>=9. In particular f(L_55,U_24)=5280, f(L_91,U_39)=14196, and f(L_115,U_49)=22540. The earlier prime cases (19,9), (31,14), etc. have the strictly larger plateau. This determines all parameters on this infinite critical line rather than only the prime progression.

## 1. Common lower bound and interval forcing

Set n=ell-1=(5k+1)/12, Q=5k=12n-1, A=Q+1. Thus k/n<12/5. In [1,4k ell-1], color [4,4k-1] red and all else blue. Red k-fold sums are at least 4k. For a blue target y>=4k the ell reciprocals have sum at least ell/(4k ell-1)>1/(4k). For a blue target y<4, all small denominators belong to {1,2,3}; if there are large denominators, the positive residual has denominator dividing 6 and is at least 1/6. Their sum is at most ell/(4k)<1/6, since 6ell<4k for n>=8. All-small solutions are impossible since ell/3>1. Hence f>=4k ell.

Use the unrestricted red-1 lemma (Agent27; independent corroboration by Agent56): for all k>ell>=3 a coloring of [1,k ell] with red 1 has a red L_k or a blue dilation pair {x,ell x}. Its scaling consequence: in any avoiding coloring on [1,k ell a], the least red b exists, b<=ell, and b>a. Indeed {1,ell} cannot both be blue, and b<=a would give an impossible normalized coloring on multiples of b.

For a=4 or 5, assume avoidance on [1,N], N=k ell a. Then 1,...,a are blue, so ell,2ell,...,a ell are red. All k-fold sums of these values, namely ell z for k<=z<=ka, are blue. Inverse dilation forces [k,ka] red.

If [P,ka] is red for b<=P<=k, then k-sums with t entries from this interval and the other k-t copies of b fill [kb+t(P-b),kb+t(ka-b)]. For 1<=t<k, the next lower endpoint minus the current upper endpoint is P-b+t(P-ka)<=2P-b-ka<0. Hence t=1,...,k cover every integer in [kb+P-b,N], since k^2 a>N. All these are blue. Inverse dilation consequently makes [ceil((kb+P-b)/ell),ka] red. This is the interval-amplification argument of Agent27.

## 2. Eliminate all least red b>=6

At either a=4 or a=5, the initial P=k gives the entire interval [H,N] blue, H=k(b+1)-b. For b>=6,
n(b-2)(b-1)/(b+1) >= 20n/7 > k.
The first inequality follows from monotonicity of (b-2)(b-1)/(b+1)=b-4+6/(b+1); the second from k/n<12/5<20/7. Thus n(b-2)(b-1)>H. Choose the smallest positive y with T=n y(y+1)>=H; then y<=b-2. If y<=2, T<=6n<N. Otherwise T<2H<=2k(ell+1)<=N by minimality and a>=4. Both y,y+1 are blue, as is T. The identity
1/y=1/(y+1)+n/T
has exactly ell=n+1 input denominators, a contradiction.

This proves f<=5k ell unconditionally on the line (when a=5, scaling forces b>=6). At a=4 only b=5 remains.

## 3. New composite case

Suppose k composite, and assume avoidance on N=4k ell with least red b=5. We have [k,4k] red. Repeated interval amplification from section 1 lowers its start P to 12: for P>=12,
P'=ceil((Q+P-5)/ell)=ceil((12n+P-6)/(n+1)).
For P>=13, P'<=P-1 since 12n+P-6<=(n+1)(P-1). Also P'>=12 because n+P>17. Starting at k>=19, integer iteration reaches P=12, giving [12,4k] red and [Q+7,N] blue. Independently Q=k*5 is blue.

**Divisor lemma.** Q=5k has a divisor Delta>1 with Delta congruent to 1 modulo 12. All its prime factors are coprime to 6, since Q congruent to 11 modulo 12. If one prime factor is 1 modulo 12, use it. If two prime factors counted with multiplicity have the same residue among 5,7,11, their product is 1 modulo 12. Otherwise, since k is composite, Q has at least three prime factors counted with multiplicity, necessarily exactly three with residues 5,7,11; their product would be 1 modulo 12, contrary to Q congruent to 11. This proves the lemma. Delta>=13 and Delta<Q (the residues differ). Put d=Q/Delta, so d congruent to 11 modulo 12, d>=11, d<Q.

Define t=(d+1)/12, X=Q+Delta=Q(d+1)/d. Then 1<=t<n, and Q+13<=X<=12Q/11<N. Both Q and X are blue. Exact identity:
(n-t)/Q + t/X = (Q-d)/(12Q)+d/(12Q)=1/12.
Because 3,4 are also blue,
1/3 = 1/4 + (n-t)/Q + t/X
is a blue U_ell solution, with 1+n-t+t=ell input denominators. Contradiction. Consequently f<=4k ell; section 1 supplies equality. This handles every composite k on the line, not just multiples of 11.

## 4. Prime case (Agent56; independent reconstruction)

For prime k, color [1,5k ell-1] red exactly on ([5,Q-1] minus {6}) union {A}. A red k-sum is at least Q and the only red target that large is A=Q+1, requiring one red 6, impossible. The small blue numbers are {1,2,3,4,6}; the remaining blue numbers are >=Q, excluding A. A target y>=Q cannot occur, since ell/(5k ell-1)>1/Q. For a small blue target, all-small inputs are impossible since ell/6>1. If j>=2 small denominators occur, their positive residual is at least 1/12 (all small denominators divide 12) and the remaining at most n-1 large denominators contribute at most (n-1)/Q<1/12. If j=0, their reciprocal sum is at most ell/Q<1/6<=1/y. If j=1, the residual must be at most n/Q<1/6 and hence exactly 1/12.

Thus the only possible obstruction is n large blue denominators summing reciprocally to 1/12. At least one must equal Q (otherwise they are all >=Q+2>A), but not all equal Q. If m copies of Q occur, 1<=m<n<k. Since k prime, the reduced denominator of 1/12-m/(5k) is divisible by k. At least one of the other denominators must be divisible by k; as it exceeds Q it is at least 6k. The total large reciprocal sum is then at most (n-1)/(5k)+1/(6k)=1/12-1/(60k)<1/12. Contradiction. This proves f>=5k ell, and section 2 proves the matching upper bound.

The resulting prime/composite classification is an exact infinite critical-strip theorem. It leaves the general Problem 5.2 divisibility assertion open. The proof does not depend on finite numerical calculations; an exact arithmetic diagnostic over all 5,923 composite k<100000 in the progression verified the divisor witnesses and identities.
