#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Mask=__uint128_t;
Mask bit(int i){return Mask(1)<<i;}
int pop(Mask m){return __builtin_popcountll(uint64_t(m))+__builtin_popcountll(uint64_t(m>>64));}
int first(Mask m){assert(m);return uint64_t(m)?__builtin_ctzll(uint64_t(m)):64+__builtin_ctzll(uint64_t(m>>64));}
vector<int> V;
Mask N[126],J[126],all,forced[2],pool[2];
int root[2];
struct Edge{int a,b;Mask pa,pb;};
vector<Edge> edges;
uint64_t nodes[6]{},size_fail[6]{},coverage_fail[6]{},leaves=0,rejected=0;
Mask cover(Mask s){Mask r=0;while(s){int v=first(s);s&=s-1;r|=N[v];}return r;}
// All changes are necessary for the fixed 24/24 profile. Restart after each
// change so all degree and candidate calculations use the current state.
// Return true only if unit propagation proves infeasibility.
bool contradiction(Mask a,Mask b,Mask pa,Mask pb){
 Mask cross[2]={a,b},s[2]={forced[0]|a,forced[1]|b},p[2]={pa,pb};
 for(;;){bool changed=false;
  for(int i=0;i<2&&!changed;i++){
   int j=1-i;
   if(pop(s[i])>24||pop(s[i]|p[i])<24||(s[i]&p[i]))return true;
   if(pop(s[i])==24&&p[i]){p[i]=0;changed=true;break;}
   if(pop(s[i]|p[i])==24&&p[i]){s[i]|=p[i];p[i]=0;changed=true;break;}
   // Every remaining center is noncross, so it avoids all opposite selected centers.
   Mask q=p[i]&~cover(s[j]);if(q!=p[i]){p[i]=q;changed=true;break;}
   int doubles=0;
   for(int v=0;v<126;v++){
    int h=pop(N[v]&s[j]),g=pop(N[v]&(s[j]|p[j]));
    bool selected=s[i]&bit(v),possible=p[i]&bit(v);
    if(v==root[i]){if(selected||possible||h!=4)return true;continue;}
    if(selected){if(h!=int(bool(cross[i]&bit(v))))return true;continue;}
    // All nonroot unselected vertices must have one or two selected neighbors.
    // A vertex that might still be selected is a noncross center of final degree zero.
    if(h>2)return true;
    if(!g){if(!possible)return true;s[i]|=bit(v);p[i]&=~bit(v);changed=true;break;}
    if(h==2){++doubles;Mask x=p[j]&~N[v];if(x!=p[j]){p[j]=x;changed=true;break;}}
    if(!h&&!possible&&g==1){Mask x=N[v]&p[j];assert(pop(x)==1);s[j]|=x;p[j]&=~x;changed=true;break;}
   }
   if(changed)break;
   if(doubles>10)return true;
   if(doubles==10){Mask x=p[j];for(int v=0;v<126;v++)if(v!=root[i]&&pop(N[v]&s[j])==1)x&=~N[v];if(x!=p[j]){p[j]=x;changed=true;break;}}
  }
  if(!changed)return false;
 }
}
// First edge has been normalized by the root stabilizer; all later edges
// are enumerated in increasing index order, not restricted by the first index.
void visit(const vector<int>&cand,Mask a,Mask b,Mask pa,Mask pb,int k){
 ++nodes[k];
 if(pop(pa)<20-k||pop(pb)<20-k){++size_fail[k];return;}
 Mask aa=forced[0]|a|pa,bb=forced[1]|b|pb;
 if((aa|cover(bb))!=all||(bb|cover(aa))!=all){++coverage_fail[k];return;}
 if(k==5){++leaves;if(!contradiction(a,b,pa,pb)){cerr<<"Unresolved leaf\n";exit(1);}++rejected;return;}
 for(int t=0;t+(5-k)<=int(cand.size());t++){
  const auto&e=edges[cand[t]];Mask xa=pa&e.pa,xb=pb&e.pb;
  vector<int> nc;
  for(int z=t+1;z<int(cand.size());z++){
   const auto&f=edges[cand[z]];if((xa&bit(f.a))&&(xb&bit(f.b)))nc.push_back(cand[z]);
  }
  visit(nc,a|bit(e.a),b|bit(e.b),xa,xb,k+1);
 }
}
int main(){
 int idx[512]{};for(int x=0;x<512;x++)if(__builtin_popcount(unsigned(x))==4){idx[x]=V.size();V.push_back(x);}
 assert(V.size()==126);all=bit(126)-1;root[0]=idx[15];root[1]=idx[240];
 for(int i=0;i<126;i++)for(int j=0;j<126;j++){
  if(!(V[i]&V[j]))N[i]|=bit(j);
  if(__builtin_popcount(unsigned(V[i]&V[j]))>=3)J[i]|=bit(j);
 }
 for(int i=0;i<2;i++)forced[i]=N[root[1-i]]&~bit(root[i]);
 for(int i=0;i<2;i++){
  Mask p=all&~(forced[i]|bit(root[i])|cover(forced[1-i]));
  Mask q=forced[i];while(q){int v=first(q);q&=q-1;p&=~J[v];}pool[i]=p;assert(pop(p)==81);
 }
 map<array<int,6>,int> reps;
 for(int a=0;a<126;a++)if(pool[0]&bit(a))for(int b=0;b<126;b++)if((pool[1]&bit(b))&&(N[a]&bit(b))){
  edges.push_back({a,b,pool[0]&~(J[a]|N[b]),pool[1]&~(J[b]|N[a])});
  array<int,6> sig{__builtin_popcount(unsigned(V[a]&15)),__builtin_popcount(unsigned(V[a]&240)),V[a]>>8,__builtin_popcount(unsigned(V[b]&15)),__builtin_popcount(unsigned(V[b]&240)),V[b]>>8};
  reps.emplace(sig,int(edges.size()-1));
 }
 assert(edges.size()==333&&reps.size()==11);
 for(auto [sig,i]:reps){const auto&e=edges[i];vector<int> nc;
  for(int j=0;j<int(edges.size());j++)if((e.pa&bit(edges[j].a))&&(e.pb&bit(edges[j].b)))nc.push_back(j);
  visit(nc,bit(e.a),bit(e.b),e.pa,e.pb,1);
 }
 cout<<"edges="<<edges.size()<<" first-orbits="<<reps.size()<<"\nnodes:";
 for(int k=1;k<=5;k++)cout<<" "<<nodes[k];cout<<"\nsize failures:";
 for(int k=1;k<=5;k++)cout<<" "<<size_fail[k];cout<<"\ncoverage failures:";
 for(int k=1;k<=5;k++)cout<<" "<<coverage_fail[k];cout<<"\nleaves="<<leaves<<" rejected="<<rejected<<"\n";
 assert(leaves==7136&&rejected==leaves);
}
