"""One interior Y junction with rational apex followed by guillotine refinement.
For r pieces, reduced denominator d divides 4r (proved in accompanying note).
Exact finite apex enumeration; recursive cut searches may be resource-limited.
"""
from fast_guillotine import *
from math import gcd,isqrt
import itertools as it

def support(P):
    a0=min(p[0] for p in P);b0=min(p[1] for p in P)
    a=max(p[0] for p in P)-a0;b=max(p[1] for p in P)-b0
    c=min(sum(p) for p in P)-a0-b0;d=a+b-(max(sum(p) for p in P)-a0-b0)
    return canonical(tuple(map(F,(a,b,c,d))))

def divs(n):
    return sorted({j for i in range(1,isqrt(n)+1) if n%i==0 for j in (i,n//i)})

def ycases(r):
    seen=set();out=[]
    for n in divs(4*r):
        for p in range(n):
            for q in range(n-p):
                if gcd(gcd(n,p),q)!=1:continue
                A=2*(n-q)*(n-p-q)
                B=2*n*n+4*n*p+2*n*q-q*q
                C=6*n*n-A-B
                if any(a*r%(6*n*n) for a in [A,B,C]):continue
                K=[a*r//(6*n*n) for a in (A,B,C)]
                if min(K)<1:continue
                J=(p,q);R=(n-q,q);U=(p+q-n,n);D=(p,-n)
                P=[[J,R,(0,n),U],[J,U,(-n,n),(-n,0),(0,-n),D],[J,D,(n,-n),(n,0),R]]
                S=[tuple(x/n for x in support(P0)) for P0 in P]
                reg=tuple(sorted(zip(S,K),key=lambda x:(x[1],x[0])))
                if reg in seen:continue
                seen.add(reg)
                if len({s for s,k in reg if k==1})!=sum(k==1 for s,k in reg):continue
                if any(k==2 and s[2]==s[3] for s,k in reg):continue # centrally symmetric
                out.append((n,p,q,reg))
    out.sort(key=lambda t:(max(k for s,k in t[3]),t[0]))
    canonical.cache_clear();return out

def run(lo,hi,maxsecs):
    for r in range(lo,hi+1):
        cases=ycases(r);count=0;limit=0;T=F(6,r)
        for n,p,q,reg in cases:
            a,s,c,L,prod,t,ci,ca,ls=solve(r,500000,maxsecs,maxsets=1000000,regions=reg,target=T)
            count+=1;limit+=s=='LIMIT'
            if a:
                row={'r':r,'apex':[n,p,q],'regions':reg,'trees':a[1],'leaves':[ls[i] for i in range(len(ls)) if a[0]>>i&1]}
                print('PERFECT WITNESS',row,flush=True);json.dump(row,open('perfect-y-refine.json','w'),default=enc);return
        print(r,'Ycases',len(cases),'checked',count,'limited',limit,flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),float(sys.argv[3]))
