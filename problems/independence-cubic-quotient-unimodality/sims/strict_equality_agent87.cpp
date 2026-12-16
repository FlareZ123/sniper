// Exact cone census for the order-79 equality theorem. C++20, no libraries.
#include <array>
#include <algorithm>
#include <bit>
#include <vector>
#include <iostream>
#include <set>
#include <tuple>
#include <cstdint>
#include <cassert>
using namespace std;
using Vec=array<int,6>;
using Target=tuple<int,int,int>;
constexpr int N=11;
int la[N],parts[4],part[N],anchor[4],F;
vector<pair<int,int>> deletable;
set<uint64_t> links;
uint64_t linknodes=0,linkmasks=0;
Vec counts(int mask,const int* a){
 Vec c={1,0,0,0,0,0};
 auto dfs=[&](auto&&self,int m,int k)->void{
  while(m){int i=countr_zero((unsigned)m);m&=m-1;c[k]++;if(k<5)self(self,m&a[i],k+1);}
 };dfs(dfs,mask,1);return c;
}
void record(){auto c=counts((1<<N)-1,la);if(c[2]!=42||c[3]!=68||c[4]<39||c[4]>49||c[5])return;
 uint64_t z=0;int b=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++,b++)if(la[i]>>j&1)z|=1ull<<b;
 links.insert(z);
}
void tryout(int e){
 if(F==11){if(e==42)record();return;}
 int d=42-e;if(d<0||d>10)return;
 for(int m=0;m<(1<<10);m++)if(popcount((unsigned)m)==d){
  int ac=0;for(int a:anchor)if(m>>a&1)ac++;
  if(ac>2)continue;
  ++linkmasks;
  if(counts(m,la)[4])continue;
  la[10]=m;for(int i=0;i<10;i++)if(m>>i&1)la[i]|=1<<10;
  record();
  for(int i=0;i<10;i++)la[i]&=~(1<<10);la[10]=0;
 }
}
void deldfs(int i,int e){
 ++linknodes;
 if(e<42-(11-F)*F)return;
 if(e<=42)tryout(e);
 if(e==42-(11-F)*F)return;
 for(int j=i;j<(int)deletable.size();j++){
  auto [a,b]=deletable[j];la[a]&=~(1<<b);la[b]&=~(1<<a);
  deldfs(j+1,e-1);
  la[a]|=1<<b;la[b]|=1<<a;
 }
}
void runparts(){
 int pos=0;for(int j=0;j<4;j++){anchor[j]=pos;for(int k=0;k<parts[j];k++)part[pos++]=j;}
 int e=0;fill(la,la+N,0);deletable.clear();
 for(int i=0;i<F;i++)for(int j=i+1;j<F;j++)if(part[i]!=part[j]){la[i]|=1<<j;la[j]|=1<<i;e++;
 if(i!=anchor[part[i]]&&j!=anchor[part[j]])deletable.push_back({i,j});}
 deldfs(0,e);
}
void enumerate_links(){for(int f:{10,11}){F=f;for(int a=1;a<=F/4;a++)for(int b=a;b<=(F-a)/3;b++)for(int c=b;c<=(F-a-b)/2;c++){
 parts[0]=a;parts[1]=b;parts[2]=c;parts[3]=F-a-b-c;runparts();}}
 assert(links.size()==234);cout<<"links: nodes="<<linknodes<<" outsider masks="<<linkmasks<<" distinct labelled representatives="<<links.size()<<'\n';
}
// Generic cone extension. The cone apex has no neighbors outside the link.
int B,W,ALL,adj[N],basepart[N],reqL,mindeg,graph,neigh[4],mask[4],sizeV[4];
array<array<int,7>,1<<N> ct;
bool clique[16];int pop[16],inter[16];vector<int> choices[4];vector<Target> targets;
uint64_t nodes=0,leaves=0,hits=0;
bool canonical(int m,int j){
 if(B!=10)return true;
 for(int a=0;a<B;a++)for(int b=a+1;b<B && basepart[a]==basepart[b];b++){
   bool same=true;for(int i=0;i<j;i++)if(((mask[i]>>a)^(mask[i]>>b))&1){same=false;break;}
   if(same && !(m>>a&1) && (m>>b&1))return false;
 }return true;
}
void extend(int j,int t,int q,int p){
 ++nodes;
 bool good=false;for(auto [T,Q,P]:targets)if(t<=T&&q<=Q&&p<=P)good=true;
 if(!good)return;
 if(j==W){
  ++leaves;bool exact=false;for(auto [T,Q,P]:targets)if(t==T&&q==Q&&p==P)exact=true;
  if(!exact)return;
  for(int i=0;i<W;i++){
   int l=0,x=0,y=0;
   for(int s=1;s<(1<<W);s++)if(clique[s]&&(s>>i&1)){
    int k=pop[s];if(k<=3)l+=ct[inter[s]][3-k];if(k<=4)x+=ct[inter[s]][4-k];if(k<=5)y+=ct[inter[s]][5-k];
   }
   if(l<reqL||2*y-x<2*p-q)return;
  }
  for(int i=0;i<B;i++){
   int cm=adj[i];int l=ct[cm][2]+ct[cm][1],x=ct[cm][3]+ct[cm][2],y=ct[cm][4]+ct[cm][3];
   for(int s=1;s<(1<<W);s++)if(clique[s]&&(inter[s]>>i&1)){
    int k=pop[s];if(k<=2)l+=ct[inter[s]&cm][2-k];if(k<=3)x+=ct[inter[s]&cm][3-k];if(k<=4)y+=ct[inter[s]&cm][4-k];
   }
   if(l<reqL||2*y-x<2*p-q)return;
  }
  ++hits;return;
 }
 for(int m:choices[j]){
  int s=popcount((unsigned)m);if(j&&s>sizeV[j-1])continue;
  if(!canonical(m,j))continue;
  mask[j]=m;sizeV[j]=s;
  int nt=t,nq=q,np=p;bool ok=true;
  for(int a=0;a<(1<<j);a++){
    int r=a|(1<<j);if(!clique[r])continue;
    int common=m&inter[a];inter[r]=common;int k=pop[r];
    if(ct[common][6-k]){ok=false;break;}
    if(k<=3)nt+=ct[common][3-k];if(k<=4)nq+=ct[common][4-k];if(k<=5)np+=ct[common][5-k];
  }
  if(ok)extend(j+1,nt,nq,np);
 }
}
void runcone(){
 W=14-B;ALL=(1<<B)-1;
 ct[0].fill(0);ct[0][0]=1;
 for(int m=1;m<=ALL;m++){int i=countr_zero((unsigned)m),rest=m&(m-1);ct[m]=ct[rest];for(int k=1;k<=6;k++)ct[m][k]+=ct[rest&adj[i]][k-1];}
 auto c=ct[ALL];assert(c[2]==reqL&&c[5]==0);
 for(graph=0;graph<(1<<(W*(W-1)/2));graph++){
  fill(neigh,neigh+W,0);int b=0;for(int i=0;i<W;i++)for(int j=i+1;j<W;j++,b++)if(graph>>b&1){neigh[i]|=1<<j;neigh[j]|=1<<i;}
  for(int i=0;i<W;i++){choices[i].clear();int d=popcount((unsigned)neigh[i]);for(int m=0;m<=ALL;m++)if(popcount((unsigned)m)+d>=mindeg)choices[i].push_back(m);}
  for(int s=0;s<(1<<W);s++){pop[s]=popcount((unsigned)s);clique[s]=true;for(int i=0;i<W;i++)if(s>>i&1)if((s&~(1<<i)&~neigh[i])!=0)clique[s]=false;}
  inter[0]=ALL;extend(0,c[2]+c[3],c[3]+c[4],c[4]);
 }
}
int main(){
 B=10;reqL=37;mindeg=10;targets={{205,259,130},{206,261,131},{207,263,132}};
 int bp[10]={0,0,1,1,2,2,2,3,3,3};copy(bp,bp+10,basepart);
 for(int i=0;i<B;i++){adj[i]=0;for(int j=0;j<B;j++)if(bp[i]!=bp[j])adj[i]|=1<<j;}
 runcone();cout<<"37-link: nodes="<<nodes<<" leaves="<<leaves<<" hits="<<hits<<'\n';assert(hits==0);
 enumerate_links();nodes=leaves=hits=0;
 B=11;reqL=42;mindeg=11;targets={{210,269,135}};
 for(uint64_t code:links){fill(adj,adj+B,0);int b=0;for(int i=0;i<B;i++)for(int j=i+1;j<B;j++,b++)if(code>>b&1){adj[i]|=1<<j;adj[j]|=1<<i;}runcone();}
 cout<<"42-link: nodes="<<nodes<<" leaves="<<leaves<<" hits="<<hits<<'\n';assert(hits==0);
 cout<<"PASS: every remaining 15-vertex minimal-core case excluded.\n";
}
