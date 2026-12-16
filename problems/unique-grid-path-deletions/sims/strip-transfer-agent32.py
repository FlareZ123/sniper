#!/usr/bin/env python3
"""Exact transfer DP for the minimum deletions giving a unique opposite-corner path.

Vertices are colored deleted (0), on the path (1), or off the path (2).
For the frontier, track path degrees and component labels, and off-path
component labels plus the identity of their sole attachment to a path vertex.
Active attachment IDs are slot+1; negative IDs denote forgotten path vertices.
After each full nonfinal column, the integer cost vector can be normalized by
its minimum. Repetition certifies a min-plus affine period for every future
length. This program uses only the Python standard library.
"""
from argparse import ArgumentParser


def canon_front(F):
    pmap, omap, amap, out = {}, {}, {}, []
    for typ, comp, val in F:
        if typ == 0:
            out.append((0,0,0))
            continue
        d = pmap if typ == 1 else omap
        comp = d.setdefault(comp, len(d)+1)
        if typ == 2 and val < 0:
            val = amap.setdefault(val, -len(amap)-1)
        out.append((typ,comp,val))
    return tuple(out)


def step_front(F,h,r,new,old_target=2,new_target=2,up_target=2,hasleft=True):
    arr = list(F)+[(new,0,0)]
    neigh = []
    if hasleft:
        neigh.append(r)
    if r > 0:
        neigh.append(r-1)
    p_nei = [i for i in neigh if arr[i][0] == 1]
    o_nei = [i for i in neigh if arr[i][0] == 2]
    if new == 1:
        if len(p_nei) > new_target:
            return
        if len(p_nei) == 2 and arr[p_nei[0]][1] == arr[p_nei[1]][1]:
            return  # cycle in the induced path graph
        pc = max((a[1] for a in arr if a[0] == 1),default=0)+1
        pcset = {arr[i][1] for i in p_nei}
        for i in p_nei:
            t,c,d = arr[i]
            d += 1
            if d > (old_target if i == r else up_target):
                return
            arr[i] = (t,c,d)
        arr = [(t,pc if t == 1 and c in pcset else c,d) for t,c,d in arr]
        arr[h] = (1,pc,len(p_nei))
        ocset = {arr[i][1] for i in o_nei}
        for i,(t,c,a) in enumerate(arr):
            if t == 2 and c in ocset:
                if a:
                    return  # a second distinct path-vertex attachment
                arr[i] = (t,c,h+1)
    elif new == 2:
        oc = max((a[1] for a in arr if a[0] == 2),default=0)+1
        ocset = {arr[i][1] for i in o_nei}
        att = {arr[i][2] for i in o_nei if arr[i][2]} | {i+1 for i in p_nei}
        if len(att) > 1:
            return
        a = next(iter(att),0)
        arr = [(t,oc,a) if t == 2 and c in ocset else (t,c,v)
               for t,c,v in arr]
        arr[h] = (2,oc,a)
    # Forget the old left vertex after introducing every incident edge.
    if arr[r][0] == 1:
        if arr[r][2] != old_target:
            return
        past = min((a for t,c,a in arr if t == 2 and a < 0),default=0)-1
        arr = [(t,c,past if t == 2 and a == r+1 else a) for t,c,a in arr]
    arr[r] = arr[h]
    arr.pop()
    if new == 1:
        arr = [(t,c,r+1 if t == 2 and a == h+1 else a) for t,c,a in arr]
    return canon_front(arr)


def init_front(h):
    dp = {((0,0,0),)*h:0}
    for r in range(h):
        nd = {}
        for F,c in dp.items():
            for new in ([1] if r == 0 else [0,1,2]):
                G = step_front(F,h,r,new,new_target=1 if r == 0 else 2,
                               up_target=1 if r == 1 else 2,hasleft=False)
                if G is not None:
                    cc = c+(new == 0)
                    if cc < nd.get(G,10**9):
                        nd[G] = cc
        dp = nd
    return dp


def next_col(dp,h,second=False,last=False):
    for r in range(h):
        nd = {}
        end = last and r == h-1
        for F,c in dp.items():
            for new in ([1] if end else [0,1,2]):
                G = step_front(F,h,r,new,
                               old_target=1 if second and r == 0 else 2,
                               new_target=1 if end else 2)
                if G is not None:
                    cc = c+(new == 0)
                    if cc < nd.get(G,10**9):
                        nd[G] = cc
        dp = nd
    if not last:
        return dp
    return min((c for F,c in dp.items()
                if all(t != 1 or d == (1 if i == h-1 else 2)
                       for i,(t,p,d) in enumerate(F))),default=None)


def periodic_dp(h,limit=40):
    dp = init_front(h)
    vals = [next_col(dp,h,second=True,last=True)]
    dp = next_col(dp,h,second=True)
    seen = {}
    col = 2
    for _ in range(limit):
        vmin = min(dp.values())
        sig = frozenset((F,c-vmin) for F,c in dp.items())
        if sig in seen:
            oldcol,oldmin = seen[sig]
            return (h,oldcol,col-oldcol,vmin-oldmin,vals,len(dp))
        seen[sig] = (col,vmin)
        vals.append(next_col(dp,h,last=True))
        dp = next_col(dp,h)
        col += 1
    raise RuntimeError(f"No repeat for height {h} within {limit} steps")


# The result is (height, repeated state's first processed-column count,
# period, drift, exact optimums for widths 2..first+period, state count).
EXPECTED = {
    2: (2,3,2,1,[1,1,2,2],6),
    3: (3,3,4,3,[1,2,3,3,4,5],26),
    4: (4,9,1,1,[2,3,4,4,5,6,7,8,9],102),
    5: (5,7,1,1,[2,3,4,5,6,7,8],403),
    6: (6,9,1,1,[3,4,5,6,7,8,9,10,11],1614),
    7: (7,11,1,1,[3,5,6,7,8,9,10,11,12,13,14],6560),
}


if __name__ == "__main__":
    ap = ArgumentParser()
    ap.add_argument("heights",nargs="*",type=int,default=list(EXPECTED))
    ap.add_argument("--limit",type=int,default=40)
    args = ap.parse_args()
    for h in args.heights:
        result = periodic_dp(h,args.limit)
        if h in EXPECTED:
            assert result == EXPECTED[h], (h,result,EXPECTED[h])
        print(result,flush=True)
