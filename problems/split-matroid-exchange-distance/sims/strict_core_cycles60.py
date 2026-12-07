"""Literal strict-paving core cycles and separately balanced tight endpoints.
Run alongside strict_paving_star60.py. Standard library only.
"""
from collections import Counter, deque
from itertools import combinations
import random
from strict_paving_star60 import route as one_buffer


def valid(B,hs,r): return len(B)==r and not any(B<=h for h in hs)

def apply(state,swaps,hs,r):
    for i,j,x,y in swaps:
        assert i!=j and x in state[i] and y in state[j]
        assert y not in state[i] and x not in state[j]
        state[i]=state[i]-{x}|{y};state[j]=state[j]-{y}|{x}
        assert valid(state[i],hs,r) and valid(state[j],hs,r)

def rotate(L,j): return L[j:]+L[:j]

def hard(labs,outs):
    return len(labs)==3 and all(o==labs[(i+1)%3] for i,o in enumerate(outs))

def core_route(rows,labs,anchors,hs):
    s=len(rows);r=len(rows[0]); state=[set(b) for b in rows];labs=list(labs)
    assert len(set(labs))==s and s>=2
    assert all(len(b&h)==r-1 and labs[i] in b&h and labs[i-1] in h-b
               for i,(b,h) in enumerate(zip(state,anchors)))
    want=[b-{labs[i]}|{labs[i-1]} for i,b in enumerate(state)]
    outs=[next(iter(b-h)) for b,h in zip(state,anchors)]
    swaps=[]
    def add(seq): apply(state,seq,hs,r);swaps.extend(seq)
    def star(ids,a,p):
        ids=rotate(ids,p);a=rotate(a,p);B=state[ids[0]];H=anchors[ids[0]]
        assert len(B&H)==r-1 and a[0] in B&H and a[-1] in H-B
        assert not ((B-H)&set(a))
        present=[j for j,x in enumerate(a) if x in B]+[len(a)-1]
        seq=[(ids[0],ids[l],a[l-1],a[l]) for j in range(len(present)-2,-1,-1)
             for l in range(present[j]+1,present[j+1]+1)]
        add(seq)
    safe=[i for i,o in enumerate(outs) if o not in labs]
    if safe:
        star(list(range(s)),labs,safe[0]);branch='safe'
    elif hard(labs,outs):
        seq,_=one_buffer(state,labs,hs);add(seq);branch='hard'
    else:
        f=[labs.index(o) for o in outs]
        candidates=[i for i in set(f) if f[i]!=(i+1)%s]
        if candidates:
            i=min(candidates);ids=rotate(list(range(s)),i);a=rotate(labs,i);cut=1
            j=next(j for j in range(s) if f[j]==i)
            assert j not in ids[:2]
            head_p=1;tail_p=([ids[0]]+ids[2:]).index(j);branch='two'
        else:
            assert s>=4 and all(f[i]==(i+1)%s for i in range(s))
            ids=list(range(s));a=labs;cut=2;head_p=2;tail_p=s-3;branch='all-next'
        H=anchors[ids[0]];q=a[cut];B=state[ids[0]]
        assert q not in B-H
        head=ids[:cut+1];tail=[ids[0]]+ids[cut+1:]
        def go_head():
            if cut==1:add([(head[0],head[1],a[0],a[1])])
            else:star(head,a[:cut+1],head_p)
        def go_tail():star(tail,a[cut:],tail_p)
        if q in B:
            assert q in H;go_tail();go_head();branch+='-present'
        else:go_head();go_tail();branch+='-absent'
    assert state==want and len(swaps)==s-1+(branch=='hard')
    return swaps,branch

def plan(A,B):
    """Shortest row-transfer cycles; witnesses are literal distinct labels."""
    W=[a-b for a,b in zip(A,B)]; M=[b-a for a,b in zip(A,B)]
    k=len(A);out=[]
    while any(W):
        E=[{j:min(w&M[j]) for j in range(k) if w&M[j]} for w in W]
        best=None
        for i in range(k):
            if not W[i]:continue
            todo=deque([[i]]);seen={i}
            while todo:
                p=todo.popleft()
                if i in E[p[-1]]:
                    if best is None or len(p)<len(best):best=p
                    break
                for j in E[p[-1]]:
                    if j not in seen:seen.add(j);todo.append(p+[j])
        assert best is not None and len(best)>=2
        a=[E[i][best[(j+1)%len(best)]] for j,i in enumerate(best)]
        assert len(set(a))==len(a)
        for j,i in enumerate(best):W[i].remove(a[j]);M[i].remove(a[j-1])
        out.append((best,a))
    assert not any(M)
    return out

def solve(X,Y,anchors,hs):
    k=len(X);r=len(X[0]);state=[set(b) for b in X]
    C=[b&h for b,h in zip(X,anchors)];D=[b&h for b,h in zip(Y,anchors)]
    P=[b-h for b,h in zip(X,anchors)];Q=[b-h for b,h in zip(Y,anchors)]
    assert all(len(b)==r-1 for b in C+D) and all(len(b)==1 for b in P+Q)
    assert all(Counter(x for b in A for x in b)==Counter(x for b in B for x in b)
               for A,B in [(C,D),(P,Q)])
    assert all(valid(b,hs,r) for b in X+Y)
    core=plan(C,D);outside=plan(P,Q)
    before=[];after=[];bad=[];hist=Counter();total=0
    for ids,a in core:
        p=[next(iter(P[i])) for i in ids];q=[next(iter(Q[i])) for i in ids]
        if hard(a,p) and not hard(a,q):after.append((ids,a))
        else:
            before.append((ids,a))
            if hard(a,p):assert hard(a,q);bad.append((ids,a))
    def run(ids,a,isc):
        nonlocal total
        rows=[state[i].copy() for i in ids]
        if isc:seq,branch=core_route(rows,a,[anchors[i] for i in ids],hs)
        else:seq,branch=one_buffer(rows,a,hs);branch='outside-'+branch
        apply(state,[(ids[i],ids[j],x,y) for i,j,x,y in seq],hs,r)
        total+=len(seq);hist[branch]+=1
    for ids,a in before:run(ids,a,True)
    for ids,a in outside:run(ids,a,False)
    for ids,a in after:run(ids,a,True)
    assert state==Y
    F=[i for i in range(k) if P[i]==Q[i]];T=sum(len(a&b) for a,b in zip(X,Y));W=k*r-T
    good=len(core)-len(bad)
    assert hist['hard']==len(bad) and total<=W-good
    if F:
        i=F[0];charged=[a[ids.index(i)] for ids,a in bad if i in ids]
        assert len(set(charged))==len(charged) and set(charged)<={next(iter(P[j])) for j in F if i!=j}
        assert T+good>=r
    elif T:assert T+good>=r
    elif all(h==anchors[0] for h in anchors):assert total<=W-r
    else:assert len(core[0][0])<k and good>=r
    assert total<=min(W,r*(k-1))
    hist['pairs']+=1;hist['high']+=W>r*(k-1);hist['after']+=len(after);hist['bad']+=len(bad)
    return hist

def local_test(rng,n=12000):
    hist=Counter()
    for t in range(n):
        s=rng.randrange(3,13);r=rng.randrange(s+3,s+9);a=list(range(s));hs=[];X=[]
        for i in range(s):
            other=[j for j in a if j not in (i,(i-1)%s)]
            o=(i+1)%s if t%3==0 else rng.choice(other+[100000+i])
            pool=[j for j in other if j!=o];take=rng.sample(pool,rng.randrange(len(pool)+1))
            C={i,*take,*range(s+i*r,s+i*r+r-2-len(take))};H=C|{(i-1)%s}
            hs.append(H);X.append(C|{o})
        assert all(len(h&j)<=r-3 for h,j in combinations(hs,2))
        _,branch=core_route(X,a,hs,hs);hist[branch]+=1
    return hist

def random_pairs(rng,n=1000):
    hist=Counter()
    for _ in range(n):
        r=rng.randrange(4,12);m=rng.randrange(1,7);hs=[set(range(i*100,i*100+r+2)) for i in range(m)]
        for j,(i,l) in enumerate(combinations(range(m),2)):
            common=set(range(10000+j*20,10000+j*20+rng.randrange(1,r-2)))
            hs[i]|=common;hs[l]|=common
        k=rng.randrange(2,15);H=[rng.choice(hs) for _ in range(k)];E=set.union(*hs)|set(range(20000,20000+k))
        X=[set(rng.sample(sorted(h),r-1))|{rng.choice(sorted(E-h))} for h in H];Y=[b.copy() for b in X]
        for _s in range(8*k*r):
            i,j=rng.sample(range(k),2);hi,hj=H[i],H[j]
            pairs=[(x,z) for x in Y[i]-Y[j] for z in Y[j]-Y[i] if
                   (x in hi and z in hi and x in hj and z in hj) or
                   (x not in hi and z not in hi and x not in hj and z not in hj)]
            if pairs:
                x,z=rng.choice(pairs);Y[i]=Y[i]-{x}|{z};Y[j]=Y[j]-{z}|{x}
        hist.update(solve(X,Y,H,hs))
    return hist

def fixtures():
    hist=Counter()
    # High-discrepancy repeated hard triangle: r-3 core rotations and
    # two fixed core labels per row. Only the first rotation is hard.
    for r in range(10,25):
        X=[set() for _ in range(3)];Y=[set() for _ in range(3)];H=[set() for _ in range(3)]
        for t in range(r-3):
            for i in range(3):
                x=3*t+i;X[i].add(x);Y[(i+1)%3].add(x);H[i].add(x);H[(i+1)%3].add(x)
        for i in range(3):
            fix={1000+2*i,1001+2*i};X[i]|=fix;Y[i]|=fix;H[i]|=fix
            X[i].add((i+1)%3);Y[i].add((i+1)%3)
        hist.update(solve(X,Y,H,H))
    # Zero-agreement four-row pairs, many crossing roles, varied rounds.
    for r in range(7,25,3):
        X=[set() for _ in range(4)];Y=[set() for _ in range(4)];H=[set() for _ in range(4)]
        orders=[[0,1,2,3],[0,2,1,3],[0,1,3,2]]
        for t in range(r-1):
            O=orders[t%3]
            for j,i in enumerate(O):
                x=4*t+i;p=O[(j+1)%4];X[i].add(x);Y[p].add(x);H[i].add(x);H[p].add(x)
        if not all(len(h&j)<=r-3 for h,j in combinations(H,2)):continue
        for i in range(4):X[i].add((i+1)%4);Y[i].add((i+2)%4)
        hist.update(solve(X,Y,H,H))
    # Hard at source but cheap after outsider correction, and reversed.
    for r in range(4,15):
        X=[];Y=[];H=[]
        for i in range(6):
            g=i//3*3;j=i%3;a=i;z=g+(j-1)%3;fix=set(range(100+i*r,100+i*r+r-2))
            H.append(fix|{a,z});X.append(fix|{a,g+(j+1)%3});Y.append(fix|{z,((g+3)%6)+(j+1)%3})
        hist.update(solve(X,Y,H,H));hist.update(solve(Y,X,H,H))
    return hist

if __name__=='__main__':
    rng=random.Random(600412060)
    print('local',dict(local_test(rng)))
    print('random',dict(random_pairs(rng)))
    print('forced',dict(fixtures()))
