#!/usr/bin/env python3
"""Exact affine normal form, rank/completeness and candidate identification.
Run in sims: python marked_cut67.py generate; g++ -O3 -std=c++17 marked_cut67.cpp -o marked_cut67
./marked_cut67 verify; ./marked_cut67 0 6; python marked_cut67.py identify /tmp/seed67.txt
Seed packet from conditional_twin_seeds67.js. Requires numpy, sympy.
"""
from conditional_twin_search67 import *
import sympy as sp
import numpy as np
import sys
P4=(0,1,2,3,4,5,6,8,9,12,13,14,15)
EX=(0,10,11,12,17,18,19)
P5=(0,1,2,13,24,33)
T=sp.symbols('p0:20');a,b,c,d,e,f,g,h,i,j,k,l,m,s,H,L,C,U,R,V=T
G=[(a-2*k+h+j+H-L+d-2*l-e-f-g+2*m-1,k+l-m,-h+b+e,c,f),
   (a-2*k+h+j+H-L+d-2*l-e-g+2*m-1,k+l-m,-h+b+e,c,f),
   (a-2*k,k,b,c,j), (d-2*l,l,e,i,f), (-j+s-H+g-2*m,m,h,i,j), (g-2*m,m,h,i,j)]
Z=np.array([[[int(sp.expand(z).coeff(t)) for t in T]+[int(z.subs(dict.fromkeys(T,0)))] for z in g] for g in G],dtype=np.int64)

def data(w):
    a,d=w[0],w[-1];v=w[1:-1];m=len(v);A=sum(y<a for y in v);D=sum(y<d for y in v);x=1+sum(y<v[0] for y in v);ty=typ(a,v[0],d)
    W=tuple(sorted(v).index(y)+1 for y in v);M=mak(W)
    def cut(t):
        h=int(v[0]>t)+sum(y<t<z for y,z in zip(v,v[1:]));H=sum(y>z>t for y,z in zip(v,v[1:]));L=sum(t>y>z for y,z in zip(v,v[1:]));J=int(v[-1]<t)
        return h,H,L,J,m*J,A*J,D*J
    return M,m,A,D,x,ty,cut(a),cut(d)

def row(w):
    M,m,A,D,x,ty,ca,cd=data(w);h,H,L,J,_,_,_=cd
    z=np.array([1,m,A,D,x],dtype=np.int64)@Z[ty]
    z[13]+=h;z[14]+=H;z[15]+=L;z[16]+=J;z[17]+=m*J;z[18]+=sum(ca[:4]);z[19]+=ca[1]+D*J;z[20]+=M-D*J
    return z

def unrestricted(w):
    M,m,A,D,x,ty,ca,cd=data(w);b=[0]*30;b[5*ty:5*(ty+1)]=[1,m,A,D,x]
    return [M-mak(w)]+b+list(ca)+list(cd)

def matrix(n):
    W=list(permutations(range(1,n+1)));X=np.array([[raw(w)[j] for j in PIV] for w in W],dtype=np.int64);Y=np.array([row(w) for w in W],dtype=np.int64);M=np.array([mak(w) for w in W],dtype=np.int64)
    return W,X,Y,M

def generate():
    W,A,idx,Pinv,_=normalizer();Pinv=np.array(Pinv,dtype=np.int64)
    Q=np.array([unrestricted(w) for w in W]);Q0=Pinv@Q[idx];rs=[]
    for n in range(4,8):
        Wn,X,Y,M=matrix(n);R=np.array([unrestricted(w) for w in Wn])-X@Q0;rs.extend(R.tolist())
    assert modrank([r[1:] for r in rs])==24
    X=np.array([[f[j] for j in PIV] for f in A]);Y=np.array([row(w) for w in W]);Y[:,-1]-=np.array([mak(w) for w in W]);Q=Pinv@Y[idx];assert np.array_equal(X@Q,Y)
    np.savetxt('marked_cut_projection67.dat',Q,fmt='%d')
    assert modrank(Q[:,:20].tolist())==19
    W4,X4,Y4,M4=matrix(4);P=sp.Matrix(Y4[list(P4),:20].tolist()).col_join(sp.eye(20)[list(EX),:]);assert abs(P.det())==1
    Pi=P.inv();o=sp.Matrix(Y4[list(P4),20].tolist()+[0]*7);O=Pi.row_join(-Pi*o);np.savetxt('twocut_pivot67.dat',np.array(O.tolist(),dtype=np.int64),fmt='%d')
    with open('twocut67.dat','w') as F:
        print(13,7,file=F);print(*P4,file=F)
        for n in range(4,8):
            Wn,Xn,Yn,Mn=matrix(n);M=sp.Matrix(Yn[:,:20].tolist());B=sp.Matrix(Yn[:,20].tolist());Q=M*Pi;B=B-Q*o;Q=Q.row_join(B);assert all(t.q==1 for t in Q);assert all(q==0 for q in Q[:,18]);print(n,Q.rows,file=F);F.write('\n'.join(' '.join(map(str,r)) for r in Q.tolist())+'\n')
            if n==5:
                P5m=Q[list(P5),[13,14,15,16,17,19]];assert abs(P5m.det())==1;assert max(sum(map(abs,r)) for r in P5m.inv().tolist())<=5
                assert max(abs(r[-1])+6*sum(map(abs,r[:13])) for r in Q.tolist())<=194
    print('rank24 residual; 19-dimensional projection; S4/S5 integral minor; extra bound 1020 PASS')

def identify(path,packet='twocut_surv67_0_6.txt'):
    S=load_packet(path)
    for i,v in enumerate(['cdbcddabdac9dddcdccbcdbbbbcdcccdab','dcccccaceac9cdecccdbccbabbccdcccbc']):S[tuple(int(t,36)-12 for t in v)]=f'twin:{i}'
    assert len(S)==188
    P=np.loadtxt('twocut_pivot67.dat',dtype=np.int64);Q=np.loadtxt('marked_cut_projection67.dat',dtype=np.int64);rows=np.loadtxt(packet,dtype=np.int64,ndmin=2)
    assert rows.shape==(81,20);U=np.column_stack([rows,np.ones(len(rows),dtype=int)])@P.T;N=Q@np.column_stack([U,np.ones(len(U),dtype=int)]).T
    assert len(set(map(tuple,N.T)))==81 and all(tuple(x) in S for x in N.T)
    assert Counter(U[:,-1])=={0:48,1:32,-1:1}
    for x,u in sorted(zip(N.T,U),key=lambda p:tuple(p[0])):print(encode(x),'|',' '.join(map(str,u)),'|',S[tuple(x)])
    print('81 previously proved all-order laws, V=0 subspace exactly48',file=sys.stderr)
if __name__=='__main__':
    if sys.argv[1]=='generate':generate()
    else:identify(*sys.argv[2:])
