// Exact finite-state forcing/fort frontier recurrence. C++20, j<=4,k<=3.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;
constexpr int W=4;
struct M{array<L,W> v{};bool operator==(M const&o)const=default;M operator|(M const&o)const{M m;for(int i=0;i<W;i++)m.v[i]=v[i]|o.v[i];return m;}M operator&(M const&o)const{M m;for(int i=0;i<W;i++)m.v[i]=v[i]&o.v[i];return m;}M operator~()const{M m;for(int i=0;i<W;i++)m.v[i]=~v[i];return m;}bool has(int i)const{return v[i/64]>>(i%64)&1;}void set(int i){v[i/64]|=1ULL<<(i%64);}bool any()const{for(auto a:v)if(a)return true;return false;}template<class F> void each(F f)const{for(int i=0;i<W;i++){L b=v[i];while(b){int t=countr_zero(b);b&=b-1;f(64*i+t);}}}};
struct State{M b;U front;U seen;bool operator==(State const&o)const=default;};
struct H{size_t operator()(State const&s)const{L h=s.front*0x9e3779b97f4a7c15ULL+s.seen;for(L x:s.b.v){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;x^=x>>31;h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
int main(int argc,char**argv){
 int j=argc>1?atoi(argv[1]):4,k=argc>2?atoi(argv[2]):2,lim=argc>3?atoi(argv[3]):25,lo=argc>4?atoi(argv[4]):0,hi=argc>5?atoi(argv[5]):100000000;
 if(j<1||j>4||k<1||k>3||lim<k||lo<0)return 1;
 int allc=(1<<j)-1,cp=j*(j-1)/2; uint64_t tot=0;int best=0;
 vector<int> ac_hist(lim+1),mx_hist(lim+1);
 for(int cb=lo;cb<(1<<cp)&&cb<=hi;cb++){
  vector<int> adj(j);int p=0;for(int a=0;a<j;a++)for(int b=a+1;b<j;b++,p++)if(cb>>p&1){adj[a]|=1<<b;adj[b]|=1<<a;}
  vector<int>S(j),A(j);int I=0;for(int i=0;i<j;i++){bool c=false;for(int h=0;h<i;h++)if((adj[h]&~((1<<i)-1))==(1<<i))c=true;if(!c)I|=1<<i;}
  for(int s=1;s<=allc;s++)for(int a=1;a<=allc;a++){bool ok=true;for(int i=0;i<j;i++)if(!(a>>i&1)&&popcount(U(adj[i]&a))+((s>>i)&1)==1)ok=false;if(ok){S.push_back(s);A.push_back(a);}}
  int t=S.size(),goal=allc|(I<<j);vector<U>mark(t);vector<M>req(t),pos(t),compat(t),cov(j);M all;
  for(int x=0;x<t;x++){
   all.set(x);if(x<j)mark[x]=1<<x;else{int b=bit_width(U(S[x]))-1;mark[x]=((I>>b)&1)<<(j+b);cov[b].set(x);}
   for(int y=0;y<t;y++){
    bool e0,e1;
    if(x<j&&y<j){e1=(adj[x]>>y)&1;e0=!e1;}
    else if(x<j||y<j){int c=min(x,y),z=max(x,y);e1=(S[z]>>c)&1;e0=!e1;}
    else{int a=popcount(U(S[x]&A[y])),b=popcount(U(S[y]&A[x]));e0=a!=1&&b!=1;e1=a>0&&b>0;}
    if(!e0)req[x].set(y);if(e1)pos[x].set(y);if(e0||e1)compat[x].set(y);
   }
  }
  auto pack=[&](array<int,3> f,M b,U seen){sort(f.begin(),f.begin()+k);U p=0;for(int i=0;i<k;i++)p|=U(f[i])<<(8*i);return State{b,p,seen};};
  auto viable=[&](M b,U s){U miss=goal&~s;if((miss&allc)&b.v[0])return false;for(int i=0;i<j;i++)if((miss>>(j+i)&1)&&!(cov[i]&~b).any())return false;return true;};
  unordered_set<State,H> cur,nxt;
  array<int,3> f{};
  auto gen=[&](auto&&self,int i,int lb,U seen)->void{if(i==k){cur.insert(pack(f,{},seen));return;}for(int x=lb;x<t;x++){if(x<j&&(seen&(1U<<x)))continue;bool ok=true;for(int h=0;h<i;h++)if(!compat[x].has(f[h]))ok=false;if(!ok)continue;f[i]=x;self(self,i+1,x,seen|mark[x]);}};gen(gen,0,0,0);
  int mx=0;uint64_t local=0;vector<size_t> counts;bool live=false;
  for(int n=k;n<=lim&&!cur.empty();n++){
   size_t ac=0;for(auto const&s:cur)if(s.seen==U(goal))ac++;
   if(ac){mx=n;ac_hist[n]++;}counts.push_back(cur.size());local+=cur.size();
   if(n==lim){live=true;break;}nxt.clear();
   for(auto const&s:cur){
    array<int,3> g{};for(int i=0;i<k;i++)g[i]=(s.front>>(8*i))&255;
    M bad=s.b;bad.v[0]|=s.seen&allc;M available=all&~bad;
    for(int i=0;i<k;i++){
     int x=g[i];if(i&&x==g[i-1])continue;
     M b=s.b|req[x],choices=available&pos[x];for(int h=0;h<k;h++)if(h!=i)choices=choices&compat[g[h]];
     choices.each([&](int y){U seen=s.seen|mark[y];if(!viable(b,seen))return;auto f=g;f[i]=y;nxt.insert(pack(f,b,seen));});
    }
   }
   cur.swap(nxt);
  }
  best=max(best,mx);tot+=local;mx_hist[mx]++;
  cout<<"core="<<cb<<" types="<<t<<" max="<<mx<<" states="<<local<<" live="<<live<<" levels=";for(auto c:counts)cout<<c<<",";cout<<"\n";cout.flush();
 }
 cerr<<"total_states="<<tot<<" maxoverall="<<best<<" hist=";for(int n=0;n<=lim;n++)if(mx_hist[n])cerr<<n<<":"<<mx_hist[n]<<",";cerr<<" accept_cores=";for(int n=0;n<=lim;n++)if(ac_hist[n])cerr<<n<<":"<<ac_hist[n]<<",";cerr<<"\n";
}
