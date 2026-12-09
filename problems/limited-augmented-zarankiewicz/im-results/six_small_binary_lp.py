"""Finite six-column row-type relaxation with maximal base constraints.
All upper bounds are rationally checked; run with assertions enabled.
"""
import itertools as it, numpy as np, math, sys, json
from scipy.sparse import coo_matrix
from scipy.optimize import linprog
from fractions import Fraction as Q
from pathlib import Path
T=[sum(1<<i for i in t) for t in it.combinations(range(6),3)]
P=[sum(1<<i for i in t) for t in it.combinations(range(6),2)]
cols={s:[j for j in range(6) if s>>j&1] for s in range(1,64)}
pairs={s:[p for p in P if s&p==p] for s in cols}
trips={s:[t for t in T if s&t==t] for s in cols}

def orbits():
    idx={t:i for i,t in enumerate(T)}
    ps=[tuple(idx[sum(1<<p[i] for i in range(6) if t>>i&1)] for t in T) for p in it.permutations(range(6))]
    remain=set(range(1<<len(T)));reps=[]
    while remain:
        a=min(remain);dig=[i for i in range(len(T)) if a>>i&1];reps.append(tuple(2 if a>>i&1 else 3 for i in range(len(T))))
        for p in ps:remain.discard(sum(1<<p[i] for i in dig))
    assert len(reps)==2136
    return reps

def build(status,m,z,missing=None):
    ss=dict(zip(T,status));U=[t for t in T if ss[t] in (1,3)]
    sets=[S for S in cols if all(ss[t]!=0 for t in trips[S])]
    Bs=[B for B in sets if B.bit_count()<=(4 if m==10 else 3)]
    ep=[(S,j) for S in sets for j in cols[S]]
    eqnames=[('balance',*a) for a in ep]+[('total',),('base_size',)]
    ineqnames=[('base_pair',p) for p in P] + [('unique',t) for t in U]
    b=[0]*len(ep)+[m,z];d=[1]*len(P)+[1]*len(U)
    if missing==0:
        eqnames += [('base_pair_eq',p) for p in P];b += [1]*len(P)
    en={a:i for i,a in enumerate(eqnames)};un={a:i for i,a in enumerate(ineqnames)}
    names=[];E=[];V=[];c=[]
    def var(name,e,u,cc):names.append(name);E.append(e);V.append(u);c.append(cc)
    for S in sets:
        for B in Bs:
            if S&B!=B:continue
            e={en['balance',S,j]:-1 for j in cols[S] if not B>>j&1}
            e[en['total',]]=1;e[en['base_size',]]=B.bit_count()
            u={un['base_pair',p]:1 for p in pairs[B]}
            if missing==0:
                for p in pairs[B]:e[en['base_pair_eq',p]]=1
            u.update({un['unique',t]:1 for t in trips[S] if t in U})
            var(('x',B,S),e,u,0)
    def ok(S,j,R,q):
        if S==R and j!=q:
            if S.bit_count()<3:return False
            return all(ss[(1<<j)|(1<<q)|(1<<l)] in (1,3) for l in cols[S] if l not in (j,q))
        if j==q:
            common=S&R
            if common==1<<j:return S!=R
            if common.bit_count()!=2:return False
            if m%2 or missing==0:return False
            return True
        if S>>q&1 and R>>j&1:return False
        for l in cols[S&R] if S&R else []:
            if l in (j,q):continue
            t=(1<<j)|(1<<q)|(1<<l);lim=int(t&S==t or t&R==t)
            if ss[t]!=3 and ss[t]>lim:return False
        return True
    for i,(S,j) in enumerate(ep):
        for R,q in ep[i:]:
            if not ok(S,j,R,q):continue
            a=en['balance',S,j];bb=en['balance',R,q]
            e={a:1,bb:1} if a!=bb else {a:2}
            var(('y',S,j,R,q),e,{},1)
    def mat(L,rows):
        ii=[];jj=[];vv=[]
        for j,dic in enumerate(L):
            for i,a in dic.items():ii.append(i);jj.append(j);vv.append(a)
        return coo_matrix((vv,(ii,jj)),shape=(rows,len(names)),dtype=float).tocsc()
    return names,E,V,c,eqnames,ineqnames,b,d,mat(E,len(b)),mat(V,len(d))

def lp(dat):
    names,E,V,c,en,un,b,d,A,B=dat
    res=linprog(-np.array(c),A_ub=B,b_ub=d,A_eq=A,b_eq=b,bounds=(0,None),method='highs')
    assert res.success,res.message
    yy=[Q(float(-v)).limit_denominator(1000000) for v in res.eqlin.marginals]
    zz=[Q(float(-v)).limit_denominator(1000000) for v in res.ineqlin.marginals]
    assert all(v>=0 for v in zz)
    for ee,vv,cc in zip(E,V,c):assert sum(yy[i]*a for i,a in ee.items())+sum(zz[i]*a for i,a in vv.items())>=cc
    bd=sum(v*a for v,a in zip(yy,b))+sum(v*a for v,a in zip(zz,d));assert abs(float(bd)+res.fun)<1e-6
    return bd,('dual',[str(v) for v in yy],[str(v) for v in zz]),res.x

Z={10:22,11:24,12:25,13:27,14:28}
def scan(m,states):
    z=Z[m]; best=-1; winners=[];out=[]
    for i,s in enumerate(states):
        d=build(s,m,z,missing=0 if m%2 else None)
        b,c,x=lp(d)
        if b>best:best=b;winners=[]
        if b==best:winners.append(s)
        out.append([s,str(b),c])
        if i%200==0:print(m,i,'best',best,'winners',len(winners),flush=True)
    Path(f'lp-{m}.json').write_text(json.dumps(out,separators=(',',':')))
    print('DONE',m,'best',best,'winners',len(winners),flush=True)

if __name__=='__main__':
    assert __debug__
    m=int(sys.argv[1]);scan(m,orbits())
