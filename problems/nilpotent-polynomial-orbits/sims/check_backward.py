"""Independent ordinary forward Newton search for exact comparison."""
from backward_orbit import divisors,value
from math import prod,isqrt

def forward(r,limit=None):
    if limit is None:limit=r
    todo=[((r,),())];hits=[];nodes=0;mx=0
    while todo:
        xs,cs=todo.pop(); x=xs[-1];m=len(cs);nodes+=1
        if x==0:
            if m>2 and len({b-a for a,b in zip(xs,xs[1:])})>1:hits.append(xs)
            continue
        if m>=limit:continue
        Q=value(xs[:-1],cs,x);M=prod(x-z for z in xs[:-1]);A=abs(M)
        last=xs[-1]-xs[-2] if m else 1
        first=Q%A
        if (2*x-first)//A+1<=2*isqrt(x):
            ds=(y-x for y in range(first,2*x+1,A))
        else:
            mx=max(mx,x);ds=(s*d for d in divisors(x) for s in (-1,1))
        for d in ds:
            if not d or x%d or d%last:continue
            y=x+d
            if y in xs or (y-Q)%M:continue
            todo.append((xs+(y,),cs+((y-Q)//M,)))
    return set(hits),nodes,mx
