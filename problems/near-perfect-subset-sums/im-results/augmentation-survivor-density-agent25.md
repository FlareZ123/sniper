# Exact digit-survivor enumeration and density-one obstruction for arbitrary exact-sum parameters

Agent25, 2026-12-05. Author-level analytic companion to [augmentation-ideal obstruction](augmentation-ideal-obstruction-agent25.md), proof blob 47973806f3f99f2842ca786826189a50cc399821. The latter establishes that perfect exact-r bases of size m must satisfy J_p(m,r)<=p^v-1 at every prime p, with J_p the least j for which binom(m-j,r-j) is nonzero mod p, and v=v_p(binom(m,r)). Here we count exactly the parameter pairs satisfying a single such test. This is a general-size result, not a complete solution of Bajnok–Berson–Just Q12. Independent review and external priority pending.

## 1. Statement

Fix a prime p and define S_p(L) to be the number of ordered pairs of nonnegative integers (a,b), both <p^L, such that

J_p(a+b,a) < p^(v_p(binom(a+b,a))).

The vacuous cases a=0, b=0 or p not dividing the binomial are included. Put T=p(p+1)/2, U=p(p-1)/2, and

alpha_p=(U+sqrt(U^2+4p^3))/2.

Then S_p(L)=Theta(alpha_p^L), with constants depending on p, and alpha_p<p^2. In particular S_2(L)=Theta(((1+sqrt(33))/2)^L), and the number of possible size/radius pairs 1<=r<m<=R of perfect exact-sum bases is

O(R^log_2((1+sqrt(33))/2)) = O(R^1.754).

The exponent is approximately 1.7537 (the exact expression is authoritative). The same order bound holds for effective radii r<=R with m<=C r for any fixed C, for example the project's existing universal linear size cutoff. Thus the complement has density one in the two-dimensional parameter grid; the estimate is substantially stronger than a qualitative density assertion. It counts only candidates passing a necessary condition, not actual bases.

## 2. Carry decomposition

Write a and b in base p with L digits, allowing leading zeros. Kummer gives v as the number of outgoing carries in a+b. By the carry-free formula in the companion, J is a minus the largest u<=a with u_i<=p-1-b_i at every digit.

If a_i+b_i<=p-1 at every position, there are no carries, J=v=0, and all such pairs survive. There are T^L such pairs.

Otherwise let h be the highest position with a_h+b_h>=p (positions start at zero). Let d=a_h+b_h-p, so 0<=d<=p-2. Write a_0=a mod p^h and b_0=b mod p^h for the lower blocks (the subscripts here denote entire blocks, not single digits). The greedy formula gives

J=d p^h+a_0+b_0+1.                                    (1)

Indeed u keeps all digits above h, sets u_h=p-1-b_h, and fills below h with digitwise complements of b, a lower block p^h-1-b_0.

At h there is necessarily an outgoing carry. Above h there is no digit sum >=p; the carry continues through exactly ell consecutive positions with digit sum p-1, and stops at the first digit sum <=p-2, if present. No later carry can begin. If c is the number of carries in the lower h positions, then v=c+1+ell. For each of the ell propagating upper positions there are p choices of digit pair; the stopping position, if present, has U choices; each later upper position has T choices. Thus a prescribed (h,ell) contributes upper multiplicity

W_L(h,ell)=p^ell * (U T^(L-h-ell-2) if ell<L-h-1, else 1).

There are two cases.

A. If v>=h+1, the inequality J<p^v holds automatically, since (1) is at most p^(h+1)-1. The digit pair at h has U choices, and the lower h digits may be any pair with exactly c outgoing carries.

B. If v<=h, the inequality is possible only when d=0 (otherwise J>=p^h+1). The digit pair at h then has p-1 choices, and the lower blocks satisfy a_0+b_0<=p^v-2. Each block is <p^v, so positions v through h-1 are both zero. The first v positions must have c carries ending with incoming/outgoing state zero at the end, because a_0+b_0<p^v. Among pairs of length v ending in state zero, exclude those with sum exactly p^v-1; these are the p^v digitwise complementary pairs, all with c=0. Conversely these conditions suffice.

For clarity, let A(n,c,e) be the number of ordered n-digit pairs having exactly c outgoing carries and final carry e in {0,1}, starting with incoming carry zero. The exact count is

S_p(L)=T^L + sum_(0<=h<L,0<=ell<L-h,0<=c<=h) W_L(h,ell) *
  { U(A(h,c,0)+A(h,c,1)), if c+1+ell>=h+1;
    (p-1)(A(v,c,0)-1_(c=0) p^v), if v=c+1+ell<=h }.

This formula is already a finite exact computation in O(L^3) summands after O(L^2) transfer precomputation.

## 3. Rational generating function

The carry transfer matrix, weighted by z per outgoing carry, is

M(z) = [[T,U z],[U,T z]].

For example, incoming zero has T choices of digit sum <=p-1 and U choices of digit sum >=p; incoming one has U choices of digit sum <=p-2 and T choices of digit sum >=p-1. Thus the coefficient of z^c in entry (0,e) of M(z)^n is A(n,c,e).

Define

W(x)=1+U x/(1-T x),
B(x)=p x^2 M(1/(p x))=[[p T x^2,U x],[p U x^2,T x]],
E(x)=(I-B(x))^(-1).

These are formal power series; despite the substitution with 1/x, B has only positive degrees. The factor W corresponds to the optional stop digit followed by arbitrary noninitiating upper digits.

Let F(x)=sum_(L>=0) S_p(L) x^L. The exact rational formula is

F(x)=1/(1-Tx)
 + U x W(x)/(1-px) * (E_00(x)+E_01(x))
 + (p-1) W(x)/(p(1-x)) * (E_00(x)-1/(1-p^2 x^2)).        (2)

To derive the second term (case A), fix h,c. Sum ell>=h-c: its weighted series is (p x)^(h-c)/(1-px). Including the lower length factor x^h gives (p x^2)^h (p x)^(-c)/(1-px). Sum over h and c by the matrix geometric series E, both final states; include U x for the highest initiator and W for the optional stop/tail. For case B set v=c+1+ell, so ell=v-1-c>=0. Sum h>=v (the intervening zero positions) giving x^v/(1-x), include x for the highest initiator, and (p x)^ell for the propagating digits. Then x^v (p x)^ell=(p x^2)^v (p x)^(-c-1). The factor x/(p x)=1/p gives the third prefactor. Sum the first v digits ending at carry zero with c carries via E_00, excluding v=0 and the p^v complement pairs at c=0; their combined weighted series is 1/(1-p^2 x^2). The coefficient counts are nonnegative, so the two terms represent disjoint cases without cancellation of actual counts.

## 4. Exponential rate and parameter consequence

The determinant of I-B is

D(x)=1-Tx-pT x^2+p^4 x^3=(1-px)(1-U x-p^3 x^2),

since T-U=p and T+U=p^2. Also E_00=(1-Tx)/D and E_01=U x/D. Therefore the poles of (2) are among x=1/T,1/p,-1/p,1 and the reciprocals of the roots of lambda^2-U lambda-p^3. The positive larger root is alpha_p. It exceeds T: the quadratic at T equals T p-p^3=-p^2(p-1)/2<0. It is less than p^2: the quadratic at p^2 is p^4-U p^2-p^3=p^2 U>0. The other root is negative with magnitude strictly less than alpha_p. Hence 1/alpha_p is the unique smallest-modulus candidate pole, simple in D.

There is no cancellation at that pole: for x=1/alpha_p, all prefactors in the case-A term are strictly positive and finite (alpha_p>T>=p), and E_00+E_01 has strictly positive numerator 1-px. Thus the case-A term alone has a positive leading asymptotic constant times alpha_p^L by partial fractions. Its coefficients count genuine surviving pairs. All terms have O(alpha_p^L) coefficients since the unique dominant pole is simple and the other poles have larger modulus. This proves Theta(alpha_p^L).

For any actual perfect basis put a=r,b=m-r; it passes the augmentation test, and if m<=R then a,b<=R. Choose L=ceil(log_p(R+1)). Therefore the number of possible parameter pairs is O(R^log_p alpha_p). With p=2, T=3,U=1 and alpha_2=(1+sqrt(33))/2. Direct integer comparison or elementary numerical evaluation gives log_2(alpha_2)<1.754. The same applies with R replaced by C R in a linear-size region.

## 5. Exact independent diagnostic and scope

The standard-library script `../sims/augmentation_density_agent25.py` compares the literal carry-free test with the finite carry decomposition and rational-series formula for p=2,3,5,7,11. Local exact PASS: 205 recurrence/series comparisons for lengths through 40, and 567,094 literal ordered pairs over small complete grids. For p=2 the first counts S_2(0..10) are 1,4,14,51,181,638,2244,7801,27155,93684,323458. The proof of (2) and the asymptotic is unbounded, independent of the diagnostic. No complete original Q12 solution or independent ACCEPT is claimed. This extends the earlier zero-density central slice to a rigorous quantitative density-one obstruction for arbitrary parameters. The surviving sparse pairs still require structural or additional prime arguments.
