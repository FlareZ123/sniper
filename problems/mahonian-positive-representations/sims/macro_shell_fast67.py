#!/usr/bin/env python3
"""Generate the three exact acceleration stages of macro_shell67.cpp.
Usage: python macro_shell_fast67.py 3 > /tmp/fast67.cpp
Compile with -DCHECK_KERNEL to compare 20 conditioned states to the original.
"""
from pathlib import Path
import sys
stage=int(sys.argv[1]) if len(sys.argv)>1 else 3
assert stage in (1,2,3)
p=Path(__file__).with_name('macro_shell67.cpp').read_text()
def replace(old,new):
    global p
    assert p.count(old)==1,old
    p=p.replace(old,new)
def insert(before,block):
    global p
    assert p.count(before)==1
    p=p.replace(before,block+before)
insert('void readmacro(',r'''// Outward-rounded integer triangular form: retain ALL points of the exact ellipsoid.
using I128=__int128_t;using U128=__uint128_t;
struct FastForm {array<array<long,M>,M>T{};array<long,M>off{},w{};U128 budget=0;};
long longint(const Z&z){assert(z.fits_slong_p());return z.get_si();}
long isqrt128(U128 x){long r=(long)sqrtl((long double)x);assert(r>=0&&r<(1L<<62));while(U128(r)*r>x)--r;while(U128(r+1)*(r+1)<=x)++r;return r;}
long floor128(I128 a,long b){assert(b>0);I128 x=a/b;if(a<0&&a%b)--x;assert(x>=LONG_MIN&&x<=LONG_MAX);return (long)x;}
long ceil128(I128 a,long b){return -floor128(-a,b);}
FastForm roundform(const Form&f){FastForm F;Z K=Z(1)<<30;Z kk=K*K;long es=0;for(int i=0;i<M;i++){Z u=kk*f.w[i];auto trunc=[&](const Z&a){Z z=root((u*a*a)/f.den);return longint(a<0?-z:z);};F.off[i]=trunc(f.off[i]);F.w[i]=1;I128 maxabs=abs(F.off[i]);for(int j=i;j<M;j++){F.T[i][j]=trunc(f.T[i][j]);maxabs+=I128(abs(F.T[i][j]))*53;}assert(F.T[i][i]>0&&maxabs<(I128(1)<<60));long e=1+53*(M-i);es+=e*e;}long e=isqrt128(es)+1;long b=longint(root((kk*f.budget)/f.den))+1;assert(b<(1L<<60));F.budget=U128(b+e)*(b+e);return F;}
FastForm fastnorm(int q){FastForm F;Z budget=norm.den*q;long b=longint(budget);assert(b>=0&&b<(1L<<60));F.budget=b;for(int i=0;i<M;i++){F.off[i]=longint(norm.off[i]);F.w[i]=longint(norm.w[i]);assert(F.w[i]>0);I128 mx=abs(F.off[i]);for(int j=i;j<M;j++){F.T[i][j]=longint(norm.T[i][j]);mx+=I128(abs(F.T[i][j]))*53;}assert(F.T[i][i]>0&&mx<(I128(1)<<28)&&F.w[i]<(1L<<30));}return F;}
bool fastrec(const State&s,const Lattice&lat,const FastForm&f,const FastForm&nf,YV&y,int k,U128 r0,U128 r1,int q,U key){macnodes++;if(k<0){if(r1!=0)return true;return fibre(s,lat,y,q,key);}I128 a=f.off[k],b=nf.off[k];for(int j=k+1;j<M;j++){a+=I128(f.T[k][j])*y[j];b+=I128(nf.T[k][j])*y[j];}long t0=isqrt128(r0/f.w[k]),t1=isqrt128(r1/nf.w[k]);long l=max({ceil128(-I128(t0)-a,f.T[k][k]),ceil128(-I128(t1)-b,nf.T[k][k]),-53L}),h=min({floor128(I128(t0)-a,f.T[k][k]),floor128(I128(t1)-b,nf.T[k][k]),53L});if(l>h)return true;for(long v=l;v<=h;v++){U k0=key|(U(v&1)<<k);if(!tail[k][k0>>k])continue;y[k]=v;I128 c0=I128(f.T[k][k])*v+a,c1=I128(nf.T[k][k])*v+b;U128 d0=U128(c0*c0)*f.w[k],d1=U128(c1*c1)*nf.w[k];assert(d0<=r0&&d1<=r1);if(!fastrec(s,lat,f,nf,y,k-1,r0-d0,r1-d1,q,k0))return false;}return true;}
''')
replace('Form f=project(u);YV y{};if(!macrorec(u,ul,f,y,M-1,f.budget,norm.den*q,q,0))return 2;', 'Form f=project(u);auto ff=roundform(f),nf=fastnorm(q);YV y{};if(!fastrec(u,ul,ff,nf,y,M-1,ff.budget,nf.budget,q,0))return 2;')
if stage>=2:
    insert('bool fibre(',r'''// Shared exact interval cuts on the residual fibre, before costly lattice pullbacks.
struct ScMod{U a,b;long off;};vector<ScMod>scmod;
void init_scmod(){for(auto&r:rows){ScMod s{0,0,r.off};for(auto[j,a]:r.r){if(a&1)s.a|=U(1)<<j;if(a&2)s.b|=U(1)<<j;}scmod.push_back(s);}}
struct Choice{int k;Basis b;};
bool rangefilter(const State&s,vector<Choice>&cand){
 DM A;DV b;double c=ratio(s.c,s.d);for(int i=0;i<N;i++){b[i]=ratio(s.b[i],s.d);for(int j=0;j<N;j++)A[i][j]=ratio(s.A[i][j],s.d);}vector<pair<long,int>>cuts;
 for(int k=0;k<(int)rows.size();k++){auto&r=rows[k];double m=r.off,v=0;for(auto[i,a]:r.r){m+=a*b[i];for(auto[j,z]:r.r)v+=double(a)*z*A[i][j];}double rad=sqrt(max(0.,c*v));if(isfinite(m)&&isfinite(rad)&&abs(m)+rad<INF){long lo=max(r.lo,(long)ceil(m-rad-1e-7)),hi=min(r.hi,(long)floor(m+rad+1e-7));if(hi-lo<3)cuts.emplace_back(hi-lo,k);}}
 sort(cuts.begin(),cuts.end());for(auto[_,i]:cuts){auto z=bound(s,rows[i]);if(z.lo>z.hi)return false;if(z.hi-z.lo>=3)continue;auto a=scmod[i];size_t n=0;for(auto&t:cand){U r=C[t.k].r;long v=a.off+__builtin_popcount(a.a&r)+2*__builtin_popcount(a.b&r);long l=z.lo+((v-z.lo)&1);if(l>z.hi)continue;if(l+2>z.hi&&!t.b.add(V(a.a)|(V(((l-v)&2)!=0)<<32)))continue;cand[n++]=t;}cand.resize(n);if(cand.empty())return false;}
 return true;
}
''')
    replace('vector<int>cand;Eq ce=eq(cr,0);','vector<Choice>cand;Eq ce=eq(cr,0);')
    replace('cand.push_back(k);}if(cand.empty())','cand.push_back({k,B});}if(cand.empty())')
    replace('macroextended++;for(int k:cand){Lattice nl;if(!paritylat(lt,C[k].r,C[k].b,nl))continue;', 'if(!rangefilter(st,cand)){parityprunes++;return true;}macroextended++;for(auto t:cand){int k=t.k;Lattice nl;if(!paritylat(lt,C[k].r,t.b,nl))continue;')
    replace('Row qr=readrow();initSlope(slope0);','Row qr=readrow();initSlope(slope0);init_scmod();')
if stage>=3:
    insert('// Shared exact interval cuts',r'''// Precompute the exact macro-conditioned ellipsoid once per slope pair.
struct StateKernel{ZM A;array<ZV,M+1>B;Z d,scale;Form f;};StateKernel sk;
void preparekernel(const State&s,const Form&f){sk.A=s.A;sk.B={};sk.B[M]=s.b;sk.d=s.d;sk.f=f;
 for(int k=M-1;k>=0;k--){auto&r=macroRows[k];ZV a{};for(int i=0;i<N;i++)for(auto[j,u]:r.r)addmul(a[i],sk.A[i][j],u);Z v=dot(r,a);assert(v>0);for(int j=0;j<=M;j++){Z w=-dot(r,sk.B[j]);if(j==k)w+=sk.d;if(j==M)w-=r.off*sk.d;for(int i=0;i<N;i++)sk.B[j][i]=v*sk.B[j][i]+a[i]*w;}for(int i=0;i<N;i++)for(int j=0;j<=i;j++){sk.A[i][j]=v*sk.A[i][j]-a[i]*a[j];if(j<i)sk.A[j][i]=sk.A[i][j];}sk.d*=v;Z g=sk.d;for(auto&r:sk.A)for(auto&u:r)mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),u.get_mpz_t());for(auto&r:sk.B)for(auto&u:r)mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),u.get_mpz_t());if(g>1){sk.d/=g;for(auto&r:sk.A)for(auto&u:r)u/=g;for(auto&r:sk.B)for(auto&u:r)u/=g;}}
 Z d=lcmz(sk.d,f.den),m=d/sk.d;sk.scale=d/f.den;sk.d=d;for(auto&r:sk.A)for(auto&u:r)u*=m;for(auto&r:sk.B)for(auto&u:r)u*=m;}
bool evalkernel(const YV&y,State&out){Z rem=sk.f.budget;for(int k=M-1;k>=0;k--){Z a=sk.f.off[k];for(int j=k;j<M;j++)addmul(a,sk.f.T[k][j],y[j]);rem-=sk.f.w[k]*a*a;}if(rem<0)return false;out.A=sk.A;out.b=sk.B[M];for(int j=0;j<M;j++)for(int i=0;i<N;i++)addmul(out.b[i],sk.B[j][i],y[j]);out.c=rem*sk.scale;out.d=sk.d;reduce(out);return true;}
''')
    replace('State st=s;Lattice lt=lat;for(int i=M-1;i>=0;i--){State next;Lattice nl;if(!cond(st,macroRows[i],y[i],next)||!condlat(lt,macroRows[i],y[i],nl)){maclatticeprunes++;return true;}st=move(next);lt=move(nl);}if(g){State next;Lattice nl;if(!cond(st,cr,0,next)||!condlat(lt,cr,0,nl)){cubicprunes++;return true;}st=move(next);lt=move(nl);}if(!rangefilter(st,cand)){parityprunes++;return true;}macroextended++;',r'''State st;if(!evalkernel(y,st)){maclatticeprunes++;return true;}
#ifdef CHECK_KERNEL
 static int checks=0;if(checks++<20){State t=s;for(int i=M-1;i>=0;i--){State u;assert(cond(t,macroRows[i],y[i],u));t=move(u);}assert(t.c*st.d==st.c*t.d);for(int i=0;i<N;i++){assert(t.b[i]*st.d==st.b[i]*t.d);for(int j=0;j<N;j++)assert(t.A[i][j]*st.d==st.A[i][j]*t.d);}if(checks==20)cerr<<"20 exact state kernel comparisons PASS\n";}
#endif
 if(g){State next;if(!cond(st,cr,0,next)){cubicprunes++;return true;}st=move(next);}if(!rangefilter(st,cand)){parityprunes++;return true;}Lattice lt=lat;for(int i=M-1;i>=0;i--){Lattice nl;if(!condlat(lt,macroRows[i],y[i],nl)){maclatticeprunes++;return true;}lt=move(nl);}if(g){Lattice nl;if(!condlat(lt,cr,0,nl)){cubicprunes++;return true;}lt=move(nl);}macroextended++;''')
    replace('Form f=project(u);auto ff=roundform(f)', 'Form f=project(u);preparekernel(u,f);auto ff=roundform(f)')
sys.stdout.write(p)
