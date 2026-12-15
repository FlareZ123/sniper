"""Finite test of the stronger relative-ideal deletion matching conjecture."""
import collections,time,sys

def semis(g):
    prev=[()]
    for _ in range(g):
        cur=[]
        for G in prev:
            Gs=set(G); F=max(G,default=0)
            m=next(x for x in range(1,F+2) if x not in Gs)
            for x in range(F+1,F+m+2):
                if all(a in Gs or x-a in Gs for a in range(1,x//2+1)):
                    cur.append(G+(x,))
        prev=cur
    return prev

def ideals(G):
    Gs=set(G); n=len(G)
    req=[sum(1<<j for j,y in enumerate(G) if y>x and y-x not in Gs) for x in G]
    prereq=[sum(1<<j for j,y in enumerate(G) if y<x and x-y not in Gs) for x in G]
    I=[0]
    for i in reversed(range(n)):
        I += [s|(1<<i) for s in I if s&req[i]==req[i]]
    idx={s:i for i,s in enumerate(I)}
    f=[]; m=next(x for x in range(1,max(G,default=0)+2) if x not in Gs)
    for s in I:
        a=min(m,min((G[i] for i in range(n) if s>>i&1),default=m))
        t=sum(1<<i for i,x in enumerate(G) if x+a not in Gs or (s>>(G.index(x+a))&1))
        f.append([idx[t]]+[idx[s^(1<<i)] for i in range(n) if s>>i&1 and not s&prereq[i]])
    return I,f

def matching(f):
    n=len(f); mt=[-1]*n; own=[-1]*n
    for a in sorted(range(n),key=lambda x:len(f[x])):
        for b in f[a]:
            if mt[b]<0: mt[b]=a;own[a]=b;break
    def augment(a):
        prev={a:None}; Q=collections.deque([a]); V=set()
        while Q:
            x=Q.popleft()
            for b in f[x]:
                if b in V: continue
                V.add(b)
                if mt[b]<0:
                    while True:
                        old=own[x];mt[b]=x;own[x]=b
                        if old<0:return True
                        b=old;x=prev[x]
                y=mt[b]
                if y not in prev:prev[y]=x;Q.append(y)
        return (list(prev),list(V))
    for a in range(n):
        if own[a]<0:
            p=augment(a)
            if p is not True:return p
    return True

if __name__=='__main__':
    maxg=int(sys.argv[1]) if len(sys.argv)>1 else 12
    for g in range(1,maxg+1):
        start=time.monotonic(); total=0
        all_semis=semis(g)
        for G in all_semis:
            I,f=ideals(G);total+=len(I)
            p=matching(f)
            if p is not True:
                print('FAIL',G,len(I),p,flush=True);sys.exit(1)
        print(g,len(all_semis),total,'seconds',time.monotonic()-start,flush=True)
