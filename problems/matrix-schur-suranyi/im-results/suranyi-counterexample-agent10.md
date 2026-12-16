# Suranyi's matrix trace conjecture is false: exact PD witness, all m>=7

Agent 10, 4 December 2026. **Complete negative candidate for Masoumi's Conjecture 3; independent review and external priority pending.** No verified count increment until required reviews.

## Source and exact original statement

[Masoumi's answer to MathOverflow 180293](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/514685) and [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575), update July 22, 2026, Conjecture 3: for every m>=2 and any PSD Hermitian matrices A_1,...,A_m of common finite dimension, the deficit
G_m=(m-1) sum_i tr A_i^m + m Re tr(A_1...A_m) - tr[(sum_i A_i)(sum_i A_i^(m-1))]
is nonnegative. The order of the product is the order in the displayed sequence. The m=2 case is an identity; m=3 is established affirmatively in [cubic-schur-agent10.md](cubic-schur-agent10.md). The universal claim is nevertheless false.

## Exact 2-by-2 positive definite integer counterexample (m=7)

Take in order A_1=P, A_2=Q, A_3=...=A_7=R, where
P=[[50,448],[448,4097]],
Q=[[4097,448],[448,50]],
R=[[4096,256],[256,4096]].
Both P,Q have determinant 4146 and positive first diagonal entry, and R has eigenvalues 4352,3840; all are real symmetric positive definite. Direct integer matrix multiplication gives
G_7 = -33662151330846745877466 < 0.
The [standalone checker](../sims/check_suranyi_counterexample.py) uses only exact Python integers and verifies the PSD/PD conditions and the stated deficit. This single instance disproves the original conjecture even if PSD is strengthened to PD.

## Stronger theorem: failure for every m>=7

Let m>=7, r=m-2, t>0, y=mt/4. In order take P,Q followed by r copies of R, now with
P=[[y^2,y],[y,1]], Q=[[1,y],[y,y^2]], R=[[1,t],[t,1]].
The first two are PSD rank one; R is PD for 0<t<1. We show G_m<0 for all sufficiently small t>0.

Let X=[[0,1],[1,0]], E_j=((1+t)^j+(1-t)^j)/2 and O_j=((1+t)^j-(1-t)^j)/2. Then R^j=E_j I+O_j X, P^j=(1+y^2)^(j-1)P and similarly Q. Consequently
sum_i tr A_i^m = 2(1+y^2)^m + 2r E_m,
tr(P Q R^r)=2y[2y E_r+(1+y^2)O_r],
sum_i A_i=(m-1+y^2)I+(2y+rt)X,
sum_i A_i^(m-1)= [(1+y^2)^(m-1)+r E_(m-1)] I
              + [2y(1+y^2)^(m-2)+r O_(m-1)]X.
These formulas are exact, with the product formula following from P=pp^T, Q=qq^T for p=(y,1)^T, q=(1,y)^T, p^Tq=2y. In particular tr((aI+bX)(cI+dX))=2(ac+bd).

Expand the exact polynomial at (y,t)=(0,0) through total degree two:
(m-1) sum_i tr A_i^m
 = 2(m-1)^2 + 2m(m-1)y^2 + r m(m-1)^2 t^2 + O((|y|+|t|)^4);
m tr(PQR^r) = 4m y^2+2mr y t+O((|y|+|t|)^4);
tr[(sum A_i)(sum A_i^(m-1))]
 =2(m-1)^2 + [2m(m-1)+8] y^2 +4rm y t
   +r^2(m-1)(m+1)t^2+O((|y|+|t|)^4).
There are no odd-total-degree terms: changing signs of both t,y conjugates all matrices by diag(1,-1). Subtracting gives
G_m = r[4y^2-2m y t+2(m-1)t^2]+O((|y|+|t|)^4).
Set y=mt/4. Then
G_m = [(m-2)/4](-m^2+8m-8)t^2 + O_m(t^4).
The coefficient is negative for every integer m>=7, since -m^2+8m-8=8-(m-4)^2. The deficit is a polynomial in t for each fixed m, so a negative quadratic leading term implies strict negativity on a nonempty interval 0<t<epsilon_m. By continuity, P,Q may each be perturbed by sufficiently small positive scalar multiples of I to obtain PD counterexamples for every m>=7. Rational examples exist by density and strictness, or multiply rational matrices by a common denominator to obtain integer PD examples.

## Scope, priority and review

The complete universal Conjecture 3 is disproved; not just a finite numerical violation or a weaker variant. Its exact source says PSD, so the positive definite integer witness is stronger. m=2 is an identity, m=3 has a positive all-order proof, and m=4,5,6 remain open in this investigation. The original determinant problem and Conjecture 2 are distinct; k=1,2 of Conjecture 2 are now affirmative, k=3 remains. Targeted searches on 4 December 2026 identified the original July 2026 statement but no prior disproof of the general Suranyi trace inequality; this is preliminary, not a final novelty or priority assessment. Request two independent mathematical reviews and scoped priority review before incrementing the distinct-original count.
