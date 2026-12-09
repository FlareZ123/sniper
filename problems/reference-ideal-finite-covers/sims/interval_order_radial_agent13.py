"""Exact diagnostics for sharp weighted radial counts in interval-order ideal lattices."""
from math import comb
from collections import Counter
from random import Random


def C(n,k):return comb(n,k) if 0<=k<=n else 0


def radial_bound(w,c):
    if w==1:return c[0]+2*sum(c[1:])
    T=len(c)-1
    at=lambda r:c[r] if r<=T else 0
    D=sum(C(w-1,j)*at(f+j) for f in range(T+1) for j in range(w))
    M=max(sum(C(w-1,j)*at(f+j+1) for j in range(w)) for f in range(T+1))
    return 2*D+w*M-sum(C(w,j)*at(j) for j in range(w+1))


def extremal(w,c,p=1):
    assert w>=2 and 0<p<w
    T=len(c)-1; at=lambda r:c[r] if r<=T else 0
    # Central ids have one endpoint on each side of time zero.
    Ocentral=set(range(p)); Xcentral=set(range(p,w)); nxt=w
    spans={i:[None,None] for i in range(w)}
    O=set(Ocentral)
    fstar=max(range(T+1),key=lambda f:sum(C(w-1,j)*at(f+j+1) for j in range(w)))
    def half(old,fresh,side):
        nonlocal nxt
        old=list(sorted(old)); fresh=list(sorted(fresh)); clock=0
        def endpoint(i,is_end):
            nonlocal clock
            clock+=1
            if side==1: spans[i][1 if is_end else 0]=clock
            else: spans[i][0 if is_end else 1]=-clock
        def start():
            nonlocal nxt
            i=nxt;nxt+=1;spans[i]=[None,None]
            if side==-1:O.add(i)
            endpoint(i,False);fresh.append(i)
        for f in range(T+1):
            if f==fstar:
                for i in old:
                    endpoint(i,True);start()
                old=[]
            endpoint(fresh.pop(0),True)
            if f<T:start()
        assert not old
        for i in fresh:endpoint(i,True)
    half(Ocentral,Xcentral,1)
    half(Xcentral,Ocentral,-1)
    assert all(l<r for l,r in spans.values())
    return [tuple(spans[i]) for i in range(nxt)],sum(1<<i for i in O)


def ideals(spans,w):
    # All possible active-interval choices at every endpoint cut.
    events=sorted((t,i,kind) for i,(l,r) in enumerate(spans) for t,kind in ((l,0),(r,1)))
    assert len({t for t,_,_ in events})==len(events)
    active=set(); forced=0; ans={0}; maxwidth=0
    for _,i,kind in events:
        if kind==0:active.add(i)
        else:active.remove(i);forced|=1<<i
        maxwidth=max(maxwidth,len(active));assert len(active)<=w
        xs=[forced]
        for j in active:xs += [x|(1<<j) for x in xs]
        ans.update(xs)
    return ans,maxwidth


def weight(Is,O,c):
    T=len(c)-1
    return sum(c[d] for I in Is if (d:=(I^O).bit_count())<=T)


def main():
    rng=Random(131302)
    cases=points=0
    for w in range(2,10):
        for R in range(1,21):
            for c in ([0]*R+[1],[1]*(R+1),[rng.randrange(6) for _ in range(R+1)]):
                spans,O=extremal(w,c,1 if cases%2==0 else w-1)
                Is,width=ideals(spans,w)
                assert O in Is and width==w
                assert weight(Is,O,c)==radial_bound(w,c),(w,c)
                cases+=1;points+=len(Is)
    randomcases=checked=0
    for w in range(2,7):
        for t in range(120):
            spans=[];active=[];time=0
            for i in range(rng.randrange(1,22)):
                if active and (len(active)==w or rng.random()<.6):
                    for _ in range(rng.randrange(1,len(active)+1)):
                        j=active.pop(rng.randrange(len(active)));time+=1;spans[j][1]=time
                time+=1;spans.append([time,None]);active.append(i)
            for j in active:time+=1;spans[j][1]=time
            Is,_=ideals(spans,w)
            for O in rng.sample(sorted(Is),min(5,len(Is))):
                cnt=Counter((I^O).bit_count() for I in Is)
                for R,v in cnt.items():assert v<=radial_bound(w,[0]*R+[1]),(w,R,v)
                c=[rng.randrange(6) for _ in range(rng.randrange(1,14))]
                assert weight(Is,O,c)<=radial_bound(w,c)
                checked+=len(Is)
            randomcases+=1
    print(f'PASS {cases} extremal constructions, {points:,} ideals; {randomcases} random interval orders, {checked:,} center-ideal comparisons.')


if __name__=='__main__':main()
