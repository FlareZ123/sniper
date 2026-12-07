"""Weak-pin certificate for the even-terminal common-pair theorem.

Uses the original exact profile generator, but deliberately discards all
cut contributions from free vertices. All pins have internal degree >=3;
all but at most four have internal degree >=h. A center need not be minimum
among all nonports. Full profiles need only have >=2 free A vertices.
"""
from palette_even_terminal_agent36 import profiles
from itertools import product


def allocations(t, total, x, y):
    for i in range(min(t, x) + 1):
        for j in range(min(t-i, y) + 1):
            if t-i-j <= total-x-y:
                yield i,j


def pin_cut(h, side):
    c,e,m,a,b = side
    return c*(h-e-m)+(e+m)*max(h-a-c,1-c)


def lost(h, side, count):
    c,e,m,a,b=side
    return count*(max(h-a-c,1-c)-max(3-a-c,1-c))


def bound(h,k,pr,we,wm,extra_strong_m=0):
    x,y,C,e0,_=pr
    # |A|>=3, even when the center's degree exceeds that of all its pins.
    full=x[0]+y[0]==1 and x[1]+x[2]+y[1]+y[2]==h and x[3]+y[3]>=2
    D=pin_cut(h,x)+pin_cut(h,y)
    ans=10**9
    for wx,wy in allocations(we,k,x[1],y[1]):
        for vx,vy in allocations(wm,h-k,x[2],y[2]):
            L=D-lost(h,x,wx+vx)-lost(h,y,wy+vy)
            if extra_strong_m:
                # In the unique residual case there is exactly one strong M
                # pin; if its degree is >=h+1, add its cut improvement.
                assert h-k-wm==1
                for side,weak in ((x,vx),(y,vy)):
                    if side[2]>weak:
                        c,e,m,a,b=side
                        L+=max(h+1-a-c,1-c)-max(h-a-c,1-c)
            L=max(0,L)
            q=max(L+2*e0,4*e0+4)+2*C
            if full:q=min(q,max(2*L,4*e0)+2*C)
            ans=min(ans,q)
    return ans


def main():
    bad=[];families=0;configs=0;trials=0
    for h in range(3,12):
        for k in range(h+1):
            ps=[list(profiles(h,k,s)) for s in range(3)]
            families+=sum(map(len,ps))
            for we in range(min(4,k)+1):
                for wm in range(min(4-we,h-k)+1):
                    configs+=1
                    for s in range(3):
                        trials+=1
                        if all(bound(h,k,p,we,wm)>-8 for p in ps[s]):break
                    else:bad.append((h,k,we,wm))
    assert bad==[(5,3,3,1)],bad
    residual=[(bound(5,3,p,3,1),p) for p in profiles(5,3,1) if bound(5,3,p,3,1)<=-8]
    assert residual==[(-8,((0,0,2,0,0),(0,0,0,0,0),-8,0,False))],residual
    assert all(bound(5,3,p,3,1,1)>-8 for p in profiles(5,3,1))
    # K_3,3 minus its port-port edge: not every nonport can have precisely
    # two equal-residue neighbors with its port neighbor among them.
    nchecked=0
    for colors in product((0,1),repeat=6):
        A=range(3);B=range(3,6)
        failures=[]
        for v in (0,1,3,4):
            neigh=B if v<3 else A
            port=5 if v<3 else 2
            failures.append(colors[v]==colors[port] and sum(colors[v]==colors[w] for w in neigh)==2)
        assert not all(failures),colors
        nchecked+=1
    print('weak-pin profile families',families,'configurations',configs,'sector trials',trials)
    print('unique coarse residual',bad,'sector 1 profile',residual)
    print('strong mixed pin degree >=6 repairs residual; 64 K3,3-minus-edge residue assignments PASS')
    print('PASS: all weak-pin cases except the resolved center-switch configuration')

if __name__=='__main__':main()
