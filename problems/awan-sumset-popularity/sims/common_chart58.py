"""Exact finite diagnostics for Agent 58's common-chart lemma.
The unbounded proofs are in im-results/common-chart-smooth-planes-agent58.md.
"""
from itertools import product

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def neg(a):
    return tuple(-x for x in a)

def det(a,b):
    return a[0]*b[1]-a[1]*b[0]

def table():
    p,q,r=(1,0),(0,1),(1,1)
    count=0
    for ap,am,bm,bp in product(range(1,8),repeat=4):
        a,b=(ap,-am),(-bm,bp)
        ar,br=dot(a,r),dot(b,r)
        if ar==0 or br==0:
            continue
        def join(s):
            vs=((0,0),s,r)
            m=add(max(vs,key=lambda v:dot(a,v)),max(vs,key=lambda v:dot(b,v)))
            return add(m,neg(r))
        j1,j2=join(p),join(q)
        if ar>0 and br<0:
            assert {j1,j2}=={q,neg(q)}
            assert abs(a[1])<abs(a[0]) and abs(b[1])<abs(b[0])
        elif ar<0 and br>0:
            assert {j1,j2}=={p,neg(p)}
        else:
            assert abs(a[1])<abs(a[0]) or abs(b[1])<abs(b[0])
        count+=1
    return count

def frontier():
    total=0
    # Root at index 0. d at the edge entering vertex i is j_i-1.
    # An active edge implies two joins at both endpoints.
    for t in range(2,10):
        for split in range(t+1):
            count=0
            for tail in product(((1,0),(0,1),(1,1)),repeat=t-1):
                bits=((1,1),)+tail
                edges=tuple(sum(b)-1 for b in tail)
                if any(d and sum(bits[i])!=2 for i,d in enumerate(edges)):
                    continue
                assert all(a>=b for a,b in zip(edges,edges[1:]))
                # Two shortest chains read outward from the central edge.
                chains=(bits[:split][::-1],bits[split:])
                if any(a[j]<b[j] for c in chains for a,b in zip(c,c[1:]) for j in (0,1)):
                    continue
                count+=1
            assert count<=4*t,(t,split,count)
            total+=count
    return total

def common_charts():
    parents=[((1,0),(0,1))]
    for _ in range(8):
        parents=[z for p,q in parents for z in ((add(p,q),q),(p,add(p,q)))]
    count=0
    for p,q in parents:
        d=det(p,q)
        assert abs(d)==1
        for e in ((1,0),(0,1)):
            x=((q[1]*e[0]-p[1]*e[1])//d,(-q[0]*e[0]+p[0]*e[1])//d)
            assert (dot(p,x),dot(q,x))==e
            for coeff in ((1,-1,0,0,0),(1,1,-1,-1,0)):
                rows=[(c*x[0],c*x[1]) for c in coeff]
                assert tuple(map(sum,zip(*rows)))==(0,0)
                for anchor in range(len(rows)):
                    free=[row for i,row in enumerate(rows) if i!=anchor]
                    assert tuple(-v for v in map(sum,zip(*free)))==rows[anchor]
                    assert all(abs(v)<=1 for row in free for v in (dot(p,row),dot(q,row)))
                    count+=1
    return count

def exponents():
    # High V base U^(n-1)V^(n-3)L^p; low V paired base h^6 U^(n-7)V^(n-3).
    count=0
    for n in range(5,32,2):
        p=4
        assert n-1-p>=0 and (n-1-p)+(n-3+p)==2*n-4
        if n>=7:
            assert n-1-6>=0 and (n-1-6)+(n-3+6)==2*n-4
            assert n-7>=0 and 6+n-7+n-3==2*n-4
        for alpha in range(11):
            for beta in range(alpha+1):
                assert -(n-4)*alpha-(n+1)*beta<=0
                assert -(n-5)*alpha-(n+6)*beta<=0
                count+=1
    return count

if __name__=="__main__":
    print("exact sign configurations:",table())
    print("valid rooted path mask/chain splits:",frontier())
    print("common chart transfer/anchor checks:",common_charts())
    print("scale exponent checks:",exponents())
    print("PASS")
