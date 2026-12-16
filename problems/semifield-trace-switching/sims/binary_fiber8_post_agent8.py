#!/usr/bin/env python3
"""Reconstruct all minimum words from the low-info cyclic search output."""
import collections, re, sys
N=255
POLY=0x11d
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1; a<<=1
        if a&256:a^=POLY
    return z
def powf(a,b):
    z=1
    while b:
        if b&1:z=mul(z,a)
        a=mul(a,a);b>>=1
    return z
def trace(a):
    z=0
    for _ in range(8):z^=a;a=mul(a,a)
    assert z in (0,1)
    return z
M=[[mul(a,b) for b in range(256)]for a in range(256)]
P=[[powf(x,(1<<d)-1) for x in range(256)]for d in range(1,8)]
T=[trace(x) for x in range(256)]
S=[powf(2,(1<<d)-1) for d in range(1,8)]
def dec(c):return (c&1,*(c>>(1+8*i)&255 for i in range(7)))
def enc(a):return a[0]+sum(a[d]<<(1+8*(d-1))for d in range(1,8))
def rotate(a):return (a[0],*(M[a[i+1]][S[i]] for i in range(7)))
def frob(a):return (a[0],*(M[x][x]for x in a[1:]))
def inv(a):return (a[0],*(powf(a[8-i],1<<i)for i in range(1,8)))
def orbit(a):
    z=set();b=a
    while b not in z:z.add(b);b=rotate(b)
    assert b==a and 255%len(z)==0
    return z
def canon(a):return min(orbit(a),key=enc)
def rank(a):
    # Precompute the columns of the nonscalar linear map in the polynomial basis.
    cols=[]
    for i in range(8):
        x=1<<i;v=0
        for d in range(1,8):v^=M[a[d]][powf(x,1<<d)]
        cols.append(v)
    best=8
    for gamma in range(256):
        piv=[0]*8;r=0
        for i,v in enumerate(cols):
            v^=M[gamma][1<<i]
            while v:
                h=v.bit_length()-1
                if piv[h]:v^=piv[h]
                else:piv[h]=v;r+=1;break
        best=min(best,r)
    return best
def weight(a):
    w=0
    for x in range(1,256):
        v=0
        for i in range(7):v^=M[a[i+1]][P[i][x]]
        w+=T[v]^a[0]
    return w
def main(path):
    log=open(path).read();assert re.search(r'COMPLETE count=945931970287 best=56 hits=2319',log)
    words=[];infos=set()
    for ln in log.splitlines():
        m=re.match(r'WITNESS (\d+) info=([0-9a-f]+) coeff=([0-9a-f]+) c=(\d+) a=(.*),$',ln)
        if not m:continue
        w=int(m[1]); info=int(m[2],16); coeff=int(m[3],16);a=tuple([int(m[4]),*map(int,m[5].split(','))])
        assert w==56 and enc(a)==coeff and info.bit_count()<=12 and info not in infos
        infos.add(info);assert weight(a)==w
        # Independently recompute the 57-position information mask.
        z=0;x=1
        for t in range(57):
            v=0
            for i in range(7):v^=M[a[i+1]][P[i][x]]
            z|=(T[v]^a[0])<<t;x=M[x][2]
        assert z==info
        words.append(a)
    assert len(words)==2319 and len(set(words))==len(words)
    reps={canon(a) for a in words};allwords=set();rankhist=collections.Counter();ranks={}
    for a in sorted(reps,key=enc):
        o=orbit(a); assert not allwords.intersection(o);allwords.update(o)
        r=rank(a);rankhist[r]+=len(o);ranks[a]=r
    # Every cyclic orbit word of low information weight must appear in exact log.
    exactlog=set(words);recovered=0
    for a in allwords:
        x=1;vwt=0
        for _ in range(57):
            v=0
            for i in range(7):v^=M[a[i+1]][P[i][x]]
            vwt+=T[v]^a[0];x=M[x][2]
        if vwt<=12:assert a in exactlog;recovered+=1
    assert recovered==len(words)
    print('cyclic orbits',len(reps),'all minimizers',len(allwords),'rank histogram',dict(sorted(rankhist.items())),'all low-info hits recovered',recovered)
    unseen=set(reps);groups=[]
    while unseen:
        a=min(unseen,key=enc);group=set();b=a
        for _ in range(8):group.add(canon(b));group.add(canon(inv(b)));b=frob(b)
        assert group<=reps and all(ranks[x]==ranks[a]for x in group)
        assert group<=unseen;unseen-=group
        groups.append((a,len(group),sum(len(orbit(x))for x in group),ranks[a]))
    print('scaling/Frobenius/inversion orbits',len(groups))
    for a,g,w,r in groups:print('rep',a,'cyclic orbits',g,'words',w,'rank',r)
if __name__=='__main__':main(sys.argv[1])
