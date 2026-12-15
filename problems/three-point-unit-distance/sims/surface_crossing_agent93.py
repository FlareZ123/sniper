"""Exact finite checks for the surface-crossing degree budget.

These test algebraic steps; they do not prove the surface topology or the
asymptotic incidence theorem.
"""
from fractions import Fraction as Q
from itertools import product, combinations

def check_vertex_sampling():
    # Good drawing: distinct endpoint pairs and four distinct endpoints
    edges = [(0, 1), (2, 3), (0, 2), (1, 4)]
    crossings = [(0, 1), (2, 3)]
    p = Q(2, 5)
    ev = ee = ex = Q(0)
    for bits in product((0, 1), repeat=5):
        prob = p ** sum(bits) * (1-p) ** (5-sum(bits))
        active = [bits[u] and bits[v] for u,v in edges]
        ev += prob * sum(bits)
        ee += prob * sum(active)
        ex += prob * sum(active[i] and active[j] for i,j in crossings)
    assert (ev, ee, ex) == (5*p, len(edges)*p*p, len(crossings)*p**4)

def check_parallel_sampling():
    # Outcome 0 = no retained edge, positive = one of t edges.
    mu = 4
    ts = (1, 2, 4)
    prob_sum = Q(0)
    expected_edges = Q(0)
    expected_crossings = Q(0)
    cross = [(0, 1, 1, 2), (1, 2, 2, 4), (0, 1, 2, 3)]
    for outcome in product(*(range(t+1) for t in ts)):
        prob = Q(1)
        for t, o in zip(ts, outcome):
            prob *= Q(1,mu) if o else Q(mu-t,mu)
        prob_sum += prob
        expected_edges += prob * sum(x>0 for x in outcome)
        expected_crossings += prob * sum(outcome[i]==a and outcome[j]==b
                                         for i,a,j,b in cross)
    assert prob_sum == 1
    assert expected_edges == Q(sum(ts),mu)
    assert expected_crossings == Q(len(cross),mu*mu)

def check_circle_poles():
    # Circle radius 3/5 in z=0 with two distinct unit poles +/-4/5.
    r,h = Q(3,5),Q(4,5)
    assert r*r+h*h==1
    circle=[(r,0,0),(-r,0,0),(0,r,0),(0,-r,0)]
    poles=[(0,0,h),(0,0,-h)]
    dist2=lambda a,b: sum((x-y)**2 for x,y in zip(a,b))
    assert all(dist2(a,b)==1 for a in circle for b in poles)
    # Differences of equal-distance equations force x=y=0.
    for x,y,z in product((Q(-4,5),Q(0),Q(4,5)), repeat=3):
        q=(x,y,z)
        if all(dist2(q,a)==1 for a in circle):
            assert q in poles

def check_degree_arithmetic():
    # At D=n^a, both terms at the crossover a=1/4 equal n^(3/2).
    a=Q(1,4)
    assert Q(4,3)+Q(2,3)*a==Q(3,2)
    assert 1+2*a==Q(3,2)
    best=Q(295,197)
    assert (best-Q(4,3))*Q(3,2)==Q(97,394)
    assert (best-1)/2==Q(49,197)
    for d in range(1,101):
        for n in (d*d,d*d+1,2*d*d):
            assert d**4<=d*d*n
            # genus-square-root term: sqrt(d^3*d*n^2)=d^2*n
            assert (d*d*n)**2==d**3*d*n*n
            # leading crossing term cubed: (d^(2/3) n^(4/3))^3
            assert d*(n*n)*(d*n*n)==d*d*n**4

if __name__=="__main__":
    check_vertex_sampling()
    check_parallel_sampling()
    check_circle_poles()
    check_degree_arithmetic()
    print("PASS: exact vertex/parallel thinning, unit poles, degree budget")
