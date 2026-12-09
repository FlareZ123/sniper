// Same-side two-exception Ferrers graph exclusion: packed scalar states,
// zero-color aggregation, exact modular membership.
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
 explicit Set(const std::vector<U>& v){size_t n=1;while(n<2*v.size()+1)n*=2;data.assign(n,UINT64_MAX);mask=n-1;for(U x:v){size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX&&data[i]!=x)i=(i+1)&mask;data[i]=x;}}
 bool has(U x)const{size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX){if(data[i]==x)return true;i=(i+1)&mask;}return false;}
};
template<class T> void uniq(std::vector<T>&v){std::sort(v.begin(),v.end());v.erase(std::unique(v.begin(),v.end()),v.end());}
struct Scalar{
 std::vector<U> v;std::vector<uint16_t> up,col;uint16_t initial;
 explicit Scalar(int L){v={neg(1)};for(int l=1;l<=L;l++){std::vector<U>w;w.reserve(v.size()*2);for(U a:v){w.push_back(mul(add(a,neg(X)),inv));w.push_back(mul(Y,a));}uniq(w);v.swap(w);}assert(v.size()<65535);initial=id(neg(1));for(U a:v){up.push_back(id(mul(add(a,neg(X)),inv)));col.push_back(id(mul(Y,a)));}}
 uint16_t id(U a)const{auto p=std::lower_bound(v.begin(),v.end(),a);return p!=v.end()&&*p==a?uint16_t(p-v.begin()):uint16_t(65535);}
 U trans(U p,const std::vector<uint16_t>&t)const{U q=0;for(int i=0;i<4;i++){uint16_t k=t[(p>>(16*i))&65535];assert(k!=65535);q|=U(k)<<(16*i);}return q;}
};
std::vector<U> prefix(int L,const Scalar&s){U init=U(s.initial)*0x0001000100010001ULL;std::vector<U>v{init};
 for(int l=1;l<=L;l++){std::vector<U>w;w.reserve(v.size()*5);for(U a:v){w.push_back(s.trans(a,s.up));U b=s.trans(a,s.col);w.push_back(b);w.push_back((a&0xffff0000ffff0000ULL)|(b&0x0000ffff0000ffffULL));w.push_back((a&0xffffffff00000000ULL)|(b&0x00000000ffffffffULL));w.push_back((a&0xffffffffffff0000ULL)|(b&0x000000000000ffffULL));}uniq(w);std::vector<U>(w.begin(),w.end()).swap(v);std::cerr<<"prefix "<<l<<" states "<<v.size()<<std::endl;}return v;}
using V=std::array<U,4>;
// Canonicalize columns by nondecreasing color in each maximal column block.
void suffix(int u,std::array<int,4>&n,int used,int last,V a,U scale,std::vector<U>&v,U&raw){
 if(!u&&!n[0]&&!n[1]&&!n[2]&&!n[3]){U r=0;for(U x:a)r=add(r,x);v.push_back(mul(r,scale));++raw;return;}
 if(u){V b=a;for(int t=0;t<4;t++)b[t]=add(b[t],mul(c[t],yp[used]));suffix(u-1,n,used+1,0,b,scale,v,raw);}
 for(int m=last;m<4;m++)if(n[m]){--n[m];V b=a;for(int t=0;t<4;t++)if(!(m&t))b[t]=mul(Y,b[t]);suffix(u,n,used,m,b,scale,v,raw);++n[m];}
}
int main(int argc,char**argv){
 if(argc!=2&&argc!=4){std::cerr<<"usage: checker N [lo hi] (aggregated suffix-group range)\n";return 2;}int N=atoi(argv[1]);assert(N>=2&&N<=40);
 U X2=mul(X,X);assert(add(add(mul(X2,X2),mul(3,X2)),1)==0);Y=add(1,X);inv=powmod(Y,P-2);assert(mul(Y,inv)==1);weight={1,X,X,X2};for(int t=0;t<4;t++)c[t]=mul(X,weight[t]);yp.assign(N+1,1);yi.assign(N+1,1);for(int i=1;i<=N;i++){yp[i]=mul(yp[i-1],Y);yi[i]=mul(yi[i-1],inv);}
 int L=(N-2)/2,R=N-2-L;std::vector<std::array<int,3>>g;
 for(int n1=0;n1<=R;n1++)for(int n2=n1;n2<=R-n1;n2++)for(int n3=0;n3<=R-n1-n2;n3++)g.push_back({n1,n2,n3});
 int lo=argc==4?atoi(argv[2]):0,hi=argc==4?atoi(argv[3]):g.size();assert(0<=lo&&lo<=hi&&hi<=int(g.size()));
 auto start=std::chrono::steady_clock::now();Scalar s(L);auto v=prefix(L,s);std::cout<<"N="<<N<<" halves="<<L<<","<<R<<" scalar_states="<<s.v.size()<<" prefix_states="<<v.size()<<" groups="<<lo<<":"<<hi<<"/"<<g.size()<<std::endl;
 U queries=0,hits=0,raw=0,unique=0;
 std::array<std::vector<std::vector<U>>,4> table;for(int t=0;t<4;t++){table[t].resize(R+1);for(int n=0;n<=R;n++){auto& w=table[t][n];U z=mul(weight[t],yp[n]);for(U p:s.v)w.push_back(mul(z,p));}}
 for(int gi=lo;gi<hi;gi++){auto h=g[gi];int a=h[0],b=h[1],d=h[2],left=R-a-b-d;std::vector<U>w;U nraw=0;for(int n0=0;n0<=left;n0++){std::array<int,4>n={n0,a,b,d};suffix(left-n0,n,0,0,V{},yi[n0],w,nraw);}raw+=nraw;uniq(w);unique+=w.size();Set tab(w);
  const U *t0=table[0][a+b+d].data(),*t1=table[1][b].data(),*t2=table[2][a].data(),*t3=table[3][0].data();
  for(U p:v){U q=add(add(t0[p&65535],t1[(p>>16)&65535]),add(t2[(p>>32)&65535],t3[p>>48]));++queries;if(tab.has(q)){++hits;if(hits<=20)std::cout<<"hit suffix="<<a<<","<<b<<","<<d<<" packed_prefix="<<p<<" key="<<q<<std::endl;}}
  if((gi-lo+1)%16==0)std::cerr<<"groups "<<gi+1<<"/"<<g.size()<<" queries="<<queries<<" hits="<<hits<<std::endl;
 }
 assert(queries==v.size()*size_t(hi-lo));auto sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cout<<"suffix_words="<<raw<<" suffix_unique_sum="<<unique<<" queries="<<queries<<" modular_hits="<<hits<<" seconds="<<sec<<std::endl;return hits?1:0;
}
