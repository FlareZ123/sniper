"""Coupled Boolean-atom hypergeometric majorants. All accepted bounds are integers.
The preceding Agent17 modules supply exact signed polynomial tables, not conclusions.
"""
from rank5_joint_sample_agent17 import *
from rank5_poly_axis_agent17 import poly_tables
from pathlib import Path
import json, os

W=2**40

@lru_cache(maxsize=32)
def atom_structure(caps,N,k,groups):
    alpha=vectors(caps,k); assert alpha
    D=C(N,k); offset=0; row=0; ii=[]; jj=[]; vv=[]; data=[]; colmap=[]
    for group in groups:
        atoms=defaultdict(list)
        for i in range(len(caps)):
            atoms[sum(((m>>i)&1)<<j for j,m in enumerate(group))].append(i)
        keys=tuple(sorted(atoms)); ac=tuple(sum(caps[i] for i in atoms[key]) for key in keys)
        sample=vectors(ac,k); population=vectors(ac,N); pos={v:j for j,v in enumerate(sample)}
        colmap.append(np.array([pos[tuple(sum(a[i] for i in atoms[key]) for key in keys)] for a in alpha],dtype=np.int32)+offset)
        rows=[]
        for pop in population:
            ids=[]; weights=[]
            for j,s in enumerate(sample):
                w=1
                for P,T in zip(pop,s):w*=C(P,T)
                if w:ids.append(j);weights.append(w)
            assert sum(weights)==D
            pc=tuple(sum(pop[i] for i,key in enumerate(keys) if key>>j&1) for j in range(len(group)))
            rows.append((pc,tuple(ids),tuple(weights)))
            for j,w in zip(ids,weights):ii.append(row);jj.append(offset+j);vv.append(-w/D)
            row+=1
        data.append((group,offset,len(sample),rows));offset+=len(sample)
    counts=np.stack(colmap,axis=1);na=len(alpha);ng=len(groups)
    ri=np.repeat(np.arange(row,row+na,dtype=np.int32),ng+1)
    ci=np.column_stack((counts,np.full(na,offset,dtype=np.int32))).ravel()
    va=np.ones((na,ng+1));va[:,-1]=-1
    A=coo_matrix((np.concatenate((vv,va.ravel())),(np.concatenate((ii,ri)),np.concatenate((jj,ci)))),shape=(row+na,offset+1)).tocsr()
    obj=np.zeros(offset+1);obj[-1]=1
    return data,counts,A,obj,D,row

def values(data,tab):
    return [[sum(tab[m][s] for m,s in zip(g,pc)) for pc,_,_ in rows] for g,_,_,rows in data]

def check(caps,N,k,tab,groups,coeff,repair=False):
    assert sorted(m for g in groups for m in g)==sorted(tab)
    data,counts,A,obj,D,nr=atom_structure(caps,N,k,groups)
    assert len(coeff)==A.shape[1]-1
    result=[]
    for (group,off,w,rows),fs in zip(data,values(data,tab)):
        c=list(coeff[off:off+w]); slack=[sum(c[j]*b for j,b in zip(ids,ws))-D*f for (_,ids,ws),f in zip(rows,fs)]
        if repair:
            delta=-(min(slack)//D);c=[x+delta for x in c]
        assert all(sum(c[j]*b for j,b in zip(ids,ws))>=D*f for (_,ids,ws),f in zip(rows,fs))
        result.extend(c)
    if sum(max(abs(result[off+j]) for j in range(w)) for _,off,w,_ in data)<2**63:
        bound=int(np.array(result,dtype=np.int64)[counts].sum(axis=1).max())
    else:bound=max(sum(result[int(j)] for j in row) for row in counts)
    return bound,result

ACTIVE={}
def propose(caps,N,k,tab,groups,limit=15):
    data,counts,A,obj,D,nr=atom_structure(caps,N,k,groups)
    scale=max(1,max(abs(v) for f in tab.values() for v in f));rhs=np.zeros(A.shape[0]);fvals=values(data,tab)
    rhs[:nr]=[-v/scale for f in fvals for v in f]; ranges=[];o=0
    for g,_,_,rows in data:ranges.append((o,o+len(rows),len(g)));o+=len(rows)
    key=(caps,N,k,groups);active=set(ACTIVE.get(key,()))
    if not active:
        for a,b,n in ranges:
            step=1 if n==1 else max(1,(b-a)//40);active.update(range(a,b,step));active.add(b-1)
    samples=np.arange(nr,A.shape[0],dtype=np.int32);best=None
    for _ in range(limit):
        select=np.concatenate((np.array(sorted(active),dtype=np.int32),samples))
        sol=linprog(obj,A_ub=A[select],b_ub=rhs[select],bounds=(None,None),method='highs')
        if not sol.success or not np.all(np.isfinite(sol.x)):
            if len(active)==nr:break
            active.update(range(nr));continue
        guess=list(map(int,np.rint(sol.x[:-1]*scale)));r=check(caps,N,k,tab,groups,guess,True)
        if best is None or r[0]<best[0]:best=r
        if r[0]<0:break
        excess=(A[:nr]@sol.x)-rhs[:nr];added=0
        for a,b,n in ranges:
            if n==1:continue
            v=excess[a:b].copy();v[v<1e-10]=0
            for i in np.flatnonzero(v>0):
                if a+int(i) in active:v[i]=0
            I=np.flatnonzero(v>0)
            if len(I)>16:I=I[np.argpartition(v[I],-16)[-16:]]
            for i in I:active.add(a+int(i));added+=1
        if not added:break
    ACTIVE[key]=active
    return best

def pivot_exact(core,lo,hi,M,z):
    x=center(lo,hi,M);R=D=F(0)
    for m,k,c in terms(core):
        e=msum(x,m)-k;w=c*z**e;R+=w;D+=e*w
    assert R>0
    return F(round(256*D/R),256)

def point_tables(core,lo,hi,M,z,p):
    cap=tuple(h-l for l,h in zip(lo,hi));N=M-sum(lo);rev=sum(cap)-N<N
    if rev:N=sum(cap)-N
    free=[i for i,c in enumerate(cap) if c];caps=tuple(cap[i] for i in free);full=(1<<len(free))-1
    val=[W*z**e*(4+(1-z)**2*((e-p)**2+e-M)) for e in range(M+1)]
    tab=defaultdict(lambda:[0]*(N+1))
    for m,k,c in terms(core):
        off=msum(hi if rev else lo,m)-k;sm=sum(1<<j for j,i in enumerate(free) if m>>i&1);sgn=-1 if rev else 1
        if sm>full^sm:sm^=full;off+=sgn*N;sgn=-sgn
        L=max(0,N-msum(caps,full^sm));H=min(N,msum(caps,sm))
        for t in range(L,H+1):
            e=off+sgn*t;assert 0<=e<=M;a=val[e]*c;tab[sm][t]+=ceildiv(a.numerator,a.denominator)
    return caps,N,dict(tab)

def groups_for(caps,N,tab):
    full=(1<<len(caps))-1
    def nonlinear(m):
        L=max(0,N-msum(caps,full^m));H=min(N,msum(caps,m));f=tab[m]
        if H-L<2:return 0
        return max(abs((H-L)*f[s]-(H-s)*f[L]-(s-L)*f[H]) for s in range(L,H+1))/(H-L)
    order=sorted(tab,key=lambda m:(-nonlinear(m),m));out=[]
    while order:
        m=order.pop(0)
        if not nonlinear(m) or not order:out.append((m,));continue
        def score(n):
            if not nonlinear(n):return -1
            cs=[msum(caps,m&n),msum(caps,m&(full^n)),msum(caps,n&(full^m)),msum(caps,full^(m|n))]
            return nonlinear(n)/(max(1,np.prod([min(N,c)+1 for c in sorted(cs)[:-1]]))**0.4)
        n=max(order,key=score)
        if score(n)<=0:out.append((m,));continue
        order.remove(n);out.append(tuple(sorted((m,n))))
    return tuple(out)

GRID=[F(x,1000) for x in (500,600,700,740,760,780,790,800,810,820,830,840,850,860,870,880,890,900,907,913,920)]+[F(949,1024)]

def replay(payload,complete=True):
    core=payload['core'];M=payload['M'];lo=tuple(payload['lo']);hi=tuple(payload['hi']);K=payload['K'];end=F(1,2);cnt=paired=0;worst=-10**100
    for c in sorted(payload['certs'],key=lambda c:F(c['a'])):
        a,b,u,v=map(F,[c[key] for key in ('a','b','u','v')]);assert a==end and a<b;end=b
        caps,N,tab=poly_tables(core,lo,hi,M,a,b,u,v,K);assert sorted(i[0] for i in c['data'])==list(range(K+1))
        for i,k,g,bnd,coeff in c['data']:
            g=tuple(tuple(gg) for gg in g);r=check(caps,N,k,tab[i],g,coeff);assert r[0]==bnd and bnd<0
            worst=max(worst,bnd);cnt+=1;paired+=int(any(len(gg)>1 for gg in g))
    if complete:assert end==F(949,1024)
    assert payload['count']==count(tuple(h-l for l,h in zip(lo,hi)),M-sum(lo))
    print('REPLAY',core,M,'through',end,'count',payload['count'],'coefficients',cnt,'paired',paired,'worst',worst,flush=True)
    return end

def generate(core,M,lo,hi,path,K=6,max_new=100,usepair=True):
    p=pivot_exact(core,lo,hi,M,F(4,5));caps,N,t=point_tables(core,lo,hi,M,F(4,5),p);g=groups_for(caps,N,t);single=tuple((m,) for m in t)
    path=Path(path);payload={'core':core,'M':M,'lo':lo,'hi':hi,'K':K,'count':count(tuple(h-l for l,h in zip(lo,hi)),M-sum(lo)),'certs':[],'full':False}
    if path.exists():
        old=json.loads(path.read_text());assert (old['core'],old['M'],tuple(old['lo']),tuple(old['hi']),old['K'])==(core,M,lo,hi,K);payload=old
    done={(F(c['a']),F(c['b'])) for c in payload['certs']};new=0
    for a,b in zip(GRID,GRID[1:]):
        if (a,b) in done:continue
        if new>=max_new:break
        p1=pivot_exact(core,lo,hi,M,a);p2=pivot_exact(core,lo,hi,M,b);v=(p2-p1)/(b-a);u=p1-v*a
        caps,N,tab=poly_tables(core,lo,hi,M,a,b,u,v,K);data={}
        configs=((3,single),(4,single),(4,g),(3,g)) if usepair else ((3,single),(4,single))
        for k,groups in configs:
            k=min(k,N);results={}
            for i in [0,K]+sorted(range(1,K),key=lambda j:abs(j-K/2)):
                if i in data and i not in (0,K):continue
                r=None
                if i not in (0,K) and 0 in results and K in results:
                    guess=[round(F((K-i)*x+i*y,K)) for x,y in zip(results[0][1],results[K][1])];r=check(caps,N,k,tab[i],groups,guess,True)
                    if r[0]>=0:r=None
                if r is None:r=propose(caps,N,k,tab[i],groups)
                if r is not None and r[0]<0:
                    results[i]=r;data.setdefault(i,(i,k,groups,r[0],r[1]))
                elif i not in data:break
            if len(data)==K+1:break
        if len(data)!=K+1:raise RuntimeError(('uncertified interval',core,M,a,b,len(data)))
        payload['certs'].append({'a':str(a),'b':str(b),'u':str(u),'v':str(v),'data':[data[i] for i in range(K+1)]});new+=1
        payload['full']=len(payload['certs'])==len(GRID)-1
        tmp=path.with_suffix('.tmp');tmp.write_text(json.dumps(payload,separators=(',',':'))+'\n');os.replace(tmp,path)
        print('PASS',core,M,a,b,max(r[3] for r in data.values()),flush=True)
    if payload['full']:replay(payload)

if __name__=='__main__':
    if sys.argv[1]=='replay':replay(json.loads(Path(sys.argv[2]).read_text()));sys.exit()
    core=int(sys.argv[1]);M=int(sys.argv[2]);mark=int(sys.argv[3]);L=int(sys.argv[4]);p=len(SIGNATURES[core]);lo=(1,2,mark)+(1,)*(p-3);hi=(1,2,mark)+(L,)*(p-3)
    generate(core,M,lo,hi,sys.argv[5],max_new=int(sys.argv[6]) if len(sys.argv)>6 else 100,usepair=L>=mark)
