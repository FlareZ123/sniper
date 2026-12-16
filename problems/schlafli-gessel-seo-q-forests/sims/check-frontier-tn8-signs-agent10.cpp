#include <gmpxx.h>
#include <vector>
#include <array>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
#include <cstdlib>
#include <algorithm>
#include <string>
// Exact sign certificates using Abel summation on 0<Q<=1.
// Input D8.terms and U8.terms from compute-frontier-tn8-agent10.cpp.
using namespace std; using Z=mpz_class;
constexpr unsigned Q0=640,T0=64;
using Slice=vector<Z>;
Z sh(const Z&a,unsigned long b){Z r;mpz_mul_2exp(r.get_mpz_t(),a.get_mpz_t(),b);return r;}
void clearZ(Z&x){Z a;x.swap(a);}
vector<Slice> load(string path,int a=0,int b=0){
 ifstream f(path); assert(f); int q,t,z;Z c;vector<Slice> v(64,Slice(Q0*T0));int d=0;
 while(f>>q>>t>>z>>c){assert(q+2<Q0&&t<T0&&z+2<64);int i=q+Q0*t;v[z][i]+=c;if(a)v[z+1][i+1]+=a*c;if(b)v[z+2][i+2]+=b*c;d=max(d,z+(b?2:a?1:0));}
 v.resize(d+1);return v;
}
Z pack(const Slice&v,unsigned stride,unsigned bits,int sign=0){
 // store nonnegative and negative magnitudes separately by limbs, then subtract.
 assert(bits%64==0);size_t words=bits/64;vector<uint64_t> pos(stride*T0*words),neg(sign?0:stride*T0*words);
 size_t npos=0,nneg=0;
 for(int t=0;t<T0;++t)for(int q=0;q<Q0;++q){const Z&x=v[q+Q0*t];if(!x||sign*mpz_sgn(x.get_mpz_t())<0)continue;bool negative=x<0&&!sign;auto &buf=negative?neg:pos;size_t i=(q+stride*t)*words,n=0;assert(mpz_sizeinbase(x.get_mpz_t(),2)<bits-1);mpz_export(buf.data()+i,&n,-1,8,0,0,x.get_mpz_t());if(negative)nneg=max(nneg,i+n);else npos=max(npos,i+n);}
 Z p,n;mpz_import(p.get_mpz_t(),npos,-1,8,0,0,pos.data());if(nneg)mpz_import(n.get_mpz_t(),nneg,-1,8,0,0,neg.data());return p-n;
}
struct Stats{long p=0,n=0;int qmax=0,tmax=0;long bad=0;long pp=0,pn=0;Z sum=0;};
Stats stats(const Z&v,unsigned stride,unsigned bits,unsigned qbound,unsigned tbound){
 Z a=abs(v);size_t n=0;unsigned words=bits/64;
 vector<uint64_t>w((mpz_sizeinbase(a.get_mpz_t(),2)+63)/64);mpz_export(w.data(),&n,-1,8,0,0,a.get_mpz_t());clearZ(a);w.resize((n+words-1)/words*words);
 Z c,base=sh(Z(1),bits);unsigned carry=0;Stats s;Z accum=0;
 for(size_t i=0;i<w.size()/words;++i){mpz_import(c.get_mpz_t(),words,-1,8,0,0,w.data()+words*i);c+=carry;if(mpz_tstbit(c.get_mpz_t(),bits-1)||mpz_tstbit(c.get_mpz_t(),bits)){c-=base;carry=1;}else carry=0;if(v<0)c=-c;unsigned q=i%stride,t=i/stride;if(q==0)accum=0;accum+=c;s.sum+=c;if(accum>0)++s.pp;else if(accum<0)++s.pn;if(c){if(q>qbound||t>tbound)s.bad++;s.qmax=max(s.qmax,(int)q);s.tmax=max(s.tmax,(int)t);(c>0?s.p:s.n)++;}}
 assert(carry==0);assert(!s.bad);return s;
}
void print(string tag,int j,const Stats&s){cout<<tag<<' '<<j<<' '<<s.p<<' '<<s.n<<" prefix "<<s.pp<<":"<<s.pn<<endl;}
void check(const Stats&s,int sign){if(sign>0)assert(s.pn==0&&s.sum>0);else assert(s.pp==0&&s.sum<0);}
void counts(const vector<Slice>&v){for(int j=0;j<v.size();++j){Stats s;for(int t=0;t<T0;++t)for(int q=0;q<Q0;++q){const Z&c=v[j][q+Q0*t];if(c){(c>0?s.p:s.n)++;s.qmax=max(s.qmax,q);s.tmax=max(s.tmax,t);}}print("coef",j,s);}}
void atq(const vector<Slice>&v){constexpr int S=1024,B=768;Z a;for(int j=v.size()-1;j>=0;--j){a+=sh(a,B);a+=pack(v[j],S,B);}auto s=stats(a,S,B,704,64);assert(s.n==0&&s.p==27889);print("atq",0,s);}
void pairs(const vector<Slice>&v,int lo,int hi,int sign){constexpr int S=1280,B=1408;Z p,n,pp,nn;for(int j=lo;j<=hi;++j){if(j==lo){p=pack(v[j],S,B,1);n=pack(v[j],S,B,-1);}pp=pack(v[j+1],S,B,1);nn=pack(v[j+1],S,B,-1);Z a=p*nn-n*pp;auto st=stats(a,S,B,1278,126);check(st,sign);print("pair",j,st);p.swap(pp);n.swap(nn);}}
void triples(const vector<Slice>&v,int lo,int hi,int weight){constexpr int S=1920,B=2112;vector<Z> p(3),n(3);for(int j=lo;j<=hi;++j){if(j==lo){for(int k=0;k<2;++k){p[k]=pack(v[j+k],S,B,1);n[k]=pack(v[j+k],S,B,-1);}}p[2]=pack(v[j+2],S,B,1);n[2]=pack(v[j+2],S,B,-1);Z a=(p[0]*n[1]-p[1]*n[0])*n[2]+weight*(p[2]*n[1]-p[1]*n[2])*n[0];auto st=stats(a,S,B,1917,189);check(st,1);print("triple",j,st);for(int k=0;k<2;++k){p[k].swap(p[k+1]);n[k].swap(n[k+1]);}}}
void coef(const vector<Slice>&v,int j,int sign){auto st=stats(pack(v[j],640,768),640,768,639,63);check(st,sign);print("coef",j,st);}
void mixed(const vector<Slice>&v,int lo,int hi){for(int j=lo;j<=hi;++j){bool p=false,n=false;for(const Z&c:v[j]){p|=c>0;n|=c<0;}assert(p&&n);}}
int main(int argc,char**argv){assert(argc==2);string name=argv[1];assert(name=="D"||name=="U");if(name=="D"){
 auto raw=load("D8.terms");assert(raw.size()==43);atq(raw);raw.clear();raw.shrink_to_fit();
 auto v=load("D8.terms",6,14);assert(v.size()==45);
 for(int j=0;j<=5;++j)coef(v,j,1);mixed(v,6,37);
 pairs(v,6,20,1);triples(v,20,30,1);pairs(v,31,36,-1);
 for(int j=37;j<=40;++j)coef(v,j,1);coef(v,43,1);
 }else{
 auto v=load("U8.terms",2,0);assert(v.size()==40);
 for(int j=0;j<=7;++j)coef(v,j,1);mixed(v,8,30);
 pairs(v,8,25,1);triples(v,25,28,1);
 for(int j=30;j<=33;++j)coef(v,j,-1);
 for(int j=35;j<=37;++j)coef(v,j,1);coef(v,39,1);
 }cout<<"PASS "<<name<<" bounded-Q sign certificate"<<endl;
}
