"""Exact certificates for mod-8 degree bounds on ternary double covers.
No LP solver or floating point. See ../im-results/mod8-coordinate-degree-agent54.md.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, lcm

SIDES = [(0,), (1,), (2,), (1, 2), (0, 2), (0, 1)]
BOXES = [(a, b, tuple(3*x+y for x in SIDES[a] for y in SIDES[b]))
         for a in range(6) for b in range(6)]
BY_POINT = [[i for i, (_, _, ps) in enumerate(BOXES) if j in ps]
            for j in range(9)]
ROLES = list(combinations_with_replacement(range(5), 2))
INDEX = {x:i for i,x in enumerate(ROLES)}


def plane_covers():
    rem = [2]*9
    bs = []
    def dfs(p, last):
        while p < 9 and rem[p] == 0:
            p += 1
            last = 0
        if p == 9:
            yield tuple(bs)
            return
        for i in BY_POINT[p]:
            if i < last:
                continue
            ps = BOXES[i][2]
            if any(rem[j] == 0 for j in ps):
                continue
            for j in ps:
                rem[j] -= 1
            bs.append(i)
            yield from dfs(p, i)
            bs.pop()
            for j in ps:
                rem[j] += 1
    yield from dfs(0, 0)


def plane_features(bs):
    ls = [[[] for _ in range(3)] for _ in range(2)]
    at = [[] for _ in range(9)]
    for i in bs:
        a, b, ps = BOXES[i]
        for y in SIDES[b]:
            ls[0][y].append(a)
        for x in SIDES[a]:
            ls[1][x].append(b)
        for p in ps:
            at[p].append((a, b))
    g = [0]*16
    for p, ((a,b),(c,d)) in enumerate(at):
        def role(u, v, j, fixed):
            if u < 3 and v < 3: return 0
            if (u < 3) != (v < 3): return 1
            if u == v: return 2
            return 4 if sorted(ls[j][fixed]) == [3,4,5] else 3
        r,s = role(a,c,0,p%3),role(b,d,1,p//3)
        if r == s == 1 and (a < 3) != (b < 3):
            g[15] += 1
        else:
            g[INDEX[tuple(sorted((r,s)))]] += 1
    x1 = sum((BOXES[i][0]>=3) != (BOXES[i][1]>=3) for i in bs)
    return g, x1


def point_types(d):
    for a in range(d+1):
      for b in range(d-a+1):
       for c in range(b,d-a-b+1):
        for e in range(d-a-b-c+1):
         for f in range(d-a-b-c-e+1):
          g = d-a-b-c-e-f
          n = (a,b+c,e,f,g)
          k1,k2 = b+e+f+g,c+e+f+g
          ft = [comb(b,2)+comb(c,2) if i==j==1 else
                comb(n[i],2) if i==j else n[i]*n[j] for i,j in ROLES]+[b*c]
          x = [F(3**d*(int(k==k1)+int(k==k2)),2**k) for k in range(d+1)]
          yield (a,b,c,e,f,g),ft,x


def C(n,r):
    return comb(n,r) if 0<=r<=n else 0


def row(d, r, v):
    """Mean of local v-weighted slice profile, as a row on global counts."""
    return [sum(F(v[j]*C(k,j)*C(d-k,r-j)*2**(k-j),comb(d,r)*3**(d-r))
                for j in range(min(len(v),k+1))) for k in range(d+1)]


def constraint(d, kind, r):
    if kind == 'odd': v,b = [F(1,2),F(1,3)],1
    elif kind == 'degree': v,b = [3*r,2*r,4],14*r-8
    elif kind == 'degree3': v,b = [3*r-4,2*r,4],14*r-8
    elif kind == 'degree4': v,b = [3*(r-1),2*(r-1),6],18*(r-1)
    else: raise ValueError(kind)
    return row(d,r,v),F(b)


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


# Dual tables: (plane minimum b, 16 point weights w, projected one-pair
# count weight q, list of nonnegative local-constraint multipliers).
# The exact inequalities checked below are point cost >= w*F+q*A_2,1*x
# + sum lambda A*x, and (binom(d,2)/9) w*G+q*x1(plane)>=b.
DUAL = {
 6: (F(729,16),
     [F(243,10),0,F(-729,80),F(-729,80),F(-243,32),F(2673,320),F(-729,160),F(-729,160),F(-243,80),0,0,F(243,160),0,F(243,160),F(-243,320),F(-729,80)],F(729,32),
     [('odd',0,F(729,64)),('odd',6,F(229,1728)),('degree4',4,F(5,64)),('degree4',5,F(7,96)),('degree3',6,F(13,2304)),('degree4',6,F(157,10368))]),
 7: (F(-5103,32),
     [F(243,16),0,0,0,F(243,128),F(-243,128),F(-729,128),F(-729,128),F(-243,64),F(-729,64),F(-729,64),F(-1215,128),F(-729,64),F(-1215,128),F(-729,64),0],F(-1701,128),
     [('odd',0,F(8019,32)),('degree3',4,F(105,256)),('degree4',5,F(49,384)),('degree4',6,F(77,1296)),('degree',7,F(157,23328)),('degree4',7,F(1061,139968))]),
 8: (F(-6561,32),
     [F(22599,896),0,F(-2187,896),F(-2187,896),0,F(729,112),F(-6561,896),F(-6561,896),F(-2187,448),F(-10935,896),F(-10935,896),F(-2187,224),F(-10935,896),F(-2187,224),F(-729,56),F(-2187,896)],F(-243,32),
     [('odd',0,F(45927,128)),('odd',8,F(15997,233280)),('degree3',4,F(105,128)),('degree4',5,F(77,240)),('degree4',6,F(4277,25920)),('degree4',7,F(4561,116640)),('degree4',8,F(17179,2799360))])}


def check_duals():
    count=0
    profiles=set()
    for bs in plane_covers():
        count+=1
        g,x1=plane_features(bs)
        profiles.add((tuple(g),x1))
    assert count==84102
    print('plane covers',count,'distinct (features,x1)',len(profiles))
    bounds={}
    for d,(b,w,q,z) in DUAL.items():
        assert len(w)==16 and all(lam>=0 for _,_,lam in z)
        alpha=F(comb(d,2),9)
        assert min(alpha*dot(w,g)+q*x1 for g,x1 in profiles)==b
        a=[F(1)]*(d+1)
        lb=b
        for kind,r,lam in z:
            A,B=constraint(d,kind,r)
            a=[u-lam*v for u,v in zip(a,A)]
            lb+=lam*B
        point_a=[u-q*v for u,v in zip(a,row(d,2,[0,1,0]))]
        n=0
        minslack=None
        for t,g,x in point_types(d):
            n+=1
            slack=dot(point_a,x)-dot(w,g)
            assert slack>=0,(d,t,slack)
            minslack=slack if minslack is None else min(minslack,slack)
        assert minslack==0
        bounds[d]=lb
        print('d',d,'point types',n,'min slack',minslack,'exact bound',lb,'ceil',-(-lb.numerator//lb.denominator))
    assert bounds=={6:F(59051,864),7:F(20537,162),8:F(27546179,116640)}
    return bounds


def introw(a,b):
    s=lcm(*(x.denominator for x in a),b.denominator)
    return tuple(int(x*s) for x in a),int(b*s)


def exclude_127(lb):
    d=7;cap=127;vol=2*3**d
    b,_,_,z=DUAL[d]
    budget=cap-lb
    constraints=[]
    objective=[F(1)]*(d+1)
    for kind,r,lam in z:
        A,B=constraint(d,kind,r)
        assert lam>0
        constraints.append(introw(A,B))
        # Each nonnegative slack is bounded by the entire objective gap.
        constraints.append(introw([-x for x in A],-(B+budget/lam)))
        objective=[x-lam*y for x,y in zip(objective,A)]
    constraints.append(introw(objective,b))
    # Exhaust every nonnegative integer count vector of total volume 4374 and
    # at most 127 boxes, pruning only by valid upper bounds on remaining rows.
    weights=[2**i for i in range(d+1)]
    ratios=[tuple(max(F(a[k],weights[k]) for k in range(i,d+1)) for i in range(d+1))
            for a,_ in constraints]
    maxima=[tuple(max(0,max(a[i:])) for i in range(d+1)) for a,_ in constraints]
    nodes=0
    candidates=[]
    def search(prefix,remvol,remcnt):
        nonlocal nodes
        nodes+=1
        i=len(prefix)
        if remvol<0 or remcnt<0 or remvol>remcnt*weights[-1] or remvol%weights[i]:
            return
        for (a,b),rat,mx in zip(constraints,ratios,maxima):
            lhs=dot(a[:i],prefix)
            if lhs+min(mx[i]*remcnt,rat[i]*remvol)<b:
                return
        if i==d:
            x=remvol//weights[i]
            p=tuple(prefix+[x])
            if x<=remcnt and all(dot(a,p)>=b for a,b in constraints):
                candidates.append(p)
            return
        for x in range(min(remcnt,remvol//weights[i])+1):
            if i==0 and x%2:
                continue
            if i==1 and (prefix[0]+2*x)%4!=2:
                continue
            if i==1 and prefix[0]==0 and x<3:
                continue
            search(prefix+[x],remvol-weights[i]*x,remcnt-x)
    search([],vol,cap)
    assert not candidates
    print('d=7: exhaustive count-profile tree',nodes,'nodes; residual',len(candidates),'f(7)>=128')


if __name__=='__main__':
    b=check_duals()
    exclude_127(b[7])
