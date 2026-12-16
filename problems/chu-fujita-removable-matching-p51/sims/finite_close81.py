import itertools, sys
S=[(1,(1,)),(2,(2,)),(3,(3,)),(3,(1,2)),(4,(4,)),(5,(5,)),(5,(1,4)),(6,(6,)),(6,(2,4)),(7,(7,)),(7,(1,6)),(7,(2,5)),(7,(3,4)),(7,(1,2,4))]
perms=[]
for p in itertools.permutations(range(3)):
    f=lambda a:sum(1<<p[j] for j in range(3) if a>>j&1)
    perms.append([S.index((f(a),tuple(sorted(f(x) for x in b)))) for a,b in S])
caps=[]
for line in open(sys.argv[1] if len(sys.argv)>1 else 'finite_seed1.txt'):
    _,n,s=line.split()
    s=list(map(int,s.strip(',').split(',')))
    caps.append((int(n),set(tuple(s[j] for j in p) for p in perms)))
assert len(caps)==115
assert (1,(1,1,0,1000,1,0,1000,0,1000,0,1000,1000,1000,1000)) in [(n,s) for n,A in caps for s in A]
assert (9,(1,1,1,2,1,1,2,1,2,0,1,1,1,3)) in [(n,s) for n,A in caps for s in A]
glue=[(0,0),(1,1),(4,4),(2,3),(3,2),(5,6),(6,5),(7,8),(8,7),(9,13),(13,9),(10,11),(10,12),(11,10),(11,12),(12,10),(12,11)]
count=0;bad=[];maxleaf={}
for i,(n,A) in enumerate(caps):
    for m,B in caps[i:]:
        if n+m>102:continue
        for a,b in itertools.product(A,B):
            count+=1
            l=min(a[u]+b[v] for u,v in glue)
            maxleaf[n+m]=max(maxleaf.get(n+m,0),l)
            if l>max(2,(n+m+23)//16):bad.append((n,m,l,a,b))
print('caps',len(caps),'closing',count,'bad',len(bad))
print(maxleaf)
assert count==16894 and not bad
