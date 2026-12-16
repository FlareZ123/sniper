import itertools as it
import sys
from collections import deque
F=tuple(it.product(range(3),repeat=4))
zero=(0,0,0,0)
def add(a,b):return tuple((x+y)%3 for x,y in zip(a,b))
def mul(s,a):return tuple(s*x%3 for x in a)
def norm(a):return mul(next(x for x in a if x),a)
P=tuple(a for a in F if a!=zero and norm(a)==a); ind={p:i for i,p in enumerate(P)}
L=set()
for p,q in it.combinations(P,2):
    L.add((1<<ind[p])|(1<<ind[q])|(1<<ind[norm(add(p,q))])|(1<<ind[norm(add(p,mul(2,q)))]))
L=sorted(L);assert len(P)==40 and len(L)==130
linesat=[[l for l in L if l>>i&1] for i in range(40)]
S2=set();S3=set();S4=set()
for i in range(40):
    p=1<<i
    for a,b in it.combinations(linesat[i],2): S2.add(a|b)
    for a,b,c in it.combinations(linesat[i],3): S3.add((a|b|c)^p); S4.add(a|b|c)
for i,a in enumerate(L):
    for j in range(i+1,len(L)):
        b=L[j]
        if not a&b:continue
        for k in range(j+1,len(L)):
            c=L[k]
            if not(a&c and b&c):continue
            if not(a&b&c):S3.add(a|b|c)
            for d in L[k+1:]:
                if a&d and b&d and c&d and not(a&b&c&d):
                    union=a|b|c|d
                    if union.bit_count()==10:S4.add(union)
                    elif union.bit_count()==11:
                        triples=(a&b&c)|(a&b&d)|(a&c&d)|(b&c&d)
                        if triples.bit_count()==1:S4.add(union^triples)
P3=tuple(a for a in it.product(range(3),repeat=3) if any(a) and norm(a)==a)
Q={6:[],9:[],12:[]}
for line in open(sys.argv[1]):
    k,m,x=map(int,line.split());Q[k].append(m)
assert [len(Q[k]) for k in (6,9,12)]==[312,247,286]
for normal in P:
    ps=[p for p in P if sum(a*b for a,b in zip(p,normal))%3==0]
    basis=[];span={zero}
    for p in ps:
        if p not in span:
            basis.append(p);span={add(v,mul(a,p)) for v in span for a in range(3)}
        if len(basis)==3:break
    assert len(basis)==3 and len(span)==27
    loc=[]
    for q in P3:
        p=zero
        for a,b in zip(q,basis):p=add(p,mul(a,b))
        loc.append(1<<ind[norm(p)])
    for k,ss in zip((6,9,12),(S2,S3,S4)):
        for m in Q[k]:ss.add(sum(loc[j] for j in range(13) if m>>j&1))
assert [len(x) for x in (S2,S3,S4)]==[12480,19240,20800]
for ss,k in zip((S2,S3,S4),(7,9,10)):assert all(x.bit_count()==k for x in ss)
perms=[]
for i in range(3):
    perms.append([ind[norm(tuple(p[j] if j not in (i,i+1) else p[i+1] if j==i else p[i] for j in range(4)))] for p in P])
perms.append([ind[norm(((p[0]+p[1])%3,*p[1:]))] for p in P])
perms.append([ind[norm(((-p[0])%3,*p[1:]))] for p in P])
def apply(m,perm):
    out=0
    while m:
        lsb=m&-m;m-=lsb;out|=1<<perm[lsb.bit_length()-1]
    return out
left=set(S4);reps=[]
while left:
    x=min(left);seen={x};todo=deque([x])
    while todo:
        y=todo.popleft()
        for pm in perms:
            z=apply(y,pm)
            if z not in seen:seen.add(z);todo.append(z)
    assert seen<=S4
    left-=seen;reps.append((x,len(seen)))
assert reps==[(1023,2080),(1535,9360),(57471,9360)]
print("orbits",reps,file=sys.stderr)
print(len(S2),len(S3),len(S4),len(reps))
for ss in (S2,S3,S4):print(*sorted(ss))
print(*(x for x,_ in reps))
