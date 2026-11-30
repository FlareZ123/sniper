"""Exact rational dual certificates for strict limited augmentation, width five.
Python 3.11+, scipy 1.17.0. Do not run with -O. Solver output is candidate
data only; every upper-bound inequality is checked in rational arithmetic.
Optionally supply a JSON output path to retain all generated certificates.
"""
import itertools as it, numpy as np
from fractions import Fraction as Q
from scipy.optimize import linprog
from scipy.sparse import coo_matrix,vstack,hstack,csr_matrix
import json,sys,math

def orbits(n,k=3):
    T=[sum(1<<i for i in t) for t in it.combinations(range(n),3)];idx={t:i for i,t in enumerate(T)}
    ps=[tuple(idx[sum(1<<p[i] for i in range(n) if t>>i&1)] for t in T) for p in it.permutations(range(n))]
    remain=set(range(k**len(T)));reps=[]
    while remain:
        a=min(remain);dig=[a//k**i%k for i in range(len(T))];reps.append(tuple(dig))
        for p in ps:remain.discard(sum(dig[i]*k**p[i] for i in range(len(T))))
    return T,reps

def build(n,T,status,slope=None,nd=False,mtotal=None):
    # status 0=absent,1=unique,2=repeated,3=unknown (absent or unique).
    # Relax lower counts for 2; cap 1 or 3. Status 3 permits either type of match.
    ss=dict(zip(T,status)); U=[t for t in T if ss[t] in (1,3)]
    sets=[S for S in range(1,1<<n) if all(not (ss[t]==0 and S&t==t) for t in T)]
    cols={S:[j for j in range(n) if S>>j&1] for S in range(1<<n)}
    singles=slope is None and mtotal is None
    Bs=[B for B in sets if B.bit_count()<= (1 if singles else 2)]
    ep=[(S,j) for S in sets for j in cols[S]]; pairs=[B for B in Bs if B.bit_count()==2]
    eqnames=[('balance',*a) for a in ep]+[('base',B) for B in pairs]
    if singles or mtotal is not None:eqnames.append(('total',))
    ineqnames=[('unique',t) for t in U]
    en={a:i for i,a in enumerate(eqnames)}; un={a:i for i,a in enumerate(ineqnames)}
    beq=[0]*len(ep)+[1]*len(pairs)+([1 if singles else mtotal] if singles or mtotal is not None else [])
    bub=[1]*len(U)
    names=[]; E=[];V=[];c=[]
    def var(name,e,u,cc):names.append(name);E.append(e);V.append(u);c.append(cc)
    for S in sets:
        for B in Bs:
            if S&B!=B:continue
            e={en['balance',S,j]:-1 for j in cols[S] if not B>>j&1}
            if B.bit_count()==2:e[en['base',B]]=1
            if singles or mtotal is not None:e[en['total',]]=1
            u={un['unique',t]:1 for t in U if S&t==t}
            var(('x',B,S),e,u,-slope[0] if slope else 0)
    for i,(S,j) in enumerate(ep):
        for Tt,q in ep[i+1:]:
            if S==Tt:
                if nd or S.bit_count()<3:continue
                if any(ss[(1<<j)|(1<<q)|(1<<l)] not in (1,3) for l in cols[S] if l not in (j,q)):continue
            elif j==q:
                if nd or S&Tt!=1<<j:continue
            else:
                if S>>q&1 and Tt>>j&1:continue
                ok=True
                for l in cols[S&Tt]:
                    if l in (j,q):continue
                    t=(1<<j)|(1<<q)|(1<<l);lim=int(t&S==t or t&Tt==t)
                    if ss[t]!=3 and ss[t]>lim:ok=False;break
                if not ok:continue
            var(('y',S,j,Tt,q),{en['balance',S,j]:1,en['balance',Tt,q]:1},{},slope[1] if slope else 1)
    def mat(L,rows):
        ii=[];jj=[];vv=[]
        for j,d in enumerate(L):
            for i,a in d.items():ii.append(i);jj.append(j);vv.append(a)
        return coo_matrix((vv,(ii,jj)),shape=(rows,len(names)),dtype=float).tocsc()
    return names,E,V,c,eqnames,ineqnames,beq,bub,mat(E,len(beq)),mat(V,len(bub))

def solve(n,T,status,slope=None,nd=False,mtotal=None):
    names,E,V,c,eqnames,ineqnames,b,d,A,B=build(n,T,status,slope,nd,mtotal)
    res=linprog(-np.array(c),A_ub=B if d else None,b_ub=d if d else None,A_eq=A,b_eq=b,bounds=(0,None),method='highs')
    if not res.success: return None,res.message,None,None
    yy=[Q(float(-v)).limit_denominator(100000) for v in res.eqlin.marginals]
    zz=[Q(float(-v)).limit_denominator(100000) for v in res.ineqlin.marginals]
    assert all(v>=0 for v in zz)
    for ee,vv,cc in zip(E,V,c):
        assert sum(yy[i]*a for i,a in ee.items())+sum(zz[i]*a for i,a in vv.items())>=cc
    bound=sum(v*a for v,a in zip(yy,b))+sum(v*a for v,a in zip(zz,d))
    assert abs(float(bound)+res.fun)<1e-6
    sol={name:Q(float(v)).limit_denominator(100000) for name,v in zip(names,res.x) if v>1e-8}
    return bound,([str(v) for v in yy],[str(v) for v in zz]),sol,(eqnames,ineqnames)

def branch_proof(n,T,status,m,target):
    names,E,V,c,en,un,b,d,A,B=build(n,T,status,mtotal=m)
    # Phase-I: all inequalities share one artificial slack t >= 0.
    # Original feasibility implies t=0. A verified rational dual with negative
    # upper bound on -t certifies infeasibility. Split integral variables otherwise.
    N=len(c); base=vstack([A,-A,B,csr_matrix(-np.array(c).reshape(1,-1))]).tocsr()
    rhs0=np.array([*b,*[-x for x in b],*d,-target],dtype=int)
    c1=np.zeros(N+1);c1[-1]=1
    nodes=0; leaves=0;maxdepth=0
    def go(lo,hi,depth):
        nonlocal nodes,leaves,maxdepth
        nodes+=1;maxdepth=max(maxdepth,depth)
        ii=[];jj=[];vv=[];rhs=list(rhs0)
        for i,x in sorted(lo.items()):
            ii.append(len(rhs)-len(rhs0));jj.append(i);vv.append(-1);rhs.append(-x)
        for i,x in sorted(hi.items()):
            ii.append(len(rhs)-len(rhs0));jj.append(i);vv.append(1);rhs.append(x)
        M=vstack([base,coo_matrix((vv,(ii,jj)),shape=(len(rhs)-len(rhs0),N))]).tocsc()
        M=hstack([M,csr_matrix(-np.ones((len(rhs),1)))]).tocsc()
        res=linprog(c1,A_ub=M,b_ub=rhs,bounds=(0,None),method='highs')
        assert res.success, res.message
        if res.fun>1e-8:
            y=[Q(float(-v)).limit_denominator(100000) for v in res.ineqlin.marginals]
            assert all(v>=0 for v in y)
            for j in range(N+1):
                a=sum(y[i]*int(v) for i,v in zip(M.indices[M.indptr[j]:M.indptr[j+1]],M.data[M.indptr[j]:M.indptr[j+1]]))
                assert a>=(-1 if j==N else 0)
            bd=sum(a*b for a,b in zip(y,rhs));assert bd<0
            leaves+=1
            return ['leaf',str(bd),[str(v) for v in y]]
        fr=[(i,x) for i,x in enumerate(res.x[:-1]) if abs(x-round(x))>1e-7]
        if not fr:
            vals=np.rint(res.x[:-1]).astype(int)
            assert np.all(base@vals<=rhs0)
            raise ValueError('integer witness',m,status,[(a,int(x)) for a,x in zip(names,vals) if x])
        i,x=max(fr,key=lambda a:(names[a[0]][0]=='x',min(a[1]%1,1-a[1]%1)))
        k=math.floor(x)
        assert lo.get(i,0)<=k<hi.get(i,m+1)
        return ['split',i,k,go(lo,{**hi,i:k},depth+1),go({**lo,i:k+1},hi,depth+1)]
    tree=go({}, {},0)
    print('done',m,target,'nodes',nodes,'leaves',leaves,'depth',maxdepth,flush=True)
    return tree

def verify_witness(w):
    m=w['m'];B=w['base'];E=w['edges'];assert len(B)==m
    assert all(1<=b<32 and 1<=b.bit_count()<=2 for b in B)
    assert sum(b.bit_count() for b in B)==m+10
    assert all((a&b).bit_count()<=1 for a,b in it.combinations(B,2))
    occ=B.copy();seen=set()
    for a,b in E:
        i,j=divmod(a,5);p,q=divmod(b,5)
        assert 0<=a<5*m and 0<=b<5*m and i!=p and j!=q
        for x in [a,b]:
            r,s=divmod(x,5);assert x not in seen and not (B[r]>>s&1)
            seen.add(x);occ[r]|=1<<s
    for a,b in E:
        i,j=divmod(a,5);p,q=divmod(b,5)
        assert not (occ[i]>>q&1 and occ[p]>>j&1)
        for l in range(5):
            if l in (j,q) or not (occ[i]>>l&1 and occ[p]>>l&1):continue
            t=(1<<j)|(1<<q)|(1<<l)
            assert all(k in (i,p) or S&t!=t for k,S in enumerate(occ))
    assert len(E)==(9*m-38)//8-int(m in (14,15,17,23))

def main():
    assert __debug__, 'Run with assertions enabled'
    T,states=orbits(5,3);assert len(states)==792
    intercept=[];allcert=[]
    for s in states:
        b,cert,_,_=solve(5,T,s,(9,8));assert b is not None and b<=-38
        intercept.append((s,b));allcert.append([s,str(b),cert])
    assert max(b for s,b in intercept)==-38
    print('792 rational duals prove 8F <= 9m-38',flush=True)
    exceptions=[]
    for m,k in [(14,11),(15,12),(17,14),(23,21)]:
        cases=[];cand=[]
        for s,b in intercept:
            if b<8*k-9*m:continue
            bd,cert,_,_=solve(5,T,s,mtotal=m);assert bd is not None
            if bd<k:cases.append([s,str(bd),cert])
            else:cand.append(s)
        assert cand==([] if m in [14,15] else [(2,2,0,2,0,2,2,2,0,0)])
        print('exception',m,'LP leaves',len(cases),'branch cases',len(cand),flush=True)
        branches=[[s,branch_proof(5,T,s,m,k)] for s in cand]
        exceptions.append([m,k,cases,branches])
    from pathlib import Path
    ws=json.loads(Path(__file__).with_name('five_witnesses.json').read_text())
    assert sorted(w['m'] for w in ws)==list(range(11,22))+[23,25,27,29]
    for w in ws:verify_witness(w)
    print('All 15 nondegenerate witnesses validated',flush=True)
    if len(sys.argv)>1:
        Path(sys.argv[1]).write_text(json.dumps({'intercept':allcert,'exceptions':exceptions},separators=(',',':')))
if __name__=='__main__':main()
