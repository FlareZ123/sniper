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
using I=int64_t;using W=__int128_t;using V=array<I,7>;using VW=array<W,7>;
constexpr int N=150,L=1018710,T=150,MASKS=8;
int K,smalllim;
int r[T],ex[T],z[T]; VW B[T];
I C[N+1][8],M[T+1][N+1],F[N+1][8][N+1]; V A[N+1];
W maxB7[N+1],maxSide7[N+1];
struct Rec { I h7,h6,h5; uint32_t code,meta; };
vector<vector<Rec>> small(L);vector<uint8_t> dist(MASKS*(T+1LL)*L);
uint8_t *D(int mask,int i){return dist.data()+(mask*(T+1LL)+i)*L;}
struct Part{array<uint8_t,38> ts{};array<uint64_t,3> bits{};int rank=0,len=0,mask=0; VW b{};};
struct Stat{I visited=0,cutmod=0,cuthigh=0,covered=0,win=0,pairs=0,rankpass=0,highpass=0,disjoint=0,range=0,Asearch=0,anodes=0,aprune=0,leaves=0,hits=0,pureA=0;
Stat&operator+=(const Stat&o){visited+=o.visited;cutmod+=o.cutmod;cuthigh+=o.cuthigh;covered+=o.covered;win+=o.win;pairs+=o.pairs;rankpass+=o.rankpass;highpass+=o.highpass;disjoint+=o.disjoint;range+=o.range;Asearch+=o.Asearch;anodes+=o.anodes;aprune+=o.aprune;leaves+=o.leaves;hits+=o.hits;pureA+=o.pureA;return *this;}};
I ns=0;
W readW(){string s;cin>>s;W x=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=10*x+s[i]-'0';}return neg?-x:x;}
I floorL(W x){W q=x/L;if(x%L<0)--q;assert(q>=numeric_limits<I>::min()&&q<=numeric_limits<I>::max());return I(q);}
int negz(int x){return x?L-x:0;}
int addz(int x,int y){x+=y;return x>=L?x-L:x;}
void push(Part&p,int t){assert(p.len<(int)p.ts.size());p.ts[p.len++]=t;p.rank+=r[t];p.bits[t/64]|=uint64_t(1)<<(t%64);if(t<3)p.mask|=1<<t;for(int j=0;j<7;j++)p.b[j]+=B[t][j];}
void pop(Part&p,int t,uint64_t old,int oldmask){p.bits[t/64]=old;p.rank-=r[t];--p.len;p.mask=oldmask;for(int j=0;j<7;j++)p.b[j]-=B[t][j];}
void relax(uint8_t*d,int g,int cost){if(!g||cost>K)return;int n=gcd(L,g),len=L/n;for(int s=0;s<n;s++){int x=s;for(int k=0;k<2*len;k++){int y=x+g;if(y>=L)y-=L;int a=d[x]+cost;if(a<d[y])d[y]=a;x=y;}assert(x==s);}}
void build(){
#pragma omp parallel for schedule(dynamic)
 for(int mask=0;mask<MASKS;mask++){
  for(int i=T-1;i>=0;i--){copy_n(D(mask,i+1),L,D(mask,i));relax(D(mask,i),z[i],r[i]);}
  for(int i=0;i<T;i++){auto d=D(mask,i),next=D(mask,i+1);for(int x=0;x<L;x++){int y=addz(x,z[i]);assert(d[x]<=next[x]);assert(d[y]<=int(d[x])+r[i]);}assert(d[0]==0);}
 }
}
I U(int b,int m,int j){return (b/m)*C[m][j]+C[b%m][j];}
struct Search{
 Stat s;array<int,N+1> coef{};Part const* big=nullptr;Part const* little=nullptr;
 void hit(int p,int n){assert(p==n);++s.hits;
#pragma omp critical
 {cout<<"HIT rank="<<N-p<<" A=";for(int i=1;i<=N;i++)if(coef[i])cout<<i<<":"<<coef[i]<<",";cout<<" big=";for(int i=0;i<big->len;i++){int j=big->ts[i];cout<<(ex[j]?'E':'D')<<r[j]<<",";}cout<<" small=";for(int i=0;i<little->len;i++){int j=little->ts[i];cout<<(ex[j]?'E':'D')<<r[j]<<",";}cout<<"\n";cout.flush();}
 }
 void solve(int m,int p,int n,const V&t){
  ++s.anodes;assert(t[0]==p-n);m=min(m,max(7,max(p,n)));
  for(int j=7;j>=2;j--)if(t[j-1]>U(p,m,j)||t[j-1]<-U(n,m,j)){++s.aprune;return;}
  for(int j=7;j>=2;j--){I f=(m-j+1)*t[j-2]-j*t[j-1];if(f>F[m][j][p]||f<-F[m][j][n]){++s.aprune;return;}}
  if(m==7){++s.leaves;V d{};for(int j=6;j>=0;j--){I x=t[j];for(int i=j+1;i<7;i++)x-=C[i+1][j+1]*d[i];d[j]=x;int k=j+1;if(x>p/k||x<-n/k)return;coef[k]=int(x);if(x>=0)p-=int(x)*k;else n+=int(x)*k;}hit(p,n);return;}
  coef[m]=0;solve(m-1,p,n,t);for(int sg:{1,-1}){V u=t;int q=sg>0?p:n;for(int k=1;k*m<=q;k++){coef[m]=sg*k;for(int j=0;j<7;j++)u[j]-=sg*A[m][j];solve(m-1,p-(sg>0?k*m:0),n-(sg<0?k*m:0),u);}}coef[m]=0;
 }
};
void genSmall(int i,int q,Part&p){assert(ns<=numeric_limits<uint32_t>::max());small[q].push_back({floorL(p.b[6]),floorL(p.b[5]),floorL(p.b[4]),uint32_t(ns++),uint32_t(p.rank|(p.mask<<8))});for(int mask=0;mask<MASKS;mask++)if(!(mask&p.mask)){auto &d=D(mask,T)[negz(q)];d=min<int>(d,p.rank);}for(int j=i;j<T;j++){if(p.rank+r[j]>smalllim)break;auto old=p.bits[j/64];int om=p.mask;push(p,j);genSmall(j,addz(q,z[j]),p);pop(p,j,old,om);}}
Part decode(uint32_t code){Part p;int i=0,b=smalllim;I x=code;while(x){--x;bool found=false;for(int j=i;j<T&&r[j]<=b;j++){I w=M[j][b-r[j]];if(x<w){push(p,j);b-=r[j];i=j;found=true;break;}x-=w;}assert(found);}return p;}
void compare(const Rec&a,const Part&b,int hi,I b7,I b6,I b5,Search&search){auto&s=search.s;++s.pairs;int ar=a.meta&255;if(ar>hi)return;++s.rankpass;if((a.meta>>8)&b.mask)return;int p=N-b.rank,n=N-ar;I t7=a.h7-b7,t6=a.h6-b6,t5=a.h5-b5;
 if(t7<-C[n][7]||t7>C[p][7]||t6<-C[n][6]||t6>C[p][6]||t5<-C[n][5]||t5>C[p][5])return;
 int m=max(7,max(p,n));I f7=(m-6)*t6-7*t7,f6=(m-5)*t5-6*t6;if(f7>F[m][7][p]||f7<-F[m][7][n]||f6>F[m][6][p]||f6<-F[m][6][n])return;++s.highpass;
 if(ar==0&&b.rank==0){++s.pureA;return;}
 Part aa=decode(a.code);assert(aa.rank==ar&&aa.mask==(int)(a.meta>>8)&&floorL(aa.b[6])==a.h7&&floorL(aa.b[5])==a.h6&&floorL(aa.b[4])==a.h5);
 for(int j=0;j<3;j++)if(aa.bits[j]&b.bits[j])return;
 if(ar==b.rank&&!lexicographical_compare(aa.ts.begin(),aa.ts.begin()+aa.len,b.ts.begin(),b.ts.begin()+b.len))return;++s.disjoint;
 V t{};for(int j=6;j>=0;j--){W x=aa.b[j]-b.b[j];assert(x%L==0);x/=L;if(j==0)assert(x==p-n);if(x<-C[n][j+1]||x>C[p][j+1]){++s.range;return;}t[j]=I(x);}assert(t[6]==t7&&t[5]==t6&&t[4]==t5);++s.Asearch;search.big=&b;search.little=&aa;search.coef.fill(0);search.solve(m,p,n,t);
}
void genLarge(int i,int q,Part&p,Search&search){auto&s=search.s;int br=p.rank; if(D(p.mask,i)[negz(q)]>K-br){++s.cutmod;s.covered+=M[i][K-br];return;}int ah=min(smalllim,K-br);if(ah<0||p.b[6]-W(L)*(N-br)>maxSide7[ah]){++s.cuthigh;s.covered+=M[i][K-br];return;}++s.visited;
 int hi=min({br,K-br,smalllim});if(hi>=0&&!small[q].empty()){I b7=floorL(p.b[6]),b6=floorL(p.b[5]),b5=floorL(p.b[4]);auto &v=small[q];I low=b7-C[N][7],high=b7+C[N-br][7];auto a=lower_bound(v.begin(),v.end(),low,[](const Rec&x,I h){return x.h7<h;});auto e=upper_bound(a,v.end(),high,[](I h,const Rec&x){return h<x.h7;});++s.win;for(;a!=e;++a)compare(*a,p,hi,b7,b6,b5,search);}
 for(int j=i;j<T;j++){if(br+r[j]>K)break;auto old=p.bits[j/64];int om=p.mask;push(p,j);genLarge(j,addz(q,z[j]),p,search);pop(p,j,old,om);}}
int main(int argc,char**argv){assert(argc==2);K=stoi(argv[1]);assert(4<=K&&K<=149);smalllim=K/2;int n,l,t;cin>>n>>l>>t;assert(n==N&&l==L&&t==T);for(int i=0;i<T;i++){cin>>r[i]>>ex[i]>>z[i];for(int j=0;j<7;j++)B[i][j]=readW();assert(B[i][0]==W(L)*r[i]);assert((B[i][6]%L+L)%L==z[i]);assert(B[i][6]>=-W(L)*r[i]);assert(i==0||r[i]>=r[i-1]);}assert(r[0]==4&&r[1]==5&&r[2]==6&&ex[2]==0);
 C[0][0]=1;for(int i=1;i<=N;i++){C[i][0]=1;for(int j=1;j<=7;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int i=1;i<=N;i++)for(int j=1;j<=7;j++)A[i][j-1]=C[i][j];for(int b=0;b<=N;b++)M[T][b]=1;for(int i=T-1;i>=0;i--)for(int b=0;b<=N;b++)M[i][b]=M[i+1][b]+(b>=r[i]?M[i][b-r[i]]:0);
 for(int m=7;m<=N;m++)for(int j=2;j<=7;j++)for(int b=1;b<=N;b++)for(int k=1;k<=min(m,b);k++)F[m][j][b]=max(F[m][j][b],F[m][j][b-k]+(m-k)*C[k][j-1]);
 W bad=-((W)1<<100);maxB7[0]=0;maxSide7[0]=W(L)*C[N][7];for(int b=1;b<=N;b++){maxB7[b]=bad;for(int i=0;i<T&&r[i]<=b;i++)if(maxB7[b-r[i]]!=bad)maxB7[b]=max(maxB7[b],maxB7[b-r[i]]+B[i][6]);maxSide7[b]=max(maxSide7[b-1],maxB7[b]+W(L)*C[N-b][7]);}
 fill(dist.begin(),dist.end(),uint8_t(K+1));Part p;genSmall(0,0,p);assert(ns==M[0][smalllim]);cerr<<"small "<<ns<<" universe "<<M[0][K]<<" record "<<sizeof(Rec)<<'\n';
 I g[N+1]{};g[0]=1;for(int i=0;i<T;i++)for(int b=r[i];b<=K;b++)g[b]+=g[b-r[i]];assert(accumulate(g,g+K+1,I(0))==M[0][K]);assert(accumulate(g,g+smalllim+1,I(0))==ns);
#pragma omp parallel for schedule(dynamic,1024)
 for(int q=0;q<L;q++){auto&v=small[q];sort(v.begin(),v.end(),[](const Rec&a,const Rec&b){return a.h7<b.h7;});for(const auto&a:v)for(int mask=0;mask<MASKS;mask++)if(!((a.meta>>8)&mask))assert(D(mask,T)[negz(q)]<=(a.meta&255));}
 cerr<<"building ownership distances\n";build();cerr<<"distances ready\n";Stat total;I universe=0;
 auto start=chrono::steady_clock::now();
#pragma omp parallel for schedule(dynamic,1)
 for(int c=0;c<=K/4;c++){Part p;int q=0;for(int j=0;j<c;j++){push(p,0);q=addz(q,z[0]);}Search search;genLarge(1,q,p,search);auto&s=search.s;I count=M[1][K-4*c];assert(s.visited+s.covered==count);
#pragma omp critical
 {total+=s;universe+=count;cerr<<"D4="<<c<<" universe="<<count<<" visit="<<s.visited<<" cutmod="<<s.cutmod<<" cuthigh="<<s.cuthigh<<" pairs="<<s.pairs<<" A="<<s.Asearch<<" Anodes="<<s.anodes<<" hits="<<s.hits<<'\n';}}
 assert(universe==M[0][K]&&total.visited+total.covered==universe);cout<<"N="<<N<<" K="<<K<<" small="<<ns<<" universe="<<universe<<" visited="<<total.visited<<" cutmod="<<total.cutmod<<" cuthigh="<<total.cuthigh<<" covered="<<total.covered<<" windows="<<total.win<<" pairs="<<total.pairs<<" rankpass="<<total.rankpass<<" highpass="<<total.highpass<<" disjoint="<<total.disjoint<<" range="<<total.range<<" A_searches="<<total.Asearch<<" A_nodes="<<total.anodes<<" A_prune="<<total.aprune<<" A_leaves="<<total.leaves<<" pureA="<<total.pureA<<" hits="<<total.hits<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec\n";
}
