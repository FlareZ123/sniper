// Exact certificate for the all-length five-color width-three strip theorem.
// Compile: g++ -O3 -std=c++17 all-length-width-three-agent1.cpp -o strip
// Requires the existing exact conflict-directed path search header. No budgets.
#include "width-three-conflict-agent4.hpp"
#include <functional>
#include <map>
#include <set>
#include <tuple>

namespace strip {
constexpr int L=120; // vertices per 40-column block
const array<string,2> B={
 "303132343010242101343230313424010242313034323101424010323431303242101324101232404143424010323401323010424143404232101323",
 "303132343010242101343230313424010242313034323101424310424101323034313242010423010232414340424101323010424341404232101323"
};
char twist(char c,int phase){return phase&&c>='3'?char('7'-c+'0'):c;}
string encode(const string&s){string w;for(int i=0;i<(int)s.size();++i)for(char c:B[s[i]-'0'])w+=twist(c,i&1);return w;}
int type(int u){return u/L;} int pos(int u){return u%L;}
char color(int u){return B[type(u)][pos(u)];}
int edgeMask(char x,char y){assert(x!=y);if(x>y)swap(x,y);int k=0;for(char a='0';a<'5';a++)for(char b=a+1;b<'5';b++,k++)if(x==a&&y==b)return 1<<k;assert(false);return 0;}
void proper_and_mask(){int V=0,H=0;for(int a=0;a<2;a++)for(int b=0;b<2;b++){
 string w=encode(string{char('0'+a),char('0'+b)});
 for(int x=0;x<(int)w.size();x++){if(x%3<2)V|=edgeMask(w[x],w[x+1]);if(x+3<(int)w.size())H|=edgeMask(w[x],w[x+3]);}
 }string mask;for(int k=0;k<10;k++)mask+=char('0'+((V>>k)&1)+2*((H>>k)&1));assert(mask=="1233233333");cout<<"proper and orientation mask "<<mask<<endl;
}

// A base edge carries a signed block-index increment d. Crossing a boundary
// changes phase; internal edges do not. Pair states use relative phase g.
struct Arc{int to,d;};
struct Sync{
 static constexpr int N=2*L,Z=2*N*N;
 vector<vector<Arc>> G;
 vector<int> C,P,S;
 vector<vector<int>> comps;
 vector<bool> badS;
 int exceptional=-1;
 Sync():G(N),C(Z,-1),P(Z),S(Z){
  for(int u=0;u<N;u++){
   int i=type(u),p=pos(u);
   for(int q:{p-3,p+3,p%3?p-1:-1,p%3<2?p+1:-1})if(q>=0&&q<L)G[u].push_back({i*L+q,0});
   if(p<3)for(int j=0;j<2;j++)G[u].push_back({j*L+L-3+p,-1});
   if(p>=L-3)for(int j=0;j<2;j++)G[u].push_back({j*L+p%3,1});
  }
  for(int u=0;u<N;u++)for(int v=0;v<N;v++)for(int g=0;g<2;g++){
   int z=enc(u,v,g);if(C[z]>=0||color(u)!=twist(color(v),g))continue;
   int c=comps.size();vector<int> Q={z};C[z]=c;P[z]=S[z]=0;bool bs=false;
   for(size_t h=0;h<Q.size();h++){int x=Q[h];edges(x,[&](int y,int a,int b){
     int p=P[x]+b-a,s=S[x]+a+b;
     if(C[y]<0)C[y]=c,P[y]=p,S[y]=s,Q.push_back(y);
     else{assert(C[y]==c&&P[y]==p);bs|=S[y]!=s;}
   });}
   comps.push_back(move(Q));badS.push_back(bs);
   if(bs){assert(exceptional<0);exceptional=c;}
  }
  assert(comps.size()==2453&&exceptional>=0&&comps[exceptional].size()==4012);
  int count=0,diag=0,dp=0,ordinarySpan=0;
  for(int c=0;c<(int)comps.size();c++){
   count+=comps[c].size();if(badS[c]){for(int z:comps[c]){int u,v,g;dec(z,u,v,g);if(u==v&&g==0){if(!diag)dp=P[z];else assert(P[z]==dp);diag++;}}continue;}
   int mnA=0,mxA=0,mnB=0,mxB=0;
   for(int z:comps[c]){assert((S[z]-P[z])%2==0);int a=(S[z]-P[z])/2,b=(S[z]+P[z])/2;mnA=min(mnA,a);mxA=max(mxA,a);mnB=min(mnB,b);mxB=max(mxB,b);}
   ordinarySpan=max({ordinarySpan,mxA-mnA,mxB-mnB});
  }
  assert(diag==240&&ordinarySpan==1);
  for(int z:comps[exceptional]){P[z]-=dp;assert(abs(P[z])<=1);}
  for(int z:comps[exceptional]){int u,v,g;dec(z,u,v,g);int t=enc(v,u,g);assert(C[t]==exceptional&&P[t]==-P[z]);}
  cout<<"pair graph: states="<<count<<" components="<<comps.size()<<" exceptional="<<comps[exceptional].size()<<" ordinary span="<<ordinarySpan<<endl;
 }
 int enc(int u,int v,int g)const{return (u*N+v)*2+g;}
 void dec(int z,int&u,int&v,int&g)const{g=z%2;z/=2;u=z/N;v=z%N;}
 template<class F> void edges(int z,F f)const{int u,v,g;dec(z,u,v,g);for(auto a:G[u])for(auto b:G[v]){
  int gg=g^(a.d!=0)^(b.d!=0);if(color(a.to)==twist(color(b.to),gg))f(enc(a.to,b.to,gg),a.d,b.d);
 }}
 // Odd d: no paired walk can cross a whole block, even with arbitrary
 // choices of the neighboring block types. a is first index relative to
 // the crossed block; actual second-minus-first index is d+P[z].
 void oddBarrier()const{vector<uint8_t>seen(3*Z);vector<int>Q;auto ok=[&](int z){return z%2==((1+P[z])&1);};
  for(int z:comps[exceptional])if(ok(z))seen[3*z]=1,Q.push_back(3*z);
  for(size_t h=0;h<Q.size();h++){int z=Q[h]/3,a=Q[h]%3-1;assert(a<1);edges(z,[&](int y,int da,int db){int b=a+da;if(b<-1||b>1||!ok(y))return;int w=3*y+b+1;if(!seen[w])seen[w]=1,Q.push_back(w);});}
  cout<<"odd-offset crossing excluded, reached "<<Q.size()<<" lifted states"<<endl;
 }
 // d=0: actual pair coordinates are distinct; if the block indices agree,
 // the types and phase agree. Adjacent block indices have opposite phase.
 bool zeroOK(int z)const{int u,v,g;dec(z,u,v,g);if(P[z]==0)return type(u)==type(v)&&g==0&&u!=v;return g==1;}
 void zeroSpan()const{vector<int>pot(Z,1000000000);int span=0,cc=0;for(int z:comps[exceptional])if(zeroOK(z)&&pot[z]==1000000000){cc++;vector<int>Q={z};pot[z]=0;int lo=0,hi=0;for(size_t h=0;h<Q.size();h++){int x=Q[h];lo=min(lo,pot[x]);hi=max(hi,pot[x]);edges(x,[&](int y,int a,int b){if(!zeroOK(y))return;int p=pot[x]+a;if(pot[y]==1000000000)pot[y]=p,Q.push_back(y);else assert(pot[y]==p);});}span=max(span,hi-lo);}assert(span==1);cout<<"zero-offset components="<<cc<<" first span="<<span<<endl;}
 // Exact mismatch barrier. The first projection crosses three blocks A,
 // and its endpoints are on the adjacent columns of the central block.
 // The second projection is in five blocks Bn, centered at index d.
 // Both coordinate projections must separately be simple. Treat their
 // vertex sets as disjoint, which only relaxes the actual condition.
 void mismatchBarrier()const{
  int cases=0;long long nodes=0,bfs=0;
  for(int x=0;x<8;x++)for(int y=0;y<32;y++)if(((x>>1)^(y>>2))&1){
   string a,b;for(int i=0;i<3;i++)a+=char('0'+((x>>i)&1));for(int i=0;i<5;i++)b+=char('0'+((y>>i)&1));
   constexpr int M=8*L;Check ck(string(M,'0'));vector<int>idx(3*Z,-1),q,Q;
   for(int i=-1;i<=1;i++)for(int z:comps[exceptional]){int u,v,g;dec(z,u,v,g);int j=i+P[z];
    if(g!=(P[z]&1)||type(u)!=a[i+1]-'0'||type(v)!=b[j+2]-'0')continue;
    if((i==-1&&pos(u)<L-3)||(i==1&&pos(u)>=3))continue;
    idx[3*z+i+1]=q.size();q.push_back(((i+1)*L+pos(u))*M+3*L+(j+2)*L+pos(v));Q.push_back(3*z+i+1);
   }
   int m=q.size(),S=m,T=m+1;vector<vector<int>>G(m+2);
   for(int k=0;k<m;k++){int z=Q[k]/3,i=Q[k]%3-1;
    if(i==-1)G[S].push_back(k),G[k].push_back(S);
    if(i==1)G[T].push_back(k),G[k].push_back(T);
    edges(z,[&](int w,int da,int db){int j=i+da;if(j<-1||j>1)return;int v=idx[3*w+j+1];if(v>=0)G[k].push_back(v);});
   }
   Check::Search ss(ck,q,G);assert(!ss.solve());cases++;nodes+=ck.visits;bfs+=ck.bfsvis;
  }
  assert(cases==128);cout<<"mismatch barriers="<<cases<<" search="<<nodes<<" bfs="<<bfs<<endl;
 }
};

// Exact factor cover for the binary synchronizing morphism of Dejean's word.
const string D="0120212012102120210";
const array<string,3> h={"11011001","11001001","00011000"};
string expandD(const string&s){string t;for(char a:s)for(char b:D)t+=char('0'+(a+b-2*'0')%3);return t;}
string expandH(const string&s){string t;for(char a:s)t+=h[a-'0'];return t;}
struct Factors{
 vector<string> texts;map<int,set<string>> cache;
 Factors(){assert(set<string>(h.begin(),h.end()).size()==3);for(auto&a:h)for(auto&b:h)for(auto&c:h)for(int k=1;k<8;k++)assert((a+b).substr(k,8)!=c);
  for(char a='0';a<'3';a++)for(char b='0';b<'3';b++)if(a!=b)texts.push_back(expandH(expandD(expandD(string{a,b}))));
 }
 const set<string>& get(int n){assert(n>0&&n<=152);auto it=cache.find(n);if(it!=cache.end())return it->second;auto&F=cache[n];for(auto&w:texts)for(int i=0;i+n<=(int)w.size();i++)F.insert(w.substr(i,n));return F;}
};

// Exact tests of candidate repetitive simple paths with a fixed positive d
// and first-projection block interval [0,R]. A path need not visit the full
// interval to be accepted by this test, so this is a safe overapproximation.
struct Target{
 const Sync&sy;int d,R;string w;Check ck;int n;long long trials=0;
 Target(const Sync&sy_,int d_,int R_,const string&s):sy(sy_),d(d_),R(R_),w(encode(s)),ck(w),n(w.size()){}
 bool run(const string&s){vector<int>Q;fill(ck.idx.begin(),ck.idx.end(),-1);
  for(int x=0;x<(R+1)*L;x++){int i=x/L;for(int y=max(0,(i+d-1)*L);y<min(n,(i+d+2)*L);y++){
    if(x==y||ck.col[x]!=ck.col[y])continue;int j=y/L;
    int u=(s[i]-'0')*L+x%L,v=(s[j]-'0')*L+y%L,z=sy.enc(u,v,(j-i)&1);
    if(sy.C[z]==sy.exceptional&&j-i-sy.P[z]==d){ck.idx[x*n+y]=Q.size();Q.push_back(x*n+y);}
  }}
  int N=Q.size();vector<vector<int>>GG(N);for(int i=0;i<N;i++){int x=Q[i]/n,y=Q[i]%n;for(int j=0;j<ck.deg[x];j++)for(int k=0;k<ck.deg[y];k++){int xx=ck.adj[x][j],yy=ck.adj[y][k],z=ck.idx[xx*n+yy];if(z>=0)GG[i].push_back(z);}}
  vector<int>comp(N,-1),idx(N);for(int z=0;z<N;z++)if(comp[z]<0){vector<int>W={z};comp[z]=z;
   for(size_t k=0;k<W.size();k++)for(int t:GG[W[k]])if(comp[t]<0)comp[t]=z,W.push_back(t);
   vector<int>left,right,inL(n),inR(n);for(int t:W){int x=Q[t]/n,y=Q[t]%n;if(!inL[x])inL[x]=1,left.push_back(x);if(!inR[y])inR[y]=1,right.push_back(y);}
   vector<pair<int,int>>mid;for(int x:left)for(int j=0;j<ck.deg[x];j++){int y=ck.adj[x][j];if(inR[y])mid.emplace_back(x,y);}if(mid.empty())continue;
   // Compress only the middle of the first-coordinate block interval.
   // Every path through omitted states can be replaced by an edge between
   // retained neighbors of their component. Ignore all omitted collisions.
   vector<int>qq;vector<char>keep(N);for(int t:W){int x=Q[t]/n/L;keep[t]=(x<=R-d+2||x>=d-2);if(keep[t])idx[t]=qq.size(),qq.push_back(Q[t]);}
   int m=qq.size(),S=m,T=m+1;vector<vector<int>>G(m+2);
   for(int t:W)if(keep[t])for(int j:GG[t])if(keep[j])G[idx[t]].push_back(idx[j]);
   vector<char>seen(N);for(int t:W)if(!keep[t]&&!seen[t]){vector<int>V={t},portal;seen[t]=1;for(size_t k=0;k<V.size();k++)for(int j:GG[V[k]])if(keep[j])portal.push_back(idx[j]);else if(!seen[j])seen[j]=1,V.push_back(j);sort(portal.begin(),portal.end());portal.erase(unique(portal.begin(),portal.end()),portal.end());for(int x:portal)for(int y:portal)if(x!=y)G[x].push_back(y);}
   for(int i=0;i<m;i++){auto&v=G[i];sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
   for(auto[x,y]:mid){for(int t:W)if(Q[t]/n==x||Q[t]%n==y)assert(keep[t]);
    trials++;for(int v:G[S])G[v].pop_back();for(int v:G[T])G[v].pop_back();G[S].clear();G[T].clear();Check::Search ss(ck,qq,G);
    for(int i=0;i<m;i++){int u=qq[i]/n,v=qq[i]%n;if(u==y||v==x)ss.block(i);else if(v==y)G[i].push_back(S),G[S].push_back(i);else if(u==x)G[i].push_back(T),G[T].push_back(i);}
    if(ss.solve())return false; // Even relaxed path would invalidate this certificate.
   }
  }return true;
 }
};

void finalChecks(const Sync&sy){Factors F;long long nodes=0,bfs=0,trials=0;int count=0;
 for(auto&s:F.get(4)){Check ck(encode(s));assert(!ck.bad(0));nodes+=ck.visits;bfs+=ck.bfsvis;count++;}
 assert(count==12);cout<<"all 4-block factors="<<count<<" search="<<nodes<<" bfs="<<bfs<<endl;
 int small=0,large=0;nodes=bfs=0;auto test=[&](int d,int R,const string&s){Target t(sy,d,R,s);assert(t.run(s));nodes+=t.ck.visits;bfs+=t.ck.bfsvis;trials+=t.trials;};
 for(int d:{2,3})for(auto&s:F.get(d+3)){test(d,1,s);small++;}
 assert(small==42);cout<<"small-offset jobs="<<small<<" cumulative search="<<nodes<<" bfs="<<bfs<<endl;
 for(int d=2;d<=76;d+=2)for(int R=max(2,d-2);R<=3*d/4+17;R++){
  int k=0;for(auto&s:F.get(R+d+2))if(s.substr(1,R-1)==s.substr(d+1,R-1)){test(d,R,s);large++;k++;}
  if(k)cout<<"near-square d="<<d<<" R="<<R<<" jobs="<<k<<endl;
 }
 assert(large==71);cout<<"all targeted jobs="<<small+large<<" middle edges="<<trials<<" search="<<nodes<<" bfs="<<bfs<<endl;
}

// Independent direct small-grid enumeration: every simple even path is
// generated and bucketed by its highest vertex index. Restricted-growth
// color strings enumerate precisely the color-permutation classes.
long long smallGrid(int columns,int colors){int n=3*columns;vector<vector<int>> adj(n);for(int i=0;i<n;i++)for(int j:{i-3,i+3,i%3?i-1:-1,i%3<2?i+1:-1})if(j>=0&&j<n)adj[i].push_back(j);
 vector<vector<vector<int>>> paths(n);vector<int>p;
 function<void(int,int)> path=[&](int x,int seen){p.push_back(x);if(p.size()%2==0&&p.front()<p.back())paths[*max_element(p.begin(),p.end())].push_back(p);for(int y:adj[x])if(!(seen>>y&1))path(y,seen|(1<<y));p.pop_back();};for(int i=0;i<n;i++)path(i,1<<i);
 vector<int>c(n),counts(n+1);counts[0]=1;long long solutions=0;string witness;
 function<void(int,int)> dfs=[&](int i,int mx){if(i==n){solutions++;if(witness.empty())for(int x:c)witness+=char('0'+x);return;}for(int x=0;x<=min(colors-1,mx+1);x++){c[i]=x;bool bad=false;for(auto&w:paths[i]){int m=w.size()/2;bool eq=true;for(int k=0;k<m;k++)if(c[w[k]]!=c[w[k+m]]){eq=false;break;}if(eq){bad=true;break;}}if(!bad){counts[i+1]++;dfs(i+1,max(mx,x));}}};dfs(0,-1);
 cout<<"small grid 3x"<<columns<<" colors="<<colors<<" solutions="<<solutions<<" witness="<<witness<<" prefix counts";for(int x:counts)cout<<" "<<x;cout<<endl;return solutions;
}
}
int main(){using namespace strip;proper_and_mask();Sync sy;sy.oddBarrier();sy.zeroSpan();sy.mismatchBarrier();finalChecks(sy);assert(smallGrid(2,3)==0);assert(smallGrid(3,4)>0);assert(smallGrid(4,4)==0);cout<<"PASS: all-length width-three certificate"<<endl;}
