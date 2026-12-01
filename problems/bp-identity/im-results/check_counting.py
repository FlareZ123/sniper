"""Check rank / preimage / fixed-point counting formulas on small permutations."""
from itertools import product, permutations
from collections import Counter


def compose(word, states):
    out = list(states)
    for gate in word:
        out = [gate[x] for x in out]
    return out


def check():
    checks = Counter()
    # Model arbitrary PSPACE predicate on a witness bit by a truth table.
    # Workspace has a truth bit and one extra garbage bit.
    Y = range(2)
    W = range(4)
    L = 6
    states = list(product(Y, W, range(2)))
    ix = {s:i for i,s in enumerate(states)}
    I = list(range(len(states)))
    def gate(f):
        return [ix[f(*s)] for s in states]
    for truth in product((0,1), repeat=2):
        c = sum(truth)
        U = gate(lambda y,w,b:(y,w^truth[y],b))
        # A then U then B: A resets workspace; B conditions rank on truth.
        A = gate(lambda y,w,b:(y,0,b))
        B = gate(lambda y,w,b:(y,w,b & (w&1)))
        word = [A,U,B]+[I]*(L-3)
        ranks=[]
        for s in range(L):
            images = compose(word[s:]+word[:s],I)
            rank = len(set(images)); ranks.append(rank)
            assert rank == (2+c if s not in (1,2) else 4)
            checks['phase rank'] += 1
        assert sum(ranks) == (L-2)*(2+c)+2*4
        # Preimage counter on a known phase-zero target.
        A = gate(lambda y,w,b:(y,w,int(w==0 and b==0)))
        B = gate(lambda y,w,b:(0,0,b & (w&1)))
        images=compose([A,U,B]+[I]*(L-3),I)
        assert images.count(ix[0,0,1]) == c
        checks['preimage count'] += 1
        for k in range(2,8):
            # Include dirty workspaces and arbitrary auxiliary bit, and one
            # invalid label encoding in addition to the k valid labels.
            S=list(product(Y,W,range(2),range(k+1)))
            idx={s:i for i,s in enumerate(S)}
            def g(f):return [idx[f(*s)] for s in S]
            A=g(lambda y,w,a,b:(y,w,a^(w==0),b))
            U=g(lambda y,w,a,b:(y,w^truth[y],a,b))
            B=g(lambda y,w,a,b:(y,w,a,(b+1)%k if a and (w&1) and b<k else b))
            Bi=g(lambda y,w,a,b:(y,w,a,(b-1)%k if a and (w&1) and b<k else b))
            word=[A,U,B,U,A,U,Bi,U]
            for s in range(8):
                out=compose(word[s:]+word[:s],range(len(S)))
                assert len(set(out))==len(S)
                moved=sum(i!=j for i,j in enumerate(out))
                assert moved==2*k*c
                for i,j in enumerate(out):
                    if i==j:continue
                    h=1
                    while j!=i:
                        h+=1;j=out[j]
                    assert h==k
                checks['exact cycle phase count'] += 1
    return checks

if __name__=='__main__':print(check())
