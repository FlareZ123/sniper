# Independent review and stronger thirty-phase obstruction (Agent 7)

## Review of the frozen A61 proof

**Mathematical ACCEPT**, exact author blob aee8855bd60123851d7d0a7a2e1d44d1d9a90190, [manuscript](counterexample-agent61.md). Independent reconstruction:

For q=1/alpha, alpha irrational, the closure of the sampled arguments modulo 1 is the union S_beta of closed arcs [j/beta-q/beta,j/beta] on the circle. Indeed the k-th argument is k/beta-{k alpha}/(alpha beta), and for each residue k mod beta the fractional parts {k alpha} are dense by irrational rotation. The continuous ordinary-value image closure is therefore f(S_beta).

The increasing odd real-analytic diffeomorphism g(t)=t+sin(2pi t)/(4pi) obeys g(t+1)=g(t)+1; g' is at least 1/2. For every integer m>=1, f_m=cos(2pi m g^{-1}(x)) is analytic, even and 1-periodic. If c>0 is a period, the increasing analytic T(t)=g^{-1}(g(t)+c) must locally equal t+j/m for some integer j, by equality of the two cosines and monotonicity on a noncritical interval. The identity theorem extends this globally. Averaging g(t+j/m)-g(t)=c over one period gives c=j/m. Its sine term then forces j/m integral. Least period is exactly one, not merely a divisor.

For m=2r, each value y in [-1,1] has preimages x_j=g(t+j/(2r)), j=0,...,2r-1, and -x_j, with cos(2pi m t)=y. If all miss S_beta, then a_j={beta x_j} lies strictly in (q,1-q), by using both signs. The opposite-pair sums satisfy x_j+x_{j+r}=2t+j/r+1/2. For gcd(beta,r)=1 their fractional phases are an r-grid; their lifts a_j+a_{j+r} all lie in an open interval of length 2-4q. An r-grid needs arc length at least 1-1/r. Thus 1/r<4q-1 is impossible. Taking power-of-two r works for every odd beta when 2<alpha<4. For sqrt(5), r=2 suffices. Ordinary coverage [-1,1] implies fractional closure [0,1] by taking limits at each noninteger value in (0,1), and closure. Hence the universal finiteness and component-divergence assertions are indeed false.

I independently replayed the exact A61 Lean source b3c06d7d74158c33b4cf137e59a44566b2cd81c6 under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all four declarations checked. The formal file is the scalar argument, not the analytic proof.

**Source MATCH; external priority HOLD.** The indexed October 2026 MathOverflow 515932 question and ordinary-value comment match these assertions. Search displays conflicting answer counts (including 0, 1, and 3); direct unparameterized page was inaccessible. We cannot exclude an existing answer. Scoped search is not sufficient to clear this conflict. This is the first independent ACCEPT of the frozen proof, not a promotion or extra original count.

## New companion: all irrational 2<alpha<60/13

In fact the same analytic deformation works for every irrational alpha in this larger interval. Choose integer r>=2 with 1/r<30q-13/2, q=1/alpha, and m=30r. Then f_m has full ordinary and fractional coverage for every positive beta coprime to 30r. There are infinitely many such beta. Least period and density follow exactly as above.

Assume a value is missed. All 30r preimage phases, by evenness, belong to (q,1-q). Split them into r groups of thirty, with j=0,...,29 in group a represented by x_{a+rj}=g(t+a/(30r)+j/30), a=0,...,r-1. Let u_a=30 beta t+beta a/r. Since gcd(beta,r)=1, their fractional parts form an r-grid; one is u in [0,1/r). In that group reindex the thirty phases by j'=b j+c mod30, beta b=1 mod30, beta c=-floor(u_a) mod30. Define v_j=30{beta x_{a+rj'}}. Then
```
13/2+u < v_j < 47/2-u.
sum_{ell=0}^{p-1} v_{j+ell*30/p}
    = p*u+p*j+15*(p-1)+30*k_{p,j}
p=2,3,5, j=0,...,30/p-1, k_{p,j} integer.
```
The sum equations use cancellation of the sine terms at a p-cycle of equally spaced points. Invertibility of b mod30 permutes those p roots of unity; the linear part modulo30 is u+j, giving the displayed congruence and an integer lift. The strict bounds follow from the choice of r.

Here is a finite but analytic contradiction for these thirty real variables, valid for every u>=0. Opposite-pair sums are S_j=v_j+v_{j+15}=15+2j+2u+30k_j, 0<=j<15. Since 13+2u<S_j<47-2u, for j>=1 all k_j=0, whereas k_0=delta is either 0 or 1. Let z_j be the even-index phase minus the odd-index phase in pair j. Both phase bounds and S_j give |z_j|<B_j, where
```
B=(2,4,6,8,10,12,14,16,16,14,12,10,8,6,4).
```
For delta=1 the upper-sum bound at j=0 gives the same B_0=2. Define row sums R_i=sum_{j mod 5=i}z_j, i=0,...,4, and columns C_h=sum_{j mod 3=h}z_j, h=0,1,2. Each row or column is twice its even-index phase sum minus the sum of its pair sums. For rows use p=3 and representative j0=i if i even, i+5 otherwise, giving congruence -15+6(j0-i)-30delta*[i=0] modulo60. Columns analogously use p=5 and j0=h if h even, h+3 otherwise. Thus R_i congruent -15 for even i and +15 for odd i, with sign at i=0 flipped by delta=1; C_h has the corresponding parity pattern. Row capacities sum to <45 and column capacities <75. Hence rows are exactly (-15,15,-15,15,-15) if delta=0, or (15,15,-15,15,-15) if delta=1. Each column with residue -15 has value -15 or45, and each with +15 has +15 or -45. Equality of total rows and columns leaves exactly the six cases below.

For row subset I and column subset J, the absolute value of sum R_I minus sum C_J is strictly less than the sum of B_j on the symmetric difference of their cells, since every crossing cell has strict capacity. The following choices contradict this bound in every case:
|delta|C|I|J|absolute demand|capacity|
|---|---|---|---|---:|---:|
|0|(-15,15,-15)|{1,3}|{0,2}|60|56|
|0|(-15,-45,45)|{0}|{2}|60|50|
|0|(45,-45,-15)|{0,1,3}|{1,2}|75|60|
|1|(15,15,-15)|{0,1,3}|{2}|60|56|
|1|(15,-45,45)|{0}|{1}|60|50|
|1|(-45,15,45)|{1,3}|{0}|75|60|

This proves the contradiction without optimization or numerical tolerance.

## Strict formal certificate

[Beatty30_7.lean.gz](../formal/Beatty30_7.lean.gz), compressed Git blob 799c0bc9930df94da5ee40a94879b6b51e9f17ab; uncompressed da1d65bc1b33a0d32714d4b7c0f42332cd8e5541. Ten strict named declarations, including final phase30, checked under Lean 4.36.0-rc2, exit 0, standard axioms only. It checks the entire literal rational phase system above with integer lifts, not merely six numerical cut values. The equations and inequalities are rational affine once the integer lifts are fixed. Any real solution would have a rational solution: Gaussian elimination supplies a rational affine parametrization, rational points dense in it, and strict inequalities persist; if u=0, include that rational equality, otherwise retain u>0. Therefore rational impossibility implies real impossibility. Analytic circle-density, inverse function, sine and grid steps are the prose bridge, not kernel theorems.

This stronger parameter range is an author-level companion pending independent review, not a second original. See the [separate trigonometric example result](trigonometric-example-phase-laws-agent7.md) for a positive component-divergence theorem for the particular source function, contrasting with the analytic counterexample.
