#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
const int MAX=15;
int n, a[MAX], pc[1<<MAX], es[1<<MAX], omega[1<<MAX], alpha[1<<MAX];
int mopt[MAX+1][MAX+1][MAX+1][MAX+1];
int sizes[MAX];
void parts(int n0,int r,int i,int rem,int lo,int e){if(i==r){if(rem)return;for(int t=1;t<=n0;t++){int b=0;for(int j=0;j<r;j++)b+=min(sizes[j],t-1);for(int k=max(t,b+1);k<=n0;k++)mopt[n0][r][t][k]=min(mopt[n0][r][t][k],e);}return;}for(int x=lo;x*(r-i)<=rem;x++){sizes[i]=x;parts(n0,r,i+1,rem-x,x,e+x*(x-1)/2);}}
void precompute(){for(int n0=1;n0<=MAX;n0++)for(int r=1;r<=n0;r++){for(int t=1;t<=n0;t++)for(int k=1;k<=n0;k++)mopt[n0][r][t][k]=999;parts(n0,r,0,n0,1,0);}for(int s=0;s<(1<<MAX);s++)pc[s]=popcount((unsigned)s);}
int solvepart(int s,int r,int budget){if(!s)return 0;if(r==1)return pc[s]*(pc[s]-1)/2-es[s];if(pc[s]<=r)return 0;int bit=s&-s,rest=s^bit;int best=budget+1;for(int sub=rest;;sub=(sub-1)&rest){int c=sub|bit;int missing=pc[c]*(pc[c]-1)/2-es[c];if(missing<best){int rem=s^c;if(pc[rem]>=r-1){int val=missing+solvepart(rem,r-1,best-missing-1);if(val<best)best=val;}}if(!sub)break;}return best;}
int test(bool print){int full=(1<<n)-1;int b[MAX+1]={};es[0]=omega[0]=alpha[0]=0;for(int s=1;s<=full;s++){int v=countr_zero((unsigned)s),z=s^(1<<v);es[s]=es[z]+pc[z&a[v]];omega[s]=max(omega[z],1+omega[z&a[v]]);alpha[s]=max(alpha[z],1+alpha[z&~a[v]]);b[omega[s]]=max(b[omega[s]],pc[s]);}int r=alpha[full],e=es[full],q=e,bt=1,bk=1;int mx=0;for(int t=1;t<=omega[full];t++){mx=max(mx,b[t-1]);int k=mx+1;int m=mopt[n][r][t][k];if(m==999||m>e){cerr<<"invalid extremal n="<<n<<" r="<<r<<" t="<<t<<" k="<<k<<endl;abort();}if(e-m<q){q=e-m;bt=t;bk=k;}}if(q==0)return 0;int cost=solvepart(full,r,q);if(cost>q){if(print){cout<<"COUNTER n="<<n<<" r="<<r<<" t="<<bt<<" k="<<bk<<" e="<<e<<" q="<<q<<" cost>q edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]>>j&1)cout<<i<<"-"<<j<<" ";cout<<endl;}return 1;}return 0;}
int main(int argc,char**argv){precompute();mt19937_64 rng(25);for(n=2;n<=7;n++){int E=n*(n-1)/2;long cnt=0;for(int mask=0;mask<(1<<E);mask++){fill(a,a+MAX,0);int e=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,e++)if(mask>>e&1){a[i]|=1<<j;a[j]|=1<<i;}cnt+=test(cnt==0);}cout<<"exhaustive n="<<n<<" counterexamples="<<cnt<<endl;}for(n=8;n<=12;n++){long cnt=0;int runs=argc>1?atoi(argv[1]):10000;for(int it=0;it<runs;it++){fill(a,a+MAX,0);if(it%2==0){double p=(1+rng()%99)/100.0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(generate_canonical<double,53>(rng)<p){a[i]|=1<<j;a[j]|=1<<i;}}else{int r=2+rng()%(n-1);int g[MAX];for(int i=0;i<n;i++)g[i]=rng()%r;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[i]==g[j]){a[i]|=1<<j;a[j]|=1<<i;}int changes=1+rng()%min(10,n*(n-1)/2);for(int k=0;k<changes;k++){int i=rng()%n,j=rng()%n;if(i==j)continue;a[i]^=1<<j;a[j]^=1<<i;}}cnt+=test(cnt==0);}cout<<"random n="<<n<<" runs="<<runs<<" counterexamples="<<cnt<<endl;}}
