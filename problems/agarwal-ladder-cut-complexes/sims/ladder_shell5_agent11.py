#!/usr/bin/env python3
"""All-order k=5 shelling construction and exhaustive independent replay.
Uses finite literal certificates only for n=5; no search in verification.
Usage: python3 ladder_shell5_agent11.py [max_n] (default 13).
"""
from itertools import combinations
import sys
from ladder_shell4_agent11 import graph, connected, mask

CERT5 = [
    [
        230, 678, 167, 182, 436, 482, 454, 614, 806, 310, 458, 421, 422, 805, 302, 677, 229, 902,
        662, 398, 790, 397, 227, 358, 370, 412, 307, 598, 242, 214, 484, 932, 433, 916, 866, 626,
        812, 158, 295, 428, 143, 203, 406, 868, 151, 466, 110, 357, 206, 179, 109, 460, 653, 661,
        611, 620, 618, 563, 211, 566, 820, 908, 403, 913, 716, 817, 659, 796, 286, 818, 405, 964,
        668, 844, 241, 314, 283, 824, 710, 334, 872, 809, 613, 409, 625, 793, 199, 346, 342, 118,
        391, 155, 572, 364, 355, 440, 787, 856, 551, 632, 115, 968, 362, 920, 628, 590, 218, 434,
        316, 602, 617, 472, 313, 709, 838, 361, 794, 728, 713, 107, 457, 425, 595, 740, 665, 841,
        666, 395, 803, 79, 410, 589, 539, 865, 205, 185, 157, 569, 233, 583, 419, 557, 217, 91, 541,
        103, 565, 426, 345, 914, 604, 597, 721, 587, 681, 121, 601, 737, 905, 689,
    ],
    [
        806, 902, 551, 805, 868, 812, 454, 964, 484, 422, 428, 790, 932, 425, 358, 419, 453, 355,
        436, 391, 406, 460, 405, 310, 838, 397, 398, 403, 316, 295, 440, 364, 613, 433, 803, 566,
        614, 481, 820, 740, 421, 716, 434, 710, 410, 361, 583, 412, 103, 307, 118, 920, 916, 167,
        628, 242, 182, 905, 214, 179, 229, 472, 409, 457, 301, 908, 818, 211, 563, 158, 572, 866,
        787, 110, 844, 913, 227, 590, 796, 357, 620, 465, 626, 115, 230, 558, 809, 369, 589, 313,
        309, 155, 817, 668, 395, 283, 570, 690, 659, 611, 199, 914, 107, 824, 666, 872, 604, 654,
        794, 241, 968, 218, 233, 602, 109, 285, 738, 678, 865, 714, 333, 625, 542, 856, 618, 345,
        151, 601, 722, 539, 206, 728, 665, 205, 121, 79, 217, 91, 598, 595, 569, 587, 617, 841, 143,
        203, 185, 793, 157, 632, 713, 662,
    ],
]


def root_order(g,S,W,m):
    if m == 0:
        return
    C=W&set.union(*(g[v] for v in S)); I=W-C
    # Count boundary vertices first; with 2 selected at the initial singleton
    # root, the non-square (two-rail) pair comes first.
    for T in combinations(sorted(I),m):
        yield S|set(T)
    for r in range(1,min(len(C),m-1)+1):
        for U in sorted(combinations(sorted(C),r),
                        key=lambda U:(sum(bool((g[x]&g[y])-S) for x,y in combinations(U,2)),U)):
            yield from root_order(g,S|set(U),I,m-r)


def order5(n,t):
    assert n>=5 and t in (0,1)
    g=graph(n,t); V=set(range(2*n))
    if n==5:
        return list(CERT5[t])
    vs=[0]; rem=V-{0}
    while rem:
        w=min(w for w in rem if g[w]&set(vs)); vs.append(w);rem.remove(w)
    return [mask(B) for i,w in enumerate(vs) for B in root_order(g,{w},set(vs[i+1:]),4)]


def check(n,t):
    g=graph(n,t);N=2*n;order=order5(n,t)
    true={mask(S) for S in combinations(range(N),5) if not connected(g,S)}
    assert len(order)==len(set(order)) and set(order)==true
    seen=set(); incidence=[0]*N; previous=0
    for i,B in enumerate(order):
        bs=[v for v in range(N) if (B>>v)&1]
        good=[x for x in range(N) if not (B>>x)&1 and any((B^(1<<y))|(1<<x) in seen for y in bs)]
        covered=0
        for x in good: covered|=incidence[x]
        if covered!=previous:
            a=((previous&~covered)&-(previous&~covered)).bit_length()-1
            raise AssertionError((n,t,i,order[a],B,good))
        seen.add(B);bit=1<<i;previous|=bit
        for x in bs: incidence[x]|=bit
    return len(order),len(order)*(len(order)-1)//2


if __name__=='__main__':
    mx=int(sys.argv[1]) if len(sys.argv)>1 else 13
    total=pairs=0
    for n in range(5,mx+1):
        for t in (0,1):
            c,p=check(n,t);total+=c;pairs+=p
            print(n,t,c,p,flush=True)
    print('PASS',2*(mx-4),'graphs',total,'facets',pairs,'ordered facet pairs',flush=True)
