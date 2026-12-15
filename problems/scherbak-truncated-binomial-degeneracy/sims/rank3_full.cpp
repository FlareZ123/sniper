#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
constexpr int P=65521;
static int inv[P];
using V=vector<int>;
int mul(int a,int b){return (unsigned long long)a*b%P;}
int sub(int a,int b){int x=a-b;return x<0?x+P:x;}
int add(int a,int b){int x=a+b;return x>=P?x-P:x;}
void trim(V &a){while(!a.empty()&&!a.back())a.pop_back();}
V difference(const V &a,const V &b){V c(max(a.size(),b.size())-1);for(int i=1;i<(int)max(a.size(),b.size());++i)c[i-1]=sub(i<(int)a.size()?a[i]:0,i<(int)b.size()?b[i]:0);trim(c);return c;}
int gcddeg(V a,V b){if(a.size()<b.size())swap(a,b);while(b.size()>1){int q=inv[b.back()];for(int k=(int)a.size()-(int)b.size();k>=0;--k){int c=mul(a[k+b.size()-1],q);if(c)for(int j=0;j<(int)b.size()-1;++j)a[k+j]=sub(a[k+j],mul(c,b[j]));a[k+b.size()-1]=0;}trim(a);swap(a,b);}return b.empty()?(int)a.size()-1:0;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):3,hi=argc>2?atoi(argv[2]):50;inv[1]=1;for(int a=2;a<P;++a)inv[a]=P-mul(P/a,inv[P%a]);long long tested=0,hits=0,pairs=0,pairhits=0;for(int d=lo;d<=hi;++d){vector<V> H(d);for(int m=0;m<d;++m){H[m].resize(m+1);H[m][0]=inv[d];for(int j=1;j<=m;++j)H[m][j]=mul(H[m][j-1],mul(m-j+1,inv[d-j]));}
 for(int a=0;a<d;++a)for(int b=a+1;b<d;++b){++pairs;int g=gcddeg(H[a],H[b]);if(g>0){++pairhits;printf("PAIRHIT %d %d %d degree %d\n",d,a,b,g);}}
 vector<vector<V>> diff(d,vector<V>(d));for(int a=0;a<d;++a)for(int b=a+1;b<d;++b)diff[a][b]=difference(H[b],H[a]);
 for(int a=0;a<d;++a)for(int b=a+1;b<d;++b)for(int c=b+1;c<d;++c){++tested;int g=gcddeg(diff[a][b],diff[b][c]);if(g>0){++hits;printf("HIT %d %d %d %d degree %d\n",d,a,b,c,g);}}
 if(d%10==0)fprintf(stderr,"d=%d tested=%lld hits=%lld\n",d,tested,hits);}
 printf("TOTAL %lld %lld PAIRS %lld %lld\n",tested,hits,pairs,pairhits);}
