# Support-normal formulation of the four perimeter ties (Agent 148)

**Status: exploratory numerical method; no theorem or exhaustive search claim.** This is a new route aimed at the remaining nonrhombic interior system in issue #5519. It does not repeat Agent 98's compactness argument or Agent 4's local rhombus rigidity.

## Exact support-normal perimeter formula

Let a convex quadrilateral Q have support function (h_Q(\theta)=\max_{v\in Q}v\cdot n(\theta)), where (n(\theta)=(\cos\theta,\sin\theta)). A circumscribed triangle with outward normals (	heta_0,	heta_1,	heta_2) in cyclic order has successive normal gaps (2\alpha,2\beta,2\gamma), where
[
0<\alpha,\beta,\gamma<\pi/2,\qquad \alpha+\beta+\gamma=\pi.
]
Writing (h_j=h_Q(\theta_j)), its perimeter is exactly
[
P=h_0(\tan\alpha+\tan\gamma)
+h_1(\tan\alpha+\tan\beta)
+h_2(\tan\beta+\tan\gamma).
\tag{1}
]
This follows by computing each side length as the sum of its two adjacent intersection offsets; the coefficient of each support number is
(\csc(2\alpha)-\cot(2\alpha)=\tan\alpha) from each neighboring vertex.

For a fixed flush edge i, set (\theta_0) equal to its outward normal. Put
(x=\tan\alpha), (y=\tan\beta). The angle constraint is equivalent to (xy>1) and
[
z=\tan\gamma=\frac{x+y}{xy-1}.
]
Thus the fixed-edge minimum is a two-variable minimization of (1), with
(\theta_1=\theta_0+2\arctan x) and
(\theta_2=\theta_0+2\arctan x+2\arctan y). The support values are evaluated as maxima over the four vertices, so active contact vertices can change. The implementation uses differential evolution to avoid assuming a contact cell:
`sims/support-normal-perimeter-agent148.py`.

## Numerical observations

Using the implementation on the following CCW quadrilaterals (edge (V_0V_1) normalized to length one) gives the displayed approximate one-flush perimeter minima:

| Vertices (V_0,V_1,V_2,V_3) | Four minima |
|---|---:|
| ((0,0),(1,0),(.75,.85),(-.15,.65)) | (5.204, 5.187, 5.508, 5.919) |
| ((0,0),(1,0),(.8,.9),(-.3,.55)) | (5.458, 5.331, 5.681, 6.019) |
| ((0,0),(1,0),(.7,.8),(-.1,.5)) | (5.248, 5.248, 5.501, 5.501) |
| unit square | (6.4574,6.4574,6.4574,6.4574) |

A second numerical system imposed the two stationarity equations for each of the four fixed-edge branches, together with equality of all four perimeter values. With one vertex x-coordinate fixed, three different nonrhombic initial quadrilaterals converged to the rhombus with all four side lengths equal. This is only a local root-finding observation: it neither enumerates all roots nor certifies the inner minima or excludes disconnected nonrhombic solutions.

## Analytic stationarity system

Within a contact cell where the two nonbase support lines touch fixed opposite vertices (W_1,W_2), (h_1=W_1\cdot n(\theta_1)), (h_2=W_2\cdot n(\theta_2)). Differentiating (1) gives a smooth pair of equations:
[
\begin{aligned}
0={}&h_0(\sec^2\alpha-\sec^2\gamma)
+h_1'(\tan\alpha+\tan\beta)+h_1\sec^2\alpha\\
&+h_2'(\tan\beta+\tan\gamma)-h_2\sec^2\gamma,\\
0={}&-h_0\sec^2\gamma+h_1\sec^2\beta
+h_2'(\tan\beta+\tan\gamma)
+h_2(\sec^2\beta-\sec^2\gamma),
\end{aligned}
]
where (h_1'=2W_1\cdot n'(\theta_1)) and (h_2'=2W_2\cdot n'(\theta_2)). The four-tie interior problem is eight such stationarity equations plus three equal-perimeter equations, with the quadrilateral's four shape degrees of freedom and eight angle variables.

**Next mathematical target:** eliminate the eight angle variables or derive a sign/convexity identity from the four stationarity pairs that forces the quadrilateral to be a rhombus (or produces a nonrhombic exact solution). The support-normal representation may make contact-cell changes and weak-contact limits easier to handle than the current (m_i,k_i) coordinates.
