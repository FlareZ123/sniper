"""Exact local-pattern cochain certificate for six defects. Python 3, stdlib only."""
from itertools import combinations, product
from math import comb
from collections import Counter

W=3
S=6
M=S-1
H0=6
DEN=6

# Override numerator of F(t, parity mask, adjacency mask), normalized to +6
# before each threshold and -6 after. Key = ((t+3)*64 + parity_mask)*32 + adjacency_mask.
OVERRIDES = {
    -6: (6305,6306,6307,6308,6309,6310,6311,6433,6689,6696,6697,6704,6705,6712,6713,6786,6788,6790,6792,6794,6796,6800,6802,6804,6806,6808,6810,6812,6884,6888,6892,6896,6900,6904,6908,7024,7073,7074,7075,7088,7089,7090,7091,7841,7842,7843,7844,7848,7849,7850,7851,7853,7854,7855),
    -5: (6798,11737,13657,13661),
    -4: (6814,10574,13646,13660),
    -3: (7396,7586,7587,7845,7846,7847,7852,9045,9314,9330,9413,9429,9508,9509,9512,9516,9524,9525,9532,9704,10082,10084,10086,10567,10575,11548,11622,11628,11630,11638,11646,12103,13639,13647,13655,13662,13663),
    -1: (4783,6340,8452,8460,8556,9028,9517,9533,11644),
    0: (4129,4230,4324,4513,4514,4515,4523,4616,4632,4712,4720,4728,4730,4769,4770,4771,4772,4773,4774,4775,4776,4777,4778,4779,4780,4781,4782,4784,4785,4786,4787,4788,4789,4790,4791,4792,4793,4794,4795,4796,4797,4798,4799,4812,4813,4820,4824,4828,4897,4912,4913,4994,5010,5104,5283,5299,5673,5766,5770,5772,5774,6051,8258,8259,8550,8554,8558,8648,8649,9027,9029,9030,9031,9043,9046,9047,9232,9409,9424,9425,9528,9529,9537,9538,9539,9540,9541,9542,9543,9544,9545,9546,9547,9548,9549,9550,9551,9552,9553,9554,9555,9556,9557,9558,9559,9560,9561,9562,9563,9564,9566,9567,9608,9616,9624,9626,9720,9793,9794,9795,9803,9988,10177),
    1: (4825,4829,7609,9565),
    2: (2702,7548),
    3: (679,686,687,700,702,703,2215,2716,2718,3750,3751,3756,3758,3759,4722,4821,4916,4917,5282,5284,5285,5286,5287,5298,5300,5301,5302,5303,5672,5860,5864,5868,6050,6479,7526,7532,7538,7540,7542,7592,7608,7972),
    5: (684,685,701,2700,2796,2812,3757,4228,4804,6916,7452,7534),
    6: (6465,6466,6467,6468,6469,6470,6471,6472,6473,6474,6475,6476,6477,6478,7233,7234,7235,7248,7249,7250,7251,7312,7428,7432,7436,7440,7444,7448,7522,7524,7528,7530,7536,7544,7546,7550,7617,7624,7625,7632,7633,7640,7641,7873,8001,8002,8003,8004,8005,8006,8007),
}
TABLE={key:q for q,keys in OVERRIDES.items() for key in keys}
assert len(TABLE)==342

def base(t):
    return DEN*((t<0)-(t>0))

def value(Y,t,p=0):
    assert len(Y)==S and len(set(Y))==S
    if not -W<=t<=W:return base(t)
    Y=sorted(Y)
    pm=sum(((y+p)%2)<<i for i,y in enumerate(Y))
    am=sum((b-a==1)<<i for i,(a,b) in enumerate(zip(Y,Y[1:])))
    return TABLE.get(((t+W)*64+pm)*32+am,base(t))

def tails(k,anchor,sign):
    for ds in product(range(1,4),repeat=k):
        yield tuple(anchor+sign*sum(ds[:i+1]) for i in range(k))

def interior():
    count=0;worst=0
    for kl in range(M+1):
      for kr in range(M-kl+1):
        kc=M-kl-kr
        for L in tails(kl,-W-1,-1):
          for C in combinations(range(-W-1,W+2),kc):
            for T in tails(kr,W+1,1):
              A=tuple(sorted(L+C+T));SA=sum(A)
              if SA%2!=H0%2:continue
              for p in (0,1):
                r=DEN if 0 not in A else (2*DEN if (p-1-sum(a<0 for a in A))%2 else 0)
                for t in range(-W,W+1):
                    if t in A:continue
                    e=(-1)**((p+t-1-sum(a<t for a in A))%2)
                    r+=e*(value(A+(t,),t,p)-base(t))
                assert abs(r)<=DEN,(A,p,r)
                worst=max(worst,abs(r));count+=1
    assert count==12074
    return count,worst

def boundary():
    B=2*W+1;N=2*(B+3*M+5)
    count=0;worst=0
    for kl in range(M+1):
      for kr in range(M-kl+1):
        km=M-kl-kr;mids=[]
        for gaps in product(range(1,4),repeat=km+1):
            extra=N-2*B-sum(gaps)
            if extra<0 or extra%2:continue
            j=next((i for i,g in enumerate(gaps) if g>1),None)
            if extra and j is None:continue
            gaps=list(gaps)
            if extra:gaps[j]+=extra
            mids.append(tuple(B+sum(gaps[:i+1]) for i in range(km)))
        for L in combinations(range(1,B+1),kl):
          for T in combinations(range(N-B,N),kr):
            for mid in mids:
              A=L+mid+T
              for x0 in range(-W,W+1):
                if (sum(A)+x0)%2!=H0%2:continue
                r=0
                for rank,x in enumerate(x for x in range(1,N) if x not in A):
                    t=x-x0;u=t-N
                    if abs(t)<=W:z=value(A+(x,),t)
                    elif abs(u)<=W:z=-value(A+(x,),u)
                    else:z=DEN if t<0 or u>0 else -DEN
                    r+=(-1)**rank*z
                assert abs(r)<=DEN,(A,x0,r)
                count+=1;worst=max(worst,abs(r))
    assert count==57526
    return count,worst

def support_saturation():
    for t in (-3,-1,1,3):
        for p in (0,1):
            Y=tuple(4*i+(i+p)%2 for i in range(S))
            assert all(b-a>1 for a,b in zip(Y,Y[1:]))
            assert value(Y,t)==base(t)
    assert all(-DEN<=v<=DEN for v in TABLE.values())

def z(Y,n):
    """Integer cochain weight = DEN times actual z. n even, n>=22."""
    v=sum(Y);h=(v-H0)//n
    for j in (h,h+1):
        if 1<=j<S:
            t=v-(j*n+H0)
            if abs(t)<=W:return (-1)**j*value(Y,t)
    return (-1)**(h+1)*DEN

def support(Y,n):
    O=(0,)+Y+(n,);even=[(p,q) for p,q in zip(O,O[1:]) if (q-p)%2==0]
    if len(even)!=1:return 0
    p,q=even[0];v=sum(Y)
    for h in range(S):
        if p+S<=v-h*n<=q+S-1:return (-1)**(h+1)
    return 0

def finite(n):
    assert n%2==0 and n>=22
    rows=Counter();support_count=0;objective=0
    for Y in combinations(range(1,n),S):
        w=z(Y,n);c=support(Y,n)
        support_count+=abs(c);objective+=c*w
        for i,y in enumerate(Y,1):
            A=Y[:i-1]+Y[i:];rows[A]+=(-1)**(y-i)*w
    assert max(map(abs,rows.values()))<=DEN
    L=(n-S)//2;k=comb(L+S-1,S)
    print('finite',n,'k',k,'support',support_count,'potential',f'{objective}/{DEN}', 'fan upper', k+S*k//n)

if __name__=='__main__':
    import sys
    print('interior',interior());print('boundary',boundary());support_saturation()
    print('exact rational certificate: OK')
    for n in map(int,sys.argv[1:]):finite(n)
