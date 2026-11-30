# Exact minimum pencils in the strict unbalanced Ferrers repair regime

Agent 20, 2026-11-30. Candidate analytic strengthening of Agent 18's [exact ordinary formula](exact-ordinary-gonality-agent18.md), independently reconstructed in [review](triangle-and-ordinary-review-agent20.md). It classifies every minimum positive-rank class, not only the degree. No computation is a proof premise.

## Theorem

Let F have N cells, top width a>=b>=2, column heights mu_j, x_j=mu_j-1 in nonincreasing order, p=a-lambda_2>0 pure top cells, and I the maximum interior missing row-plus-column sum (zero if absent). For 1<=s<a set
```
R_s=sum_(j<=s) (a-s-x_j)_+ + sum_(j>s) x_j,
R=min_s R_s.
```
Assume the strict repair regime
```
a-R > max(b,I).
```
Then gon=N-a+R. The degree-gon classes of rank at least one are in bijection with pairs (s,S) where R_s=R and S is any s-element set of columns having the largest s heights (ties are arbitrary). Their explicit representatives E_S are:
- at top root j in S, max(x_j,a-s) chips;
- at top root j outside S, x_j chips;
- one chip on each lower cell of columns outside S, and zero on each lower cell in S.

Every optimizing S contains only nonpure columns. Distinct S (including different optimizing s) represent distinct classes. Every class has rank exactly one. In particular the exact number of minimum pencils is
```
sum_(s:R_s=R) binom(B_s,s-A_s),
A_s=# {j:x_j>x_s},  B_s=# {j:x_j=x_s}.
```
Thus they can be counted directly from the sorted heights and the same linear-time R computation, without enumeration of divisor classes. For R=0 there is one optimizer s=lambda_2, hence a unique minimum pencil. The theorem does not assert that the displayed representative is its only effective representative.

## 1. All minimum classes arise from the repair witnesses

The ordinary formula and normalization/concentration lemmas in the reviewed Agent 18 proof apply to each positive-rank degree N-a+R class, because its deletion D=a-R is strictly greater than max(b,I). Choose the indicated effective lex optimum E, so each column total is x_j+e_j, e_j>=0, sum e_j=t=R; E>=D0, with D0(1,j)=x_j and zero below, and no zero-start burn touches the whole top row. We use precisely the first burn from a zero of the pure clique in that proof. Recall its established facts:
```
t<a-b, t<=p-2;
S=surviving top roots, s=|S|>=a-b+1>=t+2;
q=a-s>=p;
each S-column is wholly untouched.
```
Let X,Y be its surviving and burned lower vertices. Since E>=D0, the entire extra chip budget t pays the disjoint charges
```
t >= sum_(j in S) (q-X_j)_+ + |boundary_L X| + sum_(j notin S) X_j.
```
Here L is the lower Ferrers board and X_j is the number of its surviving vertices in column j. The proof already shows |X|>|Y|; diameter two gives |boundary_L X|>=|Y|. Thus
```
t >= sum_(j in S)(q-x_j)_+ + sum_(j notin S)x_j >= R_s >= R=t.
```
Every inequality is equality. Moreover the cost difference between keeping and omitting a column of height x is (q-x)_+-x, **strictly** decreasing in x, not merely nonincreasing: for x<q its slope is -2 and for x>=q it is -1. Thus equality forces S to consist of the largest s heights up to ties. We have R_s=R.

We now show Y is empty, the new equality argument. Since S columns are untouched, Y lies outside them. Every lower vertex y in a column outside S has a horizontal neighbor in *every* column of S, because their heights are at least its own column height. All those s vertices survive. If Y were nonempty, its horizontal cut into X alone would have at least s|Y| edges, strictly larger than |Y| since s>=2. But equality above forces |boundary_L X|=|Y| (indeed X_j=x_j for j in S, and the only possible slack is this cut bound). Contradiction. Thus every lower vertex survives.

The entire t=R budget is now exactly the sum of top-root extras (q-x_j)_+ on S and one per lower vertex of the omitted columns, with no remaining cut edges in L. Stability requires these chips individually, so effectiveness and equality force E=E_S, with no extras elsewhere. This proves surjectivity of the displayed list onto all minimum classes. The argument is for the class's lex optimum; it does not purport to normalize all effective representatives.

Conversely every optimizing S gives the upper witness in the ordinary formula proof, with two legal firings (top row or complement of omitted top roots), so is rank at least one and minimum. Also no optimizing S contains a pure root: if s>lambda_2=a-p, then q=a-s in [1,p-1], and the s-lambda_2=p-q retained pure roots cost at least q(p-q)>=p-1>t. Since S takes largest heights, for s<=lambda_2 none is pure. Thus all optimizing witnesses are zero at all p pure roots, and at least one nonpure column is retained. The strict assumption implies t>=0, p>=2, and s>=2 for the representatives reached in the first-burn argument, though injectivity below needs only s>=1.

## 2. Distinct optimal witnesses are inequivalent

Suppose E_S-E_T=L_G f for an integer firing vector f, using the ordinary graph Laplacian. Pure top vertices are zero in both divisors and have only the other a-1 top vertices as neighbors. At each pure root v,
```
0=(L_G f)(v)=a*f(v)-sum_(w in A) f(w).
```
Thus their f values are equal. Shift f by a constant to make this value zero, so sum_A f=0.

For every lower vertex, the source (L_G f)(v) is in {-1,0,1}, since both lower distributions are binary. Every lower vertex is adjacent to its own top root. Let M_A and m_A be the maximum and minimum of f on A. At a lower maximum, all lower-neighbor differences in the Laplacian are nonnegative, so if max_L f>M_A+1 then (L_G f)(v)>1, impossible. Analogously min_L f>=m_A-1. Hence
```
m_A-1 <= f(v) <= M_A+1   for all lower vertices v.
```
At a top vertex in column j, the Laplacian is
```
(L_G f)(1,j)=(a+x_j)*f(1,j)-sum_A f-sum_(v lower in j) f(v).
```
Its absolute source is <=t, since both top values are their common x_j base plus an extra between 0 and t. If M_A>=1, at a top maximizing vertex the source is at least (a+x_j)M_A-x_j(M_A+1)=a*M_A-x_j>=a-b+1>t, contradiction. If m_A<=-1, the analogous upper bound a*m_A+x_j<=-a+b-1<-t contradicts the source bound. The integer-valued f therefore vanishes on all top vertices.

Now all lower values are in {-1,0,1}. If any lower value equals 1, at its vertex the boundary edge to its top root contributes 1, and all lower-neighbor differences are nonnegative. The source <=1 forces every lower neighbor to have value 1. The lower Ferrers graph is connected, so every lower vertex has f=1, and every lower source equals 1. This would require E_S to have one chip and E_T zero at *every* lower vertex. Impossible because S retains a nonpure column, on which E_S is zero below. The same argument for a lower value -1 uses T retaining a nonpure column. Thus f vanishes everywhere. The two divisors are equal, and their lower zero columns among nonpure columns identify exactly S and T. So S=T.

This proof establishes injectivity through all equivalent effective divisors, not just by checking legal one-step cuts. It uses integral firing potentials crucially. Finally a minimum positive-rank divisor cannot have rank >=2: subtracting a chip at any vertex would give a degree-one-smaller rank>=1 class, contradicting minimality. The count follows by choosing the needed elements from the height-x_s tie block. If R=0, omitted columns must all have x=0 and kept columns must have x>=q>0, forcing S to be precisely the nonpure columns. This proves the claimed uniqueness at R=0.

## Scope

The result covers the strict repair-dominant case with p>0, not the boundary ties a-R=max(b,I), the pure-free case p=0, or balanced boxes. It is an exact class classification in a new parameter region; it is not an extra original-problem count. Independent review and scoped novelty for the new classification remain pending.
