"""Agent19 independent incidence and block-decoder checks. Python 3, stdlib only."""
from itertools import product
from random import Random

def rows(m):
    # Enumerate subtrees by endpoints / prefix and short-leaf choices.
    # Row positions: center, aggregate short-leaf count, long arm 1..m.
    A = [[0]*(m+2) for _ in range(m+4)]
    for l in range(1,m+1):
        for r in range(l,m+1):
            for i in range(l,r+1):
                A[r-l+1][i+1] += 1
    A[1][1] += 1
    for p in range(m+1):
        for mask in range(4):
            s=1+p+mask.bit_count()
            A[s][0]+=1
            A[s][1]+=mask&1  # incidence of one chosen short leaf
            for i in range(1,p+1):
                A[s][i+1]+=1
    return A

def sums(A,z):
    return [sum(x*y for x,y in zip(row,z)) for row in A]

def initialize(m,f):
    T=f[1]
    L=3*T-f[m+2]
    c=f[2]-2*T+L
    GM=f[m+2]-2*f[m+1]+f[m]
    GM1=T-2*f[m+2]+f[m+1]
    d=-GM1-T
    e=GM+c+d
    u=(e+1)//2
    assert u in (0,1) and 2*u-e in (0,1) and d-u in (0,1)
    a=L-u
    assert c in (0,1) and 0<=a<=2
    return c,a,T-c-a,u

def query_set(m):
    h=(m+1)//2
    blocks=max(0,(h-2)//3)
    q={1,2,m,m+1,m+2}
    for j in range(1,3*blocks+1,3):
        q.update((j+2,j+3,j+4,m-j))
    q.update(range(3*blocks+2,m-3*blocks+2))
    return q,blocks

def block_decode(m,A,f):
    c,a,bt,u=initialize(m,f)
    Q,blocks=query_set(m)
    assert set(f)==Q
    known={m:u}
    for j in range(1,3*blocks+1,3):
        vals=[]
        for s in (j+2,j+3,j+4,m-j):
            r=min(s,m-s+1)
            base=r+(4 if s>(m+1)//2 else 0)
            vals.append(f[s]-4*c-2*a-base*bt
                        -sum((A[s][i+1]-base)*b for i,b in known.items()))
        L1,L2,L3,H=vals
        code=-(H+L1)
        u=code//5
        v=(code-5*u)//3
        w=code-5*u-3*v
        x=L1+u
        y=L2-x+2*u+v
        z=L3-y+3*u+2*v+w
        assert all(t in (0,1) for t in (u,v,w,x,y,z))
        known.update({j:x,j+1:y,j+2:z,m-j:u,m-j-1:v,m-j-2:w})
    unknown=[i for i in range(1,m+1) if i not in known]
    assert len(unknown)<=7
    total=bt-sum(known.values())
    F=[0]*(m+4)
    for s in range(1,m+4):
        if s in f:
            F[s]=f[s]
        else:
            assert len({A[s][i+1] for i in unknown})<=1
            F[s]=A[s][0]*c+A[s][1]*a+sum(A[s][i+1]*b for i,b in known.items())
            if unknown:
                F[s]+=A[s][unknown[0]+1]*total
    # The proof uses the reciprocal inverse; here independently enumerate
    # at most 2^7 possible central bit strings and confirm a unique completion.
    ans=[]
    for bits in product((0,1),repeat=len(unknown)):
        if sum(bits)!=total:continue
        d=dict(known)
        d.update(zip(unknown,bits))
        z=[c,a]+[d[i] for i in range(1,m+1)]
        if sums(A,z)==F:
            ans.append(z)
    assert len(ans)==1
    return ans[0]

def inverse_collision(m,coeffs):
    # Use P=UF-x^(m+2)F(1/x), independently evaluate its recovered B.
    p=[0]*(m+4)
    for s,z in coeffs.items():
        p[s-2]+=z
        p[s-1]+=z
        p[s]-=z
        p[m+2-s]-=z
    b=[]
    for i,z in enumerate(p):
        b.append(z-(2*b[i-1] if i>=1 else 0)-(b[i-2] if i>=2 else 0))
    assert b[0]==0 and all(t==0 for t in b[m+1:])
    assert sum(b)==0 and all(abs(t)<=1 for t in b)
    return [0,0]+b[1:m+1]

def lower_checks(m,A):
    N=m+2
    tests=0
    k=m//2
    for s in range(3,k): # adaptive lower, all parities
        coeffs={s:1,N-s-1:1}
        z=inverse_collision(m,coeffs)
        assert sums(A,z)==[coeffs.get(t,0) for t in range(m+4)]
        tests+=1
    if m%2: return tests
    for s in range(3,k+1,3):
        if s+2>k: break
        low=[s,s+1,s+2]
        high=[N-t for t in low]
        witnesses=[]
        for i in (0,1):
            witnesses.append({low[i]:1,low[i+1]:1})
            witnesses.append({low[i]:1,high[i+1]:1})
        for i in range(3):
            witnesses.append({low[i]:1,high[i]:-1})
        witnesses.append({low[2]:1,high[0]:1,high[1]:2})
        witnesses.append({high[0]:1,high[1]:2,high[2]:1})
        for f in witnesses:
            z=inverse_collision(m,f)
            assert sums(A,z)==[f.get(t,0) for t in range(m+4)]
            tests+=1
        from itertools import combinations
        assert all(any(set(w)<=set(q) for w in witnesses)
                   for q in combinations(low+high,3))
    return tests

def main():
    rng=Random(19)
    exhaustive=seeded=lower=0
    for m in range(3,13):
        A=rows(m)
        Q,_=query_set(m)
        for c in (0,1):
            for a in range(3):
                for b in product((0,1),repeat=m):
                    z=[c,a,*b]
                    F=sums(A,z)
                    assert block_decode(m,A,{s:F[s] for s in Q})==z
                    exhaustive+=1
    for m in (13,14,15,16,17,18,19,20,25,30,31,40,61,100,101,200):
        A=rows(m)
        Q,_=query_set(m)
        for _ in range(20):
            z=[rng.randrange(2),rng.randrange(3),*[rng.randrange(2) for _ in range(m)]]
            F=sums(A,z)
            assert block_decode(m,A,{s:F[s] for s in Q})==z
            seeded+=1
    for m in range(3,81):
        lower+=lower_checks(m,rows(m))
    print("PASS",exhaustive,"exhaustive",seeded,"seeded",lower,"collision witnesses")

if __name__=="__main__":main()
