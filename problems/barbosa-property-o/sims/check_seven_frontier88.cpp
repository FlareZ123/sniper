// Complete support-only necessary-condition census for the seven-vertex frontier.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}int low(U x){return __builtin_ctzll(x);}const int N=127;
vector<int>E;int id[128];U inc[128],disj[128],FULL;
struct Pair {int u,v,s; U both,avoid;vector<pair<U,U>> sw;unordered_set<U> shapes;};vector<Pair>P;
vector<array<U,35>>perms;vector<U>sub[11];
vector<U> shapes(int W){
 vector<U>H;
 for(int s=W;s;s=(s-1)&W){int k=pc(s);
  if(k==4)H.push_back(1ull<<id[s]);
  if(k==5){U h=0;for(int e:E)if((e&s)==e)h|=1ull<<id[e];H.push_back(h);
   for(int a=s;a;a=(a-1)&s)if(pc(a)==2){U z=0;int b=s^a;for(int c=b;c;c=(c-1)&b)if(pc(c)==2)z|=1ull<<id[a|c];H.push_back(z);}}
  if(k==6)for(int a=s;a;a=(a-1)&s)if(pc(a)==3&&a<(s^a)){int b=s^a;U z=0;for(int x=a;x;x=(x-1)&a)if(pc(x)==2)for(int y=b;y;y=(y-1)&b)if(pc(y)==2)z|=1ull<<id[x|y];H.push_back(z);}
 }
 return H;
}
void init(){
 fill(id,id+128,-1);for(int e=0;e<=N;e++)if(pc(e)==4){id[e]=E.size();E.push_back(e);}FULL=(1ull<<35)-1;
 for(int s=0;s<=N;s++)for(int i=0;i<35;i++){if((E[i]&s)==s)inc[s]|=1ull<<i;if(!(E[i]&s))disj[s]|=1ull<<i;}
 for(int u=0;u<7;u++)for(int v=u+1;v<7;v++){
  int a=1<<u,b=1<<v;Pair p{u,v,a|b,inc[a|b],disj[a|b],{}, {}};
  for(int s=0;s<=N;s++)if(pc(s)==3&&!(s&(a|b)))p.sw.push_back({1ull<<id[s|a],1ull<<id[s|b]});
  for(U H:shapes(N^b))p.shapes.insert(H);P.push_back(move(p));
 }
 array<int,7>pi;iota(pi.begin(),pi.end(),0);
 do{array<U,35>z;for(int i=0;i<35;i++){int e=0;for(int j=0;j<7;j++)if(E[i]>>j&1)e|=1<<pi[j];z[i]=1ull<<id[e];}perms.push_back(z);}while(next_permutation(pi.begin(),pi.end()));
 for(U m=0;m<1024;m++)sub[pc(m)].push_back(m);
}
bool allowed(U H){
 if(pc(H)!=14)return false;
 for(int j=0;j<7;j++){int d=pc(H&inc[1<<j]);if(d<4||d>12||d%2)return false;}
 for(auto&p:P)if(pc(H&p.both)%2){U Q=H&p.avoid;for(auto[a,b]:p.sw)if(bool(H&a)!=bool(H&b))Q|=a;if(!p.shapes.count(Q))return false;}
 bool par[128]={};for(int s=1;s<=N;s++)if(pc(s)<=4)par[s]=pc(H&inc[s])%2;
 for(int I=1;I<=N;I++)if(pc(I)<=3){int t=pc(H&disj[I]);if(!t)continue;vector<int>a;for(int s=I;s;s=(s-1)&I)if(par[s])a.push_back(s);
  if(t%2==0){if(!a.empty())return false;}else{if(a.empty())return false;for(int x:a)for(int y:a)if(x!=y&&!par[x^y])return false;}}
 return true;
}
U image(U h,const array<U,35>&p){U z=0;for(;h;h&=h-1)z|=p[low(h)];return z;}
U canon(U H){U best=H;for(auto&p:perms)best=min(best,image(H,p));return best;}
unordered_set<U>seen;vector<U>reps;uint64_t tested=0;
void admit(U H){tested++;if(seen.count(H)||!allowed(H))return;U best=H;for(auto&p:perms){U z=image(H,p);seen.insert(z);best=min(best,z);}reps.push_back(best);}
void odd(){
 auto&p=P[0];assert(p.u==0&&p.v==1);vector<U>C;for(U h=p.both;h;h&=h-1)C.push_back(h&-h);assert(C.size()==10&&p.sw.size()==10);
 for(U Q:p.shapes){U A=Q&p.avoid;vector<int>un,fr;for(int i=0;i<10;i++)(Q&p.sw[i].first?un:fr).push_back(i);int t=pc(Q),b=un.size();
  for(int c=1;c<=10;c+=2){int rem=14-t-c;if(rem<0||rem%2)continue;int k=rem/2;if(k>(int)fr.size())continue;
   for(U pp=0;pp<(1ull<<fr.size());pp++)if(pc(pp)==k){U H0=A;for(int i=0;i<(int)fr.size();i++)if(pp>>i&1)H0|=p.sw[fr[i]].first|p.sw[fr[i]].second;
    for(U cc:sub[c]){U H1=H0;for(U x=cc;x;x&=x-1)H1|=C[low(x)];
     for(U uu=0;uu<(1ull<<b);uu++){U H=H1;for(int i=0;i<b;i++)H|=(uu>>i&1)?p.sw[un[i]].first:p.sw[un[i]].second;admit(H);}
    }
   }
  }
 }
}
void even(){
 U row[35]={};for(int s=0;s<=N;s++)if(pc(s)<=2){U x=inc[s];while(x){int i=low(x);if(row[i])x^=row[i];else{row[i]=x;break;}}}
 vector<U>basis;
 for(int j=0;j<35;j++)if(!row[j]){U h=1ull<<j;for(int i=34;i>=0;i--)if(row[i]&&pc(row[i]&h)%2)h|=1ull<<i;basis.push_back(h);}
 assert(basis.size()==14);for(U x=0;x<(1ull<<basis.size());x++){U h=0;for(U z=x;z;z&=z-1)h^=basis[low(z)];admit(h);}
}
map<U,vector<pair<U,U>>>globals;
void pairs(U A){
 U free=FULL^A;vector<int>F;for(U h=free;h;h&=h-1)F.push_back(low(h));assert(F.size()==21);vector<int>pick(21,0);fill(pick.begin(),pick.begin()+7,1);
 do{U M=0;int deg[7]={};for(int i=0;i<21;i++)if(pick[i]){int e=E[F[i]];M|=1ull<<F[i];for(int j=0;j<7;j++)deg[j]+=e>>j&1;}bool ok=true;for(int d:deg)if(d!=4)ok=false;if(!ok)continue;U B=free^M;if(!allowed(B))continue;U G=FULL^M;globals[canon(G)].push_back({A,B});}while(prev_permutation(pick.begin(),pick.end()));
}
int main(){
 init();odd();assert(tested==9111560&&reps.size()==4&&seen.size()==2880);
 even();assert(tested==9127944&&reps.size()==6&&seen.size()==5520);
 sort(reps.begin(),reps.end());for(U A:reps)pairs(A);
 assert(globals.size()==1);auto &[G,vs]=*globals.begin();assert(G==8052015036ull&&vs.size()==4);
 set<U>splits;for(auto[A,B]:vs)for(auto&p:perms)if(image(A|B,p)==G){U a=image(A,p),b=image(B,p);splits.insert(min(a,b));}
 assert(splits.size()==1);U A=*splits.begin();assert(A==248404624ull);
 bool overlap1=false;for(U h=A;h;h&=h-1)for(U k=h&(h-1);k;k&=k-1)if(pc(E[low(h)]&E[low(k)])==1)overlap1=true;
 assert(overlap1);cout<<"six local types, one global type, one unordered split, overlap-one pair; n=7 excluded\n";
}
