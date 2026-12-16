#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <vector>
using namespace std;using U=uint64_t;
int get(U x,int i){return (x>>(2*i))&3;}
U low(int k){return k==32?~U(0):(U(1)<<(2*k))-1;}
bool sfappend(U w,int n){for(int d=1;2*d<=n;d++){U mask=low(d);if(((w>>(2*(n-2*d)))&mask)==((w>>(2*(n-d)))&mask))return false;}return true;}
bool blocked(U w,int n,int b,int c){
 if((b>0&&get(w,b-1)==c)||(b<n&&get(w,b)==c))return true;
 U u=(w&low(b))|(U(c)<<(2*b))|((w&~low(b))<<2);
 for(int d=2;2*d<=n+1;d++){U mask=low(d);for(int a=max(0,b-2*d+1);a<=min(b,n+1-2*d);a++)if(((u>>(2*a))&mask)==((u>>(2*(a+d)))&mask))return true;}return false;
}
long long nodes=0,sat=0;int bestnum=1,bestden=1,target;U bestword=0;int bestc=0;bool rare=false;
void check(U w,int n,const array<int,4>&counts,int used){
 nodes++;for(int c=0;c<used;c++){
  if(counts[c]*bestden>bestnum*n)continue;
  if(!blocked(w,n,0,c)||!blocked(w,n,n,c))continue;
  bool ok=true;for(int b=1;b<n;b++)if(!blocked(w,n,b,c)){ok=false;break;}if(!ok)continue;
  sat++;if(counts[c]*bestden<bestnum*n){bestnum=counts[c];bestden=n;bestword=w;bestc=c;
   cerr<<"record "<<bestnum<<"/"<<bestden<<" c="<<c<<" w=";for(int i=0;i<n;i++)cerr<<get(w,i);cerr<<endl;}
  if(4*counts[c]<=n){rare=true;return;}
 }
}
void dfs(U w,int n,int used,array<int,4>&counts){
 if(rare)return;if(n==target){check(w,n,counts,used);return;}
 for(int c=0;c<min(used+1,4);c++){U u=w|(U(c)<<(2*n));if(!sfappend(u,n+1))continue;counts[c]++;dfs(u,n+1,max(used,c+1),counts);counts[c]--;}
}
int main(int argc,char**argv){
 int maxn=argc>1?atoi(argv[1]):20;assert(0<=maxn&&maxn<=31);
 array<int,4> count{};for(target=1;target<=maxn;target++){nodes=sat=0;dfs(0,0,0,count);
  cout<<target<<" "<<nodes<<" "<<sat<<" best="<<bestnum<<"/"<<bestden<<" rare="<<rare<<endl;if(rare)return 1;}
}
