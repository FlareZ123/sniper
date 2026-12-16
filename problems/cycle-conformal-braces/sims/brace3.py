"""Complete finite separator-profile certificate for Gorsky--Kuske Conj. 1.5.
Agent 3, 2026-12-13. Run python3 brace3.py (Python 3.10+, C++17).
Relative-cyclability bounding and nine-cut suppression adapt Agent 109's
regular-brace certificate. New: exact saturated/non-saturated types and
zero, one or two separator-edge bridges; analytic proof in manuscript.
The program checks degree profiles, not a graph-order bound.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from collections import Counter

@lru_cache(None)
def bounds(eps,L,ins,ep):
    ds=ins+ep;h=len(ds);allmask=(1<<h)-1
    pm=sum(1<<i for i,d in enumerate(ds) if d)
    em=(3<<(h-2)) if ep else 0
    out=[]
    for z in range(h+1):
        worst=1
        for dm in range(1<<h):
            if dm.bit_count()>z:continue
            surv=allmask^dm
            if surv.bit_count()<=1:continue
            zw=z-(dm&pm).bit_count()
            elig=sum(1<<i for i,d in enumerate(ds) if d and (surv>>i)&1 and d<=zw)
            iso=elig
            while True:
                ni=iso.bit_count()
                if not ni or ni+eps<=zw:
                    nb=iso
                    if em and (surv&em)==em and (iso&em)!=em:nb&=~em
                    j=nb.bit_count();ci=j-int(bool(em) and (nb&em)==em)
                    bearing=surv^nb;cb=bearing.bit_count()-int(bool(em) and (bearing&em)==em)
                    den=L+eps-z
                    if den>0:cb=min(cb,(L-j)//den)
                    worst=max(worst,ci+cb)
                if not iso:break
                iso=(iso-1)&elig
        out.append(worst)
    return tuple(out)

@lru_cache(None)
def cert(eps,L,ins,ep):
    h=len(ins)+len(ep);b=bounds(eps,L,ins,ep)
    r=next((z for z,x in enumerate(b) if x>=2),h+1)
    if ep:return r>=h-1 or (h>=6 and r>=h-2 and all(b[z]<z for z in range(r,h+1)))
    return r>=h or (h>=4 and r>=h-1 and all(b[z]<=z for z in range(r,h+1))) or (h>=6 and r>=h-2 and all(b[z]<z for z in range(r,h+1)))

@lru_cache(None)
def types(c,cap):
    # f,r are lower bounds; saturated flag guarantees all opposite S edges.
    old=[(f,r,0) for f in range(2,cap+1) for r in range(1,cap+1) if f+r>=c+2 or f==cap or r==cap]
    sat=[(min(f,cap),min(c+1-f,cap),1) for f in range(2,c+1)]
    vs=list(set(old+sat))
    return tuple(sorted(p for p in vs if not any(q!=p and (q[1]==1)==(p[1]==1) and q[0]<=p[0] and q[1]<=p[1] and q[2]<=p[2] for q in vs)))

@lru_cache(None)
def cycles(ds,eps,a,gap):
    k=len(ds);A=tuple(range(a));B=tuple(range(a,k))
    for color,other,t in ((A,B,k-gap+1),(B,A,gap+1)):
        if len(color)>=t:
            top=tuple(sorted((ds[i] for i in color),reverse=True)[:t])
            if cert(eps,k,tuple(sorted(top)),()):return 'cycle'
            for i in color:
                if ds[i]<2:continue
                high=tuple(sorted((ds[x] for x in color if x!=i),reverse=True)[:t-1])
                if cert(eps,k-1,tuple(sorted(high)),(0,0)):return 'shortcut'
        if len(color)>=t-1 and any(ds[i]==1 for i in other):
            top=tuple(sorted((ds[i] for i in color),reverse=True)[:t-1])
            if cert(eps,k,tuple(sorted(top+(0,))),()):return 'private'
    return None

@lru_cache(None)
def need(eps,base,n,dins,ep):
    j=len(dins)
    if j==0:return 0
    if j==1 and dins[0]>=2:return 0
    if j==2 and dins[0]>=2 and (eps or dins[1]>=3):return 0
    p,q=ep
    for u in range(n+1):
        for cp,cq in ((0,0),(1,0),(0,1),(1,1)):
            L=base+u+((not cp) and p>1)+((not cq) and q>1)
            des=tuple(sorted((0 if cp else p,0 if cq else q)))
            if cert(eps,L,dins,des):return u
            if cp and cq and min(dins)>=j+1 and j>=4 and L+2*eps>=max(2*j-1,j+4):return u
    return n+1

# internal sets, 0/1/2 beneficial separator bridges. All retained labels disjoint
# except common endpoints. Private labels can count on R even if used on F.
def route(ps,a,gap,bridges=(0,1,2)):
    k=len(ps);A=tuple(range(a));B=tuple(range(a,k));S=set(range(k))
    f,r,sat=zip(*ps);npriv=sum(x==1 for x in r)
    for fc,rc,t0 in ((A,B,k-gap),(B,A,gap)):
      for b in bridges:
        t=t0-b
        if t<0:continue
        fgood=[i for i in fc if f[i]>=2];rgood=[i for i in rc if r[i]>=2]
        splits=list(range(max(0,t-len(rgood)),min(t,len(fgood))+1));splits.sort(key=lambda j:max(j,t-j))
        seen=set()
        for j in splits:
          l=t-j
          for fi in combinations(fgood,j):
            df=tuple(sorted(f[i] for i in fi))
            for ri in combinations(rgood,l):
              dr=tuple(sorted(r[i] for i in ri));rem=tuple(sorted(S-set(fi)-set(ri)))
              def pairs():
                if b==0:
                    for p,q in combinations(rem,2):yield (p,q),(p,q)
                elif b==1:
                    for x in rem:
                      for p in rem:
                        if p==x or p not in fc:continue
                        for q in rem:
                          if q==x or q not in rc or not(sat[p] or sat[q]):continue
                          yield (p,x),(q,x)
                else:
                    for p,q in combinations([i for i in rem if i in fc],2):
                      for u,v in combinations([i for i in rem if i in rc],2):
                        if (sat[p] or sat[u]) and (sat[q] or sat[v]) or (sat[p] or sat[v]) and (sat[q] or sat[u]):yield (p,q),(u,v)
              for fe,re in pairs():
                avail=set(rem)-set(fe)-set(re);upriv=sum(r[i]==1 for i in avail);n=len(avail)-upriv
                ef=tuple(sorted(f[i] for i in fe));er=tuple(sorted(r[i] for i in re));key=df,dr,ef,er,upriv,n
                if key in seen:continue
                seen.add(key)
                uf=need(1,j+upriv,n,df,ef)
                if uf<=n and uf+need(0,l+npriv,n,dr,er)<=n:return 'route'+str(b)
    return None

def classify(k,a,g,ps):
    f,r,s=zip(*ps)
    return cycles(f,1,a,g) or cycles(r,0,a,k-g) or route(ps,a,g)

def special(k,a,g,ps):
    # The manuscript proves these exact five residual nine-cut configurations.
    return ((k,a,g)==(9,3,4) and ps[:3]==((3,2,0),)*3
            and ps[-2:]==((6,2,0),)*2
            and all(p in ((2,6,0),(3,5,0)) for p in ps[3:-2]))

TOTALS={4:316,5:2844,6:10064,7:57028,8:225151,9:1603108,
        10:6750867,11:58468532,12:250460950,13:2269134432,
        14:9808024257,15:90302998486}
RESIDUALS={9:87,10:0,11:384,12:0,13:0,14:0,15:0}

def check(k,a,g,ps):
    c=classify(k,a,g,ps)
    if c:return c
    if special(k,a,g,ps):return 'nine-suppression'
    raise AssertionError(('unclosed profile',k,a,g,ps))

def runlow(k):
    st=Counter()
    for a in range(k//2+1):
      for g in range(k//2,(k+1)//2+1):
        for aa in combinations_with_replacement(types(a,k//2+3),a):
          for bb in combinations_with_replacement(types(k-a,k//2+3),k-a):
            st[check(k,a,g,aa+bb)]+=1
    assert sum(st.values())==TOTALS[k] and not st['nine-suppression']
    print('LOW',k,sum(st.values()),dict(st),flush=True)

def runhigh(k,exe):
    import subprocess
    p=subprocess.run([str(exe),str(k),'detail'],capture_output=True,text=True,check=True)
    total=nr=None
    for line in p.stderr.splitlines():
        if line.startswith('TOTAL '):
            w=line.split();total,nr=int(w[1]),int(w[3])
    assert (total,nr)==(TOTALS[k],RESIDUALS[k]),(k,total,nr)
    st=Counter()
    for line in p.stdout.splitlines():
        w=line.split();assert w[0]=='R'
        kk,a,g=map(int,w[1:4]);assert kk==k
        x=list(map(int,w[4:]));assert len(x)==3*k
        ps=tuple(zip(x[::3],x[1::3],x[2::3]))
        st[check(k,a,g,ps)]+=1
    assert sum(st.values())==nr and st['nine-suppression']==(5 if k==9 else 0)
    print('HIGH',k,total,'residual',nr,dict(st),flush=True)

if __name__=='__main__':
    import subprocess,tempfile,sys
    from pathlib import Path
    ks=list(map(int,sys.argv[1:])) or list(range(4,16))
    assert all(4<=k<=15 for k in ks)
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'alloc'
        subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra','-Werror',
                        str(Path(__file__).with_name('brace3.cpp')),'-o',str(exe)],check=True)
        for k in ks:
            if k<=8:runlow(k)
            else:runhigh(k,exe)
    print('All requested gap-one separator profiles excluded.',flush=True)
