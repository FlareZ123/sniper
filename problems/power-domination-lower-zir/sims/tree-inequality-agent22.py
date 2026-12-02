"""Exact finite-state certificate: gamma_P(T) <= zir(T) for every finite tree.

Agent 22, 2026-12-02. Python 3.10+, standard library only.
Default: construct and verify the all-order inductive certificate.
Optional --diagnostics: independently compare literal forcing on plane trees
of orders 1..8 (diagnostics do not establish the all-order result).
"""
from functools import lru_cache

def elems(b):
    while b:
        t=b&-b;b^=t;yield t.bit_length()-1

@lru_cache(None)
def antichain(B):
    arr=list(elems(B))
    return sum(1<<b for b in arr if not any(a!=b and a&b==a for a in arr))

@lru_cache(None)
def conv(F,T):
    out=0
    for f in (0,1):
        for a in elems((F>>(3*f))&7):
            for b in elems((T>>(2*f))&3):
                out|=1<<(3*f+min(2,a+b))
    return out

@lru_cache(None)
def local(allowed,F):
    out=0
    for p in (0,1):
        for f in (0,1):
            if allowed>>f&1 and any(f or p+c!=1 for c in elems((F>>(3*f))&7)):
                out|=1<<(2*p+f)
    return out

@lru_cache(None)
def append_base(F,T):
    a,A=F;b,B=T
    return conv(a,b),antichain(sum(1<<x for x in set([conv(m,b) for m in elems(A)]+[conv(a,m) for m in elems(B)])))

@lru_cache(None)
def root_base(l,F):
    a,A=F;allowed=1 if l else 3
    masks={local(allowed,m) for m in elems(A)}
    if l:masks.add(local(2,a))
    return local(allowed,a),antichain(sum(1<<m for m in masks))

def base_accept(T):return all(m&3 for m in elems(T[1]))

def enumerate_base():
    T=[];F=[];ti={};fi={}
    def add(st,idx,s):
        if s not in idx:idx[s]=len(st);st.append(s)
        return idx[s]
    add(F,fi,(9,0))
    while True:
        old=len(T),len(F)
        for f in F[:]:
            for l in (0,1):add(T,ti,root_base(l,f))
        for f in F[:]:
            for t in T[:]:add(F,fi,append_base(f,t))
        if old==(len(T),len(F)):break

    acc=[base_accept(t) for t in T]
    app=[[fi[append_base(f,t)] for t in T] for f in F]
    root=[[ti[root_base(l,f)] for f in F] for l in (0,1)]
    # Context transitions: T -> F for each fixed F, F -> F for each fixed T,
    # and F -> T for each root label.
    tctx=app
    fctx=[[app[i][j] for i in range(len(F))] for j in range(len(T))]
    ct=list(map(int,acc));cf=[0]*len(F)
    while True:
        d={};nt=[]
        for i in range(len(T)):
            key=(acc[i],*(cf[c[i]] for c in tctx));nt.append(d.setdefault(key,len(d)))
        d={};nf=[]
        for i in range(len(F)):
            key=(*(cf[c[i]] for c in fctx),*(ct[c[i]] for c in root));nf.append(d.setdefault(key,len(d)))
        stable=(len(set(nt))==len(set(ct)) and len(set(nf))==len(set(cf)))
        ct,cf=nt,nf
        if stable:break
    tr=[ct.index(i) for i in range(len(set(ct)))];fr=[cf.index(i) for i in range(len(set(cf)))];empty=cf[0]
    # Verify the quotient is a congruence, not merely a heuristic compression.
    assert all(acc[i]==acc[tr[ct[i]]] for i in range(len(T)))
    assert all(ct[root[l][i]]==ct[root[l][fr[cf[i]]]] for l in (0,1) for i in range(len(F)))
    assert all(cf[app[i][j]]==cf[app[fr[cf[i]]][tr[ct[j]]]] for i in range(len(F)) for j in range(len(T)))
    print('raw base tree/forest states:',len(T),len(F))
    app=[[cf[app[i][j]] for j in tr] for i in fr];root=[[ct[c[i]] for i in fr] for c in root];acc=[acc[i] for i in tr]
    nt,nf=len(tr),len(fr);tctx=app;fctx=[[app[i][j] for i in range(nf)] for j in range(nt)]
    gt=[[not acc[j] or acc[i] for j in range(nt)] for i in range(nt)];gf=[[True]*nf for i in range(nf)]
    while True:
        changed=False
        for i in range(nt):
            for j in range(nt):
                if gt[i][j] and any(not gf[c[i]][c[j]] for c in tctx):gt[i][j]=False;changed=True
        for i in range(nf):
            for j in range(nf):
                if gf[i][j] and (any(not gf[c[i]][c[j]] for c in fctx) or any(not gt[c[i]][c[j]] for c in root)):gf[i][j]=False;changed=True
        if not changed:break
    lt=set(i for i,a in enumerate(acc) if a);lf=set()
    while True:
        old=len(lt),len(lf)
        lt.update(i for i in range(nt) if any(c[i] in lf for c in tctx))
        lf.update(i for i in range(nf) if any(c[i] in lf for c in fctx) or any(c[i] in lt for c in root))
        if old==(len(lt),len(lf)):break
    # Verify acceptance implication and simulation for every retained pair.
    assert all(not gt[i][j] or (not acc[j] or acc[i]) and all(gf[c[i]][c[j]] for c in tctx) for i in range(nt) for j in range(nt))
    assert all(not gf[i][j] or all(gf[c[i]][c[j]] for c in fctx) and all(gt[c[i]][c[j]] for c in root) for i in range(nf) for j in range(nf))
    # Dead states cannot reach an accepting tree context.
    assert all(i in lt or (not acc[i] and all(c[i] not in lf for c in tctx)) for i in range(nt))
    assert all(i in lf or (all(c[i] not in lf for c in fctx) and all(c[i] not in lt for c in root)) for i in range(nf))
    print('base minimized T/F' ,nt,nf,'live',len(lt),len(lf),'acc',sum(acc),'dominance',sum(map(sum,gt)),sum(map(sum,gf)),flush=True)
    return app,root,acc,gt,gf,lt,lf,empty

app,root,acc,gt,gf,lt,lf,empty=enumerate_base()
D_t=sum(1<<i for i in range(len(gt)) if i not in lt);D_f=sum(1<<i for i in range(len(gf)) if i not in lf)
dom_t=[sum(1<<j for j in range(len(gt)) if i!=j and gt[i][j]) for i in range(len(gt))]
dom_f=[sum(1<<j for j in range(len(gf)) if i!=j and gf[i][j]) for i in range(len(gf))]

@lru_cache(None)
def reduce(E,sort):
    E&=~(D_t if sort==0 else D_f)
    original=E
    dom=dom_t if sort==0 else dom_f
    # Retain exactly the undominated elements of the original set.
    for i in elems(original):E&=~dom[i]
    # Every discarded live state has a retained dominator.
    assert all((E>>i)&1 or any((dom[j]>>i)&1 for j in elems(E)) for i in elems(original))
    return E

@lru_cache(None)
def append_z(F,T):
    a,A=F;b,B=T;q=app[a][b]
    if q not in lf:return None
    E=0
    for i in elems(A):E|=1<<app[i][b]
    for j in elems(B):E|=1<<app[a][j]
    return q,reduce(E,1)

@lru_cache(None)
def root_z(l,F):
    a,A=F;q=root[l][a]
    if q not in lt:return None
    E=0 if l else 1<<root[1][a]
    for i in elems(A):E|=1<<root[l][i]
    return q,reduce(E,0)

def accept(T):return acc[T[0]] and not any(acc[i] for i in elems(T[1]))

def root_pd(F):
    A,B=F;bonus=int(A<=1 and B)
    if A<=1 and not B:typ=0 # path-attachable
    elif A==1 and B:typ=2 # cannot attach at optimum
    else:typ=1 # attachable with one branch
    return typ,bonus

def append_pd(F,T):
    A,B=F
    return (min(2,A+int(T==0)),B or T==1),-int(T!=0)

def enumerate_product():
    T=[];F=[];ti={};fi={};TR=[];FR=[]
    def add(st,idx,s):
        if s not in idx:idx[s]=len(st);st.append(s)
        return idx[s]
    add(F,fi,((empty,0),(0,False)));FR.append((0,(),0))
    done_root=set();done_app=set()
    while True:
        old=len(T),len(F)
        for i,f in enumerate(F[:]):
            if i in done_root:continue
            done_root.add(i)
            for l in (0,1):
                z=root_z(l,f[0])
                if z is None:continue
                p,m=root_pd(f[1]);q=add(T,ti,(z,p));TR.append((q,(i,),l+m))
        for i,f in enumerate(F[:]):
            for j,t in enumerate(T[:]):
                if (i,j) in done_app:continue
                done_app.add((i,j));z=append_z(f[0],t[0])
                if z is None:continue
                p,m=append_pd(f[1],t[1]);q=add(F,fi,(z,p));FR.append((q,(i,j),m))

        if old==(len(T),len(F)):break
    return T,F,TR,FR

def prove():
    T,F,TR,FR=enumerate_product();at=[accept(t[0]) for t in T];lt={i for i,a in enumerate(at) if a};lf=set()
    print('reachable product tree/forest states:',len(T),len(F),'root/forest transitions:',len(TR),len(FR),'accepting:',len(lt))
    while True:
        old=len(lt),len(lf)
        for q,(i,),w in TR:
            if q in lt:lf.add(i)
        for q,cs,w in FR:
            if q in lf and cs:lf.add(cs[0]);lt.add(cs[1])
        if old==(len(lt),len(lf)):break
    TR=[t for t in TR if t[0] in lt];FR=[t for t in FR if t[0] in lf]
    print('live product',len(lt),len(lf),'trans',len(TR),len(FR),flush=True)
    INF=10**9;vt=[INF]*len(T);vf=[INF]*len(F)
    for it in range(20):
        pt,pf=vt.copy(),vf.copy()
        for q,cs,w in FR:
            if not cs:vf[q]=min(vf[q],w)
            elif vf[cs[0]]<INF and vt[cs[1]]<INF:vf[q]=min(vf[q],vf[cs[0]]+vt[cs[1]]+w)
        for q,(i,),w in TR:
            if vf[i]<INF:vt[q]=min(vt[q],vf[i]+w)

        if vt==pt and vf==pf:break
    # A finite lower-bound certificate is all that is needed. Verify it directly.
    assert vt==pt and vf==pf, 'potential construction did not stabilize'
    assert all(vt[i]<INF for i in lt) and all(vf[i]<INF for i in lf)
    assert all(i in lf for q,(i,),w in TR)
    assert all(not cs or (cs[0] in lf and cs[1] in lt) for q,cs,w in FR)
    assert all(vt[q]<=vf[i]+w for q,(i,),w in TR)
    assert all(vf[q]<=w+(vf[cs[0]]+vt[cs[1]] if cs else 0) for q,cs,w in FR)
    assert all(vt[i]>=1 for i,a in enumerate(at) if a)
    print('CERTIFIED all trees',flush=True)
    print('potential ranges T/F:',(min(vt[i] for i in lt),max(vt[i] for i in lt)),(min(vf[i] for i in lf),max(vf[i] for i in lf)))
    print('minimum accepting potential:',min(vt[i] for i,a in enumerate(at) if a),'passes:',it+1)
    return T,F,TR,FR,at,lt,lf,vt,vf

@lru_cache(None)
def size(shape):return 1+sum(size(c) for c in shape)

@lru_cache(None)
def forests(n):
    if n==0:return ((),)
    return tuple((t,)+rest for j in range(1,n+1) for t in trees(j) for rest in forests(n-j))

@lru_cache(None)
def trees(n):return forests(n-1)

@lru_cache(None)
def eval_base(shape,S):
    f=empty;shift=1
    for c in shape:
        f=app[f][eval_base(c,(S>>shift)&((1<<size(c))-1))];shift+=size(c)
    return root[S&1][f]

@lru_cache(None)
def eval_max(shape,S):
    f=(empty,0);shift=1
    for c in shape:
        t=eval_max(c,(S>>shift)&((1<<size(c))-1));shift+=size(c)
        if t is None:return None
        f=append_z(f,t)
        if f is None:return None
    return root_z(S&1,f)

@lru_cache(None)
def eval_pd(shape):
    f=(0,False);cuts=0
    for c in shape:
        t,m=eval_pd(c);f,w=append_pd(f,t);cuts+=m-w
    t,bonus=root_pd(f);return t,cuts-bonus

def diagnostics(maxn=8):
    total_trees=total_sets=0
    for n in range(1,maxn+1):
        for shape in trees(n):
            M=[]
            def visit(t,parent=-1):
                i=len(M);M.append(0)
                if parent>=0:M[i]|=1<<parent;M[parent]|=1<<i
                for c in t:visit(c,i)
            visit(shape);V=(1<<n)-1
            @lru_cache(None)
            def cl(S):
                while True:
                    old=S
                    for i in elems(S):
                        w=M[i]&~S
                        if w and not w&(w-1):S|=w
                    if S==old:return S
            good=[all(not (cl(S^(1<<i))>>i)&1 for i in elems(S)) for S in range(V+1)]
            gamma=n
            for Y in range(V+1):
                if Y.bit_count()>=gamma:continue
                B=Y
                for i in elems(Y):B|=M[i]
                if cl(B)==V:gamma=Y.bit_count()
            assert eval_pd(shape)[1]+1==gamma
            for S in range(V+1):
                assert acc[eval_base(shape,S)]==good[S]
                literal=good[S] and all(not good[S|(1<<i)] for i in elems(V^S))
                state=eval_max(shape,S)
                assert literal==(state is not None and accept(state))
                if literal:assert S.bit_count()>=gamma
            total_trees+=1;total_sets+=V+1
    print('literal diagnostics: plane trees',total_trees,'labeled sets',total_sets,'PASS')

if __name__=='__main__':
    import sys
    if not __debug__:raise SystemExit('Run without -O: assertions are the certificate checks.')
    prove()
    if '--diagnostics' in sys.argv:diagnostics()
