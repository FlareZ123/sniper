#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <immintrin.h>
using namespace std;
using I=__int128_t; using L=long long; using V=L __attribute__((vector_size(64)));
constexpr int Q=4096,ZMAX=3796,D=49,MC=49,CAP=8;
constexpr L W=1LL<<28,T=1LL<<18,U=4*T*T;
L plo[Q+1][D+1],phi[Q+1][D+1],counts[13][MC+1];
struct Term{int mask,k,c;};
struct Core{int id,p;vector<vector<int>>aut;vector<Term>terms;vector<int>words;bool connected;};
struct M{L lo,hi,E;};
L ceildiv(I a,I b){assert(a>=0&&b>0);return L((a+b-1)/b);}
L sceil(I a,I b){assert(b>0);return a>=0?L((a+b-1)/b):L(a/b);}
M moment(const L* h,int d,int z){L s=0,S=0,m=0,n=0,K=0;for(int j=0;j<=d;j++){
 L u=h[j]*plo[z][j],v=h[j]*phi[z][j];s+=u;S+=v;m+=u*j;n+=v*j;K+=v*j*(j+1);
 }assert(s>0);L lo=L(I(T)*m/S),hi=ceildiv(I(T)*n,s),e=ceildiv(I(T)*K,s)*T-lo*lo;assert(0<=lo&&lo<=hi&&hi<50*T&&0<=e);return {lo,hi,e};}
L mix(M x,M y){L s=y.hi-x.lo;return 4*max(x.E,y.E)+s*s;}
M cm[23][Q+1];
L cyclebound(int d,int a,int b){L C=-(1LL<<60);for(int l=7;l<=min(22,51-d);l++)C=max(C,mix(cm[l][a],cm[l][b])-U*(l-2));return C;}
bool safe(L v,int a){return I(v)*(Q-a)*(Q-a)<I(U)*Q*Q;}
struct Rat{int n,d;};
bool lessr(Rat a,Rat b){return L(a.n)*b.d<L(b.n)*a.d;}
M refmoment(int d,int z,Rat q){I wl=W,wh=W,dl=W,dh=W,ml=0,mh=0,kh=0;for(int j=1;j<d;j++){
 Rat v=j==1?Rat{5,1}:lessr(q,{j+4,j})?q:Rat{j+4,j};
 wl=wl*z/Q;wh=ceildiv(wh*z,Q);wl=wl*v.n/v.d;wh=ceildiv(wh*v.n,v.d);
 dl+=wl;dh+=wh;ml+=wl*j;mh+=wh*j;kh+=wh*j*(j+1);
 }L lo=L(I(T)*ml/dh),hi=ceildiv(I(T)*mh,dl),K=ceildiv(I(T)*kh,dl);assert(hi<50*T);return {lo,hi,T*K-lo*lo};}
struct Band{int a,b;L C;};vector<Band> bands[50];
void init(){
 for(int z=0;z<=Q;z++){plo[z][0]=phi[z][0]=W;for(int j=1;j<=D;j++){plo[z][j]=plo[z][j-1]*z/Q;phi[z][j]=(phi[z][j-1]*z+Q-1)/Q;}}
 L h[50];fill(h,h+50,1);for(int l=7;l<=22;l++)for(int z=0;z<=ZMAX;z++)cm[l][z]=moment(h,l-2,z);
 counts[0][0]=1;for(int p=1;p<=12;p++)for(int u=0;u<=MC;u++)for(int x=0;x<=min(CAP,u);x++)counts[p][u]+=counts[p-1][u-x];
 for(int d=4;d<=44;d++){
  vector<Rat> qs;for(int i=0;i<=384;i++)qs.push_back({i,128});for(int j=2;j<d;j++)qs.push_back({j+4,j});sort(qs.begin(),qs.end(),lessr);qs.erase(unique(qs.begin(),qs.end(),[](Rat a,Rat b){return !lessr(a,b)&&!lessr(b,a);}),qs.end());
  int lo=ZMAX,hi=0,cells=0;
  for(int a=0;a<ZMAX;a+=16){int b=min(a+16,ZMAX);L C=cyclebound(d,a,b);if(C<=0)continue;bool pass=true;M al=refmoment(d,a,qs[0]),bl=refmoment(d,b,qs[0]);
   for(int k=1;k<(int)qs.size();k++){M ah=refmoment(d,a,qs[k]),bh=refmoment(d,b,qs[k]);L l=min({al.lo,bl.lo,ah.lo,bh.lo}),u=max({al.hi,bl.hi,ah.hi,bh.hi}),E=max({al.E,bl.E,ah.E,bh.E});if(!safe(4*E+(u-l)*(u-l)+C-U*d,a)){pass=false;break;}al=ah;bl=bh;}
   if(!pass){lo=min(lo,a);hi=max(hi,b);++cells;}
  }
  if(hi>lo){int w=(hi-lo+3)/4;for(int a=lo;a<hi;a+=w){int b=min(hi,a+w);L C=cyclebound(d,a,b);if(C>0)bands[d].push_back({a,b,C});}}
  assert(bands[d].size()<=4);cout<<"BAND "<<d<<' '<<cells;for(auto b:bands[d])cout<<' '<<b.a<<':'<<b.b;cout<<'\n';
 }
}
vector<Core> readcores(const char*path){ifstream in(path);int r,n;in>>r>>n;assert(r==5&&n==67);vector<Core>cs;
 for(int i=0;i<n;i++){Core C;int A,R,B,u;in>>C.id>>C.p>>A>>R>>B;assert(C.id==i&&B==31);for(int j=0;j<C.p;j++)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;
  vector<int> cir;for(int x:C.words){bool min=true;for(int y:C.words)if(x!=y&&(x&y)==y)min=false;if(min)cir.push_back(x);}int v=1;for(;;){int w=v;for(int x:cir)if(x&v)w|=x;if(w==v)break;v=w;}C.connected=v==(1<<C.p)-1;
  // Reorder columns by successive largest symmetry orbits, then by incidence in sparse terms.
  vector<int> order,active(A);iota(active.begin(),active.end(),0);int used=0;while((int)order.size()<C.p){int best=-1,bs=-1,bo=0;for(int j=0;j<C.p;j++)if(!(used>>j&1)){int o=0;for(int a:active)o|=1<<C.aut[a][j];assert(!(o&used));int s=__builtin_popcount(unsigned(o));if(s>bs){best=j;bs=s;bo=o;}}assert(best>=0);for(int j=0;j<C.p;j++)if(bo>>j&1)order.push_back(j);used|=bo;active.erase(remove_if(active.begin(),active.end(),[&](int a){for(int j:order)if(C.aut[a][j]!=j)return true;return false;}),active.end());}
  vector<int> inv(C.p);for(int j=0;j<C.p;j++)inv[order[j]]=j;auto mask=[&](int x){int y=0;for(int j=0;j<C.p;j++)if(x>>j&1)y|=1<<inv[j];return y;};for(auto&a:C.aut){auto b=a;for(int j=0;j<C.p;j++)a[j]=inv[b[order[j]]];}for(auto&t:C.terms)t.mask=mask(t.mask);for(int&x:C.words)x=mask(x);cs.push_back(move(C));
 }
 return cs;}
L burnside(const Core&C,int M){L total=0;for(auto&a:C.aut){int used=0;L f[50]={1};for(int j=0;j<C.p;j++)if(!(used>>j&1)){int k=0,v=j;while(!(used>>v&1)){used|=1<<v;k++;v=a[v];}L g[50]={};for(int s=0;s<=M;s++)if(f[s])for(int x=1;x<=9&&s+k*x<=M;x++)g[s+k*x]+=f[s];copy(g,g+50,f);}total+=f[M];}assert(total%C.aut.size()==0);return total/C.aut.size();}
bool simple(const Core&C,const int*x){for(int w:C.words){if(__builtin_popcount(unsigned(w))>=3)continue;int s=0;while(w){int j=__builtin_ctz(unsigned(w));s+=x[j]+1;w&=w-1;}if(s<3)return false;}return true;}
void poly(const Core&C,const int*x,int M,L*h){fill(h,h+50,0);int S[4096];S[0]=0;for(int m=1;m<(1<<C.p);m++)S[m]=S[m&(m-1)]+x[__builtin_ctz(unsigned(m))]+1;for(auto t:C.terms){int j=S[t.mask]-t.k;assert(j>=0&&j<=M);h[j]+=t.c;}for(int k=0;k<5;k++)for(int j=1;j<=M;j++)h[j]+=h[j-1];assert(h[0]==1&&h[1]==5);L mass=0;for(int j=0;j<=M;j++){assert(h[j]>=0);if(j>=M-5)assert(h[j]==0);mass+=h[j];}assert(mass<=L(M)*(M-1)*(M-2)*(M-3)*(M-4)/120);}
L fnodes=0;bool direct(const L*h,int d,int a,int b,int dep){++fnodes;L C=cyclebound(d,a,b);if(C<=0)return true;M x=moment(h,d,a),y=moment(h,d,b);if(safe(mix(x,y)+C-U*d,a))return true;if(b-a<=1){cerr<<"UNRESOLVED "<<d<<' '<<a<<' '<<b<<'\n';return false;}int m=(a+b)/2;return direct(h,d,a,m,dep+1)&&direct(h,d,m,b,dep+1);}
// All floating arithmetic in this function only proposes a tangent pivot.
vector<int> pivots(const Core&C,int M){int d=M-5,nb=bands[d].size();vector<vector<pair<double,double>>> sample(nb);mt19937 rng(12345+C.id*99+M);int x[12];L h[50];for(int it=0;it<512;it++){
  int u=M-C.p;for(int j=0;j<C.p;j++)x[j]=0;while(u){int j=rng()%C.p;if(x[j]<CAP){++x[j];--u;}}if(!simple(C,x))continue;poly(C,x,M,h);
  for(int k=0;k<nb;k++){auto b=bands[d][k];for(int a:{b.a,b.b}){double z=double(a)/Q,w=1,H=0,m=0,K=0;for(int j=0;j<d;j++,w*=z){double v=h[j]*w;H+=v;m+=v*j;K+=v*j*(j+1);}m/=H;double s=K/H-m*m,margin=d+pow(double(Q)/(Q-b.a),2)-double(b.C)/U-s;sample[k].push_back({m,margin});}}
 }
 vector<int> ans;for(auto &v:sample){int best=0;double score=1e100;for(int t=0;t<=4*d;t++){double f=-1e100;for(auto [m,c]:v)f=max(f,pow(t/4.-m,2)-c);if(f<score){score=f;best=t;}}ans.push_back(best);}return ans;}
L bin5(int t){return L(t+4)*(t+3)*(t+2)*(t+1)/24;}
V vmax(V a,V b){return (V)_mm512_max_epi64((__m512i)a,(__m512i)b);}V vmin(V a,V b){return (V)_mm512_min_epi64((__m512i)a,(__m512i)b);}bool nonpos(V a){return _mm512_cmpgt_epi64_mask((__m512i)a,_mm512_setzero_si512())==0;}
struct Table{int m,lo,hi;vector<V>v;};
struct Run{const Core&C;int M,d,p;int x[12]={};int total;vector<int>act[13];L bulk=0,point=0,fall=0,bad=0,unres=0,nodes=0;int maxn=0;vector<int> piv;
 Run(const Core&cc,int mm):C(cc),M(mm),d(mm-5),p(cc.p),total(mm-cc.p){}
 bool select(int f,int v,const vector<int>&a,vector<int>&b){x[f]=v;b.clear();for(int k:a){auto &q=C.aut[k];bool good=false;for(int i=0;i<=f;i++){int j=q[i];if(j>f)break;if(x[i]<x[j]){good=true;break;}if(x[i]>x[j])return false;}if(!good)b.push_back(k);}return true;}
 L count(int f,int u,const vector<int>&a){int n=p-f;if(a.empty())return counts[n][u];if(n==0){assert(u==0);return 1;}L t=0;auto &b=act[f+1];for(int v=max(0,u-CAP*(n-1));v<=min(CAP,u);v++)if(select(f,v,a,b))t+=count(f+1,u-v,b);return t;}
 V rows[50]{};
 vector<Table> root(){piv=pivots(C,M);int row=0;for(int k=0;k<(int)bands[d].size();k++){auto B=bands[d][k];int t=piv[k];for(int z:{B.a,B.b}){L w[50]={};I den=I(16)*U*(Q-B.a)*(Q-B.a);for(int j=0;j<d;j++){I znum=I(U)*(Q-B.a)*(Q-B.a)*(L(4*j-t)*(4*j-t)+16*(j-d)+1)+I(16)*B.C*(Q-B.a)*(Q-B.a)-I(16)*U*Q*Q;w[j]=sceil(znum*(znum>=0?phi[z][j]:plo[z][j]),den*(1<<8));}for(int g=0;g<d;g++){I s=0;for(int j=g;j<d;j++)s+=I(bin5(j-g))*w[j];assert(s>-(I(1)<<60)&&s<(I(1)<<60));rows[g][row]=L(s);}++row;}}
 L norm=0,mx=0;for(auto t:C.terms)norm+=abs(t.c);for(int g=0;g<d;g++)for(int k=0;k<8;k++)mx=max(mx,abs(rows[g][k]));assert(I(mx)*norm*(10*MC+20)<(I(1)<<62));
 vector<Table> a(1<<(p-1));for(int m=0;m<(int)a.size();m++){int k=__builtin_popcount(unsigned(m)),lo=max(0,total-CAP*(p-k)),hi=min(total,CAP*k);a[m]={m,lo,hi,vector<V>(hi-lo+1)};}
 for(auto t:C.terms){bool rev=t.mask>>(p-1)&1;int m=rev?((1<<p)-1)^t.mask:t.mask;auto &b=a[m];int k=__builtin_popcount(unsigned(m));for(int u=b.lo;u<=b.hi;u++){int g=(rev?M-u-k:u+k)-t.k;assert(g>=0&&g<=M);if(g<d)b.v[u-b.lo]+=rows[g]*t.c;}}
 // Keep dense mask indexing; a zero table is cheap and simplifies conditioning.
 return a;}
 static V get(const Table&t,int s){assert(s>=t.lo&&s<=t.hi);return t.v[s-t.lo];}
 vector<Table> child(const vector<Table>&a,int n,int u,int v){vector<Table>b(a.size()/2);for(int m=0;m<(int)b.size();m++){int k=__builtin_popcount(unsigned(m)),lo=max(0,u-CAP*(n-k)),hi=min(u,CAP*k);b[m]={m,lo,hi,vector<V>(hi-lo+1)};for(int s=lo;s<=hi;s++)b[m].v[s-lo]=get(a[2*m],s)+get(a[2*m+1],s+v);}return b;}
 bool upper(const vector<Table>&a,int n,int u){V s{};for(auto&t:a){V m=t.v[0];for(int j=1;j<(int)t.v.size();j++)m=vmax(m,t.v[j]);s+=m;}if(nonpos(s))return true;if(n<5)return false;
  // Secant affine support: integer slopes are proposals; all maxima and simplex optimization exact.
  V z{},sl[12]{};for(auto&t:a){int w=t.hi-t.lo;if(!w){z+=t.v[0];continue;}V b;for(int r=0;r<8;r++)b[r]=(t.v.back()[r]-t.v[0][r])/w;V v=t.v[0]-b*t.lo;for(int j=1;j<=w;j++)v=vmax(v,t.v[j]-b*(t.lo+j));z+=v;int m=t.m;while(m){int i=__builtin_ctz(unsigned(m));sl[i]+=b;m&=m-1;}}
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){V a=vmax(sl[i],sl[j]),b=vmin(sl[i],sl[j]);sl[i]=a;sl[j]=b;}int left=u;for(int i=0;i<n&&left;i++){int v=min(CAP,left);z+=sl[i]*v;left-=v;}return nonpos(z);
 }
 void exact(){if(!simple(C,x)){++bad;return;}++fall;L h[50];poly(C,x,M,h);for(auto B:bands[d])if(!direct(h,d,B.a,B.b,0)){++unres;cerr<<"FAIL "<<C.id<<' '<<M;for(int i=0;i<p;i++)cerr<<' '<<x[i]+1;cerr<<'\n';return;}}
 void rec(const vector<Table>&a,int f,int u,const vector<int>&active){++nodes;int n=p-f;assert(n>=1&&u>=0&&u<=CAP*n);
  if(n>=3&&upper(a,n,u)){bulk+=count(f,u,active);return;}
  if(n==3){auto &b=act[f+1];auto &c=act[f+2];auto &e=act[f+3];for(int v=max(0,u-2*CAP);v<=min(CAP,u);v++)if(select(f,v,active,b)){for(int w=max(0,u-v-CAP);w<=min(CAP,u-v);w++)if(select(f+1,w,b,c)&&select(f+2,u-v-w,c,e)){V z=get(a[0],0)+get(a[1],v)+get(a[2],w)+get(a[3],v+w);if(nonpos(z))++point;else exact();}}return;}
  auto &b=act[f+1];for(int v=max(0,u-CAP*(n-1));v<=min(CAP,u);v++)if(select(f,v,active,b)){auto t=child(a,n-1,u-v,v);rec(t,f+1,u-v,b);}
 }
 void go(){L expect=burnside(C,M);if(!expect){cout<<"EMPTY "<<C.id<<' '<<M<<'\n';return;}if(bands[d].empty()){cout<<"PASS "<<C.id<<' '<<M<<' '<<expect<<' '<<expect<<" 0 0 0 0 0\n";return;}auto a=root();for(int j=0;j<(int)C.aut.size();j++){bool id=true;for(int k=0;k<p;k++)if(C.aut[j][k]!=k)id=false;if(!id)act[0].push_back(j);}L old=fnodes;rec(a,0,total,act[0]);assert(bulk+point+fall+bad==expect);cout<<"PASS "<<C.id<<' '<<M<<' '<<expect<<' '<<bulk<<' '<<point<<' '<<fall<<' '<<bad<<' '<<unres<<' '<<fnodes-old<<' '<<nodes<<" piv";for(int v:piv)cout<<' '<<v;cout<<endl;assert(!unres);}
};
int main(int argc,char**argv){assert(argc>=3);init();auto cs=readcores(argv[1]);int id=stoi(argv[2]),mlo=argc>3?stoi(argv[3]):9,mhi=argc>4?stoi(argv[4]):49;auto&C=cs.at(id);assert(C.connected);cout<<"CORE "<<id<<' '<<C.p<<' '<<C.aut.size()<<endl;for(int M=max({mlo,C.p,9});M<=min(mhi,9*C.p);M++){Run r(C,M);r.go();}cout<<"DONE "<<id<<endl;}
