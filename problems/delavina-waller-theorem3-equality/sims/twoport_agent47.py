"""Exhaustive conflict-free check of two-port activation/data gadget."""
from itertools import product

def terminal_states(n):
    yield ()
    for i, t, c in product(range(n), range(2), range(2)):
        yield ((i, t, c),)
    for i,c in product(range(n),range(2)):
        yield ((i,0,c),(i,1,1-c))

def internal_states(R):
    return [None] + [(a,b,c) for (a,b),c in product(R,range(2))]

def compatible(s,t,M,role):
    if M is None: return True
    a,b,c = M
    for val,tag,col in s:
        if col!=c and (tag==role or val!=a):return False
    for val,tag,col in t:
        if col!=c and (tag==role or val!=b):return False
    return True

def optimum(s,t,R):
    if not R: R = [(-1,-1)]
    ans=-3
    for x,y,z in product(internal_states(R),internal_states(R),(None,0,1)):
        if not compatible(s,t,x,0) or not compatible(s,t,y,1):continue
        if z is not None and (x is not None and z!=x[2] or y is not None and z!=y[2]):continue
        ans=max(ans,-sum(v is None for v in (x,y,z)))
    return ans

def check():
    cnt=both=one=0
    for n,m in [(1,1),(1,2),(2,2),(2,3)]:
        universe=list(product(range(n),range(m)))
        for mask in range(1<<len(universe)):
            R=[v for i,v in enumerate(universe) if mask>>i&1]
            for s,t in product(terminal_states(n),terminal_states(m)):
                score=optimum(s,t,R)
                cnt+=1
                if len(s)==2 or len(t)==2:
                    assert score<=-1,(s,t,R,score)
                    one+=1
                if len(s)==len(t)==2:
                    expect=-1 if s[0][2]==t[0][2] and (s[0][0],t[0][0]) in R else -2
                    assert score==expect,(s,t,R,score,expect)
                    both+=1
    print(f'PASS {cnt} complete terminal-state checks; {one} at least one doubled; {both} both doubled')
if __name__=='__main__':check()
