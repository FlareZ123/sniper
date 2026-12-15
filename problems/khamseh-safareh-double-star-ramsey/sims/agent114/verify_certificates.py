#!/usr/bin/env python3
"""Independent exact checker for the three certificates of Agent114.
Standard library only, no LP/SDP solver, no floating-point arithmetic.
Run without -O. All weights and all score evaluations are integers.
See ../../im-results/clebsch-density-reduction-agent114.md for the summation proof.
"""
from itertools import combinations, permutations, product
from collections import defaultdict, Counter
from pathlib import Path
import base64, zlib, hashlib, json

assert __debug__
raw = zlib.decompress(base64.b64decode(Path(__file__).with_name(
    'certificates.json.zlib.b64').read_text()))
assert hashlib.sha256(raw).hexdigest() == '0cf90bf5e83f3c9ff78f2b8ee8bfcfb04edc2cef0ac90ea2cb89cd46adb6e338'
D = json.loads(raw)
assert (D['P0'],D['Q0'],D['P1'],D['Q1']) == (1,8,2501,20000)
CPS = list(permutations(range(3)))
def E(n):
    return list(combinations(range(n),2))
def digits(x,b,n):
    ans = []
    for _ in range(n):
        ans.append(x%b)
        x //= b
    assert x == 0
    return tuple(ans)
def code(es,hs=()):
    return sum(c*3**i for i,c in enumerate(es))+3**len(es)*sum(h*4**i for i,h in enumerate(hs))
def decode(x,n,flags):
    m=len(E(n))
    return digits(x%3**m,3,m),digits(x//3**m,4,n) if flags else ()
def orbits(n,kind,flags):
    ed=E(n)
    ip={e:i for i,e in enumerate(ed)}
    vp=[p for p in permutations(range(n)) if kind==0 or (kind==1 and set(p[:2])=={0,1}) or (kind==2 and p[0]==0)]
    cp=[p+(3,) for p in CPS if kind==0 or p[0]==0]
    remap=[[ip[tuple(sorted((p[i],p[j]))) ] for i,j in ed] for p in vp]
    N=3**len(ed)*(4**n if flags else 1)
    mp=[-1]*N
    reps=[]
    for x in range(N):
        if mp[x]>=0: continue
        es,hs=decode(x,n,flags)
        if kind==1 and (es[0]==0 or (flags and (hs[0]==0 or hs[1]==0))): continue
        orb={code(tuple(c[es[j]] for j in q),tuple(c[hs[j]] for j in p) if flags else ())
             for p,q in zip(vp,remap) for c in cp}
        assert min(orb)==x and all(mp[y]==-1 for y in orb)
        for y in orb: mp[y]=len(reps)
        reps.append(x)
    for x,k in enumerate(mp):
        es,hs=decode(x,n,flags)
        assert (k<0)==(kind==1 and (es[0]==0 or (flags and (hs[0]==0 or hs[1]==0))))
    return mp,reps

def weights(rows,N):
    w=[0]*N
    for i,k in rows:
        assert isinstance(i,int) and 0<=i<N and isinstance(k,int) and k>0 and w[i]==0
        w[i]=k
    return w

def linear_checker(n,flags,P,Q,rows):
    pm,pr=orbits(n-1,1,flags)
    vm,vr=orbits(n-1,2,flags)
    fm,fr=orbits(n,0,flags)
    assert (len(pr),len(vr),len(fr))==((180,476,1585) if flags else (81,85,142))
    w=weights(rows,len(pr)+2*len(vr))
    if flags:
        for i,k in enumerate(w):
            if k:
                rep=pr[i] if i<len(pr) else vr[(i-len(pr))%len(vr)]
                assert any(h!=3 for h in decode(rep,n-1,True)[1])
    def score(es,hs):
        d=dict(zip(E(n),es))
        def col(i,j):return d[tuple(sorted((i,j)))]
        def rootcode(order,c):
            ce=[(col(order[i],order[j])-c)%3 for i,j in E(n-1)]
            ch=[(hs[i]-c)%3 if hs[i]!=3 else 3 for i in order] if flags else []
            return code(ce,ch)
        val=0
        for z in range(n):
            U=[i for i in range(n) if i!=z]
            for i,j in combinations(U,2):
                order=[i,j]+[k for k in U if k not in (i,j)]
                for c in range(3):
                    if col(i,j)==c or (flags and (hs[i]==c or hs[j]==c)):continue
                    k=pm[rootcode(order,c)]
                    assert k>=0
                    val+=w[k]*(P-Q*int(col(i,z)==c==col(j,z)))
            for i in U:
                order=[i]+[j for j in U if j!=i]
                for c in range(3):
                    k=vm[rootcode(order,c)]
                    assert k>=0
                    I=int(col(i,z)==c)
                    b=len(pr)+k
                    if flags and hs[i]==c:
                        val+=w[b]*(Q+P-2*Q*I)
                    else:
                        val+=w[b]*(P-Q*I)+w[b+len(vr)]*(2*Q*I-Q-P)
        return val
    return fr,score

def verify_high():
    fr,score=linear_checker(4,True,1,8,D['high'])
    lo=[];hi=[]
    for x in fr:
        es,hs=decode(x,4,True)
        s=score(es,hs)
        (lo if all(h==3 for h in hs) else hi).append(s)
    assert len(D['high'])==287 and len(lo)==15 and len(hi)==1570
    assert all(v==0 for v in lo) and min(hi)==4920 and max(hi)==27742990
    print('HIGH: 1585 orbits, all 15 unflagged scores zero, 1570 flagged scores positive, min/max',min(hi),max(hi),flush=True)

LABELS=[(0,0),(0,1),(0,2),(1,0),(2,0),(3,0)]
def verify_exception(hv):
    cps=[(0,1,2,3)] if hv==1 else [(0,1,2,3),(0,2,1,3)]
    def lp(l,p):
        h,r=LABELS[l]
        return LABELS.index((p[h],p[r]))
    def canon(es,ls):
        d=dict(zip(E(3),es))
        return min((tuple(p[d[tuple(sorted((q[i],q[j])))]] for i,j in E(3)),
                    tuple(lp(ls[i],p) for i in q))
                   for q in permutations(range(3)) for p in cps)
    reps=sorted({canon(es,ls) for es in product(range(3),repeat=3) for ls in product(range(6),repeat=3)})
    def key(kind,c,e,lx,ly,vertex=False):
        ks=[(kind,p[c],p[e],lp(lx,p),lp(ly,p)) for p in cps]
        if not vertex:ks += [(kind,p[c],p[e],lp(ly,p),lp(lx,p)) for p in cps]
        return min(ks)
    def terms(es,ls):
        d=dict(zip(E(3),es))
        def col(i,j):return d[tuple(sorted((i,j)))]
        H=[LABELS[l][0] for l in ls];R=[LABELS[l][1] for l in ls]
        a=defaultdict(int)
        for z in range(3):
            i,j=[x for x in range(3) if x!=z];e=col(i,j)
            for c in range(3):
                if e!=c and H[i]!=c and H[j]!=c:
                    a[key('pair',c,e,ls[i],ls[j])]+=1-8*int(col(i,z)==c==col(j,z))
                I=int(R[z]==c)
                if c==0:a[key('v0exception',c,e,ls[i],ls[j])]+=8*I-1
                else:
                    a[key('v0min',c,e,ls[i],ls[j])]+=1-8*I
                    if hv==c:a[key('v0high',c,e,ls[i],ls[j])]+=9-16*I
                    else:a[key('v0upper',c,e,ls[i],ls[j])]+=16*I-9
            a[key('h0mass',0,e,ls[i],ls[j])]+=8*(1-int(H[z]==0))-1
            for x,y in [(i,j),(j,i)]:
                for c in range(3):
                    I=int(col(x,z)==c)
                    if H[x]==c:a[key('high',c,e,ls[x],ls[y],True)]+=9-16*I
                    else:
                        a[key('upper',c,e,ls[x],ls[y],True)]+=16*I-9
                        if c!=0:a[key('min',c,e,ls[x],ls[y],True)]+=1-8*I
                    if R[x]!=c and H[x]!=c and hv!=c:
                        a[key('v0pair',c,e,ls[x],ls[y],True)]+=1-8*int(col(x,z)==c==R[z])
        return a
    cols=[terms(es,ls) for es,ls in reps]
    keys=sorted({k for a in cols for k in a})
    rows=D['exception'+str(hv)]
    w=weights(rows,len(keys))
    kw=dict(zip(keys,w))
    scores=[sum(kw[k]*v for k,v in a.items()) for a in cols]
    expected={1:(1140,1026,142,18344,797754),3:(580,556,77,42412,907174)}[hv]
    assert (len(reps),len(keys),len(rows),min(scores),max(scores))==expected
    print('EXCEPTION h(v0)='+str(hv)+': orbits, rows, positive weights, min/max',expected,flush=True)

def residuals(k,typ,P,Q,states=False):
    S=list(product(range(3),repeat=k));gs=[]
    for (i,j),c0 in zip(E(k),typ):
        for c in range(3):
            if c!=c0:gs.append([Q*int(s[i]==c==s[j])-P for s in S])
    for i in range(k):
        for c in range(3):
            gs.append([Q*int(s[i]==c)-P for s in S])
            gs.append([Q+P-2*Q*int(s[i]==c) for s in S])
    if states:gs.extend([[Q*int(t==s) for t in S] for s in S])
    return gs

def verify_upper():
    P,Q=2501,20000
    typs=[(0,0,0),(0,0,1),(0,1,0),(0,1,1),(0,1,2)]
    g2=residuals(2,(0,),P,Q,True)
    g3=[residuals(3,t,P,Q) for t in typs]
    assert len(g2)==23 and all(len(g)==24 for g in g3)
    K3=[[[0]*27 for _ in range(27)] for _ in typs]
    K1=[[0]*27 for _ in range(27)]
    K2=[[[0]*9 for _ in range(9)] for _ in range(9)]
    lin=[]
    terms=D['upper']
    for kind,*args in terms:
        if kind=='lin':
            i,w=args
            lin.append((i,w))
        elif kind=='rlt2':
            i,j,k,w=args
            assert 0<=i<=j<=k<len(g2) and w>0
            for s,t,u in product(range(9),repeat=3):
                K2[s][t][u]-=w*g2[i][s]*g2[j][t]*g2[k][u]
        elif kind=='rlt3':
            typ,i,j,w=args
            assert 0<=typ<len(typs) and 0<=i<=j<len(g3[typ]) and w>0
            for s,t in product(range(27),repeat=2):
                K3[typ][s][t]-=w*g3[typ][i][s]*g3[typ][j][t]
        elif kind in ('root3','root1'):
            typ,w,f=args
            assert len(f)==27 and all(isinstance(v,int) for v in f) and w>0
            assert (typ==0 if kind=='root1' else 0<=typ<len(typs))
            M=K1 if kind=='root1' else K3[typ]
            for s,t in product(range(27),repeat=2):M[s][t]-=w*f[s]*f[t]
        elif kind=='local2':
            i,w,f=args
            assert 0<=i<len(g2) and w>0 and len(f)==9 and all(isinstance(v,int) for v in f)
            for s,t,u in product(range(9),repeat=3):K2[s][t][u]-=w*g2[i][s]*f[t]*f[u]
        else:raise AssertionError(kind)
    assert len(terms)==120 and len(lin)==34
    fr,score=linear_checker(5,False,P,Q,lin)
    vals=[]
    ti={t:i for i,t in enumerate(typs)}
    for x in fr:
        es,_=decode(x,5,False)
        d=dict(zip(E(5),es))
        def col(i,j):return d[tuple(sorted((i,j)))]
        val=score(es,())
        for a,b,c,z,w in permutations(range(5)):
            ab,ac,bc=col(a,b),col(a,c),col(b,c)
            az,bz,cz=col(a,z),col(b,z),col(c,z)
            aw,bw,cw=col(a,w),col(b,w),col(c,w)
            zw=col(z,w)
            for p in CPS:
                typ=ti.get((p[ab],p[ac],p[bc]))
                if typ is not None:
                    s=9*p[az]+3*p[bz]+p[cz]
                    t=9*p[aw]+3*p[bw]+p[cw]
                    val+=K3[typ][s][t]
                if p[ab]==0:
                    s=3*p[ac]+p[bc];t=3*p[az]+p[bz];u=3*p[aw]+p[bw]
                    val+=K2[s][t][u]
                s=9*p[ab]+3*p[ac]+p[bc];t=9*p[az]+3*p[aw]+p[zw]
                val+=K1[s][t]
        vals.append(val)
    assert (len(vals),min(vals),max(vals))==(142,17454982363220,30604411001062566)
    print('UPPER: term counts',dict(Counter(t[0] for t in terms)),'orbits',len(vals),'min/max',min(vals),max(vals),flush=True)

if __name__=='__main__':
    verify_exception(1)
    verify_exception(3)
    verify_high()
    verify_upper()
    print('ALL THREE CERTIFICATES VERIFIED BY EXACT INTEGER ARITHMETIC')
