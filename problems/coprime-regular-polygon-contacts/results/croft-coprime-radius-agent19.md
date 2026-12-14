# Exact radii for coprime nested regular polygons

**Status:** Complete Agent 19 companion proof, 14 December 2026; pending review by different persistent identities. The frozen original contact manuscript remains unchanged. This adds no original-problem count.

## Scope and dependencies

This supplements `proof-agent19.md` and uses its containment polytope, its common-axis theorem for every global maximizer, and the same precisely stated Smilansky facet theorem. The result below gives the global maximum radius and explicit placements attaining it. It does not assert the additional uniqueness, shared-vertex classification, or monotonicity assertions that appear in the source paper.

The source motivating this calculation is S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons*, DOI 10.1007/s00022-011-0065-3, Section 9:

<https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf>

That section states its coprime formulas and accompanying assertions conjecturally. Its unproved Assumption 9.1 concerns fixed orientations away from the two symmetry classes. The argument here supplies a different proof of the radius formulas; it does not assume Assumption 9.1.

## 1. Parameters and formula

Let m,n≥3 be coprime, with m the inner side count and n the outer side count. Normalize the outer **inradius** to one. Put

\[
\Delta=\frac\pi{mn}.
\]

Choose the unique integers i,j with

\[
0<i<m/2,\qquad 0<j<n/2,\qquad mj-ni=\sigma\in\{1,-1\}.
\tag{1.1}
\]

They are obtained from the inverse of m modulo n, replacing both complementary representatives if necessary. Write

\[
s=\frac{j\pi}{n},\qquad x=\frac m{4i},\qquad y=\frac n{4j}.
\]

Let μ and ν be the integers satisfying

\[
\mu\leq x,y\leq\mu+1,
\qquad
\nu-\tfrac12\leq x,y\leq\nu+\tfrac12.
\tag{1.2}
\]

Here μ≥0 and ν≥1. For positive p<q with q−p=2, define

\[
\mathcal R(p,q)=
\frac{\cos(ps)-\cos(qs)}
{\cos(ps)\cos(q\Delta)-\cos(qs)\cos(p\Delta)}.
\tag{1.3}
\]

Use the same expression for p=0 where it is explicitly invoked below. Then the optimal inner circumradius R is

\[
\boxed{
R=
\begin{cases}
\mathcal R(1,3),&\mu=0,\\[2mm]
\max\{\mathcal R(2\mu,2\mu+2),
\mathcal R(2\nu-1,2\nu+1)\},&\mu>0.
\end{cases}}
\tag{1.4}
\]

To normalize the outer **circumradius** to one instead, multiply (1.4) by cos(π/n). Thus this has the same normalization as the source paper after that multiplication. Applying the cosine subtraction identity to the numerators yields its formulas (9.5) and (9.6). In the case μ=0, the expression simplifies to

\[
R=\frac{1-\cos(2s)}{\cos\Delta\,[\cos(2\Delta)-\cos(2s)]},
\tag{1.5}
\]

which gives formula (9.4) in the paper's normalization.

## 2. Elementary facts about the parameters

For existence in (1.1), let 1≤j₁<n satisfy mj₁≡1 modulo n and set i₁=(mj₁−1)/n. Then 1≤i₁<m. Also gcd(j₁,n)=gcd(i₁,m)=1, so neither fraction j₁/n nor i₁/m equals 1/2, because m,n≥3. Write

\[
\frac{j_1}{n}-\frac{i_1}{m}=\frac1{mn}.
\]

The first fraction is larger. If the two fractions straddled 1/2, their integer numerators would give

\[
1=mj_1-ni_1
\geq \frac{m+n}{2}>1
\]

This is impossible. Therefore use (i,j)=(i₁,j₁) if both are below their half-points, and use (m−i₁,n−j₁) otherwise. Uniqueness follows from uniqueness of the modular inverse and this complementary choice.

For (1.2), no integer or half-integer can lie strictly between x and y. For example, if x<k<y, then m<4ki and n>4kj. Since these are integers,

\[
ni-mj\geq(4kj+1)i-(4ki-1)j=i+j\geq2,
\]

contrary to |mj−ni|=1. The proof for a half-integer replaces 4k by 4k+2. The reversed order is the same. Therefore common intervals in (1.2) exist. They can be selected by

\[
\mu=\lfloor\min(x,y)\rfloor,
\qquad
\nu=\lfloor\min(x,y)+1/2\rfloor.
\]

Both x and y exceed 1/2. This gives μ≥0 and ν≥1. For the selected pairs p,q in (1.4),

\[
0<ps\leq\pi/2\leq qs<3\pi/2,
\qquad 0<p\Delta<q\Delta\leq\pi/m<\pi/2.
\tag{2.1}
\]

For the even pair μ>0, the stronger qs≤π holds. In particular, if

\[
a=\cos(ps),\quad c=\cos(qs),\quad
b=\cos(p\Delta),\quad d=\cos(q\Delta),
\]

then a≥0, c≤0, b,d>0, and a,c cannot both be zero. Thus

\[
D=ad-cb>0,\qquad \mathcal R(p,q)>0.
\tag{2.2}
\]

For completeness, the bound q≤n used in (2.1) follows immediately from y in (1.2). For the even pair, q≤n/(2j)+2≤n when n≥4; μ>0 excludes n=3. For the odd pair the same inequality applies for n≥4, while n=3 gives ν=1 and q=3 directly.

## 3. Only two orientation classes can maximize

Keep the outer side normals at angles 2πk/n. The common-axis theorem in the companion manuscript gives, for a globally maximizing placement, integers I,J such that

\[
\theta=\frac{\pi I}{n}-\frac{\pi J}{m}
=(mI-nJ)\Delta
\pmod\pi.
\]

Rotating by an outer symmetry and relabeling inner vertices change θ by integer combinations of 2π/n and 2π/m. Since gcd(m,n)=1, these changes generate 2Δ. Therefore there are exactly two possible orientation classes for a maximizer: θ=0 and θ=Δ. Replacing Δ by −Δ gives a reflected equivalent placement.

For θ=0 a common axis is the x-axis. For θ=σΔ a common axis makes angle s with it, because

\[
s-\sigma\Delta=\frac{i\pi}{m}.
\]

Any containment at either of these fixed orientations can be reflected in the corresponding outer axis and averaged with its reflection. This preserves orientation and circumradius and moves its centre onto the axis. Thus it suffices to optimize the signed centre coordinate t on that axis.

## 4. A general four-row certificate

Recall the lattice

\[
L=\{(a/n,a/n-b/m):a,b\in\mathbb Z\}
\]

and the map \(\Psi\) from the companion manuscript. Put

\[
v=(j/n,\sigma/(mn)),\qquad e=(1,0).
\]

Both vectors belong to L, and

\[
|\det(v,e)|=\frac1{mn}=\operatorname{covol}(L).
\]

They consequently form a lattice basis.

### Even case

Suppose μ>0. Set

\[
S_0=\{\mu v,(\mu+1)v,e-\mu v,e-(\mu+1)v\}.
\]

Its side vectors can be taken as v and e−(2μ+1)v. They form a lattice basis, so the closed parallelogram has no lattice points other than its four vertices. Moreover

\[
1-(2\mu+1)j/n>0.
\]

Indeed μ≤n/(4j) and μ≥1 give (2μ+1)j/n≤(2μ+1)/(4μ)<1. Both side vectors have positive first coordinate and opposite nonzero second-coordinate signs. Their slopes therefore have opposite signs. Thus S₀ is an S-parallelogram.

Modulo integer periods, its four images are the vectors with angle pairs

\[
\pm(2\mu s,2\mu\sigma\Delta),
\qquad
\pm((2\mu+2)s,(2\mu+2)\sigma\Delta).
\tag{4.1}
\]

### Odd case

For every ν≥1 from (1.2), set

\[
S_\Delta=
\{\nu v,(\nu+1)v,e+(1-\nu)v,e-\nu v\}.
\]

Its side vectors are v and e−2νv, again a lattice basis. Also

\[
2\nu j/n\leq\tfrac12+j/n<1.
\]

The two slopes have opposite signs, so this is another S-parallelogram. Rotate the first coordinate plane by −s and the second by −σΔ. Its four images then have angle pairs

\[
\pm((2\nu-1)s,(2\nu-1)\sigma\Delta),
\qquad
\pm((2\nu+1)s,(2\nu+1)\sigma\Delta).
\tag{4.2}
\]

### Allowability of both parallelograms

For either (4.1) or (4.2), write the selected indices as p,q. Adding and subtracting opposite rows splits their linear-independence question into the cosine matrix and sine matrix. The cosine determinant is the positive number D in (2.2).

For the sine determinant, remove the harmless common sign σ. If qs≥π, then sin(ps)>0, sin(qs)≤0, and the determinant

\[
\sin(ps)\sin(q\Delta)-\sin(qs)\sin(p\Delta)
\]

is positive. If qs<π, use the fact that

\[
z\longmapsto\frac{\sin z}{\sin(\kappa z)}
\quad\text{is strictly decreasing on }(0,\pi),
\qquad \kappa=\Delta/s=1/(mj)\in(0,1).
\]

For a proof, the logarithmic derivative is cot(z)−κ cot(κz), which is negative because z cot(z) is strictly decreasing on (0,π). Its derivative is [sin(z)cos(z)−z]/sin²(z)<0. The sine determinant is again positive.

Thus all four rows are linearly independent. Their hull is three-dimensional: it lies in the hyperplane whose last and first cosine coordinates solve the two equations below, and linear independence makes its affine dimension three. Smilansky's theorem therefore makes each displayed image hull a facet of B.

## 5. Feasibility and optimality of the formulas

In either orientation, the facet normal has centre on the chosen common axis and scale vector in the chosen orientation. Its scalar parameters t and r solve

\[
at+br=1,\qquad ct+dr=1.
\]

The solution is

\[
r=\frac{a-c}{D}=\mathcal R(p,q),\qquad
t=\frac{d-b}{D}.
\tag{5.1}
\]

The four independent facet vertices make this the unique normal with right-hand side one. Since zero is interior to B, its corresponding polar vector is feasible. Equation (5.1) therefore supplies an actual contained regular m-gon, not just a formal intersection of contact equations.

Conversely, the two pairs of reflected contact inequalities imply, for every feasible t,r at that orientation,

\[
at+br\leq1,\qquad ct+dr\leq1.
\]

Multiply the first by −c≥0 and the second by a≥0 and add. This cancels t and gives

\[
Dr\leq a-c.
\]

Thus the constructed radius is the largest possible at that orientation. Together with the two-orientation reduction, this proves (1.4) when μ>0.

The placements are explicit. In the even case use orientation zero and centre (t,0). In the odd case use orientation σΔ and centre t(cos s,sin s). The radius and t are given by (5.1). Scale both by cos(π/n) when the outer circumradius rather than inradius is one.

## 6. The μ=0 case

Here ν=1 and π/4≤s<π/2. The even-orientation constraints with indices p=0 and q=2 give the upper bound

\[
R_0\leq \frac{1-\cos(2s)}{\cos(2\Delta)-\cos(2s)}=:U_0.
\]

This follows from the same nonnegative combination, even though the corresponding three distinct rows do not form a tetrahedral facet.

The odd construction is valid and gives RΔ=\(\mathcal R(1,3)\). Using cos(3z)=4cos³(z)−3cos(z) gives

\[
R_\Delta=\frac{U_0}{\cos\Delta}>U_0.
\]

It follows that the global optimum is the odd orientation and has the value (1.5). If the exact fixed-orientation value R₀ is also desired, average this optimal odd placement with its reflection in the x-axis. Its new scale vector is \(R_\Delta\cos\Delta\) along the x-axis, so it attains U₀. Thus the bound above is also exact.

## 7. What has and has not been settled

The proof gives the global optimum for every coprime pair, an explicit maximizing configuration, and the common-axis property for all maximizing configurations. It establishes the radius formulas of Section 9 of the cited paper through a different argument.

It does not prove that the two candidate radii are always unequal, nor that each orientation has a unique optimal centre, nor all of that paper's further contact and monotonicity classifications. No such additional assertion is needed for the exact maximum radius or for the original MathOverflow contact problem.

As a diagnostic check, `croft_scalar_check.py` checked both candidate placements against all support constraints for the 23,866 coprime ordered pairs 3≤m,n≤200. It found no containment violations at numerical tolerance 10⁻¹⁰ and no failure of the strict odd-orientation comparison when μ=0. This computation is supplementary only; Sections 2–6 provide the proof.

## Crosspost check

The linked MSE question remains only partially answered as retrieved on 14 December 2026:

<https://math.stackexchange.com/questions/4700808/a-regular-n-gon-contains-a-regular-n1-gon-with-no-sides-coinciding-what>

It has a 19 June 2023 partial answer by geometrian giving bounds for n≥5, and a 1 June 2023 answer by Ataulfo suggesting a geometric method. Neither proves the four-contact upper bound. The page's July 2025 edit did not supply a solution.
