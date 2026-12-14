#!/usr/bin/env python3
# Build roots and literal templates in exactly the ordering used by A38's checkers.
from itertools import combinations
import sys

def patterns(left,n):
    if not left:yield ();return
    a,*rest=left
    yield from patterns(rest,n)
    for b in rest:
        if (b-a)%n not in {1,n-1}:
            for p in patterns([x for x in rest if x!=b],n):yield ((a,b),)+p

def canon(p,n):
    return min(tuple(sorted(tuple(sorted(((a*s+t)%n,(b*s+t)%n))) for a,b in p)) for t in range(n) for s in (-1,1))
def dependent(lines,b):return any(b<=l for l in lines)
def force(lines,known,b):
    lines=list(lines)
    while True:
        j=next((j for j,l in enumerate(lines) if len(l&b)>=2),None)
        if j is None:break
        b=b|lines.pop(j)
    if any(q<=b for q in known):return None
    return tuple(lines+[b])
def root(p,n):
    rows=list(p)+[(i,) for i in range(n) if all(i not in pair for pair in p)];rows.sort();owner={i:r for r,row in enumerate(rows) for i in row};anchors=[];v=n
    for row in rows:
        anchors.append(tuple(range(v,v+3-len(row))));v+=3-len(row)
    X=tuple(frozenset(row+anchors[r]) for r,row in enumerate(rows));Y=tuple(frozenset(tuple((i-1)%n for i in row)+anchors[r]) for r,row in enumerate(rows));known=frozenset(X+Y)
    for r,row in enumerate(rows):
        if len(row)==2:
            for i in row:known=known|{(X[r]-{i})|{(i-1)%n}}
    lines=()
    for i in range(n):
        r=owner[i];pair=rows[r];l=set(anchors[r])|{(i+1)%n,(i-2)%n}
        if len(pair)==2:
            j=next(j for j in pair if j!=i);l|={j,(j-1)%n}
        lines=force(lines,known,frozenset(l))
        if lines is None:return None
    return rows,owner,anchors,X,Y,known,lines

def paths(data,n):
    rows,owner,anchors,X,Y,known,lines=data;out=[]
    for i in range(n):
        r=owner[i];double=len(rows[r])==2
        js=[j for j in range(n) if j in rows[r] and j!=i] if double else [j for j in range(n) if owner[j]!=r]
        for j in js:
            for d in ([-1] if double else anchors[r]):
                for head in combinations(range(n-2),(j-i-1)%n):
                    z=[set(row) for row in X];test=[];ok=True
                    def swap(r,p,s,q):
                        nonlocal ok
                        if r==s or p not in z[r] or q not in z[s]:ok=False;return
                        assert p not in z[s] and q not in z[r]
                        z[r].remove(p);z[s].remove(q);z[r].add(q);z[s].add(p)
                        for b in (frozenset(z[r]),frozenset(z[s])):
                            if dependent(lines,b):ok=False;return
                            if b not in test:test.append(b)
                    if d>=0:swap(r,d,owner[j],j)
                    u,v=i,j;h,t=(i+1)%n,(j+1)%n
                    for k in range(n-2):
                        if not ok:break
                        if k in head:swap(r,u,owner[h],h);u=h;h=(h+1)%n
                        else:swap(r,v,owner[t],t);v=t;t=(t+1)%n
                    if ok and d>=0:swap(r,u,owner[j],d)
                    if ok:
                        assert tuple(map(frozenset,z))==Y
                        out.append(test)
    return out

def bits(xs):return sum(1<<x for x in xs)
def line(xs):return str(len(xs))+' '+' '.join(map(str,xs))+'\n'
if __name__=='__main__':
    n=int(sys.argv[1]);mixed=len(sys.argv)>2 and sys.argv[2]=='mixed'
    ps=sorted({canon(p,n) for p in patterns(list(range(n)),n) if p}) if mixed else [()]
    roots=[(p,root(p,n)) for p in ps];roots=[(p,d) for p,d in roots if d is not None]
    name=('shortmixed' if mixed else 'shortstar')+str(n)+'.input'
    with open(name,'w') as f:
        f.write(str(len(roots))+'\n')
        for p,d in roots:
            P=paths(d,n);print('root',p,'templates',len(P),flush=True);f.write(line([x for pair in p for x in pair]));f.write(line([bits(l) for l in d[-1]]));f.write(line(sorted(bits(b) for b in d[-2])));f.write(str(len(P))+'\n')
            for test in P:f.write(line([bits(b) for b in test]))
    print('patterns',len(ps),'consistent roots',len(roots))
