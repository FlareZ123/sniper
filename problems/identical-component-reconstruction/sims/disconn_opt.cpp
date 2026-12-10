// Exact independent canonical construction: enumerate one-vertex extensions;
// canonicalize using all permutations within sorted degree classes.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <omp.h>
using namespace std;using M=uint64_t;
struct Atlas{
 int n;int bit[11][11]{};vector<pair<int,int>>edges;vector<M>reps;unordered_map<M,int>ids;
 Atlas(int N):n(N){for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){bit[i][j]=bit[j][i]=edges.size();edges.emplace_back(i,j);}}
 M canon(M g)const{
  array<int,11>d{},p{};array<unsigned,11>adj{};for(size_t k=0;k<edges.size();++k)if((g>>k)&1u){auto[i,j]=edges[k];++d[i];++d[j];adj[i]|=1u<<j;adj[j]|=1u<<i;}
  iota(p.begin(),p.begin()+n,0);sort(p.begin(),p.begin()+n,[&](int i,int j){return d[i]!=d[j]?d[i]<d[j]:i<j;});
  // Minimize adjacency mask among permutations which preserve the ordered degree list.
  M best=~M(0);array<int,11>q{};
  auto go=[&](auto&&self,int k,unsigned used,M cur)->void{
   if(k==n){best=min(best,cur);return;}
   for(int a=0;a<n;++a){int v=p[a];if(d[v]!=d[p[k]]||(used>>v&1u))continue;
    // Twins can be interchanged by a graph automorphism; only explore one
    // representative of each unused twin class (true or false twins).
    bool skip=false;for(int b=0;b<a;++b){int w=p[b];if(d[w]==d[v]&&!(used>>w&1u)&&((adj[v]^adj[w])&~((1u<<v)|(1u<<w)))==0){skip=true;break;}}
    if(skip)continue;
    M x=cur;for(int j=0;j<k;++j)if(adj[v]>>q[j]&1u)x|=M(1)<<bit[j][k];
    if(x>=best)continue;q[k]=v;self(self,k+1,used|(1u<<v),x);
   }
  };go(go,0,0,0);assert(best!=~M(0));return best;
 }
 M extend(M g,const Atlas&prev,unsigned S)const{
  M out=0;for(size_t k=0;k<prev.edges.size();++k)if(g>>k&1u){auto[i,j]=prev.edges[k];out|=M(1)<<bit[i][j];}for(int i=0;i<n-1;++i)if(S>>i&1u)out|=M(1)<<bit[i][n-1];return out;
 }
 void build(const Atlas&prev){unordered_set<M>s;s.reserve(prev.reps.size()*32+1);for(M g:prev.reps)for(unsigned S=0;S<(1u<<(n-1));++S)s.insert(canon(extend(g,prev,S)));reps.assign(s.begin(),s.end());sort(reps.begin(),reps.end());ids.reserve(reps.size()*2);for(size_t i=0;i<reps.size();++i)ids.emplace(reps[i],i);cerr<<"ATLAS n="<<n<<" classes="<<reps.size()<<"\n";}
 bool conn(M g)const{unsigned seen=1;for(int r=0;r<n;++r)for(size_t k=0;k<edges.size();++k)if(g>>k&1u){auto[i,j]=edges[k];unsigned p=(1u<<i)|(1u<<j);if(seen&p)seen|=p;}return seen==((1u<<n)-1);}
 M del(M g,int v)const{M out=0;int b=0;for(size_t k=0;k<edges.size();++k){auto[i,j]=edges[k];if(i==v||j==v)continue;out|=((g>>k)&1u)<<b++;}return out;}
 M extdel(M g,unsigned S,int v)const{if(v==n)return g;M out=0;int b=0;for(int i=0;i<=n;++i)if(i!=v)for(int j=i+1;j<=n;++j)if(j!=v){bool e=j==n?((S>>i)&1u):((g>>bit[i][j])&1u);out|=M(e)<<b++;}return out;}
 int extmax(M g)const{
  array<int,11> d{};for(size_t k=0;k<edges.size();++k)if(g>>k&1u){auto[i,j]=edges[k];++d[i];++d[j];}
  int best=1;
  for(unsigned S=1;S<(1u<<n);++S){int sz=__builtin_popcount(S);unsigned possible=0;for(int v=0;v<n;++v)if(d[v]+int(S>>v&1u)==sz)possible|=1u<<v;
   if(1+__builtin_popcount(possible)<=best)continue;
   int k=1;for(int v=0;v<n;++v)if(possible>>v&1u)k+=canon(extdel(g,S,v))==g;best=max(best,k);
  }return best;
 }
};
using Deck=vector<pair<int,int>>;
int count(const Deck&d,int k){for(auto [t,v]:d)if(t==k)return v;return 0;}
bool contains(const Deck&d,const Deck&s){for(auto[k,v]:s)if(count(d,k)<v)return false;return true;}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):9;assert(limit>=3&&limit<=9);Atlas prev(1);prev.reps={0};prev.ids[0]=0;
 for(int n=2;n<=limit;++n){Atlas a(n);a.build(prev);if(n>=3){vector<Deck>decks(a.reps.size());vector<vector<pair<int,int>>>inv(prev.reps.size());vector<bool>conn(prev.reps.size());for(size_t i=0;i<conn.size();++i)conn[i]=prev.conn(prev.reps[i]);
 cerr<<"DECKS n="<<n<<" begin\n";
 #pragma omp parallel for schedule(dynamic,128)
 for(size_t h=0;h<a.reps.size();++h){map<int,int>d;for(int v=0;v<n;++v){auto it=prev.ids.find(prev.canon(a.del(a.reps[h],v)));assert(it!=prev.ids.end());++d[it->second];}for(auto [t,k]:d)decks[h].emplace_back(t,k);}
 for(size_t h=0;h<a.reps.size();++h)for(auto[t,k]:decks[h])inv[t].emplace_back(h,k);
 cerr<<"DECKS n="<<n<<" done\n";
 map<int,int>upperHist,lowerHist;int gaps=0,maxTypes=0,maxNoncomplete=0;size_t checked=0;
 #pragma omp parallel for schedule(dynamic,128)
 for(size_t h=0;h<a.reps.size();++h){M g=a.reps[h];if(!a.conn(g))continue;const Deck&d=decks[h];int ext=-1,upper=0,lower=0;Deck witness;
 auto blocked=[&](const Deck&s,int k){size_t pos=0;for(size_t i=1;i<s.size();++i)if(inv[s[i].first].size()<inv[s[pos].first].size())pos=i;auto[t,v]=s[pos];for(auto [j,m]:inv[t])if(j!=(int)h&&m>=v&&contains(decks[j],s))return true;if(s.size()==1){if(ext<0)ext=a.extmax(g);if(k<=ext)return true;}return false;};
 for(int k=3;k<=n+2;++k){bool anyFree=false;Deck s;
  auto inspect=[&](){if(blocked(s,k))return;anyFree=true;if(upper)return;bool connected=false,valid=true;for(auto[t,v]:s){connected|=conn[t];valid&=v<=2*count(d,t);}if(connected&&valid){upper=k;witness=s;}};
  // Try multi-type subdecks first. All possible multiplicity vectors are
  // still exhausted whenever no upper witness is found.
  for(int support=min(k,int(d.size()));support>=2&&!upper;--support){
   auto go=[&](auto&&self,size_t idx,int left,int slots)->void{
    if(upper||slots<0||left<slots||d.size()-idx<size_t(slots))return;
    if(slots==0){if(left==0)inspect();return;}
    if(idx==d.size())return;
    self(self,idx+1,left,slots);
    for(int j=1;j<=left-slots+1&&!upper;++j){s.emplace_back(d[idx].first,j);self(self,idx+1,left-j,slots-1);s.pop_back();}
   };go(go,0,k,support);
  }
  if(!upper)for(auto[t,v]:d){s={{t,k}};inspect();if(upper)break;}
  if(anyFree&&!lower)lower=k;if(upper)break;
 }
 assert(upper&&lower&&lower<=upper);
 #pragma omp critical
 {++upperHist[upper];++lowerHist[lower];gaps+=upper!=lower;if(g!=((M(1)<<a.edges.size())-1))maxNoncomplete=max(maxNoncomplete,upper);if(d.size()>=3)maxTypes=max(maxTypes,upper);
 if(upper>3||lower!=upper){cout<<"EX n="<<n<<" H="<<g<<" types="<<d.size()<<" lower="<<lower<<" upper="<<upper<<" witness";for(auto[t,v]:witness)cout<<" "<<prev.reps[t]<<":"<<v;cout<<" deck";for(auto[t,v]:d)cout<<" "<<prev.reps[t]<<":"<<v;cout<<"\n";}
 ++checked;if(checked%10000==0)cerr<<"CHECKED n="<<n<<" connected="<<checked<<"\n";
 }
 }
 cout<<"SUMMARY n="<<n<<" upper_hist";for(auto[k,v]:upperHist)cout<<" "<<k<<":"<<v;cout<<" lower_hist";for(auto[k,v]:lowerHist)cout<<" "<<k<<":"<<v;cout<<" max_noncomplete="<<maxNoncomplete<<" max_types_ge3="<<maxTypes<<" lower_upper_gaps="<<gaps<<"\n";cout.flush();
 }prev=move(a);}
}
