// Search structured E-scattered four-spaces in K/F, [K:E]=[E:F]=3.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int Q=125, Q2=Q*Q, K=Q2*Q, M=(K-1)/4;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],p5[Q],p25[Q],norm[Q];
int addE(int a,int b){int r=0,d=1;for(int i=0;i<3;i++,d*=5){r+=((a%5+b%5)%5)*d;a/=5;b/=5;}return r;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int r=0,d=1;for(int i=0;i<3;i++,d*=5)r+=((c[i]%5+5)%5)*d;return r;}
int powE(int x,int n){int r=1;while(n){if(n&1)r=mu[r][x];x=mu[x][x];n>>=1;}return r;}
int total=0,good=0,disagree=0,maxbad=0;long long badpoints=0;
int cls[4][2]{};
bool proportional(int x,int y){if(!x||!y)return true;return mu[x][iv[y]]<5;}
void check(int a,int b,int c,int d,int j){if(ad[mu[a][d]][ne[mu[b][c]]]==0)return;int nbad=0;for(int t=1;t<Q;t++)if(norm[t]==1){int A=ne[b],B=ad[mu[t][p5[d]]][ne[a]],C=mu[t][p5[c]];int v[3];int i=0;for(int x:{1,5,25})v[i++]=ad[mu[A][x]][ad[mu[B][p5[x]]][mu[C][p25[x]]]];if(proportional(v[0],v[1])&&proportional(v[0],v[2])&&proportional(v[1],v[2]))nbad++;}bool pred=true;if(!b&&!c)pred=norm[a]!=norm[d];else if(b&&c&&norm[c]==norm[ne[b]]){int alpha=mu[a][iv[b]],delta=mu[d][iv[c]];for(int s=1;s<Q;s++)if(norm[s]==1&&alpha==ad[s][ne[mu[p5[delta]][mu[s][p5[s]]]]])pred=false;}assert(pred==(nbad==0));total++;good+=pred;cls[j][0]++;cls[j][1]+=pred;if(j==3)maxbad=max(maxbad,nbad);badpoints+=nbad;}
int main(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}for(int a=0;a<Q;a++){ne[a]=mu[a][4];p5[a]=powE(a,5);p25[a]=powE(a,25);norm[a]=powE(a,31);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);}}for(int s=1;s<5;s++){check(s,0,0,1,0);for(int a=1;a<Q;a++)check(a,0,s,1,1);for(int b=1;b<Q;b++)check(s,b,0,1,2);for(int a=0;a<Q;a++)for(int d=0;d<Q;d++)check(a,1,s,d,3);}assert(total==63000&&good==59310&&maxbad<=1);cout<<"total="<<total<<" good="<<good<<" maxbad-both-offdiag="<<maxbad<<" badpoints="<<badpoints<<endl;for(int j=0;j<4;j++)cout<<"class="<<j<<" total="<<cls[j][0]<<" good="<<cls[j][1]<<endl;}
