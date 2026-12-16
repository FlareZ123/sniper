#!/usr/bin/env python3
"""Independent exact enumeration of the budget-seven three-column relaxation."""
pairs=[(i,j) for i in range(5) for j in range(5) if i!=j]
def E(x,i): return (x>>i)&1
def F(x,i): return (x>>(i+5))&1
def adjacent(i,j): return (i+1)%5==j or (i+4)%5==j
def pop(x): return x.bit_count()
def setreq(r,i,v):
    one,zero=r
    if v: one |= 1<<i
    else: zero |= 1<<i
    return one,zero
def consistent(r): return (r[0]&r[1])==0
def satisfies(r,y): return (r[0]&y)==r[0] and (r[1]&y)==0
def firstreq(x):
    r=(0,0)
    for i,j in pairs:
        if E(x,i) and F(x,j):
            r=setreq(r,i,adjacent(i,j))
            r=setreq(r,j+5,not adjacent(i,j))
    return r
def eqreq(x,y,r,p):
    i,j=p
    if not (E(y,i) and F(y,j)): return r
    if adjacent(i,j):
        if E(x,i): return None
        return setreq(setreq(r,i,not F(x,j)),j+5,False)
    if F(x,j): return None
    return setreq(setreq(r,i,False),j+5,not E(x,i))
def shiftreq(x,y,r,p):
    i,j=p
    if adjacent(i,j):
        if E(y,i) and F(x,j):
            if E(x,i)==F(y,j): return None
            return setreq(r,i,False)
        return r
    if E(x,i) and F(y,j):
        if E(y,i)==F(x,j): return None
        return setreq(r,j+5,False)
    return r
def thirdpossible(x,y):
    r=(0,x&y)
    for p in pairs:
        r=eqreq(x,y,r,p)
        if r is None: return False
    for p in pairs:
        r=shiftreq(x,y,r,p)
        if r is None: return False
    return consistent(r)
def cost(x,y): return 10-pop(x)+10-pop(x|y)
firsts=[x for x in range(1024)
        if 10-pop(x)<=7 and consistent(firstreq(x))]
prefixes=[(x,y) for x in firsts for y in range(1024)
          if satisfies(firstreq(x),y) and cost(x,y)<=7]
survivors=[(x,y) for x,y in prefixes if thirdpossible(x,y)]
assert len(firsts)==122, len(firsts)
assert len(prefixes)==2754, len(prefixes)
assert not survivors, survivors[:10]
print(f"PASS: {len(firsts)} first masks, {len(prefixes)} prefixes, {len(survivors)} third-column survivors")
