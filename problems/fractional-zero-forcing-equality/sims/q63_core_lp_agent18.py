"""Exact dual certificate discovery for Q6.3 edit balls, Z<=3."""
import sys,json,time,itertools,collections
from fractions import Fraction as Q
import numpy as np
from scipy.optimize import linprog
from functools import lru_cache

N=6
pairs=list(itertools.combinations(range(N),2))

def signatures(d,p):
    n=len(p);D=[0]*N;J=[0]*N
    for i,(a,b) in enumerate(pairs):
        if d>>i&1:D[a]|=1<<b;D[b]|=1<<a
    for j,e in enumerate(p):
        a,b=pairs[e];J[a]|=1<<j;J[b]|=1<<j
    S=[]
    for c in range(1<<N):
        must=0
        for i in range(N):
            if c>>i&1:must|=J[i]
        free=(1<<n)-1-must;x=free
        while True:
            h=x|must
            if (c or h) and all(c>>i&1 or (D[i]&c).bit_count()+(J[i]&h).bit_count()!=1 for i in range(N)):
                S.append((c,h))
            if x==0:break
            x=(x-1)&free
    return S

def matrix(S,p):
    rows=[]
    for i in range(N):rows.append([c>>i&1 for c,h in S])
    for j in range(len(p)):rows.append([h>>j&1 for c,h in S])
    for j,e in enumerate(p):
        for a in pairs[e]:rows.append([(h>>j&1)-(c>>a&1) for c,h in S])
    return np.array(rows,dtype=int),np.array([1]*N+[2]*len(p)+[1]*(2*len(p)),dtype=int)

def rat(x):return Q(float(x)).limit_denominator(1000000)
def compress(y):return [[i,str(v)] for i,v in enumerate(y) if v]
def dot(y,v):return sum(a*int(b) for a,b in zip(y,v))

def certify_max(R,A,b,k):
    y=[rat(-v) for v in R.ineqlin.marginals]
    assert all(v>=0 for v in y) and dot(y,b)<k and all(dot(y,col)>=1 for col in A.T),(R.fun,y)
    return ['upper',compress(y)]

def certify_min(R,A,b,j,k):
    y=[rat(-v) for v in R.ineqlin.marginals];l=rat(R.eqlin.marginals[0])
    assert all(v>=0 for v in y) and l*k-dot(y,b)>=2 and all(l-dot(y,col)<=int(col[N+j]) for col in A.T),(R.fun,l,y)
    return ['sat',j,str(l),compress(y)]

def rational_point(R,A,b,k):
    x=[rat(v) for v in R.x]
    assert all(v>=0 for v in x) and sum(x)==k and all(dot(x,row)<=int(cap) for row,cap in zip(A,b)),x
    return x

def examine(d,p,pars,k=3):
    S=signatures(d,p);A,b=matrix(S,p);ones=np.ones(len(S))
    mismatch=[]
    for j,e in enumerate(p):
        a,z=pairs[e]
        mismatch.append([((h>>j)&1,((c>>a)^(c>>z))&1) for c,h in S])
    @lru_cache(None)
    def screen(ids):
        M=A[:,ids]
        if not ids:return ('upper',['empty'])
        o=ones[:len(ids)]
        R=linprog(-o,A_ub=M,b_ub=b,bounds=(0,None),method='highs')
        if not R.success:raise RuntimeError(R.message)
        if -R.fun<k-1e-8:return ('upper',certify_max(R,M,b,k))
        sat=[];pts=[]
        for j in range(len(p)):
            R=linprog(M[N+j],A_ub=M,b_ub=b,A_eq=[o],b_eq=[k],bounds=(0,None),method='highs')
            assert R.success,(d,p,ids,j,R.message)
            if R.fun>=2-1e-8:sat.append(certify_min(R,M,b,j,k))
            else:pts.append(rational_point(R,M,b,k))
        if not pts:
            R=linprog(np.zeros(len(ids)),A_ub=M,b_ub=b,A_eq=[o],b_eq=[k],bounds=(0,None),method='highs')
            pts.append(rational_point(R,M,b,k))
        return ('sat',sat,pts)
    out=[]
    for par in pars:
        ids=tuple(range(len(S)));trace=[]
        while True:
            res=screen(ids)
            if res[0]=='upper':
                trace.append(res[1]);out.append([par,trace]);break
            newids=ids
            for cert in res[1]:
                j=cert[1];q=par>>j&1
                nxt=tuple(i for i in newids if mismatch[j][i]!=(1,1-q))
                if nxt!=newids:
                    trace.append(cert);newids=nxt
            if newids!=ids:
                ids=newids;continue
            pts=res[2];x=[sum(col)/len(pts) for col in zip(*pts)];M=A[:,ids]
            assert sum(x)==k and all(dot(x,row)<=int(cap) for row,cap in zip(M,b))
            w=[dot(x,row) for row in M[N:N+len(p)]]
            print('WITNESS',d,p,par,'mass',k,'W',list(map(str,w)),flush=True)
            witness={'d':d,'p':p,'par':par,'k':k,'x':[[*S[i],str(v)] for i,v in zip(ids,x) if v], 'saturated':[j for j,v in enumerate(w) if v==2], 'trace':trace}
            return out,witness
    return out,None

def main():
    f=sys.argv[1];out=sys.argv[2];t=time.time();tot=0;st=collections.Counter()
    with open(f) as fi,open(out,'w') as fo:
        for i,line in enumerate(fi):
            a=list(map(int,line.split()));d,n=a[:2];p=tuple(a[2:2+n]);seed,c=a[2+n:4+n];pars=a[4+n:];assert c==len(pars)
            res,wit=examine(d,p,pars)
            if wit:
                wit['seed']=seed;json.dump(wit,open(out+'.witness','w'),indent=2);raise SystemExit('Candidate: inspect exact length lift and seed process')
            for par,tr in res:st[len(tr)-1]+=1
            fo.write(json.dumps([d,p,res],separators=(',',':'))+'\n');tot+=len(res)
            if i%100==99:print('i',i+1,'parities',tot,'certs',dict(st),'elapsed',round(time.time()-t,1),flush=True)
    print('DONE cores',i+1,'parities',tot,'certs',dict(st),'elapsed',round(time.time()-t,1),flush=True)
if __name__=='__main__':main()
