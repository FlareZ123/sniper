# Exact completion of the 12 candidate nine-vertex E-patterns.
import itertools as I, sys
P=list(I.combinations(range(8),2)); T=list(I.combinations(range(8),3)); U=set(range(9)); all3=list(I.combinations(range(9),3)); all4=list(I.combinations(range(9),4)); all5=list(I.combinations(range(9),5))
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

def boundary(s):return {s[:i]+s[i+1:]: (1 if i%2==0 else P0-1) for i in range(len(s))}

def conn(v, present):
    adj={w:set() for w in U-{v}}
    for t in present:
        if v in t:
            a,b=(w for w in t if w!=v);adj[a].add(b);adj[b].add(a)
    reached=set(); todo=[min(adj)]
    while todo:
        w=todo.pop()
        if w in reached:continue
        reached.add(w);todo.extend(adj[w]-reached)
    return len(reached)==8

rows=[tuple(map(int,line.split())) for line in open(sys.argv[1])]
assert len(rows)==12 and all(row[2]==0 for row in rows)
seen=[]
for G,M,*_ in rows:
    E={t for i,t in enumerate(T) if M>>i&1}|{p+(8,) for i,p in enumerate(P) if G>>i&1};present=set(all3)-E
    cand=[s for s in all4 if all(t in present for t in I.combinations(s,3))];n=len(cand); ed=[sum(v in t for t in E) for v in U];td=[sum(v in t for t in cand) for v in U];target=[td[v]-(21-ed[v]) for v in U]
    if not all(conn(v,present) for v in U): seen.append((G,0,0,0)); continue
    byv=[sum(1<<i for i,t in enumerate(cand) if v in t) for v in U];fives=[sum(1<<i for i,t in enumerate(cand) if set(t)<set(s)) for s in all5 if all(t in present for t in I.combinations(s,3))]
    cnt=[0]*4; sols=[]
    def dfs(S,rem):
        while 1:
            k=n-21-S.bit_count(); a=rem.bit_count()
            if k<0 or k>a:return
            if k==0:rem=0
            elif k==a:S|=rem;rem=0
            yes=no=0
            for v in U:
                k=target[v]-(S&byv[v]).bit_count(); u=rem&byv[v]; a=u.bit_count()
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
            chosen=[t for i,t in enumerate(cand) if not S>>i&1]
            if rank([boundary(s) for s in chosen])!=21:return
            cnt[1]+=1
            for v in U:
                cols=[boundary(tuple(w for w in s if w!=v)) for s in chosen if v in s]
                if rank(cols)!=len(cols):return
            cnt[2]+=1;sols.append(chosen);return
        v=min((v for v in U if rem&byv[v]),key=lambda v:(rem&byv[v]).bit_count())
        bit=(rem&byv[v])&-(rem&byv[v]); dfs(S|bit,rem^bit);dfs(S,rem^bit)
    dfs(0,(1<<n)-1)
    print(G,M,'degrees',ed,'omissions',target,'fives',len(fives),'feasible/rank/global+links',cnt[:3],flush=True)
    seen.append((G,*cnt[:3]))
    assert not sols
assert [x for x in seen if x[1]]==[(304796,1,0,0),(305712,1,1,0)]
print('PASS: all 12 candidates excluded over every field')
