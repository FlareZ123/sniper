from itertools import product
from collections import Counter

def signatures(w,k):
    n=len(w)+1; dim=k-1
    S=[[0]*dim]
    for a in w:
        t=S[-1].copy()
        if a<dim:t[a]+=1
        S.append(t)
    exps=[e for e in product(range(4),repeat=dim) if 1<=sum(e)<=3]
    ex2=[i for i,e in enumerate(exps) if sum(e)<=2]
    M2=[];M3=[];full=[]
    for ell in range(1,n):
        H=Counter(tuple(S[i+ell][j]-S[i][j] for j in range(dim)) for i in range(n-ell))
        full.append(tuple(sorted(H.items())))
        m=[sum(c*prod_pow(v,e) for v,c in H.items()) for e in exps]
        M2.extend(m[i] for i in ex2);M3.extend(m)
    return tuple(M2),tuple(M3),tuple(full)

def prod_pow(v,e):
    x=1
    for a,b in zip(v,e):x*=a**b
    return x

def type2(w,p):
    n=len(w)+1;q=n//p
    f=[None]+[(w[i-1],w[n-i-1]) if w[i-1]!=w[n-i-1] else None for i in range(1,n)]
    return any(f[r] for r in range(1,p)) and any(f[j*p] for j in range(1,q)) and all(f[i]==f[i%p] for i in range(1,n) if i%p)

def type3(w,p):
    n=len(w)+1;q=n//p
    B=w[:p-1];t=tuple(w[j*p-1] for j in range(1,q))
    return B!=B[::-1] and t!=t[::-1] and all(w[j*p:j*p+p-1]==B for j in range(q))

def mate(w,p):
    n=len(w)+1
    return tuple(w[n-i-1] if i%p else w[i-1] for i in range(1,n))

def expected(p,q,k):
    m=(p-1)//2
    return ((k**q+k*(k-1))**m-k**(q*m))*(k**(q-1)-k**((q-1)//2)),(k**(p-1)-k**m)*(k**(q-1)-k**((q-1)//2))

def exhaustive(p,q,k):
    n=p*q; periods=sorted(set((p,q)));groups2={};groups3={};groupsf={};words=0
    for w in product(range(k),repeat=n-1):
        if w>w[::-1]:continue
        words+=1; a,b,c=signatures(w,k)
        for sig,groups in [(a,groups2),(b,groups3),(c,groupsf)]:groups.setdefault(sig,[]).append(w)
    for groups,pred in [(groups2,type2),(groups3,type3),(groupsf,type3)]:
        for ws in groups.values():
            assert len(ws)<=2
            for w in ws: assert (len(ws)>1)==any(pred(w,d) for d in periods),(p,q,k,w)
    assert len(groups3)==len(groupsf)
    counts=[4*sum(len(ws)==2 for ws in G.values()) for G in (groups2,groups3)]
    exp=[sum(expected(d,n//d,k)[i] for d in periods) for i in (0,1)]
    assert counts==exp,(counts,exp)
    print('exhaustive',p,q,k,'orbits',words,'ambiguous words 2/3',counts)

def generate(p,q,k):
    n=p*q;m=(p-1)//2
    roots=[(a,b) for a in range(k) for b in range(k) if a!=b]
    opts=[(None,t) for t in product(range(k),repeat=q)]+[(r,None) for r in roots]
    for selected in product(opts,repeat=m):
        if not any(r is not None for r,t in selected):continue
        w=[None]*(n-1)
        for i,(r,t) in enumerate(selected,1):
            for j in range(q):
                pos=i+j*p
                a,b=(r if r is not None else (t[j],t[j]))
                w[pos-1]=a;w[n-pos-1]=b
        for sep in product(range(k),repeat=q-1):
            if sep==sep[::-1]:continue
            for j,a in enumerate(sep,1):w[j*p-1]=a
            assert None not in w
            yield tuple(w)

def generated(p,q,k):
    periods=sorted(set((p,q)));N=p*q;counts=[0,0]
    for d in periods:
        for w in generate(d,N//d,k):
            assert type2(w,d) and sum(type2(w,e) for e in periods)==1
            v=mate(w,d);assert v not in (w,w[::-1]);a,b,c=signatures(w,k);x,y,z=signatures(v,k)
            assert a==x
            assert (b==y)==(c==z)==type3(w,d),(p,q,k,w)
            counts[0]+=1;counts[1]+=b==y
    exp=[sum(expected(d,N//d,k)[i] for d in periods) for i in (0,1)]
    assert counts==exp,(counts,exp)
    print('generated',p,q,k,'ambiguous words 2/3',counts)

for p,q,k in [(3,3,2),(3,3,3),(3,5,2)]:exhaustive(p,q,k)
for p,q,k in [(3,7,2),(5,5,2),(3,5,3)]:generated(p,q,k)
