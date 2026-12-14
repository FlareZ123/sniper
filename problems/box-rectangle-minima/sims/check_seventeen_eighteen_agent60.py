"""Literal exact witnesses for 17/18-row rectangle minima (Agent 60)."""
from itertools import combinations
from math import comb

HEX = {
    "18": "2c2bc10d9e2a1b326c2b0d85702bcd179b014367215e619ea139b0a0367a2cf503a86c350d9336151e6c20f50d",
    "19": "27a860f50d1ea193d4323a86c350d92a1b3143672864f10d9e2193d0367a064f50c9ea193d4327a82cf5019ea113d43",
    "20": "1ea341a1f81532d287553326930f1a04dcd2dcb003adc2992e37d4019b832ea43037a6261b310c770c6ea350d60f41b3a48d",
    "24": "1ea8338b4c1d5c43948b0c67a2e859073ca20dda3707432da22d9232be60346471a51e0356d00af72c3ac1583e06cad233170be9415f111a1f1312b9",
    "28": "29b311a5b826d162e5c8330f439d84146b50d97800bde1b60b11c6b02d6d1e3453c1533466c288af1119f2965607cd135b88033e63aac10f21d260bb257231f8260cee232e1a",
    "32": "14ea9205771c18f10d7c27b223861b2a9d81e36428ae52d319115e32d4e10b1d5350b62669c3e06a31f480be313388d023af03a4f0cf863b42c053f809c3e19ad20ecca32792176541e9313485727d03",
    "40": "187171958e3483d0ccd624d272bc13345780a8be0f568034bd1d0e331b2a213f201df13885d32556364ca2d42b27992223cd391e414f891aeb00c33e26aa61fb100a3cb3e63005f582d2d12227b0e9653a98929e4c13a4e10ee3178471529d137252f684",
    "42": "10cbb134751879a3538915e51163b409a9d1bb501dd2221d3c0a787369a82b8c30687b30ccd24ed22fc0c3823e0768d3c01f0592f0936b3ae24332a314b47139960caec217782674a0d6e42d5913324e2ea313d0e21f41a22f231adc8219d62e1550a1f938565064f6",
    "44": "3ce1826c6628c7a2f8703452b23d073cb8121c9d2b2aa30b35389962a4b5361ac1641f052b71d1360ea2b0d72c13f441e4cc3316a21a7c0afa12f245316e105dac2c35c3b286198e9057ca089cf17899206db14ad6186673555126bc213e1a0b79212b39061f30b15d1a5f01dc43",
    "46": "19a473ab210cb9300df63a09e22bca0ad7421ec6072e311e5c2e6c12863729f880e4ec23d611cc53378b025c39348ad2d3682416f0f98639585157260275b16b8505c8f1312f1ec49166b20cb3c131d93b8322785a3059b3c1d43c562277142a21f10bf832e2c1f50a096b9192ea352550b0f5",
    "48": "1c49d2a715178171626e10d6d0de2538a711f4610ae3a11ec60b89b3a7212e057218e71935a385362d694338993a9c4155d439e4213d1a1334d302be24d7817b30276a22570b0f1e223a743e02e2593c0ead810db30cc4f34aa9364d83d1831cb8c023d72274b234ec093ad094f90ada62d94a043f326f81",
    "50": "283f8164d60e6352aea2281f608cdb0951f2714e309ad07c7831d490cf4614b2e26e0e3ac8a1f2983e9811b2cc057aa112e731d7016ac51bb123061f29a1d274c91b4630d9e81f9140c7a52c8d63959412c7c2613b2b34a347512d8653d2431237323a35270b303d871a52d3c6381c86b150be02bd9227e405f9131ea2"
}

HEX17 = {
    "17": "1a3171462f08c5f118b60317d062da0c5b418b68117d102fa305b460b68c16d180fa311b4621e8c51d18b",
    "22": "02f611f6c014e1609397026cf1c7a21156c17319110f30c9ca0e12f0c47519a2b178470bd521ac9905d8d0743a1835c0baa404af8129b4",
    "26": "05f881d31618cb2146d90d05b1b4e10e7310cde4169431992901c5715a650ee0600f7a0ba9112d1d1742a0c1af022af033f2117870b54c161d41827c078bc1aaca",
    "45": "146d1155430b3c90e55310ab30d2a613b161586d1b51601de20992b15c9c029f8154ea1e80b0849f0da5a1b0cc06c2f01f191cb810945d18b460f896122cf171710476e0327718e390e63a02ec3185a70539512c741670c1c9741a1b803da51b660113ba0fea008fcc069da0c0f50632d",
    "49": "00f370f7800742f05b2c1d03309ad1085ce11ae21f91803ce90e2d218674029f60ad3a1225e1a0bb189cd0874b1cc8614c4f0909f0d31d0cea30ea65174531d168030ed1ab26078561b92306b8b11d1a09dd4146bc061b511abc0c879125950b64e13e0514dc1143ea017711b6a81235906e98055f2153871e564"
}

def bound(a,b):
    k=(a+1)//2; v=a*(a-1); t=comb(a//2,2)+comb(k,2)
    q,r=divmod(b*t,v)
    D=(k-1)*(b-1)//2-(2*k-1)*q
    h=max(0,-D,D-k) if b%2 else 0
    return v*comb(q,2)+q*r+((k-1)*h if a%2 else k*h+k*h%2)

def counts(a,cols):
    return [sum((u>>i&1)==(u>>j&1)==c for u in cols)
            for i,j in combinations(range(a),2) for c in (0,1)]

def count(a,cols):
    return sum(comb(n,2) for n in counts(a,cols))

def delete(cols,i):
    return [(u&((1<<i)-1))|((u>>(i+1))<<i) for u in cols]

def period():
    qr={i*i%17 for i in range(1,17)}
    p=[]
    for a in range(17):
        u=(1<<17)|sum(1<<i for i in range(17) if (i-a)%17 in qr)
        p.extend((u,(u^(1<<17))|(1<<a)))
    return p

def seeds():
    p=period()
    w={int(b):[int(s[i:i+5],16) for i in range(0,len(s),5)]
       for b,s in HEX.items()}
    w.update({b:(p*2)[:b] for b in (33,34,35)})
    w[36]=p+[p[0],((1<<18)-1)^p[0]]
    return w

def main():
    p=period()
    assert len(p)==34 and all(u.bit_count()==9 for u in p)
    assert set(counts(18,p))=={8}
    for i in range(18):
        assert set(counts(17,delete(p,i)))=={8}
    for b,w in sorted(seeds().items()):
        assert len(w)==b and all(u.bit_count()==9 and 0<=u<1<<18 for u in w)
        gap=count(18,w)-bound(18,b)
        assert gap==(2 if b==42 else 0), (b,gap)
        good=[i for i in range(18) if count(17,delete(w,i))==bound(17,b)]
        assert good, b
        for i in good:
            assert count(17,delete(w+p,i))==bound(17,b+34)
        assert count(18,w+p)-bound(18,b+34)==gap
        print(b,gap,good)

def check_direct17():
    p=delete(period(),17)
    for bs,s in sorted(HEX17.items(),key=lambda z:int(z[0])):
        b=int(bs)
        w=[int(s[i:i+5],16) for i in range(0,len(s),5)]
        assert len(w)==b and all(0<=u<1<<17 and u.bit_count() in (8,9) for u in w)
        assert count(17,w)==bound(17,b)
        assert count(17,w+p)==bound(17,b+34)
        print("direct17",b,0)

if __name__=="__main__":
    main()
    check_direct17()
