#!/usr/bin/env python3
"""Verify the explicit intermediate-band five-mark patterns."""
def test(h,B):
    L=h-1; g=L if L%2 else L-1
    assert 2*g+2<=B<3*g
    S=[(0,0),(g,L),(2*g,0)]
    S += [(B,L),(B,L-1)] if L%2==0 else [(B-1,L-1),(B,L)]
    assert len(set(S))==5 and all(0<=a<=B and 0<=b<=L for a,b in S)
    seen=set()
    for x in range(B+1):
        for y in range(h):
            p=tuple(sorted(max(abs(x-a),abs(y-b)) for a,b in S))
            assert p not in seen,(h,B,S,x,y,p)
            seen.add(p)
if __name__=='__main__':
    count=0
    for h in range(5,61):
        g=h-1 if h%2==0 else h-2
        for B in range(2*g+2,3*g):
            test(h,B); count+=1
    print(count,'intermediate patterns verified')
