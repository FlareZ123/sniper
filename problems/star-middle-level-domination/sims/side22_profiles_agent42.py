from collections import defaultdict
T=[(0,h) for h in range(2,6)]+[(1,h) for h in range(1,6)]
E=[s+h-1 for s,h in T]
L=[6*e-4*(e%2)-h*(h-1) for (s,h),e in zip(T,E)]
C=[h*(h-1)//2 for s,h in T]
O=[e%2 for e in E]
S=[h*s for s,h in T]
def prof(a,b):
    err=5*b+a-126; slack=24
    def rec(i,left,ls,x):
        if i==len(T):
            if left:return
            c=sum(v*h for v,h in zip(x,S)); o=sum(v*h for v,h in zip(x,O))
            co=sum(v*h for v,h in zip(x,C)); g=x[0];t=x[2];l0=slack-ls
            if t<=7:yield c,o,co,g,t,l0,tuple(x)
            return
        cap=left//E[i]
        if L[i]:cap=min(cap,ls//L[i])
        for n in range(cap+1):yield from rec(i+1,left-E[i]*n,ls-L[i]*n,x+[n])
    yield from rec(0,err,slack,[])
a,b=22,26
A=defaultdict(list);B=defaultdict(list)
for p in prof(a,b):A[p[0]].append(p)
for p in prof(b,a):B[p[0]].append(p)
num=0;BB=set()
for cross,pa in A.items():
    for p in pa:
        for q in B.get(cross,[]):
            ca,oa,ca2,ga,ta,la,xa=p;cb,ob,cb2,gb,tb,lb,xb=q
            if ta+tb>7:continue
            lA=2*cb2-4*a+4*oa;lB=2*ca2-4*b+4*ob
            if lA<0 or lB<0:continue
            assert la+lb+lA+lB==24
            if 2*(2*ga-b)>3*lA or 2*(2*gb-a)>3*lB:continue
            if any(n and h>sum(xb[4:]) for (s,h),n in zip(T,xa) if s):continue
            if any(n and h>sum(xa[4:]) for (s,h),n in zip(T,xb) if s):continue
            da=sorted([h for (s,h),n in zip(T,xa) if s for _ in range(n)],reverse=True)
            db=sorted([h for (s,h),n in zip(T,xb) if s for _ in range(n)],reverse=True)
            if any(sum(da[:i])>sum(min(i,x) for x in db) for i in range(1,len(da)+1)):continue
            if sum(h*(h-1)//2 for h in da)>len(db)*(len(db)-1)//2 or sum(h*(h-1)//2 for h in db)>len(da)*(len(da)-1)//2:continue
            num+=1;BB.add(q)
assert num==103 and len(BB)==22,(num,len(BB))
out=defaultdict(set)
for q in sorted(BB,key=lambda q:q[-1]):
    x=q[-1]; h=[x[i]+x[i+5] for i in range(4)]
    d=sum((i+1)*v for i,v in enumerate(h));extra=10-d
    if d<8:continue # f(22)=102
    groups=tuple(h)
    out[d].add((groups,tuple(x[4:])))
    print(x,"h2..5",h,"deficit",d,"extra",extra)
for d in sorted(out):
    print("deficit",d,"profiles",len(out[d]))
    for h,sel in sorted(out[d]):print("  ",h,sel)
