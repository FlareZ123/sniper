#!/usr/bin/env python3
"""Exact Chebyshev witness: input coefficient file on argv[1], raw moments on stdin.
Optional argv[2], argv[3]: strict integer lower and upper bounds on the form.
"""
import ast,sys,hashlib,struct,zlib,base64
# Permit large exact decimal integers for longer witnesses.
if hasattr(sys,"set_int_max_str_digits"):sys.set_int_max_str_digits(0)
p=open(sys.argv[1]).read().splitlines()
info=dict(x.split('=') for x in p[0].split())
A=int(info['A']);d=int(info['degree']);shift=int(info['shift'])
if p[1].startswith('D4z='):
    # First four entries are the initial differences of orders 0,1,2,3;
    # all remaining entries are the full fourth-difference row.
    D=list(struct.unpack('<'+'q'*(d+1),zlib.decompress(base64.b64decode(p[1][4:]))))
    C=D[4:]
    for h in reversed(D[:4]):
        v=[h]
        for x in C:v.append(v[-1]+x)
        C=v
else:
    C=ast.literal_eval(p[1].split('=',1)[1])
assert A>0 and shift>=0 and len(C)==d+1 and C[-1]
mode=int(info.get('mode',0));H=int(info.get('H',0));n=2*d+shift+1
assert mode in (0,1,2,3) and H>=0
extra=0 if mode==0 else (2 if mode==3 else 1)
M=list(map(int,sys.stdin))[:n+extra];assert len(M)==n+extra
B=(H+3)**(H+3);D=(H+1)**(H+1)
if mode==1:M=[B*M[i]-D*M[i+1] for i in range(n)]
if mode==2:M=[B*M[i]+D*M[i+1] for i in range(n)]
if mode==3:M=[B*B*M[i]-D*D*M[i+2] for i in range(n)]
U=[1];V=[-A,2];N=[]
for j in range(2*d+1):
    if j>=2:
        W=[0]*(j+1)
        for k,b in enumerate(V):W[k]-=2*A*b;W[k+1]+=4*b
        for k,b in enumerate(U):W[k]-=A*A*b
        U,V=V,W
    N.append(sum(x*y for x,y in zip(U if j==0 else V,M[shift:])))
S=[0]*(2*d+1)
for i,c in enumerate(C):
    for j,e in enumerate(C):S[i+j]+=c*e;S[abs(i-j)]+=c*e
num=sum(s*n*A**(2*d-i) for i,(s,n) in enumerate(zip(S,N)))
den=2*A**(2*d)
assert num<0
if len(sys.argv)==4:assert int(sys.argv[2])*den<num<int(sys.argv[3])*den
print('PASS',info,'floor',num//den,'ceil',-(-num//den),
      'bits',abs(num).bit_length(),den.bit_length(),'first6',M[:6])
print(hashlib.sha256(f'{num}/{den}'.encode()).hexdigest())
