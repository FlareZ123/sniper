// Independent minimum-norm/circuit classification of partition-polytope index >=6.
// Agent30, 2026-12-03. Floating Wolfe steps only propose active sets;
// every vertex/convex certificate is verified in integer arithmetic.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <boost/rational.hpp>
using namespace std;
using Big=boost::multiprecision::cpp_int;
using Rat=boost::rational<Big>;
using U=__uint128_t;
using W=__int128_t;
using I=int64_t;
constexpr int D=7, BMAX=256;
using V=array<int,D>;
using Bits=bitset<BMAX>;
struct Hash { size_t operator()(U k)const { uint64_t x=(uint64_t)k ^ ((uint64_t)(k>>64)*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31); } };
struct P {
 V w{},m{};int d=0,n=0;
 U key()const{U z=0;for(int i=0;i<d;i++)z=(z<<16)|(w[i]<<8)|m[i];return z;}
 P remove(int i,bool one)const{P q;for(int j=0;j<d;j++){int c=m[j]-(i==j?(one?1:m[j]):0);if(c){q.w[q.d]=w[j];q.m[q.d++]=c;q.n+=c*w[j];}}return q;}
};
struct Stats {I en6=0,en7=0,gcd=0,side=0,del=0,vertex=0,shortcert=0,shortsum=0,shortcircuit=0,high=0,unknown=0,at168=0,vertex_calls=0,memo=0,fast_solves=0,exact_fallback=0,sep=0,conv=0,major=0,circnodes=0;} S;
static void printp(const P&p,ostream&out){out<<p.n<<" [";for(int i=0;i<p.d;i++)out<<(i?",":"")<<p.w[i]<<"x"<<p.m[i];out<<"]";}
static int dot(const V&a,const V&b,int d){int z=0;for(int i=0;i<d;i++)z+=a[i]*b[i];return z;}
static Bits reach(const P&p,int omit=-1){Bits b(1);for(int i=0;i<p.d;i++)if(i!=omit){int w=p.w[i];for(int c=w;c<=p.n;c*=2)b|=b<<c;}return b;}
// Returns a coordinate forced in every convex representation, if detectable.
static int one_side(const P&p){auto all=reach(p);for(int i=p.d-1;i>=0;i--){int r=p.n-(p.m[i]+1)*p.w[i];if(r<0||!all[r])return i;}
 for(int i=p.d-1;i>=0;i--){auto b=reach(p,i);bool less=false;for(int c=0;c<p.m[i];c++)if(b[p.n-c*p.w[i]]){less=true;break;}if(!less)return i;}return -1;}
// Enumerates difference vectors z=y-m using reachable-prefix pruning.
static vector<V> differences(const P&p){vector<V> out;array<Bits,D> pre{};Bits b(1);for(int i=0;i<p.d;i++){for(int c=p.w[i];c<=p.n;c*=2)b|=b<<c;pre[i]=b;}
 V z{};auto rec=[&](auto&&self,int i,int rem)->void{if(i==0){if(rem%p.w[0]==0){z[0]=rem/p.w[0]-p.m[0];bool nz=false;for(int j=0;j<p.d;j++)nz|=z[j]!=0;if(nz){assert(dot(p.w,z,p.d)==0);out.push_back(z);}}return;}
 for(int c=0,r=rem;r>=0;c++,r-=p.w[i])if(pre[i-1][r]){z[i]=c-p.m[i];self(self,i-1,r);}};
 if(p.d)rec(rec,p.d-1,p.n);return out;
}
struct Result {bool vertex;int terms;vector<int> active;vector<Big> coeff;Big den;};
// Fraction-free determinant, exact for any integer matrix, with pivoting.
static Big det(vector<vector<Big>> a){int n=a.size();if(!n)return 1;Big old=1;int sign=1;for(int i=0;i<n-1;i++){int j=i;while(j<n&&a[j][i]==0)j++;if(j==n)return 0;if(j!=i){swap(a[j],a[i]);sign=-sign;}Big p=a[i][i];for(int j=i+1;j<n;j++)for(int k=i+1;k<n;k++){Big v=p*a[j][k]-a[j][i]*a[i][k];assert(v%old==0);a[j][k]=v/old;}for(int j=i+1;j<n;j++)a[j][i]=0;old=p;}return sign*a[n-1][n-1];}
// Exact affine minimum-norm point of an affinely independent active set.
// alpha[0..r-1]/den sums to 1; pnum/den is its geometric point.
struct Aff {Big den;vector<Big> alpha;array<Big,D> pnum;};
static Aff exact_aff(const vector<V>&Z,const vector<int>&act,int d){int r=act.size();assert(r>0&&r<=d);vector<V> u(r-1);for(int i=1;i<r;i++)for(int j=0;j<d;j++)u[i-1][j]=Z[act[i]][j]-Z[act[0]][j];
 vector<vector<Big>> g(r-1,vector<Big>(r-1));vector<Big> rhs(r-1);for(int i=0;i<r-1;i++){rhs[i]=-dot(u[i],Z[act[0]],d);for(int j=0;j<r-1;j++)g[i][j]=dot(u[i],u[j],d);}
 Aff a;a.den=det(g);if(a.den<=0)throw runtime_error("singular active set");a.alpha.assign(r,0);a.alpha[0]=a.den;
 for(int i=1;i<r;i++){auto h=g;for(int j=0;j<r-1;j++)h[j][i-1]=rhs[j];a.alpha[i]=det(h);a.alpha[0]-=a.alpha[i];}
 for(int j=0;j<d;j++){a.pnum[j]=0;for(int i=0;i<r;i++)a.pnum[j]+=a.alpha[i]*Z[act[i]][j];}return a;
}
static Big bdot(const array<Big,D>&a,const V&b,int d){Big t=0;for(int j=0;j<d;j++)t+=a[j]*b[j];return t;}
static bool zero(const array<Big,D>&p,int d){for(int i=0;i<d;i++)if(p[i]!=0)return false;return true;}
static Result verify_aff(const vector<V>&Z,const vector<int>&act,const Aff&a,int d){if(zero(a.pnum,d)){Result r{false,0,{}, {},a.den};Big sum=0;for(int i=0;i<(int)act.size();i++){if(a.alpha[i]<0)throw runtime_error("negative convex coefficient");if(a.alpha[i]>0){r.active.push_back(act[i]);r.coeff.push_back(a.alpha[i]);sum+=a.alpha[i];}}
 assert(sum==r.den&&r.active.size()>=2);for(int j=0;j<d;j++){Big v=0;for(int i=0;i<(int)r.active.size();i++)v+=r.coeff[i]*Z[r.active[i]][j];assert(v==0);}r.terms=r.active.size();++S.conv;return r;
 }else{for(auto&z:Z)if(bdot(a.pnum,z,d)<=0)throw runtime_error("nonseparating active point");++S.sep;return {true,0,{},{},1};}}
static bool try_sep(const vector<V>&Z,const array<double,D>&p,int d){double mx=0;for(int j=0;j<d;j++)mx=max(mx,abs(p[j]));if(!(mx>0))return false;
 for(int q=4;q<=40;q+=4){I c[D]{};for(int j=0;j<d;j++)c[j]=llround(ldexp(p[j]/mx,q));bool good=true;for(auto&z:Z){I v=0;for(int j=0;j<d;j++)v+=c[j]*z[j];if(v<=0){good=false;break;}}if(good){++S.sep;return true;}}
 return false;
}
static vector<double> double_aff(const vector<V>&Z,const vector<int>&act,int d){int r=act.size();if(r==1)return {1.0};double a[D][D+1]{};V u[D]{};for(int i=1;i<r;i++)for(int j=0;j<d;j++)u[i-1][j]=Z[act[i]][j]-Z[act[0]][j];int m=r-1;for(int i=0;i<m;i++){for(int j=0;j<m;j++)a[i][j]=dot(u[i],u[j],d);a[i][m]=-dot(u[i],Z[act[0]],d);}
 for(int i=0;i<m;i++){int j=i;for(int k=i+1;k<m;k++)if(abs(a[k][i])>abs(a[j][i]))j=k;if(abs(a[j][i])<1e-12)throw runtime_error("numerical singularity");if(j!=i)for(int k=i;k<=m;k++)swap(a[i][k],a[j][k]);double p=a[i][i];for(int k=i;k<=m;k++)a[i][k]/=p;for(int j=0;j<m;j++)if(j!=i){double q=a[j][i];for(int k=i;k<=m;k++)a[j][k]-=q*a[i][k];}}
 vector<double> mu(r);mu[0]=1;for(int i=1;i<r;i++){mu[i]=a[i-1][m];mu[0]-=mu[i];}return mu;
}
static array<double,D> point(const vector<V>&Z,const vector<int>&act,const vector<double>&lam,int d){array<double,D> p{};for(int i=0;i<(int)act.size();i++)for(int j=0;j<d;j++)p[j]+=lam[i]*Z[act[i]][j];return p;}
static int initial(const vector<V>&Z,int d){int b=0,v=dot(Z[0],Z[0],d);for(int i=1;i<(int)Z.size();i++){int t=dot(Z[i],Z[i],d);if(t<v){v=t;b=i;}}return b;}
// Wolfe major/minor active-set steps. All approximate outcomes checked independently.
static Result fast_wolfe(const vector<V>&Z,int d){vector<int> act{initial(Z,d)};vector<double> lam{1};for(int it=0;it<300;it++){++S.major;auto p=point(Z,act,lam,d);double sq=0;for(int j=0;j<d;j++)sq+=p[j]*p[j];int best=-1;double val=numeric_limits<double>::infinity();for(int i=0;i<(int)Z.size();i++){double v=0;for(int j=0;j<d;j++)v+=p[j]*Z[i][j];if(v<val){val=v;best=i;}}
 if(sq<1e-16||val>=sq-1e-10*max(1.0,sq)){if(sq>1e-16&&try_sep(Z,p,d))return {true,0,{},{},1};return verify_aff(Z,act,exact_aff(Z,act,d),d);}
 if((int)act.size()>=d||find(act.begin(),act.end(),best)!=act.end())throw runtime_error("numerical major cycle");act.push_back(best);lam.push_back(0);
 for(int inner=0;;inner++){if(inner>2*D)throw runtime_error("minor loop");auto mu=double_aff(Z,act,d);bool positive=true;for(double a:mu)if(a<=0)positive=false;if(positive){lam=mu;break;}
 double theta=1;for(int j=0;j<(int)act.size();j++)if(mu[j]<=0&&lam[j]-mu[j]>0)theta=min(theta,lam[j]/(lam[j]-mu[j]));if(!(theta>=0&&theta<=1))throw runtime_error("bad step");for(int j=0;j<(int)act.size();j++)lam[j]=(1-theta)*lam[j]+theta*mu[j];int old=act.size();for(int j=old-1;j>=0;j--)if(lam[j]<=1e-12){lam.erase(lam.begin()+j);act.erase(act.begin()+j);}if(act.empty()||(int)act.size()==old)throw runtime_error("bad minor set");double sum=accumulate(lam.begin(),lam.end(),0.0);for(double&x:lam)x/=sum;
 }
 }throw runtime_error("major loop");}
// Exact Wolfe fallback: active set remains affinely independent because a strict
// improvement cannot lie in the affine span of the current minimum-norm point.
static Result exact_wolfe(const vector<V>&Z,int d){vector<int> act{initial(Z,d)};vector<Rat> lam{Rat(1)};Aff a=exact_aff(Z,act,d);
 for(;;){if(zero(a.pnum,d))return verify_aff(Z,act,a,d);Big sq=0;for(int j=0;j<d;j++)sq+=a.pnum[j]*a.pnum[j];Big bestval;int best=-1;for(int i=0;i<(int)Z.size();i++){Big v=bdot(a.pnum,Z[i],d);if(best<0||v<bestval){best=i;bestval=v;}}
 if(bestval*a.den>=sq)return verify_aff(Z,act,a,d);assert((int)act.size()<d&&find(act.begin(),act.end(),best)==act.end());act.push_back(best);lam.emplace_back(0);
 for(;;){a=exact_aff(Z,act,d);vector<Rat> mu;bool pos=true;for(auto&c:a.alpha){mu.emplace_back(c,a.den);pos&=c>0;}if(pos){lam=mu;break;}
 Rat theta(1);for(int i=0;i<(int)act.size();i++)if(mu[i]<=0&&lam[i]>mu[i])theta=min(theta,lam[i]/(lam[i]-mu[i]));int old=act.size();for(int i=0;i<old;i++){lam[i]=(Rat(1)-theta)*lam[i]+theta*mu[i];assert(lam[i]>=0);}for(int i=old-1;i>=0;i--)if(lam[i]==0){lam.erase(lam.begin()+i);act.erase(act.begin()+i);}assert(!act.empty()&&(int)act.size()<old);
 }
 }
}
static Result solve(const vector<V>&Z,int d){if(Z.empty()){++S.sep;return {true,0,{},{},1};}++S.fast_solves;try{return fast_wolfe(Z,d);}catch(const runtime_error&){++S.exact_fallback;return exact_wolfe(Z,d);}}
unordered_map<U,bool,Hash> memo;
static bool vertex(const P&p){if(p.d<=2)return true;U key=p.key();auto it=memo.find(key);if(it!=memo.end()){++S.memo;return it->second;}++S.vertex_calls;int i=one_side(p);bool ans;
 if(i>=0)ans=vertex(p.remove(i,false));else ans=solve(differences(p),p.d).vertex;
 memo.emplace(key,ans);return ans;
}
// Nonnegative vector packing: sums up to 12*n are <2048 for n<=168.
static U pack(const V&y,int d){U z=0;for(int i=d-1;i>=0;i--){assert(y[i]>=0&&y[i]<2048);z=(z<<12)|y[i];}return z;}
static bool pattern(const vector<U>&Y,U target,U guard,const vector<int>&coef){int r=coef.size();array<vector<U>,6>A;auto fit=[&](U x){return ((target+guard-x)&guard)==guard;};for(int i=0;i<r;i++)for(U y:Y)if(fit(coef[i]*y))A[i].push_back(coef[i]*y);unordered_set<U,Hash>L;
 if(r==3){for(U a:A[0])L.insert(a);for(U b:A[1])for(U c:A[2])if(fit(b+c)&&L.count(target-b-c))return true;return false;}
 for(U a:A[0])for(U b:A[1])if(fit(a+b))L.insert(a+b);if(L.empty())return false;
 if(r==4){for(U a:A[2])for(U b:A[3])if(fit(a+b)&&L.count(target-a-b))return true;return false;}
 assert(r==5);unordered_set<U,Hash>R;for(U a:A[2])for(U b:A[3])if(fit(a+b))R.insert(a+b);for(U a:R)for(U b:A[4])if(fit(a+b)&&L.count(target-a-b))return true;return false;
}
static bool short_sum(const P&p,const vector<V>&Z){vector<U>Y;for(auto&z:Z){V y{};for(int j=0;j<p.d;j++)y[j]=p.m[j]+z[j];Y.push_back(pack(y,p.d));}U x=pack(p.m,p.d),guard=0;for(int j=0;j<p.d;j++)guard|=(U)2048<<(12*j);
 // All unordered positive coefficient patterns with total 3..8 and 3..5 slots.
 vector<int>c;for(int q=3;q<=8;q++){auto gen=[&](auto&&self,int rem,int lo)->bool{if(rem==0)return c.size()>=3&&pattern(Y,q*x,guard,c);if(c.size()==5)return false;for(int j=lo;j<=rem;j++){if(rem-j!=0&&rem-j<j)continue;c.push_back(j);bool a=self(self,rem-j,j);c.pop_back();if(a)return true;}return false;};if(gen(gen,q,1))return true;}return false;
}
static W gcd128(W a,W b){if(a<0)a=-a;if(b<0)b=-b;while(b){W r=a%b;a=b;b=r;}return a;}
static I narrow(W a){if(a<numeric_limits<I>::min()||a>numeric_limits<I>::max())throw overflow_error("elimination bound");return (I)a;}
// Exact positive-circuit enumeration. Primitive gcd elimination tracks relation
// coefficients. All sign-covering subsets are enumerated by rare-sign branching.
struct Circuit {const P&p;const vector<V>&Z;int limit,dim,all;vector<int>mask,cover;array<array<I,2*D>,D>basis{};array<int,D>pivot{};vector<int> stack,answer;vector<I> coefficients;
 Circuit(const P&p,const vector<V>&Z,int r):p(p),Z(Z),limit(r),dim(p.d-1),all((1<<(2*p.d))-1){for(auto&z:Z){int m=0;for(int j=0;j<p.d;j++){if(z[j]>0)m|=1<<j;if(z[j]<0)m|=1<<(p.d+j);}mask.push_back(m);}vector<int> ms=mask;sort(ms.begin(),ms.end());ms.erase(unique(ms.begin(),ms.end()),ms.end());cover.assign(all+1,100);cover[0]=0;for(int m=1;m<=all;m++)for(int t:ms)if(m&t)cover[m]=min(cover[m],1+cover[m&~t]);}
 bool dfs(int depth,int present,const vector<int>&R){int missing=all&~present;if(depth+cover[missing]>limit)return false;int bit=0,small=numeric_limits<int>::max();if(missing){for(int j=0;j<2*p.d;j++)if(missing>>j&1){int c=0;for(int a:R)c+=!!(mask[a]&(1<<j));if(c<small){small=c;bit=1<<j;}}if(small==0)return false;}
 for(int at=0;at<(int)R.size();at++){int id=R[at];if(bit&&!(mask[id]&bit))continue;int now=present|mask[id];if(depth+1+cover[all&~now]>limit)continue;++S.circnodes;
 array<I,2*D> row{};for(int j=0;j<dim;j++)row[j]=Z[id][j];row[dim+depth]=1;
 for(int t=0;t<depth;t++){I a=basis[t][pivot[t]],b=row[pivot[t]];if(!b)continue;array<W,2*D> tmp{};W g=0;for(int j=0;j<dim+limit;j++){tmp[j]=(W)a*row[j]-(W)b*basis[t][j];g=gcd128(g,tmp[j]);}assert(g>0);for(int j=0;j<dim+limit;j++)row[j]=narrow(tmp[j]/g);}
 int j=0;while(j<dim&&row[j]==0)j++;if(j==dim){bool good=row[dim+depth]!=0;for(int t=0;t<depth;t++)good&=row[dim+t]!=0&&((row[dim+t]>0)==(row[dim+depth]>0));if(good){answer=stack;answer.push_back(id);coefficients.clear();for(int t=0;t<=depth;t++)coefficients.push_back(row[dim+t]>0?row[dim+t]:-row[dim+t]);for(int j=0;j<p.d;j++){W z=0;for(int t=0;t<=depth;t++)z+=(W)coefficients[t]*Z[answer[t]][j];assert(z==0);}return true;}continue;}
 if(depth+1==limit)continue;basis[depth]=row;pivot[depth]=j;vector<int>rest;for(int k=0;k<(int)R.size();k++)if(k>at||(k<at&&bit&&!(mask[R[k]]&bit)))rest.push_back(R[k]);stack.push_back(id);if(dfs(depth+1,now,rest))return true;stack.pop_back();
 }return false;}
 bool test(){vector<int>R(Z.size());iota(R.begin(),R.end(),0);return dfs(0,0,R);}
};
static void classify(const P&p){if(p.d==6)++S.en6;else if(p.d==7)++S.en7;else abort();int g=0;for(int j=0;j<p.d;j++)g=std::gcd(g,p.w[j]);if(g!=1){++S.gcd;return;}if(one_side(p)>=0){++S.side;return;}
 // Stronger than deleting a whole coordinate: every one-copy deletion must be a vertex.
 for(int i=p.d-1;i>=0;i--)if(!vertex(p.remove(i,true))){++S.del;return;}
 auto Z=differences(p);auto r=solve(Z,p.d);if(r.vertex){++S.vertex;return;}if(r.terms<=5){++S.shortcert;return;}if(short_sum(p,Z)){++S.shortsum;return;}
 if(Circuit(p,Z,5).test()){++S.shortcircuit;return;}
 ++S.high;int index=r.terms;if(index==7&&Circuit(p,Z,6).test())index=6;assert(index>=6);if(p.n==168)++S.at168;else ++S.unknown;
 cout<<"HIGH index "<<index<<" ";printp(p,cout);cout<<" alternatives "<<Z.size()<<"\n";for(int i=0;i<r.terms;i++){cout<<"  "<<r.coeff[i]<<"/"<<r.den<<" :";for(int j=0;j<p.d;j++)cout<<" "<<p.m[j]+Z[r.active[i]][j];cout<<"\n";}cout.flush();
}
int MAX=168,MINW=1,MAXW=255;P p;
static void dfs(Bits B,int prod){int d=p.d,n=p.n;if(d>=6){classify(p);I e=S.en6+S.en7;if(e%100000==0)cerr<<"progress "<<e<<" high "<<S.high<<" memo "<<memo.size()<<" fast "<<S.fast_solves<<" fallback "<<S.exact_fallback<<"\n";}if(d==D)return;
 int rem=max(0,5-d);int lo=d?p.w[d-1]+1:MINW;for(int w=lo;n+(rem+1)*w+rem*(rem+1)/2<=MAX&&(d||w<=MAXW);w++){
  Bits joined=B;for(int c=1;n+c*w+rem*w+rem*(rem+1)/2<=MAX&&prod*(c+1)<=MAX+1;c++){Bits q=B<<(c*w);if((q&joined).any())break;joined|=q;p.w[d]=w;p.m[d]=c;p.d=d+1;p.n=n+c*w;dfs(joined,prod*(c+1));p.w[d]=p.m[d]=0;p.d=d;p.n=n;}
 }
}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="witness"){P q;for(int i=2;i<argc;i++){assert(q.d<D);q.w[q.d]=atoi(argv[i]);q.m[q.d++]=1;q.n+=q.w[q.d-1];}assert(q.n<BMAX);for(int i=0;i<q.d;i++)assert(vertex(q.remove(i,true)));auto Z=differences(q);auto r=solve(Z,q.d);assert(!r.vertex);cout<<"witness initial terms "<<r.terms<<" alternatives "<<Z.size()<<"\n";for(int k=2;k<r.terms;k++){Circuit c(q,Z,k);if(c.test()){cout<<"exact index "<<k<<"\n";return 0;}}cout<<"exact index "<<r.terms<<"\n";return 0;}
 if(argc>1)MAX=atoi(argv[1]);if(argc>2)MINW=atoi(argv[2]);if(argc>3)MAXW=atoi(argv[3]);assert(MAX<=168&&MAX>=1);dfs(Bits(1),1);
 assert(S.en6+S.en7==S.gcd+S.side+S.del+S.vertex+S.shortcert+S.shortsum+S.shortcircuit+S.high);
 cout<<"COMPLETE "<<MAX<<" "<<MINW<<" "<<MAXW<<" en6 "<<S.en6<<" en7 "<<S.en7<<" gcd "<<S.gcd<<" side "<<S.side<<" del "<<S.del<<" vertex "<<S.vertex<<" shortcert "<<S.shortcert<<" shortsum "<<S.shortsum<<" shortcircuit "<<S.shortcircuit<<" high "<<S.high<<" earlier "<<S.unknown<<" at168 "<<S.at168<<" vertex_calls "<<S.vertex_calls<<" memo "<<S.memo<<" solves "<<S.fast_solves<<" exact_fallback "<<S.exact_fallback<<" sep "<<S.sep<<" conv "<<S.conv<<" major "<<S.major<<" circnodes "<<S.circnodes<<"\n";return S.unknown?1:0;
}
