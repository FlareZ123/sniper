// Independent direct low-rank projection enumeration from antipodal signatures.
// Does not use the cubic Lehman orbit catalogue.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;
using A=array<int,8>;
int pop(int x){return __builtin_popcount((unsigned)x);}
A trans(A a){A b{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(a[i]>>j&1)b[j]|=1<<i;return b;}
A relabel(A M,A p){A a{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(M[i]>>j&1)a[p[i]]|=1<<p[j];return a;}
A canon(A M){A p{0,1,2,3,4,5,6,7},best;best.fill(256);do{best=min(best,relabel(M,p));}while(next_permutation(p.begin(),p.end()));return best;}
bool partner(A V){A B{};for(int i=0;i<8;i++){assert(pop(V[i])==4&&!(V[i]>>i&1));B[i]=255^V[i]^(1<<i);}B=trans(B);int repeat=0,count=0;for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)for(int c=b+1;c<8;c++)if((B[a]|B[b]|B[c])==255){int r=(B[a]&B[b])|(B[a]&B[c])|(B[b]&B[c]);assert(pop(r)==1);repeat|=r;count++;}if(repeat==255)assert(count==8);return repeat==255;}
int rank8(A L){const int p=10007;int M[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++)M[i][j]=(L[i]>>j&1)?1:p-1;int r=0;for(int j=0;j<8;j++){int i=r;while(i<8&&!M[i][j])i++;if(i==8)continue;for(int k=0;k<8;k++)swap(M[i][k],M[r][k]);for(int i=r+1;i<8;i++)if(M[i][j]){int x=M[i][j],y=M[r][j];for(int k=j;k<8;k++)M[i][k]=((y*M[i][k]-x*M[r][k])%p+p)%p;}r++;}return r;}
int main(){set<A>S;map<int,int>cnt;for(int r:{2,3}){
 A group=r==2?A{0,0,0,0,1,1,1,1}:A{0,0,0,0,1,1,2,2};A sign=r==2?A{1,1,-1,-1,1,1,-1,-1}:A{1,1,-1,-1,1,-1,1,-1};
 A col{};array<int,3>sums{};int regular=0,admit=0;set<A> local;
 auto dfs=[&](auto&&self,int j)->void{
  if(j==8){for(int g=0;g<r;g++)if(sums[g]!=4)return;regular++;A V=trans(col);if(!partner(V))return;admit++;int rr=rank8(V);assert(rr>=2&&rr<=r);cnt[rr]++;A x=canon(V),y=canon(trans(V));local.insert(x);local.insert(y);S.insert(x);S.insert(y);return;}
  for(int m=0;m<(1<<r);m++){
   if(bool(m>>group[j]&1)==(sign[j]>0))continue; // diagonal sign must be negative
   bool ok=true;for(int g=0;g<r;g++){sums[g]+=m>>g&1;if(sums[g]>4||sums[g]+7-j<4)ok=false;}
   if(ok){int a=0;for(int i=0;i<8;i++)if(bool(m>>group[i]&1)==(sign[i]>0))a|=1<<i;assert(pop(a)==4&&!(a>>j&1));col[j]=a;self(self,j+1);}
   for(int g=0;g<r;g++)sums[g]-=m>>g&1;
  }
 };dfs(dfs,0);cout<<"orientation classes "<<r<<" regular "<<regular<<" partner-admitting "<<admit<<" canonical with transpose "<<local.size()<<"\n";
 }
 cout<<"union "<<S.size()<<"\n";for(A a:S){cout<<rank8(a)<<": ";for(int x:a)cout<<x<<" ";cout<<"\n";}
}
