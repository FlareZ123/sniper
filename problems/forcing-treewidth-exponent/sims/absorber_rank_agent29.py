"""Exact GF(2) obstruction and URM sharpness diagnostics."""
from itertools import combinations, permutations
from random import Random

def rank(cols):
    piv = {}
    for x in cols:
        while x:
            j = x.bit_length() - 1
            if j in piv: x ^= piv[j]
            else:
                piv[j] = x
                break
    return len(piv)

def reduce_mod(x, piv):
    for j in sorted(piv, reverse=True):
        if x >> j & 1: x ^= piv[j]
    return x

def witness(internal, ports, q, k, s):
    """Return q port indices with rank deficiency > s if bound exceeded."""
    a = len(internal)
    piv = {}
    for x in internal:
        y = reduce_mod(x,piv)
        if y: piv[y.bit_length()-1] = y
    delta = a-len(piv)
    if delta>s: return list(range(q))
    t=s-delta
    need=q-t-2
    assert need>=0
    I=[]
    for i,x in enumerate(ports):
        if len(I)==need: break
        y=reduce_mod(x,piv)
        if y:
            piv[y.bit_length()-1]=y
            I.append(i)
    if len(I)<need: return list(range(q))
    groups={}
    for i,x in enumerate(ports):
        if i not in I: groups.setdefault(reduce_mod(x,piv), []).append(i)
    zero=groups.get(0,[])
    if len(zero)>=t+2: return I+zero[:t+2]
    for v,inds in groups.items():
        if v and len(inds)+len(zero)>=t+2: return I+(zero+inds)[:t+2]
    return None

def has_urm2(cols):
    """Literal size-two unique matching on any two selected rows and columns."""
    for x,y in combinations(cols,2):
        z=x|y
        bits=[i for i in range(z.bit_length()) if z>>i&1]
        for i,j in combinations(bits,2):
            m1=(x>>i&1)*(y>>j&1)
            m2=(x>>j&1)*(y>>i&1)
            if m1+m2==1:return True
    return False

def unique_square(cols):
    n=len(cols)
    return sum(all(cols[i]>>p[i]&1 for i in range(n)) for p in permutations(range(n)))==1

def main():
    exact=0
    for q in range(2,8):
        ports=[1<<i for i in range(q)]+[(1<<q)-1]
        for C in combinations(ports,q):
            assert unique_square(C)
            exact+=1
    tight=0
    for k,s in [(0,0),(1,0),(2,0),(3,0),(0,1),(1,1),(0,2)]:
        q=s+2; d=k+s+2
        ports=[v for v in range(1,1<<d) for _ in range(s+1)]
        for ids in combinations(range(len(ports)),q):
            C=[ports[i] for i in ids]
            assert has_urm2(C)
            tight+=1
        ports.append(1)
        W=witness([],ports,q,k,s)
        assert W is not None and len(set(W))==q and rank([ports[i] for i in W])<q-s
    rng=Random(29597); obstruction=0
    for _ in range(2500):
        a=rng.randrange(5); k=rng.randrange(3); s=rng.randrange(3)
        q=rng.randrange(s+2,s+8)
        rows=a+q+k
        r=q+(s+1)*((1<<(k+s+2))-1)-s-2+1
        internal=[rng.randrange(1<<rows) for _ in range(a)]
        ports=[rng.randrange(1<<rows) for _ in range(r)]
        W=witness(internal,ports,q,k,s)
        assert W is not None and len(set(W))==q
        assert rank(internal+[ports[i] for i in W])<a+q-s
        obstruction+=1
    print(f'PASS {exact} exact all-capacity sharp subsets; {tight} literal tight two-match subsets; {obstruction} explicit rejection witnesses')
if __name__=='__main__':main()
