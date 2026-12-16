#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using Mask=uint64_t;
int formula(int a,int c,int b){
 if(c==6){assert(a==3);return (18*b+6)/7+((b==1||b==5||b==11||b==15||b==19)?1:0)+((b==3||b==7)?2:0);}
 assert(c==7);return a*b+(a==3?(b==1||b==2||b==3||b==4||b==6||b==7||b==9):a==4?(b==1?2:b==3?1:0):(b==1?2:b==2?1:0));
}
void check(int a,int c,int N,int p,int gain,int expectM,int expectS){
 int w=a*c;vector<Mask> conflict(w),near(w);
 for(int i=0;i<w;i++)for(int j=0;j<w;j++){
  int dy=abs(i%c-j%c);int d=abs(i/c-j/c)+min(dy,c-dy);if(d<=2)conflict[i]|=1ull<<j;if(d<=1)near[i]|=1ull<<j;
 }
 vector<Mask> mask,nb;vector<int> pc;
 auto gen=[&](auto&&self,Mask avail,Mask s,Mask r,int k)->void{
  if(!avail){mask.push_back(s);nb.push_back(r);pc.push_back(k);return;}
  int i=__builtin_ctzll(avail);self(self,avail^(1ull<<i),s,r,k);self(self,avail&~conflict[i],s|(1ull<<i),r|near[i],k+1);
 };gen(gen,(1ull<<w)-1,0,0,0);
 int M=mask.size();assert(M==expectM);vector<vector<int>> adj(M),rev(M);vector<int> st(M+1);
 for(int b=0;b<M;b++){for(int x=0;x<M;x++)if(!(mask[b]&nb[x]))adj[b].push_back(x);st[b+1]=st[b]+adj[b].size();}
 assert(st[M]==expectS);
 for(int b=0;b<M;b++)for(int z:adj[b]){auto it=lower_bound(adj[z].begin(),adj[z].end(),b);assert(it!=adj[z].end()&&*it==b);rev[b].push_back(st[z]+(it-adj[z].begin()));}
 constexpr int INF=-1000000;vector<int>D(st[M],INF),E(st[M],INF),saved;D[0]=0;assert(mask[0]==0&&adj[0][0]==0);
 vector<int> ids(adj[0].size());
 for(int n=1;n<=N+p;n++){
  fill(E.begin(),E.end(),INF);
  for(int b=0;b<M;b++){
   int m=adj[b].size();iota(ids.begin(),ids.begin()+m,0);
   sort(ids.begin(),ids.begin()+m,[&](int x,int y){return D[st[b]+x]>D[st[b]+y];});
   if(D[st[b]+ids[0]]==INF)continue;
   for(int iz=0;iz<m;iz++){
    int z=adj[b][iz];
    for(int j=0;j<m;j++){
     int ix=ids[j],v=D[st[b]+ix];if(v==INF)break;
     if(!(mask[adj[b][ix]]&mask[z])){E[rev[b][iz]]=v+pc[z];break;}
    }
   }
  }
  swap(D,E);assert(*max_element(D.begin(),D.end())==formula(a,c,n));
  if(n==N)saved=D;
 }
 for(int i=0;i<st[M];i++)assert(D[i]==(saved[i]==INF?INF:saved[i]+gain));
 cout<<a<<" x C"<<c<<": "<<M<<" masks, "<<st[M]<<" states, full-vector shift "<<N<<" -> "<<N+p<<" (+"<<gain<<") verified\n";
}
int main(){check(3,6,25,7,18,160,4465);check(3,7,14,1,3,379,18397);check(4,7,15,1,4,2129,326453);check(5,7,11,1,5,11523,5703895);}
