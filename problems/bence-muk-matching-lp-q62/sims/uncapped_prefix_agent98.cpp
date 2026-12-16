// Exact rank witnesses for Bence-Muk Q6.2. C++17 + Boost.Multiprecision.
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
// Matching triples: all but one vertex is used. Retain only prefix mask and H,
// with y the upper envelope of all actual full types of each coarse type.
int enc(int s,int h,int a){return s+128*h+512*a;}int S(int k){return k%128;}int H(int k){return k/128%4;}int Al(int k){return k/512;}
int trstep(int k,int b,int t){int s=S(k)-b;return enc(s,flag(H(k),s,t),Al(k)||allowed(s,t));}
U pack(array<int,3>a){sort(a.begin(),a.end());return U(a[0])+(U(a[1])<<10)+(U(a[2])<<20);}
array<int,3> unpack(U k){return {int(k&1023),int((k>>10)&1023),int((k>>20)&1023)};}
set<array<int,3>> triples;
// b=3 omits a vertex; permitted only if the unprocessed prefix contains it.
bool trnext(array<int,3>a,int t,int b,array<int,3>&c){if(b==3&&S(a[0])+S(a[1])+S(a[2])==t)return false;if(b<3&&S(a[b])==0)return false;for(int i=0;i<3;i++){c[i]=trstep(a[i],i==b,t-1);if(!valid(S(c[i]),t-1))return false;}return true;}
void trprefix(array<int,3>a,int t,array<int,3>m){if(!t){if(Al(a[0])&&Al(a[1])&&Al(a[2])){for(int i=0;i<3;i++)m[i]+=T*(H(a[i])==2);sort(m.begin(),m.end());triples.insert(m);}return;}
 for(int b=0;b<4;b++){array<int,3>c,z=m;if(!trnext(a,t,b,c))continue;if(b<3)z[b]+=1<<(t-1);trprefix(c,t-1,z);}}
void matching(){int c=trstep(enc(r,1,0),0,n);unordered_set<U>cur{pack({c,c,c})},nxt;
 for(int t=n;t>Q;t--){nxt.clear();for(U k:cur)for(int b=0;b<4;b++){array<int,3>a=unpack(k),z;if(trnext(a,t,b,z))nxt.insert(pack(z));}cur.swap(nxt);}
 for(U k:cur)trprefix(unpack(k),Q,{0,0,0});}
void certificate(){require(bool(cin>>D)&&D>0);x.resize(8*T);y.resize(2*T);for(int&v:x)require(bool(cin>>v)&&v>=0&&v<=D);for(int&v:y)require(bool(cin>>v)&&v>=0&&v<=D);
 for(int i=0;i<8*T;i++){for(int j=0;j<Q+3;j++)if(!(i>>j&1))require(x[i]<=x[i|(1<<j)]);for(int j=1;j<Q;j++)if((i>>j&1)&&!(i>>(j-1)&1))require(x[i]<=x[i^(3<<(j-1))]);}
 I sum=0;for(auto&[z,w]:hist){require(x[z]<=y[z%(2*T)]);sum+=w*x[z];}for(auto [a,b]:pairs)require(x[a]+x[b]<=D);for(auto a:triples)require(y[a[0]]+y[a[1]]+y[a[2]]<=2*D);
 I target=choose(n,r)-choose(n-2,r),gap=sum-D*target;cout<<"V "<<V<<"\nA "<<A<<"\nU "<<target<<"\nD "<<D<<"\nS "<<sum<<"\ngap "<<gap<<"\n";require(gap>0);}
int main(int argc,char**argv){require(bool(cin>>r>>Q)&&r>=1&&r<=125);n=3*r+1;require(Q>=1&&Q<=min(12,n));T=1<<Q;u.resize(n+1);for(int t=0;t<=n;t++)require(bool(cin>>u[t])&&3*u[t]>t&&u[t]<=r+1);singles();matching();cerr<<"types "<<hist.size()<<" pair edges "<<pairs.size()<<" matching types "<<triples.size()<<"\n";
 if(argc>1&&string(argv[1])=="data"){cout<<"base "<<V<<" "<<A<<"\n";for(auto&[z,w]:hist)cout<<"w "<<z<<" "<<w<<"\n";for(auto [a,b]:pairs)cout<<"e "<<a<<" "<<b<<"\n";for(auto a:triples)cout<<"t "<<a[0]<<" "<<a[1]<<" "<<a[2]<<"\n";}else certificate();}
