# Literal exact even-parent witnesses and graph-targeted neighbors.
from check_regular_border_agent60 import B,count,delete,period

P24='2bb050be383e85234b2c1adb0332d420dd90917e2c3b20dbc822763155551770a382cb3d4a1078e31a18f0ce1710ee6062bd23c8e3183b2e46c15555'
P42='10e9b245ce0e0f905b1e353a110bf217b413cc623342d1b59409e27320770bd702e9852935939d881e12b1c63c226dc074cb1555520d6718acd0d0f60a72d3a352207f12b7823cc913381e27a6806d1b310bb07eb01d64a163a636e442d2172c93c119ec0b8c72aaaa'
P46='098e71847e0d58e2f131246a71369c297910399b14ed4271c632ea12a7d03bc061e5a41d8b10df051472b1a1bc3231d341cb01eba3689615555064db248bd0ea4d1f2321895b2396c16b620366728de81b2c931d5215be037c092da582e4720ef0a28b172527c3132e382c702d75394692aaaa'
P50A='30f293724c25d46039e517a5102f782712b0dc9c3143b2d8b11d171044ef328c723978242f92c31d263d40f70338bc11658d04ea71699a2a51d3dc901555530f163b18c1ae89036da2b5a201fb41b2170ec6c328371e4722e2b2088df314cb136b4181f61c32e193e80fb03347c229a4e08d5b2966515a2e3ec602aaaa'
P50B='087ce3086f3b1a113e0717c611b3190b47c0f2a932ee01961b1c4733d28c25e1c1d986298792e4ca14b3a129cb2cd15025bd3aa940ab5338366122f509fe004bcd3049f3725223d0b2bc9227326078bc0f15631dd0269272c8b33e14c1ad2c2e649164b61d8c528735216c71ce2a01a7e35568057a334399211fa06fd0'

P22='1b41b0fa5122f54117720d33c2e78217d24255993a9291cc96392a521e0f023b728cf1099ce34a3a1a6e83c1470646f14bc9278e2330dc'
P43='0729d05dcc04a7b1837a3074d1bb81336261d0c72e82e16e4325b1629c5c3249706d1b129f40b39a2c9e11dd3038a553e154138f20b16e0aecc085b7243b530b8e27742339192e0cb1d41d29d831a72916cac3186b09e27216f8073651c6d22ee30345aa3d2a8234f1'

def parse(s):
    assert len(s)%5==0
    return [int(s[i:i+5],16) for i in range(0,len(s),5)]
def parent(s):
    cs=parse(s);b=len(cs)
    assert all(0<=c<1<<18 and c.bit_count()==9 for c in cs)
    rows=[[c>>i&1 for c in cs] for i in range(18)]
    assert all(sum(r)==b//2 for r in rows)
    q=4*b//17
    H=set()
    for i,u in enumerate(rows):
        for j,v in enumerate(rows[:i]):
            x=sum(a==b==1 for a,b in zip(u,v));y=sum(a==b==0 for a,b in zip(u,v))
            assert x==y and x in (q,q+1)
            if x==q:H.add((j,i))
    assert count(cs,18)==B(18,b)
    return cs,H
def seeds():
    for s,j in ((P24,11),(P42,20),(P46,22),(P50A,24)):
        cs,H=parent(s);v=cs[j]
        assert all((v>>i&1)!=(v>>j&1) for i,j in H)
        yield cs[:j]+cs[j+1:]
        if len(cs)==42:yield cs
    cs,H=parent(P22);yield cs
    cs,H=parent(P43);v=0x1503f
    assert all((v>>i&1)==(v>>j&1) for i,j in H)
    yield cs+[v]
    cs,H=parent(P50B);v=0x15555
    assert all((v>>i&1)==(v>>j&1) for i,j in H)
    yield cs+[v]

if __name__=='__main__':
    expected={22:(2960,3330),43:(12576,14148),23:(3280,3690),41:(11376,12798),42:(11952,13446),45:(13840,15570),49:(16544,18612),51:(17984,20232)}
    for cs in seeds():
        b=len(cs);assert all(c.bit_count()==9 for c in cs)
        assert count(cs,18)==B(18,b)==expected[b][1]
        assert count(cs+period(),18)==B(18,b+34)
        for i in range(18):
            assert count(delete(cs,i),17)==B(17,b)==expected[b][0]
            assert count(delete(cs+period(),i),17)==B(17,b+34)
        print(b,*expected[b])
