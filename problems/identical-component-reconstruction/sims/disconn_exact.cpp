// Exact certificates for reconstruction of disjoint unions of identical components.
// C++17; no external libraries. Vertices 0,...,n-1; edge bits in lexicographic order.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
const Mask unset=UINT32_MAX;
struct Atlas {
 int n; vector<pair<int,int>> edges; int bit[9][9]{};
 vector<Mask> canonical, reps;
 vector<vector<pair<int,int>>> swaps;
 Atlas(int nn):n(nn){
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){bit[i][j]=bit[j][i]=edges.size(); edges.emplace_back(i,j);}
  for(int i=0;i+1<n;++i){vector<pair<int,int>> s;for(int k=0;k<n;++k)if(k!=i&&k!=i+1)s.emplace_back(bit[i][k],bit[i+1][k]); swaps.push_back(s);}
  const Mask size=Mask(1)<<edges.size(); canonical.assign(size,unset);
  vector<Mask> q;
  for(Mask g=0;g<size;++g)if(canonical[g]==unset){
   reps.push_back(g);canonical[g]=g;q.clear();q.push_back(g);
   for(size_t h=0;h<q.size();++h)for(auto &s:swaps){Mask v=q[h];for(auto [a,b]:s){if(((v>>a)^(v>>b))&1u)v^=(Mask(1)<<a)|(Mask(1)<<b);}if(canonical[v]==unset){canonical[v]=g;q.push_back(v);}else assert(canonical[v]==g);}
  }
  cerr<<"atlas n="<<n<<" classes="<<reps.size()<<"\n";
 }
 bool connected(Mask g)const{
  if(n<=1)return true;unsigned seen=1;
  for(int pass=0;pass<n;++pass)for(size_t k=0;k<edges.size();++k)if(g>>k&1u){auto [a,b]=edges[k];unsigned p=(1u<<a)|(1u<<b);if(seen&p)seen|=p;}
  return seen==((1u<<n)-1);
 }
 Mask deleted(Mask g,int v)const{
  Mask out=0;int b=0;for(size_t k=0;k<edges.size();++k){auto [a,c]=edges[k];if(a==v||c==v)continue;out|=((g>>k)&1u)<<b++;}return out;
 }
 // Extend a graph on n vertices by a new vertex n with neighbor mask S;
 // return the graph on n vertices after deleting old vertex v, in increasing order.
 Mask extension_card(Mask g,unsigned S,int v)const{
  if(v==n)return g;
  Mask out=0;int b=0;
  for(int i=0;i<=n;++i)if(i!=v)for(int j=i+1;j<=n;++j)if(j!=v){bool e=j==n?((S>>i)&1u):((g>>bit[i][j])&1u);out|=Mask(e)<<b++;}
  return out;
 }
 int extension_max(Mask g)const{
  int best=0;for(unsigned S=1;S<(1u<<n);++S){int count=0;for(int v=0;v<=n;++v)count+=canonical[extension_card(g,S,v)]==g;best=max(best,count);}return best;
 }
};
using Deck=map<Mask,int>;
int get(const Deck& d,Mask k){auto it=d.find(k);return it==d.end()?0:it->second;}
bool contains(const Deck& d,const Deck& s){for(auto [k,v]:s)if(get(d,k)<v)return false;return true;}
void printDeck(const Deck& d){for(auto [k,v]:d)cout<<" "<<k<<":"<<v;}
struct Result{int upper,lower;Deck witness;int ext;};
Result check(const Atlas& a,const Atlas& b,Mask h,const vector<Deck>& all,const Deck& d){
 vector<Mask> types; for(auto [k,v]:d)types.push_back(k);
 const int ext=a.extension_max(h);
 vector<Deck> rivals;for(size_t i=0;i<a.reps.size();++i)if(a.reps[i]!=h){Deck q;for(Mask t:types){int m=get(all[i],t);if(m)q[t]=m;}if(!q.empty())rivals.push_back(q);}
 // Every multiset of cards from H (no multiplicity limit) that is contained in
 // a rival deck of order n, or is monochromatic with size <= ext, is blocked
 // by a graph on pn vertices for every p for which the multiset is available.
 auto blocked=[&](const Deck&s,int k){if(s.size()==1&&k<=ext)return true;for(const Deck&r:rivals)if(contains(r,s))return true;return false;};
 int upper=0, lower=0;Deck witness;
 for(int k=3;k<=a.n+2;++k){
  bool anyFree=false;
  Deck s;
  auto rec=[&](auto&&self,int idx,int left)->void{
   if(left==0){if(blocked(s,k))return;anyFree=true;
    if(upper)return;
    bool conn=false,valid=true;for(auto [t,v]:s){conn|=b.connected(t);valid&=v<=2*get(d,t);}
    if(conn&&valid){upper=k;witness=s;}return;}
   if(idx==(int)types.size())return;
   Mask t=types[idx];
   for(int j=0;j<=left;++j){if(j)s[t]=j;else s.erase(t);self(self,idx+1,left-j);}s.erase(t);
  };
  rec(rec,0,k);
  if(anyFree&&lower==0)lower=k;
  if(upper)break;
 }
 assert(upper&&lower&&lower<=upper);
 return {upper,lower,witness,ext};
}
int main(int argc,char**argv){
 int limit=argc>1?stoi(argv[1]):7;assert(limit>=3&&limit<=7);
 Atlas prev(1);
 for(int n=2;n<=limit;++n){Atlas a(n);if(n>=3){vector<Deck> all;
  for(Mask g:a.reps){Deck d;for(int v=0;v<n;++v)++d[prev.canonical[a.deleted(g,v)]];all.push_back(d);}
  map<int,int> upperHist,lowerHist;int maxUpper=0,maxLower=0,maxUpperNoncomplete=0;int maxTypes=0,exceptional=0;set<int> actual;
  for(size_t i=0;i<a.reps.size();++i){Mask h=a.reps[i];if(!a.connected(h))continue;
   auto res=check(a,prev,h,all,all[i]);++upperHist[res.upper];++lowerHist[res.lower];maxUpper=max(maxUpper,res.upper);maxLower=max(maxLower,res.lower);
   if(h+1!=a.canonical.size())maxUpperNoncomplete=max(maxUpperNoncomplete,res.upper);
   if(res.upper==res.lower)actual.insert(res.upper);else ++exceptional;
   if(all[i].size()>=3)maxTypes=max(maxTypes,res.upper);
   cout<<"n="<<n<<" H="<<h<<" types="<<all[i].size()<<" lower="<<res.lower<<" upper="<<res.upper<<" ext="<<res.ext<<" witness";printDeck(res.witness);cout<<" deck";printDeck(all[i]);cout<<"\n";
  }
  cout<<"SUMMARY n="<<n<<" upper_hist";for(auto[k,v]:upperHist)cout<<" "<<k<<":"<<v;cout<<" lower_hist";for(auto[k,v]:lowerHist)cout<<" "<<k<<":"<<v;cout<<" max_noncomplete="<<maxUpperNoncomplete<<" max_types_ge3="<<maxTypes<<" lower_upper_gaps="<<exceptional<<"\n";
 }prev=move(a);}
}
