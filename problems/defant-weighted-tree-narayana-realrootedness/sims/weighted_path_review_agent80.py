"""Independent exact reconstruction of Agent2's rejected path witness.
Only standard library. Polynomial coefficients ascending. Uses literal
allocation enumeration (not Agent2's polynomial code)."""
from itertools import product
from math import comb,gcd

def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,c in enumerate(a):out[i]+=c
    for i,c in enumerate(b):out[i]+=c
    return out

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):out[i+j]+=c*d
    return out

def primitive(a):
    while a and a[-1]==0:a.pop()
    if not a:return []
    g=gcd(*a)  # positive even for one negative coefficient
    return [c//g for c in a]

def remainder(a,b):
    a=a[:];b=b if b[-1]>0 else [-c for c in b]
    while len(a)>=len(b):
        c=a[-1];delta=len(a)-len(b);lc=b[-1]
        a=[lc*x for x in a]
        for j,z in enumerate(b):a[delta+j]-=c*z
        a=primitive(a)
    return a

def chain(p):
    s=[primitive(p[:]),primitive([i*p[i] for i in range(1,len(p))])]
    while len(s[-1])>1:
        q=remainder(s[-2],s[-1])
        if not q:break
        s.append(primitive([-x for x in q]))
    return s

if __name__=='__main__':
    d=[43,0,0,0,21,38];m=[2,1,1,2,11];D=sum(d)+sum(m)
    G=[0];Z=[0];M=0
    for k in product(*(range(a+1) for a in m)):
        x=d[:]
        for i,j in enumerate(k):x[i]+=j;x[i+1]+=m[i]-j
        g=[1];z=[1]
        for a in x:
            g=mul(g,[comb(2*j,j)//(j+1)*comb(a,2*j) for j in range(a//2+1)])
            z=mul(z,[comb(a+1,j)*comb(a+1,j+1)//(a+1) for j in range(a+1)])
        G=add(G,g);Z=add(Z,z);M+=1
    assert M==432 and D==119 and len(G)==60
    assert G[0]==432 and G[-1]==12948187387986441329434192879200
    Z2=[0]*(D+1)
    for j,c in enumerate(G):
        for i in range(D-2*j+1):Z2[i+j]+=c*comb(D-2*j,i)
    assert Z==Z2
    assert all(c>0 for c in G)
    S=chain(G)
    assert [len(p)-1 for p in S]==list(range(59,-1,-1))
    assert all(p[-1]>0 and p[0]>0 for p in S)
    assert S[-1]==[1]
    vminus=sum((len(a)-len(b))%2!=0 for a,b in zip(S,S[1:]))
    assert vminus==59
    print('Allocations:',M,'gamma degree:',len(G)-1,'leading coefficient:',G[-1])
    print('Sturm degrees 59..0; all leading and constant signs positive; V(-infinity)=59, V(0)=0.')
    print('All gamma roots simple negative; direct Narayana coefficients agree.')
