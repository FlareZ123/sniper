"""Exact necessary-CNF generator and lazy SP refinement for the six H5[4] roots.
An UNSAT certificate is a proof only after its LRAT replay. Every clause is
an exact pair conflict, exact totalizer bound, or SP-certified forbidden set.
"""
import research as R
import gapmultiset as G
import numpy as np
import sys,os,math,itertools,random,subprocess,time,json,pathlib
from collections import defaultdict
CADICAL=os.environ.get('CADICAL','/tmp/lean/lean-4.36.0-rc2-linux/bin/cadical')

class CNF:
    def __init__(self,n):self.n=n;self.c=[]
    def var(self):self.n+=1;return self.n
    def add(self,*l):self.c.append(tuple(map(int,l)))
    def orlit(self,ls):
        if len(ls)==1:return ls[0]
        v=self.var()
        for l in ls:self.add(-l,v)
        # Only the forward implication is necessary for at-most totalizer.
        return v
    def totalizer(self,groups,cap):
        # A group is (mutually exclusive literal, weight) options. No literal
        # true is allowed and contributes zero. Nonexclusive zero-weight
        # none choices do not matter. One-way threshold propagation suffices.
        if cap<0:self.add();return
        groups=[[(l,min(w,cap+1)) for l,w in g if w>0] for g in groups]
        groups=[g for g in groups if g]
        if sum(max(w for l,w in g) for g in groups)<=cap:return
        leaves=[]
        for g in groups:
            vals=defaultdict(list)
            for l,w in g:vals[w].append(l)
            out={w:self.orlit(ls) for w,ls in vals.items()}
            if cap+1 in out:self.add(-out.pop(cap+1))
            if out:leaves.append(out)
        # Merge smallest threshold ranges first. Each node represents exact
        # reachable positive weight thresholds, saturated at cap+1.
        while len(leaves)>1:
            leaves.sort(key=lambda d:(len(d),max(d)))
            a,b=leaves[:2];leaves=leaves[2:];out={}
            def get(w):
                w=min(w,cap+1)
                if w not in out:out[w]=self.var()
                return out[w]
            for w,l in a.items():self.add(-l,get(w))
            for w,l in b.items():self.add(-l,get(w))
            for u,l in a.items():
                for v,m in b.items():self.add(-l,-m,get(u+v))
            if cap+1 in out:self.add(-out.pop(cap+1))
            if out:leaves.append(out)
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.c)}\n')
            for l in self.c:f.write(' '.join(map(str,l))+' 0\n')

def group_partition(ws,adj):
    n=len(ws);rng=random.Random(926);best=None
    for i in range(120):
        if i%3==0:order=sorted(range(n),key=lambda j:(adj[j].bit_count()+rng.randrange(20),-R.score(ws[j]),j))
        elif i%3==1:order=sorted(range(n),key=lambda j:(-R.score(ws[j]),adj[j].bit_count()+rng.randrange(50),j))
        else:order=sorted(range(n),key=lambda j:(rng.random()*n/2+adj[j].bit_count(),j))
        gr=R.greedy_group(order,adj);val=sum(max(R.score(ws[j]) for j in g) for g in gr)
        if best is None or val<best[0]:best=(val,gr)
    return best

def build(root,sel,ex,rows_limit=12,cap_limit=200,require_low=False):
    ids,L=R.ROOTS[root];base=list(map(R.decode,ids))+list(sel);L-=sum(map(R.score,sel));ws,R0=R.pool(base,ex);adj=R.adjbits(base,ws,R0);n=len(ws)
    C=CNF(n)
    for i in range(n):
        for j in range(i):
            if not ((adj[i]>>j)&1):C.add(-i-1,-j-1)
    # Exact Sardinas-Patterson reachability. Candidate word membership is
    # represented by its variable, fixed base words by None (constant true).
    # Reachable nonempty suffixes are closed under every selected word.
    words=base+ws; membership={w:None for w in base};membership.update({w:i+1 for i,w in enumerate(ws)})
    suffix=sorted({w[k:] for w in words for k in range(1,len(w))})
    reach={s:C.var() for s in suffix}
    for i,w in enumerate(words):
        for v in words[:i]:
            t=R.cmp(w,v)
            if t is not None:
                assert t and t in reach
                C.add(*[-membership[u] for u in (w,v) if membership[u] is not None],reach[t])
    for s in suffix:
        for w in words:
            t=R.cmp(s,w)
            if t is None:continue
            cl=[-reach[s]]
            if membership[w] is not None:cl.append(-membership[w])
            if t:
                assert t in reach
                cl.append(reach[t])
            C.add(*cl)
    if require_low:C.add(*[i+1 for i,w in enumerate(ws) if R.typ(w)[0]<=3])
    M,groups=group_partition(ws,adj)
    def rowscore(i):return R.score(ws[i])
    deficits=[]
    for g in groups:
        m=max(map(rowscore,g));none=C.var();C.add(*[i+1 for i in g],none)
        deficits.append([(i+1,m-rowscore(i)) for i in g]+[(none,m)])
    C.totalizer(deficits,M-(L+1))
    print('SCORE CNF',root,'base',base,'pool',n,'cliques',len(groups),'max',M,'threshold',L+1,'vars',C.n,'clauses',len(C.c),flush=True)
    rel=R.constraints(base,ws,adj)
    for a,b,tag in G.rows(base,ws):rel.add(a,b,tag)
    for _ in range(3):
        res,U,lam,red=rel.solve();assert res is not None
        if not R.cuts(rel,adj,res.x):break
    res,U,lam,red=rel.solve();assert res is not None
    D=10**18;delta=U-(L+1)*D
    if delta<0:C.add();return C,base,ws,[],L # exact dual proof separately needed; avoid counting SAT certificate alone
    # Forced membership exclusions are consequences of the exact loss identity.
    for i,r in enumerate(red):
        if r>delta:C.add(i+1)
        if r< -delta:C.add(-i-1)
    for a,b,l in zip(rel.rows,rel.rhs,lam):
        if l>delta and b==1 and int(a.max())==1:C.add(*[int(i)+1 for i in np.flatnonzero(a)])
    # Add a bounded number of exact integer upper constraints. Prioritize large
    # dual contribution and small totalizer cap; floor division is safe.
    chosen=[];seen=set()
    for i in sorted(range(len(lam)),key=lambda i:-lam[i]*rel.rhs[i]):
        a=rel.rows[i];b=rel.rhs[i]
        if not lam[i] or (b==1 and int(a.max())==1):continue
        q=max(1,(b+cap_limit)//(cap_limit+1));a2=a//q;b2=b//q
        if not a2.any() or sum(int(max(a2[j] for j in g)) for g in groups)<=b2:continue
        k=(a2.tobytes(),b2)
        if k in seen:continue
        seen.add(k)
        chosen.append((i,q,b2,rel.tags[i]));C.totalizer([[(j+1,int(a2[j])) for j in g] for g in groups],b2)
        if len(chosen)>=rows_limit:break
    print('ALL CNF',C.n,len(C.c),'chosen',chosen,'dual gap',delta/D,flush=True)
    return C,base,ws,chosen,L

def minimal_collision(base,words):
    assert R.sp(base+words) is None
    w=words[:];k=0
    while k<len(w):
        if R.sp(base+w[:k]+w[k+1:]) is None:w.pop(k)
        else:k+=1
    assert w and R.sp(base+w) is None
    return w

def run(root,sel=(),ex=(),name='whole',seconds=120,rows=12):
    C,base,ws,chosen,L=build(root,sel,ex,rows_limit=rows,require_low=(name=='alllow'));p=pathlib.Path(os.environ.get('SATDIR','/tmp/a26/sat'));p.mkdir(parents=True,exist_ok=True);p=p/f'r{root}-{name}';p.mkdir(exist_ok=True)
    (p/'instance.json').write_text(json.dumps({'root':root,'selected':sel,'excluded':ex,'base':base,'words':ws,'score_threshold':L+1,'rows':chosen}))
    log=[];start=time.monotonic()
    for k in range(1000):
        C.write(p/'input.cnf');out=subprocess.run([CADICAL,'--plain','--lrat','--no-binary','-q','-t',str(seconds),str(p/'input.cnf'),str(p/'proof.lrat')],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        (p/'solver.log').write_text(out.stdout)
        if out.returncode==20:
            print('UNSAT',root,name,'iterations',k,'seconds',time.monotonic()-start,'proof bytes',(p/'proof.lrat').stat().st_size,flush=True);return True
        if out.returncode!=10:
            print('UNKNOWN',root,name,k,'seconds',time.monotonic()-start,'code',out.returncode,flush=True);return False
        x=set(int(v) for line in out.stdout.splitlines() if line.startswith('v ') for v in line[2:].split() if int(v)>0);w=[v for j,v in enumerate(ws,1) if j in x]
        assert sum(map(R.score,w))>L
        if R.sp(base+w) is not None:
            print('LITERAL UD WITNESS',root,name,base+w,'score',sum(map(R.score,w)),L,flush=True);return False
        bad=minimal_collision(base,w);cl=tuple(-ws.index(v)-1 for v in bad);C.add(*cl);log.append(bad)
        (p/'collision_cuts.json').write_text(json.dumps(log));print('SAT relaxation',k,'score',sum(map(R.score,w)),'collision',bad,flush=True)
    return False
if __name__=='__main__':
    root=int(sys.argv[1]);name=sys.argv[2] if len(sys.argv)>2 else 'whole';t=next((x for x in R.tasks(root) if x[1]==name),None) if name not in ('whole','alllow') else (root,name,(),())
    run(root,t[2],t[3],name,seconds=int(os.environ.get('SATSECONDS','120')),rows=int(os.environ.get('SATROWS','12')))
