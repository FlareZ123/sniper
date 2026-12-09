"""Exact rational certificate for the eight-neuron directional-thickening example.
No external dependencies. All closed polytope intersections are enumerated by
triples of independent active affine inequalities; even lower dimensional ones.
"""
from fractions import Fraction as F
from itertools import combinations

def v(*x): return tuple(map(F,x))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def scale(a,t): return tuple(x*t for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b): return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def det(a,b,c): return dot(a,cross(b,c))
def neg(a): return scale(a,-1)
def avg(*points): return scale(tuple(map(sum,zip(*points))), F(1,len(points)))
def solve3(rows,rhs):
    a,b,c=rows; d=det(a,b,c)
    if not d:return None
    return scale(add(add(scale(cross(b,c),rhs[0]),scale(cross(c,a),rhs[1])),scale(cross(a,b),rhs[2])),1/d)

def eq(a,b):return [(a,b),(neg(a),-b)]
def unit(i):return tuple(F(j==i) for j in range(3))
def box(lo,hi):return [(unit(i),F(hi[i])) for i in range(3)]+[(neg(unit(i)),-F(lo[i])) for i in range(3)]
def simplex(points):
    # Affine weights obtained from independent rows of displacement matrix.
    p=points[0]; cols=[sub(q,p) for q in points[1:]]; n=len(cols)
    assert 1<=n<=3
    for I in combinations(range(3),n):
        A=[[c[i] for c in cols]+[F(i==j) for j in I] for i in I]
        ok=True
        for j in range(n):
            pivot=next((k for k in range(j,n) if A[k][j]),None)
            if pivot is None:ok=False;break
            A[j],A[pivot]=A[pivot],A[j]; A[j]=[x/A[j][j] for x in A[j]]
            for k in range(n):
                if k!=j:A[k]=[x-A[k][j]*y for x,y in zip(A[k],A[j])]
        if ok:break
    else:raise AssertionError('dependent simplex')
    weights=[tuple(A[j][n+I.index(i)] if i in I else F(0) for i in range(3)) for j in range(n)]
    # weights w_j(x)=weights[j] dot (x-p), nonnegative, sum <=1.
    out=[(neg(a),-dot(a,p)) for a in weights]
    total=tuple(map(sum,zip(*weights)));out.append((total,1+dot(total,p)))
    for i in range(3):
        if i not in I:
            a=sub(unit(i),tuple(sum(cols[j][i]*weights[j][k] for j in range(n)) for k in range(3)))
            out.extend(eq(a,dot(a,p)))
    return out

def inside(x,H):return all(dot(a,x)<=b for a,b in H)
def vertices(H):
    V=set()
    for T in combinations(H,3):
        x=solve3([a for a,b in T],[b for a,b in T])
        if x is not None and inside(x,H):V.add(x)
    return V
def segment_interval(p,q,H):
    l,u=F(0),F(1);d=sub(q,p)
    for a,b in H:
        m=dot(a,d); c=b-dot(a,p)
        if m>0:u=min(u,c/m)
        elif m<0:l=max(l,c/m)
        elif c<0:return None
    return (l,u) if l<=u else None
def covers(segment,others):
    intervals=sorted(t for H in others if (t:=segment_interval(*segment,H)) is not None)
    end=F(0)
    for l,u in intervals:
        assert l<=end,(l,end)
        end=max(end,u)
    assert end==1

p=v(0,0,0);u=v(1,0,0);r=v(0,0,-1);q=v(3,'5/2',0);s=avg(r,q);w=v(3,'3/2','-1/10')
segments={'a':(r,p),'c':(r,q),'e':(v(1,1,0),v(5,5,0))}
H={i:simplex(P) for i,P in segments.items()}
H.update(b=box(v(0,0,0),v(2,2,0)),d=box(v(2,2,0),v(4,4,0)),f=box(v(4,4,0),v(6,6,0)),k=simplex((p,u,r,s)),h=simplex((s,q,w)))
witnesses={'':v(20,20,20),'b':v(0,1,0),'d':v('5/2','7/2',0),'f':v('9/2','11/2',0),'k':avg(p,u,r,s),'h':avg(s,q,w),'bk':avg(p,u),'ak':avg(r,p),'ck':avg(r,s),'ch':avg(s,q),'be':v('3/2','3/2',0),'de':v(3,3,0),'ef':v(5,5,0),'ack':r,'abk':p,'ckh':s,'cdh':q,'bde':v(2,2,0),'def':v(4,4,0)}
C={frozenset(s) for s in witnesses}

def certify(H):
    for word,x in witnesses.items():assert frozenset(i for i in H if inside(x,H[i]))==frozenset(word),(word,x)
    counts=[0]*4
    for n in range(1,5):
        for T in combinations(sorted(H),n):
            S=frozenset(T);V=vertices(sum((H[i] for i in T),[]))
            assert bool(V)==any(S<=word for word in C),(T,V)
            counts[n-1]+=bool(V)
            if V and n==2 and S not in C:
                ext=[word for word in C if S<word];assert len(ext)==1
                j=next(iter(ext[0]-S));assert all(inside(x,H[j]) for x in V),(T,j)
    for i,segment in segments.items():covers(segment,[H[j] for j in H if i!=j])
    return counts

print('original intersections by size:',certify(H))
H2=dict(H);H2['b']=box(v(0,0,'-1/100'),v(2,2,'1/100'))
print('directionally thickened intersections by size:',certify(H2))
# Projection closure, impossible absorber choice, and actual refined seed.
M=set(segments);S={'a','c'}
while True:
    old=S.copy()
    for word in C:
        if word&S&M:S|=word
    for T in combinations(S,2):
        T=frozenset(T)
        if T not in C:
            for word in C:
                if T<word:S|=word
    if S==old:break
assert S==set(H)
assert frozenset('ak') in C and frozenset('ab') not in C
for hole in ('bd','df'):
    pair=frozenset(hole);assert pair not in C
    assert frozenset(hole+'e') in C
    assert any('e' in word and not word&pair for word in C)
print('PASS: 19 labels, all 162 nonempty-subset candidates of sizes 1..4 per realization, full projection closure and unavoidable scalar-radius cycle')
