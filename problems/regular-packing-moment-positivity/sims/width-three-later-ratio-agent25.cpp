// Exact all-index log-convexity certificates for width-three shifted grids.
// Build g++ -O3 -std=c++17 width-three-later-ratio-agent25.cpp -o late
#include <boost/multiprecision/cpp_int.hpp>
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <tuple>
#include <map>
#include <cassert>
using namespace std; using Z=boost::multiprecision::cpp_int;using Param=array<int,5>;using V=vector<Z>;using Mat=vector<V>;
Z choose(int n,int k){if(k<0||k>n)return 0;k=min(k,n-k);Z x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
vector<Mat> prof(Param z,int n){auto[h1,v1,h2,v2,h3]=z;int c1=v1+1+h2,c2=v2+1+h3,D=c1+c2;vector<Mat> out;Mat P(1,V(1,1));out.push_back(P);for(int k=1;k<=n;k++){int N=(k-1)*D,M=k*D;Mat G(N+c1+1),Q(k*c2+1,V(M+1));for(int a=0;a<=N+c1;a++)G[a].resize(a+1);
 for(int b=0;b<(int)P.size();b++){V row=move(P[b]);int L=N-b;for(int j=0;j<=h1;j++)for(int a=L-1;a>=0;a--)row[a]+=row[a+1];for(int a=0;a<=L;a++)if(row[a]!=0)G[a+b+c1][a+c1]=move(row[a])*choose(a+v1,v1);}
 for(int s=0;s<(int)G.size();s++){auto& row=G[s];for(int j=0;j<=h2;j++)for(int a=1;a<=s;a++)row[a]+=row[a-1];for(int a=0;a<=s;a++)if(row[a]!=0)Q[s-a+c2][a]=move(row[a])*choose(s-a+v2,v2);}
 P=move(Q);out.push_back(P);
 }return out;}
Z sum(const Mat&P){Z t=0;for(auto&r:P)for(auto&x:r)t+=x;return t;}
// Reverse profile stored P[u][v] (u original first gap, v second).
Mat eval(const Mat&P,int amin,int bmin,int N){int U=P.size()-1,VV=P[0].size()-1;Mat X(N+2,V(U+1)),Y(N+2,V(VV+1));for(int i=0;i<N+2;i++){X[i][0]=Y[i][0]=1;for(int u=1;u<=U;u++)X[i][u]=X[i][u-1]*(amin+i+u)/u;for(int v=1;v<=VV;v++)Y[i][v]=Y[i][v-1]*(bmin+i+v)/v;}
 Mat T(N+2,V(VV+1));for(int a=0;a<N+2;a++)for(int u=0;u<=U;u++)for(int v=0;v<=VV;v++)if(P[u][v]!=0)T[a][v]+=P[u][v]*X[a][u];
 Mat F(N+2,V(N+2));for(int a=0;a<N+2;a++)for(int b=0;b<=N+1-a+1 && b<N+2;b++)for(int v=0;v<=VV;v++)if(T[a][v]!=0)F[a][b]+=T[a][v]*Y[b][v];return F;}
bool criterion(Param z,int n,bool checkbase=true){auto[h1,v1,h2,v2,h3]=z;int c1=v1+1+h2,c2=v2+1+h3,H=h1+v1+h2+v2+2,N=(2*n+1)*H;reverse(z.begin(),z.end());auto P=prof(z,n+1);Mat F=eval(P[n],c1,c2,N),G=eval(P[n+1],c1,c2,N);Mat D(N+1);for(int i=0;i<=N;i++){D[i].resize(N+1-i);for(int j=0;j<=N-i;j++)D[i][j]=G[i][j+1]*F[i+1][j]-G[i+1][j]*F[i][j+1];}
 // Newton coefficients, iterated forward differences.
 for(int i=0;i<N;i++)for(int a=N;a>i;a--)for(int b=0;b<=N-a;b++)D[a][b]-=D[a-1][b];
 for(int a=0;a<=N;a++)for(int i=0;i<N-a;i++)for(int b=N-a;b>i;b--)D[a][b]-=D[a][b-1];
 for(auto&r:D)for(auto&x:r)if(x<0)return false;
 if(checkbase){auto P2=prof(z,n+2);V A;for(auto&x:P2)A.push_back(sum(x));for(int k=2;k<=n+1;k++)if(A[k]*A[k]>=A[k-1]*A[k+1]){cerr<<"BASE FAIL n="<<n<<" k="<<k<<"\n";return false;}}
 return true;}
int main(int argc,char**argv){if(argc==7){Param z;for(int i=0;i<5;i++)z[i]=atoi(argv[i+1]);cout<<criterion(z,atoi(argv[6]))<<"\n";return 0;}if(argc!=3)return 1;int M=atoi(argv[1]),maxn=atoi(argv[2]);vector<int> counts(maxn+2);int k=0;for(int h1=0;h1<M;h1++)for(int v1=0;v1<M;v1++)for(int h2=0;h2<M;h2++)for(int v2=0;v2<M;v2++)for(int h3=0;h3<M;h3++){Param z={h1,v1,h2,v2,h3},r=z;reverse(r.begin(),r.end());if(z>r)continue;int n;for(n=1;n<=maxn;n++)if(criterion(z,n)||(z!=r&&criterion(r,n)))break;counts[n]++;if(n>maxn){cout<<"FAIL ";for(int x:z)cout<<x<<" ";cout<<"\n";}if(++k%100==0){cerr<<k<<":";for(int j=1;j<=maxn+1;j++)cerr<<" "<<counts[j];cerr<<"\n";}}cout<<k<<":";for(int j=1;j<=maxn+1;j++)cout<<" "<<counts[j];cout<<"\n";return counts[maxn+1]>0?2:0;}
