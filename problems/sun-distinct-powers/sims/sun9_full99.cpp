#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=__uint128_t;
struct Hash { size_t operator()(U x)const {uint64_t a=x,b=x>>64;return a^(b*UINT64_C(0x9e3779b97f4a7c15));}};
const int N=9,L=81*16384;
struct Pt{int a,b;};struct Ratio{int r,s,e;};
const Pt D[]={{1,0},{-1,0},{0,1},{0,-1},{1,-1},{-1,1},{2,0},{-2,0},{2,-1},{-2,1}};
const Ratio R[]={{2,1,3},{1,2,3},{3,1,2},{1,3,2},{3,2,2},{2,3,2},{4,1,1},{1,4,1},{4,3,1},{3,4,1}};
vector<int> divisors[L+1];int f[10],fm[10][L+1],extra[L+1];vector<int> touched;
long long tested=0,bad=0,invalid=0;
int p2[19],p3[10];
void decode(U z,int k,Pt *a){for(int i=k-1;i>=0;--i){int q=z&255;z>>=8;a[i]={q/10,q%10};}assert(z==0);}
U canon(Pt *a,int k){int ma=100,mb=100;for(int i=0;i<k;++i){ma=min(ma,a[i].a);mb=min(mb,a[i].b);}int q[10];for(int i=0;i<k;++i){int x=a[i].a-ma,y=a[i].b-mb;assert(x<19&&y<10);q[i]=x*10+y;}sort(q,q+k);U z=0;for(int i=0;i<k;++i)z=z*256+q[i];return z;}
void values(Pt*a,int k,int*x){for(int i=0;i<k;++i){x[i]=p2[a[i].a]*p3[a[i].b];assert(x[i]<=65536);}sort(x,x+k);}
bool dfs(int m,int *x,int *used,int i,int mask){if(i==N)return true;for(int j=0;j<N;++j)if(!(mask>>j&1)){int v=(i+1)*x[j]%m;bool ok=true;for(int h=0;h<i;++h)if(used[h]==v){ok=false;break;}if(ok){used[i]=v;if(dfs(m,x,used,i+1,mask|(1<<j)))return true;}}return false;}
int bound(int*x,int k){int base=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j)for(auto [r,s,e]:R){int d=abs(r*x[i]-s*x[j]);if(!d)base+=e;else for(int m:divisors[d]){if(!extra[m])touched.push_back(m);extra[m]+=e;}}f[k]=max(f[k],base);int z=base;for(int m:touched){z=max(z,base+extra[m]);fm[k][m]=max(fm[k][m],base+extra[m]);extra[m]=0;}touched.clear();return z;}
long long extend_shapes=0,extend_candidates=0,extend_tested=0,extend_bad=0,extend_invalid=0;
void connected(int*x,bool ext=false){int y[N];for(int i=0;i<N;++i)y[i]=(i+1)*x[i];for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)for(int m:divisors[y[j]-y[i]])if(!extra[m]){extra[m]=1;touched.push_back(m);}for(int m:touched){extra[m]=0;bool distinct=true;for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)if((x[j]-x[i])%m==0)distinct=false;if(!distinct){if(ext)++extend_invalid;else ++invalid;continue;}if(ext)++extend_tested;else ++tested;int used[N];if(!dfs(m,x,used,0,0)){if(ext)++extend_bad;else ++bad;cerr<<"BAD m="<<m<<" x=";for(int i=0;i<N;++i)cerr<<x[i]<<",";cerr<<"\n";}}touched.clear();}
void extension(int*x){++extend_shapes;for(int i=0;i<8;++i)for(int r=1;r<=8;++r){int y[9];for(int j=0;j<8;++j)y[j]=9*x[j];y[8]=r*x[i];sort(y,y+9);if(adjacent_find(y,y+9)!=y+9)continue;++extend_candidates;connected(y,true);}}
int main(){p2[0]=p3[0]=1;for(int i=1;i<19;++i)p2[i]=2*p2[i-1];for(int i=1;i<10;++i)p3[i]=3*p3[i-1];for(int m=82;m<=L;++m)if(gcd(m,210)==1)for(int d=m;d<=L;d+=m)divisors[d].push_back(m);unordered_set<U,Hash>S{0};for(int k=1;k<=9;++k){unordered_set<U,Hash>T;for(U z:S){Pt a[10];decode(z,k,a);int x[10];values(a,k,x);if(k<9){int h=bound(x,k);if(k==8&&h>=36)extension(x);for(int i=0;i<k;++i)for(auto d:D){Pt y{a[i].a+d.a,a[i].b+d.b};bool present=false;for(int j=0;j<k;++j)if(a[j].a==y.a&&a[j].b==y.b)present=true;if(!present){Pt b[10];copy(a,a+k,b);b[k]=y;T.insert(canon(b,k+1));}}}else connected(x);}cout<<"k="<<k<<" shapes="<<S.size()<<" generic="<<f[k]<<" tested="<<tested<<" invalid="<<invalid<<" bad="<<bad<<endl;S.swap(T);}
int cnt=0;for(int m=82;m<=L;++m)if(gcd(m,210)==1){int u[10]={};for(int k=1;k<=9;++k)for(int j=1;j<=min(k,7);++j)u[k]=max(u[k],u[k-j]+max(f[j],fm[j][m]));if(u[9]>=36){++cnt;cout<<"DISCONNECTED m="<<m<<" F=";for(int k=1;k<=8;++k)cout<<max(f[k],fm[k][m])<<",";cout<<" U="<<u[9]<<"\n";}}cout<<"connected tests="<<tested<<" invalid="<<invalid<<" bad="<<bad<<" disconnected exceptions="<<cnt<<endl;cout<<"extension shapes="<<extend_shapes<<" candidates="<<extend_candidates<<" tested="<<extend_tested<<" invalid="<<extend_invalid<<" bad="<<extend_bad<<endl;return bad>0||extend_bad>0||cnt>0;}
