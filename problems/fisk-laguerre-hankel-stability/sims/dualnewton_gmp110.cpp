// Exact shift-four positive-real logarithmic-derivative certificate.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
static_assert(sizeof(unsigned long)>=8, "requires 64-bit long");
using Z=mpz_class;using V=std::vector<Z>;
void trim(V&p){while(p.size()>1&&p.back()==0)p.pop_back();}
V add(V p,const V&q,int sign=1){p.resize(std::max(p.size(),q.size()));for(size_t i=0;i<q.size();++i)p[i]+=sign*q[i];trim(p);return p;}
V scale(V p,long c){for(auto &z:p)z*=c;trim(p);return p;}
size_t bits(const V&p){size_t b=0;for(auto&z:p)b=std::max(b,mpz_sizeinbase(z.get_mpz_t(),2));return b;}
size_t log2up(size_t n){size_t b=0;while(n>1){++b;n=(n+1)/2;}return b;}
Z encode(const V&p,size_t w){std::vector<unsigned char> pos(p.size()*w,0),neg;for(size_t i=0;i<p.size();i++){if(p[i]==0)continue;if(p[i]<0&&neg.empty())neg.resize(pos.size(),0);auto&v=p[i]<0?neg:pos;size_t n=0;mpz_export(v.data()+i*w,&n,-1,1,0,0,p[i].get_mpz_t());assert(n<=w);}Z a,b;mpz_import(a.get_mpz_t(),pos.size(),-1,1,0,0,pos.data());if(!neg.empty()){mpz_import(b.get_mpz_t(),neg.size(),-1,1,0,0,neg.data());a-=b;}return a;}
V mul(const V&p,const V&q){size_t n=p.size()+q.size()-1;if(std::min(p.size(),q.size())<=8){V r(n);for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++)r[i+j]+=p[i]*q[j];trim(r);return r;}
size_t w=(bits(p)+bits(q)+log2up(std::min(p.size(),q.size()))+9)/8;Z x=encode(p,w),y=encode(q,w),z=x*y;std::vector<unsigned char>buf(w*n,0);for(size_t i=0;i<n;++i)buf[(i+1)*w-1]=128;Z bias,half=1;mpz_import(bias.get_mpz_t(),buf.size(),-1,1,0,0,buf.data());mpz_mul_2exp(half.get_mpz_t(),half.get_mpz_t(),8*w-1);z+=bias;assert(z>=0&&mpz_sizeinbase(z.get_mpz_t(),2)<=8*w*n);std::fill(buf.begin(),buf.end(),0);size_t count=0;mpz_export(buf.data(),&count,-1,1,0,0,z.get_mpz_t());assert(count<=buf.size());V r(n);for(size_t i=0;i<n;i++){mpz_import(r[i].get_mpz_t(),w,-1,1,0,0,buf.data()+i*w);r[i]-=half;}trim(r);return r;}

V shift(V p,size_t n=1){p.insert(p.begin(),n,0);trim(p);return p;}
V sum(std::initializer_list<V> ps){V r{0};for(const auto&p:ps)r=add(std::move(r),p);return r;}
V positiveLog(long N){
 long B=N*(N+1);V p(N+1),q(N+1),c(N+1);p[0]=1;c[0]=1;
 for(long k=1;k<=N;k++){Z a=p[k-1]*2*(2*k-1)*(N-k+1)*(N+k);assert(mpz_divisible_ui_p(a.get_mpz_t(),k));mpz_divexact_ui(p[k].get_mpz_t(),a.get_mpz_t(),k);q[k]=k*p[k];assert(mpz_divisible_ui_p(p[k].get_mpz_t(),2*k-1));mpz_divexact_ui(c[k].get_mpz_t(),p[k].get_mpz_t(),2*k-1);c[k]=-c[k];}
 V p2=mul(p,p),c2=mul(c,c),pc=mul(p,c);V pplus1=add(p,V{1}),pp12=mul(pplus1,pplus1);
 V D=sum({c2,V{-1,4*B}});
 V F0=sum({D,shift(pp12),scale(shift(q),4)});
 V Tf=add(F0,shift(mul(p,sum({pp12,scale(mul(add(c,V{1}),q),2)}))),-1);
 V G4=sum({mul(p,sum({mul(V{-1,4*B},D),shift(sum({p2,V{-3,4*B}}))})),scale(mul(c,add(D,V{0,1})),2),scale(shift(mul(q,sum({D,V{2,1},scale(pc,-1)}))),-4)});
 V R=shift(add(p2,V{1}));V Tg=sum({scale(G4,-2),mul(c,add(D,R)),scale(shift(mul(p2,p),2),4*B),scale(shift(p),-2),scale(shift(mul(q,sum({D,V{2},R}))),-2)});
 return sum({scale(mul(Tf,G4),3),scale(mul(Tg,F0),2)});
}

// A universal coefficient prefix: [s^k] Z/P is a polynomial in B of degree <=k.
// Newton basis f_l(B)=prod_{j<l}(B-j(j+1)); f_l(n(n+1))=(n+l)!/(n-l)!.
int main(int argc,char**argv){long M=argc>1?atol(argv[1]):200;std::vector<V> coeff(M+1);for(long n=0;n<=M;n++){
 V p(n+1);p[0]=1;for(long k=1;k<=n;k++){Z a=p[k-1]*2*(2*k-1)*(n-k+1)*(n+k);assert(mpz_divisible_ui_p(a.get_mpz_t(),k));mpz_divexact_ui(p[k].get_mpz_t(),a.get_mpz_t(),k);}
 V z=positiveLog(n),q(M+1);for(long k=0;k<=M;k++){if(k<(long)z.size())q[k]=z[k];for(long j=1;j<=std::min(n,k);j++)q[k]-=p[j]*q[k-j];}
 V f(n+1);f[0]=1;for(long l=1;l<=n;l++)f[l]=f[l-1]*(n-l+1)*(n+l);
 for(long k=n;k<=M;k++){Z v=q[k];for(long l=0;l<n;l++)v-=coeff[k][l]*f[l];assert(mpz_divisible_p(v.get_mpz_t(),f[n].get_mpz_t()));Z a;mpz_divexact(a.get_mpz_t(),v.get_mpz_t(),f[n].get_mpz_t());if(a<0){std::cerr<<"FAIL k="<<k<<" basis="<<n<<"\n";return 1;}coeff[k].push_back(a);}
 if(n%10==0||n==M)std::cout<<"Newton columns through "<<n<<" for all prefix k<= "<<M<<" PASS\n"<<std::flush;
 }
 for(long k=0;k<=M;k++){if(k<6)assert(std::all_of(coeff[k].begin(),coeff[k].end(),[](const Z&x){return x==0;}));else{assert(std::any_of(coeff[k].begin(),coeff[k].end(),[](const Z&x){return x>0;}));}}
 std::cout<<"UNIVERSAL PREFIX k=0.."<<M<<" nonnegative Newton coefficients PASS\n";
}
