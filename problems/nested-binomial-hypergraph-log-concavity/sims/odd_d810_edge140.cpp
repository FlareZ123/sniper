// Exact rising-edge signs on the full real parameter interval 0<=u<=1.
// Independent denominator-free certificate: dyadic outward coefficients,
// direct positive majorant at u=2, and Bernstein conversion.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdlib>
#include <algorithm>
using Z=mpz_class; using R=mpq_class;
static constexpr unsigned B=2048;
const Z SCALE=Z(1)<<B;
struct I {Z l,h;};
I zero(){return {0,0};} I one(){return {SCALE,SCALE};}
I add(const I&a,const I&b){return{a.l+b.l,a.h+b.h};}
Z fl(const Z& a,const Z& b){Z q;mpz_fdiv_q(q.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return q;}
Z ce(const Z& a,const Z& b){Z q;mpz_cdiv_q(q.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return q;}
I mulq(const I&x,const R&a){Z p=a.get_num(),q=a.get_den();assert(q>0);if(p<0)return{fl(x.h*p,q),ce(x.l*p,q)};return{fl(x.l*p,q),ce(x.h*p,q)};}
Z upper(const Z&x,const R&a){assert(x>=0&&a>=0);return ce(x*a.get_num(),a.get_den());}
R powq(R x,unsigned k){R q(1);while(k){if(k&1)q*=x;x*=x;k>>=1;}return q;}
R rat(long a,long b){R x(a,b);x.canonicalize();return x;}
R absq(R x){return x<0?-x:x;}
Z binom(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
std::pair<R,R> node(unsigned d,unsigned j){R v,a;if(d==6){v=rat(104720*j+43633,100000);a=rat(866025,1000000)*v-rat(5,6);}else if(d==7){v=rat(103438*j+44330,100000);a=rat(900969,1000000)*v-rat(6,7);}else{assert(d>=8&&d<=10);const long slope[]={1026172,1020600,1016641},offset[]={464343,468909,472738},c[]={923880,939693,951057};v=rat(slope[d-8]*j+offset[d-8],1000000);a=rat(c[d-8],1000000)*v-rat(d-1,d);}return {v,a};}
std::vector<unsigned> coeff(unsigned d){std::vector<unsigned> c(d+1);c[0]=1;for(unsigned i=0;i<d;++i){for(unsigned j=i+1;j>0;--j)c[j]=c[j-1]+i*c[j];c[0]*=i;}return c;}
struct Result {std::vector<I> p;Z err;};
Result calculate(unsigned d,unsigned j,unsigned P,unsigned T){auto [v,a]=node(d,j);unsigned N0=d==6?512:d==10?896:768;R den=N0+a;assert(a>0&&2*(a+1)<den&&T>a+1);auto c=coeff(d);std::vector<I> all(P+1,zero());Z big=0,tail=0;R vd=powq(v,d);
for(unsigned k=1;k<=d;++k){unsigned sh=d-k;std::vector<I> term(1,one());Z U=SCALE,usum=U;all[0]=add(all[0],mulq(term[0],R(c[k])));for(unsigned n=1;n<=T+1;++n){R r=(n-1-a)/den;R fac=-vd/(powq(R(n),k)*powq(den,sh));R ratio=absq(fac)*powq(R(2),sh)*powq(1+2*absq(r),k);U=upper(U,ratio);
if(n==T+1){assert(ratio<R(1,2));tail+=2*c[k]*U;break;}usum+=U;unsigned off=sh*n;if(off>P)continue;unsigned lim=P-off; if(term.size()>lim+1)term.resize(lim+1);
for(unsigned z=0;z<k;++z){size_t old=term.size();if(old<lim+1)term.push_back(zero());for(size_t i=term.size()-1;i>0;--i)term[i]=add(term[i],mulq(term[i-1],r));}
for(size_t i=0;i<term.size();++i){term[i]=mulq(term[i],fac);all[i+off]=add(all[i+off],mulq(term[i],R(c[k])));}}
big+=c[k]*usum;}
Z divisor=Z(1)<<(P+1);Z err=ce(big,divisor)+tail;return{all,err};}
Z certify(unsigned d,unsigned j,unsigned P,unsigned T){auto r=calculate(d,j,P,T);std::vector<I> b;for(unsigned i=0;i<=P;++i)b.push_back(mulq(r.p[i],R(j%2?-1:1,binom(P,i))));for(unsigned k=0;k<P;++k)for(unsigned i=P;i>k;--i)b[i]=add(b[i],b[i-1]);Z margin=b[0].l;for(auto& x:b)margin=std::min(margin,x.l);if(margin<=r.err){std::cerr<<"FAIL d="<<d<<" j="<<j<<" marginBits="<<(margin>0?mpz_sizeinbase(margin.get_mpz_t(),2):0)<<" errorBits="<<mpz_sizeinbase(r.err.get_mpz_t(),2)<<"\n";std::abort();}Z q=margin/r.err;std::cout<<"PASS d="<<d<<" j="<<j<<" margin/error>="<<mpz_sizeinbase(q.get_mpz_t(),2)-1<<" bits (base 2)"<<std::endl;return q;}
int main(int argc,char**argv){unsigned d=argc>1?std::atoi(argv[1]):6,lo=argc>2?std::atoi(argv[2]):2,hi=argc>3?std::atoi(argv[3]):(d==6?56:d==7?72:d==8?64:d==9?71:78),P=argc>4?std::atoi(argv[4]):448,T=argc>5?std::atoi(argv[5]):400;assert((d>=6&&d<=10)&&lo>=2&&hi<=(d==6?56:d==7?72:d==8?64:d==9?71:78)&&lo<=hi);for(unsigned j=lo;j<=hi;++j)certify(d,j,P,T);std::cout<<"ALL PASS d="<<d<<" nodes="<<hi-lo+1<<std::endl;}
