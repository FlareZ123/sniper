"""Exhaustive projective bad-direction spectrum in F_9 and F_27."""
import itertools
import numpy as np


def field(k, modulus):
    q = 3**k
    digits = [tuple((a//3**i)%3 for i in range(k)) for a in range(q)]
    add = np.empty((q,q), dtype=np.int16)
    mul = np.empty((q,q), dtype=np.int16)
    for a,b in itertools.product(range(q), repeat=2):
        add[a,b] = sum(((digits[a][i]+digits[b][i])%3)*3**i for i in range(k))
        p = [0]*(2*k-1)
        for i,j in itertools.product(range(k), repeat=2):
            p[i+j] += digits[a][i]*digits[b][j]
        for i in range(2*k-2,k-1,-1):
            for j in range(k):
                p[i-k+j] -= p[i]*modulus[j]
        mul[a,b] = sum((p[i]%3)*3**i for i in range(k))
    assert all(len(set(mul[a]))==q for a in range(1,q))
    neg = np.array([next(b for b in range(q) if add[a,b]==0) for a in range(q)])
    inv = np.array([0]+[next(b for b in range(q) if mul[a,b]==1) for a in range(1,q)])
    return q,add,mul,neg,inv


def run(k, modulus):
    q,add,mul,neg,inv = field(k,modulus)
    cube = mul[mul[np.arange(q),np.arange(q)],np.arange(q)]
    sq = set(int(mul[x,x]) for x in range(1,q))
    images = [set(int(add[x,mul[w,cube[x]]]) for x in range(q)) for w in range(q)]
    D = np.array([(u,1,w,z) for w,z in itertools.product(range(1,q),repeat=2)
                  if len(images[w])<q and len(images[z])<q
                  for u in range(q) if neg[u] not in images[w] and neg[u] not in images[z]],dtype=np.int16)
    normals = [(0,)*i+(1,)+tail for i in range(4)
               for tail in itertools.product(range(q),repeat=3-i)]
    good = 0
    bad_min = len(D)
    bad_max = 0
    for a,b,c,d in normals:
        dots = add[add[mul[a,D[:,0]],mul[b,D[:,1]]],add[mul[c,D[:,2]],mul[d,D[:,3]]]]
        count = int(np.count_nonzero(dots==0))
        if a:
            predicted = (c==cube[b] and d==0) or (c==0 and d==cube[b])
        elif b and c and d:
            predicted = False
        elif sum(x!=0 for x in (b,c,d))==1:
            predicted = True
        elif b==0:
            predicted = int(mul[neg[c],inv[d]]) not in sq
        elif c==0:
            predicted = int(mul[b,inv[d]]) not in sq
        else:
            predicted = int(mul[b,inv[c]]) not in sq
        assert (count==0)==predicted, (q,(a,b,c,d),count,predicted)
        if not count:
            good += 1
        else:
            assert 12*count>=q*(q-5)
            bad_min=min(bad_min,count)
            bad_max=max(bad_max,count)
    assert 2*good==7*q+1
    assert 12*len(D)>=q*(q-1)**2
    print(f'q={q}: bad directions={len(D)}, normals={len(normals)}, good={good}, nonzero intersection min/max={bad_min}/{bad_max}')

if __name__=='__main__':
    run(2,[1,0])   # x^2+1
    run(3,[2,2,0]) # x^3-x-1
