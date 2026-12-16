"""Exact finite certificate for the affine Cayley rank-four construction.
No external dependencies. It checks weighted connected cuts, all 78 uniform
Euler endpoint certificates, and 9 perturbed endpoint certificates. The
exponentially large Cayley graph is proved correct symbolically, not built.
"""
from collections import deque

M = 78
K = 10000
R, S = 28+37*K, 31+41*K
P = R+S
L = 41*R+37*S
CUTS = [
 ("297168abd14cabb5d46b", "04210124061f0124160e010f13032503221b0a0124012405200d1804210223081d081d042105130d03222505140c150808160a052203251a0b1312252401011f051b05052302160f1806070d0c0c24011d08011c0824011f06"),
 ("14da5a635b5acd6b3469", "0517092005081d16050a05051b012414110322250a1803250322061f0124180c0124010322190c01240d180f160d181d0824010223011f052401131212050e01180c1f062401252401140a0722032511141114011d070f1105"),
 ("2b5b3712ab474998bb1d", "05200e17061f1f06051f01061f22030e1702230a0d0e250124051d031c0504110c080421012425012408051824011d08160a05240103220a0a11011212041b0603221f062401250c19190c0d181c0918080525240121042401"),
 ("1a50d3ab294b6ed9c59d", "0322250d181b0a250322061c0305051b2104071e15100124042101240124190c1b0a022310150f1612130124121102180706011113011f0523022524012524010124130b0724010d180f080e011f050c14050a1605170e160f"),
 ("246e6752add7a1723b15", "25032205051b051010012425170e11141805081c0504220301240c0f0a1d0503071e21041015012402230322252401240101242401180d190507031b07111424010d182401240125011f050c191d080124240106140b1a0605"),
 ("293346b636ac9bb99333", "2503220124091c1d0503050e1218090403222501240421012404210223180d0421032213050d180d10150a1a012522031f0624010c051424010f162401012411070d2401251b05052401200501081c160708011c081f060f16"),
]
TARGETS = {1:(3,4,5), 2:(9,10,11), 39:(15,16,17)}

def neighbors(u):
    i, rem = divmod(u,39)
    x,j=divmod(rem,3)
    d=(0,1,4)[j]
    return sorted([39*i+3*x+k for k in range(3) if k!=j]+[39*(1-i)+3*((x+(1-2*i)*d)%13)+j])

H=[neighbors(u) for u in range(M)]

def validate_cut(mask, data):
    plus={v for v in range(M) if (int(mask,16)>>v)&1}
    assert len(plus)==41 and 0 in plus
    edges=[(u,v) for u in sorted(plus) for v in H[u] if v not in plus]
    w=bytes.fromhex(data)
    assert len(edges)==len(w) and all(w)
    sums=[0]*M; adj=[[] for _ in range(M)]
    for i,((u,v),weight) in enumerate(zip(edges,w)):
        sums[u]+=weight;sums[v]+=weight
        adj[u].append((v,i));adj[v].append((u,i))
    assert sums==[37 if v in plus else 41 for v in range(M)]
    parent={0:(None,None)}; order=[0]
    for u in order:
        for v,i in adj[u]:
            if v not in parent:parent[v]=(u,i);order.append(v)
    assert len(order)==M
    return plus,edges,list(w),parent,order


def euler_certificate(cut,g,f=None):
    plus,edges,w,parent,order=cut
    assert 0 in plus and g in plus and (f is None or f in plus)
    visits=[(R if u in plus else S) if f is None else
            (R-77 if u==f else R+1 if u in plus else S-1) for u in range(M)]
    degree=[2*visits[u]-(u==0)-(u==g) for u in range(M)]
    mass=[2*K*x for x in w]
    demand=degree[:]
    for (u,v),x in zip(edges,mass):demand[u]-=x;demand[v]-=x
    assert sum(demand[u] for u in plus)==sum(demand[u] for u in range(M) if u not in plus)
    bound=sum(map(abs,demand)); assert bound<2*K
    for u in reversed(order[1:]):
        v,i=parent[u];x=demand[u];assert abs(x)<=bound
        mass[i]+=x;demand[v]-=x;demand[u]=0
    assert not any(demand) and all(x>0 for x in mass)
    test=[0]*M
    for (u,v),x in zip(edges,mass):test[u]+=x;test[v]+=x
    assert test==degree
    assert sum(mass)==sum(visits)-1
    signed=[x if u in plus else -x for u,x in enumerate(visits)]
    assert sum(signed)==1
    assert sum(visits)==L-(74 if f is not None else 0)
    assert [x%P for x in signed]==([R]*M if f is None else [R-77 if u==f else R+1 for u in range(M)])
    return max(abs(x-2*K*y) for x,y in zip(mass,w))


def main():
    assert R>77 and 41*R-37*S==1 and M*R==37*P+1
    assert H[0]==list(TARGETS)
    assert all(len(set(H[u]))==3 and u not in H[u] and all(u in H[v] for v in H[u]) for u in range(M))
    C=[validate_cut(*c) for c in CUTS]
    mx=0
    for g in range(M):
        cut=next(c for c in C if g in c[0]);mx=max(mx,euler_certificate(cut,g))
    for f,tri in TARGETS.items():
        assert len(set(tri))==3 and all(v in H[u] for u in tri for v in tri if u!=v)
        for g in tri:
            cut=next(c for c in C if f in c[0] and g in c[0]);mx=max(mx,euler_certificate(cut,g,f))
    print('PASS: 6 positive connected cuts; 78 uniform + 9 forced-positive Euler certificates')
    print('maximum absolute tree correction:',mx)
    print('modulus:',P,'uniform switches:',L,'perturbed switches:',L-74)
    print('Cayley order = 156 * %d^77; subdivision order = 468 * %d^77'%(P,P))

if __name__=='__main__':main()
