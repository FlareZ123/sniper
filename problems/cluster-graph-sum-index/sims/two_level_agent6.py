#!/usr/bin/env python3
"""Exact finite profile diagnostics for two-level obstruction, not a proof premise.
Projection coordinates are doubled integers. Contributions at a level use max.
"""
def weights(levels, sizes):
    out = {}
    for i, (x, a) in enumerate(zip(levels, sizes)):
        if a >= 2:
            out[2*x] = max(out.get(2*x, 0), 2*a-3)
        for y, b in zip(levels[:i], sizes[:i]):
            if a and b:
                out[x+y] = max(out.get(x+y, 0), a+b-1)
    return out

def compositions(t, k):
    if k == 1:
        yield (t,)
    else:
        for a in range(t+1):
            for b in compositions(t-a, k-1):
                yield (a,)+b

def profiles(t, main):
    for p in (v//2 for v in main):
        levels = sorted({v-p for v in main})
        for sizes in compositions(t, len(levels)):
            if sizes[levels.index(p)] < 4:
                continue
            yield dict(zip(levels, sizes)), weights(levels, sizes)

def test(T=40):
    checks = feasible = middle = drops = 0
    for t in range(10, T+1):
        for r in range((t+1)//2, t):
            s=t-r
            if s==1:
                main=(0,2); base={0:2*t-5,2:t-1}; slack=1
            else:
                main=(0,2,4);base={0:2*r-3,2:t-1,4:2*s-3};slack=2
            for B,w in profiles(t,main):
                outside=sum(v for k,v in w.items() if k not in main)
                need={k:max(0,w.get(k,0)-base[k]) for k in main}
                checks+=1
                if outside+sum(need.values())>slack:
                    continue
                feasible+=1
                if s==1:
                    assert B.get(0,0)>=t-2
                    if B.get(0,0)==t-2:
                        assert outside==1 and not any(need.values())
                        drops+=1
                elif B.get(1,0)>=4:
                    assert (t,r,s)==(10,5,5)
                    assert B=={-1:2,1:6,3:2}
                    assert outside==2 and not any(need.values())
                    middle+=1
                else:
                    assert B.get(0,0)>=r-1
                    if B.get(0,0)==r-1:
                        assert outside+need[4]==2 and need[0]==need[2]==0
                        drops+=1
    print(f'PASS t=10..{T}; {checks} profiles, {feasible} feasible lower bounds, '
          f'{middle} middle exceptions, {drops} large-fiber drops')

if __name__=='__main__':
    import sys
    test(int(sys.argv[1]) if len(sys.argv)>1 else 40)
