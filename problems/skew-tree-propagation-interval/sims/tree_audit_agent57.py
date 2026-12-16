"""Independent rooted-tree enumeration and side-separable skew forcing."""
from itertools import combinations

# A rooted tree is a balanced-parenthesis word: sorted words inside a root pair.
rooted={1:['()']}
for n in range(2,12):
    pool=sorted((r,s) for s in range(1,n) for r in rooted[s])
    def multisets(left,start):
        if not left:yield '';return
        for i in range(start,len(pool)):
            r,s=pool[i]
            if s<=left:
                for suffix in multisets(left-s,i):yield r+suffix
    rooted[n]=['('+s+')' for s in multisets(n-1,0)]

def graph(word):
    rows=[];stack=[]
    for c in word:
        if c=='(':
            v=len(rows);rows.append(set())
            if stack:
                u=stack[-1];rows[u].add(v);rows[v].add(u)
            stack.append(v)
        else:stack.pop()
    return rows

def code(rows,u,p=-1):
    return '('+''.join(sorted(code(rows,v,u) for v in rows[u] if v!=p))+')'

def free_graphs(n):
    reps={}
    for r in rooted[n]:
        G=graph(r);key=min(code(G,u) for u in range(n));reps[key]=graph(key)
    return sorted(reps.items())

def partition(rows):
    sides=[{0},set()];todo=[(0,-1,0)]
    for u,p,b in todo:
        for v in rows[u]:
            if v!=p:sides[1-b].add(v);todo.append((v,u,1-b))
    return sides

def side_times(rows,X,Y):
    X=sorted(X)
    for k in range(len(X)+1):
        out=[]
        for seed in combinations(X,k):
            W=set(X)-set(seed);t=0
            while W:
                T=set()
                for y in Y:
                    S=rows[y]&W
                    if len(S)==1:T.update(S)
                if not T:break
                W-=T;t+=1
            if not W:out.append((t,seed))
        if out:return k,out

def spectrum(rows):
    X,Y=partition(rows);a,s=side_times(rows,X,Y);b,t=side_times(rows,Y,X)
    return a+b,sorted({max(i,j) for i,_ in s for j,_ in t}),s,t

def main():
    total=0
    for n in range(1,12):
        free=free_graphs(n);total+=len(free);gaps=[]
        for key,G in free:
            k,S,a,b=spectrum(G)
            if S!=list(range(S[0],S[-1]+1)):gaps.append((key,k,S,a,b,[(u,v) for u in range(n)for v in G[u]if u<v]))
        print(n,len(rooted[n]),len(free),len(gaps))
        for x in gaps:print('gap',x)
    assert total==436
if __name__=='__main__':main()
