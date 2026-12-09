// Opposite-side two-exception Ferrers graph exclusion, both edge choices.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr U P=2305843009213693921ULL,X=1461179484001767453ULL;
U add(U a,U b){U c=a+b;return c>=P?c-P:c;}
U neg(U a){return a?P-a:0;}
U mul(U a,U b){return W(a)*b%P;}
U powmod(U a,U b){U r=1;while(b){if(b&1)r=mul(r,a);a=mul(a,a);b>>=1;}return r;}
U Y,inv;std::array<U,4>weight,c;std::vector<U> yp,yi;
struct Set{
 std::vector<U> data;size_t mask;
 static U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
 explicit Set(size_t k){size_t n=1;while(n<2*k+1)n*=2;data.assign(n,UINT64_MAX);mask=n-1;}
 void put(U x){size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX&&data[i]!=x)i=(i+1)&mask;data[i]=x;}
 bool has(U x)const{size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX){if(data[i]==x)return true;i=(i+1)&mask;}return false;}
};
template<class T> void uniq(std::vector<T>&v){std::sort(v.begin(),v.end());v.erase(std::unique(v.begin(),v.end()),v.end());}
struct Scalar{
 std::vector<U> v;std::vector<uint32_t> up,col;uint32_t initial;int bits;U mask,vmask;
 explicit Scalar(int L){v={neg(1)};for(int l=1;l<=L;l++){std::vector<U>w;w.reserve(v.size()*2);for(U a:v){w.push_back(mul(add(a,neg(X)),inv));w.push_back(mul(Y,a));}uniq(w);v.swap(w);}bits=1;while((1ULL<<bits)<v.size())++bits;assert(4*bits<64&&(U(L)<<(4*bits))>>(4*bits)==U(L));mask=(1ULL<<bits)-1;vmask=(1ULL<<(4*bits))-1;initial=id(neg(1));for(U a:v){up.push_back(id(mul(add(a,neg(X)),inv)));col.push_back(id(mul(Y,a)));}}
 uint32_t id(U a)const{auto p=std::lower_bound(v.begin(),v.end(),a);return p!=v.end()&&*p==a?uint32_t(p-v.begin()):UINT32_MAX;}
 U trans(U p,const std::vector<uint32_t>&t,unsigned lanes)const{for(int i=0;i<4;i++)if(lanes&(1u<<i)){uint32_t k=t[(p>>(bits*i))&mask];assert(k!=UINT32_MAX);p=(p&~(mask<<(bits*i)))|(U(k)<<(bits*i));}return p;}
 uint32_t lane(U p,int i)const{return (p>>(bits*i))&mask;}
};
// Masks T=0,1(a),2(b),3(ab).  R1 is deleted by b; C1 by a.
std::vector<std::vector<U>> prefix(int L,const Scalar&s){U init=0;for(int i=0;i<4;i++)init|=U(s.initial)<<(s.bits*i);std::vector<U>v{init};U step=1ULL<<(4*s.bits);
 for(int l=1;l<=L;l++){std::vector<U>w;w.reserve(v.size()*4);for(U a:v){w.push_back(s.trans(a,s.up,15));w.push_back(s.trans(a,s.up,3)+step);w.push_back(s.trans(a,s.col,15));w.push_back(s.trans(a,s.col,5));}uniq(w);std::vector<U>(w.begin(),w.end()).swap(v);std::cerr<<"prefix "<<l<<" states "<<v.size()<<std::endl;}
 std::vector<std::vector<U>>g(L+1);for(U p:v){int r1=p>>(4*s.bits);assert(r1<=L);g[r1].push_back(p&s.vmask);}return g;}
using V=std::array<U,4>;using Triple=std::array<U,3>;
// Last symbol 0 or 1 = row colors; 2 or 3 = column colors; 4 initial.
// Sort colors in every uninterrupted same-side block.
void suffix(int rem,int d,int used,int used0,int n0,int last,V a,std::vector<Triple>&v,U&raw){
 if(d>rem)return;
 if(!rem){assert(d==0);U scale=yi[n0];v.push_back({mul(add(a[0],a[1]),scale),mul(a[2],scale),mul(a[3],scale)});++raw;return;}
 if(rem>d){
  if(last!=1){V b=a;for(int t=0;t<4;t++)b[t]=add(b[t],mul(c[t],yp[(t&2)?used0:used]));suffix(rem-1,d,used+1,used0+1,n0,0,b,v,raw);}
  {V b=a;for(int t=0;t<2;t++)b[t]=add(b[t],mul(c[t],yp[used]));suffix(rem-1,d,used+1,used0,n0,1,b,v,raw);}
  if(last!=3){V b=a;for(int t=0;t<4;t++)b[t]=mul(Y,b[t]);suffix(rem-1,d,used,used0,n0+1,2,b,v,raw);}
 }
 if(d){V b=a;for(int t=0;t<4;t+=2)b[t]=mul(Y,b[t]);suffix(rem-1,d-1,used,used0,n0,3,b,v,raw);}
}
int main(int argc,char**argv){
 if(argc!=2&&argc!=4){std::cerr<<"usage: checker N [lo hi] (C1 count range)\n";return 2;}int N=atoi(argv[1]);assert(N>=2&&N<=34);
 U X2=mul(X,X);assert(add(add(mul(X2,X2),mul(3,X2)),1)==0);Y=add(1,X);inv=powmod(Y,P-2);assert(mul(Y,inv)==1);weight={1,X,X,X2};for(int t=0;t<4;t++)c[t]=mul(X,weight[t]);yp.assign(N+1,1);yi.assign(N+1,1);for(int i=1;i<=N;i++){yp[i]=mul(yp[i-1],Y);yi[i]=mul(yi[i-1],inv);}
 int L=(N-2)/2,R=N-2-L,lo=argc==4?atoi(argv[2]):0,hi=argc==4?atoi(argv[3]):R+1;assert(0<=lo&&lo<=hi&&hi<=R+1);
 auto start=std::chrono::steady_clock::now();Scalar s(L);auto v=prefix(L,s);U np=0;for(auto&g:v)np+=g.size();std::cout<<"N="<<N<<" halves="<<L<<","<<R<<" scalar_states="<<s.v.size()<<" prefix_states="<<np<<" C1_groups="<<lo<<":"<<hi<<"/"<<R+1<<std::endl;
 U queries=0,hits=0,raw=0,unique=0;
 for(int d=lo;d<hi;d++){std::vector<Triple>w;U nraw=0;suffix(R,d,0,0,0,4,V{},w,nraw);raw+=nraw;uniq(w);unique+=w.size();
  for(int r=0;r<=L;r++){if(v[r].empty())continue;U lam=yi[r];Set no(w.size()),yes(w.size());for(auto a:w){U z=add(a[0],mul(lam,a[1]));yes.put(z);no.put(add(z,mul(lam,a[2])));}
   std::array<std::vector<U>,4> t;for(int i=0;i<4;i++){U z=mul(weight[i],(i&1)?1:yp[d]);if(i&2)z=mul(z,lam);for(U a:s.v)t[i].push_back(mul(z,a));}
   for(U p:v[r]){U q=add(add(t[0][s.lane(p,0)],t[1][s.lane(p,1)]),t[2][s.lane(p,2)]);++queries;if(yes.has(q)){++hits;if(hits<=20)std::cout<<"hit adjacent d="<<d<<" r="<<r<<" prefix="<<p<<" key="<<q<<std::endl;}q=add(q,t[3][s.lane(p,3)]);++queries;if(no.has(q)){++hits;if(hits<=20)std::cout<<"hit nonadjacent d="<<d<<" r="<<r<<" prefix="<<p<<" key="<<q<<std::endl;}}
  }
  std::cerr<<"d="<<d<<" suffix_words="<<nraw<<" unique="<<w.size()<<" queries="<<queries<<" hits="<<hits<<std::endl;
 }
 assert(queries==2*np*size_t(hi-lo));auto sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cout<<"suffix_words="<<raw<<" suffix_unique_sum="<<unique<<" queries="<<queries<<" modular_hits="<<hits<<" seconds="<<sec<<std::endl;return hits?1:0;
}
