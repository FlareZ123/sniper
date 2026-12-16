// Exact small-core census for well-forced maximal-pair realization boundary.
// Complete finite certificate; arguments: low, expanded, high, or all.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
static int pop(Mask x){return __builtin_popcountll(x);}
static int bit(Mask x){return __builtin_ctzll(x);}
struct G {
 vector<Mask> adj; int a=0,b=1; Mask core=0;
 int vertex(){int v=adj.size();assert(v<63);adj.push_back(0);return v;}
 void edge(int x,int y){adj[x]|=1ull<<y;adj[y]|=1ull<<x;}
 int path(int x,int l){for(int i=0;i<l;i++){int y=vertex();edge(x,y);x=y;}return x;}
 int n() const{return adj.size();}
 Mask all() const{return (1ull<<n())-1;}
 Mask closure(Mask S) const{
  Mask active=S;
  while(active){int x=bit(active);active&=active-1;Mask w=adj[x]&~S;if(w && !(w&(w-1))){S|=w;active|=(adj[bit(w)]&S)|w;}}
  return S;
 }
 bool connected()const{if(!n())return false;Mask s=1,p=1;while(p){int x=bit(p);p&=p-1;Mask t=adj[x]&~s;s|=t;p|=t;}return s==all();}
 int edges()const{int e=0;for(auto a:adj)e+=pop(a);return e/2;}
 bool maximalPair()const{
  Mask A=1ull<<a,B=1ull<<b,S=A|B;
  if(closure(A)&B || closure(B)&A || closure(S)!=core || core==all())return false;
  Mask W=all()&~core;
  while(W){Mask v=W&-W;W-=v;if(!(closure(A|v)&B) && !(closure(B|v)&A))return false;}
  return true;
 }
 bool zLe2()const{for(int i=0;i<n();i++){if(closure(1ull<<i)==all())return true;for(int j=i+1;j<n();j++)if(closure((1ull<<i)|(1ull<<j))==all())return true;}return false;}
};
struct Result{int z=100,u=0,zir=0;uint64_t checked=0;bool nonwf=false;};
// Enumerate all irredundant profiles. Leaf siblings are interchangeable; only
// initial prefixes of each group are needed. Heredity permits pruning.
static Result exact(const G&g){
 Result r;vector<vector<int>> blocks;map<int,vector<int>> leaf;
 for(int i=0;i<g.n();i++)if(pop(g.adj[i])==1)leaf[bit(g.adj[i])].push_back(i);else blocks.push_back({i});
 for(auto&[v,vs]:leaf)blocks.push_back(vs);
 // High-cardinality candidates first, to discover unequal forcing sizes sooner.
 stable_sort(blocks.begin(),blocks.end(),[](auto&a,auto&b){return a.size()>b.size();});
 unordered_map<Mask,Mask> memo;memo.reserve(2048);
 auto cl=[&](Mask s){auto it=memo.find(s);if(it!=memo.end())return it->second;Mask c=g.closure(s);memo.emplace(s,c);return c;};
 auto irr=[&](Mask s){
  for(const auto& block:blocks){int v=-1;for(int x:block)if((s>>x)&1)v=x;if(v>=0&&(cl(s^(1ull<<v))&(1ull<<v)))return false;}return true;
 };
 // Enumerate leaf-symmetric profiles (a prefix can recur); if a profile is forcing, it is
 // inclusion-minimal and cannot have any irredundant extension.
 function<void(int,Mask)> dfs=[&](int i,Mask s){
  if(r.nonwf)return;
  r.checked++;
  if(!irr(s))return;
  int k=pop(s);r.zir=max(r.zir,k);
  if(cl(s)==g.all()){r.z=min(r.z,k);r.u=max(r.u,k);if(r.u>r.z)r.nonwf=true;return;}
  if(i==(int)blocks.size())return;
  Mask add=0;for(int x:blocks[i])add|=1ull<<x;
  for(int k=blocks[i].size();k>=0;k--){dfs(i+1,s|add);if(k>0)add&=~(1ull<<blocks[i][k-1]);if(r.nonwf)return;}
 };
 dfs(0,0);assert(r.z<100);return r;
}
struct Stats{uint64_t total=0,conn=0,pair=0,z3=0,unique=0,wf=0,gap1=0,gap2=0,profiles=0;map<array<int,3>,uint64_t> tuples;};
static void dump(const G&g){cerr<<" n="<<g.n()<<" pair="<<g.a<<","<<g.b<<" edges=";for(int i=0;i<g.n();i++)for(int j=i+1;j<g.n();j++)if((g.adj[i]>>j)&1)cerr<<i<<"-"<<j<<",";cerr<<"\n";}
// Canonical marked core signature for a given permutation of the at-most-five
// residual nonleaf vertices.  Leaves at a support are represented by counts.
static string canonical(const G&g,int rn,int la,int lb){
 vector<int> p(rn);iota(p.begin(),p.end(),2);string best;
 do{
  vector<int> q={0,1};q.insert(q.end(),p.begin(),p.end());
  string s; s+=char('0'+la);s+=char('0'+lb);
  for(int v:q){int l=0;for(int u=0;u<g.n();u++)if((g.adj[v]>>u&1)&&pop(g.adj[u])==1)l++;s+=char('0'+l);}
  for(int i=0;i<(int)q.size();i++)for(int j=i+1;j<(int)q.size();j++)s+=char('0'+(g.adj[q[i]]>>q[j]&1));
  if(best.empty()||s<best)best=s;
 }while(next_permutation(p.begin(),p.end()));return best;
}
static set<string> seen;
static void consider(G&g,Stats&st,const string&key=""){
 st.total++;
 if(!g.connected())return;st.conn++;
 if(!g.maximalPair())return;st.pair++;
 if(g.zLe2())return;st.z3++;
 if(!key.empty()&&!seen.insert(key).second)return;st.unique++;
 Result r=exact(g);st.profiles+=r.checked;
 if(r.nonwf)return;st.wf++;st.tuples[{r.z,r.u,r.zir}]++;
 if(r.zir==r.z+1)st.gap1++;
 if(r.zir>=r.z+2){st.gap2++;cerr<<"EXCEPTION z="<<r.z<<" u="<<r.u<<" ZIR="<<r.zir;dump(g);}
}
static void report(string name,const Stats&s){cout<<name<<" total="<<s.total<<" connected="<<s.conn<<" pair="<<s.pair<<" z3="<<s.z3<<" unique="<<s.unique<<" wf="<<s.wf<<" gap1="<<s.gap1<<" gap2="<<s.gap2<<" profiles="<<s.profiles<<"\n";for(auto&[t,c]:s.tuples)cout<<"tuple "<<t[0]<<","<<t[1]<<","<<t[2]<<" "<<c<<"\n";cout.flush();}
static void low(){
 for(int dbcat:{2,3,4}){
  Stats s;seen.clear();
  for(int na=0;na<=2;na++)for(int nab=0;nab+na<=2;nab++)for(int nb=0;nb<= (dbcat==2?2-nab:dbcat==3?3-nab:2);nb++){
   int r=na+nb+nab;
   if(r==0||r>(dbcat==3?5:4))continue;
   vector<int> type;for(int j=0;j<na;j++)type.push_back(1);for(int j=0;j<nb;j++)type.push_back(2);for(int j=0;j<nab;j++)type.push_back(3);
   vector<pair<int,int>> pairs;for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)pairs.push_back({i,j});
   int lares=2-na-nab;
   for(int em=0;em<(1<<(int)pairs.size());em++){
    G H;for(int i=0;i<2+r;i++)H.vertex();
    vector<int> deg(r,0);vector<Mask> nadj(r,0);
    for(int i=0;i<r;i++){if(type[i]&1)H.edge(0,i+2);if(type[i]&2)H.edge(1,i+2);}
    for(int j=0;j<(int)pairs.size();j++)if(em>>j&1){auto[x,y]=pairs[j];H.edge(x+2,y+2);deg[x]++;deg[y]++;nadj[x]|=1ull<<y;nadj[y]|=1ull<<x;}
    vector<int> maxleaf(r,3);bool good=true;
    if(dbcat>=3)for(int i=0;i<r;i++)if(type[i]==2){
      if(deg[i]!=1){good=false;break;}maxleaf[i]=0;
      if(dbcat==4){int w=bit(nadj[i]);if(!(type[w]&1)||deg[w]!=1){good=false;break;}maxleaf[w]=0;}
    }
    if(!good)continue;
    vector<int> nl(r,0);
    function<void(int)> assign=[&](int i){
     if(i<r){int lb=max(0,2-pop(H.adj[i+2]));for(int t=lb;t<=maxleaf[i];t++){nl[i]=t;assign(i+1);}return;}
     for(int lbres=0;lbres<=3;lbres++){
      int db=nb+nab+lbres;if(dbcat<4?db!=dbcat:db<4)continue;
      for(int la=0;la<=3;la++)for(int lb=0;lb<=3;lb++){
       if(lares+(la==1)>3||lbres+(lb==1)>3)continue;
       G g=H;g.a=g.path(0,la);g.b=g.path(1,lb);g.core=(1ull<<0)|(1ull<<1);
       for(int v=2+r;v<g.n();v++)g.core|=1ull<<v;
       for(int v=0;v<lares;v++)g.path(0,1);for(int v=0;v<lbres;v++)g.path(1,1);
       for(int j=0;j<r;j++)for(int v=0;v<nl[j];v++)g.path(j+2,1);
       // Canonicalization only after inexpensive checks; no need to test the
       // same marked residual core repeatedly.
       if(g.connected()&&g.maximalPair()&&!g.zLe2()){
        string key=canonical(g,r,la,lb);consider(g,s,key);
       }else consider(g,s);
      }
     }
    };assign(0);
   }
  }
  report("low_beta_"+to_string(dbcat),s);
 }
}
static void expanded(){Stats s;seen.clear();for(int t=2;t<=4;t++)for(int l=0;l<=3;l++)for(int q=2;q<=3;q++){
 G g;for(int i=0;i<3;i++)g.vertex();g.edge(0,1);g.edge(1,2);g.edge(2,0);g.a=g.path(0,1);int c=g.path(g.a,t-1);g.b=g.path(0,l);g.core=g.all()&~((1ull<<1)|(1ull<<2));for(int j=0;j<q;j++)g.path(c,1);consider(g,s);
 }report("expanded",s);}
static void same(){Stats s;seen.clear();for(int la=1;la<=3;la++)for(int lb=1;lb<=3;lb++){
 G g;g.vertex();g.a=g.path(0,la);g.b=g.path(0,lb);g.core=g.all();int x=g.vertex(),y=g.vertex();g.edge(0,x);g.edge(x,y);g.edge(y,0);consider(g,s);
 }report("same_hub",s);}
// High effective degrees: no residual pendant legs beyond direct leaves.
// Cross modules q length-three, p length-two. Main unbounded case both
// seeds hubs, no private triangles, handled analytically; here finite cases.
static void high(){Stats s;seen.clear();for(int e=0;e<=1;e++)for(int p=0;p<=3;p++)for(int q=0;q<=2;q++)for(int ta=0;ta<=1;ta++)for(int tb=0;tb<=1;tb++){
 int m=p+q;if(!m&&!e)continue;
 for(int la=0;la<=3;la++)for(int lb=0;lb<=3;lb++){
  if(!ta&&!tb&&!la&&!lb)continue; // analytic both-hub case
  if(q>0&&m>=3&&(la||lb))continue; // proved impossible
  if(m>=3&&la&&lb)continue; // proved impossible
  if((ta||tb)&&m+e>1)continue; // triangle leaves one external connection
  for(int ra=0;ra<=3;ra++)for(int rb=0;rb<=3;rb++){
   if((la&&ra)||(lb&&rb))continue;
   if(ta&&ra||tb&&rb)continue;
   if(m+e+2*ta+ra<3||m+e+2*tb+rb<3)continue;
   if(m+2*ta+ra<2||m+2*tb+rb<2)continue;
   G g;g.vertex();g.vertex();if(e)g.edge(0,1);g.a=g.path(0,la);g.b=g.path(1,lb);g.core=g.all();
   for(int i=0;i<p;i++){int x=g.vertex();g.edge(0,x);g.edge(1,x);}
   for(int i=0;i<q;i++){int x=g.path(0,1),y=g.path(x,1);g.edge(y,1);}
   if(ta){int x=g.path(0,1),y=g.path(x,1);g.edge(y,0);}if(tb){int x=g.path(1,1),y=g.path(x,1);g.edge(y,1);}
   for(int i=0;i<ra;i++)g.path(0,1);for(int i=0;i<rb;i++)g.path(1,1);
   consider(g,s);
  }
 }
 }report("high_finite",s);}
int main(int argc,char**argv){string a=argc>1?argv[1]:"all";if(a=="all"||a=="expanded")expanded();if(a=="all"||a=="same")same();if(a=="all"||a=="high")high();if(a=="all"||a=="low")low();}
