from itertools import combinations

def dfs(n):
    if n==0: yield frozenset(); return
    T=list(combinations(range(n-1),2)); Q=list(combinations(range(n-1),3))
    for E in dfs(n-1):
        for mask in range(1<<len(T)):
            L={e for i,e in enumerate(T) if mask>>i&1}
            if any((q in E)+sum(p in L for p in combinations(q,2))==2 for q in Q): continue
            yield E|{(*e,n-1) for e in L}

def check(n):
    V=set(range(n)); count=roots=0
    for E in dfs(n):
        count+=1
        for a,b in combinations(range(n),2):
            W=V-{a,b}; C={a,b}|{x for x in W if tuple(sorted((a,b,x))) in E}; I=V-C
            def L(x,y):
                if x in C and y in C:return 1
                if x in I and y in I:return 0
                if x in (a,b) or y in (a,b):return 0
                u=tuple(sorted((a,x,y)));v=tuple(sorted((b,x,y)))
                assert (u in E)==(v in E)
                return int(u in E)
            for x,y,z in combinations(range(n),3):
                assert ((x,y,z) in E)+L(x,y)+L(x,z)+L(y,z)!=2
            for x,y in combinations(range(n),2):
                assert 2*L(x,y)+(x in C)+(y in C)!=2
            for x in I:
                assert L(a,b)+L(a,x)+L(b,x)==1
                roots+=1
    print(n,count,roots,'PASS')
for n in range(3,7): check(n)
