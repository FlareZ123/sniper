// Exact q=5 test of the all-q core tensor product rank/norm-trace formula.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=125;
int add[Q][Q], mul[Q][Q], neg[Q], inv[Q], f5[Q], f25[Q], norm[Q], trace[Q], finv[5]={0,1,3,2,4};
int ad(int a,int b){int x=0,s=1;for(int i=0;i<3;i++,s*=5){x+=((a%5+b%5)%5)*s;a/=5;b/=5;}return x;}
int mu(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int z=0,s=1;for(int i=0;i<3;i++,s*=5)z+=((c[i]%5+5)%5)*s;return z;}
int pw(int a,int n){int z=1;for(;n;n>>=1,a=mul[a][a])if(n&1)z=mul[z][a];return z;}
int divE(int a,int b){assert(b);return mul[a][inv[b]];}
int sub(int a,int b){return add[a][neg[b]];}
vector<int> reps;
void init(){for(int x=0;x<5;x++)assert((x*x*x+x*x+1)%5);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){add[a][b]=ad(a,b);mul[a][b]=mu(a,b);}for(int a=0;a<Q;a++){neg[a]=mul[4][a];f5[a]=pw(a,5);f25[a]=pw(a,25);norm[a]=pw(a,31);trace[a]=add[a][add[f5[a]][f25[a]]];assert(norm[a]<5&&trace[a]<5);if(a){inv[a]=pw(a,123);assert(mul[a][inv[a]]==1);bool ok=true;for(int s=2;s<5;s++)if(mul[s][a]<a)ok=false;if(ok)reps.push_back(a);}}assert(reps.size()==31);}
using Vec=array<int,9>;
Vec coords(int a,int b,int c){Vec v{};int t[3]={a,b,c};for(int i=0;i<3;i++)for(int j=0;j<3;j++){v[3*i+j]=t[i]%5;t[i]/=5;}return v;}
int matrixRank(vector<Vec> rows){int r=0;for(int i=0;i<9;i++){int j=r;while(j<(int)rows.size()&&!rows[j][i])++j;if(j==(int)rows.size())continue;swap(rows[r],rows[j]);int z=finv[rows[r][i]];for(int k=i;k<9;k++)rows[r][k]=rows[r][k]*z%5;for(j=r+1;j<(int)rows.size();j++)if(rows[j][i]){z=rows[j][i];for(int k=i;k<9;k++)rows[j][k]=(rows[j][k]+25-z*rows[r][k])%5;}r++;}return r;}
struct Mat{int a,b,c,d;};
array<int,3> prod(Mat m,int x,int y){int u=f5[x],v=x,z=add[mul[m.a][f5[y]]][mul[m.b][y]],w=add[mul[m.c][f5[y]]][mul[m.d][y]];return {mul[u][z],add[mul[u][w]][mul[v][z]],mul[v][w]};}
int productRank(Mat m){vector<Vec> rows;for(int x:{1,5,25})for(int y:{1,5,25}){auto z=prod(m,x,y);rows.push_back(coords(z[0],z[1],z[2]));}return matrixRank(rows);}
// Independent projective-scalar intersection test, no product-rank or determinant formula.
bool compatible(Mat m){bool seen[Q]={};for(int y:reps){int u=add[mul[m.a][f5[y]]][mul[m.b][y]],v=add[mul[m.c][f5[y]]][mul[m.d][y]];if(!u||!v)continue;int t=divE(u,f5[v]);if(norm[t]!=1)continue;if(seen[t])return false;seen[t]=true;}return true;}
int rkformula(Mat m){if(!m.b&&!m.c)return 6;if(!m.b||!m.c)return 9;return norm[m.c]==norm[neg[m.b]]?8:9;}
bool normtrace(Mat m){if(!m.b&&!m.c)return norm[m.a]!=norm[m.d];if(!m.b||!m.c||norm[m.c]!=norm[neg[m.b]])return true;int al=divE(m.a,m.b),de=divE(m.d,m.c);return (norm[al]+norm[de]+trace[mul[al][de]])%5!=1;}
array<long long,10> total{},good{};long long checked=0,kernelcheck=0;
void check(Mat m){if(mul[m.a][m.d]==mul[m.b][m.c])return;++checked;int r=productRank(m);assert(r==rkformula(m));bool ok=compatible(m);assert(ok==normtrace(m));total[r]++;good[r]+=ok;
 if(r==8){int z=0;for(int x=1;x<Q;x++)if(f5[x]==mul[neg[divE(m.b,m.c)]][x]){z=x;break;}assert(z);int z1=mul[divE(m.a,m.c)][z],z2=neg[mul[divE(m.d,m.c)][z]];int u=z,v=z2,w=f25[z1];int zeros=0;for(int x=0;x<Q;x++)zeros+=add[mul[u][x]][add[mul[v][f5[x]]][mul[w][f25[x]]]]==0;assert(zeros==1||zeros==5||zeros==25);assert((zeros==1)==ok);++kernelcheck;}}
int main(){init();for(int s=1;s<5;s++){check({s,0,0,1});for(int a=1;a<Q;a++)check({a,0,s,1});for(int b=1;b<Q;b++)check({s,b,0,1});for(int a=0;a<Q;a++)for(int d=0;d<Q;d++)check({a,1,s,d});}assert(checked==63000);assert(total[6]==4&&good[6]==3&&total[8]==15501&&good[8]==11812&&total[9]==47495&&good[9]==47495);cout<<"normalized="<<checked<<" kernel_rank_checks="<<kernelcheck<<"\n";for(int r:{6,8,9})cout<<"rank="<<r<<" total="<<total[r]<<" compatible="<<good[r]<<"\n";}
