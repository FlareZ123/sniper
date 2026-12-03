#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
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
constexpr int D=7,NMAX=256;
using V=array<int,D>; using Bits=bitset<NMAX>;
struct Hash { size_t operator()(U k)const {uint64_t a=(uint64_t)k,b=(uint64_t)(k>>64);a^=b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2);a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);} };
struct P {V w{},x{}; int d=0,n=0; U key()const{U k=0;for(int i=0;i<d;i++)k=(k<<16)|(w[i]<<8)|x[i];return k;} P erase(int z)const{P p;for(int i=0;i<d;i++)if(i!=z){p.w[p.d]=w[i];p.x[p.d++]=x[i];p.n+=w[i]*x[i];}return p;}};
struct Counts {I enum6=0,enum7=0,gcd=0,oneside=0,del=0,accepted=0,vertex=0,shortbasis=0,shortsum=0,shortcircuit=0,unknown=0,lp=0,pivots=0,duals=0,primals=0,memo=0,circnodes=0;} C;
I exact(W a){assert(a>=numeric_limits<I>::min()&&a<=numeric_limits<I>::max());return (I)a;}
I divex(W a,I b){assert(b&&a%b==0);return exact(a/b);}
I dot(const I*a,const V&b,int d){W z=0;for(int i=0;i<d;i++)z+=(W)a[i]*b[i];return exact(z);}
int wt(const P&p,const V&v){int z=0;for(int i=0;i<p.d;i++)z+=p.w[i]*v[i];return z;}
Bits reach(const P&p,int omit=-1){Bits B(1);for(int i=0;i<p.d;i++)if(i!=omit)for(int a=p.w[i];a<=p.n;a*=2)B|=B<<a;return B;}
int one_sided(const P&p){auto B=reach(p);for(int i=p.d-1;i>=0;i--){int r=p.n-(p.x[i]+1)*p.w[i];if(r<0||!B[r])return i;}for(int i=p.d-1;i>=0;i--){auto A=reach(p,i);bool lo=false;for(int c=0;c<p.x[i];c++)lo|=A[p.n-c*p.w[i]];if(!lo)return i;}return -1;}
vector<V> all_alt(const P&p){vector<V> out;V y{};array<Bits,D> pre;Bits B(1);for(int i=0;i<p.d;i++){for(int a=p.w[i];a<=p.n;a*=2)B|=B<<a;pre[i]=B;}
 auto gen=[&](auto&&self,int i,int rem)->void{if(i==0){if(rem%p.w[0]==0){y[0]=rem/p.w[0];if(y!=p.x)out.push_back(y);}return;}for(int r=rem,c=0;r>=0;r-=p.w[i],c++)if(pre[i-1][r]){y[i]=c;self(self,i-1,r);}};
 gen(gen,p.d-1,p.n);return out;
}
uint64_t pack(const V&v,int d){uint64_t k=0;for(int i=d-1;i>=0;i--)k=(k<<8)|v[i];return k;}
V unpack(uint64_t k,int d){V v{};for(int i=0;i<d;i++){v[i]=k&255;k>>=8;}return v;}
struct Score {I z=numeric_limits<I>::min(); uint64_t k=0;};
bool better(Score a,Score b){return a.z>b.z||(a.z==b.z&&a.k<b.k);}
// DP keeps two different feasible vectors, by merging the disjoint no-copy and at-least-one-copy families.
Score price(const P&p,const I*dual,const vector<V>*ys){Score ans;const auto BAD=numeric_limits<I>::min();if(ys){for(auto &y:*ys){I z=dot(dual,y,p.d);if(z>ans.z)ans={z,pack(y,p.d)};}return ans;}
 array<array<Score,2>,NMAX> prev{},cur{};prev[0][0]={0,0};
 for(int j=0;j<p.d;j++){
  for(int n=0;n<=p.n;n++){
   auto a=prev[n];array<Score,2> b{};
   if(n>=p.w[j])for(int i=0;i<2;i++){b[i]=cur[n-p.w[j]][i];if(b[i].z!=BAD){b[i].z=exact((W)b[i].z+dual[j]);b[i].k+=1ULL<<(8*j);}}
   int ai=0,bi=0;for(int z=0;z<2;z++){if(better(a[ai],b[bi]))cur[n][z]=a[ai++];else cur[n][z]=b[bi++];}
  }
  swap(prev,cur);
 }
 auto a=prev[p.n];return a[0].k==pack(p.x,p.d)?a[1]:a[0];
}
struct Cert {bool nonvertex=false; vector<pair<V,I>> rows; I den=1;};
// Independent exact phase I. Every terminal claim has an integer separator or an explicitly checked positive representation.
Cert simplex(const P&p){++C.lp;int d=p.d;vector<V> Y;const vector<V>*ys=nullptr;I est=1;for(int i=1;i<d;i++){est*=1+p.n/p.w[i];if(est>20000)break;}if(est<=20000){Y=all_alt(p);ys=&Y;}
 I A[D][D]{},den=1;array<V,D> B{};array<bool,D> art{};
 for(int i=0;i<d;i++){A[i][i]=1;B[i][i]=1;art[i]=true;}
 for(int iter=0;;iter++){
  assert(iter<10000);I rhs[D]{},dual[D]{};I obj=0;
  for(int i=0;i<d;i++){rhs[i]=dot(A[i],p.x,d);assert(rhs[i]>=0);if(art[i]){obj=exact((W)obj+rhs[i]);for(int j=0;j<d;j++)dual[j]=exact((W)dual[j]+A[i][j]);}}
  if(obj==0){Cert c;c.nonvertex=true;c.den=den;for(int i=0;i<d;i++)if(rhs[i]){assert(!art[i]&&B[i]!=p.x&&wt(p,B[i])==p.n);c.rows.emplace_back(B[i],rhs[i]);}assert(!c.rows.empty());W total=0;for(auto&r:c.rows)total+=r.second;assert(total==den);for(int j=0;j<d;j++){W z=0;for(auto&r:c.rows)z+=(W)r.second*r.first[j];assert(z==(W)den*p.x[j]);}++C.primals;return c;}
  auto best=price(p,dual,ys);V ent{};bool ea=false;I improve=0;
  if(best.z>0){improve=best.z;ent=unpack(best.k,d);assert(ent!=p.x&&wt(p,ent)==p.n&&dot(dual,ent,d)==improve);}
  for(int i=0;i<d;i++)if(dual[i]-den>improve){improve=dual[i]-den;ent={};ent[i]=1;ea=true;}
  if(improve<=0){assert(best.z<=0&&dot(dual,p.x,d)>0);++C.duals;return {};}
  I step[D]{};int leave=-1;
  auto ratio_less=[&](int a,int b){W x=(W)rhs[a]*step[b],y=(W)rhs[b]*step[a];if(x!=y)return x<y;for(int j=0;j<d;j++){x=(W)A[a][j]*step[b];y=(W)A[b][j]*step[a];if(x!=y)return x<y;}assert(false);return false;};
  for(int i=0;i<d;i++){step[i]=dot(A[i],ent,d);if(step[i]>0&&(leave<0||ratio_less(i,leave)))leave=i;}assert(leave>=0);
  I q=step[leave];for(int i=0;i<d;i++)if(i!=leave)for(int j=0;j<d;j++)A[i][j]=divex((W)q*A[i][j]-(W)step[i]*A[leave][j],den);
  den=q;B[leave]=ent;art[leave]=ea;++C.pivots;
  // The integer inverse invariant is recomputed at terminal bases through explicit certificate checks.
 }
}
unordered_map<U,bool,Hash> memo;
bool nonvertex(const P&p){if(p.d<=2)return false;auto it=memo.find(p.key());if(it!=memo.end()){++C.memo;return it->second;}bool z=false;int fixed=one_sided(p);if(fixed>=0)z=nonvertex(p.erase(fixed));else{for(int j=p.d-1;j>=0&&!z;j--)z=nonvertex(p.erase(j));if(!z)z=simplex(p).nonvertex;}memo.emplace(p.key(),z);return z;}
// Direct exact coefficient-pattern test. Each packed base-4096 digit is nonnegative and <2048.
U pack12(const V&v,int d){U k=0;for(int i=d-1;i>=0;i--)k=(k<<12)|v[i];return k;}
bool short_sum(const P&p,const vector<V>&Y,int lim){vector<U> v;U guard=0,target=pack12(p.x,p.d);for(int j=0;j<p.d;j++)guard|=(U)2048<<(12*j);for(auto&y:Y)v.push_back(pack12(y,p.d));
 static const vector<vector<int>> patterns={{1,1,1},{1,1,1,1},{1,1,1,2},{1,1,1,1,1},{1,1,1,1,2},{1,1,2,2},{1,1,1,3},{1,1,1,2,2},{1,1,1,1,3}};
 for(auto&q:patterns){int r=q.size();if(r>lim)continue;int Q=accumulate(q.begin(),q.end(),0);U t=Q*target;auto fit=[&](U a){return ((t+guard-a)&guard)==guard;};array<vector<U>,5> A;for(int i=0;i<r;i++)for(U a:v)if(fit(q[i]*a))A[i].push_back(q[i]*a);
  // Split into sizes (1,2), (2,2), or (2,3). Hash equality is exact, not probabilistic.
  unordered_set<U,Hash> left;
  if(r==3)for(U a:A[0])left.insert(a);else for(U a:A[0])for(U b:A[1])if(fit(a+b))left.insert(a+b);
  if(left.empty())continue;
  if(r==3){for(U a:A[1])for(U b:A[2])if(fit(a+b)&&left.count(t-a-b))return true;}
  if(r==4){for(U a:A[2])for(U b:A[3])if(fit(a+b)&&left.count(t-a-b))return true;}
  if(r==5){unordered_set<U,Hash> pair;for(U a:A[2])for(U b:A[3])if(fit(a+b))pair.insert(a+b);for(U a:A[4])for(U b:pair)if(fit(a+b)&&left.count(t-a-b))return true;}
 }
 return false;
}
// Positive-circuit search using primitive integer elimination. At a minimal-support point every coordinate must change in both directions.
W mulw(W a,W b){W c;assert(!__builtin_mul_overflow(a,b,&c));return c;}W subw(W a,W b){W c;assert(!__builtin_sub_overflow(a,b,&c));return c;}W absw(W a){return a<0?subw(0,a):a;}W gcdw(W a,W b){a=absw(a);b=absw(b);while(b){W r=a%b;a=b;b=r;}return a;}
struct Circuit {const P&p;const vector<V>&Y;int lim,dim,all;vector<int> mask,cover;array<array<W,14>,7> basis{};array<int,7> pivot{};
 Circuit(const P&p,const vector<V>&Y,int lim):p(p),Y(Y),lim(lim),dim(p.d-1),all((1<<(2*p.d))-1){for(auto&y:Y){int m=0;for(int i=0;i<p.d;i++){if(y[i]>p.x[i])m|=1<<i;if(y[i]<p.x[i])m|=1<<(p.d+i);}mask.push_back(m);}vector<int> M=mask;sort(M.begin(),M.end());M.erase(unique(M.begin(),M.end()),M.end());cover.assign(all+1,100);cover[0]=0;for(int s=1;s<=all;s++)for(int m:M)if(m&s)cover[s]=min(cover[s],1+cover[s&~m]);}
 bool dfs(int depth,int present,const vector<int>&R){assert(0<=depth&&depth<lim&&lim<=5);int missing=all&~present;if(depth+cover[missing]>lim)return false;int branch=0,rare=1e9;if(missing){for(int i=0;i<2*p.d;i++)if(missing>>i&1){int c=0;for(int j:R)c+=(mask[j]>>i)&1;if(c<rare){rare=c;branch=1<<i;}}if(!rare)return false;}
  for(int pos=0;pos<(int)R.size();pos++){int j=R[pos];if(branch&&!(mask[j]&branch))continue;int now=present|mask[j];if(depth+1+cover[all&~now]>lim)continue;++C.circnodes;
   array<W,14> row{};for(int i=0;i<dim;i++)row[i]=Y[j][i]-p.x[i];row[dim+depth]=1;
   for(int t=0;t<depth;t++){W a=basis[t][pivot[t]],b=row[pivot[t]];if(!b)continue;W g=0;for(int i=0;i<dim+lim;i++){row[i]=subw(mulw(a,row[i]),mulw(b,basis[t][i]));g=gcdw(g,row[i]);}if(g>1)for(int i=0;i<dim+lim;i++)row[i]/=g;}
   int k=0;while(k<dim&&!row[k])k++;
   if(k==dim){bool good=row[dim+depth]!=0;for(int t=0;t<depth&&good;t++)good=row[dim+t]&&((row[dim+t]>0)==(row[dim+depth]>0));if(good)return true;continue;}
   if(depth+1==lim)continue;
   basis[depth]=row;pivot[depth]=k;
   vector<int> rest;for(int i=0;i<(int)R.size();i++)if(i>pos||(i<pos&&branch&&!(mask[R[i]]&branch)))rest.push_back(R[i]);
   if(dfs(depth+1,now,rest))return true;
  }
  return false;
 }
 bool test(){vector<int> R(Y.size());iota(R.begin(),R.end(),0);return dfs(0,0,R);}
};
void printp(const P&p){cerr<<p.n<<" :";for(int j=0;j<p.d;j++)cerr<<" "<<p.w[j]<<"x"<<p.x[j];cerr<<"\n";}
void classify(const P&p){if(p.d==6)++C.enum6;else if(p.d==7)++C.enum7;else assert(false);int g=0;for(int i=0;i<p.d;i++)g=std::gcd(g,p.w[i]);if(g!=1){++C.gcd;return;}if(one_sided(p)>=0){++C.oneside;return;}for(int i=p.d-1;i>=0;i--)if(nonvertex(p.erase(i))){++C.del;return;}++C.accepted;auto c=simplex(p);if(!c.nonvertex){++C.vertex;return;}if(c.rows.size()<=5){++C.shortbasis;return;}auto Y=all_alt(p);if(short_sum(p,Y,5)){++C.shortsum;return;}
 // This branch is not needed in author's census, but remains an independent exact fallback.
 cerr<<"circuit fallback ";printp(p);if(Circuit(p,Y,5).test()){++C.shortcircuit;return;}++C.unknown;cerr<<"INDEX AT LEAST SIX ";printp(p);
}
int MAX=167,MINW=1,MAXW=255;P p;
void dfs(Bits B,int prod){int d=p.d,n=p.n;if(d>=6){classify(p);I count=C.enum6+C.enum7;if(count%100000==0)cerr<<"progress "<<count<<" candidates, accepted "<<C.accepted<<", lp "<<C.lp<<", unknown "<<C.unknown<<"\n";}if(d==D)return;
 int rem=max(0,5-d),start=d?p.w[d-1]+1:MINW;
 for(int a=start;n+a+rem*a+rem*(rem+1)/2<=MAX&&(d||a<=MAXW);a++){
  Bits joined=B;for(int m=1;n+m*a+rem*a+rem*(rem+1)/2<=MAX&&prod*(m+1)<=MAX+1;m++){
   Bits shifted=B<<(m*a);if((joined&shifted).any())break;joined|=shifted;p.w[d]=a;p.x[d]=m;p.d=d+1;p.n=n+m*a;dfs(joined,prod*(m+1));p.w[d]=p.x[d]=0;p.d=d;p.n=n;
  }
 }
}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="witness"){P q;for(int i=2;i<argc;i++){q.w[q.d]=atoi(argv[i]);q.x[q.d++]=1;q.n+=q.w[q.d-1];}assert(q.d==6&&q.n<NMAX);for(int i=0;i<q.d;i++)assert(!nonvertex(q.erase(i)));auto c=simplex(q);assert(c.nonvertex&&c.rows.size()==6);auto Y=all_alt(q);assert(!Circuit(q,Y,5).test());cout<<"WITNESS PASS alternatives "<<Y.size()<<" circuit nodes "<<C.circnodes<<"\n";return 0;}
 if(argc>1)MAX=atoi(argv[1]);
 if(argc>2)MINW=atoi(argv[2]);
 if(argc>3)MAXW=atoi(argv[3]);
 assert(MAX<=167&&MAX>=1);dfs(Bits(1),1);
 assert(C.enum6+C.enum7==C.gcd+C.oneside+C.del+C.accepted);assert(C.accepted==C.vertex+C.shortbasis+C.shortsum+C.shortcircuit+C.unknown);
 cout<<"COMPLETE "<<MINW<<" "<<MAXW<<" enum6 "<<C.enum6<<" enum7 "<<C.enum7<<" gcd "<<C.gcd<<" oneside "<<C.oneside<<" del "<<C.del<<" accepted "<<C.accepted<<" vertex "<<C.vertex<<" shortbasis "<<C.shortbasis<<" shortsum "<<C.shortsum<<" shortcircuit "<<C.shortcircuit<<" unknown "<<C.unknown<<" lp "<<C.lp<<" pivots "<<C.pivots<<" duals "<<C.duals<<" primals "<<C.primals<<" memo "<<C.memo<<" circuitnodes "<<C.circnodes<<"\n";return C.unknown?1:0;
}
