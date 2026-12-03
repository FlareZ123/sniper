#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using I=__int128_t; using U=uint64_t; using V=array<long long,8>; using W=array<I,8>;
const int N=150,Q0=8,Q1=3072,Q=Q0*Q1,MASKS=16; const U L=4172636160ULL;
int K,T;
struct Key { unsigned p=0,x=0; U z=0; };
Key add(Key a,Key b){return {a.p^b.p,(a.x+b.x)&255,(a.z+b.z>=L?a.z+b.z-L:a.z+b.z)};}
Key neg(Key a){return {a.p,(-a.x)&255,a.z?L-a.z:0};}
Key diff(Key a,Key b){return {a.p^b.p,(a.x-b.x)&255,a.z>=b.z?a.z-b.z:a.z+L-b.z};}
U pack(Key a){return (a.z<<9)|(a.x<<1)|a.p;}
Key unpack(U a){return {unsigned(a&1),unsigned((a>>1)&255),a>>9};}
int proj(Key a){return int(a.x&7)*Q1+int((2988LL*a.x+1536LL*a.p-19LL*static_cast<long long>(a.z))%Q1+Q1)%Q1;}
int qadd(int a,int b){int x=(a/Q1+b/Q1)&7,y=a%Q1+b%Q1;return x*Q1+(y>=Q1?y-Q1:y);}
int qneg(int a){return ((-(a/Q1))&7)*Q1+((Q1-a%Q1)%Q1);}
I parseI(string s){bool neg=s[0]=='-';I x=0;for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=10*x+(s[i]-'0');}return neg?-x:x;}
struct Type {int r; Key k; int q; W v{};};
vector<Type>A;array<Type,3>E;
struct Rec {U key,mask0,mask1;uint32_t code;uint8_t rank,owner;};
static_assert(sizeof(Rec)==32);
array<vector<Rec>,Q> buckets;
struct Part{int rank=0,owner=0,q=0;Key k{};U mask0=0,mask1=0;vector<int> path;};
U ways[N+1][N+1]{};
long long B[N+1][8]{}, M[N+1][8][N+1]{}, F[N+1][8][N+1]{};
struct Stat{
 U scount=0,visited=0,covered=0,prunes=0,qmatches=0,disjoint=0,ematches=0,budgetpass=0,zeroAE=0,calls=0,nodes=0,leaves=0,hits=0;
 Stat& operator+=(const Stat&o){scount+=o.scount;visited+=o.visited;covered+=o.covered;prunes+=o.prunes;qmatches+=o.qmatches;disjoint+=o.disjoint;ematches+=o.ematches;budgetpass+=o.budgetpass;zeroAE+=o.zeroAE;calls+=o.calls;nodes+=o.nodes;leaves+=o.leaves;hits+=o.hits;return *this;}
};
struct Search{
 Stat s;array<int,N+1> Dcoef{};vector<int> const* lpath=nullptr;vector<int> spath;array<int,3> eshift{};int initial_p=0,initial_n=0;
 void printHit(int p,int n){
  ++s.hits; assert(p==n);
#pragma omp critical
  {cout<<"HIT rank="<<N-p<<" largeA=";for(int r:*lpath)cout<<r<<",";cout<<" smallA=";for(int r:spath)cout<<r<<",";cout<<" E=";for(int x:eshift)cout<<x<<",";cout<<" D=";for(int m=2;m<=N;m++)if(Dcoef[m])cout<<m<<":"<<Dcoef[m]<<",";cout<<"\n";cout.flush();}
 }
 void dfsD(int m,int p,int n,V const&t){
  ++s.nodes;assert(t[1]==p-n);m=min(m,max({7,p,n}));
  for(int j=7;j>=2;j--){if(t[j]>M[m][j][p] || t[j]<-M[m][j][n])return;I z=I(m-j+1)*t[j-1]-I(j)*t[j];if(z>F[m][j][p] || z<-F[m][j][n])return;}
  if(m==7){++s.leaves;V w=t;for(int k=7;k>=1;k--){long long c=w[k];if(c>p/k||c<-(n/k)||(k==1&&c))return;if(c>0)p-=int(c)*k;else n+=int(c)*k;Dcoef[k]=int(c);for(int j=1;j<=k;j++)w[j]-=c*B[k][j];}assert(p==n);for(int j=1;j<=7;j++)assert(w[j]==0);printHit(p,n);return;}
  for(int c=-(n/m);c<=p/m;c++){Dcoef[m]=c;V w=t;for(int j=1;j<=7;j++)w[j]-=c*B[m][j];dfsD(m-1,p-max(c,0)*m,n-max(-c,0)*m,w);}Dcoef[m]=0;
 }
};
array<W,N+1> cols;
vector<int> decode(uint32_t code){vector<int> p;int i=0,b=K/2;U x=code;while(x){--x;bool found=false;for(int j=i;j<T&&A[j].r<=b;j++){int r=A[j].r,ni=j+(r==1);U w=ways[ni][b-r];if(x<w){p.push_back(r);b-=r;i=ni;found=true;break;}x-=w;}assert(found);}return p;}
void complete(Rec const&s,Part const&p,array<int,3> const&h,Search&search){
 int pr=N-p.rank,nr=N-s.rank;for(int i=0;i<3;i++){pr-=max(h[i],0)*E[i].r;nr-=max(-h[i],0)*E[i].r;}if(pr<0||nr<0)return;
 ++search.s.budgetpass;
 if(p.rank==0&&s.rank==0&&h==array<int,3>{0,0,0}){++search.s.zeroAE;return;} // pure formal D: A-only uniqueness at rank 150, witness includes A1
 search.spath=decode(s.code);assert(accumulate(search.spath.begin(),search.spath.end(),0)==s.rank);
 // Orient equal A ranks by lexicographic A parts; if both empty, orient by E tuple.
 if(s.rank==p.rank){if(search.spath>p.path)return;if(search.spath==p.path&&h<array<int,3>{0,0,0})return;}
 W w{};for(int a:search.spath)for(int j=1;j<=7;j++)w[j]+=cols[a][j];for(int a:p.path)for(int j=1;j<=7;j++)w[j]-=cols[a][j];for(int i=0;i<3;i++)for(int j=1;j<=7;j++)w[j]-=I(h[i])*E[i].v[j];
 V t{};for(int j=1;j<=7;j++){assert(w[j]%I(L)==0);I x=w[j]/I(L);assert(x<=numeric_limits<long long>::max()&&x>=numeric_limits<long long>::min());t[j]=(long long)x;}
 assert(t[1]==pr-nr);++search.s.calls;search.lpath=&p.path;search.eshift=h;search.initial_p=pr;search.initial_n=nr;search.Dcoef.fill(0);search.dfsD(max({7,pr,nr}),pr,nr,t);
}
void checkShift(Rec const&s,Part const&p,Search&search){
 Key k=diff(unpack(s.key),p.k);
 // E7 is isolated modulo 55; its allowed interval has width 42 < 55.
 int b=int(k.z%55)*23%55;if(b>27)b-=55;if(abs(b)>N/7||(unsigned(b)&1)!=k.p)return;
 // E6 is isolated modulo 32 by the x coordinate, after removing E7.
 unsigned x=(k.x-64*unsigned(b))&255;if(x&7)return;int a0=int(x/8)*21%32;
 for(int a=a0-32;a<=N/6;a+=32){if(a<-N/6)continue;
  long long w=(static_cast<long long>(k.z)-2956298400LL*a-2471922432LL*b)%static_cast<long long>(L);if(w<0)w+=L;
  if(w%2365440)continue;int c=int(w/2365440)*71%1764;if(c>882)c-=1764;if(abs(c)>N/8)continue;
  // The congruences are necessary and sufficient; recheck every accepted tuple.
  Key e{};for(int i=0;i<3;i++){int h=array<int,3>{a,b,c}[i];Key ek=h>=0?E[i].k:neg(E[i].k);for(int j=0;j<abs(h);j++)e=add(e,ek);}assert(pack(e)==pack(k));
  ++search.s.ematches;complete(s,p,{a,b,c},search);
 }
}
vector<uint8_t> dist;
uint8_t* D(int mask,int i){return dist.data()+(mask*(T+1LL)+i)*Q;}
void addpart(Part&p,Type const&a,int j){p.rank+=a.r;p.k=add(p.k,a.k);p.q=qadd(p.q,a.q);p.path.push_back(a.r);if(a.r<64)p.mask0|=U(1)<<a.r;else if(a.r<128)p.mask1|=U(1)<<(a.r-64);if(j<4)p.owner|=1<<j;}
void small(int i,Part&p,U&scount){
 assert(scount<=numeric_limits<uint32_t>::max());buckets[p.q].push_back({pack(p.k),p.mask0,p.mask1,uint32_t(scount++),uint8_t(p.rank),uint8_t(p.owner)});
 for(int m=0;m<MASKS;m++)if(!(m&p.owner))D(m,T)[p.q]=min<int>(D(m,T)[p.q],p.rank);
 for(int j=i;j<T&&A[j].r<=K/2-p.rank;j++){Part old=p;addpart(p,A[j],j);small(j+(A[j].r==1),p,scount);p=move(old);}
}
void scan(int i,Part&p,Search&search){
 auto&s=search.s;int r=p.rank;
 if(r+D(p.owner,i)[p.q]>K){s.covered+=ways[i][K-r];++s.prunes;return;}
 ++s.visited;
 int maxs=min(r,K-r);auto const&bucket=buckets[p.q];
 for(auto const&a:bucket){if(a.rank>maxs)break;++s.qmatches;if((p.mask0&a.mask0)||(p.mask1&a.mask1))continue;++s.disjoint;checkShift(a,p,search);}
 for(int j=i;j<T&&A[j].r<=K-r;j++){
  const auto&a=A[j];int rank=p.rank,q=p.q,own=p.owner;Key k=p.k;U mask0=p.mask0,mask1=p.mask1;
  addpart(p,a,j);scan(j+(a.r==1),p,search);p.rank=rank;p.q=q;p.owner=own;p.k=k;p.mask0=mask0;p.mask1=mask1;p.path.pop_back();
 }
}
void initD(){
 for(int b=0;b<=N;b++){B[b][0]=1;for(int j=1;j<=7&&j<=b;j++)B[b][j]=B[b-1][j-1]+B[b-1][j];}
 for(int m=7;m<=N;m++)for(int j=2;j<=7;j++)for(int b=0;b<=N;b++){
  M[m][j][b]=(b/m)*B[m][j]+B[b%m][j];long long best=0;for(int k=1;k<=m&&k<=b;k++)best=max(best,F[m][j][b-k]+(m-k)*B[k][j-1]);F[m][j][b]=best;
 }
}
void initDist(){
#pragma omp parallel for schedule(dynamic)
 for(int m=0;m<MASKS;m++){
  for(int i=T-1;i>=0;i--){copy_n(D(m,i+1),Q,D(m,i));auto*d=D(m,i);int dq=qneg(A[i].q),r=A[i].r;vector<char> seen(Q);for(int a=0;a<Q;a++)if(!seen[a]){vector<int>cy;int x=a;do{seen[x]=1;cy.push_back(x);x=qadd(x,dq);}while(x!=a);for(int pass=0;pass<2;pass++)for(int v:cy){int u=qadd(v,dq);d[u]=min<int>(d[u],d[v]+r);}}}
  for(int q=0;q<Q;q++)for(auto const&s:buckets[q])if(!(m&s.owner))assert(D(m,T)[q]<=s.rank);
  for(int i=0;i<T;i++)for(int q=0;q<Q;q++){assert(D(m,i)[q]<=D(m,i+1)[q]);assert(D(m,i)[qadd(q,qneg(A[i].q))]<=D(m,i)[q]+A[i].r);}
 }
}
int main(int argc,char**argv){
 assert(argc==2);K=stoi(argv[1]);assert(4<=K&&K<=150);int nn,kk;U ll;cin>>nn>>kk>>ll;assert(nn==N&&kk==N&&ll==L);
 auto read=[](){Type a;int q0,q1;cin>>a.r>>a.k.p>>a.k.x>>a.k.z>>q0>>q1;assert(cin&&a.k.p<2&&a.k.x<256&&a.k.z<L&&q0>=0&&q0<8&&q1>=0&&q1<Q1);a.q=q0*Q1+q1;assert(proj(a.k)==a.q);for(int j=1;j<=7;j++){string s;cin>>s;a.v[j]=parseI(s);}assert(a.v[1]==I(L)*a.r);return a;};
 for(int i=1;i<=N;i++){Type a=read();assert(a.r==i);cols[i]=a.v;if(i!=3&&i<=K)A.push_back(a);}
 for(int i=0;i<3;i++){E[i]=read();assert(E[i].r==6+i&&E[i].q==0);}
 assert(pack(E[0].k)==pack({0,232,2956298400ULL}));assert(pack(E[1].k)==pack({1,64,2471922432ULL}));assert(pack(E[2].k)==pack({0,0,764037120ULL}));
 assert(gcd(764037120ULL,L)==2365440&&323*71%1764==1&&12*23%55==1&&29*21%32==1);
 T=A.size();assert(T==K-1);for(int b=0;b<=K;b++)ways[T][b]=1;
 U gen[N+1]{};gen[0]=1;for(auto const&a:A){if(a.r==1){for(int i=K;i>=1;i--)gen[i]+=gen[i-1];}else for(int i=a.r;i<=K;i++)gen[i]+=gen[i-a.r];}
 for(int i=T-1;i>=0;i--)for(int b=0;b<=K;b++)ways[i][b]=ways[i+1][b]+(b>=A[i].r?ways[i+(A[i].r==1)][b-A[i].r]:0);
 U gt=0,gs=0;for(int i=0;i<=K;i++){gt+=gen[i];if(i<=K/2)gs+=gen[i];}assert(gt==ways[0][K]);
 dist.assign(MASKS*(T+1LL)*Q,uint8_t(K+1));Part p;U scount=0;small(0,p,scount);assert(p.path.empty()&&scount==gs&&scount==ways[0][K/2]);
#pragma omp parallel for schedule(dynamic,128)
 for(int q=0;q<Q;q++){auto&b=buckets[q];sort(b.begin(),b.end(),[](auto const&a,auto const&b){return a.rank<b.rank;});}
 initD();initDist();cout<<"N="<<N<<" K="<<K<<" small="<<scount<<" full="<<gt<<"\n";cout.flush();
 auto start=chrono::steady_clock::now();Stat total;int nsh=K/2+1;
#pragma omp parallel for schedule(dynamic,1)
 for(int sh=0;sh<2*nsh;sh++){int a=sh/nsh,b=sh%nsh;if(a+2*b>K)continue;Part p;for(int j=0;j<a;j++)addpart(p,A[0],0);for(int j=0;j<b;j++)addpart(p,A[1],1);Search search;scan(2,p,search);U count=ways[2][K-a-2*b];assert(search.s.visited+search.s.covered==count);
#pragma omp critical
 {total+=search.s;cerr<<"shard "<<a<<","<<b<<" count="<<count<<" visit="<<search.s.visited<<" pair="<<search.s.qmatches<<" D="<<search.s.calls<<" hits="<<search.s.hits<<"\n";}}
 assert(total.visited+total.covered==gt);cout<<"visited="<<total.visited<<" covered="<<total.covered<<" prunes="<<total.prunes<<" quotient_matches="<<total.qmatches<<" disjoint="<<total.disjoint<<" E_matches="<<total.ematches<<" rank_pass="<<total.budgetpass<<" pure_D_skipped="<<total.zeroAE<<" D_calls="<<total.calls<<" D_nodes="<<total.nodes<<" D_leaves="<<total.leaves<<" hits="<<total.hits<<"\n";
 cout<<"elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec\n";
}
