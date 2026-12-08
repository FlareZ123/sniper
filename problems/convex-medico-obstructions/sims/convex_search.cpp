#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int a,b,n,rows[12],cols[12],d[12][12]; U N[12],interval[12][12];
long long tested, rooted, nonmedian; bool found;
inline int pop(U x){return __builtin_popcount(x);} inline int low(U x){return __builtin_ctz(x);}
bool convex(U S){for(U p=S;p;p&=p-1)for(U q=p&(p-1);q;q&=q-1)if(interval[low(p)][low(q)]&~S)return false;return true;}
bool convexQminus(){
 for(int v=0;v<n;v++)for(U p=N[v];p;p&=p-1)for(U q=p&(p-1);q;q&=q-1)for(U r=q&(q-1);r;r&=r-1){
  int x=low(p),y=low(q),z=low(r); U xy=(N[x]&N[y])&~(1u<<v),xz=(N[x]&N[z])&~(1u<<v),yz=(N[y]&N[z])&~(1u<<v);
  if(!xy||!xz||!yz||xy==xz||xy==yz||xz==yz)continue;
  if((N[x]&yz)||(N[y]&xz)||(N[z]&xy))continue;
  U S=(1u<<v)|(1u<<x)|(1u<<y)|(1u<<z)|xy|xz|yz;
  if(convex(S))return true;
 }
 return false;
}
void check(){
 // Canonical column order: the row-sort alone is enough for completeness,
 // so do not simultaneously require sorted columns (could omit orbits).
 for(int i=0;i<a;i++)N[i]=U(rows[i])<<a;
 for(int j=0;j<b;j++){N[a+j]=cols[j];if(!cols[j])return;}
 U seen=1,front=1;while(front){U next=0;for(U f=front;f;f&=f-1)next|=N[low(f)];front=next&~seen;seen|=front;}
 if(pop(seen)!=n)return;
 ++tested;
 for(int i=0;i<n;i++){
  fill(d[i],d[i]+n,-1); U reach=1u<<i,f=reach;d[i][i]=0;int k=0;
  while(f){U next=0;for(U t=f;t;t&=t-1)next|=N[low(t)];f=next&~reach;reach|=f;++k;for(U t=f;t;t&=t-1)d[i][low(t)]=k;}
 }
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){U S=0;for(int z=0;z<n;z++)if(d[i][z]+d[z][j]==d[i][j])S|=1u<<z;interval[i][j]=S;}
 int m=0;for(int r=0;r<n;r++){bool good=true;for(int i=0;i<n&&good;i++)for(int j=i+1;j<n;j++)if(pop(interval[r][i]&interval[r][j]&interval[i][j])!=1){good=false;break;}m+=good;}
 if(!m)return;++rooted;if(m==n)return;++nonmedian;
 if(!convexQminus()) {cout<<"COUNTEREXAMPLE "<<a<<","<<b<<" medicos="<<m<<" rows=";for(int i=0;i<a;i++)cout<<rows[i]<<",";cout<<endl;found=true;}
}
void rec(int i,int last){
 if(found)return;if(i==a){check();return;}
 for(int mask=last;mask<(1<<b);mask++){
  bool good=true;for(int j=0;j<i;j++)if(pop(mask&rows[j])>2){good=false;break;}if(!good)continue;
  for(U p=mask;p&&good;p&=p-1)for(U q=p&(p-1);q;q&=q-1)if(pop(cols[low(p)]&cols[low(q)])>=2){good=false;break;}
  if(!good)continue;rows[i]=mask;for(U p=mask;p;p&=p-1)cols[low(p)]|=1<<i;
  rec(i+1,mask);for(U p=mask;p;p&=p-1)cols[low(p)]&=~(1<<i);if(found)return;
 }
}
int main(){for(a=2;a<=6;a++)for(b=a;b<=6;b++){
 n=a+b;tested=rooted=nonmedian=0;rec(0,1);cout<<a<<","<<b<<" connected sorted-row="<<tested<<" rooted="<<rooted<<" nonmedian="<<nonmedian<<endl;if(found)return 0;
}}
