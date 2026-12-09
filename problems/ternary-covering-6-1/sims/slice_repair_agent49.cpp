// Exact conditional slice repair for ternary length-six radius-one covers.
// A fixed pair of H(5,3) layers forces part of the third layer; complete it
// with an exact set-cover search. Enumerate all one-change neighborhoods.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int V=243;
struct M{array<uint64_t,4>a{};bool operator==(const M&b)const{return a==b.a;}int count()const{int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}bool empty()const{return !(a[0]|a[1]|a[2]|a[3]);}bool get(int x)const{return a[x/64]>>(x%64)&1;}void set(int x){a[x/64]|=1ull<<(x%64);}void clear(int x){a[x/64]&=~(1ull<<(x%64));}int first()const{for(int j=0;j<4;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}M operator|(const M&b)const{M c;for(int j=0;j<4;j++)c.a[j]=a[j]|b.a[j];return c;}M operator&(const M&b)const{M c;for(int j=0;j<4;j++)c.a[j]=a[j]&b.a[j];return c;}M operator-(const M&b)const{M c;for(int j=0;j<4;j++)c.a[j]=a[j]&~b.a[j];return c;}void operator|=(const M&b){for(int j=0;j<4;j++)a[j]|=b.a[j];}};
M F;array<M,V>B;array<array<int,11>,V>N;int pw[6]={1,3,9,27,81,243};
vector<int> members(M c){vector<int>r;for(int j=0;j<4;j++)for(uint64_t x=c.a[j];x;x&=x-1)r.push_back(j*64+__builtin_ctzll(x));return r;}
M cover(M c){M r;for(int x:members(c))r|=B[x];return r;}
struct Stats{uint64_t cases=0,overR=0,volume=0,packing=0,nodes=0,solved=0,unknown=0,duplicate=0;};Stats st;
int cap=1000000;uint64_t startnodes;bool capped;M solution;
// Exact residual search; forbidden is the union of mandatory selected centers
// and already-tried pivot choices. Selecting extra centers that cover no
// residual point is never necessary (a smaller covering may be padded).
bool dfs(M need,M chosen,M forbidden,int left){
 st.nodes++;if(st.nodes-startnodes>(uint64_t)cap){capped=true;return false;}
 if(need.empty()){solution=chosen;return true;}if(left<=0)return false;
 int size=need.count();if(size>11*left){st.volume++;return false;}
 M possible;vector<int>pivot;M used;int pack=0;
 for(int x:members(need)){
  M q=B[x]-forbidden;if(q.empty())return false;possible|=q;
  int cnt=q.count();if(pivot.empty()||cnt<(int)pivot.size())pivot=members(q);
  if((q&used).empty()){used|=q;if(++pack>left){st.packing++;return false;}}
 }
 int hist[12]={};for(int c:members(possible))hist[(B[c]&need).count()]++;
 int rem=left,bound=0;for(int k=11;k>0&&rem;k--){int t=min(rem,hist[k]);bound+=t*k;rem-=t;}
 if(bound<size){st.volume++;return false;}
 sort(pivot.begin(),pivot.end(),[&](int a,int b){int x=(B[a]&need).count(),y=(B[b]&need).count();return x==y?a<b:x>y;});
 for(int c:pivot){M q=chosen;q.set(c);forbidden.set(c);if(dfs(need-B[c],q,forbidden,left-1))return true;if(capped)return false;}
 return false;
}
struct Key{M a,b;int k;bool operator==(const Key&v)const{return a==v.a&&b==v.b&&k==v.k;}};
struct Hash{size_t operator()(const Key&v)const{uint64_t h=v.k;for(auto x:v.a.a)h=(h^(x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2)));for(auto x:v.b.a)h=(h^(x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2)));return h;}};
unordered_set<Key,Hash> seen;
bool solve(M a,M b,int k,M ia,M ib){
 // The two fixed layers may be exchanged. Their order has no bearing on the
 // conditional problem. Deduplicate across all seeds and coordinate choices.
 Key key{a,b,k};if(key.b.a<key.a.a)swap(key.a,key.b);
 if(!seen.insert(key).second){st.duplicate++;return false;}st.cases++;
 M R=(F-(ia|b))|(F-(ib|a));int left=k-R.count();if(left<0){st.overR++;return false;}
 M need=F-(a|b|cover(R));startnodes=st.nodes;capped=false;
 if(dfs(need,R,R,left)){st.solved++;return true;}if(capped)st.unknown++;return false;
}
void printcover(M a,M b,M c,int j,int z){int p=pw[j],r=(z+1)%3,s=(z+2)%3;vector<int>C;auto lift=[&](M x,int a){for(int v:members(x))C.push_back(v%p+(v/p)*3*p+a*p);};lift(a,r);lift(b,s);lift(c,z);assert(C.size()<=72);array<bool,729> covered{};for(int x:C)for(int p:pw)for(int v=0;v<3;v++)covered[x+(v-x/p%3)*p]=true;assert(all_of(covered.begin(),covered.end(),[](bool x){return x;}));cout<<"COVER size="<<C.size();sort(C.begin(),C.end());for(int x:C)cout<<' '<<x;cout<<endl;}
bool explore(M a,M b,int j,int z,int mode){int ka=a.count(),kb=b.count(),k=72-ka-kb;M ia=cover(a),ib=cover(b);
 auto test=[&](M aa,M bb,int kk,M ca,M cb){if(kk<0||kk>243)return false;if(solve(aa,bb,kk,ca,cb)){printcover(aa,bb,solution,j,z);return true;}return false;};
 if(test(a,b,k,ia,ib))return true;if(!mode)return false;
 // Every one-word change in the fixed union: deletion, insertion,
 // same-layer replacement, or transfer to the other fixed layer.  This
 // permits arbitrary changes in the adjustable slice and preserves size <=72.
 for(int side=0;side<2;side++){
   M u=side?b:a,v=side?a:b,iv=side?ia:ib;
   auto run=[&](M uu,M vv,int kk,M iu,M ivv){return side?test(vv,uu,kk,ivv,iu):test(uu,vv,kk,iu,ivv);};
   for(int x:members(u)){M r=u;r.clear(x);M ir=cover(r);if(run(r,v,k+1,ir,iv))return true;
      for(int y:members(F-u)){M t=r;t.set(y);if(run(t,v,k,ir|B[y],iv))return true;}
      if(mode>=2)for(int y:members(F-v)){M t=v;t.set(y);if(run(r,t,k,ir,iv|B[y]))return true;}
   }
   for(int y:members(F-u)){M t=u;t.set(y);if(run(t,v,k-1,(side?ib:ia)|B[y],iv))return true;}
 }
 return false;
}
void report(){cout<<"cases="<<st.cases<<" duplicate="<<st.duplicate<<" overR="<<st.overR<<" volume="<<st.volume<<" packing="<<st.packing<<" nodes="<<st.nodes<<" solved="<<st.solved<<" unknown="<<st.unknown<<endl;}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;cap=argc>2?atoi(argv[2]):1000000;for(int x=0;x<V;x++){F.set(x);int n=0;N[x][n++]=x;B[x].set(x);for(int j=0;j<5;j++)for(int a=0;a<3;a++)if(a!=x/pw[j]%3){int y=x+(a-x/pw[j]%3)*pw[j];N[x][n++]=y;B[x].set(y);}assert(n==11);}
 vector<int>C;int x;while(cin>>x)C.push_back(x);assert(C.size()%72==0);
 for(size_t s=0;s<C.size()/72;s++){array<bool,729>used{};for(int i=0;i<72;i++){x=C[72*s+i];assert(x>=0&&x<729&&!used[x]);used[x]=true;}
  for(int j=0;j<6;j++){array<M,3>S;int p=pw[j];for(int i=0;i<72;i++){x=C[72*s+i];S[x/p%3].set(x%p+x/(3*p)*p);}for(int z=0;z<3;z++){if(explore(S[(z+1)%3],S[(z+2)%3],j,z,mode)){report();return 0;}}}
  cout<<"seed="<<s<<' ';report();
 }report();
}
