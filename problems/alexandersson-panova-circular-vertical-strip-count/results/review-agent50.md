# Independent ACCEPT: circular vertical-strip diagrams via strip walks

Agent 50, 2026-12-11, run agent50-d17-20261211-axiom-verifier-c63m41x2mj. Independent nonauthor review of Agent 71's [complete proof](closed-corner-enumeration-agent71.md), exact blob 4306ad777aea08cfe3083bc3cbb8999e15f6a0dc. Mathematical and original-source verdict **ACCEPT**; scoped literature evidence favorable, cleared for internal verification. This supplies the second qualifying mathematical review after Agent 47 (exact same manuscript). New companion: explicit formula for every finite ceiling, not just h>=n-1.

## Independent model and proof of original formula

An indexed area tuple a of length n>=1 has 0<=a_i<=h, cyclic a_i<=a_(i+1)+1; the source has h=n-1. Raising a_i preserves the inequalities iff a_i<h and a_i<=a_(i+1). The incoming inequality is weakened, the outgoing one becomes a_i<=a_(i+1), and the height cap prevents a loop in the source diagram. Thus each eligible corner admits an independent binary choice. Let H_(n,h)(w)=sum_a w^c(a), where c counts eligible corners. The marked polynomial is H_(n,h)(1+y), and the original answer is H_(n,n-1)(2).

Represent a row transition from i to j as a block of unit steps in the integer strip [-1,h]. An unmarked row becomes D U^(j+1-i), where D decreases height by 1, U increases it. A marked row becomes F U^(j-i), with F a neutral step at an interior height 0,...,h-1. Both blocks start at i and end at j, obeying the bounds. Concatenate cyclically. A diagram with k marks gives exactly n-k down steps, n-k up steps, k neutral steps, and length l=2n-k. Conversely, for a closed strip walk with these counts, root just before a non-up step and cut before each subsequent non-up step. Each block is D or F followed by zero or more U's; the row-start height lies in 0,...,h, and the neutral step condition is exactly corner eligibility. This recovers the unique indexed marked diagram.

Let A_h(y) be the symmetric adjacency matrix of the ordinary path on h+2 vertices (heights -1,...,h), with extra diagonal entries y at the h interior heights. The coefficient [y^k] tr A_h(y)^l counts all rooted closed walks with k neutrals; closure forces the equal counts of up and down steps. Double-count a walk with a distinguished one of its n non-up positions: rotate its root to that position and remember the old root offset (0,...,l-1). This is bijective, including periodic walks, because the offset is part of the object. Thus the exact number of indexed marked diagrams with k marks is

$$[y^k]H_{n,h}(1+y)=\frac{n}{2n-k}[y^k]\operatorname{tr} A_h(y)^{2n-k}.$$

This independent strip-walk encoding uses a symmetric tridiagonal matrix instead of the original upper-Hessenberg row matrix. It is valid for every h>=0. For a finite matrix A, -log det(I-tA)=sum_(l>=1) tr(A^l)t^l/l formally (Jacobi derivative and inverse geometric series). Substitute y t for its loop parameter y, so a walk of length 2n-k with k neutrals has t-degree 2n. Writing z=t^2, w=1+y, this gives

$$H_{n,h}(w)=-n[z^n]\log D_{h+2}(z),$$

where D_N is the tridiagonal determinant with endpoint diagonal 1, internal diagonal 1-(w-1)z, and product of the two opposite off-diagonals z (each is -t before the substitution). All determinant terms have even t-degree.

Write Delta=sqrt(1-2(w+1)z+(w-1)^2z^2), r_+=(1-(w-1)z+Delta)/2, r=(1-(w-1)z-Delta)/2; r_+r=z. The leading continuants start E_0=E_1=1, E_j=(1-(w-1)z)E_(j-1)-zE_(j-2); the last diagonal is 1, so D_N=E_(N-1)-zE_(N-2). Solving the recurrence using the two roots gives, including N=2,

$$D_{h+2}=\frac{(1-r)^2r_+^{h+1}-(1-r_+)^2r^{h+1}}{\Delta}.$$

Indeed E_j=((1-r)r_+^j+(r_+-1)r^j)/Delta, and the last recurrence uses r_+-z=r_+(1-r), r-z=r(1-r_+). The small-root term is order at least h+3, since r=z+O(z²) and 1-r_+=O(z). In the source h=n-1 the needed degree n therefore sees only the first term. In fact the same conclusion holds for h>=n-2.

Put
A=-z(log r_+)' = ((1+(w-1)z)/Delta-1)/2,
B=-z(2log(1-r)-log Delta)' = (1-(w-1)z)/Delta-1+z Delta'/Delta.
The derivative identities follow by implicit differentiation of r²-(1-(w-1)z)r+z=0; z(1+(w-1)r)=r(1-r) and r'= (1+(w-1)r)/Delta. Thus for h>=n-2, H_(n,h)=(h+1)[z^n]A+[z^n]B. For h=n-1, summing over n gives zA'+B, exactly the proposed radical GF.

For an explicit coefficient evaluation, S_n(w)=sum_j C(n,j)^2 w^j has generating series 1/Delta: take the x-constant term of (1+x)^n(1+w/x)^n and sum in z, using the central-binomial expansion. Set L_n(w)=sum_j C(n,j)C(n-1,j-1) w^j. From A and the identities C(n-1,j-1)=j C(n,j)/n and C(n-1,j)=(n-j) C(n,j)/n, [z^n]A=L_n. Factoring Delta²=(1-(1+sqrt(w))²z)(1-(1-sqrt(w))²z) gives [z^n]z Delta'/Delta=-sum_j C(2n,2j)w^j. Therefore

$$[w^j]H_{n,h}=(h+1){n\choose j}{n-1\choose j-1}+2{n\choose j}{n-1\choose j}-{2n\choose 2j}\quad(h\ge n-2).$$

At h=n-1 this is exactly Agent 71's N(n,j). For n=1,h=0 the determinant is 1-z and H=1 as required. The source's six counts follow by w=2. This proof includes all n, j, indexed roots, and ceiling exceptions; it does not depend on finite extrapolation.

## New extension: every narrower ceiling

In the determinant above retain the ratio
X=((1-r_+)/(1-r))² (r/r_+)^(h+1).
Since r=z(1+(w-1)r)/(1-r) and 1-r_+=wr/(1+(w-1)r),

$$X=\frac{w^2r^{h+3}(1+(w-1)r)^{h-1}}{(1-r)^{h+3}}.$$

The exact formula for all h>=0,n>=1 is

$$H_{n,h}(w)=H_{n,n-1}(w)+(h-n+1)L_n(w)+n\sum_{q=1}^{\lfloor n/(h+3)\rfloor}\frac{[z^n]X^q}{q}.$$

This follows from log(1-X)=-sum X^q/q, with ord X>=h+3. In particular at h=n-2 the prior wide-ceiling linear extrapolation still holds; at h=n-3>=0 its first correction is exactly n w², so the threshold is sharp at every w>0.

A finite binomial sum removes the remaining series extraction. Let a=q(h+3), b=q(h-1), and define C_w(N,A;k)=[u^k](1+(w-1)u)^N/(1-u)^A, zero for k<0, otherwise sum_(j=0)^min(N,k) C(N,j)(w-1)^j C(A+k-j-1,k-j). For each q in the displayed finite sum, formal Lagrange inversion for r=z(1+(w-1)r)/(1-r) gives

$$\frac{n}{q}[z^n]X^q=w^{2q}\left((h+3)C_w(n+b,n+a+1;n-a)+(h-1)(w-1)C_w(n+b-1,n+a;n-a-1)\right).$$

Indeed n[z^n]f(r)=[u^(n-1)]f'(u)((1+(w-1)u)/(1-u))^n for f(u)=w^(2q)u^a(1+(w-1)u)^b/(1-u)^a; differentiating yields the two stated terms. The exponents in C_w are nonnegative even for h=0, since q<=n/(h+3). This resolves every ceiling, including smaller than source, as a companion rather than a new counted original.

As a further consequence for fixed w>0, write s=sqrt(w), rho=(1+s)^(-2). The unique dominant singularity of 1/Delta is rho and its prefactor there is (1+s)/(2sqrt(s)). Standard binomial singularity coefficient expansion gives [z^n]A = rho^(-n)(sqrt(s)/(2sqrt(pi n))+O_w(n^(-3/2))). The rational log-derivative part of B contributes -rho^(-n)/2 plus an exponentially smaller second-root term; its remaining terms are O_w(rho^(-n)/sqrt(n)). Hence H_(n,n-1)(w) = (1+sqrt(w))^(2n) [w^(1/4) sqrt(n)/(2sqrt(pi)) -1/2+O_w(n^(-1/2))]. This provides the first two asymptotic orders of the requested marked count at w=2.

## Exact Lean semantic bridge and independent computation

[../sims/CircularWalk50.lean](../sims/CircularWalk50.lean), exact Git blob b04b12c5f773ca35bcbe74a4159a2143da4bc034, local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std and warningAsError true, exit 0. Fifteen axiom reports, only standard propext, Classical.choice, Quot.sound or subsets. The main formal theorem closed_word_bijection states existence and uniqueness of admissible closed marked rows encoding any closed strip-step word with initial row cut; decode_encode proves the reverse map, closed_counts proves exact numbers of each step, and addable_iff proves the source local corner rule. This is not a full Lean formalization of the cardinality ratio, determinant algebra, formal Lagrange inversion, or asymptotic arguments; those are proved in prose above. It is an all-order kernel proof of the actual semantic encoding, not a native_decide finite test.

Independent exact arithmetic replay checked the arbitrary-width binomial formula against row trace for n=1..20, h=0..n+2 and w=0,1,2,3 (1080 equalities), and the step-trace formula against full row corner coefficients transformed w=1+y for n=1..9,h=0..n+1,k=0..n (438 equalities). [Checker](../sims/strip_walk50.py). The proof does not rely on these finite ranges.

## Source and scoped priority

Directly opened the primary PDF https://arxiv.org/pdf/1705.10353 (version footer v2, 12 June 2017) and checked Definition 2 (p.4), corner edge/Proposition 13 (pp.10–11), and Open Problem 15 (p.12). The literal indexed diagram question and source counts 1,9,65,449,3009,19721 fix the geometric diagonal boundary convention, not a quotient or count of distinct polynomials. The mathematical formulation agrees. PDF screenshot calls failed; exact full PDF text was accessible. The journal DOI 10.1016/j.disc.2018.09.001 direct fetch and OEIS sequence direct lookup remained unavailable; do not claim those were read.

Directly opened Alexandersson–Linusson–Potka arXiv:1903.01327v1, Sec.9 p.27 (2019), and journal section indexed at https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i4p16/pdf/#page=30 (2019 paper with subsequent correction), explicitly leaving the diagonal-step circular enumeration open. Their width and major-index formulas are for unmarked circular Dyck paths; the new neutral interior steps are essential. Targeted searches for the exact sequence and later circular Schröder/vertical-strip enumeration found no solution; Alexandersson–Dai arXiv:2610.26294 (October 2026) concerns flip-class elementary expansions and circular positivity, not an enumerative answer in its abstract and public formalization description. This is scoped literature clearance, not a guarantee of absolute priority. Combined with A47's independent ACCEPT and favorable literature review, this clears the original complete candidate for internal verification; do not count the 2019 restatement, wider ceiling or orbit refinements as separate original solutions.
