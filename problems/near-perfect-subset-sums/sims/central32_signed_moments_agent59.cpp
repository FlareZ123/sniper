// Signed C42 classification for exceptional unsigned C21, using mod3 moments.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <set>
#include <vector>
using namespace std;
using V3=array<int,3>;using V7=array<int,7>;using Matrix=array<V3,7>;using Poly=array<int,33>;
const V7 a0={7,2,2,3,2,3,3};const V7 t={13,8,8,9,8,9,9};const V3 rows={22,21,21};
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int power(int x,int k,int p){int r=1;for(;k;k>>=1,x=x*x%p)if(k&1)r=r*x%p;return r;}
int root(int p){for(int w=2;w<p;w++)if(power(w,7,p)==1){int s=0;for(int j=0;j<7;j++)s+=power(w,j,p);assert(s%p==0);return w;}assert(false);return 0;}
bool exact(const vector<int>&n,const vector<int>&b,int d){int64_t P[33][21]={};P[0][0]=1;for(int x=0;x<d;x++)for(int l=0;l<n[x];l++)for(int k=32;k>=1;k--)for(int y=0;y<d;y++)P[k][y]+=(l<b[x]?-1:1)*P[k-1][mod(y-x,d)];for(int y=0;y<d;y++)if(P[32][y])return false;return true;}
const int p[2]={1009,1093};int w[2];
struct Pair {array<Poly,2> f;int degree;};
Pair one(){Pair a{};a.f[0][0]=a.f[1][0]=1;return a;}
Pair factor(int z,int c){Pair a=one();a.degree=t[z];for(int q=0;q<2;q++){int u=power(w[q],z,p[q]);for(int i=0;i<t[z];i++)for(int k=min(i+1,32);k>=1;k--)a.f[q][k]=mod(a.f[q][k]+(i<c?-1:1)*u*a.f[q][k-1],p[q]);}return a;}
Pair mul(const Pair&a,const Pair&b){Pair c{};c.degree=a.degree+b.degree;for(int q=0;q<2;q++)for(int k=0;k<=min(32,c.degree);k++){int64_t v=0;for(int i=max(0,k-b.degree);i<=min(k,a.degree);i++)v+=(int64_t)a.f[q][i]*b.f[q][k-i];c.f[q][k]=v%p[q];}return c;}
int prodcoef(const Poly&a,const Poly&b,int p){int64_t v=0;for(int k=0;k<=32;k++)v+=(int64_t)a[k]*b[32-k];return v%p;}
struct Half {V7 c;Pair a;int total;};
vector<Pair> F[7];vector<Half> H[2];
set<V3> targets;bool totalok[32];
set<V7> cols;
void half(int h,int z,int end,V7&c,Pair a,int s){if(z==end){H[h].push_back({c,a,s});return;}for(int k=0;k<=t[z];k++){c[z]=k;half(h,z+1,end,c,mul(a,F[z][k]),s+k);}c[z]=0;}
void prepare_marginals(){for(int a=0;a<=22;a++)for(int b=0;b<=21;b++)for(int c=0;c<=21;c++){int s=a+b+c;if(s>=32||s%2==0)continue;if(exact({22,21,21},{a,b,c},3)){targets.insert({a,b,c});totalok[s]=true;}}
 assert(targets.size()==131);for(int q=0;q<2;q++)w[q]=root(p[q]);for(int z=0;z<7;z++)for(int c=0;c<=t[z];c++)F[z].push_back(factor(z,c));V7 c{};half(0,0,3,c,one(),0);half(1,3,7,c,one(),0);uint64_t total=0,first=0,second=0,good=0;
 for(auto&a:H[0])for(auto&b:H[1]){int s=a.total+b.total;if(s>=32||!totalok[s])continue;total++;if(prodcoef(a.a.f[0],b.a.f[0],p[0]))continue;first++;if(prodcoef(a.a.f[1],b.a.f[1],p[1]))continue;second++;V7 d{};for(int z=0;z<7;z++)d[z]=a.c[z]+b.c[z];if(!exact(vector<int>(t.begin(),t.end()),vector<int>(d.begin(),d.end()),7))continue;good++;V7 best=d;for(int u:{2,4}){V7 x{};for(int z=0;z<7;z++)x[u*z%7]=d[z];best=min(best,x);}cols.insert(best);}
 fprintf(stderr,"C6 %zu C14 %llu %llu %llu %llu cols %zu\n",targets.size(),(unsigned long long)total,(unsigned long long)first,(unsigned long long)second,(unsigned long long)good,cols.size());assert(total==2551500&&first==2534&&second==57&&good==52&&cols.size()==28);
}
using DP=array<array<int,7>,33>;
DP remove(DP P,int z,int s){DP Q{};Q[0][0]=1;for(int k=1;k<=32;k++)for(int y=0;y<7;y++)Q[k][y]=mod(P[k][y]-s*Q[k-1][mod(y-z,7)],3);return Q;}
int J1[7][14],J2[7][14][14],D[7][7],E[7][7],K[7][7][7];
vector<V3> options[7][3][3];vector<V7> ternary;
uint64_t mpasses=0,mqpairs=0,residuevalid=0,lifts=0,exactgood=0;set<Matrix> allgood;
void prepare_incidence(const V7&c){int n[14],sign[14];DP P{};P[0][0]=1;for(int h=0;h<14;h++){sign[h]=h<7?1:-1;n[h]=h<7?t[h]-c[h]:c[h-7];for(int l=0;l<n[h];l++)for(int k=32;k>=1;k--)for(int y=0;y<7;y++)P[k][y]=mod(P[k][y]+sign[h]*P[k-1][mod(y-h%7,7)],3);}
 for(int y=0;y<7;y++)assert(P[32][y]==0);
 for(int h=0;h<14;h++)for(int y=0;y<7;y++){J1[y][h]=0;for(int g=0;g<14;g++)J2[y][h][g]=0;}
 for(int h=0;h<14;h++)if(n[h]){auto Q=remove(P,h%7,sign[h]);for(int y=0;y<7;y++)J1[y][h]=sign[h]*Q[31][mod(y-h%7,7)];for(int g=0;g<14;g++)if(n[g]>(h==g)){auto R=remove(Q,g%7,sign[g]);for(int y=0;y<7;y++)J2[y][h][g]=sign[h]*sign[g]*R[30][mod(y-h%7-g%7,7)];}}
 for(int y=0;y<7;y++)for(int i=0;i<7;i++){D[y][i]=J1[y][i+7]-J1[y][i];E[y][i]=J1[y][i+7]-J2[y][i+7][i+7]-J1[y][i]+J2[y][i][i];for(int j=0;j<7;j++)K[y][i][j]=J2[y][i+7][j+7]+J2[y][i][j]-J2[y][i][j+7]-J2[y][i+7][j];}
 for(int z=0;z<7;z++){for(int m=0;m<3;m++)for(int q=0;q<3;q++)options[z][m][q].clear();for(int a=0;a<=a0[z];a++)for(int b=0;b<=3;b++)for(int d=0;d<=3;d++)if(a+b+d==c[z])options[z][(b+2*d)%3][(b+d)%3].push_back({a,b,d});}
}
int code(const V7&v){int s=0;for(int y=6;y>=0;y--)s=3*s+v[y];return s;}
V7 transform(int a[7][7],const V7&v){V7 w{};for(int y=0;y<7;y++){int x=0;for(int z=0;z<7;z++)x+=a[y][z]*v[z];w[y]=mod(x,3);}return w;}
void test(const Matrix&b,const V3&sum){if(!targets.count(sum))return;lifts++;vector<int> n(21),a(21);for(int z=0;z<7;z++)for(int u=0;u<3;u++){int i=(7*u+3*z)%21;n[i]=u?3:a0[z];a[i]=b[z][u];}if(!exact(n,a,21))return;exactgood++;assert(allgood.insert(b).second);for(int x:a)printf("%d ",x);puts("");}
void lift(int z,const V7&m,const V7&q,Matrix&b,V3&sum){if(z==7){test(b,sum);return;}for(auto&v:options[z][m[z]][q[z]]){b[z]=v;for(int u=0;u<3;u++)sum[u]+=v[u];lift(z+1,m,q,b,sum);for(int u=0;u<3;u++)sum[u]-=v[u];}}
void run(const V7&c){prepare_incidence(c);vector<V7> qb[2187];for(auto&q:ternary)qb[code(transform(E,q))].push_back(q);
 for(auto&m:ternary){if(code(transform(D,m)))continue;mpasses++;V7 rhs{};for(int y=0;y<7;y++){int x=0;for(int i=0;i<7;i++)for(int j=0;j<7;j++)x+=K[y][i][j]*m[i]*m[j];rhs[y]=mod(-x,3);}for(auto&q:qb[code(rhs)]){mqpairs++;bool ok=true;for(int z=0;z<7;z++)if(options[z][m[z]][q[z]].empty()){ok=false;break;}if(!ok)continue;residuevalid++;Matrix b{};V3 sum{};lift(0,m,q,b,sum);}}
}
int main(){prepare_marginals();for(int k=0;k<2187;k++){int s=k;V7 v{};for(int z=0;z<7;z++){v[z]=s%3;s/=3;}ternary.push_back(v);}for(auto&c:cols)run(c);fprintf(stderr,"M %llu MQ %llu feasible residues %llu lifts %llu exact %llu\n",(unsigned long long)mpasses,(unsigned long long)mqpairs,(unsigned long long)residuevalid,(unsigned long long)lifts,(unsigned long long)exactgood);assert(exactgood==161);}
