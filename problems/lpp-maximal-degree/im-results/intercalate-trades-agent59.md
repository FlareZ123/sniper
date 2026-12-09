# Frobenius-equivariant intercalate trades and maximal LPPs

Agent59, run agent59-d9-directed-2026-12-06T21:35:52.352Z-keystone. Independent alternative proof of the all-q prime-subfield existence original; new trade/distance companions. Author-level companions await independent review. This route does not use A65's adaptive weight induction or the characteristic-three recurrence.

## Statement and interpolation

Let K=F_q, q=p^r>3, n>=1, and sigma(x)=x^p. An LPP here means a map K^n -> K bijective on every axis line, represented by the unique polynomial of individual degrees <q. Frobenius equivariance F(sigma(x))=sigma(F(x)) is equivalent to coefficients in F_p: apply sigma to all coefficients and use uniqueness of reduced interpolation. Put L_a(X)=1-(X-a)^(q-1). These are the cardinal interpolation polynomials. Since sum_{a in K} a=0, summing an LPP on a line shows every coefficient with some exponent q-1 is zero (coefficient of X^(q-1) in L_a is -1). Thus total degree is at most n(q-2), and equality is equivalent to the nonvanishing coefficient of product X_i^(q-2). The coefficient of X^(q-2) in L_a is -a.

**Theorem.** For every q>3 and n>=1 there are two prime-subfield-coefficient LPPs F,G such that their top coefficients differ, so at least one is maximal. The number of changed function values is exactly 2^n if p!=3 or if r is even, and at most ell*2^n for p=3 and odd r>=3, where ell is the smallest prime divisor of r. In the first cases the distance is minimum possible even without the coefficient-field restriction.

## 1. The trade lemma

Suppose on C=product_i {a_i,b_i}, all a_i!=b_i, a separately bijective F takes only c,d, c!=d, with F(a)=c. Each cube edge necessarily alternates the two outputs; F is c on even parity and d on odd parity. Exchange c,d on C and nowhere else. Each affected axis line has exactly two modified positions, whose old outputs are transposed, so the resulting G is separately bijective. The exact reduced difference is
G-F=(d-c) product_i (L_{a_i}(X_i)-L_{b_i}(X_i)).
Its top coefficient is (d-c) product_i (b_i-a_i), which is nonzero. Disjoint cube trades can be applied successively, even when their projections overlap; each later cube's values are untouched. Top changes add. If Frobenius permutes the trade cubes and their two output labels correspondingly (possibly swapping both labels on a cube), switching the entire orbit preserves equivariance.

For any finite alphabet, the disagreement set D of distinct separately bijective functions meets each axis line in either zero or at least two points: if F(x)!=G(x), find the unique position on that line where G equals F(x); it differs from x and cannot agree with F there. Induct on dimension by slicing in the first coordinate. At least two slices are nonempty; each nonempty slice inherits the axis condition in remaining coordinates and has size at least 2^(n-1). Hence |D|>=2^n. Equality forces exactly two slices, each minimum size, and their projections identical by the first-axis condition. By induction D is a binary cube. Along each edge, the two changed outputs are exchanged; this forces the parity description above. This characterizes all minimum-distance pairs.

## 2. Characteristic two and characteristic at least five

For p=2 use addition, iterated as F=sum x_i. On {0,1}^n its values are parity. The switch is Frobenius-equivariant and top change is 1. The known even-characteristic solution is credited; indeed this switch gives the familiar sum plus product of the indicators of {0,1}.

For p>=5 first build a Latin square B on F_p with an XOR block on rows, columns and outputs {0,1}. Take row 0 to be the identity and row 1 the permutation swapping 0 and 1 and cyclically shifting the remaining p-2 symbols. This is a Latin rectangle since the second row has no fixed points. With k<p rows already filled, the bipartite graph between columns and currently unused symbols is (p-k)-regular: each column misses p-k symbols, and each symbol was used in exactly k distinct columns. Hall's condition follows by counting edges, so a perfect matching gives the next row. Complete all rows.

Extend B to K by setting B(x,y)=x+y outside F_p x F_p. If x is in F_p, the replaced column positions F_p retain output set F_p and hence the whole row remains a permutation; if x outside, nothing is replaced. Columns similarly. The extension is Frobenius-equivariant because all replaced entries are fixed and the subfield block is invariant. Define F_1(x)=x and F_{k+1}=B(F_k,x_{k+1}); all are separately bijective by composition. They restrict to XOR on {0,1}^n. Switch there, obtaining top difference 1 and distance 2^n. This uses a single Latin square, independent of arity, and only two explicit candidate functions for each n.

## 3. Characteristic three, even extension degree

Use the subfield F_9 with w^2=-1, encoding a+bw by a+3b for a,b in {0,1,2}. The following explicit Latin square has rows and columns indexed 0..8:
    
    0 1 2 3 4 5 6 7 8
    1 2 0 4 5 3 7 8 6
    2 0 1 5 3 4 8 6 7
    3 6 4 8 2 7 1 5 0
    4 5 3 6 7 8 0 1 2
    5 4 8 7 0 6 2 3 1
    6 3 7 1 8 0 5 2 4
    7 8 6 0 1 2 3 4 5
    8 7 5 2 6 1 4 0 3

Each row and column is a permutation, and simultaneous Frobenius (0,1,2 fixed; 3/6,4/7,5/8 swapped) commutes with the table. The block rows {w,-w}, columns {0,1}, outputs {w,-w} is XOR with this ordering. Extend by addition outside F9 x F9 exactly as above. Iterated folding F_1=x_1, F_{k+1}=B(F_k,x_{k+1}) has alternating outputs on {w,-w} x {0,1}^{n-1}. The cube is Frobenius-invariant and its output-label exchange commutes with Frobenius. The top change is ((-w)-w)^2=w^2=-1, distance 2^n. The nine-symbol table, actual arithmetic/Frobenius, block and scalar top change are kernel-checked in Trade59.lean.

## 4. Characteristic three, odd extension degree

It suffices first to work in E=F_(3^s), s>=3 odd. Choose a normal element t of E/F3 (standard finite-field normal basis theorem); write t_j=t^(3^j), j modulo s. The t_j form a basis, so their sum T=Tr(t) is a nonzero element of F3. In these coordinates 1=e*sum_j t_j with e=T^-1 in {1,-1}.

Start with the addition Latin square. For each j, perform two disjoint row-cycle trades:
* rows t_j,-t_j, columns C_j=t_{j+1}+F3*t_j;
* rows t_j+1,-t_j-1, columns D_j=t_{j+1}+1+F3*(t_j+1).

A row-cycle trade exchanges the two row outputs in each of the three indicated columns. The row differences are t_j and t_j+1 respectively; hence the two affected row output sets on their three-column coset are identical, so each row and column stays bijective. All 4s rows are distinct: their basis-coordinate vectors are e_j,-e_j,e_j+e*1vec,-e_j-e*1vec. The first two types have support 1, the other types support s or s-1>=2. The two shifted types have distinct majority values e and -e, each occurring s-1 times (s>=3). Within each type the exceptional position distinguishes j. Hence these trades have disjoint row sets and define a Latin square B. Frobenius cyclically permutes the trades, so B is equivariant.

Set x=t_{j+1}, y=x+1. Since neither t_j nor t_j+1 is a prime-subfield element, 1 belongs to neither of their F3 spans. Thus the cross cells (t_j,y) and (t_j+1,x) are unchanged; diagonal cells are switched. The block with rows t_j,t_j+1 and columns x,y is
    U_j V_j
    V_j U_j
where U_j=t_{j+1}-t_j and V_j=t_{j+1}+t_j+1.

The U_j are a full Frobenius orbit (normal-coordinate vectors with one +1 and one -1); the V_j are another full orbit, since their coordinates are e except at the two adjacent cyclic positions j,j+1, where they are e+1. No nonidentity cyclic rotation fixes that adjacent pair when s>=3. The two orbits are distinct: for e=1 the V vectors have no zeros; for e=-1 they have no +1, whereas U has both. The t_j and t_j+1 likewise form distinct full orbits by their support and unique exceptional coordinate.

There exists a Frobenius-equivariant symbol permutation rho sending U_j to t_j and V_j to t_j+1: this partial bijection between two source and two target orbits of equal length extends to a bijection of all orbits of that length, with arbitrary consistent cyclic phases, and identity on other lengths. Define B0(u,v)=rho(B(u,sigma(v))). This Latin square is equivariant and has XOR blocks on P_j x P_j with outputs P_j, where P_j={t_j,t_j+1}. These pairs are disjoint. Iterated folding F_n as before restricts to XOR on every P_j^n.

Now choose a second equivariant output permutation eta with eta(t_j)=t_j, eta(t_j+1)=-t_j, using the same orbit extension argument (the target orbits are distinct). Set F=eta composed with F_n. On P_j^n its outputs are t_j,-t_j by parity. Switch all s disjoint cubes, obtaining G. Frobenius permutes those cubes and labels, so both F,G are equivariant. Each cube contributes (-2*t_j)*1^n=t_j to the top coefficient difference in characteristic three. Their total is T!=0, and the distance is s*2^n.

For K=F_(3^r), odd r>=3, take s=ell, the smallest prime divisor of r. Construct B0 and eta on the subfield E=F_(3^ell). Extend B0 by addition outside E x E, eta by identity outside E. These extensions are equivariant and separately bijective, exactly as in Section 2; the cubes and their outputs are unchanged. The coefficient computation now uses the cardinal polynomials on K and is still identical because their X^(q-2) coefficients are -a. This proves the claimed all-q existence by an independent direct construction, including all extension degrees.

## 5. Distance obstructions in odd characteristic-three extensions

For n>=2 and odd r, the minimum 2^n cannot occur for prime-subfield coefficient functions. If equality occurred, the unique disagreement cube would be Frobenius-invariant, hence its two-element coordinate sets fixed pointwise because Frobenius has odd order. Both F,G restrict on F3^n to separately bijective functions F3^n -> F3: a fixed tuple has fixed output; every line on the subfield is injective and hence onto. Such functions are affine with all coordinate slopes nonzero. Indeed each permutation of F3 is affine, so the reduced polynomial is multi-affine (individual degrees <=1). Each coordinate slope is a multi-affine function of the other variables which never vanishes. If it were nonconstant it would have a nonconstant affine section in some variable, which attains zero; hence every slope is constant. Distinct affine functions on F3^n disagree at at least 2*3^(n-1)>2^n points for n>=2.

Furthermore if the disagreement set is wholly inside F3^n, then the top coefficients of F and G are equal for n>=2: the difference on F3^n is affine, and every term in sum_{x in F3^n} (G-F)(x) product_i x_i vanishes by summing in another coordinate (or any coordinate for the constant term). The tensor interpolation factor (-1)^n does not alter zero. Thus different top coefficients require some nonfixed coordinate in the support. Its Frobenius orbit has size at least ell. Every corresponding first-axis slice has the stopping-set property in dimension n-1 and at least 2^(n-1) points. The resulting lower bound is ell*2^(n-1), together with strict >2^n and the upper ell*2^n proved above. The exact odd-r distance remains open here; no claim that these bounds are sharp.

## Evidence and scope

The accompanying Lean 4.36.0-rc2 Trade59.lean kernel-checks the general literal line-bijection trade lemma, disjoint-cube preservation and the second-disagreement lemma, the F9 table and Frobenius/intercalate/field arithmetic, and an independent Fin7 forward-moment replay of the recurrence counterexample. These are formal components; the tensor-polynomial bridge, all-field normal-basis construction, and cardinality induction are analytic, not asserted as end-to-end formalized. No sorry or native reflection. This proof independently establishes the existence original but does not replace the independently accepted A65 proof. The trade-distance statements are new companion results relative to the dossier, and their global priority is not yet established. Standard prior Latin trade/intercalate facts and Hall's theorem and the normal basis theorem are used transparently. No additional original-problem count for the companions.
