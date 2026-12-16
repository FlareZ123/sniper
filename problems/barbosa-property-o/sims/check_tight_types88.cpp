// Necessary-condition enumeration for tight 14-support covers on at most seven active vertices.
// Run: g++ -O3 -std=c++17 check_tight_types88.cpp -o check_tight_types && ./check_tight_types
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
vector<array<U,35>>perms;vector<U>sub[11];unordered_set<U>sing[7],special;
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
 for(int u=0;u<7;u++){for(U h:shapes(N^(1<<u)))sing[u].insert(h);for(int v=u+1;v<7;v++){
  int a=1<<u,b=1<<v;Pair p{u,v,a|b,inc[a|b],disj[a|b],{}, {}};
  for(int s=0;s<=N;s++)if(pc(s)==3&&!(s&(a|b)))p.sw.push_back({1ull<<id[s|a],1ull<<id[s|b]});
  for(U H:shapes(N^b))p.shapes.insert(H);P.push_back(move(p));
 }}
 for(U h:shapes(N))if(pc(h)==9)for(int q=0;q<=N;q++)if(pc(q)==5){U Q=0;for(int e:E)if((e&q)==e)Q|=1ull<<id[e];if(!(h&Q))special.insert(h|Q);}
 array<int,7>pi;iota(pi.begin(),pi.end(),0);
 do{array<U,35>z;for(int i=0;i<35;i++){int e=0;for(int j=0;j<7;j++)if(E[i]>>j&1)e|=1<<pi[j];z[i]=1ull<<id[e];}perms.push_back(z);}while(next_permutation(pi.begin(),pi.end()));
 for(U m=0;m<1024;m++)sub[pc(m)].push_back(m);
}
bool allowed(U H){
 if(pc(H)!=14)return false;
 bool d4=false;int nv=0;
 for(int j=0;j<7;j++){int d=pc(H&inc[1<<j]);if(!d)continue;nv++;if(d<4||d==7||d==12||d>=14)return false;if(d==4)d4=true;if(d%2&&!sing[j].count(H&disj[1<<j]))return false;}
 if(nv<6)return false;
 if(d4&&!special.count(H))return false;
 for(auto&p:P)if(pc(H&p.both)%2){U Q=H&p.avoid;for(auto[a,b]:p.sw)if(bool(H&a)!=bool(H&b))Q|=a;if(!p.shapes.count(Q))return false;}
 bool par[128]={};vector<int>A;for(int s=1;s<=N;s++)if(pc(s)<=4&&pc(H&inc[s])%2){par[s]=true;A.push_back(s);}
 for(int I=1;I<=N;I++)if(pc(I)<=3){int t=pc(H&disj[I]);if(!t)continue;vector<int>a;for(int s=I;s;s=(s-1)&I)if(par[s])a.push_back(s);
  if(t%2==0){if(!a.empty())return false;}else{if(a.empty())return false;for(int x:a)for(int y:a)if(x!=y&&!par[x^y])return false;}}
 for(int R:A)if(H&disj[R]){int k=0;for(int s:A)if(!par[s^R])k++;if(k>16)return false;}
 return true;
}
U image(U h,const array<U,35>&p){U z=0;for(;h;h&=h-1)z|=p[low(h)];return z;}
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
int main(){init();odd();assert(tested==9111560&&reps.size()==5&&seen.size()==2985);
 even();assert(tested==9127944&&reps.size()==6&&seen.size()==3105);sort(reps.begin(),reps.end());
 assert((reps==vector<U>{16383,495581,4141990,248404624,463103745,2908840579ull}));
 for(U h:reps){int d[7]={},V=0;cout<<h<<' ';for(int i=0;i<35;i++)if(h>>i&1){int e=E[i];V|=e;for(int j=0;j<7;j++)if(e>>j&1)cout<<j,d[j]++;cout<<' ';}cout<<" degree=";for(int j=0;j<7;j++)cout<<d[j]<<',';cout<<" n="<<pc(V)<<'\n';
  for(int v=0;v<7;v++)if(d[v]==6){set<int> st;int W=0;for(int e:E)if((h>>id[e]&1)&&(e>>v&1)){st.insert(e^(1<<v));W|=e^(1<<v);}assert(pc(W)==5);bool ok=false;
   for(int a=W;a;a=(a-1)&W)if(pc(a)==2){set<int>z;int b=W^a;for(int x=a;x;x&=x-1)for(int y=b;y;y=(y-1)&b)if(pc(y)==2)z.insert((x&-x)|y);if(z==st)ok=true;}assert(ok);
  }
 }}
