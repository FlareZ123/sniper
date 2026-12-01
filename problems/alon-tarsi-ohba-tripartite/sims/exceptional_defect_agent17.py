"""Exact coefficient sign certificate on X >= (8r+1)^2 for r=1+3h^2."""
def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for j,b in enumerate(q):
        if b:
            for i,a in enumerate(p):
                out[i+j]+=a*b
    return out

def sub(p,q):
    p=p+[0]*max(0,len(q)-len(p))
    for i,v in enumerate(q):
        p[i]-=v
    while len(p)>1 and not p[-1]:
        p.pop()
    return p

def shifted(h,L):
    r=1+3*h*h
    s=[8*L+2,8]
    a=[s[0]-2*r,8]
    l=lambda j:[2*j+2*a[0]+1,16]
    P=[1]
    Q=[v*6*h for v in l(0)]
    for j in range(1,r):
        num=mul(mul([j+2*a[0],16],[s[0]-j+1,8]),[j+2*a[0]+s[0]+1,24])
        num=[j*v for v in num]
        first=[v*6*h for v in l(j)]
        if j%2:
            first=mul(first,[L,1])
        T=sub(mul(Q,first),mul(P,num))
        P,Q=Q,T
    return Q

if __name__=="__main__":
    import sys
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 18
    for h in range(1,limit+1):
        r=1+3*h*h
        L=(8*r+1)**2
        p=shifted(h,L)
        signs=set((v>0)-(v<0) for v in p if v)
        assert len(signs)==1 and p[0]!=0, (h,r,signs)
        assert len(p)-1==3*r//2
        print(h,r,len(p)-1,signs,flush=True)
    print("PASS",limit,"unbounded exceptional families")
