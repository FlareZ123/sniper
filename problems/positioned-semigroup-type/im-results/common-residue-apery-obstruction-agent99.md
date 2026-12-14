# Common-residue Apéry obstruction: an exact conditional reduction

**Status:** rigorous conditional lemma; the remaining feasibility implication is open. This is progress on the symmetric-\( H \)-branch of the positioned four-generator problem, not a resolution of the original conjecture.

## Setup

Write
[
H=langle du,dv,cangle,qquad c=Au+Bv,qquad (u,v)=1,
]
and suppose the critical Apéry candidate has the form
[
W=dXu+dYv+Zc,quad X=A-1+P,quad Y=u+B-1-L.
]
For (1le j<d), use the normalized gap representation
[
jm=d p_j u-d s_j v+t_jc,qquad s_j>0,quad 0le p_j<v,quad 0<t_j<d.
]
Let (P=min p_j) and (L=max s_j) over the gap indices. The two conductor-extremum conditions identify a common index (j) with
[
t_j=Z+1=:t,quad Ple p:=p_j<P+A,quad L-B<s:=s_jle L.
]
The usual bounds give (Ple v-A-1), (B+1le Lle u-1), and (1le tle d-2).

## Exact conditional lemma

For any positive integer (k) satisfying
[
(k-1)tle d-1,qquad kple v+P-1,qquad ksge L+1,
	ag{*}
]
one has
[
W-kjm
=igl(d-(k-1)t-1igr)c
+digl((v+P-1-kp)u+(ks-L-1)vigr)in H.
]

**Proof.** From the normalized orbit identity,
(jm=tc+d(pu-sv)), and (Z=t-1). Hence
[
W-kjm=d((X-kp)u+(Y+ks)v)-((k-1)t+1)c.
]
Substitute (X=A-1+P), (Y=u+B-1-L), and (c=Au+Bv), then collect terms. The result is the displayed identity. The three inequalities in (*) make all three coefficients nonnegative, so the right side is an (H)-combination. (square)

Because (k j>0), this contradicts (Winoperatorname{Ap}(S,m)): it exhibits (W-kjmin Hsubseteq S). Thus a type-five candidate is excluded as soon as the common extremal index admits a (k) satisfying (*).

## What remains

The original conductor-extrema argument already supplies the common index and the bounds on (p,s,t,P,L). The unresolved step is to prove that a suitable (k) exists from the full arithmetic hypotheses, including the four local conditions (C-w_iin H), the orbit relation, and the symmetric-(H) parameter restrictions. A natural first choice is (k=lceil(L+1)/sceil); the last inequality in (*) is automatic, while the other two still require proof. Do not promote the conditional lemma to a universal exclusion until this feasibility step is established.

No finite search is used in the proof above. The statement is suitable for direct Lean formalization once the feasibility lemma is isolated.
