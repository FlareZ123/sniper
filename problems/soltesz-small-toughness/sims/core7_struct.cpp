// Exhaustive structural generator for seven-high-vertex reciprocal toughness.
// Outputs necessary configurations only. A complete exclusion also requires
// exact checked Farkas/attachment branch certificates for every output record.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using U=__uint128_t;
constexpr int N=7,F=(1<<N)-1, M=N*(N-1)/2;
constexpr uint32_t E=(1u<<M)-1;
using Mask=uint32_t;
int pu[M],pv[M],pidx[N][N],pm[M],pc[1<<N];
Mask inside[1<<N],crossm[1<<N][1<<N];
U hasv[N],containsEdge[M];
vector<array<int,M>> perms;
struct Stats {uint64_t raw=0,col=0,connected=0,structural=0,configs=0,branches=0,prune=0;};
Stats stats;
U bit(int x){return U(1)<<x;}
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int take(U &x){int r;if((uint64_t)x)r=__builtin_ctzll((uint64_t)x);else r=64+__builtin_ctzll((uint64_t)(x>>64));x^=bit(r);return r;}
int take32(Mask &x){int r=__builtin_ctz(x);x^=1u<<r;return r;}
array<int,N> adj(Mask e){array<int,N>a{};while(e){int i=take32(e);a[pu[i]]|=1<<pv[i];a[pv[i]]|=1<<pu[i];}return a;}
int reach(const array<int,N>&a,int s,int v){int q=1<<v,seen=q;s^=q;while(q){int x=__builtin_ctz(q);q^=1<<x;int z=a[x]&s;s^=z;q|=z;seen|=z;}return seen;}
int cc(const array<int,N>&a,int s){int c=0;while(s){int v=__builtin_ctz(s);s^=reach(a,s,v);++c;}return c;}
int cc(Mask h,int s){return cc(adj(h),s);}
Mask trans(Mask h,const array<int,M>&p){Mask z=0;while(h)z|=1u<<p[take32(h)];return z;}
bool star(Mask h){if(!h)return true;int common=F;while(h)common&=pm[take32(h)];return common!=0;}
Mask effective(Mask H,U allowed){Mask a=0,hh=H;while(hh){int i=take32(hh);if((allowed&hasv[pu[i]]&~hasv[pv[i]])&&(allowed&hasv[pv[i]]&~hasv[pu[i]]))a|=1u<<i;}return a;}
void init(){int p=0;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++){pu[p]=u;pv[p]=v;pidx[u][v]=pidx[v][u]=p;pm[p]=(1<<u)|(1<<v);p++;}for(int s=0;s<=F;s++){pc[s]=__builtin_popcount(s);for(int v=0;v<N;v++)if(s>>v&1)hasv[v]|=bit(s);for(int i=0;i<M;i++)if((s&pm[i])==pm[i]){inside[s]|=1u<<i;containsEdge[i]|=bit(s);}}for(int s=0;s<=F;s++)for(int t=0;t<=F;t++)if(!(s&t)){for(int i=0;i<M;i++)if(((s>>pu[i]&1)&&(t>>pv[i]&1))||((s>>pv[i]&1)&&(t>>pu[i]&1)))crossm[s][t]|=1u<<i;}array<int,N>q{};iota(q.begin(),q.end(),0);do{array<int,M>p{};for(int i=0;i<M;i++)p[i]=pidx[q[pu[i]]][q[pv[i]]];perms.push_back(p);}while(next_permutation(q.begin(),q.end()));}
struct Choice{int S,T;U req;};
struct State{U req,forb;bool operator==(const State&o)const{return req==o.req&&forb==o.forb;}};
struct Hash{size_t operator()(const State&s)const{auto mix=[](uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};return mix((uint64_t)s.req)^mix((uint64_t)(s.req>>64)+1)^mix((uint64_t)s.forb+2)^mix((uint64_t)(s.forb>>64)+3);}};
struct Color {
 Mask H,J,K,Ap;array<int,N>ka,ha;int c[1<<N],dh[N];U allowed,types;
 U att[1<<N][N]{}; // candidate tight masks per type attachment
 U witness[M]{},sat[M]{};
 U bad[1<<N]{}; // pairs incompatible with tightness
 int rank[1<<N][1<<N]{};
 vector<int> hs,as;
 vector<Choice> choices[M];
 unordered_set<State,Hash> seen,outputs;
 Color(Mask h,Mask j):H(h),J(j),K(h|j),ka(adj(K)),ha(adj(H)){Mask z=h;while(z)hs.push_back(take32(z));for(int v=0;v<N;v++)dh[v]=pc[ha[v]];}
 bool isoOK(int S,Mask A){if(A&(E^inside[F^S]))return true; // possible A endpoint in S
     if(c[S]<2)return false;int rem=F^S;while(rem){int w=reach(ka,rem,__builtin_ctz(rem));rem^=w;Mask a=A&inside[w];if(__builtin_popcount(a)<3||star(a))return false;}return true;}
 bool basic(){if(K==E||cc(ka,F)!=1)return false;for(int i:hs)if(cc(K^(1u<<i),F)!=1)return false;++stats.connected;
  for(int s=0;s<=F;s++)c[s]=cc(ka,F^s);
  allowed=0;types=0;for(int t=1;t<F;t++)if(!(pc[t]==2&&(inside[t]&H))&&!(pc[t]==N-1&&dh[__builtin_ctz(F^t)]<2))allowed|=bit(t);
  for(int s=1;s<=F;s++)if(pc[s]>=2&&!(inside[s]&~J))types|=bit(s);
  // Structural attachment options independent of multiplicities.
  U ns=types;while(ns){int t=take(ns);for(int v=0;v<N;v++)if(t>>v&1){U a=allowed&~hasv[v];while(a){int T=take(a),o=t&~T&~(1<<v);if(!o||!(reach(adj(K&~crossm[1<<v][o]),F^T,v)&o))att[t][v]|=bit(T);}}}
  for(int i:hs){sat[i]=allowed&containsEdge[i];U a=allowed&~(hasv[pu[i]]|hasv[pv[i]]);auto ke=adj(K^(1u<<i));while(a){int t=take(a);if(pc[t]>=2&&cc(ke,F^t)==c[t]+1)witness[i]|=bit(t);}if(!sat[i]||!witness[i])return false;}
  // Iterate necessary type, cut and effective-core support.
  bool changed=true;while(changed){U olda=allowed,oldn=types;
    ns=types;while(ns){int t=take(ns);for(int v=0;v<N;v++)if((t>>v&1)&&!(att[t][v]&allowed)){types^=bit(t);break;}}
    Mask covered=0;ns=types;while(ns)covered|=inside[take(ns)];if(covered!=J)return false;
    U a=allowed;while(a){int S=take(a),W=0;ns=types;while(ns){int t=take(ns);if((t&S)==t)W|=t;}if((!W&&2*pc[S]>c[S])||(W&&W!=S&&2*(pc[S]-pc[W])>c[S]-c[W]))allowed^=bit(S);}
    Ap=effective(H,allowed);if(__builtin_popcount(Ap)<4||star(Ap))return false;
    a=allowed;while(a){int S=take(a);if(__builtin_popcount(Ap&~inside[S])<2||!isoOK(S,Ap))allowed^=bit(S);}
    for(int v=0;v<N;v++)if(!(allowed&~hasv[v]))return false;
    for(int i:hs){U ss=sat[i]&allowed,tt=witness[i]&allowed;if(!ss||!tt)return false;U oks=0,okt=0;U w=tt;while(w){int T=take(w);U s=ss;while(s){int S=take(s),I=S&T,D=T&~S,A=S&~T;if(!I||!D)continue;Mask X=H&crossm[A][D];if(!X)continue;int r=cc(K^X,F^I)-c[I];if(r<=0||(r==1&&!(allowed&bit(I))))continue;oks|=bit(S);okt|=bit(T);}}
      if(!oks||!okt)return false;allowed&=~((ss&~oks)|(tt&~okt));}
    changed=olda!=allowed||oldn!=types;
  }
  // If every direct edge is forced to use a co-two witness, H2=H.
  bool someNonCo=false;for(int i:hs){witness[i]&=allowed;sat[i]&=allowed;if(!witness[i]||!sat[i])return false;if(witness[i]&~bit(F^pm[i]))someNonCo=true;}
  if(!someNonCo)return false;
  ++stats.structural;return true;
 }
 void prepare(){
  U a=allowed;while(a){int s=take(a);U b=a;while(b){int t=take(b),I=s&t;Mask X=H&crossm[s&~t][t&~s];int r=X?cc(K^X,F^I)-c[I]:0;rank[s][t]=rank[t][s]=r;}}
  for(int i:hs){U a=witness[i];while(a){int T=take(a);U b=sat[i];while(b){int S=take(b),I=S&T,D=T&~S;int r=rank[S][T];if(!I||!D||!r||(r==1&&!(allowed&bit(I)))){bad[S]|=bit(T);bad[T]|=bit(S);continue;}U req=bit(S)|bit(T);if(r==1)req|=bit(I);choices[i].push_back({S,T,req});}}}
 }
 bool close(State &s){
  bool change=true;while(change){U oldr=s.req,oldf=s.forb;if(s.req&s.forb)return false;U a=s.req;while(a){int t=take(a);s.forb|=bad[t];}
    a=s.req;while(a){int t=take(a);U b=a;while(b){int u=take(b),I=t&u,V=t|u,r=rank[t][u];if(!I)continue;if(r==0){s.req|=bit(I)|bit(V);}else if(r==1){bool fi=s.forb&bit(I),fv=s.forb&bit(V);if(fi&&fv)return false;if(fi)s.req|=bit(V);if(fv)s.req|=bit(I);}}}
    // For every required witness and saturation, the union cannot be tight.
    for(int i:hs){U a=s.req&witness[i];while(a){int T=take(a);U b=s.req&sat[i];while(b){int S=take(b);s.forb|=bit(S|T);if(rank[S][T]==1)s.req|=bit(S&T);}}}
    if(s.req&s.forb)return false;change=oldr!=s.req||oldf!=s.forb;
  }
  // Required co-two edges must be part of a star or clique, and any >=2
  // force their support to have no indirect adjacency.
  Mask co=0;int P=0;for(int i:hs)if(s.req&bit(F^pm[i])){co|=1u<<i;P|=pm[i];}
  if(co==H)return false;if(__builtin_popcount(co)>=2){if(J&inside[P])return false;if(!star(co)&&(inside[P]&~H))return false;}
  U ats=allowed&~s.forb;Mask A=effective(H,ats);if(__builtin_popcount(A)<4||star(A))return false;
  U a=s.req;while(a){int T=take(a);if(__builtin_popcount(A&~inside[T])<2||!isoOK(T,A))return false;}
  // All direct witness/saturation obligations must remain possible.
  for(int i:hs)if(!(ats&sat[i])||!(ats&witness[i]))return false;
  return true;
 }
 void output(State s){if(!outputs.insert(s).second)return;U ats=allowed&~s.forb,ns=types,Ns=types;Mask covered=0;while(ns){int t=take(ns);bool ok=true;for(int v=0;v<N;v++)if((t>>v&1)&&!(att[t][v]&ats)){ok=false;break;}if(!ok)Ns^=bit(t);else covered|=inside[t];}if(covered!=J)return;for(int v=0;v<N;v++)if(!(ats&~hasv[v]))return;Mask A=effective(H,ats);++stats.configs;
  cout<<H<<' '<<J<<' '<<(uint64_t)s.req<<' '<<(uint64_t)(s.req>>64)<<' '<<(uint64_t)s.forb<<' '<<(uint64_t)(s.forb>>64)<<' '<<(uint64_t)Ns<<' '<<(uint64_t)(Ns>>64)<<' '<<A<<'\n';
 }
 void dfs(State s){++stats.branches;if(!close(s)){++stats.prune;return;}if(!seen.insert(s).second)return;int best=-1,nBest=1<<30;for(int i:hs){if((s.req&witness[i])&&(s.req&sat[i]))continue;int n=0;for(auto &ch:choices[i])if(!(ch.req&s.forb))++n;if(!n)return;if(n<nBest){best=i;nBest=n;}}if(best<0){output(s);return;}for(auto &ch:choices[best])if(!(ch.req&s.forb))dfs({s.req|ch.req,s.forb});}
 void run(){if(!basic())return;prepare();dfs({0,~allowed});}
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);init();int shard=argc>1?atoi(argv[1]):0,shards=argc>2?atoi(argv[2]):1;assert(shard>=0&&shard<shards);vector<uint8_t>seenH(E+1);int rep=0;auto start=chrono::steady_clock::now();for(Mask h=1;h<=E;h++){if(seenH[h])continue;vector<const array<int,M>*>autos;for(auto&p:perms){Mask g=trans(h,p);seenH[g]=1;if(g==h)autos.push_back(&p);}if(__builtin_popcount(h)<4||star(h))continue;int rid=rep++;if(rid%shards!=shard)continue;Mask free=E^h;for(Mask j=free;;j=(j-1)&free){++stats.raw;bool canonical=true;for(auto*p:autos)if(trans(j,*p)<j){canonical=false;break;}if(canonical){++stats.col;Color(h,j).run();}if(!j)break;}if(rid%32==shard){auto s=chrono::duration<double>(chrono::steady_clock::now()-start).count();cerr<<"rep="<<rid<<" raw="<<stats.raw<<" col="<<stats.col<<" conn="<<stats.connected<<" structural="<<stats.structural<<" configs="<<stats.configs<<" branches="<<stats.branches<<" sec="<<s<<'\n';}}
 cerr<<"DONE rep="<<rep<<" raw="<<stats.raw<<" col="<<stats.col<<" conn="<<stats.connected<<" structural="<<stats.structural<<" configs="<<stats.configs<<" branches="<<stats.branches<<" prune="<<stats.prune<<"\n";
}
