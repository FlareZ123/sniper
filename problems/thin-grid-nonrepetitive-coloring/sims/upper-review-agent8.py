#!/usr/bin/env python3
"""Independent certificate of Agent34's pinned 24-block upper theorem.
All graph searches are over finite unweighted integer states; no walk cutoff.
"""
from collections import Counter, deque
from itertools import product

M = ('000121110200021200010201',
     '000121011121000201110121',
     '000212220102000201022201')
L = len(M[0]); n = 3*L

def components(vertices, neighbors):
    todo = set(vertices)
    while todo:
        v = todo.pop(); C = [v]
        for z in C:
            for w in neighbors(z):
                if w in todo: todo.remove(w); C.append(w)
        yield C

def steps(z):
    a,u=divmod(z,L)
    for d in (-1,1):
        if 0<=u+d<L:
            yield z+d,0
        else:
            for b in range(3):
                if a!=b: yield L*b+(u+d)%L,d

def col(z):
    a,u=divmod(z,L); return int(M[a][u])

states = [(x,y) for x in range(n) for y in range(x%2,n,2)]
graph = {}
for x,y in states:
    graph[x,y]=[( (u,v), a,b) for u,a in steps(x) for v,b in steps(y)
                if (col(v)-col(u)-col(y)+col(x))%3==0]

def neighbors(z): return [v for v,a,b in graph[z]]

def potentials(C):
    allowed=set(C); root=min(C); q=[root]; p={root:(0,0)}; err=[]
    for z in q:
        x,y=p[z]
        for w,a,b in graph[z]:
            if w not in allowed: continue
            u,v=x+a,y+b
            if w not in p: p[w]=(u,v); q.append(w)
            elif (u,v)!=p[w]: err.append((u-p[w][0],v-p[w][1]))
    assert len(p)==len(C)
    return p,err

def span(p,k): return max(x[k] for x in p.values())-min(x[k] for x in p.values())

def allowed_words(maxlen, power=7):
    # power is 4 times the exponent limit; equality allowed at 7/4.
    words={0:[()]}
    for i in range(1,maxlen+1):
        nxt=[]
        for w in words[i-1]:
            for a in range(3):
                z=w+(a,)
                if all(not all(z[-j]==z[-j-d] for j in range(1,(power*d)//4-d+2))
                       for d in range(1,i+1) if (power*d)//4+1<=i):
                    nxt.append(z)
        words[i]=nxt
    return words

def sqfree(w):
    return all(w[i:i+d]!=w[i+d:i+2*d] for i in range(len(w)) for d in range(1,(len(w)-i)//2+1))

C=list(components(states,neighbors)); special=[]
for Q in C:
    p,err=potentials(Q)
    if err: special.append((Q,p,err))
    else: assert span(p,0)<=1 and span(p,1)<=1
assert len(states)==2592 and len(C)==979 and len(special)==1
E,p,err=special[0]; assert len(E)==542 and all(a==b for a,b in err)
assert all(col(x)==col(y) for x,y in E)
d0=p[0,0][1]-p[0,0][0]; P={z:v-u-d0 for z,(u,v) in p.items()}
assert Counter(P.values())=={-1:94,0:354,1:94}
assert all(P[x,x]==0 for x in range(n))
assert all(P[y,x]==-h for (x,y),h in P.items())
assert all(y%L!=0 for (x,y),h in P.items() if h==-1)
E0={z for z,h in P.items() if h!=0 or z[0]%L!=z[1]%L}
parts=list(components(E0,neighbors)); assert len(parts)==76
for Q in parts:
    p,err=potentials(Q); assert not err and span(p,0)<=1

# Mismatch crossing: construct actual relative-index graph and check each pair
# of possible length-three and length-five squarefree contexts.
A=[w for w in product(range(3),repeat=3) if sqfree(w)]
B=[w for w in product(range(3),repeat=5) if sqfree(w)]
cases=0
for a,b in product(A,B):
    if a[1]==b[2]: continue
    S=set()
    for i in (-1,0,1):
        for z in E:
            x,y=z
            if x//L!=a[i+1] or y//L!=b[i+P[z]+2]: continue
            if (i==-1 and x%L!=L-1) or (i==1 and x%L!=0): continue
            S.add((i,z))
    def nb(v):
        i,z=v
        return [(i+a,w) for w,a,b in graph[z]]
    for Q in components(S,nb): assert not ({-1,1} <= {i for i,z in Q})
    cases+=1
assert cases==240

words=allowed_words(17)
assert len(words[17])==888
jobs=list(words[4]); jobcounts={}
for d in range(2,9):
    for R in range(d-1,(3*d)//4+2):
        w=[x for x in words[R+d+2] if all(x[t]==x[t+d] for t in range(1,R))]
        jobs+=w; jobcounts[d,R]=len(w)
assert len(jobs)==132
count=0
for w in jobs:
    s=''.join(M[i] for i in w); n=len(s)
    S={(i,j) for i in range(n) for j in range(i+2,n,2)}
    def nb(z):
        i,j=z; h=(int(s[j])-int(s[i]))%3
        return [(x,y) for x in (i-1,i+1) for y in (j-1,j+1)
                if 0<=x<y<n and (int(s[y])-int(s[x]))%3==h]
    for Q in components(S,nb):
        assert max(i for i,j in Q)+1<min(j for i,j in Q)
        count+=1
assert count==577749
print('PASS',len(states),len(C),len(E),len(parts),cases,len(jobs),count,jobcounts)
