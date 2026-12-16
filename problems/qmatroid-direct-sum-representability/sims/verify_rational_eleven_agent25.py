"""Deterministic anisotropic-slice certificates, pure prime-field arithmetic."""
from itertools import product

def verify(q, pencils):
    def digits(n): return [(n//q**i)%q for i in range(12)]
    def mul(a,b):
        c=[0]*23
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%q
        assert not any(c[12:]); return c[:12]
    cols=[]
    for mask in range(16):
        v=[1]+[0]*11
        for i in range(4): v=mul(v,digits(pencils[2*i+((mask>>i)&1)]))
        cols.append(v)
    piv={}; ker=[]
    for i,c in enumerate(cols):
        v=c[:]; k=[int(i==j) for j in range(16)]
        while any(v):
            j=next(j for j in range(11,-1,-1) if v[j]); s=v[j]
            if j not in piv:
                t=pow(s,-1,q);piv[j]=([x*t%q for x in v],[x*t%q for x in k]);break
            u,w=piv[j];v=[(x-s*y)%q for x,y in zip(v,u)];k=[(x-s*y)%q for x,y in zip(k,w)]
        else: ker.append(k)
    assert len(piv)==12 and len(ker)==4
    def reject(v):
        for mode in range(4):
            bits=[i for i in range(4) if i!=mode]
            indices=[sum(((i>>j)&1)<<b for j,b in enumerate(bits)) for i in range(8)]
            for c in range(q+1):
                b=[v[i+(1<<mode)] if c==q else (v[i]+c*v[i+(1<<mode)])%q for i in indices]
                a=(b[0]*b[3]-b[1]*b[2])%q
                h=(b[0]*b[7]+b[4]*b[3]-b[1]*b[6]-b[5]*b[2])%q
                d=(b[4]*b[7]-b[5]*b[6])%q
                if d and all((a+h*x+d*x*x)%q for x in range(q)): return True
        return False
    count=0
    for i in range(4):
        for t in product(range(q),repeat=3-i):
            cs=[0]*i+[1]+list(t)
            v=[sum(a*k[j] for a,k in zip(cs,ker))%q for j in range(16)]
            assert reject(v),(q,v)
            count+=1
    assert count==(q**4-1)//(q-1)
    print('q=',q,'rank',len(piv),'projective kernels',count,'PASS')

verify(7,[1,7,1,49,1469,1493,24097,77450])
verify(11,[1,11,1,121,13214,2484,1668652,1207481])
verify(13,[1,13,1,169,13246,16468,265145,4466024])
