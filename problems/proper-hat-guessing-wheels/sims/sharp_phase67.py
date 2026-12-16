#!/usr/bin/env python3
"""Compact phase certificates for exceptional non-tight sharp-path transitions."""
from math import gcd,isqrt
from sharp_multitrack67 import widths,get_perm
from sharp_prime67 import inverse,conjugate
from sharp_tight_bridge67 import bridge,cols,complement,cap
from sharp_reverse_bridge67 import reverse_bridge
from sharp_c2_bridge67 import bridge_c2
# s, original width w, blocked width d, chosen source width, gcd tracks,
# reduced modulus, then one phase offset per track.
DATA='''
33 78 55 78 3 22 0 0 5
48 114 80 114 3 32 0 4 6
60 136 105 136 4 30 0 4 11 12
72 160 129 129 3 96 0 15 25
75 170 132 170 5 30 0 4 6 10 13
78 186 130 186 3 52 0 18 14
80 176 145 145 5 64 0 8 13 20 21
84 200 141 200 4 42 0 6 12 18
84 183 154 183 3 112 0 23 39
93 222 155 222 3 62 0 9 14
100 216 185 216 4 50 0 6 13 19
102 225 184 225 3 136 0 24 34
108 232 201 232 4 54 0 7 14 21
114 249 208 249 3 152 0 46 40
114 247 210 210 3 76 0 15 26
123 294 205 294 3 82 0 24 43
126 273 232 232 4 63 0 38 5 48
138 330 230 330 3 92 0 9 38
138 297 256 297 3 184 0 43 64
140 301 260 301 7 80 0 8 15 20 28 35 34
150 325 276 276 6 50 0 3 5 7 13 16
150 321 280 321 3 200 0 48 95
154 329 288 288 4 77 0 46 15 64
165 370 294 370 5 66 0 5 18 24 31
165 355 306 355 5 132 0 15 28 51 59
165 351 310 351 3 220 0 46 71
168 402 280 402 3 112 0 21 28
168 368 306 368 8 42 0 22 4 29 11 35 15 41
171 384 304 384 6 57 0 22 9 38 45 17
172 392 301 392 4 86 0 21 30 42
174 416 291 416 4 87 0 56 28 83
174 369 328 369 3 232 0 44 74
175 371 330 371 7 100 0 8 16 23 31 39 47
180 385 336 385 5 144 0 137 13 30 53
180 381 340 381 3 240 0 43 87
'''
CERT={}
for line in DATA.strip().splitlines():
    s,w,d,src,g,h,*theta=map(int,line.split());CERT[s,w,d]=(src,g,h,theta)

CERT[175,380,322]=(380,10,35,[0,17,10,27,7,24,32,14,21,4])
TRACK={(175,380,322):[0,5,2,7,3,8,1,6,9,4]}

def check_phase(s,w,d,cert):
    src,g,h,theta=cert;dst=d if src==w else w;assert src in (w,d)
    q=4*s;n=q if src%2 else q//2;k0=src if src%2 else src//2
    assert g==gcd(k0,n) and h==n//g and len(theta)==g and all(0<=t<h for t in theta)
    k=k0//g;assert gcd(k,h)==1
    rho=TRACK.get((s,w,d),list(range(g)));assert sorted(rho)==list(range(g))
    mx=0
    for p in range(g):
        if dst%2==0 and g%2==0 and p%2:continue
        L=[(dst+g-1-(b-p)%g)//g for b in range(g)]
        assert sum(L)==dst
        for e in range(g):
            off=[theta[b]+k*(b<p)-(rho[b]<e) for b in range(g)]
            for z in range(h):
                value=sum((k*L[b]+(z+off[b])%h)//h for b in range(g));mx=max(mx,value)
                assert value<=s,(s,w,d,p,e,z,value)
    return mx

def phase_perm(s,w,d,O):
    cert=CERT[s,w,d];check_phase(s,w,d,cert)
    src,g,h,theta=cert;dst=d if src==w else w;q=4*s;k=src//g if src%2 else src//(2*g)
    p=[0]*q;rho=TRACK.get((s,w,d),list(range(g)))
    for j,x in enumerate(O[dst]):
        a,b=divmod(j,g);v=g*((k*a+theta[b])%h)+rho[b]
        if src%2==0:v=2*v+a//h
        p[x]=O[src][v]
    assert sorted(p)==list(range(q))
    return p if src==w else inverse(p)

def ordinary(s,w,d):
    g=gcd(gcd(w,d),s);S=s//g
    return any(gcd((x//g)//gcd(x//g,4),S)==1 for x in (w,d))

def schedule(s):
    q=4*s;W=widths(s);a=(1+isqrt(1+8*s))//2;tri=a*(a-1)==2*s;i=0;out=[]
    while i<len(W)-1:
        w,t=W[i:i+2];d=q-1-t
        if tri and a%2==0 and a>=4 and w==a*a and d==(a-1)**2 and i+2<len(W) and W[i+2]==t-1:
            out.append((i,'forward',a));i+=2;continue
        if tri and a%2 and a>=7 and w==a*a+2 and t==a*a and i+2<len(W) and q-1-W[i+2]==(a-1)**2:
            out.append((i,'reverse',a));i+=2;continue
        b=(isqrt(1+4*s)-1)//2; a2=b+1
        if b*a2==s and ((b%2 and b>=9) or (b%2==0 and b>=12)) and w==2*a2*a2 and d==2*b*b and i+2<len(W) and W[i+2]==t-2:
            out.append((i,'c2',a2));i+=2;continue
        if ordinary(s,w,d):out.append((i,'gcd',None))
        elif (s,w,d) in CERT:out.append((i,'phase',None))
        else:out.append((i,'missing',(w,d)))
        i+=1
    return W,out

def coverage():
    for (s,w,d),c in CERT.items():assert check_phase(s,w,d,c)<=s
    missing=[]
    for s in range(1,181):
        W,steps=schedule(s);bad=[x[2] for x in steps if x[1]=='missing']
        if bad:missing.append((s,bad))
    assert not missing,missing
    print('PASS 36 phase certificates plus c=1 and c=2 bridges; exact p_s for every s<=180.')

def selected_templates(q,needed):
    F={};O={};U=(1<<q)-1
    ev={r if r%2==0 else q-1-r for r in needed}
    for r in ev:
        ell=[(x+(r if x%2 else 0))%q for x in range(q)]
        C=[0]*q;M=(1<<(r+1))-1
        for x,y in enumerate(ell):C[y]=((M<<x)|(M>>(q-x)))&U
        F[r]=[C[x]^(1<<x) for x in range(q)]
        F[q-1-r]=[U^v for v in cols(C)]
        O[r]=[(j+1)%q for j in range(q)];O[q-1-r]=ell
    return F,O

def chain(s):
    q=4*s;W,steps=schedule(s);assert all(x[1]!='missing' for x in steps)
    F,O=selected_templates(q,set(W)|{q-1-w for w in W});L=[F[W[0]]];perm=list(range(q))
    for i,typ,a in steps:
        r,t=W[i:i+2];d=q-1-t
        if typ in ('forward','reverse','c2'):
            A,p={'forward':bridge,'reverse':reverse_bridge,'c2':bridge_c2}[typ](a,F,O);L.append(conjugate(A,perm));perm=[perm[x] for x in p];L.append(conjugate(F[W[i+2]],perm));continue
        p=get_perm(s,r,d,O) if typ=='gcd' else phase_perm(s,r,d,O)
        perm=[perm[x] for x in p];L.append(conjugate(F[t],perm))
    pi=[0]*q;r=2*s
    for j in range(2*s):
        for b in (0,1):pi[O[r][2*j+b]]=O[r][2*((j+b*s)%(2*s))+b]
    ip=inverse(perm);pi_actual=[perm[pi[ip[x]]] for x in range(q)]
    R=[conjugate(A,pi_actual) for A in L]
    for C in (L,R):
        for w,A in zip(W,C):
            assert all(m.bit_count()==w and not m>>i&1 for i,m in enumerate(A))
            assert all(m.bit_count()==w for m in cols(A))
        for A,B in zip(C,C[1:]):assert cap(A,complement(B))<=s
    assert all((x&y).bit_count()==s for x in L[-1] for y in R[-1])
    print('PASS full actual s=',s,'p_s=',2*len(W)+1,flush=True)
    return L,R
if __name__=='__main__':
    import sys
    coverage()
    for s in map(int,sys.argv[1:]):chain(s)
