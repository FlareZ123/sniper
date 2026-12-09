// Exact punctured slack-one Z/9 transversal search via ternary projection.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint8_t;
constexpr int P=23,V=P-1,INV2=(P+1)/2;
using Domains=array<Mask,V>;
struct Edge{int a,b,off;};
struct Constraint{vector<Edge> pairs;int base,ra=-1,rb=-1,roff=0;};
Mask addm[8][8][3],negm[8][3],support[8][8][8][3];
int pop[8],one[8];
uint64_t nodes=0,patterns=0,liftNodes=0,failedLift=0,prunedSym=0,propFailures=0;
bool found=false;
array<int,V> witness{};
chrono::steady_clock::time_point started;
int mod3(int x){x%=3;return x<0?x+3:x;}
void setup(){
 for(int m=0;m<8;m++){pop[m]=__builtin_popcount(m);one[m]=pop[m]==1?__builtin_ctz(m):-1;}
 for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int o=0;o<3;o++){
   int s=0;for(int x=0;x<3;x++)if(a>>x&1)for(int y=0;y<3;y++)if(b>>y&1)s|=1<<mod3(x+y+o);
   addm[a][b][o]=s;
 }
 for(int m=0;m<8;m++)for(int o=0;o<3;o++){
   int r=0;for(int x=0;x<3;x++)if(m>>x&1)r|=1<<mod3(o-x);negm[m][o]=r;
 }
 for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int s=0;s<8;s++)for(int o=0;o<3;o++){
   int r=0;for(int x=0;x<3;x++)if(a>>x&1)for(int y=0;y<3;y++)if(b>>y&1 && (s>>mod3(x+y+o)&1))r|=1<<x;
   support[a][b][s][o]=r;
 }
}
bool narrow(Domains& d,int v,Mask m,bool& changed){
 Mask z=d[v]&m;if(!z)return false;if(z!=d[v]){d[v]=z;changed=true;}return true;
}
// All edges in a constraint are disjoint, including the repeat-label edge.
// Hall capacities for three labels, and exact support of each label.
bool revise(const Constraint& c,Domains& d,bool& changed){
 const int n=c.pairs.size();array<Mask,12> masks{},allowed{};int subset[8]={};
 for(int i=0;i<n;i++){
   const auto e=c.pairs[i];Mask m=addm[d[e.a]][d[e.b]][e.off];if(!m)return false;
   masks[i]=m;for(int S=1;S<7;S++)if((m&~S)==0)subset[S]++;
 }
 const bool repeat=c.ra>=0;
 Mask rm=repeat?negm[addm[d[c.ra]][d[c.rb]][0]][c.roff]:1,feasible=0;
 for(int r=0;r<3;r++)if(rm>>r&1){
   int tight[6],nt=0;bool ok=true;
   for(int S=1;S<7;S++){
     int cap=c.base*pop[S]+(repeat&&(S>>r&1));
     if(subset[S]>cap){ok=false;break;}
     if(subset[S]==cap)tight[nt++]=S;
   }
   if(!ok)continue;feasible|=1<<r;
   for(int i=0;i<n;i++){
     Mask m=masks[i],u=m;
     for(int j=0;j<nt;j++)if(m&~tight[j])u&=~tight[j];
     allowed[i]|=u;
   }
 }
 if(!feasible)return false;
 for(int i=0;i<n;i++){
   auto e=c.pairs[i];Mask a=d[e.a],b=d[e.b],s=allowed[i];
   if(!narrow(d,e.a,support[a][b][s][e.off],changed)||!narrow(d,e.b,support[b][a][s][e.off],changed))return false;
 }
 if(repeat){
   Mask a=d[c.ra],b=d[c.rb],s=negm[feasible][c.roff];
   if(!narrow(d,c.ra,support[a][b][s][0],changed)||!narrow(d,c.rb,support[b][a][s][0],changed))return false;
 }
 return true;
}
bool sum_revise(Domains& d,int target,bool& changed){
 Mask pre[V+1],suf[V+1];pre[0]=suf[V]=1;
 for(int i=0;i<V;i++)pre[i+1]=addm[pre[i]][d[i]][0];
 if(!(pre[V]>>target&1))return false;
 for(int i=V-1;i>=0;i--)suf[i]=addm[d[i]][suf[i+1]][0];
 for(int i=0;i<V;i++)if(!narrow(d,i,negm[addm[pre[i]][suf[i+1]][0]][target],changed))return false;
 return true;
}
bool propagate(const vector<Constraint>& cs,Domains& d,int target){
 bool changed=true;while(changed){changed=false;
   if(!sum_revise(d,target,changed))return false;
   for(const auto& c:cs)if(!revise(c,d,changed))return false;
 }return true;
}
// T=0 fixes output translation. Normalize f(1)=1 mod 3 and retain
// the lexicographically least representative under input units/output sign.
bool canonical(const Domains& d){
 for(int c=2;c<P;c++){
   int v=one[d[c-1]];if(v<=0)continue;
   for(int x=2;x<P;x++){
     int a=one[d[x-1]],b=one[d[c*x%P-1]];
     if(a<0||b<0)break;b=b*v%3;
     if(b<a)return false;if(b>a)break;
   }
 }return true;
}
int branch(const Domains& d){int x=-1,best=4;for(int i=0;i<V;i++)if(pop[d[i]]>1&&pop[d[i]]<best){x=i;best=pop[d[i]];}return x;}
vector<Edge> edges(int u){
 vector<Edge> e;for(int x=1;x<P;x++){int y=(u-x+P)%P;if(y>x)e.push_back({x-1,y-1,0});}
 assert(e.size()==10);return e;
}
bool check(const array<int,V>& f){
 for(int u=1;u<P;u++){int c[9]={};for(auto e:edges(u))c[(f[e.a]+f[e.b])%9]++;for(int j=0;j<9;j++)if(!c[j])return false;}return true;
}
bool lift_dfs(const vector<Constraint>& cs,Domains d,int target,const array<int,V>& low){
 liftNodes++;if(!propagate(cs,d,target))return false;int x=branch(d);
 if(x<0){for(int i=0;i<V;i++)witness[i]=low[i]+3*one[d[i]];assert(check(witness));return true;}
 for(int v=0;v<3;v++)if(d[x]>>v&1){auto z=d;z[x]=1<<v;if(lift_dfs(cs,z,target,low))return true;}return false;
}
bool lift(const Domains& d){
 array<int,V> low{};int total=0;for(int i=0;i<V;i++){low[i]=one[d[i]];total+=low[i];}assert(total%3==0);
 vector<Constraint> cs;
 for(int u=1;u<P;u++){
   int a=u-1,b=u*INV2%P-1,repeat=mod3(-low[a]-low[b]);array<vector<Edge>,3> es;
   for(auto e:edges(u)){int s=low[e.a]+low[e.b];e.off=s/3;es[s%3].push_back(e);}
   for(int k=0;k<3;k++){
     assert(es[k].size()==size_t(3+(k==repeat)));Constraint c{es[k],1};
     if(k==repeat){c.ra=a;c.rb=b;c.roff=mod3((-low[a]-low[b]-repeat)/3);}cs.push_back(c);
   }
 }
 Domains z;z.fill(7);z[0]=1; // unit 1+3j fixes high digit at input 1
 return lift_dfs(cs,z,mod3(-total/3),low);
}
void report(){
 double elapsed=chrono::duration<double>(chrono::steady_clock::now()-started).count();
 cerr<<"nodes="<<nodes<<" patterns="<<patterns<<" lift_nodes="<<liftNodes<<" failed_lifts="<<failedLift<<" sym="<<prunedSym<<" prop_fail="<<propFailures<<" elapsed_s="<<elapsed<<'\n';
}
void dfs(const vector<Constraint>& cs,Domains d){
 if(found)return;++nodes;if(nodes%100000==0)report();
 if(!propagate(cs,d,0)){++propFailures;return;}if(!canonical(d)){++prunedSym;return;}int x=branch(d);
 if(x<0){++patterns;if(lift(d)){found=true;cout<<"WITNESS";for(int v:witness)cout<<' '<<v;cout<<'\n';}else ++failedLift;return;}
 for(int v=0;v<3;v++)if(d[x]>>v&1){auto z=d;z[x]=1<<v;dfs(cs,z);if(found)return;}
}
int main(){
 setup();started=chrono::steady_clock::now();vector<Constraint> cs;
 for(int u=1;u<P;u++)cs.push_back({edges(u),3,u-1,u*INV2%P-1,0});
 Domains d;d.fill(7);d[0]=2;dfs(cs,d);report();cout<<(found?"POSITIVE":"NEGATIVE")<<" complete="<<(!found)<<'\n';
}
