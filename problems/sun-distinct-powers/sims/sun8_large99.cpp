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
using U=uint64_t;
const int N=8,L=8*16384;
struct Pt{int a,b;};struct Ratio{int r,s,e;};
const Pt D[]={{1,0},{-1,0},{0,1},{0,-1},{1,-1},{-1,1},{2,0},{-2,0},{2,-1},{-2,1}};
const Ratio R[]={{2,1,3},{1,2,3},{3,1,1},{1,3,1},{3,2,1},{2,3,1},{4,1,1},{1,4,1},{4,3,1},{3,4,1}};
vector<int> divisors[L+1];int f[9],fm[9][L+1],extra[L+1];vector<int> touched;
long long tested=0,bad=0,invalid=0;
int p2[16],p3[9];
void decode(U z,int k,Pt *a){for(int i=k-1;i>=0;--i){int q=z&127;z>>=7;a[i]={q/8,q%8};}assert(z==0);}
U canon(Pt *a,int k){int ma=100,mb=100;for(int i=0;i<k;++i){ma=min(ma,a[i].a);mb=min(mb,a[i].b);}int q[9];for(int i=0;i<k;++i){int x=a[i].a-ma,y=a[i].b-mb;assert(x<16&&y<8);q[i]=x*8+y;}sort(q,q+k);U z=0;for(int i=0;i<k;++i)z=z*128+q[i];return z;}
void values(Pt*a,int k,int*x){for(int i=0;i<k;++i){x[i]=p2[a[i].a]*p3[a[i].b];assert(x[i]<=16384);}sort(x,x+k);}
bool dfs(int m,int *x,int *used,int i,int mask){if(i==N)return true;for(int j=0;j<N;++j)if(!(mask>>j&1)){int v=(i+1)*x[j]%m;bool ok=true;for(int h=0;h<i;++h)if(used[h]==v){ok=false;break;}if(ok){used[i]=v;if(dfs(m,x,used,i+1,mask|(1<<j)))return true;}}return false;}
void bound(int*x,int k){int base=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j)for(auto [r,s,e]:R){int d=abs(r*x[i]-s*x[j]);if(!d)base+=e;else for(int m:divisors[d]){if(!extra[m])touched.push_back(m);extra[m]+=e;}}f[k]=max(f[k],base);for(int m:touched){fm[k][m]=max(fm[k][m],base+extra[m]);extra[m]=0;}touched.clear();}
long long dis_tested=0,dis_bad=0;
void disconnected(int*x){for(int m:{71,127}){bool distinct=true;for(int i=0;i<7;++i)for(int j=i+1;j<7;++j)if((x[j]-x[i])%m==0)distinct=false;if(!distinct)continue;int W=0;for(int i=0;i<7;++i)for(int j=i+1;j<7;++j)for(int r=1;r<=8;++r)for(int s=1;s<=8;++s)if(r!=s && (r*x[i]-s*x[j])%m==0)++W;if(W+7<56)continue;for(int v=1;v<m;++v){bool valid=true;for(int i=0;i<7;++i){if((v-x[i])%m==0){valid=false;break;}for(auto [r,s,e]:R)if((r*x[i]-s*v)%m==0){valid=false;break;}if(!valid)break;}if(!valid)continue;x[7]=v;++dis_tested;int used[8];if(!dfs(m,x,used,0,0))++dis_bad;}}}
void connected(int*x){int y[N];for(int i=0;i<N;++i)y[i]=(i+1)*x[i];for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)for(int m:divisors[y[j]-y[i]])if(!extra[m]){extra[m]=1;touched.push_back(m);}for(int m:touched){extra[m]=0;bool distinct=true;for(int i=0;i<N;++i)for(int j=i+1;j<N;++j)if((x[j]-x[i])%m==0)distinct=false;if(!distinct){++invalid;continue;}++tested;int used[N];if(!dfs(m,x,used,0,0)){++bad;cerr<<"BAD m="<<m<<" x=";for(int i=0;i<N;++i)cerr<<x[i]<<",";cerr<<"\n";}}touched.clear();}
int main(){p2[0]=p3[0]=1;for(int i=1;i<16;++i)p2[i]=2*p2[i-1];for(int i=1;i<9;++i)p3[i]=3*p3[i-1];for(int m=65;m<=L;++m)if(gcd(m,210)==1)for(int d=m;d<=L;d+=m)divisors[d].push_back(m);unordered_set<U>S{0};for(int k=1;k<=8;++k){unordered_set<U>T;for(U z:S){Pt a[9];decode(z,k,a);int x[9];values(a,k,x);if(k<8){bound(x,k);if(k==7)disconnected(x);for(int i=0;i<k;++i)for(auto d:D){Pt y{a[i].a+d.a,a[i].b+d.b};bool present=false;for(int j=0;j<k;++j)if(a[j].a==y.a&&a[j].b==y.b)present=true;if(!present){Pt b[9];copy(a,a+k,b);b[k]=y;T.insert(canon(b,k+1));}}}else connected(x);}cout<<"k="<<k<<" shapes="<<S.size()<<" generic="<<f[k]<<" tested="<<tested<<" invalid="<<invalid<<" bad="<<bad<<endl;S.swap(T);}
int cnt=0;for(int m=65;m<=L;++m)if(gcd(m,210)==1){int u[9]={};for(int k=1;k<=8;++k)for(int j=1;j<=min(k,7);++j)u[k]=max(u[k],u[k-j]+max(f[j],fm[j][m]));if(u[8]>=28){++cnt;cout<<"DISCONNECTED m="<<m<<" F=";for(int k=1;k<=7;++k)cout<<max(f[k],fm[k][m])<<",";cout<<" U="<<u[8]<<"\n";}}cout<<"connected tests="<<tested<<" invalid="<<invalid<<" bad="<<bad<<" disconnected exceptions="<<cnt<<endl;cout<<"disconnected tests="<<dis_tested<<" bad="<<dis_bad<<endl;return bad>0||dis_bad>0;}
