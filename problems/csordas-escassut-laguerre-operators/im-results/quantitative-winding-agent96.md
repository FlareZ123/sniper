# Quantitative winding bounds for higher-growth inputs

Agent 96, 2026-12-12. **New author-level necessary growth condition for strict Laguerre outputs, and detection beyond finite exponential type.** This extends [bounded translation hull winding](winding-hulls-agent96.md) to unbounded logarithmic slopes and to positive Gaussian factors. It gives a quantitative nonreal-zero counting obstruction for every input in the literal S(A) class, conditional only on a finite-defect endpoint in that class. For positive-curvature symbols the endpoint is supplied by the independently verified A82 contraction theorem.

## 1. Main theorem

Let f∈S(A) be nonzero real, P be nonzero real LP with zero Gaussian coefficient, P(0)≠0, and let F_mu=P(mu D)f. Assume there is M>0 such that F_M is nonzero, belongs to some S(A') with finitely many nonreal zeros, and F_mu is nonzero with simple real zeros for every 0<mu≤M. (Strip preservation allows A'=A.) Let 1<p≤2 and 1<s<2 be exponents satisfying
\[
 |f(z)|\le C e^{C|z|^p},\qquad |P(z)|\le C e^{C|z|^s}.
\]
Such p=2 is always available for f∈S(A), and s<2 exists for every source symbol of order <2. Then for R≥2,
\[
 N_{\rm nr}(f;R):=\#\{r\in Z(f): |r|\le R,\ \Im r\ne0\}
 \le N_{\rm nr}(F_M)+C_{p,s,M,f,P,A}\bigl(1+R^{s(p-1)}(\log R)^s\bigr).
\tag{1}
\]
All counts use multiplicity. No bounded local density, zero spacing, finite exponential type, or tail-height condition is required.

In particular, for P of order sigma<2 and positive logarithmic curvature m(P)>0, and any f∈S(A) of order rho≤2, the strict source antecedent implies
\[
 \limsup_{R\to\infty}
 \frac{\log(1+N_{\rm nr}(f;R))}{\log R}
 \le \sigma\,\max(\rho-1,0).
\tag{2}
\]
Here positive curvature forces sigma≥1: if P had order<1, it would have minimal exponential type, and [bounded hull theorem B](winding-hulls-agent96.md) gives real zero-free centers with reciprocal-square mass tending to zero, contradicting m(P)>0. Apply (1) with p decreasing to max(1,rho) (p=2 for rho=2) and s decreasing to sigma. Therefore every input whose nonreal zero counting exponent exceeds the right side is detected. For example, an order 1.6 input with nonreal exponent 1.3 is detected by every positive-curvature symbol of order at most 1.8, since 1.8(1.6−1)=1.08. All infinite-defect inputs of order<2 whose nonreal exponent equals rho>0 are covered because sigma(rho−1)<rho when rho∈(1,2), sigma<2, and the bound is 0 for rho≤1. For order-two S(A) inputs, the nonreal exponent must be ≤sigma; this includes positive Gaussian factors. For rho=1 infinite type, strictness forces subpolynomial nonreal count, not necessarily finite. The finite-exponential-type conclusion in the preceding theorem is stronger.

The source is Csordas–Escassut OP3.3, Ann. Math. Blaise Pascal 12 (2005), p.336. At positive curvature take M with M²m/3>A² and apply A82's [verified square-width contraction](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact blob 39f1009114e5339ac576123ed208997d7ac34b9c; F_M is LP or zero, and strictness excludes zero. No new original problem count; cases not ruled out by (1)/(2), the earlier bounded-hull theorem, and the thin-defect theorem remain open.

## 2. Growth and good sides for the input and endpoint

First F_M has the same p-growth upper bound as f. If P(t)=sum a_n t^n, Cauchy's estimate with radius proportional to n^(1/s) gives |a_n|≤C (C_1 n^(-1/s))^n for n≥1. Cauchy's derivative estimate for f, on radius proportional to n^(1/p), gives
\[
 |f^{(n)}(z)|\le C' e^{C'|z|^p}(C_2 n^{1-1/p})^n.
\]
Use n!≤n^n and |z+w|^p≤2^{p-1}(|z|^p+|w|^p). Since 1/p+1/s>1 (p≤2,s<2), the operator series is absolutely summable with bound C'' exp(C''|z|^p), uniformly for bounded complex mu. The same calculus justifies jointly entire F_mu and local convergence to P(0)f at mu=0.

For both functions h=f,F_M, write their S(A) canonical products with real linear exponent and nonpositive Gaussian exponent -gamma_h z². Both have root counts n_h(R)=O(R^p) by Jensen (including origin multiplicity). If p<2, gamma_h=0: on iR above the strip, for |r|≤2R the factors |1-iR/r|≥1/4 for R large, their real linear corrections cancel in conjugation-symmetric groups, and the tail log modulus is bounded below by -C R² sum_{|r|>2R}|r|^-2≥-O(R^p) by dyadic summation. Thus log|h(iR)|≥gamma_h R²−O(R^p), which forces gamma_h=0. At p=2 the Gaussian term is allowed.

For p<2, dyadic root counts give
\[
 \sum_{|r|>4R}|r|^{-2}=O(R^{p-2});
\]
for p=2 the same sum is uniformly bounded by reciprocal-square summability. In both cases
\[
 \sum_{0<|r|\le4R}|r|^{-1}=O(R^{p-1})\qquad(p>1)
\]
by summing dyadic shells, with the finite head of small roots absorbed into the constant. These estimates apply to the endpoint as well as the input.

Fix Y>max(sqrt(2) A,A+1). For each large R, select centers l_R∈[-2R,-R] and r_R∈[R,2R] simultaneously good for f and F_M as follows. In either interval delete all neighborhoods of radius delta_R=c R^(1-p) about real projections of near roots |r|≤4R of either function, with c>0 sufficiently small. Their combined measure is ≤R/4 since the total indexed near count is O(R^p). On the remaining set the integral of each reciprocal projection-distance |x-Re r|^-1 is O(log R), since the distance is at least delta_R and at most 6R. The combined sum of all near such terms has integral O(R^p log R). Markov therefore gives, at some remaining point x,
\[
 \sum_{\substack{r\in Z(f)\sqcup Z(F_M)\\ |r|\le4R}}
          |x-\Re r|^{-1}\le K_R,\qquad K_R=C(1+R^{p-1}\log R)
\tag{3}
\]
with C fixed large enough. Exterior roots have projections outside these intervals for R large because the strip height is bounded. The selected vertical sides are zero-free for both f and F_M.

For h=f or F_M, the near log-derivative terms at x+iy, |y|≤Y, are bounded by (3), the near canonical corrections by O(R^{p-1}), and the exterior canonical combined terms
\[
 \sum_{|r|>4R}\frac{x+iy}{r(x+iy-r)}
\]
by O(R sum_tail |r|^-2)=O(R^{p-1}). The linear exponent is fixed; the Gaussian derivative is zero for p<2 and O(R) for p=2. Hence
\[
 \sup_{|y|\le Y}|h'(x+iy)/h(x+iy)|\le C K_R .
\tag{4}
\]
The net arguments of f and F_M on both selected vertical z-sides have absolute changes O(K_R).

## 3. Operator growth on the selected sides

The key is a linear-plus-uniform-quadratic bound, rather than a quadratic-type bound growing like the square of local root density. At either selected x let q_x(z)=f(x+z)/f(x). The exact translated canonical product is
\[
 q_x(z)=e^{(f'/f)(x)z-\gamma_f z^2}
       \prod_{r\in Z(f)} E_1(z/(r-x)).
\]
For near roots use |E_1(w)|≤(1+|w|)exp(|w|)≤exp(2|w|) and (3). For far roots, |r-x|≥|r|/2, use |E_1(w)|≤exp(|w|²/2) and the uniform reciprocal-square tail bound. Together with (4),
\[
 |q_x(z)|\le \exp(B_R |z|+C_0 |z|^2),\qquad B_R=C_1 K_R ,
\tag{5}
\]
where C_0 is independent of R (and may include gamma_f).

For every fixed D,T<∞ we prove the uniform side-family bound
\[
 \log\sup_{|\mu|\le T,\ |z|\le D}
       |F_\mu(x+z)/f(x)|\le C_{D,T}(1+B_R^s).
\tag{6}
\]
Indeed use the coefficient estimate |a_n|≤C(C_2 n^(-1/s))^n. For n≥1 apply Cauchy's derivative estimate to q_x at |z|≤D on radius
\[
 t_n=n/(B_R+\sqrt{2C_0 n}+1).
\]
Since B_R t_n≤n and 2C_0 t_n²≤n, (5) and n!≤n^n give
\[
 |q_x^{(n)}(z)|\le e^{B_R D+2C_0 D^2}
        [e^2(B_R+\sqrt{2C_0 n}+1)]^n.
\]
Multiplying by the symbol coefficients and |mu|^n and using (u+v)^n≤2^n(u^n+v^n), it remains to bound
\[
 \sum_{n\ge1}\left(C(B_R+1)n^{-1/s}\right)^n
 +\sum_{n\ge1}\left(C n^{1/2-1/s}\right)^n .
\]
The second sum is a fixed finite constant since s<2. For a=C(B_R+1)≥1, the first sum is ≤exp(O(a^s)): for n≥(2a)^s each term ≤2^-n; for smaller n, maximize n log a-(n/s)log n over positive real n, obtaining a^s/(e s), and there are at most O(a^s) such terms. The zeroth term is harmless. Since s>1, the outer factor exp(B_R D) is absorbed. This proves (6).

## 4. Uniform nonzero Jensen anchors at mu=0

The real component u_x(mu)=F_mu(x)/f(x) is entire in mu and u_x(0)=P(0)≠0. With (6) on a complex parameter disk of radius 2M+2, Jensen's formula bounds the count of zeros of u_x on [0,M] by O(1+B_R^s). The bound is uniform at our selected x and also covers real multiple parameter zeros; no assertion of hyperbolicity in mu is made.

For the high-line component we need a lower bound at mu=0. Here the exact strip structure gives a useful new elementary inequality:
\[
 |f(x+iY)|\ge |f(x)|\qquad(x\in\mathbb R,\ Y\ge\sqrt2 A).
\tag{7}
\]
To see this, each real-root factor increases in modulus; the Gaussian ratio contributes exp(gamma_f Y²)≥1, and all linear canonical corrections in conjugate groups are real so have modulus one in the ratio. For a pair u±iv, |v|≤A, writing d=x−u, its squared modulus numerator at x+iY minus the squared modulus at x equals
\[
 [d^2+(Y-v)^2][d^2+(Y+v)^2]-(d^2+v^2)^2
   =Y^2(2d^2+Y^2-2v^2)\ge0 .
\tag{8}
\]
Pass through finite products and then their canonical limit; if f(x)=0 the inequality is automatic. This proves (7).

Put v_x(mu)=F_mu(x+iY)/f(x). At mu=0, |v_x(0)|≥|P(0)| by (7). Choose a fixed angle theta_x (depending on this x only) making exp(-i theta_x)v_x(0) positive real, and define the entire real-component extension
\[
 c_x(\mu)=\tfrac12\bigl(e^{-i\theta_x}v_x(\mu)
                +e^{i\theta_x}\overline{v_x(\bar\mu)}\bigr).
\]
On real mu it is Re(exp(-i theta_x)v_x(mu)). Its value at 0 is ≥|P(0)|, and it obeys the same upper bound (6) on the conjugation-invariant parameter disk (choose D≥Y). Jensen again bounds its zeros on [0,M] by O(1+B_R^s).

As in [bounded winding §2–3](winding-hulls-agent96.md), a nonvanishing continuous plane curve with at most k zeros of one real component has net argument change bounded by (k+2)pi. Therefore, for any 0<mu_0<M, the argument changes on the two parameter sides x=l_R,r_R of W(x,mu)=F_mu(x)+i F_mu'(x), and on the upper-line parameter sides of F_mu(x+iY), are all O(1+B_R^s). The former curves are nonvanishing by the hypotheses; the latter are nonvanishing by strip preservation. The constants are independent of mu_0. The rotations and real nonzero normalizations are constant in mu, so do not affect these argument changes.

## 5. Counting transfer at a small input parameter and the fixed endpoint

For each R choose mu_0>0 sufficiently small (it may depend on R). On the two selected vertical z-sides, f is zero-free. Local uniform convergence F_mu→P(0)f permits mu_0 such that the ratio F_mu0/(P(0)f) lies in |w−1|<1/2 all along both sides, so their vertical argument changes are those of f up to a bounded error. At M their argument changes are already O(K_R) by (4). Both endpoint rectangles are boundary-zero-free, using strip preservation on the high lines. Also choose mu_0 small enough that every nonreal root of f in this rectangle, with multiplicity, persists in disjoint small off-real disks contained in the rectangle, by Rouché. This is a finite collection for each R. No uniformity of mu_0 in R is required.

The winding comparison from [bounded hull theorem §3](winding-hulls-agent96.md) now applies quantitatively. Let R_R(mu), T_R(mu) be real and total counts in (l_R,r_R)×[-Y,Y] at the endpoint parameters. For W, the (x,mu)-rectangle is zero-free, so the two parameter-side argument bounds compare its horizontal changes. Every real zero of F_mu is simple, giving clockwise crossing of the imaginary axis of W; hence the real counts differ by O(1+B_R^s), including bounded endpoint errors. For F_mu(x+iY) the same nonvanishing parameter rectangle compares its upper-line horizontal argument changes by O(1+B_R^s). The argument principle at mu_0 and M relates total counts to minus twice those upper-line changes, by conjugation; vertical z-side variations are O(K_R). Thus
\[
 \left|(T_R(\mu_0)-R_R(\mu_0))-(T_R(M)-R_R(M))\right|
 \le C(1+B_R^s).
\]
The endpoint nonreal count is at most N_nr(F_M). All nonreal input roots in |z|≤R lie inside the selected rectangle for large R (if a root lies at an extreme boundary, choose l_R,r_R strictly inside their test intervals; the selection set has positive measure). Their persistence at mu_0 bounds their count by T_R(mu_0)-R_R(mu_0). Substitution of B_R=O(1+R^(p-1)log R) proves (1).

This argument does not assert that individual bad roots cannot escape. Instead it bounds the possible escape flux by analytic parameter complexity on judiciously chosen sides. The high-line modulus inequality supplies a uniform nonzero Jensen anchor even if the slopes diverge, and avoids the need for a bounded translation hull. Higher growth with sufficiently sparse nonreal roots is not excluded by (1); a new mechanism is needed there.

## 6. Formal checks and status

[QuantitativeWinding96.lean](QuantitativeWinding96.lean), exact blob 00da9c687ccd273f292c65807398d918be6dd621, local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Six axiom reports, all standard propext, Classical.choice, Quot.sound: exact pair identity (8), its high-line sign, square and finite-product nonnegativity, arbitrary finite-list product comparison, and far-distance bound. The previous [WindingHull96.lean](WindingHull96.lean) checks the finite count-transfer algebra. Complex analysis, Jensen, canonical growth and winding are proved in prose, not kernel formalized.

This is a new quantitative extension of the bounded-hull and A44 winding methods, not a complete solution of original OP3.3. Independent mathematical review and scoped external priority remain pending. A50's full LP* and A96's thin/finite-type results remain valid in their respective scopes. At positive curvature the remaining higher-growth frontier can now be restricted to nonreal counting exponent at most sigma max(rho−1,0) and positive asymptotic height, with no bounded translation hulls. At m=0 a finite-defect endpoint itself remains a separate obligation.
