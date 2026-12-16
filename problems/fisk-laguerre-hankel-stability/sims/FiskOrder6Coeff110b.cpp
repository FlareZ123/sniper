// Exact polynomial coefficient certificate for the Fisk order-six multiplier.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
static_assert(sizeof(unsigned long)>=8, "requires 64-bit long");
using Z=mpz_class;using V=std::vector<Z>;
void trim(V&p){while(p.size()>1&&p.back()==0)p.pop_back();}
V add(V p,const V&q,int sign=1){p.resize(std::max(p.size(),q.size()));for(size_t i=0;i<q.size();i++)p[i]+=sign*q[i];trim(p);return p;}
V scale(V p,long c){for(auto &z:p)z*=c;trim(p);return p;}
size_t bits(const V&p){size_t b=0;for(auto&z:p)b=std::max(b,mpz_sizeinbase(z.get_mpz_t(),2));return b;}
size_t log2up(size_t n){size_t b=0;while(n>1){++b;n=(n+1)/2;}return b;}
Z encode(const V&p,size_t w){std::vector<unsigned char> pos(p.size()*w,0),neg;for(size_t i=0;i<p.size();i++){if(p[i]==0)continue;if(p[i]<0&&neg.empty())neg.resize(pos.size(),0);auto&v=p[i]<0?neg:pos;size_t n=0;mpz_export(v.data()+i*w,&n,-1,1,0,0,p[i].get_mpz_t());assert(n<=w);}Z a,b;mpz_import(a.get_mpz_t(),pos.size(),-1,1,0,0,pos.data());if(!neg.empty()){mpz_import(b.get_mpz_t(),neg.size(),-1,1,0,0,neg.data());a-=b;}return a;}
V mul(const V&p,const V&q){size_t n=p.size()+q.size()-1;if(std::min(p.size(),q.size())<=8){V r(n);for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++)r[i+j]+=p[i]*q[j];trim(r);return r;}
size_t w=(bits(p)+bits(q)+log2up(std::min(p.size(),q.size()))+9)/8;Z x=encode(p,w),y=encode(q,w),z=x*y;std::vector<unsigned char>buf(w*n,0);for(size_t i=0;i<n;++i)buf[(i+1)*w-1]=128;Z bias,half=1;mpz_import(bias.get_mpz_t(),buf.size(),-1,1,0,0,buf.data());mpz_mul_2exp(half.get_mpz_t(),half.get_mpz_t(),8*w-1);z+=bias;assert(z>=0&&mpz_sizeinbase(z.get_mpz_t(),2)<=8*w*n);std::fill(buf.begin(),buf.end(),0);size_t count=0;mpz_export(buf.data(),&count,-1,1,0,0,z.get_mpz_t());assert(count<=buf.size());V r(n);for(size_t i=0;i<n;i++){mpz_import(r[i].get_mpz_t(),w,-1,1,0,0,buf.data()+i*w);r[i]-=half;}trim(r);return r;}
V pow(V p,int k){V r{1};while(k){if(k&1)r=mul(r,p);k>>=1;if(k)p=mul(p,p);}return r;}
V deriv(const V&p){if(p.size()==1)return V{0};V r(p.size()-1);for(size_t i=1;i<p.size();i++)r[i-1]=i*p[i];trim(r);return r;}
V negx(V p){for(size_t i=1;i<p.size();i+=2)p[i]=-p[i];return p;}
V rpoly(long N){V r(N+1);r[N]=1;for(long j=N-1;j>=0;j--){Z a=r[j+1]*(j+1)*(j+6);assert(mpz_divisible_ui_p(a.get_mpz_t(),N-j));mpz_divexact_ui(r[j].get_mpz_t(),a.get_mpz_t(),N-j);}return r;}
V divide(V p,unsigned long j){for(auto&z:p){assert(mpz_divisible_ui_p(z.get_mpz_t(),j));mpz_divexact_ui(z.get_mpz_t(),z.get_mpz_t(),j);}return p;}
// All denominators of S_j cleared by r^j; J_6 has denominator r^12.
V posquot(const V&p,const V&q){
 // F=H/r^6 has positive coefficients by the central-node formula.
 // H coefficients dominate F coefficientwise since q(0)>=1.
 size_t w=(bits(p)+8)/8,n=p.size()-q.size()+1;
 Z a=encode(p,w),b=encode(q,w),c;
 assert(mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));mpz_divexact(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());
 std::vector<unsigned char>buf(w*n,0);size_t cnt=0;assert(mpz_sizeinbase(c.get_mpz_t(),2)<=8*w*n);mpz_export(buf.data(),&cnt,-1,1,0,0,c.get_mpz_t());assert(cnt<=buf.size());V r(n);for(size_t i=0;i<n;++i)mpz_import(r[i].get_mpz_t(),w,-1,1,0,0,buf.data()+i*w);trim(r);return r;
}
V boundary(long N){V r=rpoly(N),rp=deriv(r),w=rp;w.insert(w.begin(),0);V S[7];S[2]=add(mul(deriv(w),r),mul(w,rp),-1);for(int j=2;j<6;j++)S[j+1]=divide(add(scale(mul(S[j],rp),j),mul(deriv(S[j]),r),-1),j);
V A=add(S[2],mul(r,r)),B=S[3],C=S[4],D=S[5],E=S[6];V H=add(add(mul(A,add(mul(C,E),mul(D,D),-1)),mul(B,add(mul(B,E),mul(C,D),-1)),-1),mul(C,add(mul(B,D),mul(C,C),-1)));
assert(H.size()==size_t(12*N-11));V M=mul(pow(V{12,N+3},7),pow(V{4*N+12,1},5));V F=posquot(H,pow(r,6));assert(F.size()==size_t(6*N-11));V P=mul(mul(F,M),pow(negx(r),6));assert(P.size()==size_t(12*N+1));V a(6*N+1);for(size_t j=0;j<a.size();j++)a[j]=(j&1)?-P[2*j]:P[2*j];return a;}
int main(int argc,char**argv){long lo=argc>1?atol(argv[1]):3,hi=argc>2?atol(argv[2]):100;for(long N=lo;N<=hi;N++){V b=boundary(N);for(size_t j=0;j<b.size();j++)if(b[j]<=0){std::cerr<<"FAIL N="<<N<<" index="<<j<<"\n";return 1;}if(N<=10||N==lo||N==hi||N%10==0)std::cout<<"N="<<N<<" all "<<b.size()<<" coefficients PASS\n"<<std::flush;}}
