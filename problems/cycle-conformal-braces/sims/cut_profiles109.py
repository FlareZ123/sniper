"""Exact degree-profile proof of the finite cut cases k=4,...,15.
Run: python3 cut_profiles109.py (Python >=3.10, g++ C++17).
No graph-order search. The analytic nine-cut suppression lemma is described
in the manuscript. All other profiles have explicit sufficient routing tests.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import subprocess
import tempfile

@lru_cache(None)
def bounds(eps, L, ins, ep):
    ds=ins+ep; h=len(ds); allmask=(1<<h)-1
    pm=sum(1<<i for i,d in enumerate(ds) if d)
    em=(3<<(h-2)) if ep else 0
    out=[]
    for z in range(h+1):
        worst=1
        for dm in range(1<<h):
            if dm.bit_count()>z: continue
            surv=allmask^dm
            if surv.bit_count()<=1: continue
            zw=z-(dm&pm).bit_count()
            elig=sum(1<<i for i,d in enumerate(ds) if d and (surv>>i)&1 and d<=zw)
            iso=elig
            while True:
                ni=iso.bit_count()
                if not ni or ni+eps<=zw:
                    nb=iso
                    if em and (surv&em)==em and (iso&em)!=em: nb&=~em
                    j=nb.bit_count()
                    ci=j-int(bool(em) and (nb&em)==em)
                    bearing=surv^nb
                    cb=bearing.bit_count()-int(bool(em) and (bearing&em)==em)
                    den=L+eps-z
                    if den>0: cb=min(cb,(L-j)//den)
                    worst=max(worst,ci+cb)
                if not iso: break
                iso=(iso-1)&elig
        out.append(worst)
    return tuple(out)

@lru_cache(None)
def cert(eps,L,ins,ep):
    h=len(ins)+len(ep); b=bounds(eps,L,ins,ep)
    r=next((z for z,x in enumerate(b) if x>=2),h+1)
    if ep:
        return r>=h-1 or (h>=6 and r>=h-2 and all(b[z]<z for z in range(r,h+1)))
    return (r>=h or (h>=4 and r>=h-1 and all(b[z]<=z for z in range(r,h+1)))
            or (h>=6 and r>=h-2 and all(b[z]<z for z in range(r,h+1))))

@lru_cache(None)
def types(c,cap):
    valid=[(f,r) for f in range(2,cap+1) for r in range(1,cap+1)
           if f+r>=c+2 or f==cap or r==cap]
    return tuple(p for p in valid if not any(q!=p and (q[1]==1)==(p[1]==1)
                       and q[0]<=p[0] and q[1]<=p[1] for q in valid))

def profiles(k,a):
    cap=k//2+3
    for aa in combinations_with_replacement(types(a,cap),a):
        for bb in combinations_with_replacement(types(k-a,cap),k-a):
            yield aa+bb

@lru_cache(None)
def cycles(ds,eps,a,gap):
    k=len(ds)
    A=tuple(range(a));B=tuple(range(a,k))
    for color,other,t in ((A,B,k-gap+1),(B,A,gap+1)):
        if len(color)>=t:
            top=tuple(sorted((ds[i] for i in color),reverse=True)[:t])
            if cert(eps,k,tuple(sorted(top)),()): return 'cycle'
            for i in color:
                if ds[i]<2: continue
                high=tuple(sorted((ds[x] for x in color if x!=i),reverse=True)[:t-1])
                if cert(eps,k-1,tuple(sorted(high)),(0,0)): return 'shortcut'
        if len(color)>=t-1 and any(ds[i]==1 for i in other):
            top=tuple(sorted((ds[i] for i in color),reverse=True)[:t-1])
            if cert(eps,k,tuple(sorted(top+(0,))),()): return 'private'
    return None

@lru_cache(None)
def need(eps,base,n,dins,ep):
    """Minimum number of freely assigned nonprivate extra labels, or n+1."""
    j=len(dins)
    if j==0:return 0
    if j==1 and dins[0]>=2:return 0
    if j==2 and dins[0]>=2 and (eps or dins[1]>=3):return 0
    p,q=ep
    for u in range(n+1):
        for cp,cq in ((0,0),(1,0),(0,1),(1,1)):
            # cp=1 means compress endpoint to a shore-neighbor anchor.
            L=base+u+((not cp) and p>1)+((not cq) and q>1)
            des=tuple(sorted((0 if cp else p,0 if cq else q)))
            if cert(eps,L,dins,des):return u
            if cp and cq and min(dins)>=j+1 and j>=4 and L+2*eps>=max(2*j-1,j+4):return u
    return n+1

@lru_cache(None)
def route(f,r,a,gap):
    k=len(f);A=tuple(range(a));B=tuple(range(a,k));S=set(range(k))
    npriv=sum(x==1 for x in r)
    for fc,rc,t in ((A,B,k-gap),(B,A,gap)):
        fgood=[i for i in fc if f[i]>=2];rgood=[i for i in rc if r[i]>=2]
        splits=list(range(max(0,t-len(rgood)),min(t,len(fgood))+1))
        splits.sort(key=lambda j:max(j,t-j))
        for j in splits:
            l=t-j;seen=set()
            for fi in combinations(fgood,j):
                dinsf=tuple(sorted(f[i] for i in fi))
                for ri in combinations(rgood,l):
                    dinsr=tuple(sorted(r[i] for i in ri))
                    rem=tuple(sorted(S-set(fi)-set(ri)))
                    nrempriv=sum(r[i]==1 for i in rem)
                    for p,q in combinations(rem,2):
                        upriv=nrempriv-(r[p]==1)-(r[q]==1);n=len(rem)-2-upriv
                        epf=tuple(sorted((f[p],f[q])));epr=tuple(sorted((r[p],r[q])))
                        key=dinsf,dinsr,epf,epr,upriv,n
                        if key in seen:continue
                        seen.add(key)
                        uf=need(1,j+upriv,n,dinsf,epf)
                        if uf>n:continue
                        ur=need(0,l+npriv,n,dinsr,epr)
                        if uf+ur<=n:return True
    return False

def classify(k,a,g,ps):
    f=tuple(p[0] for p in ps);r=tuple(p[1] for p in ps)
    c=cycles(f,1,a,g) or cycles(r,0,a,k-g)
    if c:return c
    if route(f,r,a,g):return 'route'
    # The manuscript proves all five residual lower profiles by a two-suppressed-edge
    # ordinary-shore 3-connectivity construction (actual R-degree >2 is easier).
    if (k,a,g)==(9,3,4) and ps[:3]==((3,2),)*3 and ps[-2:]==((6,2),)*2 \
        and all(p in ((2,6),(3,5)) for p in ps[3:-2]):
        return 'nine-suppression'
    raise AssertionError(('unclosed',k,a,g,ps))

# Computed values checked after full enumeration, not a graph-size cutoff.
EXPECTED_LOW={4:64,5:452,6:919,7:3964,8:8590,9:34934}
EXPECTED_HIGH={10:(81524,0),11:(410016,2265),12:(987269,0),
               13:(5401632,0),14:(13186792,0),15:(74342172,0)}

def low(k):
    st=Counter()
    for a in range(k//2+1):
        for g in range(k//2,(k+1)//2+1):
            for ps in profiles(k,a):st[classify(k,a,g,ps)]+=1
    print('LOW',k,sum(st.values()),dict(st),flush=True)
    if k in EXPECTED_LOW:assert sum(st.values())==EXPECTED_LOW[k]
    assert st["nine-suppression"]==(5 if k==9 else 0)
    return st

def high(k,exe):
    result=subprocess.run([str(exe),str(k),'2'],check=True,capture_output=True,text=True)
    st=Counter();total=None;nr=None
    for line in result.stdout.splitlines():
        w=line.split()
        if w[0]=='RESIDUAL':
            kk,a,g=map(int,w[1:4]);assert kk==k
            v=list(map(int,w[4:]));assert len(v)==2*k
            ps=tuple(zip(v[::2],v[1::2]));st[classify(k,a,g,ps)]+=1
        elif w[0]=='TOTAL':
            total=int(w[1]);nr=int(w[3])
    assert (total,nr)==EXPECTED_HIGH[k],(k,total,nr)
    assert sum(st.values())==nr,(k,st,nr)
    print('HIGH',k,total,'residual',nr,dict(st),flush=True)

if __name__=='__main__':
    for k in range(4,10):low(k)
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'alloc'
        subprocess.run(['g++','-O3','-std=c++17','-Wall','-Wextra',
                        str(Path(__file__).with_name('cut_allocation109.cpp')),'-o',str(exe)],check=True)
        for k in range(10,16):high(k,exe)
    print('All finite cuts k=4..15 excluded.')
