"""Exact tighter potential and quadratic-energy bound, using verify.py primitives."""
from verify import *

def both(rows,t):
    lower=upper=0
    for row in rows:
        w=row[-1];lo,hi=qbounds(row,t,T)
        dl,dh=sqroot(lo),sqrt_up(hi)
        lower+=w*(dl if w>=0 else dh)
        upper+=w*(dh if w>=0 else dl)
    return lower,upper

def improved(nodes,weights):
    assert len(nodes)==len(weights) and len(nodes)>1
    assert all(type(z) is int for z in nodes+weights)
    assert nodes[0]==0 and all(a<b for a,b in zip(nodes,nodes[1:]))
    assert nodes[-1]==2*T-isqrt(3*T*T)-1
    assert sum(weights)==0 and any(weights)
    rows,other=precompute(nodes,weights)
    cache={}
    def F(t):
        if t not in cache:cache[t]=both(rows,t)
        return cache[t]
    # F = 6 W S sqrt(1+(t/T)^2) U. Require F/(6WS)>= 1.2e-7.
    D=10**8
    stack=[(a,b,0) for a,b in zip(nodes[:-1],nodes[1:])];leaves=deep=0;gap=None
    while stack:
        a,b,dep=stack.pop();deep=max(deep,dep)
        m=min(F(a)[0],F(b)[0]);assert m*D>=72*W*S
        upper=deriv_bound(other,a,b)
        residual=8*T*T*m-upper*(b-a)**2 if upper is not None else -1
        if residual*D>=576*W*S*T*T:
            leaves+=1;gap=residual if gap is None else min(gap,residual)
        else:
            mid=(a+b)//2;assert a<mid<b and dep<30
            stack.extend(((a,mid,dep+1),(mid,b,dep+1)))
        if leaves and leaves%200==0:print('checked',leaves,flush=True)
    assert 25*(T*T+nodes[-1]**2)<36*T*T
    assert 25*(T*T+(nodes[-1]+1)**2)<36*T*T
    tv=sum(map(abs,weights));assert (5*F(nodes[-1])[0]*T-72*S*tv)*10**7 >=36*W*S*T
    # Integrate U against orbit mass w/W. F(t)/(6WS)/sqrt(1+(t/T)^2).
    enlo=enhi=0
    for t,w in zip(nodes,weights):
        if w==0:continue
        l,h=F(t);q=S+((t*t*S)//(T*T));qh=S+ceil(t*t*S,T*T)
        dl=sqroot(q);dh=sqrt_up(qh)
        ul=min(l*S//dl,l*S//dh);uh=max(ceil(h*S,dl),ceil(h*S,dh))
        enlo+=w*(ul if w>=0 else uh);enhi+=w*(uh if w>=0 else ul)
    den=6*W*W*S
    print('energy interval',enlo/den,enhi/den,flush=True)
    assert enlo >= -90200*den
    print('PASS',{'leaves':leaves,'max_depth':deep,'F_lower':gap/(48*W*S*T*T),'energy_lower':enlo/den},flush=True)

if __name__=='__main__':
    if len(sys.argv)>1:
        data=json.loads(Path(sys.argv[1]).read_text());improved(data['nodes'],data['weights'])
    else:improved(*load_certificate(Path(__file__).parent))
