#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint32_t;using W=uint64_t;
int pc(U x){return __builtin_popcount(x);}int sb(U x){return __builtin_ctz(x);}int last(U x){return 31-__builtin_clz(x);}
using Pattern=vector<int>;using Group=tuple<int,int,int>; // in-domain children, outside children, weight
using Key=tuple<int,vector<Group>,int>;
struct Case{int a=0,m0=0,m=0;U allowed=0,M=1;int mul[5]{},weight[5]{},maxw[32]{};U elig=0;vector<int> parent,child;vector<int> levels;};
Case build(const Key&key){auto[f,g,m0]=key;Case c;c.m0=m0;c.a=f;c.m=m0;for(int j=0;j<f;j++)c.M|=U(1)<<(1<<j);for(auto[s,m,w]:g){int r=c.a++;c.M|=U(1)<<(1<<r);if(m&&w){c.elig|=1u<<r;c.mul[r]=m*w;c.m+=m*w;c.weight[r]=w;c.levels.push_back(w);}for(int j=0;j<s;j++){c.parent.push_back(r);c.child.push_back(c.a);c.M|=1u<<((1<<r)|(1<<c.a));c.a++;}}assert(c.a<=5);sort(c.levels.begin(),c.levels.end());c.levels.erase(unique(c.levels.begin(),c.levels.end()),c.levels.end());for(int x=0;x<(1<<c.a);x++){bool ok=true;for(int j=0;j<(int)c.parent.size();j++)if((x>>c.child[j]&1)&&!(x>>c.parent[j]&1))ok=false;if(ok)c.allowed|=1u<<x;for(int j=0;j<c.a;j++)if(x>>j&1)c.maxw[x]=max(c.maxw[x],c.weight[j]);}return c;}
int base(const Case&c,U H){int z=c.m*pc(H);for(U q=H;q;q&=q-1){int x=sb(q);for(int j=0;j<c.a;j++)if(x>>j&1)z-=c.mul[j];}return z;}
int crude(const Case&c,U H){int z=base(c,H);for(U q=c.allowed&~H;q;q&=q-1)z-=c.maxw[sb(q)];return z;}
struct Search{U nb[32]{},labels[32]{};unordered_map<W,bool> memo;uint64_t nodes=0;
 U component(U S,int v){U C=1u<<v,F=C;while(F){int x=sb(F);F&=F-1;U add=nb[x]&S&~C;C|=add;F|=add;}return C;}
 U conflict(U S){while(S){U C=component(S,sb(S));S&=~C;U inter=~U(0);for(U x=C;x;x&=x-1)inter&=labels[sb(x)];if(inter)continue; // shrink connected witness
  bool change=true;while(change){change=false;for(U x=C;x;x&=x-1){U D=C^(x&-x);if(!D)continue;U i=~U(0);for(U y=D;y;y&=y-1)i&=labels[sb(y)];if(!i&&component(D,sb(D))==D){C=D;change=true;break;}}}return C;
 }return 0;}
 bool feasible(U S,int budget){++nodes;U C=conflict(S);if(!C)return true;if(!budget)return false;W key=(W(budget)<<32)|S;auto it=memo.find(key);if(it!=memo.end())return it->second;for(U x=C;x;x&=x-1)if(feasible(S^(x&-x),budget-1))return memo[key]=true;return memo[key]=false;}
};

int local(const Case&c,U H,uint64_t &nodes){U S=0;for(U q=c.allowed&~H;q;q&=q-1){int x=sb(q);if(!(x&c.elig))continue;bool ok=true;for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}if(ok)S|=1u<<x;}int z=base(c,H);for(U q=S;q;q&=q-1)z-=c.maxw[sb(q)];if(z>=0)return z;int prev=0;for(int lev:c.levels){U labels=0;for(int i=0;i<c.a;i++)if(c.weight[i]>=lev)labels|=1u<<i;U R=0;for(U q=S;q;q&=q-1)if(sb(q)&labels)R|=q&-q;Search s;for(U q=R;q;q&=q-1){int x=sb(q);s.labels[x]=x&labels;for(U m=R;m;m&=m-1){int y=sb(m);if(x!=y&&!(H>>(x&y)&1))s.nb[x]|=1u<<y;}}
 // Bound maximum of each upper-level trace count. It suffices to find at least the number of deletions that pays the current negative lower bound.
 int need=(-z+lev-prev-1)/(lev-prev);int k=0;for(;k<need;k++)if(s.feasible(R,k))break;z+=k*(lev-prev);nodes+=s.nodes;if(z>=0)return z;prev=lev;
 }return z;}
struct Result{int min=1000000;uint64_t checks=0,nodes=0,search=0;U worst=0;};
void visit(const Case&c,U H,U rem,Result&r){r.nodes++;if(crude(c,H)>=0)return;if(!rem){r.checks++;int z=local(c,H,r.search);if(z<r.min){r.min=z;r.worst=H;}return;}int x=last(rem);U bit=1u<<x;rem^=bit;if(H&bit){visit(c,H,rem,r);return;}visit(c,H,rem,r);U next=H|bit;for(U m=H;m;m&=m-1)next|=1u<<(x&sb(m));visit(c,next,rem,r);}
map<Key,Result> cache;
Result run(const Key&key){auto it=cache.find(key);if(it!=cache.end())return it->second;Case c=build(key);Result r;if(crude(c,c.M)<0)visit(c,c.M,c.allowed&~c.M,r);if(r.min==1000000)r.min=0;return cache[key]=r;}
void go(const Pattern&P,const Pattern&weights,int i,int left,vector<pair<int,int>>&st,int&best,int&bad,int&cases){if(i==(int)P.size()){int f=left,m0=0;vector<Group>g;for(int j=0;j<i;j++){auto[u,s]=st[j];if(u)g.push_back({s,P[j]-s,weights[j]});else m0+=(P[j]-s)*weights[j];}sort(g.begin(),g.end());Key k={f,g,m0};auto r=run(k);cases++;best=min(best,r.min);if(r.min<0)bad++;return;}for(int u=0;u<=1&&u<=left;u++)for(int s=0;s<=min(P[i],left-u);s++){if(i&&P[i]==P[i-1]&&weights[i]==weights[i-1]&&make_pair(u,s)<st.back())continue;st.push_back({u,s});go(P,weights,i+1,left-u-s,st,best,bad,cases);st.pop_back();}}
int main(){
 vector<Pattern> PATS={{1,1,1},{1,2},{1,1,1,1},{1,1,2},{1,3},{2,2},{1,1,1,1,1},{1,1,1,2},{1,1,3},{1,4},{2,3},{1,5},{1,6},{1,7},{1,8}};
 vector<int> expected={-3,-6,0,-1,-6,-4,0,0,0,-5,-2,-4,-3,0,0};
 uint64_t allcases=0;
 for(size_t j=0;j<PATS.size();j++){
  const auto&P=PATS[j];Pattern w(P.size(),1);
  if(P==Pattern{1,7})w={4,3};if(P==Pattern{1,8})w={7,6};
  int best=1000000,bad=0,cases=0;vector<pair<int,int>>st;
  go(P,w,0,5,st,best,bad,cases);assert(best==expected[j]);allcases+=cases;
  cout<<"partition ";for(int v:P)cout<<v<<",";cout<<" weights ";for(int v:w)cout<<v<<",";cout<<" states="<<cases<<" bad="<<bad<<" lower="<<best<<"\n";
 }
 uint64_t nc=0,ns=0,nv=0;for(auto[k,r]:cache){nc+=r.checks;ns+=r.search;nv+=r.nodes;}
 cout<<"TOTAL states="<<allcases<<" unique="<<cache.size()<<" baselines="<<nc<<" enumeration nodes="<<nv<<" conflict nodes="<<ns<<"\n";
 cout<<"PASS six new partitions; nine not resolved by these bounds\n";
}
