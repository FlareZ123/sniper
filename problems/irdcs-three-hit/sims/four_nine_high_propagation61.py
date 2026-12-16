"""Six-price simultaneous high-set propagation, exact stdlib checker."""
from itertools import combinations
from four_nine_fixed_cardinality61 import prices, knots
from four_nine_omission61 import KNOTS, row_maxima, top
from four_nine_lowsets61 import mid
from four_nine_full_resolution61 import CERTS, decode

def price_tables():
    ws = [prices(knots["MIN_KNOTS"],20), prices(knots["MAX_KNOTS"],10), prices(KNOTS,5)]
    ws += [decode(x[4],x[3]) for x in CERTS.values()]
    vs = [row_maxima(w) for w in ws]
    bs = [{d:max(v.values()) for d,v in V.items()} for V in vs]
    return [sum(w) for w in ws],vs,bs

def propagate(bs, req, h, F, O):
    # All actual high sets must contain F, avoid the complement of F|O,
    # have cardinality h, and meet every lower bound req[j].
    F,O = set(F),set(O)
    while True:
        before = (frozenset(F),frozenset(O))
        for b,q in zip(bs,req):
            t = h-len(F)
            if not 0 <= t <= len(O):
                return None
            order = sorted(O,key=lambda d:(-b[d],d))
            sel,unsel = order[:t],order[t:]
            gap = sum(b[d] for d in F)+sum(b[d] for d in sel)-q
            if gap < 0:
                return None
            if not unsel:
                F |= O
                O.clear()
            elif not sel:
                O.clear()
            else:
                newF = {d for d in sel if b[d]-b[unsel[0]] > gap}
                newX = {d for d in unsel if b[sel[-1]]-b[d] > gap}
                F |= newF
                O -= newF | newX
        if before == (frozenset(F),frozenset(O)):
            return F,O

EXPECTED = [0,0,0,0,0,1,1,0,0,2,1,0,0,2,2,0,0,3,4,0,0,4,7,1,0,3,10,3,2,3,12,12,2,3,12,18,6,5,12,25,21,6,10,22,33,24,12,20,35,36,25,21,30,46,42,19,27,40,55,45,25,35,50,63,54,30,44,58,76,64,41,50,71,84,87,60,57,85,104,113,94,91,105,135,147,152,138,144,170,191,200,201,194,205,228,249,254,259,257,263,281]

def main():
    Ps,vs,bs = price_tables()
    lows = list(combinations(range(201,223),4))
    scores = [[sum(b[d] for d in s) for b in bs] for s in lows]
    F0,O0 = set(range(501,551)),set(range(551,618))
    T = [sum(b[d] for d in F0)+top([b[d] for d in O0],44) for b in bs]
    counts = []
    raw = 0
    for m in [0]+list(range(400,501)):
        M = [mid(v,94,m) for v in vs]
        count = 0
        for L in scores:
            req = [p-x-l for p,x,l in zip(Ps,M,L)]
            if any(t<q for t,q in zip(T,req)):
                continue
            if m:
                raw += 1
            if propagate(bs,req,94,F0,O0) is not None:
                count += 1
        if not m:
            assert count == 0
        else:
            counts.append(count)
    assert raw == 22427
    assert counts == EXPECTED and sum(counts) == 5934
    excluded = [m for m,n in zip(range(400,501),counts) if not n]
    assert excluded == [400,401,402,403,404,407,408,411,412,415,416,419,420,424]
    print("H94 no omission excluded; excluded omissions:",excluded)
    print("Surviving (m,low set) pairs:",sum(counts))
    print("All hypothetical partitions have exactly 375 rows.")

if __name__ == "__main__":
    main()
