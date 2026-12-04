// Agent3: exhaustive minimum-order certificate for robust critical DP enumeration.
// g++ -O3 -march=native -std=c++17 minimum_order_agent3.cpp -o check && ./check
// Standard C++17; no external graph census or graph library.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
using Graph=vector<Edge>;
const Graph A7={{0,1},{0,2},{0,3},{0,4},{1,2},{1,6},{2,6},{3,4},{3,5},{4,5},{5,6}};
const Graph B7={{0,3},{0,4},{0,6},{1,3},{1,5},{1,6},{2,4},{2,5},{2,6},{3,4},{3,5},{4,5}};
const Graph W8={{0,1},{0,3},{0,6},{1,2},{1,4},{2,3},{2,7},{3,5},{3,7},{4,5},{4,6},{4,7},{5,7},{6,7}};
Graph complete(int n){Graph E;for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)E.push_back({u,v});return E;}
Graph joinC5(int t){
 Graph E;for(int i=0;i<5;++i){int j=(i+1)%5;E.push_back(minmax(i,j));}
 for(auto [u,v]:complete(t+5))if(v>=5)E.push_back({u,v});
 sort(E.begin(),E.end());return E;
}
int eid(int n,int u,int v){
 if(u>v)swap(u,v);return u*(2*n-u-1)/2+(v-u-1);
}
uint32_t labeledMask(int n,const Graph& E,const vector<int>& p){
 uint32_t m=0;for(auto [u,v]:E)m|=1u<<eid(n,p[u],p[v]);return m;
}
int pop(int x){return __builtin_popcount((unsigned)x);}
bool colorableRec(int n,const int* adj,int q,int filled,int used,int* c){
 if(filled==n)return true;
 int v=-1,mask=0,best=-1;
 for(int u=0;u<n;++u)if(c[u]<0){
   int forbidden=0;
   for(int s=adj[u];s;s&=s-1){int w=__builtin_ctz((unsigned)s);if(c[w]>=0)forbidden|=1<<c[w];}
   int sat=pop(forbidden);
   if(sat>=q)return false;
   int key=8*sat+pop(adj[u]);
   if(key>best){best=key;v=u;mask=forbidden;}
 }
 // Introduce colors in the order of first use. Unused labels are interchangeable.
 for(int i=0;i<min(q,used+1);++i)if(!(mask>>i&1)){
   c[v]=i; if(colorableRec(n,adj,q,filled+1,max(used,i+1),c)){c[v]=-1;return true;}
 }
 c[v]=-1;return false;
}
bool colorable(int n,const int* adj,int q){
 int c[8];fill(c,c+n,-1);return colorableRec(n,adj,q,0,0,c);
}
void classify(){
 // A k-critical graph has minimum degree >=k-1, and is k-1-colorable after deleting any edge.
 // Conversely if chi=k>=2 and no isolates and every edge deletion is (k-1)-colorable,
 // all proper subgraphs are (k-1)-colorable.
 for(int n=4;n<=7;++n){
   vector<pair<string,Graph>> classes={{"K"+to_string(n),complete(n)}};
   if(n==6)classes.push_back({"C5+K1",joinC5(1)});
   if(n==7){classes.push_back({"A7",A7});classes.push_back({"B7",B7});classes.push_back({"C5+K2",joinC5(2)});}
   map<uint32_t,int> catalog;
   vector<uint64_t> expected(classes.size()),actual(classes.size());
   for(int k=0;k<(int)classes.size();++k){
     vector<int> p(n);iota(p.begin(),p.end(),0);
     do{
       uint32_t m=labeledMask(n,classes[k].second,p);
       auto it=catalog.emplace(m,k);
       if(it.second)++expected[k];else assert(it.first->second==k);
     }while(next_permutation(p.begin(),p.end()));
   }
   auto E=complete(n);int m=E.size();uint64_t total=1ull<<m,degreepass=0,critical=0;
   for(uint32_t s=0;s<total;++s){
     int adj[8]={};
     for(uint32_t a=s;a;a&=a-1){int e=__builtin_ctz(a);auto [u,v]=E[e];adj[u]|=1<<v;adj[v]|=1<<u;}
     int d=n;for(int i=0;i<n;++i)d=min(d,pop(adj[i]));
     if(d<3)continue;
     ++degreepass;
     int k=3;while(k<=d+1&&!colorable(n,adj,k))++k;
     if(k==3||k>d+1)continue;
     bool crit=true;
     for(uint32_t a=s;a;a&=a-1){
       int e=__builtin_ctz(a);auto [u,v]=E[e];
       adj[u]^=1<<v;adj[v]^=1<<u;
       bool c=colorable(n,adj,k-1);
       adj[u]^=1<<v;adj[v]^=1<<u;
       if(!c){crit=false;break;}
     }
     if(!crit)continue;
     auto it=catalog.find(s);assert(it!=catalog.end());++actual[it->second];++critical;
   }
   assert(actual==expected);
   cout<<"order "<<n<<" labeled graphs "<<total<<" min-degree>=3 "<<degreepass<<" critical >=4 "<<critical<<"\n";
   for(int i=0;i<(int)classes.size();++i)cout<<"  "<<classes[i].first<<" "<<actual[i]<<"\n";
 }
}
struct CoverCensus{
 int n,q,m,r,np,L;
 Graph E,T,F;
 vector<array<int,4>> perms,invs;
 vector<vector<int>> conj;
 vector<array<int,8>> assignments;
 vector<vector<vector<uint64_t>>> masks;
 vector<vector<uint64_t>> stack;
 vector<int> current,besttuple;
 uint64_t orbits=0,weighted=0,zero=0,mincount=UINT64_MAX,canonical=0,minweighted=0,minorbits=0;
 CoverCensus(int n_,int q_,Graph E_):n(n_),q(q_),E(E_){
   m=E.size();vector<int>d(n);iota(d.begin(),d.end(),0);
   auto root=[&](int i){while(i!=d[i])i=d[i];return i;};
   for(auto [u,v]:E){if(root(u)==root(v))F.push_back({u,v});else{T.push_back({u,v});d[root(u)]=root(v);}}
   assert(T.size()==size_t(n-1));r=F.size();
   array<int,4> p={0,1,2,3};
   do{perms.push_back(p);array<int,4> inv{};for(int i=0;i<q;++i)inv[p[i]]=i;invs.push_back(inv);}
   while(next_permutation(p.begin(),p.begin()+q));np=perms.size();
   conj.assign(np,vector<int>(np));
   for(int h=0;h<np;++h)for(int g=0;g<np;++g){
     array<int,4> cp={0,1,2,3};for(int c=0;c<q;++c)cp[c]=perms[h][perms[g][invs[h][c]]];
     auto it=find(perms.begin(),perms.end(),cp);assert(it!=perms.end());conj[h][g]=it-perms.begin();
   }
   int total=1;for(int i=0;i<n;++i)total*=q;
   for(int x=0;x<total;++x){
     array<int,8>a{};int z=x;for(int i=0;i<n;++i){a[i]=z%q;z/=q;}
     bool ok=true;for(auto [u,v]:T)if(a[u]==a[v]){ok=false;break;}
     if(ok)assignments.push_back(a);
   }
   int count=q;for(int i=1;i<n;++i)count*=q-1;
   assert(assignments.size()==size_t(count));L=(count+63)/64;
   masks.assign(r,vector<vector<uint64_t>>(np,vector<uint64_t>(L)));
   for(int e=0;e<r;++e)for(int g=0;g<np;++g){
     auto [u,v]=F[e];for(int i=0;i<count;++i)if(perms[g][assignments[i][u]]!=assignments[i][v])masks[e][g][i/64]|=1ull<<(i%64);
   }
   stack.assign(r+1,vector<uint64_t>(L,0));for(int i=0;i<count;++i)stack[0][i/64]|=1ull<<(i%64);
   current.resize(r);
 }
 void dfs(int depth,uint32_t stab){
   if(depth==r){
     ++orbits;int w=np/pop(stab);weighted+=w;
     uint64_t count=0;for(uint64_t a:stack[depth])count+=__builtin_popcountll(a);
     bool ident=all_of(current.begin(),current.end(),[](int g){return g==0;});
     if(ident)canonical=count;
     if(count==0){zero+=w;assert(ident);}
     if(count<mincount){mincount=count;minweighted=w;minorbits=1;besttuple=current;}
     else if(count==mincount){minweighted+=w;++minorbits;}
     return;
   }
   for(int g=0;g<np;++g){
     uint32_t next=0;bool minimum=true;
     for(uint32_t s=stab;s;s&=s-1){
       int h=__builtin_ctz(s),p=conj[h][g];if(p<g){minimum=false;break;}if(p==g)next|=1u<<h;
     }
     if(!minimum)continue;
     assert(next);current[depth]=g;
     auto &a=stack[depth],&b=stack[depth+1],&c=masks[depth][g];
     for(int j=0;j<L;++j)b[j]=a[j]&c[j];
     dfs(depth+1,next);
   }
 }
 void run(string name){
   dfs(0,(1u<<np)-1);uint64_t total=1;for(int i=0;i<r;++i)total*=np;assert(weighted==total);
   cout<<name<<" q="<<q<<" rank="<<r<<" tree assignments="<<assignments.size()
       <<" representatives="<<orbits<<" weighted="<<weighted<<" zero="<<zero
       <<" canonical="<<canonical<<" minimum="<<mincount<<" minweighted="<<minweighted<<" minorbits="<<minorbits<<"\n";
 }
};
uint64_t countDirect(int n,int q,const Graph&E,const set<Edge>&twist={},Edge omit={-1,-1}){
 int total=1;for(int i=0;i<n;++i)total*=q;uint64_t count=0;
 for(int x=0;x<total;++x){
   int a[8],z=x;for(int i=0;i<n;++i){a[i]=z%q;z/=q;}
   bool ok=true;
   for(auto e:E){if(e==omit)continue;auto [u,v]=e;int b=a[u];if(twist.count(e))b^=1;
     if(b==a[v]){ok=false;break;}}
   count+=ok;
 }
 return count;
}
int main(int argc,char**argv){
 classify();
 CoverCensus a(7,4,A7);a.run("A7");assert(a.canonical==384&&a.mincount==384);
 CoverCensus b(7,4,B7);b.run("B7");assert(b.canonical==312&&b.mincount==312);
 CoverCensus w(8,3,W8);w.run("W8");assert(w.canonical==0&&w.zero==1);
 assert(countDirect(8,3,W8)==0);
 for(auto e:W8){auto c=countDirect(8,3,W8,{},e);assert(c>0);cout<<"edge "<<e.first<<e.second<<" deleted 3-count "<<c<<"\n";}
 uint64_t p=countDirect(8,4,W8),d=countDirect(8,4,W8,{{0,3},{1,4}});
 assert(p==720&&d==680);cout<<"W8 ordinary4 "<<p<<" two-twist4 "<<d<<"\nPASS\n";
}
