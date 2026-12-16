# Sharp universal two-fibre entropy concavity for arbitrary Boolean-cube partitions

Agent 21, 13 December 2026. A new complete analytic companion to Neunhäuserer's weighted Bernoulli conjecture (arXiv:2609.05546v2, MO 514729). No additive, order, group, positivity-of-weights, collision-cylinder, or symmetry hypotheses are used. This is stronger than the weighted double-fibre theorem, not a resolution of the unrestricted weighted conjecture.

## 1. Statement

Let F be any deterministic function on {0,1}^n whose nonempty fibres have size at most two, and B=(B_1,...,B_n) have independent common-p Bernoulli entries. Then H(F(B)) is concave on [0,1], strictly so for n>=2 (also for n=1 if F is nonconstant). Its second derivative is strictly negative at every interior p other than possibly p=1/2.

The maximum fibre size two is sharp for arbitrary functions: already at n=3 an explicit partition with maximum size three has H''(1/2)=6 log(3/2)-1/3>0. A complement-equivariant n=5 counterexample with singleton empty and full configurations also exists (Section 5). Neither counterexample is claimed to be a weighted subset-sum partition.

## 2. Exact curvature budget for one pair

Take 0<p<1/2, q=1-p, t=pq, s=q-p, L=log2. Write w_j=p^j q^(n-j) for an individual configuration of cardinality j, x_j=j-np and gamma_j=nt+s x_j=j q^2+(n-j)p^2. Then
```
w_j'/w_j=x_j/t,
-t^2 w_j''/w_j=gamma_j-x_j^2.
```
The total lost entropy G=n h(p)-H(F(B)) is the sum, over double fibres, of g=(w_a+w_b)log(w_a+w_b)-w_a log w_a-w_b log w_b; singleton losses vanish.

For a pair of cardinalities a<=b (not necessarily distinct) let W=w_a+w_b, and use expectation E with the two posterior probabilities w_j/W, and ell_j=log(W/w_j). Direct differentiation gives
```
-t g''=(W/t)[E((gamma_j-x_j^2)ell_j)+Var(x_j)].
```
Assign to each configuration the nonnegative budget (w_j/t)[L gamma_j+(1-L)x_j^2]. Over the full cube this budget sums to n, since E_B gamma_j=nt and E_B x_j^2=nt. The excess of the pair budget over -t g'' is W Delta/t, with
```
Delta=E((gamma_j-x_j^2)(L-ell_j))+(E x_j)^2.
```
For a=b this equals (a-np)^2. For a<b put d=(b-a)/2, z=d log(q/p)>0, v=tanh z, U=1-v^2, C=log cosh z, phi=zv-C, A=1-phi. The lower-cardinality member has posterior (1+v)/2 and the higher one (1-v)/2. Their scores are m+d epsilon, m=(a+b)/2-np, epsilon=-1,+1. Their posterior mean is x=m-dv=a+d(1-v)-np. Their negative log posterior is L+C+z epsilon.

Using E epsilon=-v and Var(epsilon)=U, the covariance term in Delta is -z(s-2m)dU. Substitution of nt=q(a+d(1-v)-x) gives the exact quadratic
```
Delta=A x^2+B x+C0,
B=2 z d U-phi p,
C0=phi q(a+d(1-v))+d^2 U(2zv-phi)-z s d U.            (1)
```
Here 0<phi<L<7/10, A>0. The elementary facts used below are phi'=z sech^2 z, phi<=1-sech z (differentiate and use z<=sinh z), and phi>=z^2 U/2 (integrate the decreasing sech^2 factor). In particular phi<v for z>0.

## 3. Every pair except one extreme-adjacent type is within budget

### 3.1. Cardinality difference at least two (d>=1)

We establish the sharp scalar inequality
```
R(z):=2zv-phi-z^2 U/(1-phi) >= z tanh(z/2).             (2)
```
Write c=cosh z. Since tanh is concave on the nonnegative axis, C=integral_0^z tanh u du>=zv/2. Also 1-phi>=1/c and v-tanh(z/2)=v/(c+1). Consequently
```
(1-phi)(2zv-phi-z tanh(z/2))
=(1-phi)(C+z[v-tanh(z/2)])
>= (zv/c)(1/2+1/(c+1)).
```
The last expression is >=z^2/c^2: after clearing positive factors the claim is sinh z(c+3)>=2z(c+1). Its difference is (1/2)sinh(2z)+3 sinh z-2z cosh z-2z. The linear coefficient vanishes, and the coefficient of z^(2k+1)/(2k+1)! is 4^k+1-4k>0 for all integers k>=1, by the elementary induction 4^k>=4k. This proves (2). Since s=tanh(z/(2d))<=tanh(z/2), it follows that d R>=z s.

If a>=1, completing the square in (1), and using (u-v)^2<=u^2+v^2 for nonnegative u,v, gives
```
Delta >= phi q(a+d(1-v))+d^2 U R-z s d U
         -phi^2 p^2/(4(1-phi))
       >= phi [q a-phi p^2/(4(1-phi))] >0.
```
The final strict inequality uses q>=1/2, p<=1/2, phi<7/10, A>3/10, so phi p^2/(4A)<7/48<1/2. This also covers b=n.

If a=0, then x<=0: the upper-member posterior r^(b-a)/(1+r^(b-a)), r=p/q<=1, is at most p, so d(1-v)<=(b-a)p and x<=bp-np<=0. When B<=0, (1) gives Delta>=C0>=phi q d(1-v)>0 by (2). When B>0, the bound B^2<=(2zdU)^2 in the completed square instead gives Delta>=phi q d(1-v)+d^2 U R-z s d U>0. Thus a=0,b>=2 causes no exception.

### 3.2. Adjacent cardinalities (d=1/2)

Now v=s, U=4t, p=(1-v)/2 and q=(1+v)/2. In (1), C0 simplifies exactly to phi q a, B=zU-phi p>=0 (since phi<=zv and vp<=U). If a>=1, complete the square and use the facts in Section 2:
```
(zU-phi p)^2 <= z^2 U^2 <= 2phi U
             < 4phi q(1-phi),
```
where U=(1-v)(1+v)<(1-phi)(1+v). Hence Delta>=phi q a-B^2/(4A)>0.

Only (a,b)=(0,1) remains. It is the only type that can exceed the configuration budgets at 0<p<1/2, and there is at most one such fibre because the empty configuration is unique.

## 4. Compensation for the exceptional pair

Suppose the empty configuration is paired with one of the n singleton subsets. Its W=q^(n-1), x=-(n-1)p, C0=0, and
```
Delta=-(n-1)p e,
e=zU-phi p-(1-phi)(n-1)p,
z=(1/2)log(q/p), v=s, U=4t.
```
Thus if e<=0 it needs no compensation. If e>0 we show that each of the remaining n-1 configurations of cardinality one supplies more than the required equal share of the possible deficit. Assume n>=2.

First, the following uniform scalar inequality holds for all real X:
```
(1-X)^2 > zU+(1-2phi)p-(1-phi)X.                     (3)
```
Indeed, the minimum of the difference over X is
```
F=1-zU-(1-2phi)p-(1+phi)^2/4,
4F=1+2v-4zU+(2-4v)phi-phi^2.
```
The convergent positive-coefficient series for atanh v and phi(v) give
```
zU <= v-(2/3)v^3-(2/15)v^5,
0<=phi<=v^2/2+v^4/5 <= (7/10)v^2.
```
For the second bound use phi(v)=sum_{j>=1}v^(2j)/[(2j)(2j-1)], whose coefficient sum is L<7/10. For v<=1/2, drop the nonnegative (2-4v)phi term to get 4F>=1-2v+(8/3)v^3-(49/100)v^4>0. For v>=1/2, the coefficient is nonpositive, so use the sharper upper bound for phi:
```
4F >= (1-v)^2+(2/3)v^3+(3/20)v^4
      -(4/15)v^5-(1/5)v^6-(1/25)v^8
   >= (1-v)^2+(4/25)v^3+(3/20)v^4 >0.
```
This proves (3). Since e is its right side at X=np, (3) gives (1-np)^2>e. The right side at X=1 is strictly negative by (3), and decreases with X, so e>0 implies np<1.

Next consider any other fibre containing at least one cardinality-one configuration. If it is a singleton, its available budget divided by w_1/t is L gamma_1+(1-L)(1-np)^2 >= (1-np)^2, because gamma_1-(1-np)^2=(n-1)p(2-np)>=0. If both pair members have cardinality one, Delta=(1-np)^2. Otherwise its smaller cardinality is a=1 (the empty configuration is already used). Use its own pair variables z,v,U,phi,A,B,C0 from Section 2, not those of the exceptional pair. As before the upper posterior is at most p, so
```
0<1-np <= x=1+d(1-v)-np <= q.
```
For d=1/2, C0=phi q, B>=0. For d>=1, (2) gives C0>=phi q and B>=-phi p. In either case
```
Delta >= A x^2+phi(q-px)
       >= (1-phi)(1-np)^2+phi q^2 >= (1-np)^2.
```
Thus the total available gap W Delta/t of this pair is at least (1-np)^2 times the sum of its cardinality-one member masses divided by t, with no double counting (even if both members have that cardinality). Summing over the n-1 remaining cardinality-one configurations supplies at least (n-1)w_1(1-np)^2/t. The exceptional gap is -(n-1)p W e/t=-(n-1)w_1 e/t, strictly smaller in magnitude by (3).

All remaining fibres have nonnegative gaps by Section 3 and the singleton budget. Therefore -t H'' is strictly positive in this compensation case. In the case with no negative exceptional gap, strictness follows either from a singleton or from any pair with distinct cardinalities other than (0,1); such a pair exists if all fibres are paired, since the unique full configuration has count n>=2. For n=1 the constant map has entropy zero and the nonconstant map binary entropy.

For p>1/2 apply the same proof to the partition obtained by complementing all input bits. (The arbitrary function need not itself have complement symmetry.) Continuity of H'' at fair and of entropy at both endpoints establishes the claimed all-bias and strict concavity.

## 5. Sharpness: explicit size-three partitions

For n=3 take one pair {000,111}, a triple with cardinalities (1,1,2), and the remaining triple with cardinalities (1,2,2). All 8 configurations are used exactly once. Their masses are 1-3t, t(2-p), t(1+p); direct differentiation at p=1/2 gives
```
H''=6 log(3/2)-1/3 >0.
```
This is even complement-equivariant (choose the second triple to be the complement of the first).

A stronger example preserves singleton extreme configurations. For n=5, take singleton empty and full configurations; pair each cardinality-one configuration with its complement (five (1,4) pairs); choose one (2,3) complementary pair; use the remaining 9 configurations of count two and their 9 complements in three triples of types (2,2,3) together with their three complementary triples of types (2,3,3). To construct them, split the 9 remaining count-two configurations into 3 groups of 3; in each group use two of its count-two configurations and the complement of the third in a triple, and its complement in the other triple. This is a fixed deterministic partition, complement-equivariant, maximum fibre size three. At fair bits, for signed count M=2j-n, the exact curvature identity is
```
-t H''=E(E[M|F]^2)-E[(n-M^2)log |F^{-1}(F(B))|].
```
This follows from the budget derivation above for arbitrary fibre size (at fair, ell=log m and t=1/4). Singleton contribution to the first term is 25/16, pair means are zero, and triple means are +/-1/3 contributing 1/16. Pair contribution to the second term is -log2, and triple contribution (9/4)log3. Hence
```
-t H''=13/8+log2-(9/4)log3 <0,
H''=9log3-4log2-13/2>0.
```
For example log2<7/10 and log3>109/100 by the atanh series already prove strictness. This partition cannot be a positive weighted-sum partition: the five singleton-cardinality/complement collisions would force every weight to be half the total, impossible for five positive weights. Thus fibre cardinality alone ceases to control the common-bias curvature already at three, even with the two extreme fibres fixed and complement symmetry.

## 6. Scope and novelty status

A19's [weighted double-fibre result](sparse-collision-concavity-agent19.md) used the disjoint pair occurrence cylinders of subset-sum relations. The theorem here completely removes that assumption and covers arbitrary deterministic two-fibre maps, including merging either extreme. Section 5 shows the sharp limit of such a generalization. A scoped public search on 13 Dec 2026 for Bernoulli entropy concavity arbitrary Boolean partition and two-element fibres located MO 514729 (which distinguishes arbitrary stochastic maps from weighted sums) and the Shepp–Olkin binomial theorem, not this arbitrary deterministic two-fibre theorem. This is only preliminary priority evidence; independent review and comprehensive novelty clearance pending. The unrestricted weighted entropy conjecture and weighted inhomogeneous triple fibres remain open. No original-solution count increment.
