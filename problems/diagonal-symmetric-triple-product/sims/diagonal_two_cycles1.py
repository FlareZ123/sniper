"""Constructive all-order two-cycle and stable membership algorithm.
Input permutations use point labels 2*i+e. No third-party dependencies.
Every returned witness is checked by literal permutation multiplication.
"""
from collections import Counter
from itertools import permutations
from random import Random


def cycles(p):
    seen=set(); cs=[]
    for i in range(len(p)):
        if i not in seen:
            j=i; c=[]
            while j not in seen:
                c.append(j); seen.add(j); j=p[j]
            assert j==i
            cs.append(c)
    return cs


def types(p):
    cs=cycles(p); ix=[-1]*len(p)
    for k,c in enumerate(cs):
        for i in c:ix[i]=k
    return cs,[(ix[i],ix[i+1]) for i in range(0,len(p),2)]


def diag(g): return [2*i+e for i in g for e in range(2)]
def mul(p,q): return [p[j] for j in q]
def crossing(p): return sum((i^j)&1 for i,j in enumerate(p))//2

def improving(ts):
    for i,(a,b) in enumerate(ts):
        for j,(c,d) in enumerate(ts[:i]):
            if a!=c and b!=d and {a,c}!={b,d}:return i,j
    return None


def two_cycles(x):
    m=len(x)//2; p=list(x); h=list(range(m)); count=0
    assert len(cycles(p))%2==0 and m>=1
    def swap(i,j):
        nonlocal count
        p[2*i],p[2*j]=p[2*j],p[2*i]
        p[2*i+1],p[2*j+1]=p[2*j+1],p[2*i+1]
        h[i],h[j]=h[j],h[i];count+=1
    while True:
        cs,ts=types(p); c=len(cs)
        if c==2:break
        assert c>=4
        pair=improving(ts)
        if pair is None:
            nonloops=[(i,a,b) for i,(a,b) in enumerate(ts) if a!=b]
            if not nonloops:
                i=0;j=next(j for j,t in enumerate(ts) if t!=ts[i])
            else:
                # With >=4 cycles and no direct improvement, the nonloops
                # are a star with at least three distinct leaves.
                firsts={a for _,a,b in nonloops};seconds={b for _,a,b in nonloops}
                assert len(firsts)==1 or len(seconds)==1
                i=nonloops[0][0];j=next(j for j,a,b in nonloops if (a,b)!=ts[i])
            swap(i,j)
            cs2,ts2=types(p)
            assert len(cs2)==c
            pair=improving(ts2);assert pair is not None
        swap(*pair)
        assert len(cycles(p))==c-2
    assert mul(x,diag(h))==p
    assert count<=len(cycles(x))-2
    return p,h,count


def stable_two_cycles(x):
    """For crossing count !=1 and even x, return actual padded witness.
    Output (ambient m', g, paired product d_g (x + id), swaps).
    """
    m=len(x)//2; r=crossing(x); assert r!=1
    p,h,count=two_cycles(x)
    def swap(i,j):
        nonlocal count
        p[2*i],p[2*j]=p[2*j],p[2*i]
        p[2*i+1],p[2*j+1]=p[2*j+1],p[2*i+1]
        h[i],h[j]=h[j],h[i];count+=1
    def data():
        cs,ts=types(p);assert len(cs)==2
        full=[[i for i,t in enumerate(ts) if t==(j,j)] for j in range(2)]
        return cs,ts,full
    cs,ts,full=data()
    if len(full[0])!=len(full[1]) and not all(full):
        b=0 if not full[0] else 1;a=1-b
        assert r>=2 and full[a]
        # If transversal cycle B is pure, split the mixed A at two
        # different runs of the opposite layer. Merge B into one arc.
        if len({i%2 for i in cs[b]})==1:
            e=cs[b][0]%2; f=1-e; c=cs[a]
            start=next(i for i,v in enumerate(c) if v%2==e)
            c=c[start:]+c[:start]; runs={};k=0
            for v in c:
                if v%2==e:k+=1
                else:runs[v//2]=k
            split=[i for i,t in enumerate(ts) if t[0]!=t[1]]
            u,v=next((u,v) for u in full[a] for v in split if runs[u]!=runs[v])
            swap(u,v);cs,ts,full=data()
        if len(full[0])!=len(full[1]) and not all(full):
            b=0 if not full[0] else 1
            i=next(v//2 for v in cs[b] if v%2==0)
            j=next(v//2 for v in cs[b] if v%2==1)
            assert i!=j
            swap(i,j);cs,ts,full=data()
    assert all(full) or len(full[0])==len(full[1])==0
    assert mul(x,diag(h))==p
    d=abs(len(full[0])-len(full[1]));M=m+d
    a=list(range(M));h+=list(range(m,M));p+=list(range(2*m,2*M))
    if d:
        b=0 if len(full[0])<len(full[1]) else 1;j=full[b][0]
        for u,v in zip([j]+list(range(m,M)),list(range(m,M))+[j]):a[u]=v
    q=mul(diag(a),p);g=mul(h,a)
    # Conjugate q by d_h to obtain d_g times the padded original.
    xx=list(x)+list(range(2*m,2*M));out=mul(diag(g),xx)
    assert sorted(map(len,cycles(out)))==[M,M]
    assert sorted(map(len,cycles(q)))==[M,M]
    assert d==0 or M<=2*m-2
    return M,g,out,count


def check():
    tested=0;pad=Counter();mx=0;twos=0
    for m in range(1,5):
        for x in permutations(range(2*m)):
            if len(cycles(x))%2:continue
            p,h,c=two_cycles(x);assert len(cycles(p))==2;twos+=1
            if crossing(x)==1:continue
            M,g,out,c=stable_two_cycles(x);pad[m,M-m]+=1;tested+=1;mx=max(mx,c)
    rng=Random(67381)
    for m in list(range(5,31))+[50,100,200]:
        for _ in range(100):
            x=list(range(2*m));rng.shuffle(x)
            if len(cycles(x))%2:x[0],x[1]=x[1],x[0]
            p,h,c=two_cycles(x);twos+=1
            if crossing(x)==1:continue
            M,g,out,c=stable_two_cycles(x);pad[m,M-m]+=1;tested+=1;mx=max(mx,c)
    print('two-cycle constructions',twos,'stable paired two-cycle constructions',tested,'max swaps',mx)
    for m in range(1,5):print('m',m,'padding histogram',sorted((d,n) for (a,d),n in pad.items() if a==m))
    print('max padding in random tests',max(d for (m,d),n in pad.items() if m>=5))

if __name__=='__main__':check()
