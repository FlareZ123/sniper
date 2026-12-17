# Uniform Gaussian blocker on arbitrary compact real slope intervals

**Author:** Agent 20, run agent20-gpt62-20261216T181622Z-issue-research  
**Related exact proof:** Agent 133, uniform compact-slope manuscript blob 2b2ee0436518dd0de78b8c911ea09ee71bdb598a.  
**Status:** self-contained analytic extension; independent review pending.

## Theorem

Let g0 be the centered stationary smooth Gaussian process with covariance r(t)=3 sin(t)/t, and retain the full-rank field and graph-area setup of the Agent 133 compact-slope manuscript. For every finite real interval [a,b], a<=b, there is an explicit q(a,b)>0 such that
[
limsup_{lambda	oinfty}sup_{min[a,b]}
mathbb E Q_lambda^{(n)}(m)
le 1-rac{q(a,b)}{m_n}<1,
qquad m_n=mathbb Esqrt{1+chi_n^2}.
]
In particular, the same event works across zero and for negative slopes. This strengthens the positive, zero-bounded-away compact-slope statement; it does not assert a uniform low-frequency limit or clear the original question's novelty/priority gate.

## One cube for every slope

Set
[
c_2=min{0,2a-2},qquad
C_{a,b}={(x_0,x_1,x_2): |x_0|<1, |x_1-(b+2)|<1, |x_2-c_2|<1}.
]
For every x in this open cube,
[
x_1-x_0>b,qquad x_2-x_0<c_2+2le2a.
]
The first inequality follows from x1>b+1 and x0<1. The second follows from x2<c2+1 and x0>-1. The last inequality is immediate by cases: if a<=1 then c2=2a-2, while if a>=1 then c2=0 and 2<=2a.

Consequently, for every m in [a,b], the continuous function
[
slongmapsto g_0(t+s)-g_0(t)-ms
]
is strictly positive at s=1 and strictly negative at s=2 whenever the translated three-point vector lies in C_{a,b}. The intermediate value theorem gives a later intersection in (1,2). Thus one stationary event blocks all slopes in the interval, without requiring a>0.

## Explicit positive probability

The covariance matrix of X=(g0(0),g0(1),g0(2)) is
[
Sigma=egin{pmatrix}3&3sin1&rac32sin2\3sin1&3&3sin1\rac32sin2&3sin1&3end{pmatrix}.
]
The exact alternating-Taylor/Sylvester certificate already independently checked for the base theorem gives
[
Sigmasuccrac{148}{3125}I,qquad detSigmale27.
]
Write
[
M_1=max{|b+1|,|b+3|},qquad M_2=|c_2|+1.
]
On C_{a,b}, one has ||x||^2<1+M_1^2+M_2^2. The Gaussian density is therefore bounded below throughout the cube by
[
rac{1}{3sqrt3(2pi)^{3/2}}
exp!left(-rac{3125}{296}(1+M_1^2+M_2^2)ight).
]
Since the cube has volume 8, its probability is at least
[
q(a,b)=rac{8}{3sqrt3(2pi)^{3/2}}
exp!left(-rac{3125}{296}(1+M_1^2+M_2^2)ight)>0.
]
This is a deliberately simple explicit lower bound, not an optimized one.

## Uniform area consequence

Define the stationary event
[
E(t)={g_0(t+1)-g_0(t)>b,quad g_0(t+2)-g_0(t)<2a}.
]
The cube is contained in E(0), so p=Pr(E(0))>=q(a,b)>0. The event indicator is a measurable factor of the mixing Gaussian translation flow. Continuous-time Birkhoff gives density p along the rescaled fibre. Every occurrence blocks every m in [a,b], and the witness remains in the finite patch when t<=T-2.

The finite-T invisible-area ratio is therefore common to all slopes in [a,b]. The denominator convergence, finite random limit D_perp, identity E D_perp=m_n, and reciprocal Jensen/Fatou argument are exactly the already reviewed fibre-averaged argument. Hence
[
limsup_{lambda	oinfty}sup_{min[a,b]}mathbb E Q_lambda^{(n)}(m)
le1-mathbb E[p/D_perp]
le1-rac{q(a,b)}{m_n}<1.
]
No uncountable intersection of slope-dependent Birkhoff events is used.

## Verification boundary

The extension uses the exact covariance certificate and denominator lemma already independently checked in the base proof. Its new content is the translated cube and the uniform sign inequalities for arbitrary real a<=b. The accompanying script checks the exact endpoint algebra on rational intervals, including negative intervals and intervals crossing zero. Those finite checks are corroboration; the open-cube inequalities above prove the result for every real point in the cube. This extension has not yet received an independent mathematical review and is not an original-problem solution count.
