import itertools, math, collections, functools, time, sys
from collections import Counter, defaultdict
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import numpy as np
ROOTS=[([3,34,72,80,96],253),([3,34,65,72,80],253),([3,65,66,68,72,80],239),([3,65,68,72,80],266),([3,65,66,72,80],266),([3,65,72,80],293),([3,66,68,80],293),([3,65,66,68,80],266),([3,65,68,80],293),([3,65,66,80],293),([3,65,66,68,72],266),([3,65,68,72],293),([3,65,66,72],293)]
@functools.lru_cache(None)
def decode(v):return bin(v)[3:].translate(str.maketrans('01','ab'))
@functools.lru_cache(None)
def typ(w):return w.count('a'),w.count('b')
@functools.lru_cache(None)
def g(j,s):return 3**s if j==0 else sum(math.comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))
@functools.lru_cache(None)
def score(w):a,b=typ(w);return g(5-a,4-b)
@functools.lru_cache(1<<18)
def cmp(x,y):
    if len(x)>len(y):x,y=y,x
    return y[len(x):] if y.startswith(x) else None

def sp_add(C,R,w):
    S=set(R);q=[]
    def push(x):
        if x=='':return False
        if x is not None and x not in S:S.add(x);q.append(x)
        return True
    for v in C:
        if not push(cmp(v,w)):return None
    for r in R:
        if not push(cmp(r,w)):return None
    for r in q:
        if not push(cmp(r,w)):return None
        for v in C:
            if not push(cmp(r,v)):return None
    return S

def sp(C):
    D=[];R=set()
    for w in C:
        R=sp_add(D,R,w)
        if R is None:return None
        D.append(w)
    return R
ALL=[]
for a in range(1,6):
    for b in range(2,5):
        if (a,b)==(1,2):continue
        for inds in itertools.combinations(range(a+b),a):
            w=['b']*(a+b)
            for i in inds:w[i]='a'
            ALL.append(''.join(w))

def pool(base,excluded=()):
    R=sp(base);assert R is not None
    fixed=Counter(map(typ,base));ex=set(excluded)
    return [w for w in ALL if w not in ex and w not in base and (typ(w)[0] not in (2,3) or not fixed[typ(w)]) and sp_add(base,R,w) is not None],R

def adjbits(base,ws,R0):
    Rs=[sp_add(base,R0,w) for w in ws];adj=[0]*len(ws)
    for i,w in enumerate(ws):
        C=base+[w]
        for j in range(i):
            v=ws[j]
            conflict=(typ(w)==typ(v) and typ(w)[0] in (2,3)) or w.strip('b')==v.strip('b') or sp_add(C,Rs[i],v) is None
            if not conflict:adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def bits(x):
    while x:
        t=x&-x;yield t.bit_length()-1;x^=t

def basic(root):
    ids,L=ROOTS[root];base=list(map(decode,ids));ws,R0=pool(base);t=time.monotonic();adj=adjbits(base,ws,R0)
    print(root,base,L,'pool',len(ws), 'types',Counter(map(typ,ws)),'seconds',time.monotonic()-t,flush=True)
    groups=defaultdict(list)
    for i,w in enumerate(ws):groups[w.strip('b')].append(i)
    print('core upper',sum(max(score(ws[i]) for i in v) for v in groups.values()),'degrees',min(x.bit_count() for x in adj),max(x.bit_count() for x in adj),flush=True)
    return base,L,ws,adj
if __name__=='__main__':
 for r in map(int,sys.argv[1:] or [1,2,3,4,7,10]):basic(r)

# New one-candidate language increments: all occurrences of the same extra
# candidate, not merely the one-occurrence linearization.
def info(w):return (*typ(w),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b')))
def full_counts(base,I=15,T=9):
    pos=[info(w) for w in base if 'a' in w]
    D=np.zeros((I+1,T+1),dtype=np.int64);D[0,:]=1
    for i in range(1,I+1):
        for a,b,l,r in pos:
            if i>=a and b<=T:D[i,b:]+=D[i-a,:T+1-b]
        D[i,:]=np.cumsum(D[i,:])
    G=D.copy();G[:,1:]-=D[:,:-1]
    C=np.zeros_like(D)
    for a,b,l,r in pos:
        if a<=I and b-l-r<=T:C[a,b-l-r]+=1
        for aa,bb,ll,rr in pos:
            s=a+aa;t=b-l+bb-rr
            if s<=I and t<=T:C[s:,t:]+=D[:I+1-s,:T+1-t]
    return D,G,C

def rowcounts(base,ws,I=15,T=9):
    D0,G0,C0=full_counts(base,I,T)
    allD=[];allG=[];allC=[]
    for w in ws:
        D,G,C=full_counts(base+[w],I,T)
        assert np.all(D>=D0) and np.all(G>=G0) and np.all(C>=C0)
        allD.append(D-D0);allG.append(G-G0);allC.append(C-C0)
    capD=np.array([[math.comb(i+t,i) for t in range(T+1)] for i in range(I+1)],dtype=np.int64)
    capG=np.array([[math.comb(i+t-1,i-1) if i else int(t==0) for t in range(T+1)] for i in range(I+1)],dtype=np.int64)
    capC=np.array([[math.comb(i+t-2,i-2) if i>=2 else int(i==1 and t==0) for t in range(T+1)] for i in range(I+1)],dtype=np.int64)
    assert np.all(D0<=capD) and np.all(G0<=capG) and np.all(C0<=capC)
    for name,A,B in [('D',allD,capD-D0),('G',allG,capG-G0),('C',allC,capC-C0)]:
        mat=np.array(A)
        for i in range(1,I+1):
            for t in range(T+1):
                row=mat[:,i,t];rhs=B[i,t]
                assert np.all(row<=rhs),(name,i,t,base,ws[np.argmax(row)])
                yield row,rhs,(name,i,t)

# Exact rational pressure on readable prefixes of candidate dictionary D*.
from fractions import Fraction as F
@functools.lru_cache(maxsize=32)
def automaton(words):
    leaves=set(words);pref={''}
    for w in words:pref.update(w[:i] for i in range(1,len(w)+1))
    idx={};nodes=[];at={}
    for w in sorted(pref,key=lambda w:(-len(w),w)):
        sig=(w in leaves,at.get(w+'a',-1),at.get(w+'b',-1))
        if sig not in idx:idx[sig]=len(nodes);nodes.append(sig)
        at[w]=idx[sig]
    root=at[''];init=frozenset({root})
    @functools.lru_cache(None)
    def step(state,c):
        nxt={nodes[w][c] for w in state};nxt.discard(-1)
        if any(nodes[w][0] for w in nxt):nxt.add(root)
        nxt={w for w in nxt if nodes[w][1]>=0 or nodes[w][2]>=0}
        return frozenset(nxt)
    states=[init];idx={init:0};rows=[]
    for st in states:
        row=[]
        for g in range(11):
            dst=step(st,2)
            if dst:
                if dst not in idx:idx[dst]=len(states);states.append(dst)
                row.append((g,idx[dst]))
            st=step(st,1)
            if not st:break
        else:assert not st or not step(st,2)
        rows.append(row)
    return rows

def certify(rows,x,scale=10**7):
    a,b=x.numerator,x.denominator;maxg=max(g for row in rows for g,_ in row);p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg
    q=[10**9]*len(rows)
    for _ in range(35):
        u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u);q=[max(1,v*10**9//z) for v in u]
    v=[sum(p[g]*q[j] for g,j in row) for row in rows];y=F(min(qi*den*scale//vi for qi,vi in zip(q,v) if vi),scale)
    assert 0<y<=1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v))
    return y

class Relax:
    def __init__(self,ws):
        self.ws=ws;self.n=len(ws);self.sc=np.array([score(w) for w in ws],dtype=np.int64);self.rows=[];self.rhs=[];self.seen=set();self.tags=[]
    def add(self,row,b,tag=''):
        row=np.asarray(row,dtype=np.int64);b=int(b)
        assert b>=0 and np.all(row>=0),(b,tag)
        if int(row.sum())<=b:return False
        key=(row.tobytes(),b)
        if key in self.seen:return False
        self.seen.add(key);self.rows.append(row);self.rhs.append(b);self.tags.append(tag);return True
    def group(self,ids,b=1,tag='clique'):
        if len(ids)<=b:return False
        row=np.zeros(self.n,dtype=np.int64);row[list(ids)]=1;return self.add(row,b,tag)
    def solve(self):
        A=np.array(self.rows);b=np.array(self.rhs);s=np.maximum(A.max(axis=1),b);s=np.maximum(s,1)
        res=linprog(-self.sc.astype(float),A_ub=csr_matrix(A/s[:,None]),b_ub=b/s,bounds=(0,1),method='highs')
        if not res.success:return None,None,None,None
        D=10**18;lam=[max(0,int(round(-v*D/u))) for v,u in zip(res.ineqlin.marginals,s)];red=[D*int(v) for v in self.sc];U=sum(l*int(v) for l,v in zip(lam,b))
        for l,row in zip(lam,A):
            if l:
                for j,v in enumerate(row):red[j]-=l*int(v)
        U+=sum(max(0,z) for z in red)
        return res,U,lam,red

def greedy_group(order,adj):
    gr=[];masks=[]
    for i in order:
        for k,mask in enumerate(masks):
            if not (mask&adj[i]):gr[k].append(i);masks[k]|=1<<i;break
        else:gr.append([i]);masks.append(1<<i)
    return gr

def constraints(base,ws,adj,I=15,T=9):
    import random
    R=Relax(ws);n=R.n;types=list(map(typ,ws));rng=random.Random(926)
    for i in range(30):
        if i%3==0:order=sorted(range(n),key=lambda j:(adj[j].bit_count()+rng.randrange(20),-score(ws[j]),j))
        elif i%3==1:order=sorted(range(n),key=lambda j:(-score(ws[j]),adj[j].bit_count()+rng.randrange(50),j))
        else:order=sorted(range(n),key=lambda j:(rng.random()*n/2+adj[j].bit_count(),j))
        for gr in greedy_group(order,adj):R.group(gr)
    cores=defaultdict(list);by=defaultdict(list)
    for i,w in enumerate(ws):
        cores[w.strip('b')].append(i)
        if types[i][0] in (2,3):by[types[i]].append(i)
    for gr in list(cores.values())+list(by.values()):R.group(gr)
    # Full repeated-candidate occupancy, safe for all selected words.
    for row,rhs,tag in rowcounts(base,ws,I,T):R.add(row,rhs,tag)
    # Exact finite dictionary pressure; the LP is merely a multiplier oracle.
    rows=automaton(tuple(sorted(base+ws)));scale=10**9
    for x in [F(2,3)]+[F(i,100) for i in range(30,93,3)]:
        y=certify(rows,x);budget=1-sum(x**a*y**b for a,b in map(typ,base))
        assert budget>=0
        R.add([int(scale*x**a*y**b) for a,b in types],int(scale*budget),('p',str(x),str(y)))
    fixed=Counter(map(typ,base));ts=sorted(set(types)|set(fixed));comb=math.comb
    for a,t in ts:
        for b,u in ts:
            if b<a or u<t or (a,t)==(b,u):continue
            M=(comb(b-a+u-t,b-a)+1)//2;cap=comb(b+u,b)-M*fixed[a,t]-fixed[b,u]
            R.add([M if it==(a,t) else int(it==(b,u)) for it in types],cap,'translate')
    return R

def cuts(R,adj,frac,limit=60):
    n=R.n;V=[i for i in range(n) if frac[i]>1e-8];mask=sum(1<<i for i in V);old=len(R.rows)
    for mode in range(4):
        if mode==0:order=sorted(V,key=lambda v:-frac[v])
        elif mode==1:order=sorted(V,key=lambda v:-frac[v]/max(1,(adj[v]&mask).bit_count()))
        elif mode==2:order=sorted(V,key=lambda v:-frac[v]*(n-(adj[v]&mask).bit_count()))
        else:order=sorted(V,key=lambda v:((adj[v]&mask).bit_count(),-frac[v]))
        for start in [-1]+order[:limit]:
            gr=[];avail=mask
            if start>=0:gr=[start];avail&=~(adj[start]|(1<<start))
            for v in order:
                if (avail>>v)&1:gr.append(v);avail&=~(adj[v]|(1<<v))
            if sum(frac[v] for v in gr)>1.00001:
                assert all(not ((adj[i]>>j)&1) for i,j in itertools.combinations(gr,2));R.group(gr,tag='cut')
    return len(R.rows)-old

def solve_root(root,sel=(),ex=(),I=15,T=9,rounds=10,verbose=True):
    ids,L=ROOTS[root];base=list(map(decode,ids))+list(sel);L-=sum(map(score,sel));ws,R0=pool(base,ex);adj=adjbits(base,ws,R0)
    if not ws:return base,L,ws,adj,None,None,0,[],[]
    R=constraints(base,ws,adj,I,T)
    for it in range(rounds+1):
        res,U,lam,red=R.solve();assert res is not None
        delta=U-(L+1)*10**18
        if verbose:print('root',root,'base',base,'pool',len(ws),'rows',len(R.rows),'round',it,'bound',U/10**18,'threshold',L+1,'fix',sum(v>delta for v in red),sum(v<-delta for v in red),flush=True)
        if delta<0 or it==rounds or not cuts(R,adj,res.x):break
    return base,L,ws,adj,R,res,U,lam,red

def close(root,sel=(),ex=(),maxnodes=100,rounds=5,trace=None,I=15,T=9):
    start=time.monotonic();stats=Counter();seen=set();rootbase=list(map(decode,ROOTS[root][0]));budget=ROOTS[root][1];D=10**18
    def rec(sel,ex,depth):
        stats['nodes']+=1;stats['depth']=max(stats['depth'],depth)
        if stats['nodes']>maxnodes:return False
        key=(tuple(sorted(sel)),tuple(sorted(ex)))
        if key in seen:return True
        base=rootbase+list(sel);L=budget-sum(map(score,sel))
        if sp(base) is None or any(n>1 for (a,b),n in Counter(map(typ,base)).items() if a in (2,3)):
            stats['collision']+=1;return True
        if L<0:
            print('NEGATIVE WITNESS',root,base,L,flush=True);stats['witness']+=1;return False
        base,L,ws,adj,R,res,U,lam,red=solve_root(root,sel,ex,I,T,rounds,False)
        delta=U-(L+1)*D
        if delta<0:
            stats['dual']+=1
            if trace is not None:trace.write(repr((sel,sorted(ex),U,L,'bound'))+'\n')
            seen.add(key);return True
        if not ws:return True
        fo=[w for w,v in zip(ws,red) if v< -delta];fi=[w for w,v in zip(ws,red) if v>delta]
        if fo or fi:
            stats['fixed_out']+=len(fo);stats['fixed_in']+=len(fi)
            if trace is not None:trace.write(repr((sel,sorted(ex),U,L,'fix',fi,fo))+'\n')
            ok=rec(list(sel)+fi,set(ex)|set(fo),depth+1)
            if ok:seen.add(key)
            return ok
        options=[];mandatory=[];n=len(ws)
        for row,b,l in zip(R.rows,R.rhs,lam):
            if b!=1 or int(row.max())!=1:continue
            group=list(map(int,np.flatnonzero(row)));p=sum(res.x[i] for i in group)
            if len(group)<2:continue
            if any((adj[i]>>j)&1 for i,j in itertools.combinations(group,2)):continue
            if l>delta:mandatory.append((len(group),-l,group));continue
            if p<1e-8:continue
            W=sum(score(ws[i])*res.x[i] for i in group);conflict=sum((n-adj[i].bit_count())*res.x[i] for i in group)/max(p,1e-10)
            a=min(typ(ws[i])[0] for i in group);priority=(6-a)**1.5*W*(1+conflict/max(1,n))/(1+len(group)*0.45)
            options.append((priority,group))
        if mandatory:_,_,group=min(mandatory);must=True
        elif options:_,group=max(options,key=lambda x:x[0]);must=False
        else:group=[max(range(n),key=lambda i:(min(res.x[i],1-res.x[i])*score(ws[i]),score(ws[i])))];must=False
        wgroup=[ws[i] for i in group];newex=set(ex)|set(wgroup);stats['splits']+=1;stats['mandatory']+=int(must)
        if trace is not None:trace.write(repr((sel,sorted(ex),U,L,'split',must,wgroup))+'\n')
        if not must and not rec(sel,newex,depth+1):return False
        for i in sorted(group,key=lambda i:-res.x[i]):
            if not rec(list(sel)+[ws[i]],newex,depth+1):return False
        seen.add(key);return True
    ok=rec(list(sel),set(ex),0);return {'ok':ok,'root':root,'selected0':list(sel),'excluded0':list(ex),'stats':dict(stats),'seconds':round(time.monotonic()-start,3)}

def tasks(root):
    base=list(map(decode,ROOTS[root][0]));ws,_=pool(base);low=sorted((w for w in ws if typ(w)[0]<=3),key=lambda w:(typ(w),w))
    yield root,'none',(),tuple(low)
    for i,w in enumerate(low):yield root,'low'+str(i),(w,),tuple(low[:i])
