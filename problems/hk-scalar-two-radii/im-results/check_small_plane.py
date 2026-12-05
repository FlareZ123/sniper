from fractions import Fraction as Q

def verify(w, D, numerators, q):
    p = tuple(tuple(Q(x,D) for x in z) for z in numerators)
    initial = p
    radii = tuple(Q(8,15) if i in (0,2) else Q(13,50) for i in range(len(w)))
    trace = []
    low = [None,None]; high = [Q(0),Q(0)]
    comparisons = 0
    for _ in range(q):
        assert p not in trace
        trace.append(p)
        nxt = []
        for i,u in enumerate(p):
            c = int(i in (0,2))
            den = 0; num = [Q(0),Q(0)]
            for j,v in enumerate(p):
                for s in (1,-1):
                    ds = sum((x-s*y)**2 for x,y in zip(u,v))
                    comparisons += 1
                    assert ds != radii[i]**2
                    if ds < radii[i]**2:
                        den += w[j]
                        for k in range(2): num[k] += s*w[j]*v[k]
                        high[c] = max(high[c],ds)
                    else:
                        low[c] = ds if low[c] is None else min(low[c],ds)
            assert den > 0
            nxt.append(tuple(x/den for x in num))
        p = tuple(nxt)
    assert p == initial
    assert all(t[3:] == initial[3:] for t in trace)
    print('PASS:',2*sum(w),'agents, least period',q,',',comparisons,'strict comparisons')
    return trace,high,low

def det(u,v,w):
    return (v[0]-u[0])*(w[1]-u[1])-(v[1]-u[1])*(w[0]-u[0])

s,h,l = verify((2,3,1,3),633245618420315874332161,
    [(160282913231749021914573,0),(320565826463498043829146,0),
     (360610234085608087885386,0),(633245618420315874332161,0)],14)
assert all(y == 0 for t in s for x,y in t)
assert h[0] < Q(254,1000)**2 < Q(13,50)**2 < Q(273,1000)**2 < l[0]
assert h[1] < Q(530,1000)**2 < Q(8,15)**2 < Q(538,1000)**2 < l[1]
p,h,l = verify((28,42,14,42,1),25842606413195452649444448006520,
    [(6545814246228080464456583584468,3234402366953256581897314896),
     (13091628492456160928913167168936,6468804733906513163794629792),
     (14720719067813538606692598191584,2954971960112880623892533568),
     (25842606413195452649444448006520,0),
     (26488671573525338965680559206683,7752781923958635794833334401956)],14)
assert h[0] < Q(65,1000) < Q(13,50)**2 < Q(75,1000) < l[0]
assert h[1] < Q(282,1000) < Q(8,15)**2 < Q(2845,10000) < l[1]
assert Q(12,100000) < det(*(t[2] for t in p[:3])) < Q(13,100000)
print('PASS: h visits three noncollinear points; signed area determinant strictly positive')
