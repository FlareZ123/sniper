from itertools import combinations

def connected(n,w,deleted):
    seen={n}; todo=[n]
    while todo:
        u=todo.pop()
        ns=w if u==n else ({n} if u in w else set())|({u-1} if u else set())|({u+1} if u+1<n else set())
        for v in ns-deleted-seen:
            seen.add(v); todo.append(v)
    return len(seen)==n+1-len(deleted)

def check(n):
    cases=bad=0
    for mask in range(1,1<<n):
        w={i for i in range(n) if (mask>>i)&1}
        N={i for i in range(n) if connected(n,w,{i})}
        E=[(i,j) for i,j in combinations(sorted(N),2) if connected(n,w,{i,j})]
        for r in [{i} for i in range(n)]+[set(x) for x in combinations(range(n),2)]:
            U=N-{next(iter(r))} if len(r)==1 else N
            if len(U)<2:continue
            es=[(i,j) for i,j in E if i in U and j in U and not r<={i,j}]
            seen={min(U)}
            while True:
                nn=seen|{j for i,j in es if i in seen}|{i for i,j in es if j in seen}
                if nn==seen:break
                seen=nn
            obs=seen!=U
            if len(r)==1:
                pred=w=={0,n-1} and 0<next(iter(r))<n-1
            else:
                pred=(len(N)==2 and r==N) or (w=={0,n-1} and max(r)-min(r)==1)
            if obs!=pred:raise AssertionError((n,w,N,r,obs,pred))
            cases+=1;bad+=obs
    return cases,bad

if __name__=='__main__':
    a=b=0
    for n in range(1,12):
        c,d=check(n);a+=c;b+=d;print(n,c,d,flush=True)
    print('PASS',a,b)
