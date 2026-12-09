"""Exact rank-seven, six-row W=6/d=7 obstruction.
Private filler labels are quotiented by their home row. Moving labels 0..5
remain distinct, repeated across rows. State is six tuples of 12 counts.
Every literal path projects to a path in this quotient; zero-change moves
can be dropped. Quota legality uses full row counts, not a heuristic.
"""
from collections import Counter
from itertools import combinations

def color(a):
    return a%3 if a<6 else (a-6+1)%3

def initial(target=False, rank=7):
    u=rank-3; out=[]
    for i in range(6):
        moving={i,(i+2)%6,(i+3)%6}
        if target: moving.remove(i); moving.add((i-1)%6)
        out.append(tuple(int(a in moving) if a<6 else u*int(a-6==i) for a in range(12)))
    return tuple(out)

def valid(state,rank):
    return all(sum(row)==rank and all(0<=row[a]<=1 for a in range(6))
               and all(sum(row[a] for a in range(12) if color(a)==c)<=rank-3 for c in range(3))
               for row in state)

def swap(state,i,j,a,b):
    rows=list(state); x=list(rows[i]); y=list(rows[j]); x[a]-=1;x[b]+=1;y[b]-=1;y[a]+=1
    rows[i]=tuple(x); rows[j]=tuple(y); return tuple(rows)

def neighbors(state,rank):
    u=rank-3
    counts=[tuple(sum(row[a] for a in range(12) if color(a)==c) for c in range(3)) for row in state]
    for i,j in combinations(range(6),2):
        x,y=state[i],state[j]; cx,cy=counts[i],counts[j]
        for a in range(12):
            if not x[a] or (a<6 and y[a]): continue
            for b in range(12):
                if a==b or not y[b] or (b<6 and x[b]): continue
                if color(a)!=color(b) and (cx[color(b)]==u or cy[color(a)]==u): continue
                yield swap(state,i,j,a,b)

def W(x,y):
    return sum(max(a-b,0) for p,q in zip(x,y) for a,b in zip(p,q))

def ball(start,other,rank):
    # Any path of length <=6 through a depth-d state must have W<=2(6-d)
    # to its opposite endpoint. This is an admissible lower bound because
    # one quotient swap changes at most two positive row deficits.
    seen={start}; layer={start}; sizes=[1]
    for d in range(1,4):
        layer={t for s in layer for t in neighbors(s,rank)
               if t not in seen and W(t,other)<=2*(6-d)}
        assert all(valid(t,rank) for t in layer)
        seen.update(layer); sizes.append(len(seen))
    return seen,sizes

def upper(rank):
    # Use one private colour-1 filler from row 0 (type 6) and row 3 (type 9).
    # Actual filler representatives may be fixed, since they occur once.
    x=initial(False,rank)
    for i,j,a,b in [(0,5,6,5),(0,1,0,1),(3,2,9,2),(3,4,3,4),
                    (3,5,4,6),(0,2,1,9),(0,3,9,6)]:
        y=swap(x,i,j,a,b)
        assert y in set(neighbors(x,rank)) and valid(y,rank); x=y
    assert x==initial(True,rank)

def check(rank=7):
    X,Y=initial(False,rank),initial(True,rank)
    assert valid(X,rank) and valid(Y,rank) and W(X,Y)==6
    assert 2*(rank-3)>=rank+1
    A,ac=ball(X,Y,rank); B,bc=ball(Y,X,rank)
    print('rank',rank,'X',ac,'Y',bc,'intersection',len(A&B))
    upper(rank)
    return not A&B
if __name__=='__main__':
    import sys
    for r in map(int,sys.argv[1:] or [7]):
        assert check(r)
