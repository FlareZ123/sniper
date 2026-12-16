#!/usr/bin/env python3
"""Exact certificate: every member of a 2^16-parameter A47-overlap gluing
family has at most one saving.

No external solver or dependency. All numerical witnesses are literals; all
parameter dependence is discharged symbolically by bilinearity over GF(2).
This does not decide the unrestricted order-17 problem.
"""
from itertools import combinations

N=17
A_ROWS=(0,4,2,0)
L=(49,196,16,82,17,16,32,98,33,96,72,100,64,128,136,164,128)
X=(52,46,61,49,66,15,9,5,68,72,30,72,65,111,48,102,111)
Y=(95,77)
H=(8,1)
A_ONLY=(0,2,3,4,5,6,7,8)
B_ONLY=(1,10,11,12,13,14,15,16)
A_COPY=(0,2,3,4,5,6,7,8,9)
B_COPY=(1,9,10,11,12,13,14,15,16)
A47_MASKS=(300,373,144,358,361,388,37,347,68)
ORDER=(
 (0,0),
 *((i,t) for i in (2,3,4,5) for t in range(3)),
 (0,1),
 *((i,t) for i in (6,7,8) for t in range(3)),
 (1,0),
 *((9,t) for t in range(3)),
 (0,2),
 *((i,t) for i in (10,11,12) for t in range(3)),
 (1,1),
 *((i,t) for i in (13,14,15,16) for t in range(3)),
 (1,2)
)

def parity(x):return x.bit_count()&1

def bilinear(x,y):
    a=x&15;b=(x>>4)&15;c=y&15;d=(y>>4)&15
    v=parity(a&d)^parity(b&c)
    for i in range(4):
        if a>>i&1:v^=parity(A_ROWS[i]&c)
    return v

def dot(x,y):return parity(x&y)

def rank(rows):
    pivots={}
    for v in rows:
        while v:
            k=v.bit_length()-1
            if k in pivots:v^=pivots[k]
            else:pivots[k]=v;break
    return len(pivots)

def gap_offset(i,j):
    a,b=sorted((i,j))
    return int(a==1 and 2<=b<=8)

def base_arc(i,j,values=L):
    assert i!=j
    return int(i<j)^bilinear(values[i],values[j])^gap_offset(i,j)

def outgoing_masks(ids):
    return tuple(sum(base_arc(ids[i],ids[j])<<j for j in range(len(ids)) if i!=j)
                 for i in range(len(ids)))

def event_labels(values=L):
    out={}
    for i in range(N):
        if i<2:
            x=1<<(2*i); y=1<<(2*i+1)
            out[(i,0)]=values[i]
            out[(i,1)]=values[i]^x
            out[(i,2)]=values[i]^x^y
        else:
            u=1<<(8+i-2)
            out[(i,0)]=values[i]^u
            out[(i,1)]=values[i]
            out[(i,2)]=values[i]^u
    return out

def full_pair(x,y):return bilinear(x&255,y&255)^dot(x>>8,y>>8)

def validate_base_and_blowup(values=L):
    assert rank(values)==8
    assert outgoing_masks(A_COPY)==A47_MASKS
    assert outgoing_masks(B_COPY)==A47_MASKS
    assert len(ORDER)==3*N and len(set(ORDER))==3*N
    ev=event_labels(values);pos={e:j for j,e in enumerate(ORDER)}
    for i in range(N):
        a,b,c=(ev[(i,t)] for t in range(3))
        t=full_pair(a,b)
        assert full_pair(b,c)==t
        assert full_pair(a,c)==t^1
    for i,j in combinations(range(N),2):
        assert {full_pair(ev[(i,a)],ev[(j,b)]) ^ int(pos[(j,b)]<pos[(i,a)])
                for a in range(3) for b in range(3)} == {bilinear(values[i],values[j])^gap_offset(i,j)}
    matrix=[sum(full_pair(ev[ORDER[i]],ev[ORDER[j]])<<j for j in range(3*N))
            for i in range(3*N)]
    assert rank(matrix)==23

def validate_uniform_rank_seven():
    # X is a 7-bit Gram labelling of a transitive reordered tournament.
    orient=[[0]*N for _ in range(N)]
    for i,j in combinations(range(N),2):
        y=base_arc(i,j)^dot(X[i],X[j])
        orient[i][j]=y;orient[j][i]=1-y
    scores=[sum(orient[i]) for i in range(N)]
    assert sorted(scores)==list(range(N))
    order=sorted(range(N),key=lambda i:-scores[i])
    assert all(orient[order[i]][order[j]]==1 for i,j in combinations(range(N),2))

    # These pairings prove the same seven-coordinate target order works
    # for all 2^16 independently chosen vertex twists, not only sampled masks.
    for h,y in zip(H,Y):
        assert dot(y,y)==0
        assert all(dot(y,X[i])==bilinear(h,L[i]) for i in range(N))
    assert bilinear(H[0],H[1])==0 and dot(Y[0],Y[1])==0
    assert all(bilinear(H[0],L[i])==0 for i in A_COPY)
    assert all(bilinear(H[1],L[i])==0 for i in B_COPY)
    assert bilinear(H[0],H[0])==bilinear(H[1],H[1])==0
    assert all(bilinear(h,1<<k)==0 for h in H for k in range(4))

    # For any mask, replace L_i with L_i+a_i H0+b_i H1 and
    # X_i with X_i+a_i Y0+b_i Y1. Bilinearity gives the SAME pairwise
    # change because H0.H0=H1.H1=H0.H1=Y0.Y0=Y1.Y1=Y0.Y1=0
    # and Yh.Xi=<Hh,Li>. Hence the same order remains transitive,
    # and both exact A47 copies survive the twists.
    # Replay 1,024 masks independently; the identities cover all 65,536.
    # Parameter settings are not claimed pairwise nonisomorphic.
    for mask in range(1024):
        values=list(L); labels=list(X)
        for k,i in enumerate(A_ONLY):
            if mask>>k&1:values[i]^=H[0];labels[i]^=Y[0]
        for k,i in enumerate(B_ONLY):
            if mask>>(8+k)&1:values[i]^=H[1];labels[i]^=Y[1]
        for i,j in combinations(range(N),2):
            assert bilinear(values[i],values[j])^dot(labels[i],labels[j]) == \
                   bilinear(L[i],L[j])^dot(X[i],X[j])
    return order

def main():
    validate_base_and_blowup()
    transitive_order=validate_uniform_rank_seven()
    print("PASS: two literal nine-vertex A47 copies, 17-vertex base, 23-rank blow-up witness")
    print("PASS: transitive rank-seven order",transitive_order)
    print("PASS: 2^16 parameter universal bilinear certificate and 1024 exact pair replays")
    print("CONCLUSION: all members have tmr(T)<=7; A19 implies no two-unit saving at any blowup rank")

if __name__=="__main__":main()
