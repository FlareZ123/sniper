"""Literal signed-pair constructions for an odd-degree mixed tight class.
The manuscript proves all orders analytically. This finite check exercises
all count/loop/orientation cases of its constructive rule through n=15.
"""
from itertools import product

def assign_sum(indices, target, safe, e, spins):
    """Set incidence spins with desired sum; force safe indices to -e."""
    indices=list(indices);safe=set(safe)
    assert safe<=set(indices)
    good=(len(indices)+target*e)//2
    assert target*e==2*good-len(indices) and 0<=good<=len(indices)-len(safe)
    for i in indices:spins[i]=-e
    for i in [i for i in indices if i not in safe][:good]:spins[i]=e

def construct(n,m,lu,lv,eu,ev,d0,d1,genuine):
    """First m pairs active, next n-m inactive. Dangerous types (0,0)
    then (1,1); all other active pairs unconstrained or mixed-type.
    lu,lv count positive loops; omitted negative loops have zero spin.
    """
    assert n>=3 and n%2 and (n-m+lu+lv)%2==0
    assert d0+d1+genuine<=m
    eps=eu*ev
    signs=[eps]*m+[-eps]*(n-m)
    D=[list(range(d0)),list(range(d0,d0+d1))]
    spins=[0]*n
    loopsu=[1]*lu;loopsv=[1]*lv
    if lu and lv:
        a=int(d1<d0);safe=set(D[a]);spins=[-eu]*n
        i=next(i for i in range(n) if i not in safe)
        if (sum(spins)+2*sum(loopsu)-eu)%4:spins[i]*=-1
        au=av=a
    elif lu or lv:
        a=int(d0>(n-1)//2);safe=D[a]
        if lu:
            # Set spins at v, transform them back to u.
            assign_sum(range(n),(1 if a==0 else -3)*ev,safe,ev,spins)
            spins=[x*s for x,s in zip(spins,signs)]
        else:
            assign_sum(range(n),(1 if a==0 else -3)*eu,safe,eu,spins)
        au=av=a
    elif m>=3:
        a=int(d0>(m-1)//2)
        assign_sum(range(m),(1 if a==0 else -3)*eu,D[a],eu,spins)
        assign_sum(range(m,n),0,[],eu,spins)
        au=av=a
    elif d0==0:
        assert m==1
        spins[0]=eu;assign_sum(range(1,n),0,[],eu,spins);au=av=0
    else:
        assert m==1 and d0==1 and not genuine
        spins[0]=-eu;assign_sum(range(1,n),2*eu,[],eu,spins);au,av=0,1
    su=sum(spins)+2*sum(loopsu);sv=sum(x*s for x,s in zip(spins,signs))+2*sum(loopsv)
    assert (su-eu)%4==0 and (sv-ev)%4==0
    if (su-eu-4*au)%8:
        assert lu;loopsu[0]*=-1;su=sum(spins)+2*sum(loopsu)
    if (sv-ev-4*av)%8:
        assert lv;loopsv[0]*=-1;sv=sum(x*s for x,s in zip(spins,signs))+2*sum(loopsv)
    assert (su-eu-4*au)%8==0 and (sv-ev-4*av)%8==0
    assert not genuine or (eps==1 and au==av)
    if au==av:
        assert all(spins[i]==-eu for i in D[au])
    else:
        assert m==1 and spins[0]==-eu and not genuine
    return su,sv

def check():
    count=0
    for n in range(3,16,2):
        for m in range(n+1):
            for lu,lv,eu,ev in product(range(4),range(4),(-1,1),(-1,1)):
                if (n-m+lu+lv)%2:continue
                for g in (0,1):
                    if g and (eu!=ev or m==0):continue
                    for d0 in range(m-g+1):
                        for d1 in range(m-g-d0+1):
                            construct(n,m,lu,lv,eu,ev,d0,d1,g);count+=1
    print('PASS',count,'literal signed-spin count constructions')
if __name__=='__main__':check()
