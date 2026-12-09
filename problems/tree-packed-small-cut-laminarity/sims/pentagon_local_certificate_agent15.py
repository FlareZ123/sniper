"""Exact local interface certificate for nonpure hub-free pentagons.
Only integer Kruskal computations and rational arithmetic are used.
The literal type table is the previously certified core table.
"""
from fractions import Fraction
from itertools import combinations, product
from pentagon_core_agent29 import TABLE, atom_masks, cross, mst

# Per type: three entries for L containing S's inside, L containing S's
# outside, and L splitting both. x + weights is an infeasibility witness.
# Otherwise d+weights for lower bounds on exterior crossings and atom boundary;
# if boundary lower bound = 4/3 and exterior = 2/3, add two edge-marginal
# lower bounds and one edge-crossing lower bound, each prefixed by neighbour index.
DATA = '''
S 0
0000121 x1210111 10000110:10110120 x1210111
0000211 x1111111 11110110:10110111 x0001111
0001120 x1100011 10001010:11000010 x1100011
0001200 11210010:11210010 x1100011 x1100011
0002100 x1210111 x1100011 x0011011
0011120 11000010:10010010 x1000111 x1000111
0012001 12100110:10000010:211100000:410000110:212100110 20010120:10000010:221100011:420110221:410000110 x1000111
0021001 11210010:10000010:121010011:311100000:311210010 20010120:10000010:122010322:321100011:110010010 x0110011
0111121 10100010:30123120 x1101211 x1101211
0111201 x0100111 10100010:10100010 x0001111
0120002 11001210:11000111:111000100:311100000:111001210 10101120:22100110:121000111:321201021:310001010 x0001111
0210002 12100110:11100110:021200121:211000100:212100110 10100010:11001200:021201210:210000011:010100010 x1100011
0211110 x1000111 x1101211 x1000111
2000011 x1111111 31202130:31103220 x0110011
2000111 21120231:10000110 x0100111 x0110011
2011110 x1000111 11001210:11001210 x1000111
S 0,1
00001201 x1210111 20121120:21121110 x1210111
00002101 x1111111 10000110:30231120 x1000111
00011200 x1100011 21001020:11000010 x1100011
00012000 11210010:11210010 x1100011 x1100011
00111200 x1010011 x1000111 x1010011
00120002 12100110:10000010:211100000:410000110:212100110 20010120:10000010:210000011:410000110:410000110 x1000111
00210002 11210010:10000010:110010010:311100000:311210010 20010120:10000010:110010010:321100011:110010010 x0110011
01000020 x2110111 10010010:11110110 x2110111
01100021 x1100011 20101020:20101020 x1100011
01110021 x0100111 x0100111 x0100111
01111120 x1000111 x1111111 x1000111
01111211 x0110011 x1101211 x0110011
01112011 x0110011 x0110011 x0110011
02000010 x1111111 10010010:32011320 x0121022
02100001 12100110:12100110 x1100011 x1100011
02111100 x1010011 x1000111 x0011011
20001101 10000110:10000110 x0100111 x0110011
20111100 x1000111 41031240:21011220 x1000111
S 0,2
00001200 x1210111 10000110:10110120 x1210111
00002100 x1111111 10000110:30231120 x0001111
00011202 x1100011 21001020:11000010 x1100011
00012002 11210010:11210010 x1100011 x1100011
00100020 x1211011 10001010:22101210 x1211011
00110021 x0110011 20010120:10000110 x0110011
00111121 x1000111 x1000111 x0011011
00111212 x0011011 x1000111 x0011011
00200010 x1101211 10001010:11101011 x0012122
00210001 11210010:11210010 x0110011 x0110011
01000020 10000010:11001211 x1201211 10000000:11101211
01111210 x0212111 10000010:10112110 10000000:10112111
02100010 22101120:10001010 x0101011 x1100011
02111111 x0011011 10000010:10000010 x1000111
20001100 10000110:10000110 x0100111 x0100111
20111111 x1000111 21100120:10000010 x1000111
S 0,1,2
000012001 x1210111 10111110:30132120 x1210111
000021001 x0112111 10000110:10121010 x0001111
000112000 x1100011 21001020:21001020 x1100011
000120000 11210010:11210010 x1100011 x1100011
001000020 x1211011 22101120:33101220 x1211011
001100021 x0110011 10111110:20010120 x0110011
001111022 x1000111 x1010011 x1000111
001112012 x1010011 x0011011 x0011011
002000010 x1111111 10001010:22101120 x0001111
002100001 11210010:11210010 x0110011 x0110011
010000202 x1111111 x0011011 x0011011
011000210 x0101011 x0101011 x1100011
011100211 x0100111 x0110011 x0110011
011111212 x1000111 x1121011 x1000111
021000010 10001010:10001010 x1100011 x1100011
021111012 x1000111 x1000111 x1000111
200011001 10000110:10000110 x0100111 x0110011
201111012 x0011011 x0011011 x0011011
'''
PATTERNS = (
    frozenset(((1,1),(0,1),(0,0))),
    frozenset(((1,1),(0,1),(1,0))),
    frozenset(product((0,1), repeat=2)),
)
SPECIAL = {'01000020': {0,2}, '01111210': {1,2},
           '02111111': {1}, '20111111': {1}}
PAIR = {97:'00110111',98:'12002110',100:'12000112',
        113:'00110111',114:'00001111',116:'01000111'}


def parse():
    D={}
    for row in DATA.strip().splitlines():
        t,*rest=row.split()
        if t=='S':
            S=tuple(map(int,rest[0].split(',')))
            assert S not in D
            D[S]={}
        else:
            assert len(rest)==3 and t not in D[S]
            D[S][t]=rest
    return D


def signature(A,a,pat):
    return tuple(x|(u<<5)|(l<<6) for x,p in zip(A,a)
                 for u,l in (pat if p==2 else [(p,0)]))


def lower(P,code,obj):
    d,*lam=map(int,code)
    assert d>0 and len(lam)==7
    # Nonnegative edge weights even on the refined projection; no assumption
    # that the refined signature atoms induce connected trees is needed.
    es=sorted((d*obj(p,q)+sum(lam[i] for i in range(7) if (p^q)>>i&1),u,v)
              for u,p in enumerate(P) for v,q in enumerate(P) if u<v)
    parent=list(range(len(P)))
    def root(i):
        while i!=parent[i]:i=parent[i]
        return i
    total=used=0
    for w,u,v in es:
        assert w>=0
        u,v=root(u),root(v)
        if u!=v:parent[u]=v;total+=w;used+=1
    assert used==len(P)-1
    return Fraction(3*total-5*sum(lam),3*d)


def exclude(P,code):
    lam=tuple(map(int,code))
    assert 3*mst(P,lam)>5*sum(lam)


def verify():
    D=parse(); counts=[0,0,0,0]
    for S,row in D.items():
        A=atom_masks(S)
        assert set(row)=={t for t in TABLE[S].split() if '2' in t[:-1]}
        active={}; weak={}
        for t,entries in row.items():
            a=tuple(map(int,t[:-1])); j=a.index(2); X=A[j]
            for k,(pat,code) in enumerate(zip(PATTERNS,entries)):
                P=signature(A,a,pat)
                if code[0]=='x':
                    exclude(P,code[1:]);counts[0]+=1;continue
                active.setdefault(t,set()).add(k)
                pieces=code.split(':')
                def bd(p,q):return int(((p&31)==X)!=((q&31)==X))
                def ext(p,q):return bd(p,q)*((p^q)>>6&1)
                e,b=lower(P,pieces[0],ext),lower(P,pieces[1],bd)
                if S==(0,2) and t in SPECIAL:
                    assert k in SPECIAL[t] and len(pieces)==2
                    if t in ('01000020','01111210'):
                        assert b>=2 and (e>=Fraction(1,3) if k!=2 else b>=Fraction(7,3))
                    else:assert k==1 and e>=Fraction(1,3) and b>=Fraction(4,3)
                    counts[3]+=1;continue
                assert e>=Fraction(2,3) and b>=Fraction(4,3)
                if b>Fraction(4,3):
                    assert b>=Fraction(5,3) and len(pieces)==2;counts[1]+=1;continue
                assert len(pieces)==5 and j<5
                inds=[int(p[0]) for p in pieces[2:4]]
                assert set(inds)=={(j-1)%5,(j+1)%5}
                for p in pieces[2:4]:
                    i=int(p[0]);Y=A[i]
                    assert lower(P,p[1:],lambda x,y:int({x&31,y&31}=={X,Y}))>=Fraction(2,3)
                p=pieces[4];i=int(p[0]);Y=A[i]
                assert i in inds and lower(P,p[1:],lambda x,y:int({x&31,y&31}=={X,Y})*((x^y)>>6&1))>=Fraction(2,3)
                weak.setdefault(j,set()).add(t);counts[2]+=1
        # All local vertices see at most two colours. In the 4/3-boundary
        # case no strict type can occur. The only weak two-colour pair is Q2
        # for S=(0,), and six possible compatible joint signatures are excluded.
        for j in range(len(A)):
            assert len({t[-1] for t in active if t[j]=='2'})<=2
        for j,T in weak.items():
            for ta,tb in combinations(sorted(T),2):
                if ta[-1]==tb[-1]:continue
                assert S==(0,) and (ta,tb)==('0021001','0120002')
                a,b=tuple(map(int,ta[:-1])),tuple(map(int,tb[:-1]))
                out=tuple(x|(u<<5)|(v<<6) for x,u,v in zip(A,a,b) if u!=2)
                seen=set()
                for m in range(1,256):
                    J=[(k&1,k>>1&1,k>>2&1) for k in range(8) if m>>k&1]
                    if not any(frozenset((u,l) for u,v,l in J)==PATTERNS[k] for k in active[ta]):continue
                    if not any(frozenset((v,l) for u,v,l in J)==PATTERNS[k] for k in active[tb]):continue
                    P=out+tuple(A[j]|(u<<5)|(v<<6)|(l<<7) for u,v,l in J)
                    if cross(P,5,6):continue # triangle with the local cut
                    exclude(P,PAIR[m]);seen.add(m)
                assert seen==set(PAIR)
        if S==(0,2):
            assert {t for t in active if t in SPECIAL}==set(SPECIAL)
            assert all(active[t]==SPECIAL[t] for t in SPECIAL)
        print(S,'active types',len(active),'weak atoms',weak)
    assert counts==[146,40,12,6],counts
    print('PASS: infeasible, strict rigid, weak rigid, exceptional',counts)

if __name__=='__main__':verify()
