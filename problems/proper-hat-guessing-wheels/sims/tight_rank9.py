from math import gcd
from collections import deque
import argparse

def cd(n,d): return (n+d-1)//d

def lower(q,r): return max(1,cd(q,r)-1,cd(q,q-r)-1)

def next_lower(q,t,k):
    s=min(t,q-t) if t>=k else min(t,q-t-2)
    if s==0 and k>t: return q
    return max(lower(q,t),k+cd(abs(t-k),s))

def upper(q,t): return q-max(cd(q,t+1),cd(q,q-t-1))

def find(q):
    todo=deque((r,lower(q,r)) for r in range(1,q-1))
    prev={x:None for x in todo}
    edges={r:[t for t in range(q//gcd(q,r)-1,q-1,q//gcd(q,r)) if t>0]
           for r in range(1,q-1)}
    while todo:
        x=todo.popleft(); r,k=x
        for t in edges[r]:
            v=next_lower(q,t,k)
            if k>upper(q,t) or v>q-1:
                path=[(t,v)]; z=x
                while z is not None:
                    path.append(z); z=prev[z]
                return path[::-1]
            y=(t,v)
            if y not in prev:
                prev[y]=x; todo.append(y)
    return None

def budgets(q,ws):
    assert all(0<r<q-1 for r in ws)
    assert all(r*(q-1-t)%q==0 for r,t in zip(ws,ws[1:]))
    return [q-1-ws[0]]+[r*(q-1-t)//q for r,t in zip(ws,ws[1:])]+[ws[-1]]

def main():
    p=argparse.ArgumentParser()
    p.add_argument('q',type=int,nargs='*',default=[30,126,190,429])
    for q in p.parse_args().q:
        ans=find(q)
        if ans:
            ws=[x[0] for x in ans]
            print(q,len(ws)+1,'widths',ws,'ranks',[x[1] for x in ans],'budgets',budgets(q,ws))
        else:
            print(q,'no rank certificate found (not sufficiency)')
if __name__=='__main__': main()
