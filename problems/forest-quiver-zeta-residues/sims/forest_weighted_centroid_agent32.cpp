// Exhaustive weighted centroid transfer over two finite fields.
// Matrix products over small positive residues are exact in binary64, with
// a checked bound on every integer dot product. The second field is exact u128.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <omp.h>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=int64_t;using U=unsigned __int128;using J=uint32_t;
#ifndef PRIME1
#define PRIME1 1999979
#endif
#ifndef OFFSET2
#define OFFSET2 45
#endif
constexpr J P=PRIME1;
constexpr I Q=(1LL<<61)-OFFSET2;
J add1(J a,J b){J z=a+b;return z>=P?z-P:z;}
J sub1(J a,J b){return a>=b?a-b:a+P-b;}
J mul1(J a,J b){return uint64_t(a)*b%P;}
I add2(I a,I b){I z=a+b;return z>=Q?z-Q:z;}
I sub2(I a,I b){return a>=b?a-b:a+Q-b;}
I mul2(I a,I b){const U mask=(U(1)<<61)-1;U x=U(a)*b;x=(x&mask)+OFFSET2*(x>>61);x=(x&mask)+OFFSET2*(x>>61);I y=(I)x;return y>=Q?y-Q:y;}
J pw1(J a,uint64_t n){J b=1;while(n){if(n&1)b=mul1(b,a);a=mul1(a,a);n>>=1;}return b;}
I pw2(I a,uint64_t n){I b=1;while(n){if(n&1)b=mul2(b,a);a=mul2(a,a);n>>=1;}return b;}
struct C{J a;I b;bool operator<(const C&z)const{return tie(a,b)<tie(z.a,z.b);}};
C add(C a,C b){return {add1(a.a,b.a),add2(a.b,b.b)};}
C sub(C a,C b){return {sub1(a.a,b.a),sub2(a.b,b.b)};}
C mul(C a,C b){return {mul1(a.a,b.a),mul2(a.b,b.b)};}
bool nz(C a){return a.a||a.b;}
struct Term{int e; C c;bool operator<(const Term& z)const{return e!=z.e?e<z.e:c<z.c;}};
using Poly=vector<Term>;
#ifdef OPENBLAS64
extern "C" void scipy_cblas_dgemm64_(int,int,int,I,I,I,double,const double*,I,const double*,I,double,double*,I);
extern "C" void scipy_openblas_set_num_threads64_(I);
void gemm(int m,int n,int k,const double*a,const double*b,double*c){scipy_cblas_dgemm64_(101,111,111,m,n,k,1.,a,k,b,n,0.,c,n);}
#else
#include <cblas.h>
void gemm(int m,int n,int k,const double*a,const double*b,double*c){cblas_dgemm(CblasRowMajor,CblasNoTrans,CblasNoTrans,m,n,k,1.,a,k,b,n,0.,c,n);}
#endif
J dotmod(double v){assert(v>=0.&&v<9007199254740992.);uint64_t w=(uint64_t)v;assert(double(w)==v);return w%P;}
void exactdim(int k){assert(U(k)*(P-1)*(P-1)<(U(1)<<53));}
struct Eval{
 int m,r,lim;C t;vector<C> z,iv;vector<vector<Poly>> messages;vector<vector<int>> E;
 Eval(int m_,int r_,C t_):m(m_),r(r_),lim(m*(m+1)*(r+1)),t(t_),z(2*lim+1),iv(2*lim+1),messages(m/2+1),E(m/2+1){
  z[lim]={1,1}; C inv{pw1(t.a,P-2),pw2(t.b,Q-2)};assert(mul(t,inv).a==1&&mul(t,inv).b==1);
  for(int e=1;e<=lim;e++){z[lim+e]=mul(z[lim+e-1],t);z[lim-e]=mul(z[lim-e+1],inv);}
  for(int e=-lim;e<=lim;e++)if(e){auto a=sub({1,1},z[e+lim]);assert(a.a&&a.b);iv[e+lim]={pw1(a.a,P-2),pw2(a.b,Q-2)};auto b=mul(a,iv[e+lim]);assert(b.a==1&&b.b==1);}
 }
 void norm(Poly &a){J x=0;I y=0;for(auto u:a){if(!x)x=u.c.a;if(!y)y=u.c.b;}assert(x&&y);C v{pw1(x,P-2),pw2(y,Q-2)};assert(mul1(x,v.a)==1&&mul2(y,v.b)==1);for(auto& u:a)u.c=mul(u.c,v);}
 Poly product(const Poly&a,const Poly&b){assert(!a.empty()&&!b.empty());C tmp[4097];int lo=a.front().e+b.front().e,hi=a.back().e+b.back().e;assert(hi-lo+1<=4097&&abs(lo)<=lim&&abs(hi)<=lim);fill(tmp,tmp+hi-lo+1,C{0,0});for(auto u:a)for(auto v:b)tmp[u.e+v.e-lo]=add(tmp[u.e+v.e-lo],mul(u.c,v.c));Poly out;for(int e=lo;e<=hi;e++)if(nz(tmp[e-lo]))out.push_back({e,tmp[e-lo]});assert(!out.empty());return out;}
 template<class F> void enumerate(int left,int size,int ix,int maxsize,const Poly& a,F& f){if(left==0){f(a);return;}for(int s=size;s<=min(left,maxsize);s++){if(left>s&&left-s<s)continue;for(int j=s==size?ix:0;j<(int)messages[s].size();j++)enumerate(left-s,s,j,maxsize,product(a,messages[s][j]),f);}}
  vector<U> expected(int maxsize,int maxmass)const{vector<U> f(maxmass+1);f[0]=1;for(int s=1;s<=maxsize;s++){auto old=f;fill(f.begin(),f.end(),0);U bin=1,N=messages[s].size();assert(N);for(int j=0;j*s<=maxmass;j++){for(int k=0;k+j*s<=maxmass;k++)f[k+j*s]+=bin*old[k];bin=bin*(N+j)/(j+1);}}return f;}
 void make(int s){set<Poly> out;auto want=expected(s-1,s-1);for(int w=1;w<=s;w++){uint64_t actual=0;
  auto f=[&](const Poly& a){actual++;Poly pref,tail;C c0{0,0};for(auto u:a){int e=u.e;assert(e&&e-m*r);C x=mul(u.c,iv[e+lim]);c0=add(c0,x);C y=sub({0,0},mul(x,z[e+lim]));if(nz(y))pref.push_back({e-m*r,y});C v=mul(u.c,iv[e-m*r+lim]);if(nz(v))tail.push_back({e-m*r,v});}if(nz(c0))pref.push_back({-m*r,c0});sort(pref.begin(),pref.end());norm(pref);out.insert(pref);if(w<s){norm(tail);out.insert(tail);}};
  enumerate(s-w,1,0,s-w,{{w+m*r,{1,1}}},f);assert(U(actual)==want[s-w]);
 }messages[s].assign(out.begin(),out.end());set<int> es;for(auto const&a:messages[s])for(auto u:a)es.insert(u.e);E[s].assign(es.begin(),es.end());cerr<<"subtree size "<<s<<" messages "<<messages[s].size()<<" exponent types "<<E[s].size()<<"\n";}
 struct Stats{uint64_t rows=0,count=0,zeros1=0,zeros2=0,checksum=0;};
 struct Batch{
  Eval&v;int s,w;const vector<Poly>& msg;const vector<int>& es;int D,N,cap;const vector<double>&B;vector<Poly> A;Stats st;
  Batch(Eval&v_,int s_,int w_,const vector<double>&B_):v(v_),s(s_),w(w_),msg(v.messages[s]),es(v.E[s]),D(es.size()),N(msg.size()),cap(max(32,min(4096,4000000/N))),B(B_){A.reserve(cap);exactdim(D);}
  void push(const Poly&a){A.push_back(a);if((int)A.size()==cap)flush();}
  void flush(){if(A.empty())return;int R=A.size();vector<double>L((size_t)R*D),O((size_t)R*N);
   if(R<32||D<8){for(int i=0;i<R;i++)for(int j=0;j<D;j++){J c=0;for(auto u:A[i]){int e=w+v.m*v.r+u.e+es[j];assert(e&&abs(e)<=v.lim);c=add1(c,mul1(u.c.a,v.iv[e+v.lim].a));}L[(size_t)i*D+j]=c;}}
   else {
    vector<int> lookup(2*v.lim+1,-1),ee;for(auto const&a:A)for(auto u:a)if(lookup[u.e+v.lim]==-1){lookup[u.e+v.lim]=ee.size();ee.push_back(u.e);}int K=ee.size();exactdim(K);
    vector<double>X((size_t)R*K),Y((size_t)K*D);
    for(int i=0;i<R;i++)for(auto u:A[i])X[(size_t)i*K+lookup[u.e+v.lim]]=u.c.a;
    for(int k=0;k<K;k++)for(int j=0;j<D;j++){int e=w+v.m*v.r+ee[k]+es[j];assert(e&&abs(e)<=v.lim);Y[(size_t)k*D+j]=v.iv[e+v.lim].a;}
    gemm(R,D,K,X.data(),Y.data(),L.data());for(auto&z:L)z=dotmod(z);
   }
   gemm(R,N,D,L.data(),B.data(),O.data());
   // Independently check the two corner cells by exact sparse modular arithmetic.
   for(auto ij:{pair<int,int>{0,0},pair<int,int>{R-1,N-1}}){auto [i,j]=ij;J c=0;for(auto u:A[i])for(auto y:msg[j]){int e=w+v.m*v.r+u.e+y.e;assert(e&&abs(e)<=v.lim);c=add1(c,mul1(mul1(u.c.a,y.c.a),v.iv[e+v.lim].a));}assert(c==dotmod(O[(size_t)i*N+j]));}
   for(int i=0;i<R;i++)for(int j=0;j<N;j++){
    J z=dotmod(O[(size_t)i*N+j]);st.checksum=(st.checksum+z)%P;if(z)continue;st.zeros1++;
    I c=0;for(auto u:A[i])for(auto y:msg[j]){int e=w+v.m*v.r+u.e+y.e;assert(e&&abs(e)<=v.lim);c=add2(c,mul2(mul2(u.c.b,y.c.b),v.iv[e+v.lim].b));}
    if(!c){st.zeros2++;cerr<<"DOUBLE ZERO s="<<s<<" w="<<w<<" row="<<i<<" j="<<j<<"\n";}
   }
   st.rows+=R;st.count+=(uint64_t)R*N;A.clear();
  }
 };
 Stats run(int lo,int hi){Stats total;for(int s=hi;s>=lo;s--){int D=E[s].size(),N=messages[s].size();vector<double>B((size_t)D*N);vector<int> lookup(2*lim+1,-1);for(int i=0;i<D;i++)lookup[E[s][i]+lim]=i;for(int j=0;j<N;j++)for(auto u:messages[s][j])B[(size_t)lookup[u.e+lim]*N+j]=u.c.a;
  auto start=chrono::steady_clock::now();vector<Stats> out(m-s);auto want=expected(s,m-1-s);
  #pragma omp parallel for schedule(dynamic,1)
  for(int k=m-1-s;k>=0;k--){int w=m-s-k;Batch b(*this,s,w,B);auto f=[&](const Poly&a){b.push(a);};enumerate(k,1,0,s,{{0,{1,1}}},f);b.flush();assert(U(b.st.rows)==want[k]&&U(b.st.count)==want[k]*N);out[k]=b.st;
   #pragma omp critical
   cerr<<"done s="<<s<<" k="<<k<<" rows="<<b.st.rows<<" count="<<b.st.count<<" z1="<<b.st.zeros1<<" z2="<<b.st.zeros2<<"\n";
  }
  Stats st;for(auto a:out){st.rows+=a.rows;st.count+=a.count;st.zeros1+=a.zeros1;st.zeros2+=a.zeros2;st.checksum=(st.checksum+a.checksum)%P;}cout<<"s="<<s<<" rows="<<st.rows<<" count="<<st.count<<" z1="<<st.zeros1<<" z2="<<st.zeros2<<" checksum="<<st.checksum<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;total.rows+=st.rows;total.count+=st.count;total.zeros1+=st.zeros1;total.zeros2+=st.zeros2;total.checksum=(total.checksum+st.checksum)%P;
 }return total;}
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):27;int q=argc>2?atoi(argv[2]):2;J t1=argc>3?strtoul(argv[3],nullptr,10):1326060;I t2=argc>4?atoll(argv[4]):1324995361332099261LL;int lo=argc>5?atoi(argv[5]):1,hi=argc>6?atoi(argv[6]):m/2;assert(mul1(pw1(t1,m),q)==1&&mul2(pw2(t2,m),q)==1);
 int p=2;while(q%p)p++;int f=0,qq=q;while(qq%p==0){qq/=p;f++;}assert(qq==1);int g=gcd(m,f),a=f/g,d=m/g;assert(mul1(pw1(p,a),pw1(t1,d))==1&&mul2(pw2(p,a),pw2(t2,d))==1);
#ifdef OPENBLAS64
 scipy_openblas_set_num_threads64_(1);
#endif
 int r=argc>7?atoi(argv[7]):1; Eval E(m,r,{t1,t2});for(int s=1;s<=m/2;s++)E.make(s);auto st=E.run(lo,hi);cout<<"TOTAL m="<<m<<" q="<<q<<" rows="<<st.rows<<" count="<<st.count<<" z1="<<st.zeros1<<" z2="<<st.zeros2<<" checksum="<<st.checksum<<endl;return st.zeros2?1:0;}
