#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using H=array<int,6>;using G=array<H,6>;
const int INF=100000000;
int bin(int x){return x*(x-1)/2;}
int maxrank(const H&e,int z,int r,const G&hi){int h=13-e[z],u=13;for(int b=0;b<6;b++)u+=hi[b][z]>0;if(z==0)u=min(u,e[0]>=6?5:e[0]==5?7:9);else if(h>=10)u=min(u,9);if(r>0){int k=r+1,den=bin(k),s=0;for(int j=0;j<6;j++)if(j!=z)s+=bin(max(0,k-e[j]));u=min(u,9-(s+den-1)/den);}return u;}
vector<int> one(const H&e,const G&lo,const G&hi,int z,int t){
 int pen[13][20];int upper[13],lower[13],maxmass=0,minmass=0;for(int r=0;r<13;r++){
  vector<int>w;int base=0;auto add=[&](int a,int b){base+=a;w.push_back(b-a);};
  for(int b=0;b<6;b++)if(hi[b][z]>0)add(max(0,2*(lo[b][z]-r)),max(0,2*(r-hi[b][z])));
  int d=2*(r-2);add(max(0,-d),max(0,d));for(int s=0;s<13;s++)if(r!=s){int v=r+s-7;add(max(0,-v),max(0,v));}
  sort(w.begin(),w.end());pen[r][0]=base;for(int j=1;j<20;j++)pen[r][j]=j>(int)w.size()?INF:pen[r][j-1]+w[j-1];upper[r]=min(maxrank(e,z,r,hi),(int)w.size());lower[r]=(r<13-e[z]);maxmass+=upper[r];minmass+=lower[r];
 }
 int stride=maxmass+1;vector<int>dp(20*stride,INF),ndp(20*stride,INF);dp[19*stride]=0;int ml=0,mh=0;
 for(int r=0;r<13;r++){
  fill(ndp.begin(),ndp.end(),INF);for(int m=ml;m<=mh;m++){int best=INF;for(int x=19;x>=0;x--){best=min(best,dp[x*stride+m]);if(best==INF||x<lower[r]||x>upper[r])continue;ndp[x*stride+m+x]=min(ndp[x*stride+m+x],best+pen[r][x]+t*r*x);}}dp.swap(ndp);ml+=lower[r];mh+=upper[r];
 }
 vector<int> out(stride,INF);int mlo=0;for(int b=0;b<6;b++)mlo+=lo[b][z];for(int m=max(ml,mlo);m<=mh;m++)for(int x=0;x<20;x++)out[m]=min(out[m],dp[x*stride+m]);return out;
}
int rank_bound(const H&e,const G&lo,const G&hi,int t){vector<int>d(248,INF),q(248,INF);d[0]=0;for(int z=0;z<6;z++){auto f=one(e,lo,hi,z,t);fill(q.begin(),q.end(),INF);for(int m=0;m<248;m++)if(d[m]!=INF)for(int k=0;k<(int)f.size()&&m+k<248;k++)if(f[k]!=INF)q[m+k]=min(q[m+k],d[m]+f[k]);d.swap(q);}return d[247];}
int main(int argc,char**argv){int first=argc>1?atoi(argv[1]):13,last=argc>2?atoi(argv[2]):26;for(int E=first;E<=last;E++){int cases=0,ex=0,known=0;int maxdiff=-INF;for(int a=0;a<=9;a++)for(int b=a;b<=9;b++)for(int c=b;c<=9;c++)for(int d=c;d<=9;d++)for(int f=d;f<=9;f++){
 int e0=E-a-b-c-d-f;if(e0<0||e0>9)continue;H e={e0,a,b,c,d,f},h;int M=0,cap=e0>=6?347:350;for(int z=0;z<6;z++){h[z]=13-e[z];M+=bin(h[z])+max(0,e[z]-5);}if(M>cap)continue;cases++;if((h[0]>=8&&h[5]>=9)||(h[0]>=10&&h[5]==8&&h[4]>=9)){known++;continue;}
 G lo{},hi{};for(int b=0;b<6;b++)for(int z=0;z<6;z++){if(b==z)lo[b][z]=hi[b][z]=h[z];else hi[b][z]=min(3,e[b]);}
 int best=-INF,bestt=0;for(int t:{0,-2,-1,1,2,4,8}){int v=rank_bound(e,lo,hi,t),diff=v-(2*(352-M)+t*702);if(diff>best){best=diff;bestt=t;}if(best>0)break;}maxdiff=max(maxdiff,best);if(best>0){ex++;cout<<E;for(int x:e)cout<<' '<<x;cout<<" M="<<M<<" excluded="<<best<<" t="<<bestt<<endl;}
 }cout<<"TOTAL E="<<E<<" profiles="<<cases<<" known="<<known<<" rank_excluded="<<ex<<" maxdiff="<<maxdiff<<endl;}}
