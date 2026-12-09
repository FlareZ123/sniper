"""Standard-library integer certificates for even corank four, n=19,21,23,25.
Endpoint masks index lexicographically ordered cyclically separated L-subsets.
Compressed strings are the explicit ternary cochain weights, not solver outputs to regenerate.
"""
from itertools import combinations
from math import comb
import base64,zlib,sys
DATA=[[19,"1fefcf1c0000f8e100000c00000000000800303dff000218fff063bfff3ffff7ffcfc200","239fff010e3bfff1e7fffe7fffa7ff0e0000fef1c4000e1800008000000000047f",-48,90,"c-oCqfepYQ2s?;0>HpVl=o}Sr8OdTrX|Z9z7Cdihrq~2N*by~37KzxCTZXpF8jey{@PfDYL|N956Vb`0(+Kgswn~D&=#=Ma4^WP27ZY`IrE8hZxiH+_(OKBK9tpPe<3p+C`Jr8(NX37uDP{I)g5M<Y!8A-*^Qg|!%|Xnnb5Td!$`4TD0$a|ESp"],[21,"1ff7f3e3c600003f1f18000001c10000000000000200001001e2fffe00010619fff03067ffff1effffefffff7ff0e8000","418efffc02061cffffe0e3dffffc7fffff9ffff0ff4180001fefcf180000f8e100000c00000000000000100cff",-66,121,"c-oaz#}U9V2pfpwPWw-n;D*30;bW>La8XTyvjZY*0m2~<vN3c^uWDIet*uQkOpx9s^O6%W&Y!q28Dg`*ByRgq!j+xr)&e`v;vz&96Awu27=1YK%oFY}CTZ)kce4;S#}x+VQjUcbFifAoi}jiAwo_<yVX)bfIl<`Sr0}`k?!M*`<6K}RHlEa(rmo6((O<NLJJc?X6!h`vy&-6I`+rcK(}!`D2NB1_Bm"],[23,"3ff7f9f8f8c000000fe3e1c10000001e0c00000000c00000001000000100001805f3ffff00002060cffffe03071efffff0f3fffffe3fffffeffffe7fa0c0000","1030e7ffff004061e7dffffe070f3fffffe1f7fffffc7fffff4fffd07b0080000ffbf9e18200001f8f0c000000e08000000800000000000000303dff",-83,164,"c-p0uTMon^2t^k}NY4IOHz}hQ6kjubG=f%+S3q?b>|KcTwsfY<%+~^&OLf}3&E|vUo)KPd=nIsGZM-f7E}oko(67e;CeZ<%l6R<0Lh+;tH9=-H+1!JkX!u>A2YW-!1Z3+Nz=8(NBt{O;x0S@NWM=q_NKxW~sly~yZWD++h5Q988LQjKeOyxMK>jEK`b0ICW@qZsf%~ZbE~eER*$E`E9){<6sVy@K*6L2}WR=)k!*Nz}R!X5Il)RFpN$1Xk@c}%I2!;"],[25,"3ffbfe7f1f8f08000000fe1f87c3000000003e0f040000000060000000000400000000c000001c000be13fdffffc0000203030efffff01c0e0e7fffffe0f0f7fffffe3fffffffcffffff8fffd07b0080000","203073efffff0020381c3cffffffc0f078fbffffff07cffffffff1fffffffc3fffee83ff601c00000003ff7f1f8f0c000000fc3e1c10000001e0c00000000800000000000000100001800f1ffff",-110,208,"c-pm9TN1<|2s==QncV+$tJbQ#tlgdEt3-+f5JUo@90>uBzya6+N@vlg({|J}qJNjbFof{3V4`)In%uS_Ckv1fCu|V|OeTxg)WQf0%|RpLrbKWqLG(6!w%q1M7En47aezD&C_kb9l^G+ZBr_8#FT{)J^Z0GWf(p__?+|u7h6dA-4vxt+yKL`;qY&bgRG&m05ui(&qRoQ~j+)!Qd5XCgMs<T=LFxPLyCkv3!H8T-gWw-h2b3R!cizd@$<FDirZcYiLvwY{;_-)QP36d|1hNa%m1Zo1GJ5s0^On>(mfrAsKaRK3{<vzx{!E;VHMUu@INZN)<O50pTb2"]]
def verify(row):
    n,aa,bb,wa,wb,encoded=row
    L=(n-3)//2;k=comb(L+2,3);full=(1<<n)-1
    def sep(t):
        return min([b-a for a,b in zip(t,t[1:])]+[n+t[0]-t[-1]])>=2
    # Generate separated sets directly using increasing gaps; no enumeration of all middle subsets.
    def gen(start,rem,chosen):
        if rem==0:
            if chosen[-1]-chosen[0]<n-1:yield chosen
            return
        for v in range(start,n-2*(rem-1)):
            yield from gen(v+2,rem-1,chosen+(v,))
    faces=list(gen(0,L,()))
    assert len(faces)==n*k//L and all(sep(t) for t in faces)
    def inter(a,b):
        return (all(a[i]<b[i] and (i+1==L or b[i]<a[i+1]) for i in range(L))
             or all(b[i]<a[i] and (i+1==L or a[i]<b[i+1]) for i in range(L)))
    def decode(h):
        x=int(h,16);assert x>>len(faces)==0
        T={t for i,t in enumerate(faces) if x>>i&1}
        assert len(T)==k and not any(inter(a,b) for a,b in combinations(T,2))
        return T
    A,B=decode(aa),decode(bb)
    assert not A&B
    omitted=list(combinations(range(n),4))
    weights=zlib.decompress(base64.b85decode(encoded)).decode()
    assert len(weights)==comb(n-1,3)
    z=dict(zip((o for o in omitted if 0 in o),map({"-":-1,"0":0,"+":1}.__getitem__,weights),strict=True))
    def w(o):return z.get(o,0)
    for R in combinations(range(n),3):
        Q=[v for v in range(n) if v not in R]
        assert abs(sum((-1)**i*w(tuple(sorted(R+(x,)))) for i,x in enumerate(Q)))<=1
    def chain(T):
        absent=[sum(1<<v for v in t) for t in faces if t not in T]
        return [o for o in omitted if all(f&sum(1<<v for v in o) for f in absent)]
    # Compute each omitted mask just once in a faster equivalent version of the simplex test.
    def chain(T):
        absent=[sum(1<<v for v in t) for t in faces if t not in T]
        result=[]
        for o in omitted:
            p=sum(1<<v for v in o)
            if all(f&p for f in absent):result.append(o)
        return result
    ca,cb=chain(A),chain(B)
    assert len(ca)==len(cb)==comb(L+3,4)
    assert sum(map(w,ca))==wa and sum(map(w,cb))==wb
    lower=wb-wa;upper=2*k-(2*L*k+n-1)//n
    assert max(sum(v in t for t in A)+sum(v in t for t in B) for v in range(n))==2*k-upper
    assert lower<=upper
    print(n,2*L-2,"lower",lower,"upper",upper,"integer weights",len(z),"circuit inequalities",comb(n,3))
if __name__=="__main__":
    for row in DATA:
        if len(sys.argv)==1 or row[0] in map(int,sys.argv[1:]):verify(row)
