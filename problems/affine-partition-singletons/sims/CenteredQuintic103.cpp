// Exact normalized Taylor coefficient census for centered monic quintic over F17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17;
using E=array<array<int,6>,6>;
using R=array<array<int,9>,9>;
int inv[17],fall[9][4];
int mod(int x){ x%=17; return x<0?x+17:x; }
int code(const array<int,4>& a){return ((a[0]*17+a[1])*17+a[2])*17+a[3];}
array<int,4> es(array<int,5> a){array<int,6> e={1,0,0,0,0,0};for(int r:a)for(int j=5;j>0;j--)e[j]=mod(e[j]+r*e[j-1]);assert(e[1]==0);return {e[2],e[3],e[4],e[5]};}
// Newton power sums of the centered quintic, through degree eight.
R powers(const E&e,int K){R p={};for(int j=1;j<=8;j++){
 for(int i=1;i<=min(j-1,5);i++)for(int k=0;k<=min(K,j);k++){
  int s=0;for(int u=0;u<=min(i,k);u++)s+=e[i][u]*p[j-i][k-u];
  p[j][k]=mod(p[j][k]+(i%2?s:-s));}
 if(j<=5)for(int k=0;k<=min(j,K);k++)p[j][k]=mod(p[j][k]+(j%2?j:-j)*e[j][k]);
 }return p;}
// coefficient m^t of sum c_k L(X^(k+a)Y^b), P=s^5-e1*s^4+e2*s^3-e3*s^2+e4*s-e5.
int recur(const E&e,const R&p,int a,int b,int t){int out=0;for(int i=0;i<=5;i++){
 int n=5-i+a+b;
 for(int u=0;u<=min(i,t);u++){
  int v=t-u; if(v+b>n)continue;
  int coeff=mod(p[n][v+b]*fall[v+b][b]*inv[fall[n][b]]);
  out+=(i%2?-1:1)*e[i][u]*coeff;
 }
 }return mod(out);}
vector<int> constraints(const E&e,int stage){auto p=powers(e,stage);vector<int> r={recur(e,p,0,2,stage-2),recur(e,p,1,2,stage-2)};if(stage>=3)r.push_back(recur(e,p,0,3,stage-3));return r;}
// Precompute every possible RHS solution for tiny linear systems at a fixed axis.
struct Lin {int n,m; vector<vector<vector<int>>> sol;
 Lin(const E&e,int stage){n=6-stage;m=stage==2?2:3;int size=1;for(int i=0;i<m;i++)size*=17;sol.resize(size);auto base=constraints(e,stage);vector<vector<int>> col;
 for(int j=stage;j<=5;j++){E x=e;x[j][stage]=1;auto r=constraints(x,stage);for(int k=0;k<m;k++)r[k]=mod(r[k]-base[k]);col.push_back(r);}
 int count=1;for(int i=0;i<n;i++)count*=17;for(int a=0;a<count;a++){int z=a;vector<int> v(n);for(int&i:v){i=z%17;z/=17;}int key=0;for(int k=0;k<m;k++){int s=0;for(int j=0;j<n;j++)s+=v[j]*col[j][k];key=17*key+mod(s);}sol[key].push_back(v);}
 }
 const vector<vector<int>>& get(const E&e,int stage)const{auto r=constraints(e,stage);int key=0;for(int x:r)key=17*key+mod(-x);return sol[key];}
};
// All split centered monic quintics indexed by elementary coefficients, storing sorted roots.
map<int,array<int,5>> split;
array<int,4> value(const E&e,int m){array<int,4> v={};for(int i=2;i<=5;i++){if(m==17)v[i-2]=e[i][i];else for(int j=i;j>=0;j--)v[i-2]=mod(v[i-2]*m+e[i][j]);}return v;}
vector<int> splitdirs(const E&e){vector<int> a;for(int t=0;t<=17;t++)if(split.count(code(value(e,t))))a.push_back(t);return a;}
bool complete(const E&e,const vector<int>&dirs){auto a=split.at(code(value(e,0)));int t=dirs[1];auto b=split.at(code(value(e,t)));do{
 array<int,5> slope;for(int i=0;i<5;i++)slope[i]=t==17?b[i]:mod((b[i]-a[i])*inv[t]);bool ok=true;
 for(int m=0;m<6&&ok;m++){array<int,5> r;for(int i=0;i<5;i++)r[i]=mod(a[i]+m*slope[i]);ok=es(r)==value(e,m);}if(ok)return true;
 }while(next_permutation(b.begin(),b.end()));return false;}
bool allrec(const E&e){auto p=powers(e,8);for(int t=0;t<=6;t++)if(recur(e,p,0,2,t)||recur(e,p,1,2,t)||recur(e,p,0,3,t))return false;return true;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int n=0;n<=8;n++){fall[n][0]=1;for(int k=1;k<=3;k++)fall[n][k]=mod(fall[n][k-1]*(n-k+1));}
 vector<array<int,5>> axes;
 for(int a=0;a<17;a++)for(int b=a;b<17;b++)for(int c=b;c<17;c++)for(int d=c;d<17;d++){
  int f=mod(-a-b-c-d);if(f<d)continue;array<int,5> q={a,b,c,d,f};split[code(es(q))]=q;if(!f)continue;bool canon=1;for(int k=2;k<17;k++){auto r=q;for(int&i:r)i=mod(i*k);sort(r.begin(),r.end());if(r<q){canon=0;break;}}if(canon)axes.push_back(q);
 }
 printf("split centered quintics %zu normalized nonzero axes %zu\n",split.size(),axes.size());fflush(stdout);
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):(int)axes.size();
 assert(0<=start&&start<=end&&end<=(int)axes.size());
 uint64_t count[7]={};map<int,uint64_t> splitdist;uint64_t bad=0;
 for(int ai=start;ai<end;ai++){
  auto axis=axes[ai];auto coeff=es(axis);E base={};base[0][0]=1;for(int i=2;i<=5;i++)base[i][0]=coeff[i-2];int pivot=2;while(!base[pivot][0])pivot++;vector<int> rest;for(int i=2;i<=5;i++)if(i!=pivot)rest.push_back(i);
  Lin l2(base,2),l3(base,3),l4(base,4),l5(base,5);
  // All projective vectors in remaining three first-coeff coordinates, plus zero.
  for(int z=0;z<4913;z++){int a=z%17,b=z/17%17,c=z/289;int first=a?a:(b?b:c);if(first>1)continue;E e=base;e[rest[0]][1]=a;e[rest[1]][1]=b;e[rest[2]][1]=c;count[0]++;
   for(auto &v2:l2.get(e,2)){E f=e;for(int i=2;i<=5;i++)f[i][2]=v2[i-2];count[1]++;
    for(auto &v3:l3.get(f,3)){E g=f;for(int i=3;i<=5;i++)g[i][3]=v3[i-3];count[2]++;
     for(auto &v4:l4.get(g,4)){E hh=g;hh[4][4]=v4[0];hh[5][4]=v4[1];count[3]++;
      for(auto &v5:l5.get(hh,5)){E h=hh;h[5][5]=v5[0];count[4]++;
      if(!allrec(h))continue;count[5]++;
      auto dirs=splitdirs(h);splitdist[dirs.size()]++;if(dirs.size()<9)continue;count[6]++;
      if(!complete(h,dirs)){bad++;printf("NONSPLIT axis %d dirs %zu coeff",ai,dirs.size());for(int i=2;i<=5;i++)for(int j=0;j<=i;j++)printf(" %d",h[i][j]);puts("");fflush(stdout);}
      }
     }
    }
   }
  }
  if(ai%20==19||ai==end-1){printf("through axis %d counts",ai);for(auto n:count)printf(" %llu",(unsigned long long)n);printf(" bad %llu\n",(unsigned long long)bad);fflush(stdout);}
 }
 printf("splitdir distribution ");for(auto [k,v]:splitdist)printf("%d:%llu ",k,(unsigned long long)v);puts("");
}
