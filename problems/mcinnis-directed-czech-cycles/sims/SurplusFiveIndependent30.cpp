// Independent exact necessity census for A45's surplus-five theorem.
// C++17, no external libraries. q=1,2 full positive vertex tuples;
// q=3,4 irreducible heavy/light tuples. Final rank always on ORIGINAL
// binary incidence rows, never on a reduced candidate matrix.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int P=1009, MAXN=9;
int inv[P];
struct Rank {
 int n, r=0; int a[MAXN][MAXN]{};
 explicit Rank(int n):n(n){}
 void add(array<int,MAXN> v){
  for(int j=0;j<n;++j){int x=v[j];if(x==0)continue;
   if(!a[j][j]){int s=inv[x];for(int c=j;c<n;++c)a[j][c]=(v[c]*s)%P;++r;return;}
   for(int c=j;c<n;++c){int y=v[c]-x*a[j][c]%P;v[c]=y<0?y+P:y;}
  }
 }
 void mask(int m){array<int,MAXN> v{};for(int j=0;j<n;++j)v[j]=(m>>j)&1;add(v);}
 void diff(int m,int t){array<int,MAXN> v{};for(int j=0;j<n;++j)v[j]=(((m>>j)&1)-((t>>j)&1)+P)%P;add(v);}
};
int q,n,d,e,L,Hmin;int w[MAXN],cap[MAXN],ss[1<<MAXN];
uint64_t leaves=0, full=0, rankTests=0, globalPass=0;
set<pair<int,int>> ratios;
const int bound[]={1,1,1,2,3,6,14,32,76,195};
const int b4[]={4,10,32,110,55};
int masks[196][1<<MAXN], counts[196],freq[196];
vector<int> allowed;
void ratio(int total){int a=total-q*d, g=gcd(a,d);ratios.emplace(a/g,d/g);++full;}
void direct(int total){
 ++leaves;int g=d;for(int j=0;j<n;++j)g=gcd(g,w[j]);if(g!=1)return;
 int nm=1<<n, nr=0;ss[0]=0;int rows[1<<MAXN];
 for(int m=1;m<nm;++m){int t=ss[m&(m-1)]+w[__builtin_ctz((unsigned)m)];ss[m]=t;if(t==d)rows[nr++]=m;}
 if(nr<n)return;++rankTests;Rank b(n);for(int j=0;j<nr&&b.r<n;++j)b.mask(rows[j]);if(b.r==n){ratio(total);if(q==2&&16*(total-2*d)<d){cout<<"LOW "<<d;for(int j=0;j<n;++j)cout<<' '<<w[j];cout<<" masks";for(int j=0;j<nr;++j)cout<<' '<<rows[j];cout<<'\n';}}
}
void enumerateFull(int i,int lo,int sum){
 if(i==n){if(q*d<sum&&sum<(q+1)*d)direct(sum);return;}
 for(int x=lo;x<=d;++x){if(sum+x+(n-i-1)*d<=q*d)continue;if(sum+(n-i)*x>=(q+1)*d)break;w[i]=x;enumerateFull(i+1,x,sum+x);}
}
void completeCaps(int j,int start,int remaining,int matched,int H,int g){
 if(j==e){int total=remaining+e*d,a=total-q*d,E=(n-2*q)*d-2*a;
  if(a<=0||a>=d||E<0||(e-matched)*d>E||H*d<2*((q-e)*d+a-E)||g!=1)return;
  ++rankTests;Rank b(n);for(int i=0;i<counts[d];++i)b.mask(masks[d][i]);
  for(int t=0;t<e;++t)for(int i=0;i<counts[cap[t]]&&b.r<n;++i)b.mask(masks[cap[t]][i]|(1<<(L+t)));
  if(b.r==n)ratio(total);return;
 }
 for(int i=start;i<(int)allowed.size();++i){int u=allowed[i],left=e-j-1;
  if(remaining-(left+1)*u+e*d<=q*d)break;
  if(remaining-u-left*allowed.back()+e*d>=(q+1)*d)continue;
  int mult=0;for(int k=0;k<j;++k)mult+=cap[k]==u;int m=matched+(mult<freq[u]);
  if(j+1-m>=n-2*q)continue;
  cap[j]=u;completeCaps(j+1,i,remaining-u,m,H,gcd(g,u));
 }
}
void lightTuple(int sum){
 ++leaves;if(sum<d)return;
 int H=0,g=d;fill(freq,freq+d+1,0);for(int j=0;j<L;++j){H+=2*w[j]==d;g=gcd(g,w[j]);++freq[w[j]];}
 int maxcap=(d-1)/2;fill(counts,counts+d+1,0);ss[0]=0;
 for(int m=1;m<(1<<L);++m){int s=ss[m&(m-1)]+w[__builtin_ctz((unsigned)m)];ss[m]=s;if(s==d||s<=maxcap)masks[s][counts[s]++]=m;}
 if(counts[d]==0)return;
 // A rank-L system on light variables must be present in the union of
 // all light-only rows and equal-sum differences, before choosing capacities.
 allowed.clear();int upper=counts[d];for(int u=1;u<=maxcap;++u)if(counts[u]&&(q!=4||freq[u])){allowed.push_back(u);upper+=counts[u]-1;}
 if(upper<L|| (e&&allowed.empty()))return;
 Rank b(L);for(int i=0;i<counts[d];++i)b.mask(masks[d][i]);
 for(int u:allowed)for(int i=1;i<counts[u]&&b.r<L;++i)b.diff(masks[u][i],masks[u][0]);
 if(b.r<L)return;++globalPass;
 completeCaps(0,0,sum,0,H,g);
}
void enumerateLights(int i,int lo,int sum){
 if(i==L){lightTuple(sum);return;}
 int hi=d/2;if(i>=L-Hmin)lo=hi;
 for(int x=lo;x<=hi;++x){if(sum+x+(L-i-1)*hi+e*(d-1)<=q*d)continue;if(sum+(L-i)*x+e*(hi+1)>=(q+1)*d)break;w[i]=x;enumerateLights(i+1,x,sum+x);}
}
int main(int argc,char**argv){
 assert(argc==2);q=atoi(argv[1]);assert(q>=1&&q<=4);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-(P/i)*inv[P%i]%P;
 for(n=q+1;n<=q+5;++n){if(q>=3&&n<=2*q)continue;
  for(d=2;d<=bound[n];++d){if(q<=2){enumerateFull(0,1,0);continue;}
   for(e=0;e<=q;++e){L=n-e;Hmin=max(0,2*(3*q-e-n)+1);if(Hmin>L||(Hmin&&d%2)||(q==4&&d>b4[e]))continue;enumerateLights(0,1,0);}
  }
 }
 cout<<"q="<<q<<" leaves="<<leaves<<" globalPass="<<globalPass<<" rankTests="<<rankTests<<" full="<<full<<" ratios="<<ratios.size()<<'\n';
 for(auto [a,b]:ratios)cout<<a<<'/'<<b<<' ';cout<<'\n';
}
