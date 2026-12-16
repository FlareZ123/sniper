// Centered sextics with polarized recurrences through q-degree FIVE.
// No generic-distinct-root assumption. Maximal split axes with <=2 distinct
// roots are covered separately by the discriminant argument in the proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
using namespace std;
constexpr int r=6,Q=17,KMAX=11;
using E=array<array<int,7>,7>;
using Powers=array<array<int,12>,12>;
using Vec=array<int,10>;
using Root=array<int,r>;
using Coeff=array<int,r-1>;
int inv[17],fall[12][6],df[12][12][6];
int mod(int x){ x%=17;return x<0?x+17:x; }
int code(const Coeff &a){int z=0;for(int x:a)z=17*z+x;return z;}
Coeff es(const Root&a){array<int,7> e={1,0,0,0,0,0,0};for(int u:a)for(int j=r;j>0;j--)e[j]=mod(e[j]+u*e[j-1]);assert(e[1]==0);return {e[2],e[3],e[4],e[5],e[6]};}
Powers powers(const E&e,int K,int N=11){Powers p={};for(int j=1;j<=N;j++){
 for(int k=0;k<=min(j,K);k++){
 int s=0;for(int i=2;i<=min(j-1,r);i++){
  int t=0;for(int u=max(0,k-(j-i));u<=min(i,k);u++)t+=e[i][u]*p[j-i][k-u];s+=(i&1?t:-t);
 }
 if(j<=r)s+=(j&1?j:-j)*e[j][k];p[j][k]=mod(s);
 }
 }return p;}
int recur(const E&e,const Powers&p,int a,int b,int t){int out=0;for(int i=0;i<=r;i++){
 int n=r-i+a+b;int v0=max(0,t-(n-b));int v1=min(i,t);
 for(int u=v0;u<=v1;u++){int v=t-u;out+=(i&1?-1:1)*e[i][u]*p[n][v+b]*df[n][v+b][b];}
 }return mod(out);}
int num(int stage){int z=0;for(int b=2;b<=min(5,stage);b++)z+=6-b;return z;}
Vec constraints(const E&e,int stage){auto p=powers(e,stage);Vec out={};int z=0;for(int b=2;b<=min(5,stage);b++)for(int a=0;a+b<=5;a++)out[z++]=recur(e,p,a,b,stage-b);return out;}
// fixed axis-dependent coefficient matrix, row operations to solve any RHS
struct Lin{
 int n,m,rank;array<Vec,10> A,T;array<int,5> piv,freec;int nf;vector<Vec> ker;
 Lin(const E&e,int stage){n=7-stage;m=num(stage);rank=0;nf=0;A={};T={};auto base=constraints(e,stage);
 for(int j=0;j<n;j++){auto x=e;x[j+stage][stage]=1;auto c=constraints(x,stage);for(int i=0;i<m;i++)A[i][j]=mod(c[i]-base[i]);}
 for(int i=0;i<m;i++)T[i][i]=1;
 for(int j=0;j<n;j++){int k=rank;while(k<m&&!A[k][j])k++;if(k==m){freec[nf++]=j;continue;}
 swap(A[k],A[rank]);swap(T[k],T[rank]);int f=inv[A[rank][j]];for(int l=0;l<n;l++)A[rank][l]=mod(f*A[rank][l]);for(int l=0;l<m;l++)T[rank][l]=mod(f*T[rank][l]);
 for(int i=0;i<m;i++)if(i!=rank&&A[i][j]){int c=A[i][j];for(int l=0;l<n;l++)A[i][l]=mod(A[i][l]-c*A[rank][l]);for(int l=0;l<m;l++)T[i][l]=mod(T[i][l]-c*T[rank][l]);}
 piv[rank++]=j;
 }
 int N=1;for(int j=0;j<nf;j++)N*=17;ker.resize(N);
 for(int k=0;k<N;k++){int z=k;auto&v=ker[k];for(int i=0;i<nf;i++){v[freec[i]]=z%17;z/=17;}for(int i=0;i<rank;i++){int s=0;for(int j=0;j<nf;j++)s+=A[i][freec[j]]*v[freec[j]];v[piv[i]]=mod(-s);}}
 }
 bool particular(const Vec& rhs,Vec&v)const{v={};for(int i=0;i<m;i++){int s=0;for(int j=0;j<m;j++)s+=T[i][j]*rhs[j];s=mod(-s);if(i<rank)v[piv[i]]=s;else if(s)return false;}return true;}
};
vector<Root> roots;
vector<int> lookup(1419857,-1); // 17^5
Coeff value(const E&e,int m){Coeff a={};for(int i=2;i<=r;i++)if(m==17)a[i-2]=e[i][i];else for(int j=i;j>=0;j--)a[i-2]=mod(a[i-2]*m+e[i][j]);return a;}
int distinct(Root a){return 1+int(unique(a.begin(),a.end())-a.begin())-1;}
vector<int> splitdirs(const E&e,int maxdist){vector<int> ds;for(int t=0;t<=17;t++){int i=lookup[code(value(e,t))];if(i>=0){if(distinct(roots[i])>maxdist)return {};ds.push_back(t);}}return ds;}
bool complete(const E&e,const vector<int>&ds){Root a=roots[lookup[code(value(e,0))]],b=roots[lookup[code(value(e,ds[1]))]];int t=ds[1];do{Root slope;for(int i=0;i<r;i++)slope[i]=t==17?b[i]:mod((b[i]-a[i])*inv[t]);bool ok=true;for(int m=0;m<=r&&ok;m++){Root x;for(int i=0;i<r;i++)x[i]=mod(a[i]+m*slope[i]);ok=es(x)==value(e,m);}if(ok)return true;}while(next_permutation(b.begin(),b.end()));return false;}
bool allrec(const E&e){auto p=powers(e,11);for(int b=2;b<=5;b++)for(int a=0;a+b<=5;a++)for(int t=0;t<=r+a;t++)if(recur(e,p,a,b,t))return false;return true;}
uint64_t counts[9],bad;map<int,uint64_t> dist;
void extend(const E&e,int stage,const vector<Lin>&L,int nd){if(stage==7){if(!allrec(e))return;counts[6]++;auto ds=splitdirs(e,nd);if(ds.empty())return;dist[ds.size()]++;if(ds.size()<10)return;counts[7]++;if(!complete(e,ds)){bad++;printf("NONSPLIT dirs %zu coeff",ds.size());for(int i=2;i<=r;i++)for(int j=0;j<=i;j++)printf(" %d",e[i][j]);puts("");fflush(stdout);}return;}
 const Lin&M=L[stage-2];Vec v;if(!M.particular(constraints(e,stage),v))return;for(const Vec&k:M.ker){E x=e;for(int j=0;j<M.n;j++)x[j+stage][stage]=mod(v[j]+k[j]);counts[stage-1]++;extend(x,stage+1,L,nd);}
}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 for(int n=0;n<=11;n++){fall[n][0]=1;for(int b=1;b<=5;b++)fall[n][b]=mod(fall[n][b-1]*(n-b+1));for(int v=0;v<=n;v++)for(int b=0;b<=min(5,n);b++)df[n][v][b]=mod(fall[v][b]*inv[fall[n][b]]);}
 vector<Root> axes;
 for(int a=0;a<17;a++)for(int b=a;b<17;b++)for(int c=b;c<17;c++)for(int d=c;d<17;d++)for(int f=d;f<17;f++){int g=mod(-a-b-c-d-f);if(g<f)continue;Root u={a,b,c,d,f,g};lookup[code(es(u))]=roots.size();roots.push_back(u);if(!g)continue;bool canon=true;for(int k=2;k<17;k++){auto v=u;for(int&i:v)i=mod(i*k);sort(v.begin(),v.end());if(v<u){canon=false;break;}}if(canon)axes.push_back(u);}
 sort(axes.begin(),axes.end(),[](auto a,auto b){return distinct(a)!=distinct(b)?distinct(a)>distinct(b):a<b;});
 int limit=count_if(axes.begin(),axes.end(),[](auto a){return distinct(a)>=3;});
 printf("centered sextic split multisets %zu axes %zu maxdistinct>=3 %d\n",roots.size(),axes.size(),limit);fflush(stdout);
 assert(roots.size()==4389&&axes.size()==285&&limit==282);
 int st=argc>1?atoi(argv[1]):0,en=argc>2?atoi(argv[2]):limit;assert(0<=st&&st<=en&&en<=limit);
 for(int ai=st;ai<en;ai++){auto u=axes[ai];int nd=distinct(u);auto e0=es(u);E e={};e[0][0]=1;for(int i=2;i<=r;i++)e[i][0]=e0[i-2];int pivot=2;while(!e[pivot][0])pivot++;vector<int> rest;for(int i=2;i<=r;i++)if(i!=pivot)rest.push_back(i);vector<Lin>L;for(int k=2;k<=6;k++)L.emplace_back(e,k);
 printf("axis %d distinct %d roots",ai,nd);for(int v:u)printf(" %d",v);printf(" ranks");for(auto &l:L)printf(" %d",l.rank);puts("");fflush(stdout);
 for(int z=0;z<83521;z++){int a=z%17,b=z/17%17,c=z/289%17,d=z/4913;int first=a?a:b?b:c?c:d;if(first>1)continue;E x=e;x[rest[0]][1]=a;x[rest[1]][1]=b;x[rest[2]][1]=c;x[rest[3]][1]=d;counts[0]++;extend(x,2,L,nd);}
 printf("through %d counts",ai);for(int i=0;i<8;i++)printf(" %llu",(unsigned long long)counts[i]);printf(" bad %llu\n",(unsigned long long)bad);fflush(stdout);
 }
 printf("splitdir distribution");for(auto [k,v]:dist)printf(" %d:%llu",k,(unsigned long long)v);puts("");
}
