"""Exact finite certificate for e=4, B=K=3, U=6, h<3.
Run: python shifted_skeleton39.py
No external dependencies. See ../im-results/shifted-skeleton-agent39.md.
"""
from itertools import product, permutations, combinations
from collections import defaultdict
from math import factorial

def shapes(U=6,E=3):
    for plus in combinations(range(2*U-E),U):
        p=set(plus)
        s=tuple(1 if i in p else -1 for i in range(2*U))
        r=0
        if all((r:=r+x)>=0 for x in s):
            yield s

def paths(shape):
    up=tuple(i for i,x in enumerate(shape) if x==1)
    parity=[1]
    for a,b in zip(shape,shape[1:]):
        parity.append(parity[-1]^(a==b))
    out=[]
    for perm in permutations(up):
        sig=list(shape); z=[]
        for s in perm:
            h=sum(sig[:s+1]); e=s+1
            while e<len(sig):
                h+=sig[e]
                if h==0: break
                e+=1
            if e==len(sig) or parity[e]!=parity[s]: break
            assert sig[e]==-1
            z.append((s,e)); sig[s]=sig[e]=0
        else:
            out.append(tuple(z))
    return out

def compat(p,q):
    # Equal chronological lengths are impossible under strict containment.
    for (a,b),(c,d) in zip(p,q):
        if (a<=c and d<=b or c<=a and b<=d) and (a,b)!=(c,d):
            return False
    return True

def coords2(shape,bits):
    c=[1]; it=iter(bits)
    for i,(a,b) in enumerate(zip(shape,shape[1:])):
        use=(i<9 and (a==b or i==8))
        c.append(c[-1]+(1 if a==b else 2)+(2*next(it) if use else 0))
    return c

def pathweight(shape,co,p,eps):
    J=[co[s]-e for (s,b),e in zip(p,eps)]
    B=[co[b] for s,b in p]
    n=co[-3]-1
    if any(j<0 or j>=n for j in J): return 0
    ext=sum(b>=n for b in B)
    if ext not in (3,4): return 0
    # Endpoints of the two parity events and their large-event positions.
    dic={}
    for i,(j,b,e) in enumerate(zip(J,B,eps)):
        if j not in dic: dic[j]=[j,j+1,-1,-1]
        if dic[j][2+e]!=-1: return 0
        dic[j][e]=b; dic[j][2+e]=i
    if n-1 in dic:
        b0,b1,i0,i1=dic[n-1]
        if abs(b0-b1)!=1: return 0
        if i0>=0 and i1>=0 and abs(i0-i1)!=1: return 0
        if ext==4 and (i0<0 or i1<0): return 0
        if ext==3 and not (i0>=0 and i1<0 and b0==n+1 and b1==n): return 0
    elif ext==4 and not any(co[i]==n and shape[i]==-1 for i in range(len(shape))):
        return 0
    labs=sorted(dic)
    for j in labs:
        b0,b1,i0,i1=dic[j]
        if i0>=0 and i1>=0:
            if (i0<i1)!=(b0>b1): return 0
            lo,hi=sorted((i0,i1))
            if any(J[x]<j for x in range(lo+1,hi)): return 0
        else:
            if i0>=0 and b0<=b1 or i1>=0 and b1<=b0: return 0
        a,b=sorted((b0,b1))
        for k in labs:
            if k<=j: continue
            x,y=sorted(dic[k][:2])
            if a<x<b<y or x<a<y<b: return 0
            if x<a and b<y: return 0
    extinds=[i for i,b in enumerate(B) if b>=n]
    for i,k in zip(extinds,extinds[1:]):
        j=J[i]; b0,b1,_,_=dic[j]
        if B[i]==max(b0,b1) and J[k]<j: return 0
    # Adjacent-double orbit: both parity entries small and lower member root.
    R=[]
    for par in (0,1):
        cand=[]
        for s,x in enumerate(shape):
            if x!=1: continue
            a=co[s]-1; b=co[s]
            if a in dic and dic[a][2]>=0: continue
            if a in dic and dic[a][2+par]>=0: continue
            if b in dic and dic[b][2+par]>=0: continue
            cand.append(a)
        last=-2; nr=0
        for a in sorted(cand):
            if a>last+1: last=a; nr+=1
        R.append(nr)
    r=6-len(dic)
    den=max(factorial(3-r),2**R[0],2**R[1])
    assert 48%den==0
    return 48//den

def clique_max(ws,adj):
    best=0; bestset=0
    rem=sum(1<<i for i,w in enumerate(ws) if w)
    def rec(bits,val,chosen):
        nonlocal best,bestset
        if val>best: best=val; bestset=chosen
        upper=sum(ws[i] for i in range(len(ws)) if bits>>i&1)
        if val+upper<=best: return
        while bits:
            x=bits&-bits; i=x.bit_length()-1; bits^=x
            rec(bits&adj[i],val+ws[i],chosen|x)
            upper-=ws[i]
            if val+upper<=best: return
    rec(rem,0,0)
    return best,bestset

def main():
    ss=list(shapes()); assert len(ss)==48
    assert sum(len(paths(s)) for s in ss)==3630
    best=0; tested=0; byh=defaultdict(int)
    epss=[tuple(int(i in a) for i in range(6)) for a in combinations(range(6),3)]
    for si,s in enumerate(ss):
        h=sum(sum(s[:i+1])==0 for i in range(len(s)-1))
        if h>=3: continue
        pp=paths(s)
        adj=[sum(1<<j for j,q in enumerate(pp) if j!=i and compat(p,q))
             for i,p in enumerate(pp)]
        m=sum(i<9 and (a==b or i==8) for i,(a,b) in enumerate(zip(s,s[1:])))
        for bits in product((0,1),repeat=m):
            co=coords2(s,bits)
            for eps in epss:
                ws=[pathweight(s,co,p,eps) for p in pp]
                v,iset=clique_max(ws,adj); tested+=1
                byh[h]=max(byh[h],v)
                if v>best:
                    best=v
                    print('BEST',v,'shape',s,'coords',co,'eps',eps,flush=True)
        print('shape',si,'h',h,'paths',len(pp),'gaps',m,'best',best,
              'tested',tested,flush=True)
    assert tested==38560 and best==424 and dict(byh)=={0:424,1:316,2:288}
    print('FINAL',best,dict(byh),tested,flush=True)

if __name__=='__main__': main()
