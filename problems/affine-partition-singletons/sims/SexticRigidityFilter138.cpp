// Exact normalized Taylor census of homogeneous monic sextics over F17.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17,N=6,MAXJ=11,MAXM=24,MAXN=10;
using E=array<array<int,7>,7>;
using R=array<array<int,MAXJ+1>,MAXJ+1>;
using A=array<int,N>;
using C=array<int,N-1>;
int inv[P],fall[MAXJ+1][6],Q=4,J=10;
inline int mod(int x){x%=P;return x<0?x+P:x;}
int code(const C&a){int v=0;for(int x:a)v=v*P+x;return v;}
C es(const A&a){array<int,N+1> e{};e[0]=1;for(int r:a)for(int j=N;j>0;j--)e[j]=mod(e[j]+r*e[j-1]);assert(e[1]==0);C c;for(int j=2;j<=N;j++)c[j-2]=e[j];return c;}
R powers(const E&e,int K){R p{};for(int j=1;j<=J;j++){
 for(int i=2;i<=min(j-1,N);i++)for(int k=0;k<=min(K,j);k++){
  int s=0;for(int u=max(0,k-(j-i));u<=min(i,k);u++)s+=e[i][u]*p[j-i][k-u];
  p[j][k]=mod(p[j][k]+(i%2?s:-s));}
 if(j<=N)for(int k=0;k<=min(j,K);k++)p[j][k]=mod(p[j][k]+(j%2?j:-j)*e[j][k]);
 }return p;}
int recur(const E&e,const R&p,int a,int b,int t){int out=0;for(int i=0;i<=N;i++){
 int n=N-i+a+b;
 for(int u=0;u<=min(i,t);u++){
  int v=t-u;if(v+b>n)continue;
  int coeff=mod(p[n][v+b]*fall[v+b][b]*inv[fall[n][b]]);
  out+=(i%2?-1:1)*e[i][u]*coeff;
 }
 }return mod(out);}
using V=array<int,MAXM>;
vector<pair<int,int>> eqs(int k){vector<pair<int,int>> v;for(int b=2;b<=min(k,Q);b++)for(int a=0;a+b<=Q;a++)v.push_back({a,b});return v;}
V constraints(const E&e,int stage){auto p=powers(e,stage);V r{};int i=0;for(auto [a,b]:eqs(stage))r[i++]=recur(e,p,a,b,stage-b);return r;}
V combined(const E&e){auto a=constraints(e,2),b=constraints(e,3);int k=eqs(2).size();for(int i=0;i<(int)eqs(3).size();i++)a[k+i]=b[i];return a;}
struct Mat{int m=0,n=0;int a[MAXM][MAXN]{};};
// RREF with explicit row operation matrix; no numerical arithmetic.
struct Lin{
 Mat r;int trans[MAXM][MAXM]{},piv[MAXN]{},rank=0;vector<int> freecols;
 Lin()=default;
 explicit Lin(const Mat&M):r(M){for(int i=0;i<r.m;i++)trans[i][i]=1;for(int j=0;j<r.n;j++){
  int h=rank;while(h<r.m&&!r.a[h][j])h++;if(h==r.m){freecols.push_back(j);continue;}
  for(int k=0;k<r.n;k++)swap(r.a[rank][k],r.a[h][k]);for(int k=0;k<r.m;k++)swap(trans[rank][k],trans[h][k]);
  int s=inv[r.a[rank][j]];for(int k=j;k<r.n;k++)r.a[rank][k]=mod(r.a[rank][k]*s);for(int k=0;k<r.m;k++)trans[rank][k]=mod(trans[rank][k]*s);
  for(int i=0;i<r.m;i++)if(i!=rank&&r.a[i][j]){int z=r.a[i][j];for(int k=j;k<r.n;k++)r.a[i][k]=mod(r.a[i][k]-z*r.a[rank][k]);for(int k=0;k<r.m;k++)trans[i][k]=mod(trans[i][k]-z*trans[rank][k]);}
  piv[rank++]=j;
 }
 }
 bool rhs(const V&b,V&out)const{for(int i=0;i<r.m;i++){int s=0;for(int j=0;j<r.m;j++)s+=trans[i][j]*b[j];out[i]=mod(s);if(i>=rank&&out[i])return false;}return true;}
 vector<array<int,MAXN>> affine(const V&b)const{V v{};if(!rhs(b,v))return {};vector<array<int,MAXN>> ans(1+freecols.size());for(int i=0;i<rank;i++)ans[0][piv[i]]=v[i];for(int j=0;j<(int)freecols.size();j++){int c=freecols[j];ans[j+1][c]=1;for(int i=0;i<rank;i++)ans[j+1][piv[i]]=mod(-r.a[i][c]);}return ans;}
 template<class F> void transformed(const V&v,F f)const{array<int,MAXN>x{};auto rec=[&](auto&&self,int i)->void{if(i==(int)freecols.size()){for(int h=0;h<rank;h++){int s=v[h];for(int c:freecols)s-=r.a[h][c]*x[c];x[piv[h]]=mod(s);}f(x);return;}for(int z=0;z<P;z++){x[freecols[i]]=z;self(self,i+1);}};rec(rec,0);}
 template<class F> void solve(const V&b,F f)const{V v{};if(!rhs(b,v))return;array<int,MAXN>x{};auto rec=[&](auto&&self,int i)->void{if(i==(int)freecols.size()){
    for(int h=0;h<rank;h++){int s=v[h];for(int c:freecols)s-=r.a[h][c]*x[c];x[piv[h]]=mod(s);}f(x);return;}
   for(int z=0;z<P;z++){x[freecols[i]]=z;self(self,i+1);}};rec(rec,0);}
};
Mat stage_mat(const E&e,int k){Mat M;M.m=eqs(k).size();M.n=N-k+1;auto b=constraints(e,k);for(int j=k;j<=N;j++){E x=e;x[j][k]=1;auto r=constraints(x,k);for(int i=0;i<M.m;i++)M.a[i][j-k]=mod(r[i]-b[i]);}return M;}
Mat joint_mat(const E&e){Mat M;M.m=eqs(2).size()+eqs(3).size();M.n=2*N-3;auto b=combined(e);int c=0;for(int k=2;k<=3;k++)for(int j=k;j<=N;j++,c++){E x=e;x[j][k]=1;auto r=combined(x);for(int i=0;i<M.m;i++)M.a[i][c]=mod(r[i]-b[i]);}return M;}
V combined34(const E&e){auto a=constraints(e,3),b=constraints(e,4);int k=eqs(3).size();for(int i=0;i<(int)eqs(4).size();i++)a[k+i]=b[i];return a;}
Mat joint34_mat(const E&e){Mat M;M.m=eqs(3).size()+eqs(4).size();M.n=2*N-5;auto b=combined34(e);int c=0;for(int k=3;k<=4;k++)for(int j=k;j<=N;j++,c++){E x=e;x[j][k]=1;auto r=combined34(x);for(int i=0;i<M.m;i++)M.a[i][c]=mod(r[i]-b[i]);}return M;}
int rootmask[P][P][P];
struct Quad{int c=0,l[5]{},sq[5]{},cross[5][5]{};int eval(const int*t,int n)const{int s=c;for(int i=0;i<n;i++){s+=l[i]*t[i]+sq[i]*t[i]*t[i];for(int j=0;j<i;j++)s+=cross[j][i]*t[j]*t[i];}return mod(s);}int mask(const int*t,int n)const{int a=sq[n-1],b=l[n-1];for(int i=0;i<n-1;i++)b+=cross[i][n-1]*t[i];return rootmask[a][mod(b)][eval(t,n-1)];}};
vector<A> roots(1419857);vector<uint8_t> split(1419857); // 17^5
vector<array<uint8_t,18>> ev[5];bool partial[7][4913]{};uint8_t distinct_count[1419857]{};
void init_eval(){for(int i=2;i<=4;i++){int n=1;for(int j=0;j<=i;j++)n*=P;ev[i].resize(n);for(int code=0;code<n;code++){int z=code,a[5]{};for(int j=0;j<=i;j++){a[j]=z%P;z/=P;}for(int t=0;t<P;t++){int v=0;for(int j=i;j>=0;j--)v=mod(v*t+a[j]);ev[i][code][t]=v;}ev[i][code][P]=a[i];}}}
bool possible(const E&e,int r){if(r>=5)return true;const array<uint8_t,18>* a[5]{};for(int i=2;i<=4;i++){int v=0;for(int j=i;j>=0;j--)v=v*P+e[i][j];a[i]=&ev[i][v];}int hits=0;for(int t=0;t<=P;t++){int c=((*a[2])[t]*P+(*a[3])[t])*P+(*a[4])[t];hits+=partial[r][c];if(hits>=9)return true;if(hits+P-t<9)return false;}return false;}
C value(const E&e,int m){C c{};for(int i=2;i<=N;i++){if(m==P)c[i-2]=e[i][i];else for(int j=i;j>=0;j--)c[i-2]=mod(c[i-2]*m+e[i][j]);}return c;}
vector<int> dirs(const E&e){vector<int> a;for(int t=0;t<=P;t++)if(split[code(value(e,t))])a.push_back(t);return a;}
int distinct(A a){return unique(a.begin(),a.end())-a.begin();}
bool complete(const E&e,const vector<int>&d){assert(d.size()>=2&&d[0]==0);auto a=roots[code(value(e,0))];int t=d[1];auto b=roots[code(value(e,t))];do{A slope;for(int i=0;i<N;i++)slope[i]=t==P?b[i]:mod((b[i]-a[i])*inv[t]);bool ok=true;for(int m=0;m<=N&&ok;m++){A r;for(int i=0;i<N;i++)r[i]=mod(a[i]+m*slope[i]);ok=es(r)==value(e,m);}if(ok)return true;}while(next_permutation(b.begin(),b.end()));return false;}
bool allrec(const E&e){auto p=powers(e,J);for(auto [a,b]:eqs(Q))for(int t=0;t<=N+a;t++)if(recur(e,p,a,b,t))return false;return true;}
struct Stats{uint64_t jets=0,joint=0,stage[7]{},recs=0,rich=0,bad=0,known=0;map<int,uint64_t> ranks,dist;};
void finish(const E&e,Stats&S,int maxdistinct){if(!allrec(e))return;S.recs++;auto d=dirs(e);S.dist[d.size()]++;if(d.size()<9)return;for(int t:d)if(distinct_count[code(value(e,t))]>maxdistinct)return;S.rich++;if(!complete(e,d)){S.bad++;printf("BAD dirs %zu coeff",d.size());for(int i=2;i<=N;i++)for(int j=0;j<=i;j++)printf(" %d",e[i][j]);puts("");fflush(stdout);}}
struct AxisJob{
 E base{};A a;int pivot;vector<int> rem;Mat M0,Ms[7];Lin l[7];Stats S;int ai;
 AxisJob(A axis,int index):a(axis),ai(index){base[0][0]=1;auto c=es(a);for(int i=2;i<=N;i++)base[i][0]=c[i-2];pivot=2;while(!base[pivot][0])pivot++;for(int i=2;i<=N;i++)if(i!=pivot)rem.push_back(i);M0=joint34_mat(base);for(int j:rem){E e=base;e[j][1]=1;Ms[j]=joint34_mat(e);for(int k=0;k<M0.m;k++)for(int u=0;u<M0.n;u++)Ms[j].a[k][u]=mod(Ms[j].a[k][u]-M0.a[k][u]);}for(int k=2;k<=N;k++)l[k]=Lin(stage_mat(base,k));}
 void extend(const E&e,int k){if(k>N){finish(e,S,distinct(a));return;}V b=constraints(e,k);for(int i=0;i<l[k].r.m;i++)b[i]=mod(-b[i]);l[k].solve(b,[&](const auto&x){E f=e;for(int i=k;i<=N;i++)f[i][k]=x[i-k];S.stage[k]++;extend(f,k+1);});}
 void jet(const E&e){S.jets++;V b2=constraints(e,2);for(int k=0;k<l[2].r.m;k++)b2[k]=mod(-b2[k]);auto affine=l[2].affine(b2);if(affine.empty())return;int n=affine.size()-1;assert(n>=1&&n<=4);Mat M=M0;for(int k=0;k<M.m;k++)for(int u=0;u<M.n;u++){int v=M.a[k][u];for(int j:rem)v+=e[j][1]*Ms[j].a[k][u];M.a[k][u]=mod(v);}Lin l0(M);S.ranks[l0.rank]++;
  auto eval=[&](const int*t){E f=e;for(int i=2;i<=N;i++){int v=affine[0][i-2];for(int j=0;j<n;j++)v+=t[j]*affine[j+1][i-2];f[i][2]=mod(v);}return f;};
  auto rhs=[&](const int*t){auto b=combined34(eval(t));V v{};for(int i=0;i<M.m;i++){int s=0;for(int j=0;j<M.m;j++)s-=l0.trans[i][j]*b[j];v[i]=mod(s);}return v;};
  array<Quad,MAXM> q;int t[5]{};auto z=rhs(t);for(int i=0;i<M.m;i++)q[i].c=z[i];array<V,5> plus;
  for(int j=0;j<n;j++){t[j]=1;plus[j]=rhs(t);t[j]=P-1;auto minus=rhs(t);t[j]=0;for(int i=0;i<M.m;i++){q[i].l[j]=mod(9*(plus[j][i]-minus[i]));q[i].sq[j]=mod(9*(plus[j][i]+minus[i]-2*z[i]));}}
  for(int j=0;j<n;j++)for(int k=j+1;k<n;k++){t[j]=t[k]=1;auto a=rhs(t);t[j]=t[k]=0;for(int i=0;i<M.m;i++)q[i].cross[j][k]=mod(a[i]-plus[j][i]-plus[k][i]+z[i]);}
  auto rec=[&](auto&&self,int k)->void{if(k==n-1){int mask=(1<<P)-1;for(int i=l0.rank;i<M.m&&mask;i++)mask&=q[i].mask(t,n);while(mask){int c=__builtin_ctz((unsigned)mask);mask&=mask-1;t[k]=c;V v{};for(int i=0;i<l0.rank;i++)v[i]=q[i].eval(t,n);S.joint++;E f=eval(t);l0.transformed(v,[&](const auto&x){E g=f;int j=0;for(int k=3;k<=4;k++)for(int i=k;i<=N;i++)g[i][k]=x[j++];S.stage[4]++;if(possible(g,distinct(a)))extend(g,5);});}return;}for(int x=0;x<P;x++){t[k]=x;self(self,k+1);}};rec(rec,0);
 }
 void go(int maxjets=0){int jj=0;for(int z=0;z<P*P*P*P;z++){int x=z;E e=base;int first=0;for(int j:rem){int u=x%P;x/=P;if(!first&&u)first=u;e[j][1]=u;}if(first>1)continue;jet(e);if(maxjets&&++jj>=maxjets)break;}}
 void report(){printf("axis %d distinct %d roots",ai,distinct(a));for(int x:a)printf(" %d",x);printf(" jets %llu c-survivors %llu stage4-6 %llu %llu %llu recs %llu rich %llu bad %llu ranks",(unsigned long long)S.jets,(unsigned long long)S.joint,(unsigned long long)S.stage[4],(unsigned long long)S.stage[5],(unsigned long long)S.stage[6],(unsigned long long)S.recs,(unsigned long long)S.rich,(unsigned long long)S.bad);for(auto [k,v]:S.ranks)printf(" %d:%llu",k,(unsigned long long)v);printf(" dist");for(auto [k,v]:S.dist)printf(" %d:%llu",k,(unsigned long long)v);puts("");fflush(stdout);}
};
int main(int argc,char**argv){Q=argc>1?atoi(argv[1]):4;assert(Q==3||Q==4||Q==5);J=N+Q;for(int a=0;a<P;a++)for(int b=0;b<P;b++)for(int c=0;c<P;c++)for(int x=0;x<P;x++)if(!mod(a*x*x+b*x+c))rootmask[a][b][c]|=1<<x;for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;for(int n=0;n<=J;n++){fall[n][0]=1;for(int k=1;k<=5;k++)fall[n][k]=mod(fall[n][k-1]*(n-k+1));}
 vector<A> axes;A a;auto rec=[&](auto&&self,int i,int lo,int sum)->void{if(i==N-1){int z=mod(-sum);if(z<lo)return;a[i]=z;int c=code(es(a));assert(c<(int)split.size());split[c]=1;roots[c]=a;int d=distinct(a);distinct_count[c]=d;auto ee=es(a);int pc=(ee[0]*P+ee[1])*P+ee[2];for(int i=d;i<=6;i++)partial[i][pc]=true;if(!a.back())return;for(int k=2;k<P;k++){A b=a;for(int&u:b)u=mod(k*u);sort(b.begin(),b.end());if(b<a)return;}axes.push_back(a);return;}for(int x=lo;x<P;x++){a[i]=x;self(self,i+1,x,sum+x);}};rec(rec,0,0,0);
 init_eval();sort(axes.begin(),axes.end(),[](A a,A b){int x=distinct(a),y=distinct(b);return x!=y?x>y:a<b;});printf("Q %d axes %zu split %zu\n",Q,axes.size(),count(split.begin(),split.end(),1));fflush(stdout);int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):axes.size(),maxjets=argc>4?atoi(argv[4]):0;assert(0<=start&&start<=end&&end<=(int)axes.size());
 for(int i=start;i<end;i++){AxisJob job(axes[i],i);job.go(maxjets);job.report();}
}
