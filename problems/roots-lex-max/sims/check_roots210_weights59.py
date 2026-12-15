#!/usr/bin/env python3
"""Exact order-210 failure-weight classification; no optimizer or external deps.

Uses 80 explicit integer Farkas multiplier vectors. Their discovery with
floating-point LP is not trusted by this checker. Uses standard-library
integer sums and exact residual DP for the one exceptional first difference.
"""
from itertools import product
from time import monotonic
import base64,zlib,hashlib
from check_three_prime59 import POW, R, rot, candidate, source_best, score, cyclo, divmod_monic

P,Q,L,N=5,7,35,210
U=pow(L,-1,6)
I={(i%P,i%Q):i for i in range(L)}
RECT=tuple((a,b,d) for a in range(1,P) for b in range(1,Q) for d in range(2))

# Coefficients of the 48 integral rectangle equations and cardinality.
def coefficient(a,b,d,k):
    i,j=k%L,k//L
    x,y=i%P,i%Q
    return rot(POW[j],U*i)[d]*((x==a)-(x==0))*((y==b)-(y==0))


def linear_rows():
    return [tuple(coefficient(a,b,d,k) for k in range(N)) for a,b,d in RECT]+[(1,)*N]

# Integer certificate family. Each row has 48 rectangle multipliers,
# in RECT order, followed by one cardinality multiplier.
DATA = """
eNp9VwmWIyEIjbKouf+Bh03EVPXM604zCgKfNUCMyARjABLQQKMGGcVyQHKLckYEyid///iHfxzboyLJ
A2Dog/IrFIcu1cIQWpGFRGJ9TGil7D9mo30aheSffosiySpgDOhy+kc+Rav8sj/nfOwCXVh5qmX+KMIc
mAJiRBdK+NRrrIaEHjOEt7ptkpkpyro64672ger0mEINo0bXX0SjJoM7bf7Eu0eDnekVmwbzxBjlDW44
xURsk/VGLZ+rBSVwIzc7G02fAMVGHvZw6AlbjF0UDB+jwNHEEgdM4yiNu6JkAj2CS3ekB7r7MKhjuG8J
Bxlb08Dbaf6JdAKBkQkZaaoohVlHNFFaKEC1pUirXDeUekFpIazZ9MnqtCULcM2lrWGkGa+BIy54ndSw
MIKbbYnmGW9Cw8/ANRhlyYcmcDTgGyU2RKYaSsnApxjcpjf0OJwOd5NFU+PA6gUUsMJ5xnxwbEwAdgbl
GdHxgTJcpabHqWnnSw0UlyIAKZBx2DVtvM3Sy5KvraFdBYMafSwxaTWgJp9dzvSV2kJ2kVG8W2v9Qmmr
/4k51IjsdmSp8Zaj79kaKAWy2iCDqgJitemyxLn6EtwmZbi2SZ4aDdZoTIpIW9bheYKgIuDpZxtDUAK7
HU2rt1sXI2UrNT2HV7ZQ0kixj32F8JFqaxM/tNpnfdoXP+vb2ne1JT9CyR+S179yRU0KsTXrBvZum0aJ
LgmStUoNnJhkGjSY2iqhpgE9AH72JW2TXQyl2cUyXNTn7H3NLk1hziZamzCt1bsonsIrPXIPFGA8Xapo
pYiD1Qi605ROk7ppHpM7TR8kc3qhXW1YDUaKfigOkmj3VilhaNNb5dI4GL7sAtrDu9WZzunucQCj7GE9
iJCrAEbTDwGKYQvsw55tPsHVHe4SrU6P2oxpj90yH/htTpc4SPJNRZqXtOClcUCLg5yNTl1zottc7v0k
n+LAczcXd9UXFKjJ18NpHbbuluaSCjgovscoSoKXUODrh2vZlz7DHDO5BTKGocmHCtM9CuGsKa/Jp/iq
kLX7s5yMPYCjkd3tPtiuZnxmkTWBkdCaIyqwEyIinU7TLlaPPnjiOWL3zke5kTkcDgxYv9yXeFY4ZExY
97povNGscxM4yYdXHCwNXcD8cbatAW/L4Syk4AJhSISqOk21vMLp8y5BxWbrssRhj7wLkLkVm/F+95iE
7IU6R6BUlbpxZIvuST5IlFJgvGzGUAUcQNIlEbPiTuOnOuH3khgzPXMkB1wKEXF5bgvdAvQzFM/IzJH1
PHKButrVdRGvsctleyqbZZqQAteq86w4LEtqCASrbxOB2WNTqxr228RV/dPMENhs9B+BRPN3AdsCBSU6
O4EN9rOEcPnCgc82g3sTwLLNXGv6T6TDpFuAX+KAt9O0l1hC7/PVfaxORy5RfiF6jUP5MpUmvQ2U329D
CcRD4AEwn2pBvDRsk34jgllUxaRgw2PMS+A8l/4B9VdK9Q==
"""
raw = zlib.decompress(base64.b64decode(DATA))
assert len(raw)==3920 and hashlib.sha256(raw).hexdigest()=="a999b9cf995c6685c050febc467c4e10822d2e585e50eb259bdbf87f61a2826a"
FARKAS = [tuple(x-5 for x in raw[i:i+49]) for i in range(0,len(raw),49)]


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def verify_first_differences():
    rows=linear_rows()
    columns=list(zip(*rows))
    cert=[]
    for y in FARKAS:
        assert len(y)==49 and all(type(v) is int for v in y)
        c=tuple(dot(y,col) for col in columns)
        suffix=[0]*(N+1)
        for k in reversed(range(N)):
            suffix[k]=suffix[k+1]+max(0,c[k])
        cert.append((y[-1],c,suffix))
    checked=0;least_gap=None;exceptions=[]
    for m in range(3,N-1,2):
        C=candidate(N,m)
        assert len(C)==m and score(N,C)==source_best(N,m)
        assert all(dot(row,tuple(int(k in C) for k in range(N)))==0 for row in rows[:-1])
        # For each possible strict first difference, d·x = m*y[-1].
        # All earlier bits fixed, bit j=1, later bits in [0,1].
        gaps=[None if k in C else -10**9 for k in range(N)]
        for ym,c,suf in cert:
            pref=0
            for j in range(N):
                if j in C:pref+=c[j]
                else:gaps[j]=max(gaps[j],m*ym-pref-c[j]-suf[j+1])
        for j,gap in enumerate(gaps):
            if gap is None:continue
            if m>=141 and j==69:
                exceptions.append((m,j));continue
            assert gap>0,(m,j,gap)
            least_gap=gap if least_gap is None else min(least_gap,gap)
            checked+=1
    assert exceptions==[(m,69) for m in range(141,208,2)]
    assert checked==10781 and least_gap>=1
    print('Integer certificates:',len(cert),'vectors,',checked,'excluded cases, minimum positive gap',least_gap)
    print('Exceptions:',len(exceptions),'weights, all at j=69 (first 70 bits forced)')


def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]


def convolution(a,b):
    """Bit w means weight w is attainable; exact Minkowski sum."""
    out=0
    while b:
        low=b&-b
        out|=a<<(low.bit_length()-1)
        b-=low
    return out


def arc_weights():
    # D[a,b][r][w] = one mask of weight w with phased residual r;
    # its bit score retains an explicit witness. All masks include columns 0,1.
    D={}
    for (a,b),i in I.items():
        d={}
        for r,bs in R.items():
            for mask in bs:
                if mask&3!=3:continue
                rr=rot(r,U*i);w=mask.bit_count()
                s=score(N,(i+j*L for j in range(6) if mask>>j&1))
                ws=d.setdefault(rr,{})
                ws[w]=max(ws.get(w,-1),s)
        D[a,b]=d
    # Normalize row offsets U_0=0. Initially each column potential V_b
    # is any residual in row 0. When adding a row, its single offset must
    # be a difference of an admissible cell residual and an existing V_b
    # in EVERY column. Intersect these necessary and sufficient sets.
    states=[(((0,0),),tuple(set(D[0,b]) for b in range(Q)))]
    depths=[]
    for a in range(1,P):
        new=[]
        for offsets,vs in states:
            ds=set.intersection(*[{sub(r,v) for r in D[a,b] for v in vs[b]} for b in range(Q)])
            for d in sorted(ds):
                vv=tuple({v for v in vs[b] if add(v,d) in D[a,b]} for b in range(Q))
                assert all(vv)
                new.append((offsets+(d,),vv))
        states=new;depths.append(len(states))
    assert depths==[3,8,19,26]
    allw=0; witness_states={}
    for offsets,vs in states:
        total=1
        for b,V in enumerate(vs):
            col=0
            for v in V:
                loc=1
                for a,d in enumerate(offsets):
                    loc=convolution(loc,sum(1<<w for w in D[a,b][add(v,d)]))
                col|=loc
            total=convolution(total,col)
        for w in range(N+1):
            if total>>w&1 and w not in witness_states:witness_states[w]=(offsets,vs)
        allw|=total
    expected=set(range(140,211,2))|set(range(151,188,2))
    assert {w for w in range(N+1) if allw>>w&1}==expected
    assert allw>>(N+1)==0
    print('Normalized offset states after each row:',depths)
    print('First-70 attainable even weights: 140,142,...,210')
    print('First-70 attainable odd weights: 151,153,...,187')
    # Reconstruct a witness for every attainable odd weight, verify it by
    # direct cyclotomic polynomial division (independent of rectangle model).
    witnesses={}
    for w in sorted(expected):
        if w%2==0:continue
        offsets,vs=witness_states[w];dp={0:0}
        for b,V in enumerate(vs):
            col={}
            for v in sorted(V):
                loc={0:0}
                for a,d in enumerate(offsets):
                    nxt={}
                    for t,s in loc.items():
                        for k,sc in D[a,b][add(v,d)].items():
                            nxt[t+k]=max(nxt.get(t+k,-1),s|sc)
                    loc=nxt
                for t,s in loc.items():col[t]=max(col.get(t,-1),s)
            nxt={}
            for t,s in dp.items():
                for k,sc in col.items():nxt[t+k]=max(nxt.get(t+k,-1),s|sc)
            dp=nxt
        S={i for i in range(N) if dp[w]>>(N-1-i)&1}
        assert len(S)==w and set(range(70))<=S and score(N,S)>source_best(N,w)
        assert not divmod_monic([int(i in S) for i in range(N)],cyclo(N))[1]
        witnesses[w]=sorted(set(range(N))-S)
    print('Cyclotomic witness divisions:',len(witnesses),'passed')
    print('Weight-151 complement:',witnesses[151])
    print('Weight-187 complement:',witnesses[187])
    return witnesses


if __name__=='__main__':
    t=monotonic();verify_first_differences();arc_weights()
    print('CLASSIFICATION PASS: exactly the odd m=151,153,...,187 fail at n=210.')
    print('Seconds:',round(monotonic()-t,3))
