#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using Z=mpz_class; using ll=long long;
struct Aff{ll a,b;ll at(ll n)const{return a*n+b;}bool operator<(const Aff&o)const{return tie(a,b)<tie(o.a,o.b);}bool operator==(const Aff&o)const{return a==o.a&&b==o.b;}};
Aff sub(Aff x,Aff y){return{x.a-y.a,x.b-y.b};} Aff sc(Aff x,ll a){return{x.a*a,x.b*a};}
ll floor_div(ll a,ll b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}ll stable(Aff f,ll n){return f.a>0?max(n,1+floor_div(-f.b,f.a)):f.a<0?max(n,1+floor_div(f.b,-f.a)):n;}
ll c2(ll n){return n*(n-1)/2;}
struct Pat{vector<int>d,o,g;int S()const{return accumulate(d.begin(),d.end(),0);}};
vector<Pat> pats;
void rec(Pat p,int maxS){if(p.d.size()>1)pats.push_back(p);int S=p.S();for(int d=2;d<=maxS-S;d++)for(int g=1;2*g<=d;g++){
 if(d<=p.d.back()+2*g-1){Pat x=p;x.d.push_back(d);x.o.push_back(p.o.back());x.g.push_back(g);rec(x,maxS);}
 if(g<=p.d.back()){Pat x=p;x.d.push_back(d);x.o.push_back(1-p.o.back());x.g.push_back(g);rec(x,maxS);}
}}
struct Forms{vector<Aff>U,V;ll n0,nt;};
Forms forms(const Pat&p){vector<Aff>A={{1,0}};for(size_t i=0;i<p.g.size();i++){auto a=A.back();if(p.o[i]==p.o[i+1])a.b+=p.g[i];else a={2*a.a,2*a.b-p.d[i]+p.g[i]};A.push_back(a);}Forms f;f.n0=0;for(size_t i=0;i<A.size();i++){auto a=A[i],h=Aff{2*a.a,2*a.b-p.d[i]};f.n0=max(f.n0,-floor_div(a.b-p.d[i],a.a));f.U.push_back(p.o[i]?h:a);f.V.push_back(p.o[i]?a:h);}f.nt=f.n0;for(auto u:f.U)for(auto v:f.V){f.nt=stable(sub(u,v),f.nt);f.nt=stable(sub(sc(u,2),v),f.nt);f.nt=stable(sub(sc(v,2),u),f.nt);}return f;}
struct Pair{ll a0,lambda;int d;};
struct Term{int sign,k;ll E0,EL;vector<Pair> P;vector<pair<ll,ll>> extra;};
// All affine forms evaluated at n0, with slopes retained for the stable tail;
// for finite exceptional n use zero slopes. Feasible permutations have constant slack.
vector<Term> terms(Forms f,ll n,bool tail,int S,int &D){
 vector<Aff>U=f.U,V=f.V;for(auto &u:U){u.b=u.at(n);if(!tail)u.a=0;}for(auto &v:V){v.b=v.at(n);if(!tail)v.a=0;}
 int m=U.size();vector<Aff>es=U;es.insert(es.end(),V.begin(),V.end());sort(es.begin(),es.end(),[](Aff a,Aff b){return tie(a.b,a.a)<tie(b.b,b.a);});es.erase(unique(es.begin(),es.end()),es.end());for(size_t i=1;i<es.size();i++)assert(es[i].b>es[i-1].b);
 ll baseE=0,baseEL=0,baseQ=0,dm=0;for(int i=0;i<m;i++){Aff u=U[i],v=V[i];ll e=llabs(u.b-v.b),l=u.b>=v.b?u.a-v.a:v.a-u.a;if(u.b==v.b)assert(u.a==v.a||!tail);baseE+=c2(e);baseEL+=l*e+c2(l);baseQ+=l*l;dm+=max(0LL,u.b-v.b);}
 vector<int>p(m);iota(p.begin(),p.end(),0);vector<Term> out;D=0;
 do{Term t;t.sign=1;t.k=0;t.E0=-baseE;t.EL=-baseEL;ll Q=-baseQ,ds=0;bool ok=true;for(int i=0;i<m;i++){for(int j=i+1;j<m;j++)if(p[i]>p[j])t.sign=-t.sign;Aff u=U[i],v=V[p[i]];Aff a=u.b<=v.b?u:v,h=u.b<=v.b?v:u;ll d=2*a.b-h.b;if(d<0){ok=false;break;}assert(!tail||2*a.a==h.a);assert(a.b>=d);ds+=d;t.P.push_back({a.b,a.a,(int)d});ll e=h.b-a.b,l=h.a-a.a;t.E0+=c2(e);t.EL+=l*e+c2(l);Q+=l*l;t.k+=max(0LL,u.b-v.b);}
 if(!ok)continue;t.k-=dm;assert(t.k>=0&&ds==S-3*t.k);assert(Q==0);assert(t.E0>=0&&t.EL>=0);ll deg=t.EL;for(auto a:t.P)deg+=3*a.lambda*a.d;
 for(size_t j=0;j+1<es.size();j++){ll x=es[j].b,y=es[j+1].b,delta=0,nd=0;for(int i=0;i<m;i++){delta+=(V[i].b<=x)-(U[i].b<=x);nd+=(V[p[i]].b<=x&&x<U[i].b);}int ex=nd-max(0LL,delta);assert(ex>=0);if(ex){assert(es[j].a==es[j+1].a);for(ll h=x;h<y;h++)for(int e=0;e<ex;e++)t.extra.push_back({h,es[j].a});deg+=3*es[j].a*ex*(y-x);}}
 assert((int)t.extra.size()==t.k);D=max(D,(int)deg);out.push_back(move(t));
 }while(next_permutation(p.begin(),p.end()));return out;
}
// Signed q packing. Each coefficient of q is strictly less than 2^(w-1) in absolute value.
unsigned long w;Z q;vector<Z>Qfac;
Z mon(ll n){assert(n>=0);return Z(1)<<(w*n);}Z qm(ll n){return mon(n)-1;}
Z exactdiv(const Z&a,const Z&b){assert(b!=0&&mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));Z c;mpz_divexact(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return c;}
Z gauss(int n,int k){if(k<0||k>n)return 0;return exactdiv(Qfac[n],Qfac[k]*Qfac[n-k]);}
// Polynomials in B,X; sparse map, packed q coefficient.
using Key=pair<int,int>;using P=map<Key,Z>;
P one(){return {{{0,0},1}};}P lin(int b,int x,const Z&c){P p;if(c!=0)p[{b,x}]=c;return p;}
void padd(P&a,const P&b,const Z&s=1,int db=0,int dx=0){for(auto &kv:b){Key k={kv.first.first+db,kv.first.second+dx};Z&z=a[k];z+=s*kv.second;if(z==0)a.erase(k);}}
P mul(const P&a,const P&b){P c;for(auto&x:a)for(auto&y:b){Key k={x.first.first+y.first.first,x.first.second+y.first.second};c[k]+=x.second*y.second;}for(auto it=c.begin();it!=c.end();){if(it->second==0)it=c.erase(it);else++it;}return c;}
P qlin(ll a,ll l,int b=0){P p;p[{b,0}]=-1;p[{b,(int)l}]+=mon(a);if(p[{b,0}]==0)p.erase({b,0});return p;}
P Gfactor(ll a,ll l){P p=one();padd(p,qlin(a,l,1));return p;}
P Rnum(Pair a){int d=a.d;P out;for(int s=0;s<=d;s++)for(int j=0;j<=min(s,d-s);j++){
 int t=d-s-j;Z c=exactdiv(Qfac[d],Qfac[s]*Qfac[j]*Qfac[t])*gauss(s,j)*Qfac[j];c<<=w*c2(j);ll E=c2(a.a0-s)-c2(a.a0-d)+(a.a0-j)*t;ll EL=a.lambda*(2*(d-s)-j);assert(E>=0&&EL>=0);c<<=w*E;P p=one();for(int i=0;i<s;i++)p=mul(p,qlin(a.a0-i,a.lambda));for(int i=0;i<j;i++)p=mul(p,qlin(a.a0-s-i,a.lambda));for(int i=0;i<t;i++)p=mul(p,qlin(a.a0-s-i,a.lambda));for(int h=0;h<s;h++)p=mul(p,Gfactor(a.a0-s+h,a.lambda));padd(out,p,c,d-s,EL);
 }return out;}
P extra_num(ll h,ll l){P p=mul(qlin(h+1,l),Gfactor(h,l));P out;padd(out,p,mon(h),0,l);return out;}
P numerator(const vector<Term>&ts,int S){P out;map<tuple<ll,ll,int>,P>cache;map<pair<ll,ll>,P>cache2;for(auto&t:ts){P p=one();Z denom=1;for(auto a:t.P){auto k=make_tuple(a.a0,a.lambda,a.d);auto it=cache.find(k);if(it==cache.end())it=cache.emplace(k,Rnum(a)).first;p=mul(p,it->second);denom*=Qfac[a.d];}for(auto h:t.extra){auto it=cache2.find(h);if(it==cache2.end())it=cache2.emplace(h,extra_num(h.first,h.second)).first;p=mul(p,it->second);}Z c=exactdiv(Qfac[S],denom);c*=t.sign;c<<=w*t.E0;padd(out,p,c,2*t.k,t.EL);}return out;}
// Borrowed balanced recovery / Taylor shift method from shift-certificate-fast-agent20.cpp.
vector<Z> unpack(const Z&z,unsigned long w){if(z==0)return {};Z absz=z>=0?z:-z;size_t len=0;size_t limbs=(mpz_sizeinbase(absz.get_mpz_t(),2)+63)/64,chunk=w/64;vector<uint64_t>a(limbs+chunk+1,0);mpz_export(a.data(),&len,-1,8,0,0,absz.get_mpz_t());size_t groups=(len+chunk-1)/chunk;Z base=Z(1)<<w,half=Z(1)<<(w-1),c;int carry=0;vector<Z>p;p.reserve(groups+1);for(size_t i=0;i<groups;i++){mpz_import(c.get_mpz_t(),chunk,-1,8,0,0,a.data()+i*chunk);c+=carry;if(c>=half){c-=base;carry=1;}else carry=0;p.push_back(z>=0?c:-c);}if(carry)p.push_back(z>=0?Z(1):Z(-1));while(!p.empty()&&p.back()==0)p.pop_back();return p;}
ll qpos=0,qmixed=0,zeros=0,checks=0,maxdeg=0,suffixpass=0,maxsuffix=0,packedpass=0,packedfallback=0;
// For an exact balanced q packing, all coefficients are nonnegative iff every
// canonical unsigned base digit is < base/2. Estimate a conservative L1 bound
// directly from the raw canonical digits; then P(1) is uniquely recovered mod
// (base-1), and division by base-1 computes the exact packed suffix quotient.
bool positive(const Z&v){checks++;if(v==0){zeros++;return true;}if(v<0)return false;Z p=v;unsigned long common=mpz_scan1(p.get_mpz_t(),0)/w;mpz_fdiv_q_2exp(p.get_mpz_t(),p.get_mpz_t(),common*w);Z base=Z(1)<<w,half=Z(1)<<(w-1),mod=base-1;int passed=0;
 for(;passed<128;passed++){
  if(p==0){qpos++;packedpass++;if(passed){suffixpass++;maxsuffix=max(maxsuffix,(ll)passed);}return true;}if(p<0)return false;
  size_t len=0,chunk=w/64,limbs=(mpz_sizeinbase(p.get_mpz_t(),2)+63)/64;vector<uint64_t>a(limbs+chunk,0);mpz_export(a.data(),&len,-1,8,0,0,p.get_mpz_t());size_t groups=(len+chunk-1)/chunk;
  if(!passed)maxdeg=max(maxdeg,(ll)groups-1);bool nonneg=true;unsigned long maxbits=1;
  for(size_t i=0;i<groups;i++){bool neg=a[(i+1)*chunk-1]>>63;nonneg&=!neg;for(size_t j=chunk;j>0;j--){uint64_t x=a[i*chunk+j-1];if(neg)x=~x;if(x){maxbits=max(maxbits,(unsigned long)(64*(j-1)+64-__builtin_clzll(x)+1));break;}}}
  if(nonneg){qpos++;packedpass++;if(passed){suffixpass++;maxsuffix=max(maxsuffix,(ll)passed);}return true;}
  unsigned long logg=0;for(size_t x=groups-1;x;x>>=1)logg++;if(maxbits+logg>w-2)break; // norm < 2^(w-2); quotient stays representable
  Z sum;mpz_mod(sum.get_mpz_t(),p.get_mpz_t(),mod.get_mpz_t());if(sum>=half)sum-=mod;if(sum<0)return false;p=exactdiv(p-sum,mod);
 }
 packedfallback++;if(p==0){qpos++;return true;}if(p<0)return false;auto a=unpack(p,w);
 for(int step=passed;step<passed+128;step++){
  bool ok=true;for(auto&c:a)if(c<0){ok=false;break;}
  if(ok){qpos++;if(step){suffixpass++;maxsuffix=max(maxsuffix,(ll)step);}return true;}
  Z sum=0;for(auto &c:a)sum+=c;if(sum<0)return false;
  if(a.size()==1)return true;
  for(int i=(int)a.size()-2;i>=0;i--)a[i]+=a[i+1];a.erase(a.begin());
 }
 qmixed++;Z norm=0;for(auto &c:a)norm+=c>=0?c:-c;unsigned long W=mpz_sizeinbase(norm.get_mpz_t(),2)+a.size()+2;W=(W+63)/64*64;
 vector<Z> powers;Z Q=(Z(1)<<W)+1;powers.push_back(Q);while((1ULL<<powers.size())<a.size())powers.push_back(powers.back()*powers.back());
 for(size_t j=0;a.size()>1;j++){vector<Z> next;next.reserve((a.size()+1)/2);for(size_t i=0;i<a.size();i+=2){Z v=a[i];if(i+1<a.size()&&a[i+1]!=0)v+=powers[j]*a[i+1];next.push_back(move(v));}a.swap(next);}if(a[0]<0)return false;
 size_t len=0,limbs=(mpz_sizeinbase(a[0].get_mpz_t(),2)+63)/64,chunk=W/64;vector<uint64_t> digits(limbs+chunk,0);mpz_export(digits.data(),&len,-1,8,0,0,a[0].get_mpz_t());for(size_t i=chunk-1;i<len;i+=chunk)if(digits[i]>>63)return false;return true;
}
Z ipow(Z a,int e){Z c;mpz_pow_ui(c.get_mpz_t(),a.get_mpz_t(),e);return c;}Z fact(int n){Z c;mpz_fac_ui(c.get_mpz_t(),n);return c;}
void setup(int S,int m,int D,ll M){
 // L1 bound on N in q,B,X; all q-binomial transform sums multiply it by <=2^D.
 Z bound=fact(m)*fact(S)*fact(S)*ipow(Z(1152),S);bound<<=D;
 // When j<S division yields the true initial transform (up to a q monomial).
 // Its norm is bounded by direct normalized determinant values at the finite grid times 2^D.
 Z b2=fact(m)*ipow(Z(48)*static_cast<long>(M+1),S);b2<<=D;if(b2>bound)bound=b2;
 w=(mpz_sizeinbase(bound.get_mpz_t(),2)+2+63)/64*64;q=mon(1);Qfac={Z(1)};for(int i=1;i<=S;i++)Qfac.push_back(Qfac.back()*qm(i));
}
void printpat(const Pat&p){cerr<<" d=";for(int d:p.d)cerr<<d<<",";cerr<<" o=";for(int d:p.o)cerr<<d<<",";cerr<<" g=";for(int d:p.g)cerr<<d<<",";}
int main(int argc,char**argv){int Smax=argc>1?atoi(argv[1]):6;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):INT32_MAX;for(int d=1;d<=Smax;d++)rec(Pat{{d},{0},{}},Smax);pats.erase(remove_if(pats.begin(),pats.end(),[&](const Pat&p){return p.S()!=Smax;}),pats.end());cout<<"exact-slack patterns "<<pats.size()<<endl;auto t0=chrono::steady_clock::now();ll finite=0,transforms=0,ordinarypass=0;int maxD=0;
 for(int pi=start;pi<(int)pats.size()&&pi<end;pi++){auto&p=pats[pi];int S=p.S(),m=p.d.size(),D;auto f=forms(p);auto ts=terms(f,f.nt,true,S,D);maxD=max(maxD,D);ll M=0;for(auto a:f.U)M=max(M,a.at(f.nt+D));for(auto a:f.V)M=max(M,a.at(f.nt+D));setup(S,m,D,M);
 for(ll n=f.n0;n<f.nt;n++){int d0;auto t=terms(f,n,false,S,d0);assert(d0==0);auto num=numerator(t,S);for(int b=0;b<=S;b++){Z v=exactdiv(num[{b,0}],Qfac[S]);if(!positive(v)){cerr<<"FAIL finite pi="<<pi<<" n="<<n<<" B="<<b;printpat(p);cerr<<endl;return 1;}finite++;}}
 auto N=numerator(ts,S);vector<vector<pair<int,Z>>> cols(D+1);for(auto&kv:N){int b=kv.first.first,d=kv.first.second;assert(b<=S&&d<=D&&d>=0);cols[d].push_back({b,kv.second});}N.clear();
 // The exact greedy leading-degree bound depends on B degree.
 map<ll,int> capacities;ll L=0;for(int i=0;i<m;i++){ll lambda=min(f.U[i].a,f.V[i].a);capacities[lambda]+=p.d[i];L+=lambda*p.d[i];}
 vector<int> db(S+1);for(int b=0;b<=S;b++){int rem=b;ll deg=L;for(auto it=capacities.rbegin();it!=capacities.rend();it++){int use=min(rem,it->second);rem-=use;deg+=2*it->first*use;}assert(rem==0&&deg<=D);db[b]=deg;}
 vector<vector<Z>> rows(S+1);for(int b=0;b<=S;b++)rows[b].resize(db[b]+1);for(int d=0;d<=D;d++)for(auto&bc:cols[d]){assert(d<=db[bc.first]);rows[bc.first][d]=move(bc.second);}cols.clear();
 // In-place ordinary shift by one via Pascal addition (no large binomial products).
 bool ordinary=true;for(int b=0;b<=S&&ordinary;b++){auto a=rows[b];for(int i=db[b]-1;i>=0;i--)for(int j=i;j<db[b];j++)a[j]+=a[j+1];for(auto&v:a)if(!positive(v)){ordinary=false;break;}}
 if(ordinary)ordinarypass++;
 // Horner in the q-Newton basis M_j, using X M_j = M_(j+1)+q^j M_j.
 // For an ordinary-pass pattern only the first S coordinates are needed.
 for(int b=0;b<=S;b++){int J=ordinary?min(db[b],S-1):db[b];vector<Z>H(J+1);for(int d=db[b];d>=0;d--){for(int j=min(J,db[b]-d);j>=1;j--){H[j]<<=w*j;H[j]+=H[j-1];}H[0]+=rows[b][d];}for(int j=0;j<=J;j++){Z div=j<S?exactdiv(Qfac[S],Qfac[j]):Z(1);Z v=div==1?H[j]:exactdiv(H[j],div);if(!positive(v)){cerr<<"FAIL transform pi="<<pi<<" j="<<j<<" B="<<b<<" nt="<<f.nt<<" D="<<db[b]<<" w="<<w;printpat(p);cerr<<endl;return 1;}transforms++;}}
 if(true)cout<<"PASS "<<pi<<" S="<<S<<" D="<<D<<" w="<<w<<" finite="<<finite<<" ordinarypass="<<ordinarypass<<" transformed="<<transforms<<" qpos="<<qpos<<" qmixed="<<qmixed<<" zero="<<zeros<<" suffixpass="<<suffixpass<<" maxsuffix="<<maxsuffix<<" packedpass="<<packedpass<<" packedfallback="<<packedfallback<<" maxdeg="<<maxdeg<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
 }
 cout<<"PASS all selected patterns finite="<<finite<<" ordinarypass="<<ordinarypass<<" transformed="<<transforms<<" maxD="<<maxD<<" checks="<<checks<<" qpos="<<qpos<<" qmixed="<<qmixed<<" zeros="<<zeros<<" suffixpass="<<suffixpass<<" maxsuffix="<<maxsuffix<<" packedpass="<<packedpass<<" packedfallback="<<packedfallback<<" maxdeg="<<maxdeg<<endl;
}
