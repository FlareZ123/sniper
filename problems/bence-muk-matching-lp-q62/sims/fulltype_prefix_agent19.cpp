// Full-type exact rank witnesses for Bence-Muk Q6.2, extending A98. C++17 + Boost.Multiprecision.
// Input: r Q, n+1 boundary integers, D, 8*2^Q x weights, 2*2^Q y caps.
// Optional argument 'data': read only r,Q,boundaries; output hist/edges/triples.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=cpp_int; using U=uint64_t;
int r,n,Q,T; vector<int> u,x,y; int D;
void require(bool b){if(!b)throw runtime_error("certificate check failed");}
I choose(int a,int b){I z=1;for(int i=1;i<=b;i++)z=z*(a-i+1)/i;return z;}
int F(int s,int t){return s<0?-1:min(r,(t-s)/2);}
int G(int s,int t,int prev){return s<0?-1:max(-1,min(prev,t-2*s));}
int flag(int z,int v,int t){return z&&v>=0&&2*u[t]+v>t?(z==2||v>=u[t]?2:1):0;}
bool allowed(int s,int t){return s>=0&&3*s>t;}
bool valid(int s,int t){return s>=0&&s<=r&&s<=t&&s>=r-(n-t);}
// State at t: s(t), suffix minima for G(s), G(F(s)), G(G(s));
// seven ternary H flags (s,F,G,FF,FG,GF,GG); allowed flags for s,F,G.
using State=array<int,6>;
struct Hash{size_t operator()(const State& a)const{size_t h=0;for(int v:a)h=h*1000003u+v+1;return h;}};
int pow3[]={1,3,9,27,81,243,729};
State step(State a,int s,int t){int f=F(s,t),g=G(s,t,a[1]),gf=G(f,t,a[2]),gg=G(g,t,a[3]);int v[]={s,f,g,F(f,t),gf,F(g,t),gg};int z=0;for(int i=0;i<7;i++)z+=pow3[i]*flag(a[4]/pow3[i]%3,v[i],t);int b=a[5]|int(allowed(s,t))|int(allowed(f,t))*2|int(allowed(g,t))*4;return {s,g,gf,gg,z,b};}
int type(int m,int h,int f,int g){return m+T*(h+2*!f+4*!g);}
map<int,I> hist;set<pair<int,int>> pairs;I V=0,A=0;
void prefix(State a,int t,int sm,int fm,int gm,const I&w){
 if(t){int f=F(a[0],t);for(int b=0;b<=1;b++){int s=a[0]-b;if(!valid(s,t-1))continue;State c=step(a,s,t-1);int f0=F(s,t-1);prefix(c,t-1,sm+(b<<(t-1)),fm+((f-f0)<<(t-1)),gm+((a[1]>=0&&c[1]>=0&&a[1]>c[1])<<(t-1)),w);}return;}
 V+=w;if(!(a[5]&1))return;A+=w;int h[7];for(int i=0;i<7;i++)h[i]=a[4]/pow3[i]%3==2;int z=type(sm,h[0],h[1],h[2]);hist[z]+=w;
 if(a[5]&2){int j=type(fm,h[1],h[3],h[4]);pairs.insert(minmax(z,j));}
 if(a[1]>=0&&(a[5]&4)){int j=type(gm,h[2],h[5],h[6]);pairs.insert(minmax(z,j));}
}
void singles(){unordered_map<State,I,Hash> cur,nxt;cur[step({r,r,r,r,1093,0},r,n)]=1;
 for(int t=n-1;t>=Q;t--){nxt.clear();for(const auto&[a,w]:cur)for(int b=0;b<=1;b++){int s=a[0]-b;if(valid(s,t))nxt[step(a,s,t)]+=w;}cur.swap(nxt);}
 for(const auto&[a,w]:cur)prefix(a,Q,0,0,0,w);
 require(V==choose(n,r));I total=0;for(auto&[z,w]:hist)total+=w;require(total==A);
}
// Full matching type, rather than A98's coarse H/prefix cap.
// State component: current count, suffix minimum for G, three ternary
// H flags for s,F(s),G(s), and the Allowed flag of s.
using W=uint32_t;
int SC(W a){return a&63;}
int GC(W a){return ((a>>6)&63)-1;}
int HC(W a){return (a>>12)&31;}
bool AC(W a){return (a>>17)&1;}
W encfull(int s,int g,int h,bool a){assert(0<=s&&s<=r&&-1<=g&&g<=r&&0<=h&&h<27);return W(s)|W(g+1)<<6|W(h)<<12|W(a)<<17;}
W fullstep(W a,int s,int t){
 int f=F(s,t),g=G(s,t,GC(a)),h=HC(a);
 int nf=flag(h%3,s,t)+3*flag(h/3%3,f,t)+9*flag(h/9,g,t);
 return encfull(s,g,nf,AC(a)||allowed(s,t));
}
U fullpack(array<W,3>a){sort(a.begin(),a.end());return U(a[0])+(U(a[1])<<18)+(U(a[2])<<36);}
array<W,3> fullunpack(U a){return {W(a&262143),W((a>>18)&262143),W((a>>36)&262143)};}
bool fullnext(array<W,3>a,int t,int b,array<W,3>&c){
 if(b==3&&SC(a[0])+SC(a[1])+SC(a[2])==t)return false;
 if(b<3&&SC(a[b])==0)return false;
 for(int i=0;i<3;i++){int s=SC(a[i])-(i==b);if(!valid(s,t-1))return false;c[i]=fullstep(a[i],s,t-1);}return true;
}
set<array<int,3>> triples;
int finish(W a,int m){
 assert(__builtin_popcount((unsigned)m)==SC(a));
 for(int t=Q;t>0;t--)a=fullstep(a,SC(a)-((m>>(t-1))&1),t-1);
 assert(SC(a)==0);if(!AC(a))return -1;int h=HC(a);
 return type(m,h%3==2,h/3%3==2,h/9==2);
}
void matching(){
 W c=fullstep(encfull(r,r,13,false),r,n);
 unordered_set<U> cur{fullpack({c,c,c})},nxt;
 for(int t=n;t>Q;t--){
   nxt.clear();nxt.reserve(cur.size()*2+8);
   for(U a:cur){auto x=fullunpack(a);array<W,3> y;
     for(int b=0;b<4;b++){
       if(b>0&&b<3&&x[b]==x[b-1])continue;
       if(fullnext(x,t,b,y))nxt.insert(fullpack(y));
     }}
   cur.swap(nxt);
   if(t%6==0||t==Q+1)cerr<<"FULL SUFFIX t "<<t-1<<" states "<<cur.size()<<"\n";
 }
 // Enumerate disjoint prefixes once by their count triple. There can
 // be zero or one omitted position, according to suffix state counts.
 vector<vector<array<int,3>>> parts((Q+1)*(Q+1)*(Q+1));
 auto key=[&](int a,int b,int c){return (a*(Q+1)+b)*(Q+1)+c;};
 auto enumerate=[&](auto&& self,int t,array<int,3>m,bool omitted)->void{
   if(t==Q){int a=__builtin_popcount((unsigned)m[0]),b=__builtin_popcount((unsigned)m[1]),c=__builtin_popcount((unsigned)m[2]);parts[key(a,b,c)].push_back(m);return;}
   for(int j=0;j<3;j++){m[j]|=1<<t;self(self,t+1,m,omitted);m[j]^=1<<t;}
   if(!omitted)self(self,t+1,m,true);
 };
 enumerate(enumerate,0,{0,0,0},false);
 // Cache the complete prefix-to-type map for each component state.
 unordered_map<W,vector<int>> cache;
 auto values=[&](W a)->const vector<int>&{
   auto it=cache.find(a);if(it!=cache.end())return it->second;
   vector<int> v(T,-1);
   for(int m=0;m<T;m++)if(__builtin_popcount((unsigned)m)==SC(a))v[m]=finish(a,m);
   return cache.emplace(a,move(v)).first->second;
 };
 unordered_set<U> ts;
 for(U a:cur){auto x=fullunpack(a);const auto& v=values(x[0]);const auto& w=values(x[1]);const auto& z=values(x[2]);
   for(auto m:parts[key(SC(x[0]),SC(x[1]),SC(x[2]))]){
     array<int,3> q{v[m[0]],w[m[1]],z[m[2]]};if(q[0]<0||q[1]<0||q[2]<0)continue;
     sort(q.begin(),q.end());assert(q[2]<8*T&&q[2]<32768);ts.insert(U(q[0])+(U(q[1])<<15)+(U(q[2])<<30));
   }
 }
 for(U a:ts)triples.insert({int(a&32767),int((a>>15)&32767),int((a>>30)&32767)});
 cerr<<"FULL matching types "<<triples.size()<<" component states "<<cache.size()<<"\n";
}
void certificate(){require(bool(cin>>D)&&D>0);x.resize(8*T);for(int&v:x)require(bool(cin>>v)&&v>=0&&v<=D);
 for(int i=0;i<8*T;i++){for(int j=0;j<Q+3;j++)if(!(i>>j&1))require(x[i]<=x[i|(1<<j)]);for(int j=1;j<Q;j++)if((i>>j&1)&&!(i>>(j-1)&1))require(x[i]<=x[i^(3<<(j-1))]);}
 I sum=0;for(auto&[z,w]:hist){sum+=w*x[z];}for(auto [a,b]:pairs)require(x[a]+x[b]<=D);for(auto a:triples)require(x[a[0]]+x[a[1]]+x[a[2]]<=2*D);
 I target=choose(n,r)-choose(n-2,r),gap=sum-D*target;cout<<"V "<<V<<"\nA "<<A<<"\nU "<<target<<"\nD "<<D<<"\nS "<<sum<<"\ngap "<<gap<<"\n";require(gap>=0);}
int main(int argc,char**argv){require(bool(cin>>r>>Q)&&r>=1&&r<=60);n=3*r+1;require(Q>=1&&Q<=min(10,n));T=1<<Q;u.resize(n+1);for(int t=0;t<=n;t++)require(bool(cin>>u[t])&&3*u[t]>t&&u[t]<=r+1);singles();matching();cerr<<"types "<<hist.size()<<" pair edges "<<pairs.size()<<" matching types "<<triples.size()<<"\n";
 if(argc>1&&string(argv[1])=="data"){cout<<"base "<<V<<" "<<A<<"\n";for(auto&[z,w]:hist)cout<<"w "<<z<<" "<<w<<"\n";for(auto [a,b]:pairs)cout<<"e "<<a<<" "<<b<<"\n";for(auto a:triples)cout<<"t "<<a[0]<<" "<<a[1]<<" "<<a[2]<<"\n";}else certificate();}
