#!/usr/bin/env python3
"""Exact support-mask relaxation retaining chain-length excess on fully good triangles."""
from w5_incidence137 import patterns, canonical, lows, rectangle, bit, TRI, TRIMASK

def options_chain(support, low, maxcost, maxslack):
    cells,sg=support
    same=len(cells)==3
    full=sum(bit(u) for u in cells)
    if not same:
        da=bit(cells[0])|bit(cells[3])
        db=bit(cells[1])|bit(cells[2])
        lower=db if sg>0 else da
    tri=tuple((t,bit(u)|bit(v)) for t,(u,v) in enumerate(TRI) if u in cells and v in cells)
    trim=sum(bit(t) for t,_ in tri)
    base=2 if sg else 0
    offset=1 if same else 0
    masks=[]
    for m in range(1,1<<len(cells)):
        v=sum(bit(cells[j]) for j in range(len(cells)) if (m>>j)&1)
        if v==full:
            continue
        n=v.bit_count()
        if not same:
            if sg and v&lower==lower:
                continue
            if not sg and (v&da==da or v&db==db):
                continue
        cov=sum(bit(t) for t,tm in tri if v&tm==tm)
        marked=cov if n==2 else 0
        inc=tuple(int(n<=2 and bool(v&bit(u))) for u in low)
        w=4-n
        masks.append((v,cov,marked,inc,w,w-sum(inc)))
    ans={}
    for full_present in (False,True):
        if sg and full_present:
            continue
        initial_cost=(4-len(cells)) if full_present else 0
        initial_cover=trim if full_present else 0
        initial_cells=full if full_present else 0
        initial_chain=tuple(int(bool(initial_cover&bit(t))) for t in range(18))
        def rec(i,raw,slack,cm,cov,marked,inc,chain):
            if raw>maxcost+offset or slack>maxslack+base+offset:
                return
            if i==len(masks):
                if cm!=full:
                    return
                cost=raw-offset
                if cost<base or cost-base-sum(inc)>maxslack:
                    return
                excess=tuple(max(0,x-1) for x in chain)
                key=(cov,marked,inc,excess)
                if cost<ans.get(key,10**9):
                    ans[key]=cost
                return
            v,c,m,iv,w,d=masks[i]
            for k in range(4):
                r=raw+k*w
                s=slack+k*d
                if r>maxcost+offset or s>maxslack+base+offset:
                    break
                newinc=tuple(min(3,x+k*y) for x,y in zip(inc,iv))
                newchain=tuple(x+k*int(bool(c&bit(t))) for t,x in enumerate(chain))
                rec(i+1,r,s,cm|v if k else cm,cov|c if k else cov,
                    marked|m if k else marked,newinc,newchain)
        rec(0,initial_cost,initial_cost,initial_cells,initial_cover,0,
            (0,)*len(low),initial_chain)
    return trim,tuple(sorted((c,cov,mark,inc,excess)
                             for (cov,mark,inc,excess),c in ans.items()))

def solve_chain(signs,bound):
    low=lows(signs)
    r=sum(bool(x) for x in signs)
    L=len(low)
    budget=bound-18-2*r
    slack=bound-18-4*r-3*L
    if slack<0:
        return None,0
    supports=[(tuple(3*i+j for j in range(3)),0) for i in range(3)]
    supports += [(tuple(3*i+j for i in range(3)),0) for j in range(3)]
    supports += [(rectangle(i,j),signs[3*i+j])
                 for i in range(3) for j in range(3)]
    data=[]
    for cells,sg in supports:
        bs=2 if sg else 0
        tm,ops=options_chain((cells,sg),low,budget-2*r+bs,slack)
        data.append((cells,sg,tm,ops,bs))
    data.sort(key=lambda x:len(x[3]))
    rest=[0]*(len(data)+1)
    for i in range(len(data)-1,-1,-1):
        rest[i]=rest[i+1]+data[i][4]
    last=[-1]*18
    for i,(_,_,tm,_,_) in enumerate(data):
        for t in range(18):
            if tm&bit(t):
                last[t]=i
    assert min(last)>=0
    fixed_masks=[]
    fixed=0
    for i in range(len(data)):
        for t in range(18):
            if last[t]==i:
                fixed|=bit(t)
        fixed_masks.append(fixed)
    seen=set()
    nodes=0
    witness=None
    def rec(i,cost,slackused,yes,no,mark,inc,bonus,chosen):
        nonlocal nodes,witness
        fixed=fixed_masks[i-1] if i else 0
        good_fixed=yes & ~no & ~mark & fixed
        q_fixed=good_fixed.bit_count()+sum(bonus[t] for t in range(18) if good_fixed&bit(t))
        if cost+rest[i]>budget or slackused>slack or cost+q_fixed>bound:
            return False
        key=(i,cost,slackused,yes,no,mark,inc,bonus)
        if key in seen:
            return False
        seen.add(key)
        nodes+=1
        if i==len(data):
            assert yes|no==TRIMASK and not yes&no
            good=TRIMASK & ~(no|mark)
            req=sum(max(0,3-b) for b in inc)
            q=good.bit_count()+sum(bonus[t] for t in range(18) if good&bit(t))
            D=2*cost+3*req+q
            if D<=bound:
                witness=(D,cost,req,good.bit_count(),q-good.bit_count(),inc,chosen)
                return True
            return False
        cells,sg,tm,ops,bs=data[i]
        for c,cov,m,iv,ex in ops:
            if cov&no or (tm^cov)&yes:
                continue
            newmark=mark|m
            newbonus=tuple(0 if newmark&bit(t) else bonus[t]+ex[t] for t in range(18))
            if rec(i+1,cost+c,slackused+c-bs-sum(iv),yes|cov,no|(tm^cov),
                   newmark,tuple(min(3,x+y) for x,y in zip(inc,iv)),newbonus,
                   chosen+[(cells,sg,c,cov,m,iv,ex)]):
                return True
        return False
    rec(0,0,0,0,0,0,(0,)*L,(0,)*18,[])
    return witness,nodes

if __name__=="__main__":
    raw=patterns()
    classes=sorted({canonical(p) for p in raw})
    assert len(raw)==493 and len(classes)==19
    for bound in (49,50):
        candidates=[p for p in classes
                    if sum(bool(x) for x in p)>0
                    and bound-18-4*sum(bool(x) for x in p)-3*len(lows(p))>=0]
        print(f"D<={bound}: candidates={[(sum(bool(x) for x in p),len(lows(p))) for p in candidates]}",flush=True)
        for p in candidates:
            witness,nodes=solve_chain(p,bound)
            print(f"  profile={(sum(bool(x) for x in p),len(lows(p)))} states={nodes} witness={witness}",flush=True)
            assert witness is None,witness
    print("PASS: chain-length bonus on fully-good triangles excludes all nonadditive profiles through D=50")
