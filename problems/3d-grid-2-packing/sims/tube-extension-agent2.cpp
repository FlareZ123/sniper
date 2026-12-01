// Exact all-length certificate for six further 3-D grid tube sections.
// Build: g++ -std=c++17 -O3 tube-extension-agent2.cpp -o tube-extension
// Run with assertions enabled (do not use -DNDEBUG): ./tube-extension
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct Case{int x,y,N,P,delta,M,S;};
int formula(int x,int y,int n){
 if(x==3&&y==9)return 41*n/10+2+(n==3||n==8);
 if(x==3&&y==10)return (9*n+1)/2+1+(n%8==4)+(n==3?2:(n==1||n==6||n==7||n==8||n==9||n==10||n==14||n==16||n==18));
 if(x==4&&y==7)return 33*n/8+3+(n%8==7)-(n==1||n==2||n==3||n==4||n==7||n==15||n==16)+(n==9||n==20);
 if(x==5&&y==6)return (9*n+1)/2+2*(n==1||n==6)+(n==2||n==3||n==4||n==5||n==8||n==10);
 if(x==3&&y==11)return 5*n+1+(n%3==2)+3*(n==3)+2*(n==1||n==7)+(n==4||n==6||n==9||n==12||n==13);
 if(x==4&&y==8)return 14*n/3+2+2*(n==1||n==7)+(n==4||n==5||n==8||n==9||n==10||n==13||n==14);
 assert(false);return -1;
}
void check(Case a0){
 auto [x,y,N,P,delta,M0,S0]=a0;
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
 for(int b=0;b<M;b++)for(int c:adj[b]){
  auto it=lower_bound(adj[c].begin(),adj[c].end(),b);assert(it!=adj[c].end()&&*it==b);
  rev[b].push_back(st[c]+(it-adj[c].begin()));
 }
 constexpr int INF=-1000000;vector<int> D(st[M],INF),E(st[M],INF),base;D[0]=0;
 vector<int> ids(adj[0].size());
 for(int n=1;n<=N+P;n++){
  fill(E.begin(),E.end(),INF);
  for(int b=0;b<M;b++){
   int m=adj[b].size();iota(ids.begin(),ids.begin()+m,0);
   sort(ids.begin(),ids.begin()+m,[&](int a,int c){return D[st[b]+a]>D[st[b]+c];});
   if(D[st[b]+ids[0]]==INF)continue;
   for(int ic=0;ic<m;ic++){
    int c=adj[b][ic];
    for(int j=0;j<m;j++){
     int ia=ids[j],v=D[st[b]+ia];if(v==INF)break;
     if(!(mask[adj[b][ia]]&mask[c])){E[rev[b][ic]]=v+pc[c];break;}
    }
   }
  }
  swap(D,E);int v=*max_element(D.begin(),D.end());
  assert(v==formula(x,y,n));
  if(n==N)base=D;
 }
 for(int i=0;i<st[M];i++)assert(D[i]==(base[i]==INF?INF:base[i]+delta));
 cout<<x<<"x"<<y<<" masks="<<M<<" states="<<st[M]<<" verified n=1.."<<N+P<<" D_"<<N+P<<"=D_"<<N<<"+"<<delta<<endl;
}
int main(){
 check({3,9,31,10,41,3289,605081});
 check({3,10,49,8,36,7672,2460361});
 check({3,11,28,3,15,17894,10004381});
 check({4,7,34,8,33,3883,788825});
 check({4,8,42,3,14,11592,4836297});
 check({5,6,26,2,9,6269,1773057});
}
