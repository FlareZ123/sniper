"""Exact local induction certificates for WOWII 351 and 354.
Python standard library only. A 3 in a degree type means degree >= 3.
Each table row: parent_type parent_selected type selected A H F351 F354.
Missing rows mean impossible rooted states. See the accompanying proof.
"""
from itertools import product

LABELS = [(t,d,a,h) for t,d,a,h in product((1,2,3),(0,1),(0,1),(0,1))
          if t != 1 or a]
STATES = [(p,b,x) for p,b in product((1,2,3),(0,1)) for x in LABELS
          if not (p == 1 and (x[0] == 1 or x[1] == 0))]
ROWS = """
1 0 2 1 1 0 20 6
1 0 2 1 1 1 20 10
1 0 3 1 1 0 13 7
1 0 3 1 1 1 20 6
1 1 2 1 1 0 10 1
1 1 2 1 1 1 18 10
1 1 3 1 1 0 10 5
1 1 3 1 1 1 18 6
2 0 2 0 0 1 11 6
2 0 2 1 0 1 11 10
2 0 2 1 1 1 20 10
2 0 3 0 0 1 8 8
2 0 3 1 0 1 12 7
2 0 3 1 1 1 20 6
2 1 1 0 1 1 0 0
2 1 1 1 1 1 10 5
2 1 2 0 0 1 8 6
2 1 2 1 0 1 11 9
2 1 2 1 1 1 10 5
2 1 3 0 0 1 8 4
2 1 3 1 0 1 12 7
2 1 3 1 1 1 10 5
3 0 2 0 0 0 11 2
3 0 2 0 0 1 11 10
3 0 2 1 0 0 11 6
3 0 2 1 0 1 11 10
3 0 2 1 1 0 20 6
3 0 3 0 0 0 4 4
3 0 3 0 0 1 15 8
3 0 3 1 0 0 10 7
3 0 3 1 0 1 12 7
3 0 3 1 1 0 13 7
3 0 3 1 1 1 20 6
3 1 1 0 1 0 0 0
3 1 1 1 1 0 10 5
3 1 2 0 0 0 8 2
3 1 2 0 0 1 11 6
3 1 2 1 0 0 11 5
3 1 2 1 0 1 11 10
3 1 2 1 1 0 10 1
3 1 3 0 0 0 4 4
3 1 3 0 0 1 15 4
3 1 3 1 0 0 10 5
3 1 3 1 0 1 12 7
3 1 3 1 1 0 10 5
3 1 3 1 1 1 18 6
"""

def mask(t,d):
    return (1 if t==1 else 2 if t==2 else 0) | (4 if d else 0)

def desired(x):
    t,d,a,h=x
    return (1 if a and t!=1 else 0) | (2 if h else 0) | 4

def entry(x,y,goal):
    tx,dx,ax,hx=x; ty,dy,ay,hy=y
    if goal==351:
        return int(ay and not ax)+int((ty==2 or hy) and not (tx==2 or hx))
    return int(hy and not hx)

def root_entry(x,goal):
    return 1+x[3] if goal==351 else x[3]

def verify(goal):
    W,J = (10,9) if goal==351 else (5,4)
    table={}
    for row in ROWS.strip().splitlines():
        p,b,t,d,a,h,v,w=map(int,row.split());state=(p,b,(t,d,a,h))
        assert state in STATES and state not in table
        table[state]=v if goal==351 else w
    assert len(table)==46
    valid_count=0; tuple_count=0
    for p,b,x in STATES:
        t,d,a,h=x; pm=mask(p,b); want=desired(x); state=(p,b,x)
        best=None; options=[]
        if not pm&~want:
            if t==1:
                if pm==want:best=W*d
            else:
                for y in LABELS:
                    m=mask(y[0],y[1]); v=table.get((t,d,y))
                    if v is not None and not m&~want:
                        options.append((m,v-J*entry(x,y,goal)))
                for k in ((1,) if t==2 else (2,3)):
                    for seq in product(options,repeat=k):
                        z=pm; cost=W*d
                        for m,v in seq:z|=m;cost+=v
                        if z==want:
                            tuple_count+=1
                            best=cost if best is None else min(best,cost)
        if best is None:
            assert state not in table, (goal,state)
        else:
            valid_count+=1
            assert state in table and table[state]<=best,(goal,state,best)
            if t==3:
                assert all(v>=0 for _,v in options),(goal,state,options)
    assert valid_count==46
    roots=[]
    for d in (0,1):
        for y in LABELS:
            if y[0]==1 or not y[1]:continue
            x=(1,d,1,int(y[0]==2)); v=table.get((1,d,y))
            if v is not None:roots.append(W*d+v-J*(entry(x,y,goal)+root_entry(x,goal)))
    assert len(roots)==8 and min(roots)==2,(goal,roots)
    print(goal,'PASS',len(STATES),'states,',valid_count,'finite,',tuple_count,
          'valid child tuples, root lower bound',min(roots))

if __name__=='__main__':
    verify(351);verify(354)
