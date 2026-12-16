"""Deterministic discovery and kernel replay of the reduced backward-word cactus certificate.
Run in a new directory with Lean 4.36.0-rc2; Python is untrusted.
The original A19 lower-table idea and A5 mixed-cycle refinement are credited.
"""
from collections import defaultdict, deque, Counter
from itertools import product, combinations_with_replacement
from math import gcd
from functools import lru_cache
import argparse, time
P=argparse.ArgumentParser()
P.add_argument('--markers', default='012')
P.add_argument('--max-marker',type=int,default=2)
P.add_argument('--imbalance',type=int,default=4)
P.add_argument('--partial-imbalance',type=int)
P.add_argument('--low-exact',type=int,default=3)
P.add_argument('--max-rounds',type=int,default=10)
P.add_argument('--save')
P.add_argument('--orbits', default='1,2,3,5,6,11,12,13,15,17,18,19,28,30,33,34')
P.add_argument('--mixed', action='store_true', default=True)
P.add_argument('--out',required=True)
P.add_argument('--generate-only',action='store_true')
P.add_argument('--lean',default='lean')
P.add_argument('--jobs',type=int,default=3)
P.add_argument('--timeout',type=int,default=900)
args=P.parse_args(); D=args.low_exact; I=args.imbalance; J=args.partial_imbalance if args.partial_imbalance is not None else I; M=args.max_marker
# Mod-4 tags after cutoff D, starting at D+1.
def tag(d):return d if d<=D else D+1+(d-(D+1))%4
def adddeg(h,k):return tag(h+k)
def bits(n):
    while n:
        l=n&-n;yield l.bit_length()-1;n-=l
def sub(F,G):return all(not (f&~g) for f,g in zip(F,G))
def contains(L,F):return any(sub(G,F) for G in L)
def addmin(L,F):
    if contains(L,F):return False
    L[:]=[G for G in L if not sub(F,G)];L.append(F);return True
def plus(v,w):return tuple(x+y for x,y in zip(v,w))
def minus(v,w):return tuple(x-y for x,y in zip(v,w))
E=[(1,0,0),(0,1,0),(0,0,1)]
TGT=[]
for d in range(D+1):
    for a in range(d+1):
        for b in range(d-a+1):
            p=(a,b,d-a-b);TGT.append((d,-1,p,p))
for i in map(int,args.markers):
    j,k=[x for x in range(3) if x!=i]
    for a,z,b in product(range(M+1),range(-I,I+1),range(2)):
        p=[0]*3;p[i]=a;p[j]=b;p[k]=b-z
        TGT.append((D+1+(sum(p)-(D+1))%4,i,(a,z,b),tuple(p)))
def orbit_key(T):
    h,i,q,p=T
    if i<0: return (h,-1,*sorted(p))
    a,z,b=q
    return (h,0,a,abs(z),min(b,(b-z)%2))
ORBS=sorted(set(map(orbit_key,TGT)))
if args.orbits!='all':
    ids=set(map(int,args.orbits.split(','))) if args.orbits else set()
    TGT=[t for t in TGT if ORBS.index(orbit_key(t)) in ids]
N=len(TGT)
V={-1:[(a,b,c) for a in range(D+1) for b in range(D+1-a) for c in range(D+1-a-b)]}
for i in range(3):V[i]=list(product(range(M+1),range(-J,J+1),range(2)))
VI={i:{q:k for k,q in enumerate(v)} for i,v in V.items()}
def proj(i,p):
    if i==-1:return p
    j,k=[x for x in range(3) if x!=i];return (p[i],p[j]-p[k],p[j]%2)
def valadd(i,v,w):
    x=plus(v,w);return x if i==-1 else (*x[:2],x[2]%2)
def valsub(i,v,w):
    x=minus(v,w);return x if i==-1 else (*x[:2],x[2]%2)
def bit(i,q):return 1<<VI[i][q] if q in VI[i] else 0
MASK=tuple(sum(1<<l for l,u in enumerate(V[i]) if (all(x<=y for x,y in zip(u,q)) if i==-1 else u[0]<=q[0])) for h,i,q,p in TGT)
R0=tuple(bit(i,(0,0,0)) for h,i,q,p in TGT)
def good(P,Q):
    _,i,_,p=P;_,j,_,q=Q;v=minus(p,q)
    if i==j==-1:return gcd(*v)==1
    if i==-1:i=j
    if j==-1:j=i
    if i==j:
        s,t=[x for x in range(3) if x!=i];z=gcd(v[i],v[s]-v[t])
    else:
        k=3-i-j;z=abs(v[i]+v[j]-v[k])
    return z==1 or (z>0 and z&(z-1)==0 and any(x%2 for x in v))
ADJ=tuple(sum(1<<j for j,Q in enumerate(TGT) if good(P,Q)) for P in TGT)
PRE={}
for h in range(D+5):
    for n in range(3):
        for ports in combinations_with_replacement(range(3),n):
            v=tuple(ports.count(i) for i in range(3))
            PRE[h,ports]=tuple(bit(i,valsub(i,q,proj(i,v))) if d==adddeg(h,n) else 0 for d,i,q,p in TGT)
PORT={p:tuple(bit(i,proj(i,tuple(p.count(j) for j in range(3)))) for d,i,q,r in TGT) for n in (1,2) for p in product(range(3),repeat=n)}
@lru_cache(None)
def addmask(i,m,n):
    out=0
    for a in bits(m):
        for b in bits(n):out|=bit(i,valadd(i,V[i][a],V[i][b]))
    return out
@lru_cache(None)
def combine(F,G):return tuple(addmask(i,m,n)&z for (_,i,_,_),m,n,z in zip(TGT,F,G,MASK))
@lru_cache(None)
def feasible(h,F,ports):return sum(1<<i for i,(m,n) in enumerate(zip(F,PRE[h,tuple(sorted(ports))])) if m&n)
def accept(h,F):return bool(feasible(h,F,()))
@lru_cache(None)
def bridge(h,F):
    L=[feasible(h,F,(x,)) for x in range(3)]
    return tuple(((PORT[(0,)][i] if a&L[0] else 0)|(PORT[(1,)][i] if a&L[1] else 0)|(PORT[(2,)][i] if a&L[2] else 0))&MASK[i] for i,a in enumerate(ADJ))
@lru_cache(None)
def trans(h,F):
    L={(x,y):feasible(h,F,(x,y)) for x,y in product(range(3),repeat=2)}
    return tuple(sum((a&L[x,y])<<(y*N) for y in range(3)) for x in range(3) for a in ADJ)
IMAGE={}
def comp(A,B):
    cache=IMAGE.setdefault(B,{0:0});out=[]
    for row in A:
        val=cache.get(row)
        if val is None:
            val=0
            for i in bits(row):val|=B[i]
            cache[row]=val
        out.append(val)
    return tuple(out)
@lru_cache(None)
def close(A):
    out=[]
    for i,a in enumerate(ADJ):
        m=0
        for x,y in product(range(3),repeat=2):
            if (not args.mixed or x!=y) and A[x*N+i]&(a<<(y*N)):m|=PORT[x,y][i]
        out.append(m&MASK[i])
    return tuple(out)
def roots(B):
    R=defaultdict(list);R[0,0]=[R0];Q=deque([(0,0,R0)])
    while Q:
        h,s,F=Q.popleft()
        if F not in R[h,s]:continue
        for (e,t),Gs in B.items():
            hp,sp=adddeg(h,e),min(2,s+t)
            for G in Gs:
                H=combine(F,G)
                if sp==2 and not accept(hp,H):raise AssertionError(('unaccepted root',hp,sp))
                if addmin(R[hp,sp],H):Q.append((hp,sp,H))
                if sum(map(len,R.values()))>1000: raise AssertionError('root cap')
    return R
def walk_end(A):
    for row in A:
        if row:return TGT[((row&-row).bit_length()-1)%N][0]
    return -1
def walks(T,old):
    groups=defaultdict(list)
    for A in old:addmin(groups[walk_end(A)],A)
    for A,B in product(T,repeat=2):
        C=comp(A,B);addmin(groups[walk_end(C)],C)
    Q=deque((d,A) for d,L in groups.items() for A in L);seen=set()
    while Q:
        d,A=Q.popleft()
        if A in seen:continue
        seen.add(A)
        if A not in groups[d]:continue
        for B in T:
            C=comp(A,B);e=walk_end(C)
            if addmin(groups[e],C):Q.append((e,C))
            if sum(map(len,groups.values()))>1500: raise AssertionError('walk cap')
    return [A for L in groups.values() for A in L]
def discover():
    B={(1,1):[bridge(0,R0)]};W=[]
    # Maintain one lower representative per attachment type, the intersection
    # of all attachment tables observed. This is stronger than greedy minima.
    def meet(A,B):return tuple(x&y for x,y in zip(A,B))
    def intersect(D,k,F):
        if k not in D:D[k]=[F]
        else:D[k]=[meet(D[k][0],F)]
    for rnd in range(args.max_rounds):
        R=roots(B);Bnew={};T=[]
        for (h,s),Fs in R.items():
            for F in Fs:
                intersect(Bnew,(1,min(2,s+1)),bridge(h,F));addmin(T,trans(h,F))
        W=walks(T,W)
        for A in W:intersect(Bnew,(2,2),close(A))
        for k,Fs in B.items():
            for F in Fs:intersect(Bnew,k,F)
        print(rnd,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in Bnew.items()],'T',len(T),'W',len(W),flush=True)
        if B==Bnew:return R,Bnew,T,W
        B=Bnew
    raise AssertionError('not closed')
def verify(R,B,T,W):
    c=Counter();assert contains(R[0,0],R0)
    for (h,s),Fs in R.items():
        for F in Fs:
            if s==2:assert accept(h,F);c['accept']+=1
            assert contains(B[1,min(2,s+1)],bridge(h,F));c['bridge']+=1
            assert contains(T,trans(h,F));c['transition']+=1
            for (e,t),Gs in B.items():
                for G in Gs:assert contains(R[adddeg(h,e),min(2,s+t)],combine(F,G));c['sum']+=1
    groups=defaultdict(list)
    for A in W:groups[walk_end(A)].append(A)
    def covered(A):return contains(groups[walk_end(A)],A) or contains(groups[-1],A)
    for A,D in product(T,repeat=2):assert covered(comp(A,D));c['two-step']+=1
    for A in W:
        assert contains(B[2,2],close(A));c['close']+=1
        for D in T:assert covered(comp(A,D));c['extend']+=1
    print('PASS',dict(c),'targets',N,'R',sum(map(len,R.values())),'B',sum(map(len,B.values())),'T',len(T),'W',len(W),flush=True)

# Per-entry backwards universality. All retained masks are underapproximations.
# A generated certificate never needs to trust Python's closure search.
def make_catalog(R,B,T,W):
    n=N; mask=(1<<n)-1
    root=[(h,s,F) for (h,s),Fs in R.items() for F in Fs]
    nr,nt=len(root),len(T)
    def choose(h,s,F):
        return next(i for i,(k,t,G) in enumerate(root) if k==h and t==s and sub(G,F))
    leaf=choose(0,0,R0)
    cycle=choose(2,2,B[2,2][0])
    bridges=[choose(1,min(2,s+1),bridge(h,F)) for h,s,F in root]
    sums=[[choose(adddeg(h,k),min(2,s+t),combine(F,G)) for k,t,G in root] for h,s,F in root]
    assigned=[next(i for i,A in enumerate(T) if sub(A,trans(h,F))) for h,s,F in root]
    fac=[[mask]*9 for _ in T]
    for (h,s,F),ti in zip(root,assigned):
        for x,y in product(range(3),repeat=2):fac[ti][3*x+y]&=feasible(h,F,(x,y))
    for ti,A in enumerate(T):
        full=tuple(sum((a&fac[ti][3*x+y])<<(y*n) for y in range(3)) for x in range(3) for a in ADJ)
        assert sub(A,full)
    single=[[feasible(h,F,(x,)) for x in range(3)] for h,s,F in root]
    print('arbitrary root merges',nr**2,'bridge choices',nr,'transition choices',nr,flush=True)
    hoods={0:0}
    def hood(m):
        if m not in hoods:
            h=0
            for q in bits(m):h|=ADJ[q]
            hoods[m]=h
        return hoods[m]
    assert all((ADJ[p]>>q&1)==(ADJ[q]>>p&1) for p in range(n) for q in range(n))
    @lru_cache(None)
    def pre(t,S):
        out=0
        for a,b in product(range(3),repeat=2):
            v=0
            for c in range(3):v|=hood(((S>>(n*(3*a+c)))&mask)&fac[t][3*b+c])
            out|=v<<(n*(3*a+b))
        return out
    def subset(a,b):return a&b==a
    autos=[]
    for p,row in enumerate(root[cycle][2]):
        for j in bits(row):
            v=V[TGT[p][1]][j]
            terminal=sum(ADJ[p]<<(n*(3*a+b)) for a,b in product(range(3),repeat=2) if a!=b and PORT[a,b][p]>>j&1)
            start=sum(1<<(n*(3*a+a)+p) for a in range(3))
            aux=[pre(t,terminal) for t in range(nt)]
            family=[]; queue=deque()
            def push(S):
                assert S&start,(p,v,'unaccepted',S)
                if any(subset(A,S) for A in family):return
                family[:]=[A for A in family if not subset(S,A)]
                family.append(S);queue.append(S)
            for t,u in product(range(nt),repeat=2):push(pre(t,aux[u]))
            while queue:
                S=queue.popleft()
                if S not in family:continue
                for t in range(nt):push(pre(t,S))
            def chosen(S):return min((i for i,A in enumerate(family) if subset(A,S)),key=lambda i:(family[i].bit_count(),i))
            pairs=[[chosen(pre(t,aux[u])) for u in range(nt)] for t in range(nt)]
            nxt=[[chosen(pre(t,S)) for S in family] for t in range(nt)]
            for t in range(nt):
                assert subset(aux[t],pre(t,terminal))
                for u in range(nt):assert subset(family[pairs[t][u]],pre(t,aux[u]))
                for i,S in enumerate(family):assert S&start and subset(family[nxt[t][i]],pre(t,S))
            autos.append((p,v,terminal,family,aux,pairs,nxt))
    print('backward entries',len(autos),'family states',sum(len(a[3]) for a in autos),'max family',max(len(a[3]) for a in autos),'hood dictionary',len(hoods),'pre cache',pre.cache_info(),flush=True)
    return root,fac,single,assigned,bridges,sums,leaf,cycle,autos,hoods


def emit(out,data):
    from pathlib import Path
    root,fac,single,assigned,bridges,sums,leaf,cycle,autos,hoods=data
    nr,nt=len(root),len(fac)
    opts='set_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option exponentiation.threshold 10000000\n'
    ns='namespace CactusWordData64\nopen CactusClosure2 CactusWord64 CactusWordCheck64\n'+opts
    end='\nend CactusWordData64\n'
    def write(mod,s,imports):
        (out/(mod+'.lean')).write_text(''.join('import '+m+'\n' for m in imports)+ns+s+end)
    def balanced(a,var='i',off=0):
        if len(a)==1:return a[0]
        mid=len(a)//2
        return f'(if {var} < {off+mid} then {balanced(a[:mid],var,off)} else {balanced(a[mid:],var,off+mid)})'
    def fn(a,default='0',var='i'):
        return f'(fun {var} => if {var} < {len(a)} then {balanced(a,var)} else {default})'
    def vec(v):return '⟨'+','.join(map(str,v))+'⟩'
    def pack(a,w):
        assert all(0<=x<1<<w for x in a)
        return hex(sum(x<<(w*i) for i,x in enumerate(a)))
    def packedfn(a):
        w=max(1,max(a).bit_length())
        return f'(fun i => slot {pack(a,w)} {w} i)'
    def pack2(a):
        w=max(1,max(x for r in a for x in r).bit_length())
        return f'(fun i j => slot {pack([x for r in a for x in r],w)} {w} ({len(a[0])}*i+j))'
    # Table dictionary values are actual Vec values, not trusted indices.
    vals=[()]; ix={():0}; tabs=[]
    for h,s,F in root:
        tab=[]
        for p,row in enumerate(F):
            vv=tuple(V[TGT[p][1]][j] for j in bits(row))
            if vv not in ix:ix[vv]=len(vals);vals.append(vv)
            tab.append(ix[vv])
        tabs.append(tab)
    targets=[]
    for h,i,q,_ in TGT:
        marker='none' if i<0 else ['some .red','some .green','some .blue'][i]
        targets.append(f'⟨{marker},{vec(q)},{h}⟩')
    lines=[f'def targets : Nat → Target := {fn(targets,targets[0])}',f'def values : Nat → List Vec := {fn(["["+",".join(map(vec,vv))+"]" for vv in vals],"[]")}',f'def adj : Nat → Nat := {fn(list(map(hex,ADJ)))}',f'def factors : Nat → Nat → Nat := {fn([fn(list(map(hex,f)),var="k") for f in fac],"(fun _ => 0)")}',f'def env : Env := ⟨{N},targets,values,adj,factors⟩']
    roots=[]
    for i,(h,s,_) in enumerate(root):roots.append(f'⟨{h},{s},{packedfn(tabs[i])},{fn(list(map(hex,single[i])))},{assigned[i]},{bridges[i]}⟩')
    lines+= [f'def roots : Nat → RootData := {fn(roots,roots[0])}',f'def cat : RootCatalog := ⟨{nr},{nt},roots,{pack2(sums)},{leaf},{cycle}⟩']
    write('CactusWordData64','\n'.join(lines),['CactusWordCheck64'])
    print('value dictionary',len(vals),'data bytes',(out/'CactusWordData64.lean').stat().st_size,flush=True)
    # Balanced reverse-neighborhood dictionary; subtree proofs are sharded.
    defs=[]; proofs=[]; counter=0
    def build(items):
        nonlocal counter
        if not items:return '.empty','HoodOK.empty'
        mid=len(items)//2;k,v=items[mid]
        if len(items)<=32:
            def literal(a):
                if not a:return '.empty'
                j=len(a)//2;k,v=a[j]
                return f'(.node {hex(k)} {hex(v)} {literal(a[:j])} {literal(a[j+1:])})'
            name=f'hoodPart{counter}';counter+=1
            defs.append(f'def {name} : HoodTree := {literal(items)}')
            proofs.append(f'theorem {name}OK : HoodOK env {name} := checkHoodTree_sound env {name} (by decide +kernel)')
            return name,name+'OK'
        l,hl=build(items[:mid]);r,hr=build(items[mid+1:]);name=f'hoodPart{counter}';counter+=1
        defs.append(f'def {name} : HoodTree := .node {hex(k)} {hex(v)} {l} {r}')
        proofs.append(f'theorem {name}OK : HoodOK env {name} := HoodOK.node (checkHoodEntry_sound env {hex(k)} {hex(v)} (by decide +kernel)) {hl} {hr}')
        return name,name+'OK'
    h,hh=build(sorted(hoods.items()));defs.append(f'def hood : HoodTree := {h}')
    write('CactusWordHood64','\n'.join(defs),['CactusWordData64'])
    write('CactusWordHoodProof64','\n'.join(proofs)+f'\ntheorem hoodOK : HoodOK env hood := {hh}',['CactusWordHood64'])
    # Root checks. A small RangeOK theorem per merge row avoids a huge reduction.
    mods=[];mergeNames=[]
    for i in range(nr):
        name=f'Merge{i}';mod=f'CactusWordRoot64_{i}'
        write(mod,f'theorem {name} : RangeOK (fun i => allN cat.nr (checkMergeRoot env cat i)) {i} 1 := checkedRange (by decide +kernel)',['CactusWordData64'])
        mods.append(mod);mergeNames.append(name)
    def join(names):
        if len(names)==1:return names[0]
        m=len(names)//2;return f'(rangeJoin {join(names[:m])} {join(names[m:])})'
    write('CactusWordRootProof64',f'''theorem goodAll : allN env.n (checkGood env)=true := by decide +kernel
 theorem goodOK : GoodOK env := checkGood_sound env (fun p hp => allN_sound goodAll hp)
 theorem acceptAll : allN cat.nr (checkAcceptRoot env cat)=true := by decide +kernel
 theorem bridgeAll : allN cat.nr (checkBridgeRoot env cat)=true := by decide +kernel
 theorem transAll : allN cat.nr (checkTransRoot env cat)=true := by decide +kernel
 theorem mergeAll : RangeOK (fun i => allN cat.nr (checkMergeRoot env cat i)) 0 {nr} := {join(mergeNames)}
 theorem rootOK : RootChecks env cat where
   leafOK := by decide +kernel
   acceptOK := fun i hi => allN_sound acceptAll hi
   bridgeOK := fun i hi => allN_sound bridgeAll hi
   transOK := fun i hi => allN_sound transAll hi
   mergeOK := fun i j hi hj => allN_sound (mergeAll i (Nat.zero_le i) hi) hj''',mods)
    # A separate module per automaton, with concrete finite checks and no axioms.
    amods=[];anames=[]
    for i,(p,v,terminal,family,aux,pairs,nxt) in enumerate(autos):
        name=f'aut{i}';mod=f'CactusWordAut64_{i}'
        lines=[f'def {name} : AutData := ⟨{p},{vec(v)},{hex(terminal)},{len(family)},{fn(list(map(hex,family)))},{fn(list(map(hex,aux)))},{pack2(pairs)},{pack2(nxt)}⟩']
        lines += [f'theorem {name}Start : allN {name}.size (fun i => startCheck env {name}.p ({name}.family i))=true := by decide +kernel',
                  f'theorem {name}Aux : allN cat.nt (fun t => preCheck env hood t ({name}.aux t) {name}.terminal)=true := by decide +kernel',
                  f'theorem {name}Pair : allN cat.nt (fun t => allN cat.nt (checkPair env hood {name} t))=true := by decide +kernel',
                  f'theorem {name}Next : allN cat.nt (fun t => allN {name}.size (checkNext env hood {name} t))=true := by decide +kernel',
                  f'''theorem {name}OK : AutChecks env hood cat.nt {name} where
  pbound := by decide +kernel
  finalOK := by decide +kernel
  startOK := fun i hi => allN_sound {name}Start hi
  auxOK := fun t ht => allN_sound {name}Aux ht
  pairOK := fun t u ht hu => allN_sound (allN_sound {name}Pair ht) hu
  nextOK := fun t j ht hj => allN_sound (allN_sound {name}Next ht) hj''']
        write(mod,'\n'.join(lines),['CactusWordHood64']);amods.append(mod);anames.append(name)
    write('CactusWordConcrete64',f'''def autos : List (VerifiedAut env hood cat.nt) := [{','.join('⟨'+a+','+a+'OK⟩' for a in anames)}]
 theorem cycleOK : cycleCheck env cat hood autos=true := by decide +kernel
 def certified : WordCertificate := certificate env cat hood goodOK hoodOK rootOK autos cycleOK
 theorem robust_all_concrete (d : Dec) (hs : 2≤decSize d) : ∃ L : DLabel d, valid L (rootCount L) := robust_all certified d hs
 #print axioms certified
 #print axioms robust_all_concrete''',['CactusWordRootProof64','CactusWordHoodProof64']+amods)
    return mods,amods


def main():
    import os,shutil,subprocess,concurrent.futures
    from pathlib import Path
    out=Path(args.out).resolve()
    if out.exists() and any(out.iterdir()):raise SystemExit('Use a new empty --out directory')
    out.mkdir(parents=True,exist_ok=True)
    source=Path(__file__).resolve().parent
    for f in ['CactusClosure2.lean','CactusWord64.lean','CactusWordCheck64.lean']:shutil.copyfile(source/f,out/f)
    t=time.monotonic();print('targets',N,'orbits',args.orbits,flush=True)
    result=discover();verify(*result)
    data=make_catalog(*result);mods,amods=emit(out,data)
    print('generated',len(mods),'root modules',len(amods),'automata modules',round(time.monotonic()-t,3),'seconds',flush=True)
    if args.generate_only:return
    lean=shutil.which(args.lean)
    if not lean:raise SystemExit('Lean executable not found')
    env=dict(os.environ,LEAN_PATH=str(out));logs=out/'logs';logs.mkdir(exist_ok=True)
    def check(m):
        t=time.monotonic()
        with (logs/(m+'.log')).open('w') as f:
            try:r=subprocess.run([lean,'-j1','-o',m+'.olean',m+'.lean'],cwd=out,env=env,stdout=f,stderr=subprocess.STDOUT,timeout=args.timeout);ok=r.returncode==0
            except subprocess.TimeoutExpired:ok=False;f.write('\nTIMEOUT\n')
        print('PASS' if ok else 'FAIL',m,round(time.monotonic()-t,3),flush=True)
        return ok
    def group(ms):
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            for ok in pool.map(check,ms):
                if not ok:print('at least one module failed; see logs',flush=True)
        if any(not (out/(m+'.olean')).exists() for m in ms):raise SystemExit('Kernel replay failed')
    print(subprocess.check_output([lean,'--version'],text=True),end='')
    for m in ['CactusClosure2','CactusWord64','CactusWordCheck64','CactusWordData64','CactusWordHood64']:
        if not check(m):raise SystemExit('Kernel replay failed')
    group(['CactusWordHoodProof64']+mods+amods)
    for m in ['CactusWordRootProof64','CactusWordConcrete64']:
        if not check(m):raise SystemExit('Kernel replay failed')
    print((logs/'CactusWordConcrete64.log').read_text(),end='');print('KERNEL PASS',round(time.monotonic()-t,3),'seconds',flush=True)

if __name__=='__main__':main()
