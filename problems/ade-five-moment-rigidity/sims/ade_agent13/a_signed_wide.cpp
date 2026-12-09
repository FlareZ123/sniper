// Independent signed A-only moment relation enumeration.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;using I=__int128_t;using U=uint64_t;using V=array<I,13>;
const int NMAX=701,JMAX=12;
int N,J;I B[NMAX][13],M[NMAX][13][NMAX];
struct Form{int a,b;};vector<Form> forms;vector<vector<vector<I>>> F,coef;
struct Counter{U nodes=0,bin=0,bern=0,leaves=0,hits=0;Counter&operator+=(const Counter&o){nodes+=o.nodes;bin+=o.bin;bern+=o.bern;leaves+=o.leaves;hits+=o.hits;return *this;}};
struct Search{Counter c;array<int,NMAX> x{};
void report(int p,int n){++c.hits;
#pragma omp critical
{cout<<"HIT rank="<<N-p<<" plus=";for(int k=1;k<=N;k++)for(int j=0;j<x[k];j++)cout<<k<<",";cout<<" minus=";for(int k=1;k<=N;k++)for(int j=0;j<-x[k];j++)cout<<k<<",";cout<<"\n";cout.flush();}}
void dfs(int m,int p,int n,const V&t){++c.nodes;assert(t[1]==p-n);m=min(m,max({J,p,n}));
 for(int j=J;j>=2;j--)if(t[j]>M[m][j][p]||t[j]<-M[m][j][n]){++c.bin;return;}
 for(int h=0;h<(int)forms.size();h++){auto[a,b]=forms[h];I z=0;if(a==1)z=I(m-b)*t[b]-I(b+1)*t[b+1];else for(int j=1;j<=a+b;j++)z+=I(coef[m][h][j])*t[j];if(z>F[m][h][p]||z<-F[m][h][n]){++c.bern;return;}}
 if(m==J){++c.leaves;V w=t;for(int k=J;k>=1;k--){I z=w[k];if(z>p/k||z<-n/k)return;x[k]=int(z);if(z>0)p-=int(z)*k;else n+=int(z)*k;for(int j=1;j<=k;j++)w[j]-=z*B[k][j];}assert(p==n);for(int j=1;j<=J;j++)assert(w[j]==0);report(p,n);return;}
 for(int z=-n/m;z<=p/m;z++){x[m]=z;V w=t;for(int j=1;j<=J;j++)w[j]-=z*B[m][j];dfs(m-1,p-max(0,z)*m,n-max(0,-z)*m,w);}x[m]=0;
}
};
int main(int argc,char**argv){N=atoi(argv[1]);J=atoi(argv[2]);int lo=argc>3?atoi(argv[3]):J+1,hi=argc>4?atoi(argv[4]):N+1;assert(J>=2&&J<=JMAX&&N<NMAX);
for(int k=0;k<=N;k++){B[k][0]=1;for(int j=1;j<=J&&j<=k;j++)B[k][j]=B[k-1][j-1]+B[k-1][j];}
// Start with strongest high degree forms, a=1 highest b first, then others.
for(int a=1;a<J;a++)for(int b=J-a;b>=1;b--)forms.push_back({a,b});
F.assign(N+1,vector<vector<I>>(forms.size(),vector<I>(N+1)));coef.assign(N+1,vector<vector<I>>(forms.size(),vector<I>(J+1)));
for(int m=J;m<=N;m++){
 for(int j=2;j<=J;j++)for(int s=0;s<=N;s++)M[m][j][s]=(s/m)*B[m][j]+B[s%m][j];
 for(int h=0;h<(int)forms.size();h++){auto[a,b]=forms[h];I val[NMAX]{};for(int k=0;k<=m;k++)val[k]=B[m-k][a]*B[k][b];I tab[13]{};for(int k=0;k<=J;k++)tab[k]=val[k];for(int j=0;j<=J;j++){coef[m][h][j]=tab[0];for(int k=0;k<J-j;k++)tab[k]=tab[k+1]-tab[k];}for(int k=0;k<=m;k++){I z=0;for(int j=1;j<=J;j++)z+=I(coef[m][h][j])*B[k][j];assert(z==val[k]);}for(int s=0;s<=N;s++)for(int k=1;k<=min(m,s);k++)F[m][h][s]=max(F[m][h][s],F[m][h][s-k]+val[k]);}
}
Counter total;
#pragma omp parallel for schedule(dynamic,1)
for(int m=lo;m<hi;m++){
 Search S;for(int z=1;z<=N/m;z++){V t{};for(int j=1;j<=J;j++)t[j]=-z*B[m][j];S.x[m]=z;S.dfs(m-1,N-z*m,N,t);S.x[m]=0;}
#pragma omp critical
{total+=S.c;cout<<"max="<<m<<" nodes="<<S.c.nodes<<" bin="<<S.c.bin<<" bern="<<S.c.bern<<" leaves="<<S.c.leaves<<" hits="<<S.c.hits<<"\n";cout.flush();}}
cout<<"N="<<N<<" J="<<J<<" max_interval="<<lo<<","<<hi<<" nodes="<<total.nodes<<" bin="<<total.bin<<" bern="<<total.bern<<" leaves="<<total.leaves<<" hits="<<total.hits<<"\n";
}
