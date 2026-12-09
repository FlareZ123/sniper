// Exact threshold search for the first partition with convexity index >=7.
// Agent 47, 2026-12-03. No floating point, no external solver.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t; using U=__uint128_t;
constexpr int D=8, BMAX=512, LIM=6;
using V=array<int,D>; using Bits=bitset<BMAX>;
struct Hash { size_t operator()(U k)const { uint64_t x=(uint64_t)k ^ ((uint64_t)(k>>64)*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31); } };
struct P {
 V w{},m{}; int d=0,n=0;
 U key()const {U z=0;for(int i=0;i<d;i++){assert(w[i]<512&&m[i]<16);z=(z<<13)|(w[i]<<4)|m[i];}return z;}
 P remove(int i,bool one)const {P q;for(int j=0;j<d;j++){int c=m[j]-(i==j?(one?1:m[j]):0);if(c){q.w[q.d]=w[j];q.m[q.d++]=c;q.n+=c*w[j];}}return q;}
};
struct Stats {I en=0,gcd=0,side=0,del=0,vertex=0,shortcert=0,walk=0,shortsum=0,shortcircuit=0,high=0,deferred=0,vertex_calls=0,memo=0,lp=0,pivots=0,walkpivots=0,circnodes=0,modzero=0,exactfalse=0;} S;
static void printp(const P&p,ostream&out){out<<p.n<<" [";for(int i=0;i<p.d;i++)out<<(i?",":"")<<p.w[i]<<"x"<<p.m[i];out<<"]";}
static int dot(const V&a,const V&b,int d){int z=0;for(int i=0;i<d;i++)z+=a[i]*b[i];return z;}
static Bits reach(const P&p,int omit=-1){Bits b(1);for(int i=0;i<p.d;i++)if(i!=omit){int w=p.w[i];for(int c=w;c<=p.n;c*=2)b|=b<<c;}return b;}
// Returns a coordinate forced in every convex representation, if detectable.
static int one_side(const P&p){for(int i=p.d-1;i>=0;i--)if(p.n<(p.m[i]+1)*p.w[i])return i;
 auto all=reach(p);for(int i=p.d-1;i>=0;i--){int r=p.n-(p.m[i]+1)*p.w[i];if(!all[r])return i;}
 for(int i=p.d-1;i>=0;i--){auto b=reach(p,i);bool less=false;for(int c=0;c<p.m[i];c++)if(b[p.n-c*p.w[i]]){less=true;break;}if(!less)return i;}return -1;}
// Enumerate all supported alternatives (nonnegative counts), excluding m.
static vector<V> alternatives(const P&p){vector<V> out;array<Bits,D> pre{};Bits b(1);for(int i=0;i<p.d;i++){for(int c=p.w[i];c<=p.n;c*=2)b|=b<<c;pre[i]=b;}
 V y{};auto rec=[&](auto&&self,int i,int rem)->void{if(i==0){if(rem%p.w[0]==0){y[0]=rem/p.w[0];if(y!=p.m){assert(dot(p.w,y,p.d)==p.n);out.push_back(y);}}return;}
 for(int c=0,r=rem;r>=0;c++,r-=p.w[i])if(pre[i-1][r]){y[i]=c;self(self,i-1,r);}};
 if(p.d)rec(rec,p.d-1,p.n);return out;
}
static I narrow(W a){assert(a>=numeric_limits<I>::min()&&a<=numeric_limits<I>::max());return (I)a;}
// Exact optimization of a linear cost over supported partitions other than
// the center. Each unbounded knapsack DP state retains its two best distinct
// packed multiplicity vectors. The recurrence splits by count of latest size
// equal to zero or positive; the latter is an injective shifted predecessor.
struct Opt {I value=numeric_limits<I>::min();uint64_t code=0;};
constexpr array<int,D> WIDTH={9,8,8,7,7,7,7,7};
constexpr array<int,D> SHIFT={0,9,17,25,32,39,46,53};
static uint64_t encode(const V&y,int d){uint64_t z=0;for(int j=0;j<d;j++){assert(y[j]>=0&&y[j]<(1<<WIDTH[j]));z|=(uint64_t)y[j]<<SHIFT[j];}return z;}
static V decode(uint64_t z,int d){V y{};for(int i=0;i<d;i++)y[i]=(z>>SHIFT[i])&((1<<WIDTH[i])-1);assert(encode(y,d)==z);return y;}
static Opt maximize(const P&p,const array<I,D>&cost){
 array<array<Opt,2>,BMAX> dp{};dp[0][0]={0,0};
 auto insert=[](array<Opt,2>&a,Opt q){if(q.value>a[0].value||(q.value==a[0].value&&q.code<a[0].code)){a[1]=a[0];a[0]=q;}else if(q.value>a[1].value||(q.value==a[1].value&&q.code<a[1].code))a[1]=q;};
 for(int i=0;i<p.d;i++){uint64_t step=1ULL<<SHIFT[i];int w=p.w[i];I c=cost[i];for(int t=w;t<=p.n;t++){auto pred=dp[t-w];for(auto q:pred)if(q.value!=numeric_limits<I>::min()){q.value=narrow((W)q.value+c);q.code+=step;insert(dp[t],q);}}}
 auto out=dp[p.n];if(out[0].code==encode(p.m,p.d))return out[1];return out[0];
}
// Exact revised simplex with implicit column generation (knapsack oracle).
// P/D is inverse basis, D is positive determinant. Every column has l1 norm
// <=511 after scaling row i by w_i. Hadamard gives determinant and
// Cramer bound n^d/(prod w_i)<=511^8/8!<2^63; inverse minors
// <=511^7/7!, so even d*n times the minor bound is <2^63.
// A lexicographic perturbation of RHS makes Dantzig pivots noncycling.
struct LP {
 const P&p; int d; array<array<I,D>,D> Pm{}; I den=1;
 array<V,D> basic{}; array<int,D> art{}; array<I,D> b{};
 LP(const P&p):p(p),d(p.d){for(int j=0;j<d;j++){Pm[j][j]=1;basic[j][j]=1;art[j]=j;b[j]=p.m[j];}}
 array<I,D> transform(const V&y)const{array<I,D> u{};for(int i=0;i<d;i++){W s=0;for(int j=0;j<d;j++)s+=(W)Pm[i][j]*y[j];u[i]=narrow(s);}return u;}
 pair<int,int> leaving(const array<I,D>&u)const{int r=-1,ties=0;for(int i=0;i<d;i++)if(u[i]>0){W diff=r<0?-1:(W)b[i]*u[r]-(W)b[r]*u[i];if(r<0||diff<0){r=i;ties=1;}else if(diff==0){++ties;int c=0;while(c<d&&(W)Pm[i][c]*u[r]==(W)Pm[r][c]*u[i])c++;assert(c<d);if((W)Pm[i][c]*u[r]<(W)Pm[r][c]*u[i])r=i;}}return {r,ties};}
 void pivot(const V&y,int artificial,const array<I,D>&u,int r){assert(r>=0&&u[r]>0);I nd=u[r],od=den;auto old=Pm[r];I br=b[r];for(int i=0;i<d;i++)if(i!=r){for(int j=0;j<d;j++){W v=(W)nd*Pm[i][j]-(W)u[i]*old[j];assert(v%od==0);Pm[i][j]=narrow(v/od);}W v=(W)nd*b[i]-(W)u[i]*br;assert(v%od==0);b[i]=narrow(v/od);assert(b[i]>=0);}den=nd;basic[r]=y;art[r]=artificial;}
 int support()const{int s=0;for(int i=0;i<d;i++)if(b[i]>0){assert(art[i]<0);s++;}return s;}
 void verify_primal()const{for(int i=0;i<d;i++)if(b[i]){assert(art[i]<0&&b[i]>0);assert(dot(p.w,basic[i],d)==p.n&&basic[i]!=p.m);for(int j=0;j<d;j++)assert(basic[i][j]>=0);}for(int j=0;j<d;j++){W v=0;for(int i=0;i<d;i++)v+=(W)b[i]*basic[i][j];assert(v==(W)den*p.m[j]);}assert(support()>=2);}
 // Returns 0 with exact separating dual certificate, or positive support size
 // with exact convex certificate. The finite lexicographic simplex proof uses
 // formal infinitesimals only in the tie break, not floating arithmetic.
 int solve(){++S.lp;for(;;){W objective=0;array<I,D> dual{};for(int i=0;i<d;i++)if(art[i]>=0){objective+=b[i];for(int j=0;j<d;j++)dual[j]+=Pm[i][j];}
  if(objective==0){verify_primal();return support();}
  auto best=maximize(p,dual);int entering_art=-1;W score=best.value;V y=decode(best.code,d);
  for(int j=0;j<d;j++)if((W)dual[j]-den>score){score=(W)dual[j]-den;entering_art=j;y={};y[j]=1;}
  if(score<=0){W v=0;for(int j=0;j<d;j++)v+=(W)dual[j]*p.m[j];assert(v==objective&&v>0);assert(best.value<=0);return 0;}
  auto u=transform(y);auto[r,ties]=leaving(u);assert(r>=0);pivot(y,entering_art,u,r);++S.pivots;
 }}
 bool short_walk(const vector<V>&Y,int steps){assert(support()==d);uint64_t state=0x9e3779b97f4a7c15ULL^(uint64_t)p.key();auto rnd=[&](){state^=state<<13;state^=state>>7;state^=state<<17;return state;};
  for(int step=0;step<steps;step++){
   int enter=-1,r=-1,cnt=0;array<I,D> chosen{};
   for(int k=0;k<(int)Y.size();k++){bool in=false;for(int i=0;i<d;i++)in|=Y[k]==basic[i];if(in)continue;auto u=transform(Y[k]);auto[t,ties]=leaving(u);assert(t>=0);
    if(ties>1){pivot(Y[k],-1,u,t);++S.walkpivots;verify_primal();assert(support()<d);return true;}
    if(rnd()%++cnt==0){enter=k;r=t;chosen=u;}
   }
   if(enter<0)return false;pivot(Y[enter],-1,chosen,r);++S.walkpivots;assert(support()==d);
  }return false;
 }
 void print_certificate()const{verify_primal();for(int i=0;i<d;i++)if(b[i]){cout<<"  "<<b[i]<<"/"<<den<<" :";for(int j=0;j<d;j++)cout<<" "<<basic[i][j];cout<<"\n";}}
};
unordered_map<U,bool,Hash> memo;
static bool vertex(const P&p){if(p.d<=2)return true;U key=p.key();auto it=memo.find(key);if(it!=memo.end()){++S.memo;return it->second;}++S.vertex_calls;int i=one_side(p);bool ans;
 if(i>=0)ans=vertex(p.remove(i,false));else{LP lp(p);ans=lp.solve()==0;}
 memo.emplace(key,ans);return ans;
}
// Small coefficient certificates. Every successful test is exact; failure
// is not evidence. Digits are 8 bits, target <=7*8, adding two
// separately fitting packed vectors gives each digit <=112 <128.
static uint64_t pack(const V&y,int d){uint64_t z=0;for(int j=d-1;j>=0;j--){assert(y[j]>=0&&y[j]<=255);z=(z<<8)|y[j];}return z;}
static bool short_sum(const P&p,const vector<V>&Y){
 assert(p.d==7||p.d==8);for(int j=0;j<p.d;j++)assert(p.m[j]<=7);
 const uint64_t guard=p.d==8?0x8080808080808080ULL:0x0080808080808080ULL;uint64_t center=pack(p.m,p.d);
 vector<int>coef;
 // Only pack scaled columns after coordinatewise validation (no carries).
 auto pattern=[&](const vector<int>&c,int sum)->bool{
  uint64_t target=center*sum;int r=c.size();array<vector<uint64_t>,6> lists;
  for(int j=0;j<r;j++){for(int i=0;i<(int)Y.size();i++){bool good=true;for(int t=0;t<p.d;t++)if(c[j]*Y[i][t]>sum*p.m[t]){good=false;break;}if(good){V v{};for(int t=0;t<p.d;t++)v[t]=c[j]*Y[i][t];lists[j].push_back(pack(v,p.d));}}if(lists[j].empty())return false;}
  auto fit=[&](uint64_t x){return ((target+guard-x)&guard)==guard;};
  int mid=r/2;unordered_set<uint64_t>L;
  auto left=[&](auto&&self,int i,uint64_t cur)->void{if(i==mid){L.insert(cur);return;}for(auto x:lists[i])if(fit(cur+x))self(self,i+1,cur+x);};left(left,0,0);
  if(L.empty())return false;
  auto right=[&](auto&&self,int i,uint64_t cur)->bool{if(i==r)return L.count(target-cur);for(auto x:lists[i])if(fit(cur+x)&&self(self,i+1,cur+x))return true;return false;};return right(right,mid,0);
 };
 for(int sum=3;sum<=8;sum++){auto gen=[&](auto&&self,int rem,int lo)->bool{if(rem==0)return coef.size()>=3&&pattern(coef,sum);if(coef.size()==6)return false;for(int j=lo;j<=rem;j++){if(rem-j!=0&&rem-j<j)continue;coef.push_back(j);bool a=self(self,rem-j,j);coef.pop_back();if(a)return true;}return false;};if(gen(gen,sum,1))return true;}
 return false;
}
// Exact rank/dependence test on at most six difference columns. At a first
// dependence, check whether all primitive coefficients have one strict sign.
static W gcd128(W a,W b){if(a<0)a=-a;if(b<0)b=-b;while(b){W r=a%b;a=b;b=r;}return a;}
static int exact_dependence(const vector<V>&Z,const vector<int>&stack,int id,int d){
 array<array<I,2*D>,LIM> basis{};array<int,LIM> piv{};int r=stack.size()+1,dim=d-1;
 for(int h=0;h<r;h++){int k=h+1==r?id:stack[h];array<I,2*D> row{};for(int j=0;j<dim;j++)row[j]=Z[k][j];row[dim+h]=1;
  for(int t=0;t<h;t++){I a=basis[t][piv[t]],b=row[piv[t]];if(!b)continue;array<W,2*D> tmp{};W g=0;for(int j=0;j<dim+r;j++){W x=(W)a*row[j],y=(W)b*basis[t][j];assert(!__builtin_sub_overflow(x,y,&tmp[j]));g=gcd128(g,tmp[j]);}assert(g>0);for(int j=0;j<dim+r;j++)row[j]=narrow(tmp[j]/g);}
  int j=0;while(j<dim&&!row[j])j++;if(j==dim){assert(h+1==r);bool pos=row[dim+h]!=0;for(int t=0;t<h;t++)pos&=row[dim+t]!=0&&((row[dim+t]>0)==(row[dim+h]>0));if(pos){for(int c=0;c<d;c++){W v=(W)row[dim+h]*Z[id][c];for(int t=0;t<h;t++)v+=(W)row[dim+t]*Z[stack[t]][c];assert(v==0);}return 2;}return 1;}
  basis[h]=row;piv[h]=j;
 }return 0;
}
// Modular independence is a sound certificate of rational independence.
// On a modular dependence, compute the exact rational rank and relation.
// Rare rationally independent, modularly dependent branches use exact tests
// for every extension. This cannot discard a rational positive circuit.
struct Circuit{
 const P&p;vector<V>Z;vector<int>mask,cover;vector<vector<unsigned char>>compatible;
 int dim,all;static constexpr int prime=65521;array<array<int,D-1>,LIM>basis{};array<int,LIM>piv{};vector<int>stack;
 static int mod(int64_t x){x%=prime;return x<0?x+prime:x;}
 static int inverse(int a){assert(a>0);int r=1,b=a,e=prime-2;for(;e;e>>=1,b=mod((I)b*b))if(e&1)r=mod((I)r*b);assert(mod((I)r*a)==1);return r;}
 Circuit(const P&p,const vector<V>&Y):p(p),dim(p.d-1),all((1<<(2*p.d))-1){for(auto&y:Y){V z{};int m=0;for(int j=0;j<p.d;j++){z[j]=y[j]-p.m[j];if(z[j]>0)m|=1<<j;if(z[j]<0)m|=1<<(p.d+j);}Z.push_back(z);mask.push_back(m);}
 compatible.assign(Z.size(),vector<unsigned char>(Z.size()));for(int a=0;a<(int)Z.size();a++)for(int b=a+1;b<(int)Z.size();b++){bool ok=false;for(int j=0;j<p.d;j++)ok|=Z[a][j]+Z[b][j]<-p.m[j];compatible[a][b]=compatible[b][a]=ok;}
 vector<int>ms=mask;sort(ms.begin(),ms.end());ms.erase(unique(ms.begin(),ms.end()),ms.end());cover.assign(all+1,100);cover[0]=0;for(int m=1;m<=all;m++)for(int t:ms)if(m&t)cover[m]=min(cover[m],1+cover[m&~t]);}
 bool dfs(int depth,int present,const vector<int>&R,bool exact){int missing=all&~present;if(depth+cover[missing]>LIM)return false;int bit=0,rare=100000000;
  if(missing){for(int j=0;j<2*p.d;j++)if(missing>>j&1){int c=0;for(int a:R)c+=!!(mask[a]&(1<<j));if(c<rare){rare=c;bit=1<<j;}}if(!rare)return false;}
  for(int at=0;at<(int)R.size();at++){int id=R[at];if(bit&&!(mask[id]&bit))continue;int now=present|mask[id];if(depth+1+cover[all&~now]>LIM)continue;++S.circnodes;
   array<int,D-1> row{};int j=dim;bool ex=exact;
   if(!exact){for(int c=0;c<dim;c++)row[c]=mod(Z[id][c]);for(int t=0;t<depth;t++){int b=row[piv[t]];if(b)for(int c=0;c<dim;c++)row[c]=mod(row[c]-(I)b*basis[t][c]);}j=0;while(j<dim&&!row[j])j++;}
   if(exact||j==dim){++S.modzero;int a=exact_dependence(Z,stack,id,p.d);if(a==2)return true;if(a==1)continue;++S.exactfalse;ex=true;}
   if(depth+1==LIM)continue;
   if(!ex){int inv=inverse(row[j]);for(int c=0;c<dim;c++)row[c]=mod((I)row[c]*inv);basis[depth]=row;piv[depth]=j;}
   vector<int>rest;for(int k=0;k<(int)R.size();k++)if(compatible[id][R[k]]&&(k>at||(k<at&&bit&&!(mask[R[k]]&bit))))rest.push_back(R[k]);stack.push_back(id);if(dfs(depth+1,now,rest,ex))return true;stack.pop_back();
  }return false;
 }
 bool test(){vector<int>R(Z.size());iota(R.begin(),R.end(),0);return dfs(0,0,R,false);}
};
bool DEFER=true;
static void classify(const P&p){++S.en;
 // A separately verified exact certificate (shlyk_index7_witness_agent47.py)
 // handles these two hard fibers. They are counted as high, not excluded.
 if(p.d==7&&p.m==V{1,1,1,1,1,1,1,0}&&(p.w==V{2,13,14,18,23,63,121,0}||p.w==V{5,14,18,22,29,57,110,0})){++S.high;cout<<"CERTIFIED_HIGH ";printp(p,cout);cout<<" (verify separately)\n";return;}
 int g=0;for(int j=0;j<p.d;j++)g=gcd(g,p.w[j]);if(g!=1){++S.gcd;return;}if(one_side(p)>=0){++S.side;return;}
 for(int i=p.d-1;i>=0;i--)if(!vertex(p.remove(i,true))){++S.del;return;}
 LP lp(p);int r=lp.solve();if(!r){++S.vertex;return;}if(r<=LIM){++S.shortcert;return;}
 assert(r>=7&&r<=p.d);auto Y=alternatives(p);if(r==p.d&&lp.short_walk(Y,100)&&lp.support()<=LIM){++S.walk;return;}
 cerr<<"hard after walk ";printp(p,cerr);cerr<<" alternatives "<<Y.size()<<"\n";if(short_sum(p,Y)){++S.shortsum;return;}
 if(DEFER){++S.deferred;cout<<"DEFERRED ";printp(p,cout);cout<<" alternatives "<<Y.size()<<" primal support "<<lp.support()<<"\n";lp.print_certificate();cout.flush();return;}
 cerr<<"hard circuit start ";printp(p,cerr);cerr<<"\n";if(Circuit(p,Y).test()){++S.shortcircuit;return;}
 ++S.high;cout<<"HIGH index >=7, primal support "<<lp.support()<<" ";printp(p,cout);cout<<" alternatives "<<Y.size()<<"\n";lp.print_certificate();cout.flush();
}
int MAX=300,MINW=1,MAXW=511,MINN=1,TARGET=7;I SKIP=0,seen=0;P p;
static void dfs(Bits B,int prod){int d=p.d,n=p.n;if(d==TARGET){if(n<MINN)return;++seen;if(seen<=SKIP)return;classify(p);if(S.en%100000==0)cerr<<"progress "<<S.en<<" high "<<S.high<<" memo "<<memo.size()<<" lp "<<S.lp<<" pivots "<<S.pivots<<" circuits "<<S.shortcircuit<<" nodes "<<S.circnodes<<"\n";return;}
 int rem=TARGET-d-1;int lo=d?p.w[d-1]+1:MINW;for(int w=lo;n+(rem+1)*w+rem*(rem+1)/2<=MAX&&(d||w<=MAXW);w++){
  Bits joined=B;for(int c=1;n+c*w+rem*w+rem*(rem+1)/2<=MAX&&((uint64_t)prod*(c+1)<<rem)<=MAX+1;c++){Bits q=B<<(c*w);if((q&joined).any())break;joined|=q;p.w[d]=w;p.m[d]=c;p.d=d+1;p.n=n+c*w;dfs(joined,prod*(c+1));p.w[d]=p.m[d]=0;p.d=d;p.n=n;}
 }
}
int main(int argc,char**argv){if(argc>1)MAX=atoi(argv[1]);if(argc>2)MINW=atoi(argv[2]);if(argc>3)MAXW=atoi(argv[3]);if(argc>4)MINN=atoi(argv[4]);if(argc>5)TARGET=atoi(argv[5]);if(argc>6)SKIP=atoll(argv[6]);if(argc>7)DEFER=atoi(argv[7])!=0;assert(MAX>=1&&MAX<=511&&MINW>=1&&MAXW>=MINW&&MINN>=1&&MINN<=MAX&&(TARGET==7||TARGET==8));dfs(Bits(1),1);
 assert(seen==SKIP+S.en);assert(S.en==S.gcd+S.side+S.del+S.vertex+S.shortcert+S.walk+S.shortsum+S.shortcircuit+S.high+S.deferred);
 cout<<"COMPLETE "<<MAX<<" "<<MINW<<" "<<MAXW<<" minN "<<MINN<<" support "<<TARGET<<" skipped "<<SKIP<<" seen "<<seen<<" en "<<S.en<<" gcd "<<S.gcd<<" side "<<S.side<<" del "<<S.del<<" vertex "<<S.vertex<<" shortcert "<<S.shortcert<<" walk "<<S.walk<<" shortsum "<<S.shortsum<<" shortcircuit "<<S.shortcircuit<<" high "<<S.high<<" deferred "<<S.deferred<<" vertex_calls "<<S.vertex_calls<<" memo "<<S.memo<<" lp "<<S.lp<<" pivots "<<S.pivots<<" walkpivots "<<S.walkpivots<<" circnodes "<<S.circnodes<<" modzero "<<S.modzero<<" exactfalse "<<S.exactfalse<<"\n";return S.deferred?2:0;
}
