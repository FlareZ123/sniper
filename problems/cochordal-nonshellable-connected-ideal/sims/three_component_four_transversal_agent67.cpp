
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using A7=array<int,7>;
int pop(int x){return __builtin_popcount((unsigned)x);}
int first(int x){assert(x);return __builtin_ctz((unsigned)x);}
constexpr int P=15,H=7;
A7 adj,att;
vector<int> choices[7];
long long tested,rejected;
int closure(int S,int a){int old;do{old=a;for(int z=a;z;z&=z-1)a|=adj[first(z)]&S;}while(old!=a);return a;}
bool connected(int S){return S&&closure(S,S&-S)==S;}
bool survive(){
 int good=0,I=0,E=0,eid=0;
 array<int,6> ends;
 for(int p=0;p<4;p++){
  int R=P^(1<<p);
  vector<int> req;
  for(int q=4;q<7;q++)if(!(adj[q]&R))req.push_back(att[q]);
  if(connected(R)){
   bool ok=(req.size()<=1 && (req.empty()||req[0]));
   if(req.size()==2 && req[0]&&req[1] &&
      ((req[0]&req[1])==min(req[0],req[1])))ok=true;
   if(ok)good|=1<<p;
  }else{
   int iso=-1,nis=0;
   for(int t=0;t<4;t++)if(t!=p&&!(adj[t]&R)){iso=t;nis++;}
   if(nis==1&&pop(att[iso])>=2&&req.empty())good|=1<<p;
  }
  if(att[p]==H){
   bool ok=true;for(int q=4;q<7;q++)if(!att[q]&&!(adj[q]&(1<<p)))ok=false;
   if(ok)I|=1<<p;
  }
 }
 for(int p=0;p<4;p++)for(int q=p+1;q<4;q++){
  int e=(1<<p)|(1<<q),S=P^e,s=first(S),t=first(S^(1<<s));
  ends[eid]=e;
  if((att[s]|att[t])==H&&((adj[s]&(1<<t))||(att[s]&att[t]))){
   bool ok=true;for(int u=4;u<7;u++)if(!att[u]&&!(adj[u]&S))ok=false;
   if(ok)E|=1<<eid;
  }
  eid++;
 }
 int ni=pop(I);
 if(ni>=3)return false;
 if(ni==2){
  if(I&good)return false;
  for(int j=0;j<6;j++)if(ends[j]==I&&(E>>j&1))return true;
  return false;
 }
 if(ni==1){
  if(I&good)return false;
  int m=0,g=0;
  for(int j=0;j<6;j++)if((E>>j&1)&&(ends[j]&I)){m++;if(ends[j]&good)g++;}
  if(m>=3)return true;
  return m==2&&g==0;
 }
 for(int F=E;F;F=(F-1)&E){
  array<int,4> ad{};
  for(int j=0;j<6;j++)if(F>>j&1){int s=first(ends[j]),t=first(ends[j]^(1<<s));ad[s]|=1<<t;ad[t]|=1<<s;}
  int cyc=P,old;
  do{old=cyc;for(int j=0;j<4;j++)if((cyc>>j&1)&&pop(ad[j]&cyc)<2)cyc^=1<<j;}while(cyc!=old);
  if(!cyc)continue;
  int ne=0;for(int j=0;j<4;j++)if(cyc>>j&1)ne+=pop(ad[j]&cyc);
  int rank=ne/2-pop(cyc)+1;
  if(pop(cyc&~good)<=2)continue;
  if(rank==1&&(cyc&good))continue;
  return true;
 }
 return false;
}
void rec(int i,int uni){
 if(i<7){
  for(int a:choices[i]){att[i]=a;rec(i+1,uni|(i<4?a:0));}
  return;
 }
 if(uni!=H)return;
 int last=-1;
 for(int c=0;c<3;c++){
  int col=0;for(int j=0;j<4;j++)if(att[j]&(1<<c))col|=1<<j;
  if(col<last)return;
  last=col;
 }
 tested++;
 if(!survive())rejected++;
 else{cout<<"RES";for(int a:att)cout<<" "<<a;cout<<"\n";}
}
void edge(int a,int b){adj[a]|=1<<b;adj[b]|=1<<a;}
void run(int shape,int C){
 adj.fill(0);edge(4,5);edge(4,6);edge(5,6);
 if(shape==0){edge(0,1);edge(1,2);edge(2,3);edge(0,4);edge(3,5);for(int i=0;i<4;i++)if(C>>i&1)edge(i,6);}
 if(shape==1){for(int i=1;i<=3;i++){edge(0,i);edge(i,3+i);}}
 if(shape==2){edge(0,1);edge(0,2);edge(1,2);edge(0,3);for(int i=1;i<=3;i++)edge(i,3+i);}
 for(int j=0;j<7;j++){
  choices[j].clear();
  for(int a=0;a<=H;a++)if(pop(a)<=5-pop(adj[j]))choices[j].push_back(a);
 }
 tested=rejected=0;rec(0,0);
 cout<<"shape "<<shape<<" C "<<C<<" tested "<<tested<<" rejected "<<rejected<<" residual "<<tested-rejected<<"\n";
 assert(tested==rejected);
}
int main(){
 for(int C=1;C<15;C++){
  int rev=0;for(int j=0;j<4;j++)if(C>>j&1)rev|=1<<(3-j);
  if(C<=rev)run(0,C);
 }
 run(1,0);run(2,0);
}
