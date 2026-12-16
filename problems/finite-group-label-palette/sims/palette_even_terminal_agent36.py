"""Exact local Lovasz profiles for the even-terminal reservoir theorem.

Python 3, stdlib only. Port types: A/B free shore, E/M same/mixed
ambient residue among center neighbors. b is the external H-incidence count.
No bound on graph order: positive free-spin corrections give a finite budget.
"""
from itertools import product, combinations_with_replacement

TYPES = "ABEM"
PORTS = [()] + [((t, b),) for t in TYPES for b in (1, 2)] + [
    tuple((t, 1) for t in ts) for ts in combinations_with_replacement(TYPES, 2)
]


def cut(h, c, e, m, a, b):
    p = e + m
    z = p + b
    return c * (h - p) + a * max(h - z, 0) + p * max(h - a - c, 1 - c) + b * max(h - a, 0)


def port_loss(h, lower, c, e, m, a, b, t):
    p = e + m
    z = p + b
    def term(d):
        if t == "A": return max(d - z, 0)
        if t == "B": return max(d - a, 0)
        return max(d - a - c, 1 - c)
    return term(h) - term(lower)


def profiles(h, k, sector):
    ac, te, tm, ca, cb = ((0, -4, 0, 2, 4), (4, 0, -4, 2, 4), (2, 2, -2, 4, 2))[sector]
    for cx, cy in ((0, 0), (1, 0), (0, 1)):
        for ex in range(k + 1):
            for ey in range(k - ex + 1):
                for mx in range(h - k + 1):
                    for my in range(h - k - mx + 1):
                        C0 = ac*(cx-cy) + te*(ex-ey) + tm*(mx-my)
                        if C0 >= -2: continue
                        budget = -4 - C0
                        for ax in range(budget // ca + 1):
                            for ay in range((budget-ca*ax) // ca + 1):
                                rem = budget-ca*(ax+ay)
                                for bx in range(rem // cb + 1):
                                    for by in range((rem-cb*bx) // cb + 1):
                                        C = C0 + ca*(ax+ay) + cb*(bx+by)
                                        e0 = cx*(ey+my) + cy*(ex+mx)
                                        full = cx+cy==1 and ex+ey+mx+my==h and ax+ay>=h-1
                                        yield ((cx,ex,mx,ax,bx),(cy,ey,my,ay,by),C,e0,full)


def bound(h, lower, k, pr, ports):
    x, y, C, e0, full = pr
    sides = (x,y)
    counts = [dict(zip("EMAB", s[1:])) for s in sides]
    D = cut(h,*x) + cut(h,*y)
    ans = 10**9
    for where in product((0,1,2), repeat=len(ports)):
        remaining = [dict(c) for c in counts]
        loss = 0
        for (t,b), w in zip(ports,where):
            if w:
                remaining[w-1][t] -= 1
                if remaining[w-1][t] < 0: break
                loss += port_loss(h,lower-b,*sides[w-1],t)
        else:
            if any(sum(t==typ and w==0 for (t,_),w in zip(ports,where)) > total-counts[0][typ]-counts[1][typ]
                   for typ,total in (("E",k),("M",h-k))): continue
            L = max(0,D-loss)
            q = max(L+2*e0,4*e0+4)+2*C
            if full and 0 not in where:
                q = min(q,max(2*L,4*e0)+2*C)
            ans = min(ans,q)
    return ans


def main():
    failures=[];total_profiles=0;total_configs=0;sector_checks=0
    for lower in (3,4):
        for h in range(lower,8):
            for k in range(h+1):
                ps=[list(profiles(h,k,s)) for s in range(3)]
                total_profiles += sum(map(len,ps))
                for ports in PORTS:
                    if sum(t=="E" for t,b in ports)>k or sum(t=="M" for t,b in ports)>h-k:continue
                    total_configs+=1
                    # Stop after the first certified sector, but every profile of it was checked.
                    for s in range(3):
                        sector_checks+=1
                        if all(bound(h,lower,k,p,ports)>-8 for p in ps[s]):break
                    else:failures.append((lower,h,k,ports))
    expected=[(3,3,2,p) for p in [(('E',1),),(('E',2),),(('M',2),),(('A',1),('E',1)),(('B',1),('E',1)),(('E',1),('E',1)),(('E',1),('M',1))]]+[(3,4,2,(('E',1),('E',1))),(3,4,3,(('E',1),('M',1)))]
    assert failures==expected,(failures,expected)
    print("profile families",total_profiles,"port configurations",total_configs,"sector trials",sector_checks)
    print("unresolved sufficient-certificate configurations",len(failures),failures)
    print("PASS: lower=4 all; lower=3 all except nine displayed profiles")

if __name__ == "__main__": main()
