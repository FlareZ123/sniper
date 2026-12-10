"""Exact rational dual / clique search for the remaining bb H5 coefficients.
Floating LP is used solely to propose nonnegative multipliers.
"""
from collections import defaultdict,Counter
from itertools import combinations
from fractions import Fraction as Q
from functools import lru_cache
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
import json,concurrent.futures as cf,time,os,sys,math
from fast_graph import graph,dec,valid
from screen import typ,bits,partition,colors
from prepare import g,automaton as wide_dfa,certificate as wide_certificate
import markov_returns as mr
D=10**14;PRICE=10**8


def dfa(W):
    root={}
    for w in W:
        t=root
        for a in w:t=t.setdefault(a,{})
        t['!']=True
    table=[];dic={}
    def sig(t):
        key=tuple(sig(t[a]) if a in t else -1 for a in 'ab')+(int('!' in t),)
        if key not in dic:dic[key]=len(table);table.append(key)
        return dic[key]
    start=sig(root)
    @lru_cache(None)
    def move(st,l):
        out=set()
        for v in st:
            u=table[v][l]
            if u<0:continue
            if table[u][2]:out.add(start)
            if table[u][0]>=0 or table[u][1]>=0:out.add(u)
        return tuple(sorted(out))
    states=[(start,)];idx={states[0]:0};edges=[]
    for st in states:
        ed=[];r=st
        for k in range(12):
            v=move(r,1)
            if v:
                assert k<=10
                if v not in idx:idx[v]=len(states);states.append(v)
                ed.append((k,idx[v]))
            r=move(r,0)
            if not r:break
        else:raise ValueError('unexpected a-run')
        edges.append(ed)
    return edges


def prices(base,V,xs=None):
    if xs is None:xs=[Q(2,3),Q(1,2),Q(11,20),Q(3,5),Q(13,20),Q(7,10),Q(3,4),Q(4,5),Q(17,20),Q(9,10),Q(2,5)]
    ed=dfa(base+V);n=len(ed);rr=[];cc=[];kk=[]
    for i,e in enumerate(ed):
        for k,j in e:rr.append(i);cc.append(j);kk.append(k)
    rr=np.array(rr,dtype=int);cc=np.array(cc,dtype=int);kk=np.array(kk,dtype=int)
    for x in xs:
        p=float(x)**kk;q=np.ones(n)
        for _ in range(50):
            z=np.bincount(rr,weights=p*q[cc],minlength=n);mx=max(z)
            if mx==0:break
            q=np.maximum(z/mx,1e-10)
        q=[max(1,round(v*10**10)) for v in q];a,b=x.numerator,x.denominator;p=[a**k*b**(10-k) for k in range(11)]
        v=[sum(p[k]*q[j] for k,j in e) for e in ed]
        yi=min((PRICE*b**10*q[i]//t for i,t in enumerate(v) if t),default=PRICE);yi=min(yi,PRICE);assert yi>0
        assert all(yi*t<=PRICE*b**10*q[i] for i,t in enumerate(v));y=Q(yi,PRICE)
        def mass(w):a,b=typ(w);return x**a*y**b
        rhs=(PRICE*(1-sum(mass(w) for w in base)))//1
        row=[int(PRICE*mass(w)) for w in V]
        assert rhs>=0,(base,x,y,rhs)
        yield row,int(rhs),(a,b,yi,tuple(q))


class Rows:
    def __init__(self,n):self.n=n;self.A=[];self.b=[];self.keys=set();self.tags=[];self.cert=[]
    def add(self,I,b,tag='clique',cert=None):
        row=tuple(sorted((int(i),int(v)) for i,v in I if v));b=int(b)
        assert all(v>=0 for i,v in row) and b>=0 and len({i for i,v in row})==len(row)
        if sum(v for i,v in row)<=b or (row,b) in self.keys:return 0
        self.keys.add((row,b));self.A.append(row);self.b.append(b);self.tags.append(tag);self.cert.append(cert);return 1
    def clique(self,H,bad):
        H=sorted(H);assert all(bad[i]>>j&1 for i,j in combinations(H,2));return self.add(((i,1) for i in H),1)
    def bound(self,c,lam,M=None,cap=None,groups=None):
        if M is None:M=(1<<self.n)-1
        if cap is None:cap=self.b
        red=[D*v for v in c];u=0
        for l,b,row in zip(lam,cap,self.A):
            if l:
                assert l>=0;u+=l*b
                for i,v in row:red[i]-=l*v
        if groups is None:u+=sum(max(0,red[i]) for i in bits(M))
        else:u+=sum(max(0,max(red[i] for i in H)) for H in groups)
        return u,red
    def lp(self,c,M=None,cap=None):
        if M is None:M=(1<<self.n)-1
        if cap is None:cap=self.b
        assert all(b>=0 for b in cap)
        rr=[];cc=[];vv=[];sc=[]
        for j,(row,b) in enumerate(zip(self.A,cap)):
            s=max(1,b,*(v for i,v in row));sc.append(s)
            for i,v in row:
                if M>>i&1:rr.append(j);cc.append(i);vv.append(v/s)
        A=csr_matrix((vv,(rr,cc)),shape=(len(self.A),self.n));b=np.array(cap,dtype=float)/np.array(sc)
        p=linprog(-np.array(c,dtype=float),A_ub=A,b_ub=b,bounds=[(0,int(bool(M>>i&1))) for i in range(self.n)],method='highs')
        if not p.success:raise RuntimeError(p.message)
        lam=[max(0,round(-float(v)*D/s)) for v,s in zip(p.ineqlin.marginals,sc)]
        u,red=self.bound(c,lam,M,cap);return u,red,p.x,lam


def root_groups(V,bad,c):
    G=defaultdict(list)
    for i,w in enumerate(V):
        a,l,gg,r=mr.info(w);b=w.count('b');G['slot',l%2,gg].append(i)
        if a<=3:G['type',a,b].append(i)
    return [H for H in G.values() if len(H)>1]


def separate(R,bad,x,c,maxrows=500):
    order=sorted([i for i,v in enumerate(x) if v>1e-7],key=lambda i:(-x[i],-bad[i].bit_count(),-c[i],i));m=sum(1<<i for i in order);added=0
    for i in order:
        H=[i];a=bad[i]&m
        for j in order:
            if a>>j&1:H.append(j);a&=bad[j]
            if not a:break
        if sum(x[j] for j in H)>1+1e-7:added+=R.clique(H,bad)
        if added>=maxrows:break
    # Add all genuinely violated edge inequalities; graph exactness is checked.
    for p,i in enumerate(order):
        for j in order[p+1:]:
            if x[i]+x[j]<=1+1e-7:break
            if bad[i]>>j&1:added+=R.clique([i,j],bad)
            if added>=maxrows:return added
    return added


def mixed_markov(F,V,S,x,L=3):
    # Exact omission cut for weighted first-return lists. A path deleted by
    # several omitted words is charged at least once, never undercharged.
    n=len(V);inds=sorted(range(n),key=lambda i:-x[i]);sets=[]
    for t in (0.25,0.5,0.75,0.9):
        J=tuple(i for i in inds if x[i]>=t)
        if J and J not in sets:sets.append(J)
    for ident,law,category in mr.laws(S):
        for J in sets:
            M,Q0=mr.matrices(F+[V[i] for i in J],S,law,category);k=(S+1)*len(law);den=Q0**L
            A=sum(M,np.zeros((k,k),dtype=object));tot=mr.return_vector(A,Q0,L);active=[s for s,v in enumerate(tot) if v>den]
            if not active:continue
            diff=[tot-mr.return_vector(A-M[len(F)+t],Q0,L) for t in range(len(J))]
            for s in active:
                delta=int(tot[s])-den;coef=[min(delta,int(v[s])) for v in diff];assert all(c>=0 for c in coef)
                rhs=sum(coef)-delta;assert rhs>=0
                if sum(c*x[i] for c,i in zip(coef,J))<=rhs+1e-5:continue
                # Round down both sides using denominator; scale to avoid huge
                # floating values, the exact integer row is the certificate.
                rr=[c*PRICE//den for c in coef];b=rhs*PRICE//den
                if sum(c*x[i] for c,i in zip(rr,J))>b+1e-6:
                    yield list(zip(J,rr)),b,(ident,L,s,J)


def run(t):
    root,ids,S,B,orientation=t;tick=time.monotonic();base=[dec(i) for i in ids];base=[w[::-1] for w in base] if orientation=='column' else base;F=[w for w in base if w!='bb']
    V,bad=graph(F,S);out=dict(root=root,degree=S,orientation=orientation,budget=B)
    if V is None:return dict(out,status='PHASE_CONFLICT')
    n=len(V);c=[g(5-typ(w)[0],S-typ(w)[1]) for w in V];out['pool']=n
    if sum(c)<=B:return dict(out,status='DIRECT',bound=sum(c))
    R=Rows(n);best=B+100000;target=D*(B+1)
    for U,G in colors(c,bad):
        best=min(best,U)
        if U<=B:return dict(out,status='COLOR',bound=U)
        for H in G:R.clique(H,bad)
    for H in root_groups(V,bad,c):R.clique(H,bad)
    # Finite dictionary pressure, with exact positive supersolution.
    for a,b,cert in prices(base,V):R.add(enumerate(a),b,'pressure',cert)
    best_u=D*best;lpcount=0
    for it in range(8):
        U,red,x,lam=R.lp(c);lpcount+=1
        best_u=min(best_u,U)
        if U<target:return dict(out,status='DUAL',upper_num=U,upper_den=D,lp=lpcount,seconds=round(time.monotonic()-tick,3))
        nc=separate(R,bad,x,c)
        if not nc:break
    # New finite first-return rows and weighted omission cuts.
    nmr=0
    for a,b,cert in mr.rows(F,V,S,L=3):nmr+=R.add(enumerate(a),b,'markov-return',cert)
    for it in range(5):
        U,red,x,lam=R.lp(c);lpcount+=1;best_u=min(best_u,U)
        if U<target:return dict(out,status='MARKOV_DUAL',upper_num=U,upper_den=D,lp=lpcount,markov=nmr,seconds=round(time.monotonic()-tick,3))
        nc=separate(R,bad,x,c)
        if it in (0,1):
            for a,b,cert in mixed_markov(F,V,S,x,L=3):nmr+=R.add(a,b,'markov-omission',cert);nc+=1
        if not nc:break
    # If an integer candidate set is actually admissible, record a genuine
    # candidate witness, never treat a numerical optimum as a proof.
    I=[i for i in range(n) if x[i]>.999999]
    if sum(c[i] for i in I)>B and all(not bad[i]>>j&1 for i,j in combinations(I,2)) and valid(F+[V[i] for i in I],S):
        return dict(out,status='WITNESS',words=base+[V[i] for i in I],score=sum(c[i] for i in I))
    return dict(out,status='RESIDUAL',upper_num=best_u,upper_den=D,lp=lpcount,markov=nmr,seconds=round(time.monotonic()-tick,3))


def jobs():
    J=json.load(open('prepare.json'));out=[]
    for z in map(json.loads,open('screen.jsonl')):
        if z['status']!='RESIDUAL':continue
        root=z['root'];ids,B,done=J[root];S=z['degree'];out.append((root,ids,S,B[str(S)],z['orientation']))
    return out

def safe(t):
    try:return run(t)
    except Exception as e:return dict(root=t[0],degree=t[2],orientation=t[4],status='ERROR',error=repr(e))

if __name__=='__main__':
    J=jobs();degree=int(sys.argv[1]) if len(sys.argv)>1 else 0;J=[j for j in J if not degree or j[2]==degree];print('jobs',len(J),flush=True);cnt=Counter();tick=time.monotonic()
    name=f'lp{degree}.jsonl';done=set()
    if os.path.exists(name):
        for z in map(json.loads,open(name)):
            done.add((z['root'],z['degree'],z['orientation']));cnt[z['degree'],z['status']]+=1
    J=[j for j in J if (j[0],j[2],j[4]) not in done]
    with cf.ProcessPoolExecutor(max_workers=4) as ex,open(name,'a',buffering=1) as f:
        for i,r in enumerate(ex.map(safe,J,chunksize=1)):
            cnt[r['degree'],r['status']]+=1;f.write(json.dumps(r)+'\n')
            if (i+1)%100==0:print(i+1,dict(cnt),round(time.monotonic()-tick,1),flush=True)
    print('done',dict(cnt),round(time.monotonic()-tick,1),flush=True)
