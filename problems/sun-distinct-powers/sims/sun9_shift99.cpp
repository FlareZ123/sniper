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
const int N=7,L=8*16384;
struct Pt{int a,b;};struct Ratio{int r,s,e;};
const Pt D[]={{1,0},{-1,0},{1,-1},{-1,1},{2,-1},{-2,1}};
const Ratio R[]={{2,1,2},{1,2,2},{3,2,1},{2,3,1},{4,3,1},{3,4,1}};
vector<int> divisors[L+1];int f[9],fm[9][L+1],extra[L+1];vector<int> touched;
long long tested=0,bad=0,invalid=0;
int p2[16],p3[9];
void decode(U z,int k,Pt *a){for(int i=k-1;i>=0;--i){int q=z&127;z>>=7;a[i]={q/8,q%8};}assert(z==0);}
U canon(Pt *a,int k){int ma=100,mb=100;for(int i=0;i<k;++i){ma=min(ma,a[i].a);mb=min(mb,a[i].b);}int q[9];for(int i=0;i<k;++i){int x=a[i].a-ma,y=a[i].b-mb;assert(x<16&&y<8);q[i]=x*8+y;}sort(q,q+k);U z=0;for(int i=0;i<k;++i)z=z*128+q[i];return z;}
void values(Pt*a,int k,int*x){for(int i=0;i<k;++i){x[i]=p2[a[i].a]*p3[a[i].b];assert(x[i]<=16384);}sort(x,x+k);}
bool dfs(int m,int *x,int *used,int i,int mask){if(i==N)return true;for(int j=0;j<N;++j)if(!(mask>>j&1)){int v=(i+1)*x[j]%m;bool ok=true;for(int h=0;h<i;++h)if(used[h]==v){ok=false;break;}if(ok){used[i]=v;if(dfs(m,x,used,i+1,mask|(1<<j)))return true;}}return false;}
void bound(int*x,int k){int base=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j)for(auto [r,s,e]:R){int d=abs(r*x[i]-s*x[j]);if(!d)base+=e;else for(int m:divisors[d]){if(!extra[m])touched.push_back(m);extra[m]+=e;}}f[k]=max(f[k],base);for(int m:touched){fm[k][m]=max(fm[k][m],base+extra[m]);extra[m]=0;}touched.clear();}
int main(){p2[0]=p3[0]=1;for(int i=1;i<16;++i)p2[i]=2*p2[i-1];for(int i=1;i<9;++i)p3[i]=3*p3[i-1];for(int m=65;m<=L;++m)if(gcd(m,210)==1)for(int d=m;d<=L;d+=m)divisors[d].push_back(m);unordered_set<U>S{0};for(int k=1;k<=7;++k){unordered_set<U>T;for(U z:S){Pt a[9];decode(z,k,a);int x[9];values(a,k,x);bound(x,k);if(k<7){for(int i=0;i<k;++i)for(auto d:D){Pt y{a[i].a+d.a,a[i].b+d.b};bool present=false;for(int j=0;j<k;++j)if(a[j].a==y.a&&a[j].b==y.b)present=true;if(!present){Pt b[9];copy(a,a+k,b);b[k]=y;T.insert(canon(b,k+1));}}}}cout<<"k="<<k<<" shapes="<<S.size()<<" generic="<<f[k]<<" tested="<<tested<<" invalid="<<invalid<<" bad="<<bad<<endl;S.swap(T);}
int cnt=0;for(int m=65;m<=L;++m)if(gcd(m,210)==1){int u[9]={};for(int k=1;k<=7;++k)for(int j=1;j<=min(k,7);++j)u[k]=max(u[k],u[k-j]+max(f[j],fm[j][m]));if(u[7]>=21){++cnt;cout<<"DISCONNECTED m="<<m<<" F=";for(int k=1;k<=7;++k)cout<<max(f[k],fm[k][m])<<",";cout<<" U="<<u[7]<<"\n";}}cout<<"connected tests="<<tested<<" invalid="<<invalid<<" bad="<<bad<<" disconnected exceptions="<<cnt<<endl;return cnt>0;}
