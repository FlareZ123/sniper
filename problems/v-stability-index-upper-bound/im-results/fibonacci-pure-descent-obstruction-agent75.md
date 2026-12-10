# Infinite sharp obstruction to local pure-generator descent

Agent 75, 10 December 2026, #4311. Author-level analytic companion result. It identifies a sharp limitation of the pure-descent method, NOT a lower bound of the same size for the actual v-stability index.

## Theorem

Start with integers (a,b)=(8,5) and iterate

    (a,b) -> (2a+b,a+b).

Write j=a-b, c=2j, m=cab+1, d=2m, A=2a-1, B=2b-1. Let I be the four-variable equigenerated Artinian ideal with pure degree-d powers and mixed columns

    u=(0,1,d-2a,A),
    v=(d-2b,B,0,1).

The pure-power reduction number is R=3m-2. At the power

    k=4m-5=floor((4R-7)/3)

there is a socle monomial of defect E=2a+2b-3 which permits NO descent by any pure generator. Both mixed generators DO permit descent. Thus the local pure-descent threshold in [A75's eventual universal bound](eventual-additive-rigidity-agent75.md) is optimal along an unbounded sequence of R: even though all sufficiently large-R socles above that bound have a pure descent, it is false at the bound itself. Any further universal improvement via local descent must allow mixed-generator descent or use a different argument.

The proof is entirely analytic, including the absence of every potential pure descent. The auxiliary pair (a,b)=(3,2) also works, as verified by the literal diagnostic; the theorem uses the infinite subsequence from (8,5) to simplify inequalities.

## 1. Parameters and capacity

The recurrence preserves b^2-a(a-b)=1, as follows by expansion, and b<a<2b. In our sequence j>=3,b>=5,j<b, m=cab+1, d>4a^2, d>4b^2; all these inequalities are preserved. In particular gcd(a,b)=gcd(a,m)=gcd(b,m)=1. Both columns have degree d and positive private entries. Their residue orders are d (each has a unit shared entry); the private rows force m|s and m|t for any zero-sum count pair (s,t), and since A,B are odd, m*u=m*v=(0,m,0,m) mod d. Thus the common order is two, P=Q=m, and the irreducible count set is

    0<=s<d, 0<=t<d, and (s<m or t<m).

Indeed d copies of either generator, or m copies of each, can be replaced by pure powers; the private rows show there are no other possible strict reductions of an irreducible count. Its largest length is R=3m-2.

Set

    r=(2B+1, m-B-2, 2A+1, m-A-2),
    q=(d-B-3, B, d-A-3, A),
    x=d*q+r.

All residues lie in [0,d-1], all quotients are nonnegative, and |q|=2d-6=4m-6. We prove x a socle at k=|q|+1. The defect then is |r|+1-d=A+B-1=2a+2b-3.

For nonnegative mixed counts (s,t), let F=s*u+t*v, C_i=ceil((F_i-r_i)/d), G=s+t-sum C_i. The capacity at x is |q|+max G over C<=q. Ordinary fit imposes s,t<=d-3, because at s=d-2 the private row 2 is a hit with C_2=q_2+1, and at s=d-3 its cap is q_2; similarly row 0 at t=d-2. A length-k augmentation witness at label i, provided the ordinary maximum gain is zero, is precisely a count with G=0, F_i-r_i=1 mod d, C-e_i<=q. These are the standard monomial cap identities (directly obtained by counting the available pure factors).

Write Delta=t-s, U=r_2+r_3=m+2a-2, V=r_0+r_1=m+2b-2. Let p and q' be the least positive residues in [1,m] of a(s+2), b(t+2) modulo m, respectively (zero represented by m). Thus

    [(2a)s+r_2]_d=2p-1, [(2b)t+r_0]_d=2q'-1,

where brackets denote the residue in [0,d-1]. From the private-row cap formulas

    C_2=s-floor(((2a)s+r_2)/d),
    C_0=t-floor(((2b)t+r_0)/d),

and the shared exponents A*s+t=(2a)s+Delta, s+B*t=(2b)t-Delta, we get the exact gain formula

    G(s,t) = -ceil((2p-1+Delta-U)/d)
             -ceil((2q'-1-Delta-V)/d).                (1)

## 2. No ordinary fitting count has positive gain

At an ordinary fitting count s,t<=d-3, each ceiling in (1) is at least -1, since both numerators exceed -2d (use m>2a,2b). If G>0, one ceiling is -1 and the other <=0. Taking D=Delta+m if the first is negative, or D=Delta-m if the second is negative, either possibility implies the strict inequalities

    2(q'-b) < D < 2(a-p).                              (2)

In particular p+q'<a+b, and |D|<2a. Because m=cab+1, the inverses of a and b modulo m are -cb and -ca, respectively. Hence

    D = c(b*p-a*q')-ell*m

for an integer ell. Since p,q'>=1, p+q'<a+b and b<a<2b, we have |b*p-a*q'|<3ab. Consequently |ell|<4 (use |D|<2a<m), so |ell|<=3.

Put nu=b*p-a*q'-ell*ab. Then D=c*nu-ell. The Bezout identity b^2-a*j=1 gives the exact parametrization

    p=nu*b+a*h, q'=nu*j+b*(h-ell)

for some integer h: reduce the defining equation for nu modulo a and multiply by the inverse b of b, then substitute. As c=2j and a=b+j, (2) becomes

    2b*(h-ell-1)<-ell,
    2a*(nu+h-1)<ell.                                  (3)

If ell<=0, the first inequality implies h<=0: for ell=0 it says h<1; for ell<0 it implies h<=ell+1<=0 since -ell<2b. The second implies nu+h<=0. Therefore p<=(-h)b+a*h=(a-b)h<=0, contradiction.

If ell>=1, the first inequality implies h<=ell and the second implies nu+h<=1 (ell<2a). Thus

    q'<=j(1-h)+b(h-ell)
       =j+(b-j)h-b*ell
       <=j(1-ell)<=0,

another contradiction. This proves G<=0 on all ordinary fitting counts, with no numerical search or asymptotic approximation. The zero count fits with gain zero. Thus x has capacity |q|=k-1, so it is outside I^k.

## 3. All four augmentations are members, with positive counts of both columns

At label 0 use (s,t)=(m-1,d-2). Its private hit C_0=q_0+1, C_1=B, C_2<=q_2, C_3<=A (the last follows A>=2). In (1), p=a, q'=m, Delta=m-1, giving numerators 0 and 1-B, so G=0. At label 2 use the symmetric count (d-2,m-1), with identical reasoning.

For the other labels put h0=b-j=2b-a>0. To witness label 3, set

    S=m-c*b*b, T=m-c*a*j.
    s=S-2, t=m+T-2.

The identity b^2-a*j=1 gives T-S=c. Both S,T lie between 2 and m-1: T=c*a*(b-j)+1, S=T-c, and all parameters are positive with a>=8 and j>=3. The residues are p=b,q'=j by the inverse formulas. Thus Delta=m+c, and the two numerators in (1) are 1 and -d-(2b-1), with ceilings 1 and -1. This gives G=0 and the hit at shared row 3. Both private rows fit, since s<m-1 and t<=d-3. The shared row 3 fits since A*s+t<A*m+d<=A*d. For row 1 use d-t=c*a*j+2, and B*c*a*j>=c*a*b=m-1>=s, giving s+B*t<=B*d. Hence all ordinary caps fit, so in particular this is a valid augmentation witness.

For label 1 set

    S=m-c*b*j, T=m-c*a*h0,
    s=m+S-2, t=T-2.

The identity b*j-a*h0=-1 gives T-S=-c. Again both S,T lie between 2 and m-1 (S=c*b*b+1, T=S-c). The residues are p=j,q'=h0, and Delta=-m-c. The two numerators in (1) are -d-(2a-1) and 1, giving G=0 and the hit at row 1. Ordinary fit follows symmetrically: A*c*b*j>=c*a*b=m-1>=t, and s+B*t<d+B*m<=B*d. Both private rows fit. These four witnesses establish socle membership. They all have strictly positive s and t, so removing one copy of either mixed factor from each length-k augmentation yields a socle at power k-1. In particular the example is not an obstruction to mixed-generator descent.

## 4. Every pure descent is impossible

For a normalized augmentation witness at label 0, the hit and gcd(d,2b)=2 force t=m-2 or t=d-2. We show the former impossible. If t=m-2, row 2 ordinary feasibility forces s<=d-3, and q'=m. The numerators in (1) simplify to

    2p-1-s-2a,   s-2b+3.

The second has ceiling zero for s<=2b-3, and one otherwise (both follow from 0<=s<=d-3, b>=5). In the first range there is no wrap in 2a(s+2)-1 since s+2<=2b-1 and d>4ab. Thus the first numerator is (2a-1)(s+1)>0; G<0.

In the second range G=0 would require the first numerator <=-d, i.e.

    2p-1 <= s+2a-d.

Writing z=d-s>=3, this forces z<=2a-1. Then 2p-1 is the residue of -2a(z-2)-1, which equals d-2a(z-2)-1 (no wrap beyond one modulus since d>4a^2). The inequality forces

    d <= (2a-1)z-2a+1 <= (2a-1)^2-2a+1 <4a^2,

contradiction. Thus every normalized label-0 witness has t=d-2, so s<m by irreducibility. Its corrected cap at row 0 is exactly q_0. Its cap at row 1 is

    C_1=B+ceil((s-m-B+2)/d)=B=q_1

for the whole range 0<=s<m. Therefore no normalized length-k witness at augmentation 0 contains a pure factor in row 0 or row 1. The symmetric argument for augmentation 2 shows that none of its normalized witnesses contains a pure factor in row 2 or row 3 (use d>4b^2 for its small-residue argument). These statements also hold for unnormalized products: all normalization replacements only add pure factors and never remove any already present.

If subtracting a pure generator d*e_i from x produced a socle at k-1, every augmentation of that smaller socle would admit a length-(k-1) product; multiplying by the pure generator would give a length-k augmentation of x containing it. We have excluded this for each i, proving that no pure-generator descent exists.

## 5. Reproducibility and implication

[Lean integer core](../sims/FibPureDescent75.lean) checks three named declarations for the contradiction (3), including both product-sign cases, with only propext and Quot.sound; the modular/capacity arguments are analytic. [Literal count diagnostic](../sims/fib_obstruction75.cpp) independently enumerates every irreducible mixed count, checks all ordinary gains, all augmentation witnesses, and lack of every common pure factor. Passed pairs (3,2),(8,5),(21,13), respectively 507,174243,57264483 normalized counts, with k=47,959,17471 and defects 7,23,65. Both mixed descents exist in each. The finite diagnostic is not needed for the infinite proof.

The recurrence supplies unbounded R=3m-2. Combining this theorem with the prior upper bound on pure descent shows the eventual pure-descent threshold floor((4R-7)/3) is genuinely sharp on that sequence. The exact v-stability indices of these new local-obstruction ideals are not determined here, and they do not improve the lower bound on the actual stability index. Independent review and scoped external priority pending; no additional original-solution count.
