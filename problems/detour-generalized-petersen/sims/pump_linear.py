#!/usr/bin/env python3
"""Exact identity-strip witness for Q=2k in a GP column cut."""
from gp_construct_verify import check_strip


def linear_pump(k,mask):
    # x is the omitted outer edge entering the column. prev = -1 left boundary,
    # -2 no currently open selected segment, or activity bit of its first spoke.
    x0=1-(mask&1)
    states={(x0,-1 if x0==0 else -2):0}
    for i in range(k):
        b=(mask>>(i+1))&1
        nxt={}
        for (x,prev),word in states.items():
            for z in range(2):
                s=x+z
                if s>1 or (not b and not s):continue
                if s==0:
                    assert prev!=-2
                    pp=prev
                elif x==1:
                    assert prev==-2
                    pp=b
                else:
                    assert prev!=-2
                    if (prev==-1 and b!=0) or (prev>=0 and prev==b):continue
                    pp=-2
                nxt[(z,pp)]=word|(s<<i)
        states=nxt
    for (x,prev),word in states.items():
        if x==x0 and ((x0==0 and prev in (-1,0)) or (x0==1 and prev==-2)):
            return word|(word<<k)
    # Exceptional all-spoke case, k odd and complementary outer boundary phases.
    if k%2 and ((not x0 and mask==1) or (x0 and (mask>>1).bit_count()==1)):
        return (1<<(2*k))-1
    return None


def brute(k,mask):
    # Directly enumerate repeated spoke words (a necessary degree condition).
    for word in range(1<<k):
        s=word|(word<<k)
        try:check_strip(k,2*k,mask,s)
        except ValueError:continue
        return s
    return None


if __name__=='__main__':
    for k in range(1,10):
        c=0
        for m in range(1<<(k+1)):
            a=linear_pump(k,m);b=brute(k,m)
            if a is not None:check_strip(k,2*k,m,a);c+=1
            assert (a is None)==(b is None),(k,m,a,b)
        print('EXACT',k,c,flush=True)
