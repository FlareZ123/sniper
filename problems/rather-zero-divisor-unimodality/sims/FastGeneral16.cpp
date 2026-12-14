// Exact accelerator for GeneralEnumerate16.py. All acceptance tests are
// integer inequalities. Floating point is only a guess for the early endpoint;
// the endpoint is always tested exactly. Failed shortcuts are emitted for
// the existing Python gate (not counted as passes).
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using U=uint64_t;using W=__uint128_t;
using Z=boost::multiprecision::uint256_t;
using X=boost::multiprecision::uint512_t;
constexpr U S=1ULL<<48;
constexpr W CAP=W(1)<<80;
constexpr int MAXW=16,MAXE=32,NB=1152;
string str(W x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int bits(W x){if(x>>64)return 128-__builtin_clzll(U(x>>64));return x?64-__builtin_clzll(U(x)):0;}
W cdiv(W a,W b){assert(b);return a/b+(a%b!=0);}
Z cdivZ(const Z&a,const Z&b){assert(b!=0);return a/b+(a%b!=0);}
W tomax(const Z&x){assert(x<(Z(1)<<128));return x.convert_to<W>();}
W pmul(W a,W b,W cap=CAP){if(a==0||b==0)return 0;if(a>(cap-1)/b)return cap;return a*b;}
U mulS(U a,U b){return U(cdiv(W(a)*b,S));}
array<U,20> etab;
void init_exp(){etab[0]=U(cdiv(W(S)*(2*4096ULL*4096-2*4096+1),2*4096ULL*4096));for(int i=1;i<20;i++)etab[i]=mulS(etab[i-1],etab[i-1]);}
// Exact same upward rounded alternating-series bound as EightFactors99.py.
U ex(W num,W den){assert(den);if(num/den>=64)return 1;assert(bits(num)+12<=128);U m=U((num<<12)/den),out=S;int i=0;while(m){if(m&1)out=mulS(out,etab[i]);m>>=1;i++;}return out;}
// Upper logarithm of x/S for x>=S, exact atanh series and geometric tail.
W logup(W x){if(x<=S)return 0;int k=bits(x)-bits(S);if(x<(W(S)<<k))--k;U u=U(cdiv(x,W(1)<<k));U y=U(cdiv(W(S)*(u-S),u+S)),y2=mulS(y,y),t=y;W ans=0;
 for(int j=0;j<7;j++){ans+=cdiv(W(2)*t,2*j+1);t=mulS(t,y2);}ans+=cdiv(W(2)*t*S,W(15)*(S-y2));
 return W(k)*cdiv(W(693147180559946ULL)*S,1000000000000000ULL)+ans;}
// lower log, used for the square denominator; truncated positive series.
W logdown(W x){if(x<=S)return 0;int k=bits(x)-bits(S);if(x<(W(S)<<k))--k;U u=U(x>>k),y=U(W(S)*(u-S)/(u+S)),y2=U(W(y)*y/S),t=y;W ans=0;
 for(int j=0;j<7;j++){ans+=W(2)*t/(2*j+1);t=U(W(t)*y2/S);}return W(k)*(W(693147180559945ULL)*S/1000000000000000ULL)+ans;}
W entropy(W sum,U r,W baseL){W ans=W(r)*logup(S+cdiv(sum,r));W sub=logdown(baseL);return ans>sub?ans-sub:0;}
struct Local { W pe=CAP,phi=0,A1=0,C=0,Q=0; Z A2=0;};
vector<int> primes;vector<array<Local,MAXE+1>> tbl;
void init_primes(int m){vector<bool> p(m+1,true);p[0]=p[1]=false;for(int i=2;i<=m;i++)if(p[i]){primes.push_back(i);if(i<=m/i)for(int j=i*i;j<=m;j+=i)p[j]=false;}
 tbl.resize(primes.size());for(size_t i=0;i<primes.size();i++){U p=primes[i];array<W,MAXE+1> pp{},phi{};pp[0]=phi[0]=1;for(int e=1;e<=MAXE;e++){pp[e]=pmul(pp[e-1],p);if(pp[e]>=CAP)break;phi[e]=pp[e-1]*(p-1);auto&v=tbl[i][e];v.pe=pp[e];v.phi=phi[e];v.A1=pp[e]+W(e)*phi[e];v.Q=pp[e/2];v.C=0;v.A2=0;for(int j=0;j<=e;j++){W b=pp[j]*phi[e-j];if(2*j>=e)v.C+=b;v.A2+=Z(b)*pp[j];}}}}
struct Stats {W n=1,phi=1,A1=1,C=1,Q=1;Z A2=1;};
Stats times(const Stats&a,const Local&b){assert(a.n<CAP&&b.pe<CAP&&a.n<=CAP/b.pe);return {a.n*b.pe,a.phi*b.phi,a.A1*b.A1,a.C*b.C,a.Q*b.Q,a.A2*b.A2};}
struct Moments{W N,S1;Z S2;};
Moments moments(const Stats&s){W n=s.n;Z S2=s.A2+3*Z(n)-1+3*Z(s.Q-1)-Z(n)*n-2*Z(s.A1)-2*(Z(s.C)-n);assert(s.C>=n&&s.A1>=2*n);return {n-s.phi-1,s.A1-2*n+1-(s.Q-1),S2};}
// All profiles obey n<2^80, T<2^20, K<2^34. Therefore the exact
// degree moments and all polynomial products below fit 512 bits.
bool gate(U J,const Moments&m){if(J<=1)return true;Z N=m.N,S1=m.S1;Z N2=N*N;Z den=2*N+4*S1;
 if(Z(J-1)*den<=N2 && 2*S1*(Z(J)*J-1)<N*(N+1))return true;
 if(Z(J)*den>N2)return false;Z sub=cdivZ(2*Z(J)*S1,N)+J;if(sub>=N)return false;W L=m.N-tomax(sub);
 if(4*bits(L)<=256 && 2*bits(J)+int(boost::multiprecision::msb(m.S2))+1+bits(L)+1<=256 && 3*bits(J)+2*bits(m.S1)+1<=256){Z l=L,j=J;return j*j*m.S2*l+j*j*j*S1*S1<l*l*l*l;}
 X l=L,j=J;return j*j*X(m.S2)*l+j*j*j*X(S1)*X(S1)<l*l*l*l;}
U early(U K,const Moments&m){assert(K>1);U hi=K-1;if(gate(hi,m))return hi;long double N=(long double)m.N;
 long double estimate=0.98L*sqrtl(N*N*N/m.S2.convert_to<long double>());U lo=1;U j=(isfinite(estimate)&&estimate>1)?U(min(estimate,(long double)(hi-1))):1;
 if(gate(j,m)){lo=j;if(j>=100)return j;}else hi=j;
 while(hi>lo+1){U mid=lo+(hi-lo)/2;if(gate(mid,m))lo=mid;else hi=mid;}return lo;}
struct Hist {array<W,NB> weight{};array<W,NB> lower{};vector<int> used;int shift=0;W sum=0,c=0,D=0;U count=0;
 explicit Hist(W n,U J){W u=n/(W(J+1)*64);shift=max(0,bits(u)-1);}
 void add(W b,W delta){W x=delta>>shift;int i;W low;if(x<64){i=int(x);low=x;}else{int k=bits(x)-5;int top=int(x>>k);assert(16<=top&&top<32);i=64+(k-2)*16+top-16;low=W(top)<<k;}assert(i>=0&&i<NB);if(!weight[i]){used.push_back(i);lower[i]=low<<shift;}else assert(lower[i]==(low<<shift));weight[i]+=b;sum+=b;++count;}
};
// Complement-pair enumeration: one vector per pair, lex smaller than complement.
template<class N>struct PairGen {int w;const int *ps,*es;Hist&h;array<array<N,MAXE+1>,MAXW> phi{};
 PairGen(int w,const int*p,const int*e,Hist&h):w(w),ps(p),es(e),h(h){for(int i=0;i<w;i++){phi[i][0]=1;phi[i][1]=p[i]-1;for(int j=2;j<=e[i];j++)phi[i][j]=phi[i][j-1]*N(p[i]);}}
 void rec(int i,N u,N v,bool less,bool nz){if(i==w){if(less&&nz){N a=max(u,v),b=min(u,v);h.add(W(b),W(a-b));}else if(!less&&nz)h.c=W(u);return;}
  int end=less?es[i]:es[i]/2;for(int j=0;j<=end;j++)rec(i+1,u*phi[i][j],v*phi[i][es[i]-j],less||2*j<es[i],nz||j>0);}
};
// A histogram aggregates b_i, the smaller totient in each complementary
// pair, with a LOWER bound on its deficit a_i-b_i. This also upper bounds
// the square-zero clique term: its multiplicity is b_i, its required
// singleton cap is at most the untruncated linear cap, and actual deficit
// is at least a_i-b_i. Add the self-complement clique once at deficit zero.
// A chain partition of the full divisor lattice has width chains; each
// group has at most one required ordinary block. The clique is one more
// group. Jensen's inequality gives log product <= r log(1+sum/r).
struct Check {Hist &H;U r;U shape_a;U intervals=0;W maxL=0;
 bool interval(U lo,U hi){assert(lo>=6&&W(hi)*2<=H.D&&lo<=hi);W D=H.D;
  W F=H.c*S,B=H.c*S;for(int i:H.used){W b=H.weight[i],d=H.lower[i];F+=b*ex(W(lo-1)*d,20*D);B+=b*ex(W(lo+1)*d,D);}assert(H.sum+H.c<CAP);
  W fsum=cdiv(F,D),bsum=cdiv(B,D);W baseL=S;if(H.c)baseL+=tomax(Z(H.c-1)*(lo-1)*S/D);
  W f=entropy(cdiv(W(11)*(hi+1)*fsum,4),r,baseL);
  for(U t:{8,6,4,12,16,24,32}){W a=entropy(cdiv(W(t)*(hi+1)*fsum,t-1),r,baseL);
   W b=entropy(cdiv(W(11)*t*(hi+1)*bsum,W(4)*(t-1)),r,baseL);
   W x1=W(19)*(lo-1)*S/(20*t),x2=W(19)*(lo+1)*S/(20*t);if(x1<=f)continue;U V=ex(x1-f,S),Q=ex(x2-f,S);
   W mu=b+S+W(r)*Q;if(mu>=W(lo+1)*S)continue;
   // lambda=1 count moment: E exp(r') <= exp(b), and hence E r'<=b+1,
   // E r'(r'-1)<=b^2+2b+2. Far part uses r and r(r-1).
   Z eta=cdivZ(Z(b)*b,S)+2*Z(b)+2*S+Z(r)*(r-1)*Q;
   Z z=cdivZ(400*(cdivZ(Z(a)*a,S)+2*Z(a)+2*S),361);
   Z near=cdivZ(Z(D)*t*z,2*Z(lo)*(Z(t)*(D-hi+1)-D));
   Z far=cdivZ(Z(hi)*D*V,2*Z(D-hi+1));
   Z pair=cdivZ(Z(D-lo)*eta*S,2*Z(D)*(W(lo+1)*S-mu));
   if(W(lo+1)>r){Z simple=cdivZ(Z(D-lo)*r*(r-1)*S,2*Z(D)*(lo+1-r));if(simple<pair)pair=simple;}
   Z L=near+far+pair;if(20*L<9*S){++intervals;maxL=max(maxL,tomax(L));return true;}
  }return false;}
 bool cover(U lo,U hi,int depth=0){if(lo>hi)return true;if(interval(lo,hi))return true;if(lo==hi||depth>=24)return false;U mid=lo+(hi-lo)/2;return cover(lo,mid,depth+1)&&cover(mid+1,hi,depth+1);}
};
struct Plan {int w;U K,C;int pmax;U width,a;array<int,MAXW> e{};};
struct Counter{U tuples=0,early=0,interval=0,fallback=0,intervals=0;W maxn=0,maxL=0;};
struct Runner {Plan p;W lim;int np;array<int,MAXW> ps{},ep{},idxs{};array<int,MAXE+1> counts{};int O=0;U T=1;Counter c;bool earlyOnly=false;ostream &bad;
 Runner(Plan P,ostream&b,bool eo):p(P),lim(W(P.K)*P.K*P.C),np(int(upper_bound(primes.begin(),primes.end(),P.pmax)-primes.begin())),earlyOnly(eo),bad(b){for(int i=0;i<p.w;i++){assert(p.e[i]>=1&&p.e[i]<=MAXE);counts[p.e[i]]++;O+=p.e[i];T*=p.e[i]+1;}assert(T<(1ULL<<20)&&p.K<(1ULL<<34)&&lim<CAP);}
 bool lowerok(int start,int remaining,W pre,W bound){int i=start;for(int e=MAXE;e>=1;e--)for(int k=0;k<counts[e];k++){assert(i<np);W x=tbl[i++][e].pe;pre=pmul(pre,x,bound);if(pre>=bound)return false;}assert(i==start+remaining);return true;}
 void leaf(const Stats& s){++c.tuples;c.maxn=max(c.maxn,s.n);assert(s.n<lim*ps[0]*ps[0]&&s.n<CAP);Moments m=moments(s);U J=early(p.K,m);assert(gate(J,m));if(J==p.K-1){++c.early;return;}
  bool ok=false;if(!earlyOnly&&J>=5){Hist h(s.n,J);if(s.n<=numeric_limits<U>::max())PairGen<U>(p.w,ps.data(),ep.data(),h).rec(0,1,1,false,false);else PairGen<W>(p.w,ps.data(),ep.data(),h).rec(0,1,1,false,false);
   bool sig=true;for(int i=0;i<p.w;i++)sig&=ep[i]%2==0;assert(h.count==(T-2-sig)/2&&bool(h.c)==sig);h.D=m.N-h.sum-h.c+sig;assert(h.D>0&&h.D<=m.N);U hi=U(min(W(p.K-1),(h.D-1)/2));Check ck{h,p.width,p.a};ok=ck.cover(J+1,hi);c.intervals+=ck.intervals;c.maxL=max(c.maxL,ck.maxL);}
  if(ok){++c.interval;return;}++c.fallback;bad<<p.w<<' '<<p.K<<' '<<J;for(int i=0;i<p.w;i++)bad<<' '<<ps[i];for(int i=0;i<p.w;i++)bad<<' '<<ep[i];bad<<'\n';}
 void rec(int i,int start,W bound,const Stats&s){int rem=p.w-i-1;if(rem==0){int e=1;while(!counts[e])++e;ep[i]=e;for(int j=start;j<np;j++){auto&v=tbl[j][e];if(pmul(s.n,v.pe,bound)>=bound)break;ps[i]=primes[j];idxs[i]=j;leaf(times(s,v));}return;}
  for(int e=1;e<=MAXE;e++)if(counts[e]){--counts[e];ep[i]=e;for(int j=start;j<np-rem;j++){auto&v=tbl[j][e];W q=primes[j],bnd=bound;if(i==0){W x=1;for(int k=0;k<O-2&&x<lim;k++)x=pmul(x,q,lim);if(x>=lim)break;bnd=lim*q*q;assert(bnd<CAP);}W nn=pmul(s.n,v.pe,bnd);if(nn>=bnd){if(i==0)continue;break;}if(!lowerok(j+1,rem,nn,bnd)){if(i==0)continue;break;}ps[i]=int(q);idxs[i]=j;rec(i+1,j+1,bnd,times(s,v));}++counts[e];}
 }
 void run(){if(np>=p.w)rec(0,0,0,Stats{});assert(c.tuples==c.early+c.interval+c.fallback);}
};
int main(int argc,char**argv){if(argc<4){cerr<<"usage: FastGeneral16 PLAN W FallbackFile [early-only] [start,end profile indexes]\n";return 2;}ifstream in(argv[1]);assert(in);int w=atoi(argv[2]);ofstream bad(argv[3]);assert(bad);bool eo=argc>4&&string(argv[4])=="early-only";int start=argc>5?atoi(argv[5]):0,end=argc>6?atoi(argv[6]):INT_MAX;vector<Plan> plans;Plan p;int pmax=2;while(in>>p.w>>p.K>>p.C>>p.pmax>>p.width>>p.a){for(int i=0;i<p.w;i++)in>>p.e[i];if(p.w==w){plans.push_back(p);pmax=max(pmax,p.pmax);}}assert(in.eof());init_exp();init_primes(pmax);Counter tot;for(int i=start;i<int(plans.size())&&i<end;i++){Runner r(plans[i],bad,eo);r.run();auto c=r.c;tot.tuples+=c.tuples;tot.early+=c.early;tot.interval+=c.interval;tot.fallback+=c.fallback;tot.intervals+=c.intervals;tot.maxn=max(tot.maxn,c.maxn);tot.maxL=max(tot.maxL,c.maxL);
 cout<<w<<' '<<i<<" e";for(int j=0;j<w;j++)cout<<' '<<r.p.e[j];cout<<" tuples "<<c.tuples<<" early "<<c.early<<" interval "<<c.interval<<" fallback "<<c.fallback<<" intervals "<<c.intervals<<" maxn "<<str(c.maxn)<<" maxL "<<str(c.maxL)<<endl;}
 cout<<"TOTAL "<<w<<" tuples "<<tot.tuples<<" early "<<tot.early<<" interval "<<tot.interval<<" fallback "<<tot.fallback<<" intervals "<<tot.intervals<<" maxn "<<str(tot.maxn)<<" maxL "<<str(tot.maxL)<<endl;
}
