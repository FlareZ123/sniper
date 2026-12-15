// Independent rooted enumeration and exact complement splitting, no SAT or nauty.
// K12: sparse color G has 20..22 edges, degrees 3..5, diameter at most 2.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
#include <cstdlib>
using namespace std;
using U=uint64_t;
using Adj=array<unsigned,12>;
constexpr unsigned FULL=(1u<<12)-1;
int pc(U x){return __builtin_popcountll(x);}
int bit(U x){return __builtin_ctzll(x);}
void add(Adj &a,int i,int j){assert(i!=j && !(a[i]>>j&1));a[i]|=1u<<j;a[j]|=1u<<i;}
bool has(const Adj&a,int i,int j){return a[i]>>j&1;}
uint64_t masks=0,nodes=0,leaves=0,splitnodes=0;
array<uint64_t,3> byedges{};
struct Split {
  U all=0;
  U idx[12][12]{};
  U inc[12]{};
  vector<vector<U>> cond;
  const Adj& g;
  explicit Split(const Adj& g):g(g){
    int k=0;
    for(int u=0;u<12;++u)for(int v=u+1;v<12;++v)if(!has(g,u,v)){
      U x=1ull<<k++;idx[u][v]=idx[v][u]=x;all|=x;inc[u]|=x;inc[v]|=x;
    }
    for(int u=0;u<12;++u)for(int v=u+1;v<12;++v){
      vector<U> t;
      if(idx[u][v])t.push_back(idx[u][v]);
      for(int w=0;w<12;++w)if(idx[u][w]&&idx[v][w])t.push_back(idx[u][w]|idx[v][w]);
      cond.push_back(t);
    }
  }
  bool literal(U red) {
    Adj c[3]{g,{},{}};
    for(int u=0;u<12;++u)for(int v=u+1;v<12;++v)if(idx[u][v])add(c[(red&idx[u][v])?1:2],u,v);
    for(auto &a:c)for(int u=0;u<12;++u){
      if(pc(a[u])<3||pc(a[u])>5)return false;
      for(int v=u+1;v<12;++v)if(!has(a,u,v)&&!(a[u]&a[v]))return false;
    }
    cerr<<"COUNTEREXAMPLE ";
    for(int u=0;u<12;++u)for(int v=u+1;v<12;++v)
      cerr<<(has(c[0],u,v)?0:has(c[1],u,v)?1:2);
    cerr<<"\n";
    return true;
  }
  // p[c] lists edges still allowed to have color c. Forced c = all \ p[1-c].
  bool dfs(array<U,2> p) {
    ++splitnodes;
    array<int,64> score{};
    for(;;){
      auto old=p;
      if((p[0]|p[1])!=all)return false;
      for(int c=0;c<2;++c){
        U forced=all&~p[1-c];
        for(U es:inc){
          int f=pc(es&forced),q=pc(es&p[c]);
          if(f>5||q<3)return false;
          if(f==5)p[c]&=~(es&~forced);
          if(q==3)p[1-c]&=~(es&p[c]);
        }
      }
      if((p[0]|p[1])!=all)return false;
      score.fill(0);
      for(int c=0;c<2;++c){
        U forced=all&~p[1-c];
        for(auto &terms:cond){
          bool sat=false;int count=0;U common=all, possible=0;
          for(U t:terms)if((t&~p[c])==0){
            if((t&~forced)==0){sat=true;break;}
            ++count;common&=t;possible|=t;
          }
          if(sat)continue;
          if(!count)return false;
          p[1-c]&=~common;
          U x=possible&p[0]&p[1];while(x){int k=bit(x);x&=x-1;score[k]+=64/count;}
        }
      }
      if((p[0]|p[1])!=all)return false;
      if(p==old)break;
    }
    U open=p[0]&p[1];
    if(!open){if(!literal(p[0])){cerr<<"INTERNAL ERROR: nonliteral leaf\n";exit(3);}return true;}
    int k=bit(open);
    for(U x=open;x;x&=x-1)if(score[bit(x)]>score[k])k=bit(x);
    U z=1ull<<k;
    auto q=p;q[1]&=~z;
    if(dfs(q))return true;
    p[0]&=~z;
    return dfs(p);
  }
  bool run(){U first=all&-all;assert(first);return dfs({all,all&~first});}
};
bool feasible(const Adj&a,int next,int m){
  if(m>22)return false;
  unsigned active=0; int deficit=0,cap=0;
  array<int,12>d{};
  for(int i=0;i<12;++i){
    d[i]=pc(a[i]);
    if(d[i]>5)return false;
    if(i<next){if(d[i]<3)return false;}
    else{
      deficit+=max(0,3-d[i]);cap+=5-d[i];
      if(d[i]<5)active|=1u<<i;
    }
  }
  int r=pc(active);
  if(m+(deficit+1)/2>22 || m+min(cap/2,r*(r-1)/2)<20)return false;
  Adj possible=a;
  int square=0;
  for(int i=0;i<12;++i){
    if(active>>i&1)possible[i]|=active&~(1u<<i);
    int upper=min(5,pc(possible[i]));
    if(upper<3)return false;
    square+=upper*upper;
  }
  if(square<132)return false;
  // Every full graph has edges contained in this optimistic adjacency.
  for(int i=0;i<12;++i)for(int j=i+1;j<12;++j)
    if(!has(possible,i,j)&&!(possible[i]&possible[j]))return false;
  return true;
}
void rows(Adj a,int next,int m);
void groups(Adj a,int next,int m,const vector<vector<int>>& gs,int pos){
  if(pc(a[next])>5||m>22)return;
  if(pos==(int)gs.size()){if(pc(a[next])>=3)rows(a,next+1,m);return;}
  auto &g=gs[pos];
  int limit=min((int)g.size(),5-pc(a[next]));
  // All members have the same edges to processed vertices, and no
  // decided edges among remaining vertices. Hence they have equal degree.
  if(pc(a[g.front()])==5)limit=0;
  for(int k=0;k<=limit;++k){
    groups(a,next,m+k,gs,pos+1);
    if(k<limit)add(a,next,g[k]);
  }
}
void rows(Adj a,int next,int m){
  ++nodes;
  if(!feasible(a,next,m))return;
  if(next==12){
    assert(m>=20&&m<=22);
    ++leaves;++byedges[m-20];
    Split s(a);if(s.run())exit(2);
    return;
  }
  map<unsigned,vector<int>> mp;
  for(int j=next+1;j<12;++j)mp[a[j]].push_back(j);
  vector<vector<int>> gs;
  for(auto &kv:mp)gs.push_back(kv.second);
  groups(a,next,m,gs,0);
}
void cross(Adj a,int v,int last,int m){
  if(v==12){
    for(int i=1;i<=3;++i)if(pc(a[i])<3||pc(a[i])>5)return;
    ++masks;rows(a,4,m);return;
  }
  // Sort B vertices by the nonempty set of their neighbors in A={1,2,3}.
  for(int mask=last;mask<8;++mask){
    Adj b=a;bool ok=true;
    for(int i=0;i<3;++i)if(mask>>i&1){if(pc(b[i+1])==5){ok=false;break;}add(b,i+1,v);}
    if(ok && m+pc(mask)+(11-v)<=22)cross(b,v+1,mask,m+pc(mask));
  }
}
int main(int argc,char**argv){
  if(argc!=2)return 4;
  int k=atoi(argv[1]);if(k<0||k>3)return 4;
  Adj a{};for(int j=1;j<=3;++j)add(a,0,j);
  // For 0,1,2,3 internal edges on the 3 anchors there is exactly one isomorphism type.
  const int e[3][2]={{1,2},{1,3},{2,3}};
  for(int i=0;i<k;++i)add(a,e[i][0],e[i][1]);
  cross(a,4,1,3+k);
  cout<<"EXHAUSTED anchor_edges="<<k<<" masks="<<masks<<" nodes="<<nodes
      <<" diameter2_rooted="<<leaves<<" by_edges="<<byedges[0]<<","<<byedges[1]<<","<<byedges[2]
      <<" split_nodes="<<splitnodes<<" counterexamples=0\n";
}
