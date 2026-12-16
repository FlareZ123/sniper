// A7: weighted conflict coloring, exact subset-sum obstruction over F5^4.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=array<uint32_t,25>;
int addv[625][625],negv[625],mul[5][625],outer[625][25];
uint32_t low[5];
constexpr uint32_t all25=(1u<<25)-1;
int sumv(int a,int b){int x=0,k=1;for(int i=0;i<4;i++){x+=((a%5+b%5)%5)*k;a/=5;b/=5;k*=5;}return x;}
void prep(){for(int a=0;a<625;a++){for(int k=1;k<5;k++)mul[k][a]=sumv(mul[k-1][a],a);negv[a]=mul[4][a];for(int b=0;b<625;b++)addv[a][b]=sumv(a,b);for(int b=0;b<25;b++)outer[a][b]=sumv(a/25,b)%25;}
 for(int x=0;x<5;x++)for(int j=0;j<5;j++)low[x]|=((1u<<x)-1)<<(5*j);
}
bool has(const Mask&m,int x){return (m[x/25]>>(x%25))&1u;}
void put(Mask&m,int x){m[x/25]|=1u<<(x%25);}
// U <- U union (U-a); a is in the positive orientation of a chosen value.
Mask append(const Mask&u,int a){Mask v=u;int b=negv[a],x=b%5,y=b/5%5;
 for(int j=0;j<25;j++)if(u[j]){uint32_t w=u[j];if(x)w=((w<<x)&(all25^low[x]))|((w>>(5-x))&low[x]);if(y)w=((w<<(5*y))|(w>>(25-5*y)))&all25;v[outer[b][j]]|=w;}
 return v;
}
void test_translation(){for(int a=0;a<625;a++)for(int b=0;b<625;b++){Mask m{};put(m,b);auto v=append(m,a);Mask w=m;put(w,addv[b][negv[a]]);assert(v==w);}}
struct Choice{int a,cap;};
struct Color{vector<Choice> m;int cap=0;};
struct Search{
 uint64_t nodes=0,prunes=0,branches=0;vector<int>witness;
 // A candidate with weight cap represents 0..cap further copies. Every
 // color is a clique in the incompatibility graph of distinct values.
 // Thus at most one member of a color is used in a safe continuation.
 bool solve(const Mask&u,vector<Choice> choices,int need){
  ++nodes;if(need<=0)return true;
  vector<Choice> v;int capsum=0;for(auto q:choices){int k=0;for(int i=1;i<=min(q.cap,need);i++){if(has(u,mul[i][q.a]))break;k=i;}if(k){v.push_back({q.a,k});capsum+=k;}}
  if(capsum<need){++prunes;return false;}
  vector<pair<int,Choice>> vv;for(auto q:v){int deg=0;for(auto r:v)if(q.a!=r.a&&!has(u,addv[q.a][r.a]))deg+=r.cap;vv.push_back({deg,q});}
  sort(vv.begin(),vv.end(),[](auto p,auto q){if(p.second.cap!=q.second.cap)return p.second.cap>q.second.cap;if(p.first!=q.first)return p.first<q.first;return p.second.a<q.second.a;});
  vector<Color> cs;for(auto p:vv){auto q=p.second;int best=-1;
   for(int i=0;i<(int)cs.size();i++){bool ok=true;for(auto r:cs[i].m)if(!has(u,addv[q.a][r.a])){ok=false;break;}if(ok&&(best<0||cs[i].m.size()>cs[best].m.size()))best=i;}
   if(best<0){cs.push_back(Color{});best=cs.size()-1;}cs[best].m.push_back(q);cs[best].cap=max(cs[best].cap,q.cap);
  }
  int upper=0;for(auto &c:cs)upper+=c.cap;if(upper<need){++prunes;return false;}
  // Branch on one whole color class: none, or precisely one of its values
  // with positive multiplicity. A tight upper bound makes it mandatory.
  int best=-1,bscore=1000000;for(int i=0;i<(int)cs.size();i++){int required=max(1,need-(upper-cs[i].cap));int score=(upper-cs[i].cap>=need);for(auto q:cs[i].m)score+=max(0,q.cap-required+1);score=score*64-(int)cs[i].m.size();if(score<bscore){best=i;bscore=score;}}
  assert(best>=0);vector<Choice> rest;for(int i=0;i<(int)cs.size();i++)if(i!=best)rest.insert(rest.end(),cs[i].m.begin(),cs[i].m.end());
  int required=max(1,need-(upper-cs[best].cap));for(auto q:cs[best].m){Mask w=u;for(int k=1;k<=q.cap;k++){assert(!has(w,q.a));w=append(w,q.a);if(k<required)continue;++branches;if(solve(w,rest,need-k)){witness.insert(witness.end(),k,q.a);return true;}}}
  if(upper-cs[best].cap>=need){++branches;if(solve(u,rest,need))return true;}
  return false;
 }
};
// Independent small-domain reference: ordered multisets, no pruning.
bool brute(const Mask&u,const vector<int>&v,int lo,int need){if(!need)return true;for(int i=lo;i<(int)v.size();i++)if(!has(u,v[i])&&brute(append(u,v[i]),v,i,need-1))return true;return false;}
void test_search(){int positive=0,negative=0;uint32_t s=918247;auto rnd=[&](){s=s*1664525u+1013904223u;return s;};for(int t=0;t<400;t++){Mask u{};put(u,0);for(int j=1;j<625;j++)if(rnd()%100<(t%5==0?90:t%5==1?70:t%5==2?40:t%5==3?15:0))put(u,j);vector<int>v;while(v.size()<7){int a=1+rnd()%624;if(find(v.begin(),v.end(),a)==v.end())v.push_back(a);}sort(v.begin(),v.end());vector<Choice> c;for(int a:v)c.push_back({a,4});int need=1+t%7;Search z;bool found=z.solve(u,c,need);assert(found==brute(u,v,0,need));positive+=found;negative+=!found;if(found){auto w=u;assert((int)z.witness.size()==need);for(int a:z.witness){assert(!has(w,a));w=append(w,a);}}}assert(positive>0&&negative>0);}
int main(int argc,char**argv){prep();test_translation();test_search();if(argc==1){cout<<"selftests PASS\n";return 0;}ifstream in(argv[1]);assert(in);int id,S,n,cases=0,surv=0;uint64_t nodes=0,prunes=0,branches=0;
 while(in>>id>>S>>n){Mask u{};assert(S>0&&S<625&&n>=0);for(int j=0;j<n;j++){int x;in>>x;assert(in&&0<x&&x<625&&x!=S);put(u,x);}put(u,0);put(u,S);in>>n;vector<Choice> c;for(int j=0;j<n;j++){int a,t;in>>a>>t;assert(in&&a>0&&a<625&&(c.empty()||c.back().a<a));c.push_back({a,4});}Search z;bool yes=z.solve(u,c,12);++cases;surv+=yes;nodes+=z.nodes;prunes+=z.prunes;branches+=z.branches;cout<<"case "<<id<<" found "<<yes<<" nodes "<<z.nodes<<" prunes "<<z.prunes<<" branches "<<z.branches;if(yes){auto w=u;assert(z.witness.size()==12);for(int a:z.witness){assert(!has(w,a));w=append(w,a);cout<<' '<<a;}}cout<<'\n';}
 cout<<"TOTAL cases "<<cases<<" survivors "<<surv<<" nodes "<<nodes<<" prunes "<<prunes<<" branches "<<branches<<'\n';return surv?1:0;}
