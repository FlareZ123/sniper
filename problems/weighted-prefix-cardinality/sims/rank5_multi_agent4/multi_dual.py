"""Exact certificates for finite multi-marker signed tails. Floating LP only
suggests nonnegative integer dual multipliers; every bound is exact.
"""
from multi_rank5_agent4 import *
from itertools import combinations
from collections import defaultdict
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import numpy as np
import os,time

class Relax:
    def __init__(self,words,score,B):
        self.words=words;self.n=len(words);self.score=score;self.B=B;self.types=[(w.count('a'),w.count('b')) for w in words];self.rows=[];self.rhs=[];self.scales=[];self.tags=[];self.seen=set()
    def add(self,row,rhs,tag):
        row=tuple(map(int,row));rhs=int(rhs);assert rhs>=0 and all(a>=0 for a in row),(rhs,tag)
        if sum(row)<=rhs or (row,rhs) in self.seen:return
        self.seen.add((row,rhs));self.rows.append(row);self.rhs.append(rhs);self.scales.append(max(max(row),abs(rhs),1));self.tags.append(tag)
    def bound(self,ids,rhs=1,tag='clique'):
        if len(ids)<=rhs:return
        row=[0]*self.n
        for i in ids:row[i]=1
        self.add(row,rhs,tag)
    def lp(self):
        if not self.rows:return None,F(sum(self.score)),[],[c*10**18 for c in self.score]
        scale=np.array(self.scales,float);A=csr_matrix(np.array(self.rows,float)/scale[:,None]);b=np.array(self.rhs,float)/scale
        rr=linprog(-np.array(self.score,float),A_ub=A,b_ub=b,bounds=(0,1),method='highs',options={'time_limit':5})
        if not rr.success:return rr,None,None,None
        D=10**18;L=[max(0,int(round(-v*D/s))) for v,s in zip(rr.ineqlin.marginals,self.scales)]
        num=sum(l*b for l,b in zip(L,self.rhs));red=[c*D for c in self.score]
        for l,row in zip(L,self.rows):
            if l:
                for i,c in enumerate(row):red[i]-=l*c
        num+=sum(max(0,t) for t in red)
        return rr,F(num,D),L,red

def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)

def graph(pro,m,j,s,rs,B,ids,ex=()):
    pro.stdin.write(' '.join(map(str,[m,j,s,rs,B,len(ids),*ids,len(ex),*ex]))+'\n');pro.stdin.flush()
    line=pro.stdout.readline().split();assert line
    if line[0]=='COLLISION':return 'collision',None
    if line[0]=='PASS':return 'color',int(line[1])
    assert line[0]=='GRAPH';N,k,ub=map(int,line[1:]);ws=list(map(decode,map(int,pro.stdout.readline().split())));assert len(ws)==N
    E=[sum(int(w)<<(64*i) for i,w in enumerate(pro.stdout.readline().split())) for _ in range(N)]
    parts=[]
    for _ in range(k):
        n=int(pro.stdout.readline());p=[tuple(map(int,pro.stdout.readline().split())) for _ in range(n)]
        assert sorted(v for c in p for v in c)==list(range(N))
        assert all(not(E[u]>>v&1) for c in p for u,v in combinations(c,2));parts.append(p)
    return 'graph',(ws,E,parts,ub)

# Exact dictionary pressure: no unrestricted high blocks are needed when every
# omitted literal word has zero score. Minimize acyclic trie by suffix language.
def finite_automaton(words,cap=3000,with_tails=False):
    trie=[[-1,-1,False]]
    for w in words:
        t=0
        for c in w:
            j=int(c=='b')
            if trie[t][j]<0:trie[t][j]=len(trie);trie.append([-1,-1,False])
            t=trie[t][j]
        trie[t][2]=True
    merged=[];seen={};index={-1:-1}
    for i in range(len(trie)-1,-1,-1):
        a,b,term=trie[i];key=(index[a],index[b],term)
        if key not in seen:seen[key]=len(merged);merged.append(key)
        index[i]=seen[key]
    root=index[0]
    @lru_cache(None)
    def step(state,c):
        out=set()
        for u in state:
            v=merged[u][c]
            if v<0:continue
            a,b,term=merged[v]
            if term:out.add(root)
            if a>=0 or b>=0:out.add(v)
        return frozenset(out)
    init=frozenset({root});states=[init];idx={init:0};rows=[];tails=[]
    for state in states:
        s=state;row=[];end=[]
        for a in range(11):
            if root in s:end.append(a)
            t=step(s,1)
            if t:
                if t not in idx:
                    idx[t]=len(states);states.append(t)
                    if len(states)>cap:return None
                row.append((a,idx[t]))
            s=step(s,0)
            if not s:break
        assert row and (not s or not step(s,1))
        rows.append(tuple(row));tails.append(tuple(end))
    return (tuple(rows),tuple(tails)) if with_tails else tuple(rows)

def finite_certify(rows,x,scale=10**5):
    a,b=x.numerator,x.denominator;maxg=max(g for row in rows for g,_ in row);p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg;q=[10**7]*len(rows)
    for _ in range(20):
        u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u);q=[max(1,v*10**7//z) for v in u]
    v=[sum(p[g]*q[j] for g,j in row) for row in rows];y=F(min(scale,min(qi*den*scale//vi for qi,vi in zip(q,v))),scale)
    assert 0<y<=1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v));return y

def pressure_rows(R,base,rows,tag,xs):
    for x in xs:
        y=finite_certify(rows,x) if tag=='finite' else certify(rows,x);budget=1-sum(x**w.count('a')*y**w.count('b') for w in base)
        assert budget>=0,(base,tag,x,y)
        R.add([int(10**9*x**i*y**t) for i,t in R.types],int(10**9*budget),f'{tag} {x} {y}')

# Convolution coefficients of full literal fixed-word lists, and normalized
# lists. All constraints are nonnegative first-order expansions, so no
# unverified relaxation of UD or of marker phases is used.
def occupancy(R,base,m,I=12,T=8,literal_caps=None):
    def zero():return [[0]*(T+1) for _ in range(I+1)]
    def shift(A,a,b):return [[A[i-a][t-b] if i>=a and t>=b else 0 for t in range(T+1)] for i in range(I+1)]
    def add(A,B):return [[a+b for a,b in zip(u,v)] for u,v in zip(A,B)]
    def mul(A,B):
        C=zero()
        for i in range(I+1):
            for t in range(T+1):
                if A[i][t]:
                    for j in range(I-i+1):
                        for u in range(T-t+1):
                            if B[j][u]:C[i+j][t+u]+=A[i][t]*B[j][u]
        return C
    def info(w):return w.count('a'),w.count('b'),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b'))
    fixed=[info(w) for w in base];pos=[t for t in fixed if t[0]>0];types=[info(w) for w in R.words];G=zero();G[0][0]=1
    for i in range(I+1):
        for t in range(T+1):
            if i==t==0:continue
            G[i][t]=sum(G[i-a][t-b] for a,b,l,r in fixed if a<=i and b<=t)
    GG=mul(G,G)
    def at(A,i,t):return A[i][t] if i>=0 and t>=0 else 0
    for i in range(1,I+1):
        for t in range(1,T+1):
            cap=(literal_caps[i][t] if literal_caps is not None else comb(i+t,i))-G[i][t];assert cap>=0,(base,i,t,cap)
            R.add([at(GG,i-a,t-b) for a,b,l,r in types],cap,'literal')
    if not m:return
    L=zero();RR=zero();FT=zero()
    for a,b,l,r in pos:
        L=add(L,shift(G,a,b-l));RR=add(RR,shift(G,a,b-r))
        if a<=I and b-l-r<=T:FT[a][b-l-r]+=1
    LR=mul(L,RR);occ=FT
    for a,b,l,r in pos:occ=add(occ,shift(RR,a,b-l))
    for i in range(1,I+1):
        for t in range(T+1):
            cap=m*(comb(t+i-2,i-2) if i>=2 else int(t==0))-occ[i][t];assert cap>=0,(base,i,t,cap)
            R.add([int(i==a and t==b-l-r)+at(RR,i-a,t-b+l)+at(L,i-a,t-b+r)+at(LR,i-a,t-b) for a,b,l,r in types],cap,'trim')

# Stronger than first-order expansion: the families of lists using only
# one selected candidate type (but any positive number of its members) are
# disjoint. At integer type multiplicity q, each coefficient is a polynomial
# in q with nonnegative coefficients. Its secant through q0,q0+1 is a
# rigorous lower bound at every nonnegative integer q, not just locally.
class RepeatCuts:
    def __init__(self,R,base,m,caps,I=12,T=8):
        self.R=R;self.m=m;self.caps=caps;self.I=I;self.T=T
        def info(w):return w.count('a'),w.count('b'),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b'))
        self.base=[info(w) for w in base];self.pos=[t for t in self.base if t[0]>0]
        self.types=defaultdict(list);self.signatures=defaultdict(list)
        for k,w in enumerate(R.words):
            v=info(w);self.types[v[:2]].append(k);self.signatures[v].append(k)
        self.G0=self.G(None,0);self.O0=self.O(None,0) if m else None
    @lru_cache(None)
    def G(self,tau,q):
        I,T=self.I,self.T;G=[[0]*(T+1) for _ in range(I+1)];G[0][0]=1
        for i in range(I+1):
            for t in range(T+1):
                if i==t==0:continue
                G[i][t]=sum(G[i-a][t-b] for a,b,l,r in self.base if a<=i and b<=t)
                if q and tau[0]<=i and tau[1]<=t:G[i][t]+=q*G[i-tau[0]][t-tau[1]]
        return G
    @lru_cache(None)
    def O(self,sig,q):
        I,T=self.I,self.T;G=self.G(sig[:2] if q else None,q);A=[[0]*(T+1) for _ in range(I+1)]
        pos=[(1,a,b,l,r) for a,b,l,r in self.pos]
        if q:pos.append((q,*sig))
        for c,a,b,l,r in pos:
            if a<=I and b-l-r<=T:A[a][b-l-r]+=c
        for c,a,b,l,r in pos:
            for cc,aa,bb,ll,rr in pos:
                x,y=a+aa,b-l+bb-rr
                if x<=I and y<=T:
                    for i in range(x,I+1):
                        for t in range(y,T+1):A[i][t]+=c*cc*G[i-x][t-y]
        return A
    def add(self,frac=None):
        R=self.R;I,T=self.I,self.T;old=len(R.rows)
        for norm,groups in [(False,self.types),(True,self.signatures if self.m else {})]:
            if not groups:continue
            f=self.O if norm else self.G;f0=self.O0 if norm else self.G0
            data=[]
            for tau,ids in groups.items():
                q0=int(sum(float(frac[k]) for k in ids)) if frac is not None else 0
                q0=max(0,min(q0,len(ids)))
                A=f(tau,q0) if q0 else f0;B=f(tau,q0+1);data.append((ids,q0,A,B))
            if frac is not None and not any(q for _,q,_,_ in data):continue
            for i in range(1,I+1):
                for t in range(0 if norm else 1,T+1):
                    C=(self.m*(comb(t+i-2,i-2) if i>=2 else int(t==0))) if norm else (self.caps[i][t] if self.caps is not None else comb(i+t,i))
                    rhs=C-f0[i][t];row=[0]*R.n
                    for ids,q,A,B in data:
                        slope=B[i][t]-A[i][t];intercept=A[i][t]-f0[i][t]-q*slope
                        assert slope>=0 and intercept<=0
                        rhs-=intercept
                        for k in ids:row[k]=slope
                    if frac is None or sum(c*float(x) for c,x in zip(row,frac))>rhs+1e-6:
                        R.add(row,rhs,'repeat-trim' if norm else 'repeat-literal')
        return len(R.rows)-old
    def close(self):
        # The lru_cache decorators retain self; clear between root cases.
        self.G.cache_clear();self.O.cache_clear()

# Exact accepted literal language, grouped by the count of each letter.
# Each accepted word has exactly one decomposition into b-terminated runs
# followed by its terminal a-run, regardless of ambiguity of the dictionary.
def literal_profile(rows,tails,I=12,T=8):
    n=len(rows);out=[[0]*(T+1) for _ in range(I+1)]
    current=[{} for _ in range(I+1)];current[0][0]=1
    for t in range(T+1):
        nxt=[defaultdict(int) for _ in range(I+1)]
        for i in range(I+1):
            for k,c in current[i].items():
                for g in tails[k]:
                    if i+g<=I:out[i+g][t]+=c
                if t<T:
                    for g,v in rows[k]:
                        if i+g<=I:nxt[i+g][v]+=c
        current=nxt
    return out

# Noncommutative linearization: capacity of each specific trimmed a-core.
# Each realization with exactly one new codeword is counted once, at its
# position in a list of fixed codewords. Distinct realizations of one core
# number at most m. In one-sided modes, each phase has capacity one.
def specific_cores(R,base,m,I=7,T=4,orientation=None):
    if not m:return True
    pos=[w for w in base if 'a' in w]
    def ac(w):return w.count('a')
    def bc(w):return w.count('b')
    def lead(w):return (len(w)-len(w.lstrip('b')))%m
    def tail(w):return (len(w)-len(w.rstrip('b')))%m
    def prefixes(base,pos):
        out=defaultdict(list)
        def visit(w,a,b,l):
            out[a,b].append((w,l))
            for v,aa,bb in full:
                if a+aa<=I and b+bb<=T:visit(w+v,a+aa,b+bb,l)
        full=[(w,ac(w),bc(w)) for w in base]
        for w in pos:
            v=w.lstrip('b');a,b=ac(v),bc(v)
            if a<=I and b<=T:visit(v,a,b,lead(w))
        return out
    L=prefixes(base,pos);RR=prefixes([w[::-1] for w in base],[w[::-1] for w in pos]);RR={t:[(w[::-1],r) for w,r in v] for t,v in RR.items()}
    # Distinct occurrences intentionally retained, including duplicates of a
    # trimmed prefix with different (or even equal) unrecorded final phases.
    def key(w,l,r):return (w,l if orientation=='row' else r) if orientation else w
    cap=1 if orientation else m;fixed=Counter()
    for w in pos:
        v=w.strip('b')
        if ac(v)<=I and bc(v)<=T:fixed[key(v,lead(w),tail(w))]+=1
        v=w.rstrip('b');a,b=ac(v),bc(v)
        for (i,t),ps in L.items():
            if i+a<=I and t+b<=T:
                for p,l in ps:fixed[key(p+v,l,tail(w))]+=1
    if max(fixed.values(),default=0)>cap:return False
    rows=defaultdict(dict)
    for k,w in enumerate(R.words):
        occ=Counter();u=w.strip('b');a,b=ac(u),bc(u);l,r=lead(w),tail(w)
        if a<=I and b<=T:occ[key(u,l,r)]+=1
        u=w.lstrip('b');b=bc(u)
        for (i,t),ss in RR.items():
            if i+a<=I and t+b<=T:
                for s,q in ss:occ[key(u+s,l,q)]+=1
        u=w.rstrip('b');b=bc(u)
        for (i,t),ps in L.items():
            if i+a<=I and t+b<=T:
                for p,q in ps:occ[key(p+u,q,r)]+=1
        b=bc(w)
        for (i,t),ps in L.items():
            if i+a>=I or t+b>T:continue
            for (ii,tt),ss in RR.items():
                if i+a+ii<=I and t+b+tt<=T:
                    for p,lp in ps:
                        for s,rs in ss:occ[key(p+w+s,lp,rs)]+=1
        for core,n in occ.items():rows[core][k]=n
    for core,terms in rows.items():
        rhs=cap-fixed[core]
        if sum(terms.values())>rhs:
            row=[0]*R.n
            for k,n in terms.items():row[k]=n
            R.add(row,rhs,'specific-'+str(orientation))
    return True

def cut(R,E,frac):
    N=R.n;V=[i for i in range(N) if frac[i]>1e-7];full=sum(1<<i for i in V);before=len(R.rows)
    for order in [sorted(V,key=lambda v:-frac[v]),sorted(V,key=lambda v:-frac[v]/max(1,(E[v]&full).bit_count())),sorted(V,key=lambda v:((E[v]&full).bit_count(),-frac[v]))]:
        for start in [-1]+order[:min(len(order),60)]:
            sel=[];allow=full
            if start>=0:sel=[start];allow&=~(E[start]|(1<<start))
            for v in order:
                if allow>>v&1:sel.append(v);allow&=~(E[v]|(1<<v))
            if sum(frac[v] for v in sel)>1.00001:
                assert all(not(E[u]>>v&1) for u,v in combinations(sel,2));R.bound(sel,tag='cut')
    return len(R.rows)-before

def solve(pro,m,j,s,rs,B,ids,ex=(),rounds=3,finite=True,strong=False,orientation=None):
    if B<0:return 'witness',None,None
    status,payload=graph(pro,m,j,s,rs,B,ids,ex)
    if status!='graph':return status,payload,None
    ws,E,parts,ub=payload;base=list(map(decode,ids));score=[cost(a.count('a'),j,s-a.count('b')) for a in ws];R=Relax(ws,score,B)
    for p in parts[:8]:
        for cl in p:R.bound(cl)
    cores=defaultdict(list);slots=defaultdict(list);types=defaultdict(list)
    for i,w in enumerate(ws):
        u=w.strip('b');cores[u].append(i);slots[(u,(len(w)-len(w.lstrip('b')))%max(1,m),(len(w)-len(w.rstrip('b')))%max(1,m))].append(i);types[R.types[i]].append(i)
    for (a,b),ii in types.items():
        if a<=rs:R.bound(ii,tag='sparse')
    if m:
        for ii in slots.values():R.bound(ii,tag='slot')
        for u,ii in cores.items():R.bound(ii,m-sum(w.strip('b')==u for w in base if 'a' in w),tag='core')
    caps=None
    if finite:
        z=finite_automaton(tuple(base+ws),with_tails=strong)
        if strong and z is not None:
            rows,tails=z;caps=literal_profile(rows,tails)
        else:rows=z
        if rows is not None:
            pressure_rows(R,base,rows,'finite',[F(2,3)]+[F(i,100) for i in [40,48,54,58,62,70,74,78,82,86,90]])
    rows=automaton(tuple(w for w in base if w.count('b')==1));pressure_rows(R,base,rows,'base',[F(2,3)]+[F(i,100) for i in [50,58,62,70,74,80,86]])
    occupancy(R,base,m,literal_caps=caps)
    repeat=RepeatCuts(R,base,m,caps) if strong else None
    if repeat:repeat.add()
    if strong and not specific_cores(R,base,m,orientation=orientation):
        if repeat:repeat.close()
        return 'collision',0,None
    # Exact pair exclusions from valid nonnegative integer capacity rows.
    if strong:
        for row,b in zip(R.rows,R.rhs):
            v=[(a,k) for k,a in enumerate(row) if a>0]
            if not v:continue
            v.sort(reverse=True)
            if v[0][0]*2<=b:continue
            for i,(a,k) in enumerate(v):
                for c,h in v[i+1:]:
                    if a+c<=b:break
                    E[k]&=~(1<<h);E[h]&=~(1<<k)
        z=[];masks=[]
        for k in sorted(range(R.n),key=lambda k:(-R.score[k],E[k].bit_count())):
            for i,mask in enumerate(masks):
                if not(E[k]&mask):z[i].append(k);masks[i]|=1<<k;break
            else:z.append([k]);masks.append(1<<k)
        if sum(max(R.score[k] for k in g) for g in z)<=B:
            if repeat:repeat.close()
            return 'color',B,None
        for g in z:
            if len(g)>1:R.bound(g,tag='strengthened-color')
    last=None
    for r in range(rounds+1):
        rr,bound,L,red=R.lp();last=(R,E,rr,L,red)
        if bound is not None and bound<B+1:
            if repeat:repeat.close()
            return 'dual',bound,None
        if rr is None or not rr.success or r==rounds:break
        ncut=cut(R,E,rr.x)
        if repeat:ncut+=repeat.add(rr.x)
        if not ncut:break
    if repeat:repeat.close()
    return 'unresolved',bound,last

def screen(path,m,j,rs,strict,part=0,parts=1,limit=None):
    cases=json.load(open(path))['bad'];cases=[c for c in cases if c[1]==j and all(n<=1 for (a,b),n in Counter((decode(w).count('a'),decode(w).count('b')) for w in c[0]).items() if a and a<=rs)]
    cases=cases[part::parts];stat=Counter();bad=[];worst=0;start=time.time();pro=subprocess.Popen([str(Path(__file__).parent/'multi_graph')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    for k,(ids,j,s,B,U) in enumerate(cases):
        B=g(j,s)-sum(cost(decode(w).count('a'),j,s-decode(w).count('b')) for w in ids)-strict
        status,bound,_=solve(pro,m,j,s,rs,B,ids);stat[status]+=1
        if status in ('unresolved','witness'):
            bad.append([ids,j,s,B,str(bound)]);worst=max(worst,float(bound)-B if bound is not None else 0)
        if k%50==0:print(m,j,'part',part,'n',k+1,'/',len(cases),dict(stat),'secs',round(time.time()-start,1),'worst',worst,flush=True)
        if limit is not None and k+1>=limit:break
    pro.stdin.close();assert pro.wait()==0
    print('DONE',m,j,part,dict(stat),'worst',worst,flush=True)
    return {'m':m,'j':j,'rs':rs,'strict':strict,'part':part,'parts':parts,'stats':dict(stat),'bad':bad}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--m',type=int,required=True);ap.add_argument('--j',type=int,required=True);ap.add_argument('--rs',type=int,default=1);ap.add_argument('--strict',type=int,default=1);ap.add_argument('--part',type=int,default=0);ap.add_argument('--parts',type=int,default=1);ap.add_argument('--limit',type=int);a=ap.parse_args();here=Path(__file__).parent
    p=here/f'out{a.m}-strict{a.strict}-r{a.j}.json';res=screen(p,a.m,a.j,a.rs,a.strict,a.part,a.parts,a.limit);(here/f'dual{a.m}-r{a.j}-rs{a.rs}-p{a.part}.json').write_text(json.dumps(res))
