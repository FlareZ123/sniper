"""Exact finite diagnostic for bounded-multiplicity and strictly increasing counterexamples.
No external dependencies. Infinite theorem is proved separately by digit isolation.
"""
from fractions import Fraction

def multiplicities(j, mode):
    if mode == 'twice':
        m=4*j+1
        return [i for i in range(1,m+1) for _ in range(2)]
    if mode == 'strict':
        m=8*j+3
        return list(range(1,m+1))
    if mode == 'constant':
        return [1]*(4*j+2)
    raise ValueError(mode)

def blocks(D,x,mode,count):
    A=S=0
    for j in range(1,count+1):
        w=2*x+1
        coeff=multiplicities(j,mode)
        L=1+sum(coeff)
        c=(L+3)//2
        assert L%4==3 and c%2==1 and 1<=c<=L
        assert w-S-A>=2*D+1
        assert 0<=A<w
        if mode!='constant':
            assert coeff==sorted(coeff)
        yield [x,x+1]+[i*w for i in coeff],L,w,c
        S+=L*w
        x=c*w+A+D
        A=w-A

def discrepancy(bits,S):
    return S-2*(bits&((1<<(S//2+1))-1)).bit_length()+2

def replay():
    from collections import Counter
    max_bits=12_000_000
    checked=0; checkblocks=0
    for D in (2,3,7,20):
        for x in (D,D+1,3*D+1):
            for mode in ('constant','twice','strict'):
                bits,S=1,0; last=0; freq=Counter()
                for j,(block,L,w,c) in enumerate(blocks(D,x,mode,12),1):
                    if S+sum(block)>max_bits: break
                    for p,a in enumerate(block):
                        assert a>=last and (mode!='strict' or a>last)
                        freq[a]+=1
                        if mode=='twice': assert freq[a]<=2
                        bits|=bits<<a; S+=a; last=a
                        expected=(x if j==1 else D) if p==0 else S%2
                        got=discrepancy(bits,S)
                        assert got==expected,(D,x,mode,j,p,a,got,expected)
                        checked+=1
                    checkblocks+=1
    print('Exact bitset diagnostics:',checked,'prefixes in',checkblocks,'full blocks PASS')
    for mode in ('twice','strict','constant'):
        S=0;maxrat=[]
        for j,(block,L,w,c) in enumerate(blocks(2,2,mode,100),1):
            r=Fraction(0)
            for a in block:
                if S:r=max(r,Fraction(a,S))
                S+=a
            maxrat.append(r)
        print(mode, 'last block max ratio',float(maxrat[-1]))
        bound=Fraction(2,3) if mode=='strict' else Fraction(1,2)
        assert abs(maxrat[-1]-bound)<Fraction(1,100)
    print('All checks PASS')

if __name__=='__main__': replay()
