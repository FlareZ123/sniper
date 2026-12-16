
// Exact transposed shift-four Fisk boundary certificate using even/odd polynomials
// and the modulus recurrence. Build: g++ -O3 -std=c++17 dual4.cpp -lgmpxx -lgmp
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
static_assert(sizeof(unsigned long)>=8, "requires 64-bit long");
using Z=mpz_class;
using V=std::vector<Z>;
void trim(V &p){while(p.size()>1 && p.back()==0)p.pop_back();}
V add(V p,const V&q,int sign=1){p.resize(std::max(p.size(),q.size()));for(size_t i=0;i<q.size();++i)p[i]+=sign*q[i];trim(p);return p;}
V scale(V p,long c){for(auto &z:p)z*=c;trim(p);return p;}
size_t bits(const V&p){size_t b=0;for(auto &z:p)b=std::max(b,mpz_sizeinbase(z.get_mpz_t(),2));return b;}
size_t log2up(size_t n){size_t b=0;while(n>1){++b;n=(n+1)/2;}return b;}
Z encode(const V&p,size_t w){
 std::vector<unsigned char> pos(p.size()*w,0),neg;
 for(size_t i=0;i<p.size();i++){
   if(p[i]==0)continue;
   if(p[i]<0 && neg.empty())neg.resize(pos.size(),0);
   auto &v=(p[i]<0)?neg:pos;
   size_t n=0;mpz_export(v.data()+i*w,&n,-1,1,0,0,p[i].get_mpz_t());assert(n<=w);
 }
 Z a,b;mpz_import(a.get_mpz_t(),pos.size(),-1,1,0,0,pos.data());
 if(!neg.empty()){mpz_import(b.get_mpz_t(),neg.size(),-1,1,0,0,neg.data());a-=b;}
 return a;
}
V mul(const V&p,const V&q){
 size_t n=p.size()+q.size()-1;
 if(std::min(p.size(),q.size())<=8){
   V r(n);for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++)r[i+j]+=p[i]*q[j];
   trim(r);return r;
 }
 size_t w=(bits(p)+bits(q)+log2up(std::min(p.size(),q.size()))+2+7)/8;
 Z x=encode(p,w),y=encode(q,w),z=x*y;
 std::vector<unsigned char> buf(w*n,0);
 for(size_t i=0;i<n;++i)buf[(i+1)*w-1]=128;
 Z bias,half=1;mpz_import(bias.get_mpz_t(),buf.size(),-1,1,0,0,buf.data());
 mpz_mul_2exp(half.get_mpz_t(),half.get_mpz_t(),8*w-1);
 z+=bias;assert(z>=0);assert(mpz_sizeinbase(z.get_mpz_t(),2)<=8*w*n);
 std::fill(buf.begin(),buf.end(),0);
 size_t count=0;mpz_export(buf.data(),&count,-1,1,0,0,z.get_mpz_t());assert(count<=buf.size());
 V r(n);for(size_t i=0;i<n;i++){mpz_import(r[i].get_mpz_t(),w,-1,1,0,0,buf.data()+i*w);r[i]-=half;}
 trim(r);return r;
}
struct P{V c;int odd;};
P plus(P a,const P&b,int sign=1){assert(a.odd==b.odd);a.c=add(std::move(a.c),b.c,sign);return a;}
P times(const P&a,const P&b){auto c=mul(a.c,b.c);if(a.odd&&b.odd)c.insert(c.begin(),0);return {std::move(c),(a.odd+b.odd)%2};}
P times(P a,long c){a.c=scale(std::move(a.c),c);return a;}
P deriv(const P&a){
 V r;
 if(a.odd){r=a.c;for(size_t k=0;k<r.size();k++)r[k]*=(2*k+1);}
 else{r.resize(std::max(size_t(1),a.c.size()-1));for(size_t k=1;k<a.c.size();k++)r[k-1]=2*k*a.c[k];}
 trim(r);return {std::move(r),1-a.odd};
}
V modulus(int N){
 V p(N+1);p[N]=1;
 for(long k=1;k<=N;k++){
  Z a=p[N-k+1]*2*(2*k-1)*(N+k)*(N-k+1);
  assert(mpz_divisible_ui_p(a.get_mpz_t(),k));mpz_divexact_ui(p[N-k].get_mpz_t(),a.get_mpz_t(),k);
 }
 return p;
}
// P = |r(iy)|^2; H = P g(iy), g=x+N-x r'/r.
// H_R=N P-s P'(s); H_I=y*(P+s^N)/2, s=y^2.
V boundary(int N){
 V p=modulus(N),u(N+1),v(N+1);
 for(long k=0;k<=N;k++){
   u[k]=(N-k)*p[k];Z a=p[k]+(k==N?1:0);unsigned long b=2;
   assert(mpz_divisible_ui_p(a.get_mpz_t(),b));mpz_divexact_ui(v[k].get_mpz_t(),a.get_mpz_t(),b);
 }
 P A[4]={{p,0}},R[4]={{u,0}},I[4]={{v,1}};
 for(int j=1;j<4;j++){A[j]=deriv(A[j-1]);R[j]=deriv(R[j-1]);I[j]=deriv(I[j-1]);}
 auto M=[&](P H[],int i,int j){return plus(times(A[i],H[j]),times(A[j],H[i]),-1);};
 auto r01=M(R,0,1),i01=M(I,0,1),r02=M(R,0,2),i02=M(I,0,2),r12=M(R,1,2),i12=M(I,1,2),r03=M(R,0,3),i03=M(I,0,3);
 // W(P,yP,H,yH)=3M02^2 - 6M01 M12 - 2M01 M03=12 P^4 J.
 // We compute Im W/y = 12 P^4 Im J/y; this has the required signs.
 auto s=times(times(r02,i02),-6);
 s=plus(std::move(s),times(plus(times(r01,i12),times(i01,r12)),6));
 s=plus(std::move(s),times(plus(times(r01,i03),times(i01,r03)),2));
 assert(s.odd);trim(s.c);return scale(s.c,-1);
}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):600;
 for(int N=lo;N<=hi;N++){
  V b=boundary(N);assert(b.size()==size_t(4*N-2));
  std::vector<std::pair<int,int>> changes;
  int prev=0;
  for(size_t k=0;k<b.size();k++){
   int v=sgn(b[k]);if(v!=0&&v!=prev){changes.emplace_back(k,v);prev=v;}
  }
  assert(changes.size()==(N==1?2:3));
  assert(changes[0].second==(N==1?-1:1) && changes[1].second==(N==1?1:-1));
  assert(changes.back().second==1);
  if(N==lo||N==hi||N%10==0){
   std::cout<<"N="<<N<<" degree "<<b.size()-1<<" PASS";
   for(auto [k,v]:changes)std::cout<<" ("<<k<<","<<v<<")";
   std::cout<<"\n"<<std::flush;
  }
 }
}
