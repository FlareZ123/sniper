import itertools as I,random
from collections import Counter,defaultdict
R=random.Random(2102)
P=tuple(range(3)); O=(3,4,5); L=tuple(range(6,19))
# 9 parent edges, triangle edges 10..12, 9 odd-low edges 13..21.
# Parent port index 0. A preference edge is indexed by its actual child port.
fixed=[None]+[(h,None) for h in P for _ in range(3)]+[(3,4),(4,5),(5,3)]+[(h,None) for h in O for _ in range(3)]
selected={3:{10,12,13},4:{16,17,18},5:{19,20,21}}
lowloop={14,15}
highloop={10,12}

def irreducible(ports):
    n=len(ports); gs=sorted(set(sum((list(p) for p in ports),[]))); allmask=(1<<n)-1
    masks={g:sum(1<<i for i,p in enumerate(ports) if g in p) for g in gs}
    for k in range(4):
        for deleted in I.combinations(gs,k):
            edges=[masks[g] for g in gs if g not in deleted]
            reached=0; best=0
            while reached!=allmask:
                x=(allmask^reached)&-(allmask^reached)
                while True:
                    y=x
                    for e in edges:
                        if x&e: x|=e
                    if x==y:break
                best=max(best,x.bit_count());reached|=x
            if best<n-1:return False
    return True

def order_edges(ports):
    # construct a linear order with the required detachment sets plus all
    # low unused-edge precedences (at least one of the two E options earlier).
    pred={i:set() for i in range(1,len(ports))}
    for h in O:
        allh={i for i,p in enumerate(ports) if i and h in p[:2]}
        for i in allh-selected[h]: pred[i]|=selected[h]
    options={}
    for y in L:
        pref=[i for i,p in enumerate(ports) if i and y in p[:2]]
        unused=[i for i,p in enumerate(ports) if i and y==p[2]]
        if len(pref)==2 and len(unused)==1:options[unused[0]]=set(pref)
    done=set();order=[]
    while len(order)<len(ports)-1:
        eligible=[i for i in pred if i not in done and pred[i]<=done and (i not in options or options[i]&done)]
        if not eligible:return None
        i=R.choice(eligible);done.add(i);order.append(i)
    return order

def effective(ports,order):
    # Variables correspond to equality path labels. Terminal stubs are (port,coord).
    # Each virtual triple and true triple has a single all-different constraint.
    loc={g:[(i,j) for i,p in enumerate(ports) for j,a in enumerate(p) if a==g] for g in L}
    terminal={g:loc[g] for g in L}
    for h in O:terminal[h]=[(i,ports[i].index(h)) for i in sorted(selected[h])]
    # Pair blocks at high groups; all parent mates chosen to avoid same low partners.
    pairs=[]
    for h in P:
        ids=[i for i,p in enumerate(ports) if i and p[0]==h]
        for k in ids:
            a,b=[i for i in ids if i!=k]
            if ports[a][1]!=ports[b][1]:break
        else:return None
        pairs += [((0,h),(k,0)),((a,0),(b,0))]
    for h in O:
        rem=[i for i,p in enumerate(ports) if i and h in p[:2] and i not in selected[h]]
        assert len(rem)==2
        pairs.append(tuple((i,ports[i].index(h)) for i in rem))
    # Equality edges are actual preferred equalities unless relaxed at loop endpoints.
    ehi=max(highloop,key=lambda i:order.index(i)) # choose either high endpoint; no restrictions
    # low loop must use a port earlier than its unused third incidence, if any.
    unused6=[i for i,p in enumerate(ports) if i and p[2]==6]
    elo=min(lowloop,key=lambda i:order.index(i))
    if unused6 and order.index(elo)>=order.index(unused6[0]):return None
    # actual owner of high loop is 3, actual low-loop owner is 6.
    assert 3 in ports[ehi][:2] and 6 in ports[elo][:2]
    # ensure high loop exceptions do not depend on other low loop (by order property anyway)
    if ports[ehi][2]==6:return None
    relax={ehi,elo}
    allslots=[(i,j) for i,p in enumerate(ports) for j in range(len(p))]
    parent={s:s for s in allslots}
    def root(s):
        while s!=parent[s]:s=parent[s]
        return s
    def union(a,b):parent[root(a)]=root(b)
    for a,b in pairs:union(a,b)
    for i in range(1,len(ports)):
        if i not in relax:union((i,0),(i,1))
    constraints=[tuple(root(s) for s in ls) for ls in terminal.values()]
    if any(len(set(c))!=3 for c in constraints):return None
    adj=defaultdict(set)
    for c in constraints:
        for a,b in I.combinations(c,2):adj[a].add(b);adj[b].add(a)
    vars=sorted(set(root(s) for s in allslots))
    # ensure actual nonpreferred inequalities hold at split endpoint stubs
    for i in relax:
        a,b=root((i,0)),root((i,1))
        if a==b:return None
        adj[a].add(b);adj[b].add(a)
    def solve(t):
        colors={root((0,i)):v for i,v in enumerate(t)}
        if any(colors.get(y)==v for x,v in colors.items() for y in adj[x]):return None
        def rec():
            if len(colors)==len(vars):return True
            choices=[]
            for x in vars:
                if x in colors:continue
                allowed={1,2,3}-{colors[y] for y in adj[x] if y in colors}
                if not allowed:return False
                choices.append((len(allowed),-len(adj[x]),x,allowed))
            _,_,x,a=min(choices,key=lambda c:c[:3])
            for v in sorted(a):
                colors[x]=v
                if rec():return True
                del colors[x]
            return False
        if not rec():return None
        rows=[tuple(colors[root((i,j))] for j in range(len(p))) for i,p in enumerate(ports)]
        for g in range(19):
            v=0
            for i,p in enumerate(ports):
                if g in p:v^=rows[i][p.index(g)]
            assert v==0,(g,rows)
        assert {i for i in range(1,len(ports)) if rows[i][0]!=rows[i][1]}==relax
        return rows
    ts=[(1,2,3),(1,1,2),(1,2,1),(1,2,2)]
    witnesses=[solve(t) for t in ts]
    if None in witnesses:return None
    return pairs,relax,witnesses

if __name__=='__main__':
 for attempt in range(200000):
    # Force low group 6 to have two preference slots in the odd-high interior
    # and its unused slot at some other port. Remaining low slots random.
    low=[g for g in L for _ in range(3)];low.remove(6);low.remove(6);R.shuffle(low)
    ports=[(0,1,2)]
    pos=0
    for i,(a,b) in enumerate(fixed[1:],1):
        if i in lowloop:b=6
        elif b is None:b=low[pos];pos+=1
        c=low[pos];pos+=1
        ports.append((a,b,c))
    if any(len(set(p))<3 for p in ports):continue
    if sum(6 in p[:2] for p in ports)!=2:continue
    order=order_edges(ports)
    if order is None:continue
    res=effective(ports,order)
    if res is None:continue
    if not irreducible(ports):continue
    pairs,relax,witnesses=res
    print('attempt',attempt,'ports',ports,'\norder',order,'\npairs',pairs,'\nexceptions',relax)
    for t,rs in zip(['D','112','121','122'],witnesses):print(t,' '.join(''.join(map(str,row)) for row in rs))
    print('deletion tests',sum(__import__('math').comb(19,k) for k in range(4)))
    break
 else:raise RuntimeError('no example')
