from itertools import permutations, product
from collections import Counter, defaultdict
from math import factorial
from functools import lru_cache

def compositions(n):
    if n==0: yield ();return
    for a in range(1,n+1):
        for b in compositions(n-a):yield (a,)+b

def inv(w):
    return sum(a>b for i,a in enumerate(w) for b in w[i+1:])

def encode(d,w):
    if not d:return (),(),()
    r=min(w);p=w.index(r);a=0
    for i,di in enumerate(d):
        if p<a+di:break
        a+=di
    beta,marks,t=encode(d[:i],w[:a])
    return beta+(len(d)-i,),marks+(p-a,), (r,)+t+w[a:p]+w[p+1:]

def decode(d,beta,marks,t):
    if not beta:return ()
    i=len(d)-beta[-1];a=sum(d[:i]);mark=marks[-1]
    pre=decode(d[:i],beta[:-1],marks[:-1],t[1:a+1]);leaves=t[a+1:]
    return pre+leaves[:mark]+(t[0],)+leaves[mark:]

def tree_valid(d,beta,t):
    # Tree order as traversal v_k, T_{k-1}, all leaves in final block.
    if not beta:return not t
    i=len(d)-beta[-1];a=sum(d[:i]);r=t[0]
    return all(r<z for z in t[1:]) and tree_valid(d[:i],beta[:-1],t[1:a+1])

def shift(d,beta,marks):
    s=0;i=0
    for b,m in zip(beta,marks):
        assert 0<=m<d[i]
        s+=sum(d[:i])+m;i+=b
    assert i==len(d)
    return s

@lru_cache(None)
def perms(n):return list(permutations(range(1,n+1)))

if __name__=='__main__':
    domain=shapes=codomain=0
    for n in range(1,8):
        for d in compositions(n):
            images=set(); hist=Counter(); rhs=Counter()
            for w in perms(n):
                b,m,t=encode(d,w);s=shift(d,b,m)
                assert decode(d,b,m,t)==w and tree_valid(d,b,t)
                assert inv(w)==inv(t)+s
                assert (b,m,t) not in images
                images.add((b,m,t));hist[inv(w)]+=1;domain+=1
            for b in compositions(len(d)):
                shapes+=1;i=0;weights=[]
                for x in b:weights.append(d[i]);i+=x
                for t in perms(n):
                    if tree_valid(d,b,t):
                        for m in product(*(range(x) for x in weights)):
                            c=(b,m,t);assert c in images
                            w=decode(d,b,m,t);assert encode(d,w)==c
                            rhs[inv(t)+shift(d,b,m)]+=1;codomain+=1
            assert hist==rhs
        print('order',n,'cumulative domain',domain,'codomain',codomain,'shapes',shapes,flush=True)
    print('PASS',domain,codomain,shapes)
