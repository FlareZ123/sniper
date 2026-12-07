from itertools import combinations
from collections import Counter, defaultdict
import subprocess, sys, tempfile
from pathlib import Path
B = [2181,2400,2673,657,1888]
FACTORS = [(2,10),(3,8),(7,3),(11,2),(13,2),(19,1),(25,1),(31,1), (37,1),(41,1),(47,1),(55,1),(59,1),(61,1),(67,1),(73,1),(87,1), (91,1),(103,1),(109,1),(115,1),(117,1),(143,1),(171,1),(185,1), (203,1),(211,1),(239,1),(247,1),(253,1),(313,1),(333,1),(379,1),(415,1),(477,1)]
FACTORS = [(0,5)]+FACTORS

def deg(a):return a.bit_length()-1

def mul(a,b):
    z=0
    while b:
        l=b&-b;z^=a<<deg(l);b^=l
    return z

def divrem(a,b):
    assert b
    q=0
    while a and deg(a)>=deg(b):
        i=deg(a)-deg(b);q^=1<<i;a^=b<<i
    return q,a

def rem(a,b):return divrem(a,b)[1]

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a

def inv(a,b):
    x,y=1,0
    while b:
        q,r=divrem(a,b);a,b=b,r;x,y=y,x^mul(q,y)
    assert a==1
    return x

def power(a,e):
    x=1
    for _ in range(e):x=mul(x,a)
    return x

def split(a):return tuple(sum(((a>>(2*i+j))&1)<<i for i in range((deg(a)+2)//2)) for j in (0,1))
def inter(a,j):return sum(((a>>i)&1)<<(2*i+j) for i in range(a.bit_length()))
def span(B):
    S=[0]
    for b in B:S += [x^b for x in S]
    return sorted(S)

def sqrtx(f):
    t=rem(2,f)
    for i in range(deg(f)-1):t=rem(mul(t,t),f)
    return t

def cramer(b,c,h):
    u,v=split(b); w,z=split(c); E,O=split(h)
    return mul(z,E)^mul(w,O),mul(v,E)^mul(u,O)

def congr(a,b,F): # a*t=b mod F
    a,b=rem(a,F),rem(b,F)
    g=gcd(a,F)
    if rem(b,g):return None
    if g==F:return (1,0)
    ff=divrem(F,g)[0]; aa=divrem(a,g)[0]; bb=divrem(b,g)[0]
    return ff,rem(mul(inv(aa,ff),bb),ff)

def intersect(x,y):
    if x is None or y is None:return None
    F,t=x; G,s=y
    if deg(F)<deg(G):F,t,G,s=G,s,F,t
    if rem(t,G)!=s:return None
    return F,t

def local(b,c,h,f,F):
    tau=sqrtx(f)
    a=cramer(b,c,h);z=cramer(b,c,mul(h,2^inter(tau,0)))
    return intersect(congr(z[0],a[0],F),congr(z[1],a[1],F))

def infinity(b,c,h,delta):
    # degree test at m=25, n=12, only offsets <=9 matter
    base=cramer(b,c,h<<25)
    cols=[cramer(b,c,h<<(24-2*i)) for i in range(5)]
    target=tuple(x>>(12+delta) for x in base)
    mask=[tuple(x>>(12+delta) for x in q) for q in cols]
    good=[]
    for t in range(32):
        a,z=target
        for i in range(5):
            if t>>i&1:a^=mask[i][0];z^=mask[i][1]
        if a==0 and z==0:good.append(t)
    if not good:return None
    k=5-(len(good).bit_length()-1);assert len(good)==1<<(5-k)
    t=good[0]&((1<<k)-1)
    assert good==[x for x in range(32) if x&((1<<k)-1)==t],(b,c,h,good)
    return (1<<k,t)

def cylinders():
    S=span(B); out=set(); counter=Counter(); pairs=0
    for b,c in combinations(S[1:],2):
        if c>=b^c:continue
        pairs+=1; u,v=split(b); w,z=split(c);D=mul(u,z)^mul(v,w);assert D
        H=max(deg(b),deg(c))-3;delta=deg(D);g=gcd(b,c)
        assert 9>=H+2*max(deg(v),deg(z))-2*delta+1
        assert 9>=H+2*max(deg(u),deg(w))-2*delta
        fs=[]
        for f,e in FACTORS[1:]:
            F=1
            while rem(D,mul(F,f))==0:F=mul(F,f)
            if F!=1:fs.append((f,F))
        prod=1
        for f,F in fs:prod=mul(prod,F)
        assert prod==D and all(rem(power(f,dict(FACTORS)[f]),F)==0 for f,F in fs)
        for h in range(1,1<<(H+1)):
            if rem(h,g):continue
            lead=infinity(b,c,h,delta)
            if lead is None:continue
            r=[]
            if lead[0]!=1:r.append((0,*lead))
            for f,F in fs:
                x=local(b,c,h,f,F)
                if x is None:break
                if x[0]!=1:r.append((f,*x))
            else:out.add(tuple(r));counter[len(r)]+=1
    print('pairs',pairs,'raw cylinders',len(out),counter,flush=True)
    # remove any cylinder strictly subsumed by another one.
    out2=set()
    for event in sorted(out,key=lambda r:sum(deg(F) for f,F,t in r)):
        def subsumed(i,pre):
            if i==len(event):return tuple(pre) in out2
            f,F,t=event[i];g=f or 2
            if subsumed(i+1,pre):return True
            while F!=1:
                if subsumed(i+1,pre+[(f,F,rem(t,F))]):return True
                F=divrem(F,g)[0]
            return False
        if not subsumed(0,[]):out2.add(event)
    print('maximal',len(out2),flush=True)
    return sorted(out2)

SHALLOW={0:(3,0),2:(5,2),3:(4,1),7:(2,2),11:(3,3),13:(3,5),19:(4,11),25:(4,7)}

def reduce_events(events,shallow):
    remaining=[]; unary=defaultdict(list)
    for r in events:
        r2=[]
        for f,F,t in r:
            if f not in shallow:r2.append((f,F,t));continue
            k,s=shallow[f];G=power(f or 2,k//(deg(f) if f else 1))
            if deg(F)<=k:
                if rem(s,F)!=t:break
            else:
                if rem(t,G)!=s:break
                r2.append((f,F,t))
        else:
            if not r2:return None,None
            if len(r2)==1:
                f,F,t=r2[0];unary[f].append((F,t))
            else:remaining.append(r2)
    return unary,remaining

def allowed(unary,shallow):
    result={}
    for f,e in FACTORS:
        d=deg(f) if f else 1
        F=power(f or 2,e)
        k,s=shallow.get(f,(0,0)); G=power(f or 2,k//d)
        allowed=[t for t in range(1<<(e*d)) if rem(t,G)==s and all(rem(t,H)!=u for H,u in unary[f])]
        result[f]=allowed
    return result

ORDER=[2,3,7,0,11,13,19,25]
DEGREES=[13,17,19,23,27,29,31,33,37,39,41,43,47,51,53,57,59,61]
def classes(E):
    ds={f:e*(deg(f) if f else 1) for f,e in FACTORS}
    prefix={}; bylevel=[[] for _ in range(9)]
    for f in ORDER:
        k=SHALLOW[f][0];G=power(f or 2,k//(deg(f) if f else 1))
        prefix[f]=[sum(1<<t for t in range(1<<ds[f]) if rem(t,G)==s) for s in range(1<<k)]
    for r in E:
        deep=[x for x in r if x[0] not in SHALLOW or deg(x[1])>SHALLOW[x[0]][0]]
        assert len(deep)<=1 and r
        a=deep[0] if deep else max(r,key=lambda x:ORDER.index(x[0]))
        f,F,t=a; cond=[(ORDER.index(g),G,s) for g,G,s in r if (g,G,s)!=a]
        keep=((1<<(1<<ds[f]))-1)^sum(1<<u for u in range(1<<ds[f]) if rem(u,F)==t)
        bylevel[max((i+1 for i,G,s in cond),default=0)].append((f,keep,cond))
    count=[0]*9; out=[]
    def dfs(level,mask,sel):
        count[level]+=1
        for f,keep,cond in bylevel[level]:
            if all(rem(sel[i],G)==s for i,G,s in cond):
                mask[f]&=keep
                if not mask[f]:return
        if level==8:
            out.append((sel,mask));return
        f=ORDER[level]
        for s,bits in enumerate(prefix[f]):
            z=bits&mask[f]
            if z:
                child=mask.copy();child[f]=z;dfs(level+1,child,sel+[s])
    dfs(0,{f:(1<<(1<<d))-1 for f,d in ds.items()},[])
    assert count==[1,19,35,20,18,24,16,16,30] and len(out)==30
    print('shallow nodes',count,'nonempty classes',len(out),flush=True)
    return out

def main():
    for f,e in FACTORS[1:]:
        assert all(rem(f,i)!=0 for i in range(2,1<<(deg(f)//2+1)))
    E=cylinders();assert len(E)==6501
    C=classes(E)
    for m,p in [(67,0xa0e776d6ecd5096d9),(69,0x20143d07dc4e81a8bd),(71,0x82e53e46f656fbbbfd),(73,0x281b858d3f4a143cf49)]:
        vals={}
        for f,e in FACTORS:
            F=power(f or 2,e);g=p if f else sum(((p>>j)&1)<<(m-j) for j in range(m+1))
            u,v=split(g);q=rem(u^mul(sqrtx(f) if f else 0,v),F)
            vals[f]=rem(mul(v,inv(q,F)),F)
        assert not any(all(rem(vals[f],F)==t for f,F,t in r) for r in E)
        assert sum(all(mask[f]>>t&1 for f,t in vals.items()) for sel,mask in C)==1
    with tempfile.TemporaryDirectory() as d:
        paths=[]
        for i,(sel,mask) in enumerate(C):
            path=Path(d)/str(i);paths.append(path)
            c={f:(SHALLOW[f][0],s) for f,s in zip(ORDER,sel)}
            u,r=reduce_events(E,c);assert u is not None and not r
            A=allowed(u,c)
            assert all(mask[f]==sum(1<<t for t in a) for f,a in A.items())
            with path.open('w') as w:
                print(len(FACTORS),file=w)
                for f,e in FACTORS:
                    F=power(f or 2,e);a=A[f]
                    print(f,F,deg(F),sqrtx(f) if f else 0,int(f in SHALLOW),len(a),*a,file=w)
        from concurrent.futures import ThreadPoolExecutor
        def run(path):
            r=subprocess.run([sys.argv[1],str(path),*map(str,DEGREES)],check=True,capture_output=True,text=True)
            assert all(line.split()[1]=='0' for line in r.stdout.splitlines()),r.stdout
            return r.stderr
        totals={m:[0,0,0] for m in DEGREES}
        with ThreadPoolExecutor(max_workers=4) as pool:
            for i,s in enumerate(pool.map(run,paths)):
                for line in s.splitlines():
                    m,a,b,c=map(lambda x:int(x.split('=')[1]),line.split())
                    totals[m][0]+=a;totals[m][1]+=b;totals[m][2]+=c
                print('class',i,'complete',flush=True)
        for m,v in totals.items():print(m,*v)
        assert all(v[2]==0 for v in totals.values())
if __name__=='__main__':main()
