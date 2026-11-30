// Exact finite lift CSP for full-weight translation quotient, two unknown layers.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using M=__uint128_t;using D=uint64_t;
constexpr M FULL=(M(1)<<81)-1;
M B[81],E[81];
int line[27][3];
int add(int a,int b){int x=0,p=1;for(int i=0;i<4;i++,p*=3){x+=(a%3+b%3)%3*p;a/=3;b/=3;}return x;}
int pc(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int low(M x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
int pcd(D x){return __builtin_popcountll(x);}
M exp(M x,M* b){M m=0;for(;x;x&=x-1)m|=b[low(x)];return m;}
struct Option {M c1,c2,h1,h2;};
Option opts[27][64];
D supports[162][27];
vector<int> vars[162],required;
D countMask[3][7];
array<D,27> initial;
int m1,m2;
uint64_t nodes=0,prop=0,limit=0; bool aborted=false; int maxdem=54;
M C0,C1found,C2found;
void init_global(){
 for(int a=0;a<81;a++){
  for(int b:{0,1,2,3,6,9,18,27,54})B[a]|=M(1)<<add(a,b);
  E[a]=(M(1)<<add(a,40))|(M(1)<<add(a,80));
 }
 for(int q=0;q<27;q++)for(int t=0;t<3;t++)line[q][t]=add(q,40*t);
 for(int q=0;q<27;q++)for(int a=0;a<64;a++){
  M c1=0,c2=0;
  for(int j=0;j<3;j++){if(a>>j&1)c1|=M(1)<<line[q][j];if(a>>(j+3)&1)c2|=M(1)<<line[q][j];}
  M h1=exp(c1,B)|exp(c2,E),h2=exp(c2,B)|exp(c1,E);
  opts[q][a]={c1,c2,h1,h2};
  for(M x=h1;x;x&=x-1)supports[low(x)][q]|=D(1)<<a;
  for(M x=h2;x;x&=x-1)supports[81+low(x)][q]|=D(1)<<a;
  int n1=pc(c1),n2=pc(c2);
  countMask[0][n1]|=D(1)<<a;countMask[1][n2]|=D(1)<<a;countMask[2][n1+n2]|=D(1)<<a;
 }
}
int demand(M I){int n=0;for(int q=0;q<27;q++){int miss=0;for(int x:line[q])miss+=!(I&(M(1)<<x));n+=(miss+1)/2;}return n;}
void init_instance(){
 initial.fill(0);required.clear();for(auto& v:vars)v.clear();
 M U0=FULL^exp(C0,B);
 for(int q=0;q<27;q++){
  M L=0;for(int x:line[q])L|=M(1)<<x;
  M U=U0&L;
  for(int a=0;a<64;a++)if((exp(opts[q][a].c1|opts[q][a].c2,E)&U)==U)initial[q]|=D(1)<<a;
 }
 if(m1==m2){
  // Swap equal-size layers so first nontrivial demand line has first mask >= second.
  for(int q=0;q<27;q++){
   M L=0;for(int x:line[q])L|=M(1)<<x;
   if(U0&L){
    for(int a=0;a<64;a++)if((a&7)<(a>>3))initial[q]&=~(D(1)<<a);
    break;
   }
  }
 }
 M need=FULL^exp(C0,E);
 for(M x=need;x;x&=x-1){required.push_back(low(x));required.push_back(81+low(x));}
 for(int p:required)for(int q=0;q<27;q++)if(supports[p][q])vars[p].push_back(q);
}
using State=array<D,27>;
int mins[27][3],maxs[27][3];
bool propagate(State& s,int& branchPoint){
 int target[3]={m1,m2,m1+m2};
 while(true){
  prop++;
  int summin[3]={},summax[3]={};
  for(int q=0;q<27;q++){
   if(!s[q])return false;
   for(int j=0;j<3;j++){
    int lo=0,hi=j==2?6:3;
    while(!(s[q]&countMask[j][lo]))lo++;
    while(!(s[q]&countMask[j][hi]))hi--;
    mins[q][j]=lo;maxs[q][j]=hi;summin[j]+=lo;summax[j]+=hi;
   }
  }
  bool change=false;
  for(int j=0;j<3;j++){
   if(summin[j]>target[j]||summax[j]<target[j])return false;
   for(int q=0;q<27;q++){
    int lo=max(mins[q][j],target[j]-(summax[j]-maxs[q][j]));
    int hi=min(maxs[q][j],target[j]-(summin[j]-mins[q][j]));
    if(lo==mins[q][j]&&hi==maxs[q][j])continue;
    D keep=0;for(int n=lo;n<=hi;n++)keep|=countMask[j][n];
    D t=s[q]&keep;if(!t)return false;
    if(t!=s[q]){s[q]=t;change=true;}
   }
  }
  if(change)continue;
  if(maxdem<16){
   M poss1=0,poss2=0;
   for(int q=0;q<27;q++){
    M p1=0,p2=0;
    for(D a=s[q];a;a&=a-1){auto& o=opts[q][__builtin_ctzll(a)];p1|=o.c1;p2|=o.c2;}
    poss1|=p1;poss2|=p2;
   }
   if(demand(exp(poss1,B))>maxdem||demand(exp(poss2,B))>maxdem)return false;
  }
  // Every unmet symbol requires one covering domain. Force unique supports.
  int best=28;branchPoint=-1;
  double bestWeight=1e100;
  for(int p:required){
   int num=0,last=-1;bool guaranteed=false;double weight=0;
   for(int q:vars[p]){
    D h=s[q]&supports[p][q];
    if(!h)continue;
    if(h==s[q]){guaranteed=true;break;}
    num++;last=q;weight+=double(pcd(h))/pcd(s[q]);
   }
   if(guaranteed)continue;
   if(!num)return false;
   if(num==1){s[last]&=supports[p][last];change=true;break;}
   if(num<best||(num==best&&weight<bestWeight)){best=num;bestWeight=weight;branchPoint=p;}
  }
  if(change)continue;
  return true;
 }
}
bool dfs(State s){
 nodes++;
 if(limit&&nodes>limit){aborted=true;return false;}
 int pt;
 if(!propagate(s,pt))return false;
 if(pt<0){
  // All coverage requirements guaranteed; continue splitting domains for cardinalities.
  int q=-1,sz=65;
  for(int i=0;i<27;i++)if(pcd(s[i])>1&&pcd(s[i])<sz){q=i;sz=pcd(s[i]);}
  if(q<0){
   M c1=0,c2=0;
   for(int i=0;i<27;i++){auto a=opts[i][__builtin_ctzll(s[i])];c1|=a.c1;c2|=a.c2;}
   assert(pc(c1)==m1&&pc(c2)==m2);
   assert((exp(C0,B)|exp(c1|c2,E))==FULL);
   assert((exp(c1,B)|exp(C0|c2,E))==FULL);
   assert((exp(c2,B)|exp(C0|c1,E))==FULL);
   C1found=c1;C2found=c2;return true;
  }
  for(D a=s[q];a;a&=a-1){State t=s;t[q]=a&-a;if(dfs(t))return true;if(aborted)return false;}
  return false;
 }
 // Disjoint branches: choose the first line that supplies the symbol.
 vector<pair<double,int>> ord;
 for(int q:vars[pt])if(s[q]&supports[pt][q])ord.emplace_back(-double(pcd(s[q]&supports[pt][q]))/pcd(s[q]),q);
 sort(ord.begin(),ord.end());
 for(auto [w,q]:ord){
  State t=s;t[q]&=supports[pt][q];
  if(dfs(t))return true;if(aborted)return false;
  s[q]&=~supports[pt][q];
  if(!s[q])break;
 }
 return false;
}
void print(M x){for(;x;x&=x-1)cout<<low(x)<<" ";cout<<"\n";}
int main(int argc,char**argv){
 if(argc>1)limit=strtoull(argv[1],nullptr,10);
 init_global();
 int id,k;
 while(cin>>id>>k>>m1){
  C0=0;nodes=prop=0;aborted=false;
  for(int i=0;i<k;i++){int x;cin>>x;C0|=M(1)<<x;}
  m2=24-k-m1;
  maxdem=k==8?demand(exp(C0,B)):54;
  init_instance();
  bool ok=dfs(initial);
  cout<<id<<" "<<(ok?1:aborted?2:0)<<" "<<nodes<<" "<<prop<<"\n"<<flush;
  if(ok){print(C0);print(C1found);print(C2found);return 1;}
 }
}
