#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;
const long long S=1000000, SS=S*S, den=95851112, rn=13127871, ln=13806045, cn=317829, cd=333976;
int pc(unsigned a){return __builtin_popcount(a);}
// Check both target upper lines: val = U - q^2/(D+t), U in units SS.
bool cert(long long U, int q,int k,int dsum){
 // U/SS - q*q/dsum < (rn*q+ln*(k-2))/den and cn/cd+(q+k-9)/8
 I a=I(U)*dsum-I(q*q)*SS;
 return a*den < I(rn*q+ln*(k-2))*SS*dsum && a*cd*8 < I(8*cn+cd*(q+k-9))*SS*dsum;
}
bool con(const array<unsigned,9>&g,int q,int skipu=-1,int skipv=-1){
 unsigned seen=1,queue=1;
 while(queue){int i=__builtin_ctz(queue);queue&=queue-1;unsigned a=g[i];if(i==skipu)a&=~(1u<<skipv);if(i==skipv)a&=~(1u<<skipu);a&=~seen;seen|=a;queue|=a;}
 return seen==((1u<<q)-1);
}
bool bridgeless(const array<unsigned,9>&g,int q){
 if(!con(g,q))return false;
 for(int i=0;i<q;i++)for(unsigned a=g[i] & ~((1u<<(i+1))-1);a;a&=a-1){int j=__builtin_ctz(a);if(!con(g,q,i,j))return false;}
 return true;
}
// Fraction-free Gauss-Jordan (positive principal pivots), exact adjugate.
long long exact_upper(const array<unsigned,9>&g,const array<int,9>&p,int q){
 long long A[8][16]{};int n=q-1;
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){A[i][j]=(i==j?p[i+1]:-int((g[i+1]>>(j+1))&1));A[i][j+n]=(i==j);}
 long long prev=1;
 for(int k=0;k<n;k++){
  long long pivot=A[k][k];assert(pivot>0);
  for(int i=0;i<n;i++)if(i!=k){long long aik=A[i][k];for(int j=0;j<2*n;j++)if(j!=k){I num=I(pivot)*A[i][j]-I(aik)*A[k][j];assert(num%prev==0);I v=num/prev;assert(v>=-((I)1<<62)&&v<((I)1<<62));A[i][j]=(long long)v;}A[i][k]=0;}
  prev=pivot;
 }
 long long det=prev;assert(det>0&&det<=4782969);for(int i=0;i<n;i++){assert(A[i][i]==det);for(int j=0;j<n;j++)assert(A[i][j+n]>=0&&A[i][j+n]<=8*det);}
 // Verify actual inverse certificate by integer multiplication, independently of elimination.
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){long long x=p[i+1]*A[i][j+n];for(int k=0;k<n;k++)if((g[i+1]>>(k+1))&1)x-=A[k][j+n];assert(x==(i==j?det:0));}
 auto G=[&](int i,int j){return (i==0||j==0)?0LL:A[i-1][j-1+n];};
 long long sum=0,mn=SS;
 for(int i=0;i<q;i++){
  vector<pair<long long,long long>> caps;
  for(unsigned a=g[i];a;a&=a-1){int j=__builtin_ctz(a);long long r=G(i,i)+G(j,j)-2*G(i,j);assert(r>0&&r<det);auto ceilcap=[&](int factor){long long de=7*r+factor*(det-r);return (S*7*r+de-1)/de;};caps.push_back({ceilcap(5),ceilcap(6)});}
  sort(caps.begin(),caps.end(),greater<>());long long a=S,b=S,dot=0;
  for(auto [x,y]:caps){x=min(x,a);y=min(y,b);dot+=x*y;a-=x;b-=y;}assert(a==0&&b==0);sum+=dot;mn=min(mn,dot);
 }
 return SS+sum-mn;
}
int main(int argc,char**argv){
 const int q=9;string root=argc>1?argv[1]:"./";ifstream in(root+"g8.txt");ofstream out(root+"residual9.txt");assert(in&&out);array<unsigned,9>h,g;long long all=0,low=0,conn=0,tail=0,res=0;int b=0;
 while(in>>h[0]){for(int i=1;i<8;i++)in>>h[i];b++;
  int minp=8;for(int i=0;i<8;i++)minp=min(minp,pc(h[i]));
  for(unsigned mask=0;mask<256;mask++){
   int p=pc(mask);if(p>minp+1)continue;bool ok=true;
   for(int i=0;i<8;i++)if(pc(h[i])+((mask>>i)&1)<p){ok=false;break;}
   if(!ok)continue;all++;
   array<int,9>ds{};array<int,9>ps{};int dsum=0,k0=0;
   for(int i=0;i<8;i++){g[i]=511u ^ (1u<<i) ^ (h[i]|(((mask>>i)&1)<<8));}
   g[8]=255u^mask;
   for(int i=0;i<q;i++){ps[i]=pc(g[i]);ds[i]=max(7,ps[i]);k0+=ds[i]-ps[i];dsum+=ds[i];}
   if(*min_element(ps.begin(),ps.end())<2){low++;continue;}
   int t=max(0,1-k0),k=k0+t;
   if(cert(q*SS,q,k,dsum+t)){tail++;continue;}
   if(!bridgeless(g,q)){conn++;continue;}
   long long U=exact_upper(g,ps,q);
   if(cert(U,q,k,dsum+t)){tail++;continue;}
   for(int i=0;i<q;i++)out<<g[i]<<' ';out<<U<<'\n';res++;
  }
 }
 assert(b==12346&&all==605107&&low==190677&&conn==1817&&tail==375512&&res==37101);cerr<<"base="<<b<<" all="<<all<<" low="<<low<<" nonbridgeless="<<conn<<" filtered="<<tail<<" residual="<<res<<"\n";
}
