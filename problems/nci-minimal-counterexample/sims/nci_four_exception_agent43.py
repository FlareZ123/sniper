#!/usr/bin/env python3
"""Four-exception NCI certificate: deterministic CNF, independent LRAT-RUP replay,
and generation of unbounded integer core exclusion theorems for Lean omega.
"""
import gzip,itertools,json,sys
N=4;V=1<<N;MASK=V-1
EDGES=[(s,i) for s in range(V) for i in range(N) if not(s>>i&1)]
NE=len(EDGES);EI={x:i for i,x in enumerate(EDGES)}

def incidence(key):return None if key=='unique' else tuple(range(int(key[-1])))
def bridge_masks(J):return [s for s in range(V) if not s&sum(1<<i for i in J)]

def symmetries(J):
    """Maps old edge/bridge ID to new ID. Permute coordinates preserving J;
    globally complement the exceptional bits, and swap bridge layers."""
    bm=[] if J is None else bridge_masks(J);bi={s:i for i,s in enumerate(bm)}
    jmask=0 if J is None else sum(1<<i for i in J)
    for perm in itertools.permutations(range(N)):
        if J is not None and set(perm[i] for i in J)!=set(J):continue
        def p(s):return sum(1<<perm[i] for i in range(N) if s>>i&1)
        for comp in (False,True):
            mp=[]
            for l in range(1+(J is not None)):
                for s,i in EDGES:
                    t=p(s)^(MASK if comp else 0);j=perm[i]
                    ll=l^(comp and J is not None)
                    mp.append(ll*NE+EI[t&~(1<<j),j]+1)
            if J is not None:
                for s in bm:
                    t=p(s) if not comp else (MASK^p(s))&~jmask
                    mp.append(2*NE+bi[t]+1)
            assert sorted(mp)==list(range(1,len(mp)+1))
            yield mp

def orbit(core,J):
    return sorted({tuple(sorted(mp[x-1] if x>0 else -mp[-x-1] for x in core)) for mp in symmetries(J)})

class CNF:
    def __init__(self,n):
        self.n=n;self.cl=[];self.memo={};self.T=self.new();self.add(self.T)
    def new(self):self.n+=1;return self.n
    def add(self,*lits):
        c=tuple(sorted(set(lits)));assert all(0<abs(x)<=self.n for x in c)
        if not any(-x in c for x in c):self.cl.append(c)
    def conjunction(self,ls):
        ls=tuple(sorted(set(ls)))
        if self.T in ls:ls=tuple(x for x in ls if x!=self.T)
        if -self.T in ls or any(-x in ls for x in ls):return -self.T
        if not ls:return self.T
        if len(ls)==1:return ls[0]
        if ls in self.memo:return self.memo[ls]
        v=self.new();self.memo[ls]=v
        for x in ls:self.add(-v,x)
        self.add(v,*[-x for x in ls]);return v
    def disjunction(self,ls):return -self.conjunction(-x for x in ls)
    def equal(self,a,b):return self.conjunction([self.disjunction([-a,b]),self.disjunction([a,-b])])
    def require(self,x):self.add(x)
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cl),file=f)
            for c in self.cl:print(*c,0,file=f)

def make_cnf(key,cores):
    J=incidence(key);bm=[] if J is None else bridge_masks(J);jmask=0 if J is None else sum(1<<i for i in J)
    ng=NE if J is None else 2*NE+len(bm);F=CNF(ng)
    A,O=F.conjunction,F.disjunction
    def E(l,s,i):return l*NE+EI[s&~(1<<i),i]+1
    def reach(l,s,t,D):
        # Exactly all simple paths in a 2-dimensional face: adjacent via the
        # direct edge or the other 3 edges; opposite via either 2-edge path.
        if s==t:return F.T
        i=next(i for i in D if (s^t)>>i&1);j=next(j for j in D if j!=i)
        if s^t==1<<i:return O([E(l,s,i),A([E(l,s,j),E(l,s^(1<<j),i),E(l,t,j)])])
        return O([A([E(l,s,i),E(l,t,j)]),A([E(l,s,j),E(l,t,i)])])
    def good(l,s):
        # Component uses at least 3 directions iff for every coordinate pair D,
        # a reachable vertex of its D-face has an outgoing edge outside D.
        terms=[]
        for D in itertools.combinations(range(N),2):
            face=[s,s^(1<<D[0]),s^(1<<D[1]),s^(1<<D[0])^(1<<D[1])]
            terms.append(O(A([reach(l,s,t,D),O(E(l,t,i) for i in range(N) if i not in D)]) for t in face))
        return A(terms)
    G=[]
    for l in range(1+(J is not None)):
        for i in range(N):F.require(O(E(l,s,i) for s in range(V) if not s>>i&1))
        G.append([good(l,s) for s in range(V)])
    if J is None:
        color=[F.new() for s in range(V)]
        for s,i in EDGES:
            t=s^(1<<i);F.add(-E(0,s,i),-color[s],color[t]);F.add(-E(0,s,i),color[s],-color[t])
        F.require(O(A([G[0][s],color[s]]) for s in range(V)))
        F.require(O(A([G[0][s],-color[s]]) for s in range(V)))
    else:
        bs=[2*NE+i+1 for i in range(len(bm))];F.require(O(bs))
        for b,s in zip(bs,bm):F.add(-b,-G[0][s],-G[1][s|jmask])
    start=len(F.cl);origin={}
    for k,core in enumerate(cores):
        assert len({abs(x) for x in core})==len(core) and all(0<abs(x)<=ng for x in core)
        for c in orbit(core,J):
            F.add(*[-x for x in c]);origin[len(F.cl)]=k
    return F,origin,start

def read_dimacs(path):
    cl={};n=None;pending=[]
    for line in open(path):
        if not line.strip() or line.startswith('c'):continue
        if line.startswith('p'):
            _,fmt,n,m=line.split();assert fmt=='cnf';n=int(n);m=int(m);continue
        for x in map(int,line.split()):
            if x:pending.append(x)
            else:cl[len(cl)+1]=tuple(pending);pending=[]
    assert not pending and len(cl)==m and n is not None
    return n,cl

def verify_lrat(cnfpath,proofpath,origin=None):
    """Check every added clause by explicit reverse unit propagation (RUP).
    Reject RAT hints, malformed hints, missing/deleted IDs, or no empty clause.
    No untrusted solver answer is used. Return used initial-clause ancestors.
    """
    n,cl=read_dimacs(cnfpath);initial=len(cl);anc={};adds=deletes=0;last=initial
    for line in open(proofpath):
        ts=line.split()
        if not ts or ts[0]=='c':continue
        i=int(ts[0]);assert i>=last
        if ts[1]=='d':
            ids=list(map(int,ts[2:]));assert ids[-1]==0
            for k in ids[:-1]:
                assert k in cl,('delete',k);del cl[k];deletes+=1
            continue
        xs=list(map(int,ts[1:]));z=xs.index(0);c=tuple(xs[:z]);hs=xs[z+1:];assert hs[-1]==0;hs=hs[:-1]
        assert i>last and i not in cl and all(0<abs(x)<=n for x in c)
        assert all(h>0 and h in cl for h in hs),('unsupported RAT or bad hint',i)
        a=set(-x for x in c);conflict=any(-x in a for x in a)
        if not conflict:
            for h in hs:
                d=cl[h]
                assert not any(x in a for x in d),('satisfied hint',i,h)
                un=[x for x in d if -x not in a]
                if not un:conflict=True;break
                assert len(un)==1,('not unit',i,h,len(un))
                a.add(un[0])
        assert conflict,('no RUP conflict',i)
        cl[i]=c;anc[i]=tuple(hs);last=i;adds+=1
        if not c:
            todo=[i];seen=set();used=set()
            while todo:
                k=todo.pop()
                if k in seen:continue
                seen.add(k)
                if k<=initial:used.add(k)
                else:todo.extend(anc[k])
            print('LRAT RUP PASS',adds,'additions',deletes,'deletions',len(used),'used initial clauses',flush=True)
            return used
    raise AssertionError('no empty clause')

def make_lean(key,cores,base_masks,start,end):
    J=incidence(key);n=N if J is None else N+1
    ivars=['K','C','r']+[f'{x}{i}' for i in range(n) for x in 'ab']
    base=['0 <= K','0 <= C']
    for i in range(n):base += [f'0 <= a{i}',f'a{i} <= K',f'0 <= b{i}',f'b{i} <= C']
    for i,j in itertools.combinations(range(n),2):
        if j==N and i in J:base += [f'a{i} <= a{j}',f'b{i} <= b{j}']
        else:base += [f'a{i} + a{j} <= K + b{i}',f'a{i} + a{j} <= K + b{j}',f'b{i} + b{j} <= C + a{i}',f'b{i} + b{j} <= C + a{j}']
    def w(i):return f'(a{i} - b{i})'
    def bal(s,l):
        delta=(f'({w(N)} - ({" + ".join(w(i) for i in J) or "0"}))') if l else None
        return ' + '.join(['r']+([delta] if l else [])+[w(i) for i in range(N) if s>>i&1])
    def gd(i,s,l):return f'(nciGuard (K + C) a{i} b{i} ({bal(s,l)}))'
    guards=[gd(i,s,l) for l in range(1+(J is not None)) for s,i in EDGES]
    if J is not None:guards += [gd(N,s,0) for s in bridge_masks(J)]
    print('import Lean\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option linter.unusedVariables false\nnamespace NCIFourException\ndef nciGuard (Q a b r : Int) : Bool := decide (b <= r /\\ r <= Q - a)')
    for i,core in enumerate(cores):
        if not start<=i<end:continue
        assert all(0<abs(x)<=len(guards) for x in core)
        lits=[guards[x-1] if x>0 else '(! '+guards[-x-1]+')' for x in core]
        print(f'theorem {key}_core{i} ({" ".join(ivars)} : Int)')
        for j,h in enumerate(base):
            if int(base_masks[i],16)>>j&1:print(f'  (h{j} : {h})')
        print(f'  : (! ({" && ".join(lits)})) = true := by\n  simp [nciGuard] <;> omega\n#print axioms {key}_core{i}')
    print('end NCIFourException')

if __name__=='__main__':
    op,key=sys.argv[1:3];bank=json.load(gzip.open(sys.argv[3],'rt'));cores=bank[key]['cores'];base_masks=bank[key]['base']
    if op=='cnf':
        f,origin,start=make_cnf(key,cores);f.write(sys.argv[4]);print('CNF',key,f.n,len(f.cl),'base',start,'orbits',len(cores))
    elif op=='check':
        f,origin,start=make_cnf(key,cores);f.write(sys.argv[4]);used=verify_lrat(sys.argv[4],sys.argv[5],origin)
        reps=sorted({origin[i] for i in used if i in origin});print('used representatives',len(reps),'of',len(cores))
        if len(sys.argv)>6:json.dump([cores[i] for i in reps],open(sys.argv[6],'w'),separators=(',',':'))
    elif op=='lean':make_lean(key,cores,base_masks,int(sys.argv[4]),int(sys.argv[5]))
    else:raise ValueError(op)
