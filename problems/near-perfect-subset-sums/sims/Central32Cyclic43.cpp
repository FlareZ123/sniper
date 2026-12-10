// Standalone root-free signed C9/C7/C21 compatibility census, central r=32.
#include <array>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <vector>
#include <set>
#include <cassert>
using namespace std;
using A=array<int,3>;
template<size_t d> using V=array<int,d>;
const int r=32;
// Integer signed coefficients reduced modulo 2^wordsize. With uint64_t
// this is an exact zero test since every absolute coefficient <= C(64,32)<2^61.
template<class T,size_t d> bool zero(const V<d>&n,const V<d>&b){
 T dp[r+1][d]={};dp[0][0]=1;int size=0;
 for(int i=0;i<(int)d;i++)for(int j=0;j<n[i];j++){
  ++size;
  if(j<b[i])for(int k=min(size,r);k>0;k--){for(int y=0;y<i;y++)dp[k][y]-=dp[k-1][y+d-i];for(int y=i;y<(int)d;y++)dp[k][y]-=dp[k-1][y-i];}
  else for(int k=min(size,r);k>0;k--){for(int y=0;y<i;y++)dp[k][y]+=dp[k-1][y+d-i];for(int y=i;y<(int)d;y++)dp[k][y]+=dp[k-1][y-i];}
 }
 for(auto a:dp[r])if(a)return false;return true;
}
template<size_t d> int sum(const V<d>&a){int s=0;for(int x:a)s+=x;return s;}
template<size_t d> bool canonical(const V<d>&b,const vector<int>&units){for(int u:units){V<d> z;for(size_t i=0;i<d;i++)z[(i*u)%d]=b[i];if(z<b)return false;}return true;}
template<size_t d,class Fn> void all(const V<d>&n,V<d>&x,size_t i,Fn&fn){if(i==d){fn(x);return;}for(x[i]=0;x[i]<=n[i];x[i]++)all(n,x,i+1,fn);}
int main(){
 V<9> n9={8,7,7,7,7,7,7,7,7},b9; set<A> targets;
 uint64_t raw9=0,par9=0,mod9=0,ex9=0;
 auto f9=[&](const V<9>&x){raw9++;int s=sum(x);if(s>32||!(s&1))return;
  if(((x[3]+x[6])&1)!=1||((x[1]+x[8]+x[4]+x[5])&1)||((x[1]+x[8]+x[7]+x[2])&1))return;
  if(!canonical(x,{2,4,5,7,8}))return;par9++;
  if(!zero<uint16_t>(n9,x))return;mod9++;if(!zero<uint64_t>(n9,x))return;ex9++;
  A t={x[0]+x[3]+x[6],x[1]+x[4]+x[7],x[2]+x[5]+x[8]};targets.insert(t);
  fprintf(stderr,"C9 type");for(int a:x)fprintf(stderr," %d",a);fprintf(stderr,"\n");
 };
 all(n9,b9,0,f9);fprintf(stderr,"C9 raw=%llu normalized=%llu mod65536=%llu exact=%llu targets=%zu\n",(unsigned long long)raw9,(unsigned long long)par9,(unsigned long long)mod9,(unsigned long long)ex9,targets.size());
 assert(raw9==150994944 && par9==787968 && mod9==16 && ex9==16 && targets.size()==16);
 const set<A> expected={{5,0,0},{5,3,3},{5,4,4},{5,5,5},{5,6,6},{5,9,9},{5,12,12},{11,0,0},{11,3,3},{11,6,6},{11,9,9},{11,10,10},{13,9,9},{17,0,0},{17,3,3},{17,6,6}};
 assert(targets==expected);
 V<7> n7={13,9,9,8,9,8,8},b7;vector<V<7>> cols;uint64_t raw7=0,par7=0,mod7=0;
 auto f7=[&](const V<7>&x){raw7++;int s=sum(x);if(s>32||!(s&1)||!canonical(x,{2,4}))return;par7++;
  if(!zero<uint16_t>(n7,x))return;mod7++;if(zero<uint64_t>(n7,x))cols.push_back(x);
 };
 all(n7,b7,0,f7);fprintf(stderr,"C7 raw=%llu normalized=%llu mod65536=%llu exact=%zu\n",(unsigned long long)raw7,(unsigned long long)par7,(unsigned long long)mod7,cols.size());
 assert(raw7==10206000 && par7==850710 && mod7==28 && cols.size()==28);
 V<21> n21,b21;n21.fill(3);n21[0]=7;for(int i:{3,6,12})n21[i]=2;
 int idx[7][3];for(int i=0;i<21;i++)idx[i%7][i%3]=i;
 vector<A> opt[7];A rem;uint64_t joined=0,mod21=0,ex21=0;
 auto rec=[&](auto&&self,int z)->void{
  if(z==7){if(rem!=A{0,0,0})return;joined++;if(!zero<uint16_t>(n21,b21))return;mod21++;if(!zero<uint64_t>(n21,b21))return;ex21++;for(int q:b21)printf("%d ",q);puts("");return;}
  for(auto a:opt[z]){if(a[0]>rem[0]||a[1]>rem[1]||a[2]>rem[2])continue;for(int u=0;u<3;u++){rem[u]-=a[u];b21[idx[z][u]]=a[u];}self(self,z+1);for(int u=0;u<3;u++)rem[u]+=a[u];}
 };
 for(auto b:cols)for(auto t:targets){if(sum(b)!=sum(t))continue;rem=t;
  for(int z=0;z<7;z++){opt[z].clear();for(int i=0;i<=n21[idx[z][0]];i++)for(int j=0;j<=n21[idx[z][1]];j++){int k=b[z]-i-j;if(k>=0&&k<=n21[idx[z][2]])opt[z].push_back({i,j,k});}}
  rec(rec,0);
 }
 fprintf(stderr,"C21 joined=%llu mod65536=%llu exact=%llu\n",(unsigned long long)joined,(unsigned long long)mod21,(unsigned long long)ex21);
 assert(joined==1957855 && mod21==17 && ex21==17);
}
