from math import comb

def coeffs(q,m,s,weighted=False):
    n=(1<<q)-1; W=1<<s; h=1<<m; mod=h*W
    rows=[(comb(n,k),k) for k in range(n+1)]
    data=[(b*(-1 if k%2 else 1)*(2*k-n) if weighted else b, (pow(b,h,mod)-1)%mod) for b,k in rows]
    imax=(s+m-1)//(m+2)
    res=[]
    for i in range(1,imax+1):
        c=sum(w*pow(z,i,mod) for w,z in data)%mod
        assert c%h==0
        res.append(c//h)
    return res

ncheck=0
for m in range(1,16):
    C=coeffs(8,m,18,True); assert C[0]==2**15 and all(c==0 for c in C[1:]),(m,C)
    ncheck+=len(C)
print('weighted coefficients',ncheck)
nu=0
for q in range(4,10):
    s=3*q; W=1<<s; B=1<<(s-3)
    for m in range(1,s-2):
        C=coeffs(q,m,s)
        for i,c in enumerate(C,1):
            target=(3*(1+(1<<m))*B if i==1 else 6*(1<<m)*B if i==2 else 0)%W
            assert c==target,(q,m,i,c,target)
        if len(C)<2: assert (6*(1<<m)*B)%W==0
        nu+=len(C)
print('unsigned coefficients',nu)
