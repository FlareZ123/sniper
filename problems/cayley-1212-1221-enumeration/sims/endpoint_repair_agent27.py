"""Literal repair and separated-crossing grammar checker."""
from collections import Counter, defaultdict
from math import comb
from endpoint_double_same_agent27 import endpoints,constrained

def triples(w):
    f,l=endpoints(w);ans=[];k=max(f)
    for i,b in enumerate(w):
        if i==f[b]:ans.append((b,0))
        elif i==l[b]:ans.append((b,2))
        else:
            a=max((a for a in f if a<b and f[a]<i<l[a]),key=l.get)
            ans.append((a,1))
    assert len(set(ans))==3*k-1
    return ans

def positions(w):return {x:i for i,x in enumerate(w)}

def flags(q,k):
    return {(b,s) for b in range(1,k+1) for s in (0,2)
            if any(q[(a,0)]<q[(b,s)]<q[(a,2)] for a in range(1,b))}

def parent(q,k,a):
    return min(b for b in range(a+1,k+1)
               if q[(b,0)]<q[(a,0)]<q[(a,2)]<q[(b,2)])

def valid(q,k):
    for a in range(1,k+1):
        if any(q[(a,0)]<q[(b,0)]<q[(b,2)]<q[(a,2)]
               for b in range(a+1,k+1)):return False
    for b in range(1,k):
        p=parent(q,k,b)
        for a in range(1,p):
            if a==b:continue
            if (q[(a,0)]<q[(b,1)]<q[(a,2)] and
                not(q[(b,0)]<q[(a,0)]<q[(a,2)]<q[(b,2)])):return False
    return True

def repair(w,verify=True):
    k=max(w);v=triples(w);orig=positions(v);q=orig.copy();F=flags(q,k)
    anomaly={b for b,s in F}
    if verify:assert valid(q,k)
    for b in sorted(anomaly,reverse=True):
        low=q[(b,0)];high=q[(b,2)];A=B=b
        while True:
            old=(low,high)
            for a in range(1,b):
                f,l=q[(a,0)],q[(a,2)]
                if f<high and l>low:
                    if f<low:low=f;A=a
                    if l>high:high=l;B=a
            if old==(low,high):break
        assert (A!=b)==((b,0) in F)
        assert (B!=b)==((b,2) in F)
        if A!=b:
            v.remove((b,0));v.insert(v.index((A,0)),(b,0))
        if B!=b:
            v.remove((b,2));v.insert(v.index((B,2))+1,(b,2))
        q=positions(v)
        if verify:
            assert valid(q,k)
            assert flags(q,k)=={(a,s) for a,s in F if a<b}
    kids=defaultdict(list)
    for a in range(1,k):kids[parent(q,k,a)].append(a)
    for b in kids:kids[b].sort(key=lambda a:q[(a,0)])
    descendants={a:{a} for a in range(1,k+1)}
    for a in range(1,k):descendants[parent(q,k,a)].update(descendants[a])
    good=True
    for b,s in F:
        a=kids[b][0 if s==0 else -1]
        if verify:
            ds=descendants[a]
            assert min(orig[(d,0)] for d in ds)<orig[(b,s)]<max(orig[(d,2)] for d in ds)
            if a not in anomaly:assert not(orig[(a,0)]<orig[(b,1)]<orig[(a,2)])
        if a in anomaly or (b,2-s) in F:good=False
    return len(F),good

def separated(N,C):
    R=[[0]*(C+1) for _ in range(N+1)]
    Q=[r[:] for r in R];T=[r[:] for r in R];D=[r[:] for r in R]
    F=[r[:] for r in R];F[0][0]=1
    for k in range(1,N+1):
        R[k]=F[k-1][:]
        for c in range(C+1):
            T[k][c]=(3*k-2)*R[k][c]
            D[k][c]=comb(3*k-1,2)*R[k][c]
        Q[k]=T[k][:]
        for a in range(1,k):
            b=k-a
            for i in range(C):
                for j in range(C-i):
                    Q[k][i+j+1]+=2*comb(k-1,a)*D[a][i]*T[b][j]
        for a in range(1,k+1):
            for i in range(C+1):
                for j in range(C-i+1):
                    F[k][i+j]+=comb(k,a)*Q[a][i]*F[k-a][j]
    return R

def generate(N,C):
    words={(1,1)};yield 1,words
    for k in range(2,N+1):
        out=set()
        for w in words:
            L=len(w); f,l=endpoints(w)
            for i in range(1,L):
                p=min(a for a in f if f[a]<i<=l[a]);S=set()
                for lo in range(i,0,-1):
                    if lo<i:
                        c=w[lo]
                        if c==p or c in S:break
                        S.add(c)
                    T=set(S)
                    for hi in range(i,L):
                        if hi>i:
                            c=w[hi-1]
                            if c==p or c in T:break
                            T.add(c)
                        v=w[:lo]+(0,)+w[lo:i]+(p,)+w[i:hi]+(0,)+w[hi:]
                        ff,ll=endpoints(v)
                        if len(constrained(v,ff,ll))<=C:out.add(tuple(a+1 for a in v))
        words=out;yield k,words

if __name__=='__main__':
    import sys,random
    if len(sys.argv)>1 and sys.argv[1]=='--sample':
        for k,words in generate(6,6):
            if k==6:
                sample=random.Random(27).sample(sorted(words),20000)
                ct=Counter(repair(w,True) for w in sample)
                print('seeded sample',sum(ct.values()),sorted(ct.items()))
        print('grammar k=6',separated(6,6)[6])
    else:
        N=int(sys.argv[1]) if len(sys.argv)>1 else 5
        C=int(sys.argv[2]) if len(sys.argv)>2 else 4
        R=separated(N,C);total=0
        for k,words in generate(N,C):
            sep=Counter();full=Counter();total+=len(words)
            for w in words:
                c,good=repair(w);full[c]+=1
                if good:sep[c]+=1
            assert [sep[c] for c in range(C+1)]==R[k],(k,sep,R[k])
            print(k,'full',sorted(full.items()),'sep',R[k],flush=True)
        print('PASS',total,'events')
