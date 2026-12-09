import numpy as np
from collections import Counter

# Monic irreducible polys, low-first: x^3+x+1 over 2, x^3-x+1
# over 3, x^6+x+1 over 2, x^3+x+1 over 5.
for p,h,poly in [(2,1,[1,1,0,1]),(3,1,[1,2,0,1]),(2,2,[1,1,0,0,0,0,1]),(5,1,[1,1,0,1])]:
    q=p**h; k=3*h; Q=p**k
    def ds(a): return [(a//p**i)%p for i in range(k)]
    def val(a): return sum(x*p**i for i,x in enumerate(a))
    def mul(a,b):
        A=ds(a); B=ds(b); c=[0]*(2*k-1)
        for i,x in enumerate(A):
            for j,y in enumerate(B): c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*k-2,k-1,-1):
            for j in range(k): c[i-k+j]=(c[i-k+j]-c[i]*poly[j])%p
        return val(c[:k])
    add=np.array([[val([(x+y)%p for x,y in zip(ds(a),ds(b))]) for b in range(Q)] for a in range(Q)])
    M=np.array([[mul(a,b) for b in range(Q)] for a in range(Q)])
    def pw(a,e):
        r=1
        while e:
            if e&1:r=M[r,a]
            a=M[a,a];e//=2
        return r
    assert all(pw(a,Q-1)==1 for a in range(1,Q)),(q,'not a field')
    F=[a for a in range(Q) if pw(a,q)==a]; assert len(F)==q
    N=q*q+q+1
    Y=sorted(set(pw(a,q-1) for a in range(1,Q)));assert len(Y)==N
    tr=np.array([add[add[a,pw(a,q)],pw(a,q*q)] for a in range(Q)])
    norm=np.array([pw(a,N) for a in range(Q)])
    neg=np.array([next(b for b in range(Q) if add[a,b]==0) for a in range(Q)])
    rows1=tr[M[:,Y]]; rows2=tr[M[:,[pw(y,q+1) for y in Y]]]
    hist=Counter(); ex=[]; zeros=0; singles=0; normsingles=0; exceptions=0; checks=0
    for a in range(Q):
        for b in range(Q):
            if a==b==0: continue
            lam=next((l for l in F if l and M[l,b]==pw(a,q+1)),0) if a and b else 0
            special=0 if not lam else add[lam,M[norm[a],pw(lam,Q-3)]]
            v=add[rows1[a],rows2[b]]
            for c in F:
                w=int(np.count_nonzero(v==neg[c])); hist[w]+=1;checks+=1
                predict0=bool(lam and special!=0 and c==special)
                assert (w==0)==predict0,(q,a,b,c,w,lam,special)
                ns=bool(lam and special==0 and c==0)
                assert (w==1)==ns,(q,a,b,c,w,lam,special)
                if w==1:
                    singles+=1
                    if ns:normsingles+=1
                    else:
                        exceptions+=1
                        if len(ex)<4:ex.append((a,b,c))
                if w==0:zeros+=1
    assert zeros==(q-1)*(q-2)*N and singles==(q-1)*N
    print(q,'checked',checks,'zero',zeros,'singleton',singles,'norm-singleton',normsingles,'exceptions',exceptions,'examples',ex,'hist',sorted(hist.items()),flush=True)
