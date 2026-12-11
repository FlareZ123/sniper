# Exact ten-vertex completion; argument is concatenated C++ candidate list.
import itertools as I, sys, time
n=10; fcount=28; U=set(range(n)); P=list(I.combinations(range(n-1),2)); T=list(I.combinations(range(n-1),3)); all3=list(I.combinations(range(n),3)); all4=list(I.combinations(range(n),4)); all5=list(I.combinations(range(n),5))
P0=1000000007
def rank(cols):
    piv={}
    for col in cols:
        c=dict(col)
        while c:
            h=min(c); x=c[h]
            if h not in piv:
                inv=pow(x,-1,P0);piv[h]={i:(v*inv)%P0 for i,v in c.items()};break
            for i,v in piv[h].items():
                y=(c.get(i,0)-x*v)%P0
                if y:c[i]=y
                elif i in c:del c[i]
    return len(piv)
def rank2(cols):
    piv={}
    for x in cols:
        while x:
            b=x.bit_length()-1
            if b in piv:x^=piv[b]
            else:piv[b]=x;break
    return len(piv)
def boundary(s):return {s[:i]+s[i+1:]: (1 if i%2==0 else P0-1) for i in range(len(s))}
def bits_boundary(s,k):return sum(1<<k[s[:i]+s[i+1:]] for i in range(len(s)))
ix2={s:i for i,s in enumerate(I.combinations(range(n),2))};ix3={s:i for i,s in enumerate(all3)}
def conn(v,present):
    adj={w:set() for w in U-{v}}
    for t in present:
        if v in t:
            a,b=(w for w in t if w!=v);adj[a].add(b);adj[b].add(a)
    reached=set();todo=[min(adj)]
    while todo:
        w=todo.pop()
        if w in reached:continue
        reached.add(w);todo.extend(adj[w]-reached)
    return len(reached)==n-1
def edgeconn(e,present,chosen):
    adj={next(iter(set(t)-set(e))):set() for t in present if set(e)<set(t)}
    if not adj:return False
    for s in chosen:
        if set(e)<set(s):
            a,b=set(s)-set(e);adj[a].add(b);adj[b].add(a)
    seen=set();todo=[next(iter(adj))]
    while todo:
        a=todo.pop()
        if a in seen:continue
        seen.add(a);todo.extend(adj[a]-seen)
    return len(seen)==len(adj)
binaryonly='--binary' in sys.argv;limit=int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2].isdigit() else 10000000
rows=[tuple(map(int,line.split())) for line in open(sys.argv[1])];rows=[row for row in rows if not binaryonly or row[3]];rows.sort(key=lambda row:(-row[3],row[4]));print('rows',len(rows),flush=True)
Ncnt=0;allcnt=[0]*5;start=time.time()
for G,hi,lo,bb,_ in rows[:limit]:
    M=(hi<<64)|lo; E={t for i,t in enumerate(T) if M>>i&1}|{p+(n-1,) for i,p in enumerate(P) if G>>i&1};present=set(all3)-E
    cand=[s for s in all4 if all(t in present for t in I.combinations(s,3))];nt=len(cand); ed=[sum(v in t for t in E) for v in U];td=[sum(v in t for t in cand) for v in U];target=[td[v]-(fcount-ed[v]) for v in U]
    if not all(conn(v,present) for v in U):continue
    byv=[sum(1<<i for i,t in enumerate(cand) if v in t) for v in U];fives=[sum(1<<i for i,t in enumerate(cand) if set(t)<set(s)) for s in all5 if all(t in present for t in I.combinations(s,3))]
    bc=[bits_boundary(t,ix3) for t in cand];lc=[[bits_boundary(tuple(w for w in t if w!=v),ix2) if v in t else 0 for t in cand] for v in U];cnt=[0]*5
    def dfs(S,rem):
        while 1:
            k=nt-fcount-S.bit_count();a=rem.bit_count()
            if k<0 or k>a:return
            if k==0:rem=0
            elif k==a:S|=rem;rem=0
            yes=no=0
            for v in U:
                k=target[v]-(S&byv[v]).bit_count();u=rem&byv[v];a=u.bit_count()
                if k<0 or k>a:return
                if k==0:no|=u
                elif k==a:yes|=u
            for f in fives:
                k=2-(S&f).bit_count();u=rem&f;a=u.bit_count()
                if k>a:return
                if k==a:yes|=u
            if yes&no:return
            if not (yes|no):break
            S|=yes;rem&=~(yes|no)
        if not rem:
            cnt[0]+=1
            chosen=[t for i,t in enumerate(cand) if not S>>i&1];ix=[i for i in range(nt) if not S>>i&1]
            b2=bb and rank2([bc[i] for i in ix])==fcount
            if binaryonly and not b2:return
            if not b2 and rank([boundary(s) for s in chosen])!=fcount:return
            cnt[1]+=1
            for v in U:
                cols=[lc[v][i] for i in ix if lc[v][i]]
                b2=b2 and rank2(cols)==len(cols)
                if binaryonly and not b2:return
                if not b2 and rank([boundary(tuple(w for w in s if w!=v)) for s in chosen if v in s])!=len(cols):return
            cnt[2]+=1;cnt[3]+=b2
            edgeok=all(edgeconn(e,present,chosen) for e in I.combinations(U,2));cnt[4]+=edgeok
            print('SOLUTION',G,hi,lo,'mod2',bool(b2),'edgeconn',edgeok,'tetra',chosen,'missing',sorted(E),flush=True)
            return
        v=min((v for v in U if rem&byv[v]),key=lambda v:(rem&byv[v]).bit_count())
        avail=rem&byv[v];bit=max((1<<i for i in range(nt) if avail>>i&1),key=lambda b:sum(bool(f&b) and (S&f).bit_count()<2 for f in fives));dfs(S|bit,rem^bit);dfs(S,rem^bit)
    dfs(0,(1<<nt)-1)
    Ncnt+=1;allcnt=[x+y for x,y in zip(allcnt,cnt)]
    if Ncnt%100==0 or cnt[2]:print('progress',Ncnt,'all counts',allcnt,'time',round(time.time()-start,1),flush=True)
print('FINAL',Ncnt,allcnt,flush=True)
if len(rows)==8497 and not binaryonly and limit>=8497:
    assert allcnt==[20,0,0,0,0] and Ncnt==8497
    print('PASS: all ten-vertex candidates excluded over every field')
