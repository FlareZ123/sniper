#!/usr/bin/env python3
"""Finite diagnostics for the class-six +7 orbit-module argument.
All operations are over F_3. This does not enumerate 3-groups or certify
coefficient/centralizer arguments, which are analytic in the manuscript.
"""
from itertools import product, combinations

P = 3
D = 9
ZERO = (0,) * D
E = [tuple(int(i == j) for j in range(D)) for i in range(D)]


def add(a, b):
    return tuple((x + y) % P for x, y in zip(a, b))


def scale(c, a):
    return tuple(c*x % P for x in a)


def rref(rows, width=D):
    rows = [list(v) for v in rows if any(v)]
    i = 0
    for col in range(width):
        pivot = next((j for j in range(i, len(rows)) if rows[j][col]), None)
        if pivot is None:
            continue
        rows[i], rows[pivot] = rows[pivot], rows[i]
        c = pow(rows[i][col], -1, P)
        rows[i] = [c*x % P for x in rows[i]]
        for j in range(len(rows)):
            if j != i and rows[j][col]:
                c = rows[j][col]
                rows[j] = [(x-c*y) % P for x, y in zip(rows[j], rows[i])]
        i += 1
    return tuple(tuple(v) for v in rows[:i])


def rank(rows, width=D):
    return len(rref(rows, width))


def contains(B, v):
    v = list(v)
    for row in B:
        i = next(i for i, x in enumerate(row) if x)
        c = v[i]
        if c:
            v = [(x-c*y) % P for x, y in zip(v, row)]
    return not any(v)


def span(B, V):
    return rref(tuple(B) + tuple(V))


def act(g, v):
    w = [0]*D
    for i, j in enumerate(g):
        w[j] = v[i]
    return tuple(w)


def diff(g, v):
    return add(act(g, v), scale(-1, v))


def compose(g, h):
    return tuple(g[h[i]] for i in range(D))


def perm(b, s=0):
    # First rotate each block by b_i, then cyclically shift blocks.
    return tuple(3*((i+s) % 3) + ((j+b[i]) % 3)
                 for i in range(3) for j in range(3))


def filtration(gens):
    out = [rref(E)]
    while out[-1]:
        out.append(rref(diff(g,v) for g in gens for v in out[-1]))
    return out


def vcomb(cs, vs):
    v = ZERO
    for c, w in zip(cs, vs):
        v = add(v, scale(c,w))
    return v


T = perm((0,0,0), 1)
B27 = [b for b in product(range(3), repeat=3) if sum(b)%3 == 0]
B81 = list(product(range(3), repeat=3))
Q27 = [perm(b,s) for b in B27 for s in range(3)]
Q81 = [perm(b,s) for b in B81 for s in range(3)]
G27 = [T, perm((1,2,0)), perm((0,1,2))]
G81 = [T] + [perm(tuple(int(i==j) for i in range(3))) for j in range(3)]
e = [E[3*i] for i in range(3)]
x = [diff(G81[i+1],e[i]) for i in range(3)]
y = [diff(G81[i+1],x[i]) for i in range(3)]
R = rref(x+y)
Y = rref(y)
Xnorm = vcomb((1,1,1),x)
Yaug = rref([add(y[0],scale(-1,y[1])),add(y[1],scale(-1,y[2]))])
F27 = filtration(G27)
F81 = filtration(G81)
assert [len(f) for f in F27] == [9,8,7,5,4,2,1,0]
assert [len(f) for f in F81] == [9,8,7,6,5,4,3,2,1,0]
J81 = span(Y,[Xnorm])
assert F81[5] == J81 == F27[4]
assert F27[5] == Yaug
print('augmentation filtrations PASS', [len(f) for f in F27], [len(f) for f in F81])

# Any central diagonal of rank <=2 on a class-six quotient of Q27
# requires J subset R, dim J=4, and Yaug subset J. Enumerate exactly
# the 2-spaces of R/Yaug to verify the analytic exclusion independently.
qrep = x+[y[0]]
qvec = [vcomb(c,qrep) for c in product(range(3),repeat=4)]
js = set()
for a,b in combinations(qvec[1:],2):
    j = span(Yaug,[a,b])
    if len(j) == 4:
        js.add(j)
assert len(js) == 130
invariant = [j for j in js if all(contains(j,act(g,v)) for g in G27 for v in j)]
assert len(invariant) == 1 and invariant[0] == F27[4]
print('Q27 exceptional kernels PASS',len(js),'candidate 4-spaces;',len(invariant),'invariant; all kill I^4')

# In the full-wreath class-six quotient W = V/J81, find all images
# whose product of Q-conjugacy index and module orbit size is <=9.
allowed=[]
for b in Q81:
    c = [u for u in Q81 if compose(u,b)==compose(b,u)]
    im = span(J81,[diff(b,v) for v in E])
    r = len(im)-len(J81)
    if (len(Q81)//len(c))*3**r <= 9:
        allowed.append((b,c,im,r))
assert len(allowed) == 9
reps=e+x[:2]
assert rank(list(J81)+reps)==9
wv=[vcomb(c,reps) for c in product(range(3),repeat=5)]
assert len(wv)==243
fiber_sizes=[]
for b,c,im,r in allowed:
    if r==0:
        continue
    assert (len(Q81)//len(c))*3**r==9
    # For a medium g in the b-fiber, ga can be medium only if
    # (u-1)a lies in im(b-1) for every u in C_Q(b).
    good=sum(all(contains(im,diff(u,a)) for u in c) for a in wv)
    assert good==27
    fiber_sizes.append((r,good))
assert sorted(fiber_sizes)==[(1,27)]*6+[(2,27)]*2
print('Q81 exact allowed images/fibers PASS',len(allowed),sorted(fiber_sizes))

# All alternating forms invariant under G81 kill the X-layer of W.
# Construct the equations for invariance, and check that every desired
# radical equation is in their row span. This avoids assuming a form.
coords={}
for cs,v in zip(product(range(3),repeat=5),wv):
    coords[v]=cs
# Canonical quotient reduction for vectors in V.
def rem(B,v):
    v=list(v)
    for row in B:
        i=next(i for i,a in enumerate(row) if a)
        c=v[i]
        v=[(a-c*b)%P for a,b in zip(v,row)]
    return tuple(v)
coords={rem(J81,v):cs for v,cs in coords.items()}
assert len(coords)==243
pairs=list(combinations(range(5),2))
def alt(a,b):
    return tuple((a[i]*b[j]-a[j]*b[i])%P for i,j in pairs)
unit=[tuple(int(i==j) for j in range(5)) for i in range(5)]
rows=[]
for g in G81:
    images=[coords[rem(J81,act(g,v))] for v in reps]
    for i,j in pairs:
        rows.append(add(alt(images[i],images[j]),scale(-1,alt(unit[i],unit[j]))))
forms=rref(rows,10)
assert all(contains(forms,alt(unit[i],unit[j])) for i in (3,4) for j in range(5))
print('Q81 invariant radical PASS, alternating-form parameter dimension',10-len(forms))

# Regular C3^2 model: every nonidentity directional image contains I^3.
def regular(a,b):
    return tuple(3*((i+a)%3)+(j+b)%3 for i in range(3) for j in range(3))
f=filtration([regular(1,0),regular(0,1)])
assert [len(v) for v in f]==[9,8,6,3,1,0]
for a,b in product(range(3),repeat=2):
    if a or b:
        im=rref(diff(regular(a,b),v) for v in E)
        assert len(im)==6 and all(contains(im,v) for v in f[3])
print('normal C3^2 directional depth PASS')
print('ALL FINITE MODULE DIAGNOSTICS PASS')

# Class-five quotients: the Q27 socle and dual orbits, and the Q81
# forced four-dimensional module. No assertion about extensions of Q.
Xaug = rref([add(x[0],scale(-1,x[1])),add(x[1],scale(-1,x[2]))])
for Q, gens, J, reps, depth in [
    (Q27,G27,F27[4],e+x[:2],F27[3]),
    (Q81,G81,F81[4],e+x[:1],F81[3]),
]:
    d=len(reps)
    assert rank(list(J)+reps)==9
    assert J == span(Y, [Xnorm] if d==5 else Xaug)
    wv=[vcomb(c,reps) for c in product(range(3),repeat=d)]
    coords={rem(J,v):cs for v,cs in zip(wv,product(range(3),repeat=d))}
    fixes=[v for v in wv if all(contains(J,diff(g,v)) for g in gens)]
    fixed=rref(list(J)+fixes)
    assert len(fixed)-len(J)==1
    assert span(J,depth)==fixed if d==5 else span(J,x)==fixed
    f=next(v for v in fixed if not contains(J,v))
    assert contains(span(J,depth),f)
    mats=[[coords[rem(J,act(g,v))] for v in reps] for g in Q]
    localpairs=list(combinations(range(d),2))
    def wedge(a,b):
        return tuple((a[i]*b[j]-a[j]*b[i])%3 for i,j in localpairs)
    u=[tuple(int(i==j) for j in range(d)) for i in range(d)]
    rows=[]
    for mat in mats:
        for i,j in localpairs:
            rows.append(add(wedge(mat[i],mat[j]),scale(-1,wedge(u[i],u[j]))))
    forms=rref(rows,len(localpairs))
    assert all(contains(forms,wedge(u[i],u[j])) for i in range(3,d) for j in range(d))
    fc=coords[rem(J,f)]
    dot=lambda a,b:sum(c*t for c,t in zip(a,b))%3
    ls=[l for l in product(range(3),repeat=d) if dot(l,fc)!=0]
    orbits=[len({tuple(dot(l,v) for v in mat) for mat in mats}) for l in ls]
    assert min(orbits)>=27
    if d==5:
        allowed=[]
        for b in Q:
            C=[g for g in Q if compose(g,b)==compose(b,g)]
            im=span(J,[diff(b,v) for v in E])
            r=len(im)-len(J)
            if len(Q)//len(C)*3**r<=9:
                allowed.append(r)
                if r:
                    assert r==2 and len(C)==27
                    assert sum(all(contains(im,diff(g,v)) for g in C) for v in wv)==27
        assert sorted(allowed)==[0,2,2]
    else:
        # Every nonzero base translation hits the fixed radical line.
        for b in B81:
            if any(b):
                assert span(J,[diff(perm(b),v) for v in E])==fixed
    print('class-five Q%d quotient PASS: dimension %d, dual tests %d, min orbit %d' % (len(Q),d,len(ls),min(orbits)))
