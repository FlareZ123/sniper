// Exact enumeration of non-full projection profiles of mass 17+k,
// cap C, whose elementary coefficients E_(k+1),...,E_10 vanish.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
using namespace std;
using U=uint64_t;
constexpr int Q=17,N=10;
int mod(int x){x%=Q;return x<0?x+Q:x;}
int inv[Q],choose[11][11],pw[Q][11];
using Poly=array<int16_t,N+1>;
struct Ent{Poly p; uint32_t code;};
using Lists=array<vector<Ent>,25>;
int K,C,M;
Poly mul(Poly p,int a){for(int i=N;i>0;i--)p[i]=mod(p[i]+a*p[i-1]);return p;}
void ents(const vector<int>&R,int i,int sum,Poly p,uint32_t code,Lists&L,int lo,int hi){
 if(i==(int)R.size()){if(lo<=sum&&sum<=hi)L[sum].push_back({p,code});return;}
 int n=(int)R.size()-i-1;
 for(int w=1;w<=C;w++){p=mul(p,R[i]);int s=sum+w;
  if(s+n>hi||s+C*n<lo)continue;
  ents(R,i+1,s,p,code|(uint32_t(w)<<(3*i)),L,lo,hi);
 }
}
int cf(const Poly&a,const Poly&b,int j){int s=0;for(int i=0;i<=j;i++)s+=a[i]*b[j-i];return mod(s);}
int encode(const Poly&p){int z=0;for(int i=2;i<=K;i++)z=17*z+p[i];return z;}
Poly centered(Poly p){int mu=mod(p[1]*inv[K]);Poly e={};e[0]=1;
 for(int j=1;j<=K;j++){int s=0;for(int i=0;i<=j;i++)s+=choose[K-i][j-i]*p[i]*pw[mod(-mu)][j-i];e[j]=mod(s);}assert(e[1]==0);return e;
}
int canonical(Poly p){p=centered(p);int best=encode(p);for(int a=2;a<Q;a++){Poly e=p;for(int j=2;j<=K;j++)e[j]=mod(p[j]*pw[a][j]);best=min(best,encode(e));}return best;}
int sqsum(const vector<int>&A,const vector<int>&B,uint32_t ca,uint32_t cb){int s=0;for(size_t i=0;i<A.size();i++){int x=(ca>>(3*i))&7;s+=x*x;}for(size_t i=0;i<B.size();i++){int x=(cb>>(3*i))&7;s+=x*x;}return s;}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):6;C=argc>2?atoi(argv[2]):7;assert(1<=K&&K<=7&&1<=C&&C<=7);M=17+K;
 int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):1000000;
 for(int a=1;a<Q;a++)for(int b=1;b<Q;b++)if(a*b%Q==1)inv[a]=b;
 for(int a=0;a<Q;a++){pw[a][0]=1;for(int j=1;j<=10;j++)pw[a][j]=mod(pw[a][j-1]*a);}
 for(int i=0;i<=10;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=(choose[i-1][j-1]+choose[i-1][j])%Q;}
 int SZ=1;for(int i=1;i<K;i++)SZ*=Q;
 vector<int> mn(SZ,1000000),mx(SZ,0),minz(SZ,100),maxz(SZ,0);vector<U> ct(SZ);
 vector<char> seen(1<<Q);U pairs=0,pass=0;int orb=0,vis=0;
 for(int mask=1;mask<(1<<Q);mask++){
  int r=__builtin_popcount((unsigned)mask);if(r<(M+C-1)/C||r>K+6||seen[mask])continue;
  vector<int> R;for(int i=0;i<Q;i++)if(mask>>i&1)R.push_back(i);
  for(int a=1;a<Q;a++)for(int b=0;b<Q;b++){int m=0;for(int x:R)m|=1<<mod(a*x+b);seen[m]=1;}
  int id=orb++;if(id<start||id>=end)continue;vis++;
  int n=r/2;vector<int>A(R.begin(),R.begin()+n),B(R.begin()+n,R.end());Lists L,T;Poly one={};one[0]=1;
  ents(A,0,0,one,0,L,max(n,M-C*(r-n)),min(C*n,M-r+n));
  ents(B,0,0,one,0,T,max(r-n,M-C*n),min(C*(r-n),M-n));
  U pre=pass;
  for(int s=0;s<=M;s++){pairs+=U(L[s].size())*T[M-s].size();for(auto&a:L[s])for(auto&b:T[M-s]){
   bool ok=true;for(int j=K+1;j<=N;j++)if(cf(a.p,b.p,j)){ok=false;break;}if(!ok)continue;
   pass++;Poly p={};p[0]=1;for(int j=1;j<=K;j++)p[j]=cf(a.p,b.p,j);int c=canonical(p);if(argc>5){int mu=mod(p[1]*inv[K]);array<int,Q>n={};for(size_t i=0;i<A.size();i++)n[mod(A[i]-mu)]=(a.code>>(3*i))&7;for(size_t i=0;i<B.size();i++)n[mod(B[i]-mu)]=(b.code>>(3*i))&7;printf("R %d",encode(centered(p)));for(int v:n)printf(" %d",v);puts("");}int ss=sqsum(A,B,a.code,b.code);ct[c]++;mn[c]=min(mn[c],ss);mx[c]=max(mx[c],ss);minz[c]=min(minz[c],Q-r);maxz[c]=max(maxz[c],Q-r);
  }}
  if(id%25==0){fprintf(stderr,"orbit %d r %d pairs %llu pass %llu (+%llu)\n",id,r,(unsigned long long)pairs,(unsigned long long)pass,(unsigned long long)(pass-pre));}
 }
 int distinct=0;for(int c=0;c<SZ;c++)if(ct[c]){distinct++;printf("P %d %d %d %d %d %llu\n",c,mn[c],mx[c],minz[c],maxz[c],(unsigned long long)ct[c]);}
 fprintf(stderr,"DONE k %d cap %d orbits %d visited %d pairs %llu pass %llu distinct %d\n",K,C,orb,vis,(unsigned long long)pairs,(unsigned long long)pass,distinct);
}
