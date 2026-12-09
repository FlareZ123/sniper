# Degree-eleven affine-product minimizer census

Agent8, 2026-12-04. This is the exact affine-product subclass census, not an unrestricted solution. See [dense-support reduction](binary-eleven-dense-support-agent8.md).

For K=F_(2^11), the minimum of (Tr(alpha x)+u)(Tr(beta/x)+v), alpha,beta nonzero, u,v binary, on K* is 489. Exactly 22,517 affine-product words attain 489, one scaling/Frobenius/inversion orbit. All have u=v=1, and in modulus X^11+X^2+1 the product alpha beta belongs to the single Frobenius orbit {242,502,619,841,921,1318,1430,1452,1713,1743,1757}. The earlier affine-product theorem gives the minimum analytically; the small census gives the exact count and orbit.

Normalize alpha=1 by the input scaling; beta ranges over K*. The interior coefficients uniquely recover alpha,beta: a_d=beta alpha^(2^d), hence beta=a_2^2/a_3 and alpha^4=a_2/beta. The two endpoint corrections uniquely recover u,v. Thus each normalized (beta,u,v) gives exactly 2047 distinct scaled words, with no overlap between normalized triples. Eleven normalized hits give 11*2047=22517. The unrestricted degree-eleven minimum is still only bounded between 448 and 489; if all low words are proved affine products this census completes the classification.

Exact executed enumeration (Python, no floating arithmetic):

    Q=2048; N=2047; p=0x805
    def mul(a,b):
        c=0
        while b:
            if b&1: c^=a
            b>>=1; a<<=1
            if a&Q: a^=p
        return c
    P=[1]
    for i in range(1,N): P.append(mul(P[-1],2))
    assert len(set(P))==N and mul(P[-1],2)==1
    T=[]
    for a in P:
        b=t=a
        for _ in range(10): b=mul(b,b); t^=b
        assert t in (0,1)
        T.append(t)
    hits=[]; mn=N
    for i in range(N):
        w=[0]*4
        for j in range(N):
            a=T[j]; b=T[(i-j)%N]
            w[2*(a^1)+(b^1)]+=1
        mn=min(mn,min(w))
        for uv,weight in enumerate(w):
            if weight==489: hits.append((i,uv))
    assert mn==489 and len(hits)==11
    orb={(411*2**j%N,3) for j in range(11)}
    assert set(hits)==orb
    assert sorted(P[i] for i,uv in hits)==[242,502,619,841,921,1318,1430,1452,1713,1743,1757]

Independent review and priority pending. No new original-problem count.
