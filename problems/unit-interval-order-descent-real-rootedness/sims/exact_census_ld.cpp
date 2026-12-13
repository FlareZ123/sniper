#include <bits/stdc++.h>
#include <gmpxx.h>
using namespace std;
using U=uint64_t;
constexpr int MAXN=17;
struct Poly{array<U,MAXN> a{}; uint32_t rid=UINT32_MAX; int8_t d=0;};
struct Bracket{long double lo=0,hi=0;};
struct Roots{array<Bracket,MAXN-1> r{};};
struct Table{vector<uint32_t> keys;vector<Poly> vals;vector<Roots> roots;unordered_map<uint32_t,uint32_t> idx;};
Table tab[MAXN]; U choose[MAXN][MAXN];vector<U> euler[MAXN];
long long signs=0,refines=0,hard=0,ambig=0,shared=0,comparisons=0;
uint32_t keysub(const int*r,uint32_t mask){uint32_t key=0;int j=0;while(mask){int i=__builtin_ctz(mask);int k=j+__builtin_popcount(mask & ((1u<<(r[i]+1))-1))-1;key|=1u<<(j+k);mask&=mask-1;j++;}return key;}
Poly& getsub(const int*r,uint32_t mask){int n=__builtin_popcount(mask);uint32_t k=keysub(r,mask);auto &T=tab[n];return T.vals[T.idx.at(k)];}
void decode(uint32_t key,int n,int*r){for(int i=0;i<n;i++){int p=__builtin_ctz(key);key&=key-1;r[i]=p-i;}}
void addmul(Poly&p,const Poly&q,int k,U m){if(k==0){for(int j=0;j<=q.d;j++)p.a[j]+=q.a[j]*m;p.d=max<int>(p.d,q.d);return;}auto &A=euler[k];for(int i=0;i<(int)A.size();i++){U v=A[i]*m;for(int j=0;j<=q.d;j++)p.a[i+j+1]+=v*q.a[j];}p.d=max<int>(p.d,q.d+A.size());}
void groups(Poly&p,const int*r,uint32_t mask,int i,int lim,int k,U m){if(i>lim){addmul(p,getsub(r,mask),k,m);return;}int j=i+1;while(j<=lim&&r[j]==r[i])j++;int len=j-i;for(int z=0;z<=len;z++)groups(p,r,mask&~(((1u<<z)-1)<<i),j,lim,k+z,m*choose[len][z]);}
long double ev(const Poly&p,long double x){long double f=p.a[p.d];for(int i=p.d-1;i>=0;i--)f=f*x+p.a[i];return f;}
int sg(long double a){return (a>0)-(a<0);}
// All acceptance decisions use exact rational signs. Floating arithmetic proposes brackets only.
mpq_class rational(long double x){if(x==0)return 0;int e;long double a=frexpl(abs(x),&e);static_assert(LDBL_MANT_DIG<=64);unsigned long m=(unsigned long)ldexpl(a,LDBL_MANT_DIG);mpq_class y; y.get_num()=m;y.get_den()=1;if(x<0)y.get_num()=-y.get_num();int shift=e-LDBL_MANT_DIG;if(shift>=0)y.get_num()<<=shift;else y.get_den()<<=-shift;y.canonicalize();return y;}
int esign(const Poly&p,long double x){++signs;mpq_class y=rational(x);const mpz_class& a=y.get_num();const mpz_class& b=y.get_den();mpz_class h=p.a[p.d],v=1;for(int i=p.d-1;i>=0;i--){h*=a;v*=b;mpz_addmul_ui(h.get_mpz_t(),v.get_mpz_t(),p.a[i]);}return sgn(h);}
int esignq(const Poly&p,const mpq_class& y){++signs;const mpz_class& a=y.get_num();const mpz_class& b=y.get_den();mpz_class h=p.a[p.d],v=1;for(int i=p.d-1;i>=0;i--){h*=a;v*=b;mpz_addmul_ui(h.get_mpz_t(),v.get_mpz_t(),p.a[i]);}return sgn(h);}
void printp(const Poly&p){for(int i=0;i<=p.d;i++)cerr<<p.a[i]<<",";cerr<<"\n";}
void refine(const Poly&p,Bracket&b,int sr){if(b.lo==b.hi)return;long double m=b.lo+(b.hi-b.lo)*.5L;if(m==b.lo||m==b.hi)return;int s=esign(p,m);if(!s){b={m,m};return;}if(s==sr)b.hi=m;else b.lo=m;++refines;}
// Exact polynomial gcd for the rare ambiguous comparisons.
using Z=mpz_class;using P=vector<Z>;
void trim(P&a){while(!a.empty()&&!a.back())a.pop_back();}
void prim(P&a){trim(a);if(a.empty())return;Z g=0;for(auto&c:a)mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c.get_mpz_t());if(g>1)for(auto&c:a)c/=g;}
P prem(P a,const P&b){assert(!b.empty());while(a.size()>=b.size()){int k=a.size()-b.size();Z lc=a.back(),bc=b.back();for(auto&c:a)c*=bc;for(size_t i=0;i<b.size();i++)mpz_submul(a[i+k].get_mpz_t(),lc.get_mpz_t(),b[i].get_mpz_t());prim(a);}return a;}
P toP(const Poly&a){P p(a.d+1);for(int i=0;i<=a.d;i++)p[i]=a.a[i];return p;}
P gcd(P a,P b){while(!b.empty()){P c=prem(a,b);a=move(b);b=move(c);}return a;}
int signP(const P&p,const mpq_class& y){if(p.empty())return 0;Z h=p.back(),v=1;const Z&a=y.get_num(),&b=y.get_den();for(int i=(int)p.size()-2;i>=0;i--){h*=a;v*=b;mpz_addmul(h.get_mpz_t(),v.get_mpz_t(),p[i].get_mpz_t());}return sgn(h);}
// Exact ordering of two roots, each isolated in its certified bracket. Equality allowed.
bool leRoot(const Poly&p,Bracket a,int i,const Poly&q,Bracket b,int j){++comparisons;if(a.hi<=b.lo)return true;if(a.lo>b.hi)return false;++ambig;
 int sr1=(p.d-1-i)%2?-1:1,sr2=(q.d-1-j)%2?-1:1;
 P g=gcd(toP(p),toP(q));mpq_class al=rational(a.lo),ah=rational(a.hi),bl=rational(b.lo),bh=rational(b.hi);
 auto step=[](const Poly&f,mpq_class&l,mpq_class&r,int sr){if(l==r)return;mpq_class m=(l+r)/2;int s=esignq(f,m);if(!s)l=r=m;else if(s==sr)r=m;else l=m;};
 for(int k=0;k<4096;k++){
  if(ah<=bl)return true;if(al>bh)return false;
  if(g.size()>1){mpq_class l=max(al,bl),r=min(ah,bh);if(l<=r){int x=signP(g,l),y=signP(g,r);if(x==0||y==0||x!=y){++shared;return true;}}}
  step(p,al,ah,sr1);step(q,bl,bh,sr2);
 }
 cerr<<"unresolved root comparison\n";abort();
}
Bracket isolate(const Poly&p,long double l,long double r,int sr){assert(l<r);assert(esign(p,l)==-sr);assert(esign(p,r)==sr);
 // approximate location inside a proven isolating gap
 long double L=l,R=r;for(int z=0;z<100;z++){long double m=(L+R)/2;if(m==L||m==R)break;if(sg(ev(p,m))==sr)R=m;else L=m;if(R-L<1e-13L*(1+abs(m)))break;}
 long double x=(L+R)/2,rad=1e-11L*(1+abs(x));
 long double a=max(l,x-rad),b=min(r,x+rad);int sa=esign(p,a),sb=esign(p,b);
 if(!sa)return {a,a};if(!sb)return {b,b};if(a<b&&sa==-sr&&sb==sr)return {a,b};
 ++hard;Bracket z{l,r};for(int k=0;k<200;k++){long double wid=z.hi-z.lo;if(wid<=1e-11*(1+abs(z.hi))||z.lo==z.hi)break;long double m=z.lo+(z.hi-z.lo)*.5L;if(m==z.lo||m==z.hi)break;refine(p,z,sr);}return z;
}
Roots terminalRoots(Poly&p,Poly&q,Roots& qr){assert(q.d<=p.d&&q.d+1>=p.d);Roots out;
 if(!p.d)return out;
 // Refine each prior root bracket until p has the required sign at both ends.
 for(int i=0;i<q.d;i++){int s=(q.d-i)%2?-1:1,sr=(q.d-1-i)%2?-1:1;Bracket&b=qr.r[i];for(int z=0;;z++){if(esign(p,b.lo)==s&&esign(p,b.hi)==s)break;if(z>=100||b.lo==b.hi){cerr<<"terminal sign failure\n";printp(p);printp(q);cerr<<setprecision(17)<<b.lo<<","<<b.hi<<"\n";abort();}Bracket old=b;refine(q,b,sr);if(b.lo==old.lo&&b.hi==old.hi){cerr<<"terminal brackets require more precision\n";printp(p);printp(q);abort();}}}
 int off=p.d-q.d;long double B=1;for(int i=0;i<p.d;i++)B=max(B,2+ceil((long double)p.a[i]/p.a[i+1]));
 for(int i=0;i<p.d;i++){int j=i-off;long double l=j<0?-B:qr.r[j].hi,r=j+1<q.d?qr.r[j+1].lo:0;int sr=(p.d-1-i)%2?-1:1;out.r[i]=isolate(p,l,r,sr);}
 return out;
}
void make(int n,uint32_t key,const int*r,bool final){Poly p;uint32_t all=(1u<<n)-1;int cut=-1;for(int i=0;i<n-1;i++)if(r[i]==i){cut=i;break;}
 if(cut>=0){if(final)return;uint32_t a=(1u<<(cut+1))-1;const Poly& l=getsub(r,a);const Poly&h=getsub(r,all^a);p.d=l.d+h.d;for(int i=0;i<=l.d;i++)for(int j=0;j<=h.d;j++)p.a[i+j]+=l.a[i]*h.a[j];}
 else {groups(p,r,all^1u,1,r[0],0,1);Poly& q=getsub(r,all^1u);Roots tmp;Roots& qr=q.rid==UINT32_MAX?tmp:tab[n-1].roots[q.rid];auto rr=terminalRoots(p,q,qr);p.rid=tab[n].roots.size();tab[n].roots.push_back(rr);}
 auto &T=tab[n];T.idx.emplace(key,T.keys.size());T.keys.push_back(key);T.vals.push_back(p);
}
void gen(int n,int i,int prev,uint32_t key,int*r,bool final){if(i==n){make(n,key,r,final);return;}for(int k=max(i,prev);k<n;k++){r[i]=k;gen(n,i+1,k,key|(1u<<(i+k)),r,final);}}
void pairs(int n){auto&T=tab[n];int r[MAXN];long long tested=0;for(size_t i=0;i<T.keys.size();i++){uint32_t key=T.keys[i];auto&p=T.vals[i];if(p.rid==UINT32_MAX)continue;decode(key,n,r);auto&pr=T.roots[p.rid];for(int j=0;j<n-1;j++)if(r[j]<r[j+1]){uint32_t k=key^(3u<<(j+r[j]));auto &q=T.vals[T.idx.at(k)];auto&qr=T.roots[q.rid];++tested;assert(q.d>=p.d&&q.d<=p.d+1);int off=q.d-p.d;for(int l=0;l<q.d-1;l++){if((l-off>=0&&!leRoot(p,pr.r[l-off],l-off,q,qr.r[l+1],l+1))||!leRoot(q,qr.r[l],l,p,pr.r[l+1-off],l+1-off)){cerr<<"INTERPOLATION FAILURE n="<<n<<" key="<<key<<" edge="<<j<<" r=";for(int k=0;k<n;k++)cerr<<r[k]<<",";cerr<<"\n";printp(p);printp(q);abort();}}}}cerr<<"PAIRS n="<<n<<" connected edges="<<tested<<" root comparisons="<<comparisons<<" ambiguous="<<ambig<<" shared="<<shared<<"\n";}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):14;assert(maxn>=2&&maxn<=16);for(int n=0;n<MAXN;n++){choose[n][0]=choose[n][n]=1;for(int k=1;k<n;k++)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}euler[0]={1};euler[1]={1};for(int n=2;n<MAXN;n++){euler[n].resize(n);for(int k=0;k<n;k++){if(k<n-1)euler[n][k]+=(k+1)*euler[n-1][k];if(k)euler[n][k]+=(n-k)*euler[n-1][k-1];}}Poly p;p.a[0]=1;tab[0].keys={0};tab[0].vals={p};tab[0].idx[0]=0;long long C=1,prevC=1;int r[MAXN];for(int n=1;n<=maxn;n++){prevC=C;C=C*(4*n-2)/(n+1);auto&T=tab[n];bool final=n==maxn;long long len=final?prevC:C;T.keys.reserve(len);T.vals.reserve(len);T.idx.reserve(len);T.roots.reserve(prevC);gen(n,0,0,0,r,final);assert(T.keys.size()==len&&T.roots.size()==prevC);cerr<<"DONE n="<<n<<" all="<<C<<" connected="<<prevC<<" exact signs="<<signs<<" refinements="<<refines<<" fallback="<<hard<<"\n";pairs(n);}}
