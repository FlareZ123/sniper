#!/usr/bin/env python3
"""Near-saturated elementary split quota, aligned slack. Literal routing.
Proved sharp bound r(k-1) for every aligned slack.
"""
import argparse,collections,itertools,random

def route(X,Y,F,valid):
    X=[set(x) for x in X];Y=[set(y) for y in Y];F=set(F)
    n=len(X);r=len(X[0]);q=max(len(x&F) for x in X);t=r-q;s=t+1
    I=[i for i in range(n) if len(X[i]&F)==q-1]
    assert len(I)==1 and [i for i in range(n) if len(Y[i]&F)==q-1]==I
    i0=I[0];free=[i for i in range(n) if i!=i0]
    assert all(valid(x) for x in X+Y)
    assert collections.Counter(e for x in X for e in x)==collections.Counter(e for x in Y for e in x)
    moves=[];stats=collections.Counter()
    def layer(i,inF):return X[i]&F if inF else X[i]-F
    def goal(i,inF):return Y[i]&F if inF else Y[i]-F
    def W(inF):return sum(len(layer(i,inF)-goal(i,inF)) for i in range(n))
    def D(inF):return max(len(layer(i,inF)-goal(i,inF)) for i in free)
    WF,WO,DF,DO=W(True),W(False),D(True),D(False)
    T=n*r-WF-WO
    def swap(i,a,j,b):
        assert a in X[i]-X[j] and b in X[j]-X[i] and i!=j
        X[i]=(X[i]-{a})|{b};X[j]=(X[j]-{b})|{a}
        assert valid(X[i]) and valid(X[j])
        moves.append((i,a,j,b))
    def graph(inF,exclude_slack=False):
        arcs=[];adj=collections.defaultdict(list)
        for i in range(n):
            if exclude_slack and i==i0:continue
            for a in sorted(layer(i,inF)-goal(i,inF)):
                for b in sorted(goal(i,inF)-layer(i,inF)):
                    if valid(X[i]-{a}|{b}):
                        adj[a].append(len(arcs));arcs.append((a,b,i))
        return arcs,adj
    def path(arcs,adj,b,a):
        queue=collections.deque([b]);prev={b:None}
        while queue and a not in prev:
            u=queue.popleft()
            for z in adj[u]:
                v=arcs[z][1]
                if v not in prev:prev[v]=z;queue.append(v)
        if a not in prev:return None
        P=[];v=a
        while v!=b:z=prev[v];P.append(z);v=arcs[z][0]
        return P[::-1]
    def cycle(inF,pivot=None):
        arcs,adj=graph(inF);best=None
        for j,(a,b,i) in enumerate(arcs):
            if i==i0 or (pivot is not None and i!=pivot):continue
            P=path(arcs,adj,b,a)
            if P is not None:
                C=[arcs[z] for z in [j]+P]
                if best is None or len(C)<len(best):best=C
        return best
    def rotate(C,pivot_idx=0,mid=None,mid_after=None):
        C=C[pivot_idx:]+C[:pivot_idx]
        A=[a for a,b,i in C];R=[i for a,b,i in C];m=len(A);p=R[0]
        assert p in free and R.count(p)==1 and len(set(A))==m
        assert all(C[j][1]==A[(j+1)%m] for j in range(m))
        pre=[[] for _ in range(m)];deg=[0]*m
        for j in range(2,m):
            u,v=(j-1,j) if A[j] in X[p] else (j,j-1)
            pre[u].append(v);deg[v]+=1
        queue=collections.deque(j for j in range(1,m) if not deg[j]);order=[]
        while queue:
            j=queue.popleft();order.append(j)
            for v in pre[j]:
                deg[v]-=1
                if not deg[v]:queue.append(v)
        assert len(order)==m-1
        for j in order:
            swap(R[j],A[j],p,A[(j+1)%m])
            if mid is not None and (A[j],A[(j+1)%m],R[j])==mid_after:mid()
    def sort(inF):
        # Both endpoints of the constrained layer must be bases.
        assert valid(goal(i0,inF)|layer(i0,not inF))
        initialW,initialD=W(inF),D(inF);L=len(moves)
        p=max(free,key=lambda i:len(layer(i,inF)-goal(i,inF)))
        while W(inF):
            if layer(p,inF)==goal(p,inF):p=next(i for i in free if layer(i,inF)!=goal(i,inF))
            C=cycle(inF,p);assert C is not None
            before=W(inF);rotate(C);assert W(inF)==before-len(C)
        assert len(moves)-L<=initialW-initialD
    def goodF():return valid(goal(i0,True)|layer(i0,False))
    def goodO():return valid(layer(i0,True)|goal(i0,False))
    if goodF():
        sort(True);sort(False)
    elif goodO():
        sort(False);sort(True)
    else:
        stats['crossed']+=1
        # Globally shortest legal cycles through free rows; do not
        # require the constrained target to be a basis at this phase.
        count=0
        while not goodF():
            C=cycle(False)
            if C is None:break
            old=W(False)
            if sum(i==i0 for a,b,i in C)>1:stats['double_visit']+=1
            if len(layer(i0,False)-goal(i0,False))>=3 and len(set(i for a,b,i in C if i!=i0))==len(free):
                assert sum(i==i0 for a,b,i in C)<=1
            rotate(C);assert W(False)==old-len(C);count+=1
        if goodF():
            stats['unblocked']+=1
            L=len(moves);sort(True);before=W(False)
            sort(False)
            # Every outside cycle meets each tight row at most once.
            # count + savings on remaining phase >= original D.
            assert len(moves)<=WF-DF+WO-DO
        else:
            stats['stalled']+=1
            B=layer(i0,False);E=goal(i0,False)
            assert len(B-E)==len(E-B)==1
            a=next(iter(B-E));b=next(iter(E-B))
            assert not valid(layer(i0,True)|E)
            arcs,adj=graph(False,True);P=path(arcs,adj,b,a);assert P
            C=[arcs[z] for z in P];R=[i for u,v,i in C]
            assert len(set(R))==len(R) and all(i!=i0 for i in R)
            assert W(False)==len(C)+1
            assert D(False)==1
            x=next(x for x in sorted(B&E) if x not in X[R[0]])
            assert valid(layer(i0,True)|(B-{x}|{b}))
            assert valid(goal(i0,True)|(B-{x}|{b}))
            labels=[u for u,v,i in C]+[a]
            if x in labels:
                h=labels.index(x);assert 0<h<len(C)
                rotate(C[:h]+[(x,b,i0)])
                sort(True)
                rotate(C[h:]+[(a,x,i0)])
                stats['split_detour']+=1
            else:
                rotate(C+[(a,x,i0),(x,b,i0)],mid=lambda:sort(True),mid_after=(x,b,i0))
                stats['external_detour']+=1
            assert count>=DO-1
            if T==0:assert count>=DO
    assert X==Y and all(valid(x) for x in X)
    cost=len(moves)
    assert cost<=WF-DF+WO-DO+1
    assert cost<=r*(n-1)
    if cost>r*(n-1):stats['extra_one']+=1
    return moves,stats

def instance(rng,r,q,k,fully_wrong=False,disjoint=False):
    t=r-q;s=t+1
    nf=(q*k-1 if disjoint else rng.randint(q+1,max(q+1,q+5)))
    no=(t*k+1 if disjoint else rng.randint(t+2,max(t+2,t+6)))
    F=set(range(nf));O=set(range(nf,nf+no))
    G=[]
    for _ in range(rng.randrange(1,16)):
        c=rng.randrange(1,q) if q>1 else 0
        C=set(rng.sample(sorted(F),c));D=set(rng.sample(sorted(O),rng.randint(s,min(no,s+3))))
        H=C|D;cap=c+t
        if all(len(H&J)<=cap+b-r for J,b in G):G.append((H,cap))
    def valid(B):
        return len(B)==r and len(B&F)<=q and all(len(B&H)<=cap for H,cap in G)
    if disjoint:
        fs=rng.sample(sorted(F),len(F));os=rng.sample(sorted(O),len(O))
        X=[];i=j=0
        for row in range(k):
            a=q-(row==0);b=t+(row==0)
            X.append(set(fs[i:i+a]+os[j:j+b]));i+=a;j+=b
        if not valid(X[0]):return None
    else:
        X=[]
        for row in range(k):
            for _ in range(200):
                B=set(rng.sample(sorted(F),q-(row==0))+rng.sample(sorted(O),t+(row==0)))
                if valid(B):X.append(B);break
            else:return None
    if fully_wrong:
        fs=[e for x in X for e in x&F];os=[e for x in X for e in x-F]
        for _ in range(100):
            rng.shuffle(fs);rng.shuffle(os);Y=[];i=j=0
            for row in range(k):
                a=q-(row==0);b=t+(row==0)
                B=set(fs[i:i+a]+os[j:j+b]);i+=a;j+=b
                if B&X[row] or not valid(B):break
                Y.append(B)
            if len(Y)==k:return X,Y,F,valid,G
        return None
    Y=[x.copy() for x in X]
    for _ in range(20*k):
        i,j=rng.sample(range(k),2);A=list(Y[i]-Y[j]);B=list(Y[j]-Y[i])
        if not A or not B:continue
        a=rng.choice(A);b=rng.choice(B)
        if (a in F)!=(b in F):continue
        U=Y[i]-{a}|{b};V=Y[j]-{b}|{a}
        if valid(U) and valid(V):Y[i]=U;Y[j]=V
    return X,Y,F,valid,G

def forced(r,q,full):
    t=r-q;s=t+1
    k=1+(2*s if full else s)
    A=set(range(q-1));C=set(range(q-1,2*(q-1)))
    F=set(range(q*k-1))
    fs=iter(sorted(F-A));u=[];xF=[A]
    for j in range(k-1):xF.append({next(fs) for _ in range(q)})
    fs=iter(sorted(F-C));yF=[C]
    # ensure disjoint F placements via shuffle for full
    if full:
        ff=sorted(F-C);rr=random.Random(r*100+q)
        for _ in range(10000):
            rr.shuffle(ff)
            yy=[C]+[set(ff[q*j:q*(j+1)]) for j in range(k-1)]
            if all(not (a&b) for a,b in zip(xF,yy)):yF=yy;break
        else: raise Exception('F derangement')
    else:
        for j in range(k-1):yF.append({next(fs) for _ in range(q)})
    base=len(F);B=set(range(base,base+s));D=set(range(base+s,base+2*s));E=iter(range(base+2*s,base+2*s+t*k+1))
    xs=[B];ys=[D]
    for a,b in zip(sorted(B),sorted(D)):
        if full:
            z=[next(E) for _ in range(2*t-1)]
            xs += [{b}|set(z[:t-1]),set(z[t-1:])]
            ys += [set(z[t-1:]),{a}|set(z[:t-1])]
        else:
            z={next(E) for _ in range(t-1)}
            xs += [{b}|z];ys += [{a}|z]
    G=[(A|(B-{a}|{b}),r-1) for a,b in zip(sorted(B),sorted(D))]
    G += [(A|D,r-1),(C|B|(D-{max(D)}),r-1)]
    assert all(len(H&J)<=c+d-r for (H,c),(J,d) in itertools.combinations(G,2))
    def valid(z):return len(z)==r and len(z&F)<=q and all(len(z&H)<=c for H,c in G)
    X=[a|b for a,b in zip(xF,xs)];Y=[a|b for a,b in zip(yF,ys)]
    assert not full or all(not a&b for a,b in zip(X,Y))
    return X,Y,F,valid


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=10000);ap.add_argument('--seed',type=int,default=1431217)
    args=ap.parse_args();rng=random.Random(args.seed);stats=collections.Counter()
    for r in range(5,11):
        for q in range(3,r-1):
            for full in (False,True):
                X,Y,F,valid=forced(r,q,full)
                moves,st=route(X,Y,F,valid)
                stats['forced']+=1;stats['forced_fully_wrong']+=int(full);stats.update(st)
    for _ in range(args.trials):
        r=rng.randint(3,10);q=rng.randint(1,r-1);k=rng.randint(2,10)
        fw=rng.random()<.5;dis=fw and rng.random()<.9
        z=instance(rng,r,q,k,fw,dis)
        if z is None:continue
        X,Y,F,valid,G=z
        moves,st=route(X,Y,F,valid)
        stats['cases']+=1;stats['fully_wrong']+=int(fw);stats.update(st)
        if st['extra_one']:
            print("Extra-one fixture:",r,q,k,X,Y,F,G)
    print("PASS",dict(sorted(stats.items())))

if __name__=='__main__':main()
