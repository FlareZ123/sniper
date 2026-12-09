#!/usr/bin/env python3
"""Exact canonical-power clique frontier; no external dependencies."""
def prediction(k,D):
    w=2*k*k-2*k-1
    if D<2*w or D%2==0:
        return False
    Z=3*(k-1)*(2*k+1)-D
    if Z<0:
        return True
    q,j=divmod(Z,k)
    return q<max(3,j)

def monoid_bits(D,gens):
    bits=1
    mask=(1<<(D+1))-1
    for g in sorted(set(gens)):
        if g<=0:
            if g==0: continue
            return 0
        s=g
        while s<=D:
            bits=(bits|(bits<<s))&mask
            s*=2
    return bits

def run():
    cases=holes=0
    for k in range(3,19):
        c=2*k+1
        w=2*k*k-2*k-1
        target={(r,s) for r in range(k) for s in range(k) if r!=s}
        weights={k*r+(k+1)*s for r,s in target}
        hits=[]
        for D in range(2*w,3*w+2*c+1):
            req={D-2*z for z in weights}
            mandatory=monoid_bits(D,req)
            # Inspect all represented weights, including high labels and diagonals.
            valid=lambda bits: all(((bits>>(D-2*(k*r+(k+1)*s)))&1)==((r,s) in target)
                for r in range(D//(2*k)+1)
                for s in range((D-2*k*r)//(2*(k+1))+1))
            expect=prediction(k,D)
            assert valid(mandatory)==expect,(k,D,'mandatory',expect)
            if expect:
                B={D-2*(k*r+(k+1)*s) for r,s in target if max(r,s)==k-1}
                assert len(B)==2*k-2 and valid(monoid_bits(D,B|{2*c})),(k,D,'construction')
                hits.append(D)
            cases+=1
        first=35 if k==3 else 71 if k==4 else 5*k*k-k-1 if k%2==0 else 5*k*k-2*k-2
        assert min(hits)==first,(k,min(hits),first)
        forbidden=sum(not prediction(k,D) for D in range(first,3*w+2,2))
        h=k//2
        expected=0 if k<=4 else h*h-2 if k%2 else h*(h-1)-4
        assert forbidden==expected,(k,forbidden,expected)
        holes+=forbidden
        print(k,first,3*w+2,forbidden)
    print('PASS',cases,'exact closure cases;',holes,'odd holes')

if __name__=='__main__': run()
