// Independent modular determinant evaluator and exact Brown subresultant PRS.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <gmpxx.h>
using U=uint64_t; using V=std::vector<U>; using Z=mpz_class; using P=std::vector<Z>;
U mod;
U mul(U a,U b){return a*b%mod;}
U sub(U a,U b){return a>=b?a-b:a+mod-b;}
U pw(U a,U n){U r=1;for(;n;n/=2,a=mul(a,a))if(n%2)r=mul(r,a);return r;}
U det(std::vector<V> A){U out=1;int n=A.size();for(int k=0;k<n;++k){int i=k;while(i<n&&!A[i][k])++i;if(i==n)return 0;if(i!=k){std::swap(A[i],A[k]);out=sub(0,out);}U q=A[k][k];out=mul(out,q);U inv=pw(q,mod-2);for(i=k+1;i<n;++i){U c=mul(A[i][k],inv);if(c)for(int j=k+1;j<n;++j)A[i][j]=sub(A[i][j],mul(c,A[k][j]));}}return out;}
U eval(U r,bool minor){V A(40);for(int i=1;i<40;++i)A[i]=(mul(r,A[i-1])+1)%mod;int n=minor?35:37,shift=minor?1:0,nf=minor?30:31,ng=minor?5:6;std::vector<V>M(n,V(n));for(int i=0;i<nf;++i)for(int j=0;j<=6;++j)if(i+j>=shift)M[i][i+j-shift]=A[33+j];for(int i=0;i<ng;++i)for(int j=0;j<=31;++j)if(i+j>=shift)M[nf+i][i+j-shift]=A[1+j];return det(M);}
// Interpolate consecutive samples in the falling-factorial basis.
V interp(V y){int n=y.size();V coeff(n),basis(n);basis[0]=1;U invfac=1;for(int k=0;k<n;++k){U c=mul(y[0],invfac);for(int j=0;j<=k;++j)coeff[j]=(coeff[j]+mul(c,basis[j]))%mod;for(int j=0;j+1<n-k;++j)y[j]=sub(y[j+1],y[j]);if(k+1<n){for(int j=k+1;j>=0;--j)basis[j]=sub(j?basis[j-1]:0,mul(k,basis[j]));invfac=mul(invfac,pw(k+1,mod-2));}}return coeff;}
Z powz(const Z& x,unsigned n){Z y;mpz_pow_ui(y.get_mpz_t(),x.get_mpz_t(),n);return y;}
Z exact(const Z& x,const Z& y){assert(y!=0&&mpz_divisible_p(x.get_mpz_t(),y.get_mpz_t()));Z z;mpz_divexact(z.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());return z;}
void trim(P& p){while(!p.empty()&&p.back()==0)p.pop_back();}
P prem(P f,const P& g){assert(!g.empty()&&f.size()>=g.size());unsigned todo=f.size()-g.size()+1;Z lc=g.back();while(!f.empty()&&f.size()>=g.size()){unsigned k=f.size()-g.size();Z lead=f.back();for(Z&z:f)z*=lc;for(unsigned i=0;i<g.size();++i)f[i+k]-=lead*g[i];trim(f);assert(todo);--todo;}if(todo){Z c=powz(lc,todo);for(Z&z:f)z*=c;}return f;}
Z resultant(P f,P g){trim(f);trim(g);assert(f.size()>=g.size()&&!g.empty());unsigned d=f.size()-g.size();P h=prem(f,g);if((d+1)%2)for(Z& z:h)z=-z;Z lc=g.back(),c=-powz(lc,d);unsigned steps=0;while(!h.empty()){d=g.size()-h.size();f=std::move(g);g=std::move(h);Z b=-lc*powz(c,d);h=prem(f,g);for(Z&z:h)z=exact(z,b);lc=g.back();c=d>1?exact(powz(-lc,d),powz(c,d-1)):-lc;++steps;if(steps%50==0)std::cerr<<"PRS "<<steps<<" degree "<<g.size()-1<<"\n";}std::cerr<<"PRS done "<<steps<<"\n";return g.size()==1?-c:Z(0);}
int main(int argc,char**argv){if(argc>1&&std::string(argv[1])=="res"){unsigned n,m;std::cin>>n>>m;P p(n),q(m);for(auto& x:p)std::cin>>x;for(auto& x:q)std::cin>>x;std::cout<<resultant(p,q)<<"\n";return 0;}while(std::cin>>mod){assert(mod>1364&&mod<(1ULL<<31));std::cout<<mod<<"\n";for(int i=0;i<2;++i){int bound=i?1295:1364;V vals(bound+1);for(int x=0;x<=bound;++x)vals[x]=eval(x,i);auto coeff=interp(vals);for(U x:coeff)std::cout<<x<<" ";std::cout<<"\n";}std::cout.flush();}}
