// Recursive private-column certificate on residual unsigned support profiles.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cassert>
using namespace std;using I=long long;
I C[64][64]{},E[64]{};int pc[32],pw3[6]={1,3,9,27,81,243};int mult[32]{};vector<int>masks;
I Pbar(int h){int d=h-2;I den=1LL<<(h-1);return (I(max(69*h+31*d*d,70*h+30*d*d))*10000+den-1)/den;}
I evaluate(){I dp[32]{};for(int T=1;T<32;T++){int r=pc[T],n=0,a[5]{},P=0;for(int M=1;M<32;M++)if(mult[M]){int k=M&T;if(k){n+=mult[M];if(pc[k]==1)a[__builtin_ctz((unsigned)k)]+=mult[M];}}for(int j=0;j<5;j++)if(a[j])P|=1<<j;assert(n>=r+1||r==5);if(r==1){dp[T]=Pbar(n);continue;}I best=r<=3?1000000LL*r:r==4?(n>=23?4000000:E[n]):(1LL<<60);assert(best>0);
 // A disjoint decomposition of the basis rows is an exact entropy-loss sum.
 for(int Q=(T-1)&T;Q;Q=(Q-1)&T){int U=T^Q;bool disjoint=true;for(int M=1;M<32;M++)if(mult[M]&&(M&Q)&&(M&U)){disjoint=false;break;}if(disjoint)best=min(best,dp[Q]+dp[U]);}
 if(n<5){dp[T]=best;continue;}
 if(P){int h[32];fill(h,h+32,1000);for(int K=T;K;K=(K-1)&T){int J=K&P;if(!J)continue;int z=0;for(int M=1;M<32;M++)if(mult[M]){int k=M&K;if(pc[k]==1||((k&~P)==0&&(pc[k]&1)))z+=mult[M];}h[J]=min(h[J],z);}I v[32]{};for(int J=P;J;J=(J-1)&P){assert(h[J]<=n&&C[n][max(2,h[J])]);v[J]=I(pw3[r-pc[P]])*(1LL<<(pc[J]-1))*C[n][max(2,h[J])];}for(int Q=P;Q;Q=(Q-1)&P){I z=dp[T^Q];for(int J=P;J;J=(J-1)&P)if(J&Q)z+=v[J];best=min(best,z);}}
 dp[T]=best;}
 return dp[31];}
int main(int argc,char**argv){assert(argc==4);int N=atoi(argv[1]);ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);for(int i=0;i<32;i++)pc[i]=__builtin_popcount((unsigned)i);for(int i=1;i<32;i++)if(pc[i]>=2)masks.push_back(i);sort(masks.begin(),masks.end(),[](int a,int b){return pc[a]!=pc[b]?pc[a]>pc[b]:a<b;});I sp[]={13852666,12178872,10560625,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541};for(n=5;n<=52;n++){if(n<=8)E[n]=4000000;else if(n<=13)E[n]=1000000LL*n;else if(n<=25)E[n]=max({4000000LL,sp[n-14],3000000LL+(n<=21?28:19)*C[n][8]});else E[n]=max(4000000LL,3000000LL+19*C[n][(n+6)/4]);}ifstream in(argv[2]);ofstream out(argv[3]);assert(in&&out);I total=0,invalid=0,fail=0,maxbound=0;while(in>>n){assert(n==N);fill(mult,mult+32,0);for(int j=0;j<5;j++)in>>mult[1<<j];for(int M:masks)in>>mult[M];I old;in>>old;assert(in);total++;
 // A subset of basis rows must have at least rank+1 active columns for a positive kernel.
 bool ok=true;for(int T=1;T<32;T++){int m=0;for(int M=1;M<32;M++)if(M&T)m+=mult[M];if(m<=pc[T]){ok=false;break;}}if(!ok){invalid++;continue;}
 I z=evaluate();maxbound=max(maxbound,z);if(z>1000000LL*N){fail++;out<<n;for(int j=0;j<5;j++)out<<' '<<mult[1<<j];for(int M:masks)out<<' '<<mult[M];out<<' '<<z<<'\n';}}
 cout<<"N "<<N<<" total "<<total<<" impossible "<<invalid<<" residual "<<fail<<" maxbound "<<maxbound<<endl;
}
