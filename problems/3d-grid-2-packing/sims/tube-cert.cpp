#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <initializer_list>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint64_t;
bool in(int n,initializer_list<int> S){return find(S.begin(),S.end(),n)!=S.end();}
int formula(int x,int y,int n){
 if(x==3&&y==5)return (33*n+19)/14+in(n,{1,3,7})-in(n,{16,19});
 if(x==3&&y==6)return (14*n+6)/5+in(n,{3,8});
 if(x==3&&y==8)return (70*n+18)/19+2*in(n,{1,3,7})+in(n,{4,5,6,9,10,11,12,13,14,16,17,19,20,21,23,24,26,27,29,32,35,36,38,39,42,51,54,57});
 if(x==4&&y==5)return 3*n+2-in(n,{2,3,5,6,10});
 if(x==4&&y==6)return (46*n+12)/13+2-in(n%13,{4,6})-2*(n==2)-in(n,{3,5,8,9,10,12,16,25});
 assert(false);return -1;
}
void check(int x,int y,int N,int p,int delta,int M0,int S0){
 int w=x*y;vector<Mask> conflict(w),near(w);
 for(int i=0;i<w;i++)for(int j=0;j<w;j++){
  int d=abs(i/y-j/y)+abs(i%y-j%y);if(d<=2)conflict[i]|=1ull<<j;if(d<=1)near[i]|=1ull<<j;
 }
 vector<Mask> mask,nb;vector<int> pc;
 auto gen=[&](auto&&self,Mask avail,Mask s,Mask r,int k)->void{
  if(!avail){mask.push_back(s);nb.push_back(r);pc.push_back(k);return;}
  int i=__builtin_ctzll(avail);self(self,avail^(1ull<<i),s,r,k);self(self,avail&~conflict[i],s|(1ull<<i),r|near[i],k+1);
 };gen(gen,(1ull<<w)-1,0,0,0);
 int M=mask.size();assert(M==M0&&mask[0]==0);vector<vector<int>> adj(M),rev(M);vector<int> st(M+1);
 for(int b=0;b<M;b++){for(int a=0;a<M;a++)if(!(mask[b]&nb[a]))adj[b].push_back(a);st[b+1]=st[b]+adj[b].size();}
 assert(st[M]==S0&&adj[0][0]==0);
 for(int b=0;b<M;b++)for(int c:adj[b])rev[b].push_back(st[c]+(lower_bound(adj[c].begin(),adj[c].end(),b)-adj[c].begin()));
 constexpr int INF=-1000000;vector<int> D(st[M],INF),E(st[M],INF),base;D[0]=0;
 for(int n=1;n<=N+p;n++){
  fill(E.begin(),E.end(),INF);
  for(int b=0;b<M;b++)for(int ia=0;ia<(int)adj[b].size();ia++){
   int a=adj[b][ia],v=D[st[b]+ia];if(v==INF)continue;
   for(int ic=0;ic<(int)adj[b].size();ic++){int c=adj[b][ic];if(!(mask[a]&mask[c]))E[rev[b][ic]]=max(E[rev[b][ic]],v+pc[c]);}
  }
  swap(D,E);int v=*max_element(D.begin(),D.end());assert(v==formula(x,y,n));if(n==N)base=D;
 }
 for(int i=0;i<st[M];i++)assert(D[i]==(base[i]==INF?INF:base[i]+delta));
 cout<<x<<"x"<<y<<" masks="<<M<<" states="<<st[M]<<" verified n=1.."<<N+p<<" and D_"<<N+p<<"=D_"<<N<<"+"<<delta<<endl;
}
int main(){check(3,5,25,14,33,111,2213);check(3,6,23,5,14,259,9001);check(3,8,84,19,70,1410,148801);check(4,5,20,1,3,437,20997);check(4,6,33,13,46,1303,128513);}
