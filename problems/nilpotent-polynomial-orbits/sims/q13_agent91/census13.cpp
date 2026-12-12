// Exact fixed-base quotient-thirteen cubic exclusion.
// g++ -O3 -std=c++17 census13.cpp -lgmpxx -lgmp -o census13
#include <gmpxx.h>
#include <cassert>
#include <algorithm>
#include <array>
#include <vector>
#include <iostream>
#include <numeric>
#include <tuple>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <limits>
using namespace std; using Z=mpz_class; using U=unsigned long; using I=long; using P=vector<Z>; using Mat=vector<P>;
Z powz(const Z&a,unsigned e){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),e);return r;}
Z gcdz(const Z&a,const Z&b){Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g;}
Z modz(const Z&a,const Z&m){assert(m>0);Z r;mpz_mod(r.get_mpz_t(),a.get_mpz_t(),m.get_mpz_t());return r;}
Z invz(const Z&a,const Z&m){if(m==1)return 0;Z r;int ok=mpz_invert(r.get_mpz_t(),a.get_mpz_t(),m.get_mpz_t());assert(ok);return r;}
Z dex(const Z&a,const Z&b){assert(b!=0&&mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));Z r;mpz_divexact(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
Z floorz(const Z&a,const Z&b){Z r;mpz_fdiv_q(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
Z nearz(const Z&a,const Z&b){return floorz(2*a+b,2*b);}
Z rep(I a,int t){Z R=0;for(int i=0;i<t;i++)R=R*a+1;return R;}
Z rootz(const Z&a,int d){Z z;mpz_root(z.get_mpz_t(),a.get_mpz_t(),d);return z;}
Z eval(const P&p,const Z&x){Z r=0;for(auto i=p.rbegin();i!=p.rend();i++)r=r*x+*i;return r;}
U evmod(const P&p,U x,U m){U r=0;for(auto i=p.rbegin();i!=p.rend();i++)r=(r*x+mpz_fdiv_ui(i->get_mpz_t(),m))%m;return r;}
void trim(P&p){while(!p.empty()&&p.back()==0)p.pop_back();}
P prim(P p){trim(p);if(p.empty())return p;Z g=0;for(auto&c:p)g=gcdz(g,c);if(g!=1)for(auto&c:p)c=dex(c,g);return p;}
P mul(const P&a,const P&b){if(a.empty()||b.empty())return {};P r(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++)r[i+j]+=a[i]*b[j];trim(r);return r;}
P powp(P a,int e){P r{1};while(e--)r=mul(r,a);return r;}
P timesK(P a,int e){assert(e>=0);a.insert(a.begin(),e,0);return a;}
P deriv(const P&a){P r;for(U i=1;i<a.size();i++)r.push_back(i*a[i]);trim(r);return r;}
// Primitive pseudo-remainder: scalar normalization preserves the rational gcd.
P prem(P a,const P&b){assert(!b.empty());while(a.size()>=b.size()&&!a.empty()){int d=a.size()-b.size();Z c=a.back(),l=b.back();for(auto&v:a)v*=l;for(size_t j=0;j<b.size();j++)a[j+d]-=c*b[j];a=prim(a);}return a;}
P pgcd(P a,P b){a=prim(a);b=prim(b);while(!b.empty()){P r=prem(a,b);a=move(b);b=move(r);}return prim(a);}
P squarefree(const P&a){P g=pgcd(a,deriv(a));assert(!g.empty());if(g.size()==1)return a;P r=a,q(a.size()-g.size()+1);for(int i=(int)q.size()-1;i>=0;i--){Z c=dex(r[i+g.size()-1],g.back());q[i]=c;for(size_t j=0;j<g.size();j++)r[i+j]-=c*g[j];}for(auto&c:r)assert(c==0);return prim(q);}
// Membership checker: repeated division by a monic polynomial. If H= sum R_i F^i,
// each coefficient of R_i must be divisible by M^(e-i) for i<e.
void member(P H,const P&F,const Z&M,int e){assert(!F.empty()&&F.back()==1);int d=F.size()-1;assert(d>0);for(int r=0;r<e;r++){P quot(H.size()>=F.size()?H.size()-d:0);for(int j=(int)H.size()-1;j>=d;j--){Z c=H[j];quot[j-d]=c;for(int k=0;k<d;k++)H[j-d+k]-=c*F[k];}Z mod=powz(M,e-r);for(int k=0;k<min((int)H.size(),d);k++)assert(mpz_divisible_p(H[k].get_mpz_t(),mod.get_mpz_t()));H=move(quot);}}
Z dot(const P&a,const P&b){Z r=0;for(size_t i=0;i<a.size();i++)mpz_addmul(r.get_mpz_t(),a[i].get_mpz_t(),b[i].get_mpz_t());return r;}
// Fraction-free LLL is an untrusted discovery algorithm; member and height checks
// below independently certify every polynomial actually used.
void lll(Mat&b){int n=b.size(),m=b[0].size();Mat lam(n,P(n));P d(n);Z one=1;
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++){Z u=dot(b[i],b[j]);for(int l=0;l<j;l++)u=dex(d[l]*u-lam[i][l]*lam[j][l],l?d[l-1]:one);if(i==j){d[i]=u;assert(u>0);}else lam[i][j]=u;}
 auto red=[&](int k,int j){if(abs(2*lam[k][j])<=d[j])return;Z q=nearz(lam[k][j],d[j]);if(q==0)return;for(int z=0;z<m;z++)mpz_submul(b[k][z].get_mpz_t(),q.get_mpz_t(),b[j][z].get_mpz_t());lam[k][j]-=q*d[j];for(int l=0;l<j;l++)lam[k][l]-=q*lam[j][l];};
 for(int k=1;k<n;){red(k,k-1);Z A=k>=2?d[k-2]:one,B=d[k-1],C=d[k],L=lam[k][k-1];if(4*A*C>=3*B*B-4*L*L){for(int j=k-2;j>=0;j--)red(k,j);k++;continue;}Z Bp=dex(A*C+L*L,B);d[k-1]=Bp;swap(b[k],b[k-1]);for(int j=0;j<k-1;j++)swap(lam[k][j],lam[k-1][j]);for(int i=k+1;i<n;i++){Z p=lam[i][k-1],q=lam[i][k];lam[i][k-1]=dex(A*q+L*p,B);lam[i][k]=dex(C*p-L*q,B);}k=max(1,k-1);}}
// Floating Gram-Schmidt discovery. Starting basis is triangular, so initial
// GSO is exact apart from rounding of ratios. Resulting rows still use only
// exact integral unimodular operations; the separate proof checks are unchanged.
bool fl_lll(Mat& b,int prec=512){
 int n=b.size(),m=b[0].size();using F=mpf_class;
 vector<vector<F>> mu(n,vector<F>(n,F(0,prec)));vector<F> B(n,F(0,prec));
 for(int i=0;i<n;i++){assert(b[i][i]>0);B[i]=F(b[i][i],prec)*F(b[i][i],prec);for(int j=0;j<i;j++)mu[i][j]=F(b[i][j],prec)/F(b[j][j],prec);}
 F half(0.5,prec),delta(0.75,prec);
 auto red=[&](int k,int j){if(abs(mu[k][j])<=half)return;F f=mu[k][j]+half;mpf_floor(f.get_mpf_t(),f.get_mpf_t());Z q(f);if(q==0)return;for(int z=0;z<m;z++)mpz_submul(b[k][z].get_mpz_t(),q.get_mpz_t(),b[j][z].get_mpz_t());mu[k][j]-=F(q,prec);for(int l=0;l<j;l++)mu[k][l]-=F(q,prec)*mu[j][l];};
 unsigned steps=0;for(int k=1;k<n;){if(++steps>100000)return false;red(k,k-1);F L=mu[k][k-1];if(B[k]>=(delta-L*L)*B[k-1]){for(int j=k-2;j>=0;j--)red(k,j);k++;continue;}F C=B[k]+L*L*B[k-1];if(C<=0)return false;F z=L*B[k-1]/C;B[k]=B[k-1]*B[k]/C;B[k-1]=C;swap(b[k],b[k-1]);for(int j=0;j<k-1;j++)swap(mu[k][j],mu[k-1][j]);mu[k][k-1]=z;for(int i=k+1;i<n;i++){F p=mu[i][k-1],q=mu[i][k];mu[i][k]=p-L*q;mu[i][k-1]=q+z*mu[i][k];}k=max(1,k-1);}
 return true;
}
struct Base{I a;U x,Q;Z S,R12,R13,Q0,N1,N2,W;P F0{ -12,-1,1 },F1,F2{0,1},F3;Base(I a_):a(a_),x(a>0?a:-a),Q(a>0?a-1:1-a),S(Z(a)*(a-1)),R12(rep(a,12)),R13(rep(a,13)),Q0(Q),N1(abs(R13)),N2(abs(R12)),W(1){
 // Strip all shared factors from R13 (only 13), and from one of Q0,R12 (2 or 3).
 for(U p:{2UL,3UL,13UL}){Z z=p;while(mpz_divisible_ui_p(Q0.get_mpz_t(),p)&&mpz_divisible_ui_p(N1.get_mpz_t(),p))N1=dex(N1,z);}
 for(U p:{2UL,3UL})if(mpz_divisible_ui_p(Q0.get_mpz_t(),p)&&mpz_divisible_ui_p(N2.get_mpz_t(),p)){Z qpow=1,npow=1,z=p;while(mpz_divisible_ui_p(Q0.get_mpz_t(),p)){Q0=dex(Q0,z);qpow*=p;}while(mpz_divisible_ui_p(N2.get_mpz_t(),p)){N2=dex(N2,z);npow*=p;}if(qpow<=npow)N2*=npow;else{Q0*=qpow;W*=npow;}}
 assert(gcdz(Q0,N1)==1&&gcdz(Q0,N2)==1&&gcdz(N1,N2)==1);assert(abs(R12)==N2*W);F1={invz(S,N1),1};F3={-invz(Z(a),N2),1};
 }
 bool terminal(const Z&k) const {if(k==0)return false;Z B=1+S*k;if(!mpz_divisible_p(R13.get_mpz_t(),B.get_mpz_t()))return false;Z d=k*(a*k-1);if(!mpz_divisible_p(R12.get_mpz_t(),d.get_mpz_t()))return false;Z den=(a-1)*B,num=R12/d-1-(a-1)*(k-1);if(num%den!=0)return false;Z c=num/den;if(c==0)return false;Z lhs=powz(Z(a),13),rhs=1+(a-1)*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a);assert(lhs==rhs);cout<<"HIT "<<a<<" "<<k<<" "<<c<<"\n"<<flush;return true;}
};
struct Plan{int n,h,m,u,v;double score;};
int expo2(int i,int u,int v){int j=0;while(max(u-j,0)+max(v-j,0)>i)j++;return j;}
double logz(const Z&a){long e;double m=mpz_get_d_2exp(&e,a.get_mpz_t());return log2(m)+e;}
// Score is solely a heuristic; no floating operation is used by proof checks.
vector<Plan> plans(const Base&b,const Z&L,const Z&H,int maxn){double ly=(logz(L)+logz(H))/2,lq=logz(b.Q0),ln1=logz(b.N1),ln2=logz(b.N2),lB=logz(b.S-1)+ly,lC=log2(b.x-1)+ly,lw=logz(b.W);vector<Plan> out;
 for(int n=3;n<=maxn;n++){int bh=0,bm=0,bu=0,bv=0;double sh=0,sm=0,st=0;
  for(int h=1;h<=n/2;h++){double s=h*lq;for(int i=0;i<n;i++)s-=lq*max(h-i/2,0)/n;if(s>sh){sh=s;bh=h;}}
  for(int m=1;m<=n;m++){double s=m*lB;for(int i=0;i<n;i++)s-=ln1*max(m-i,0)/n;if(s>sm){sm=s;bm=m;}}
  for(int u=0;u<=n;u++)for(int v=0;v<=n;v++){double s=u*ly+v*lC-max(u,v)*lw;for(int i=0;i<n;i++)s-=ln2*expo2(i,u,v)/n;if(s>st){st=s;bu=u;bv=v;}}
  double gap=sh+sm+st-ly*(n-1)/2;double score=gap-(n-1)*.35-log2(n);if(bh||bm||bu||bv)out.push_back({n,bh,bm,bu,bv,score});
 }
 sort(out.begin(),out.end(),[](auto&p,auto&q){ // prioritize small dimensions once predicted ample margin
 double x=min(8.0,p.score)-.5*p.n,y=min(8.0,q.score)-.5*q.n;return x>y;});return out;}
Mat basis(const Base&b,const Plan&p,const Z&scale){int n=p.n,h=p.h,m=p.m,u=p.u,v=p.v;Z M0=powz(b.Q0,h),M1=powz(b.N1,m),M2=powz(b.N2,max(u,v)),M=M0*M1*M2;
 auto mult=[&](const Z&mi){Z r=dex(M,mi);return Z(r*invz(r,mi));};Z z0=mult(M0),z1=mult(M1),z2=mult(M2);Mat rows(n,P(n));P scales(n,1);for(int j=1;j<n;j++)scales[j]=scales[j-1]*scale;
 for(int i=0;i<n;i++){int e0=min(h,i/2),e1=min(m,i),j2=expo2(i,u,v),e3=max(v-j2,0);Z D=powz(b.Q0,h-e0)*powz(b.N1,m-e1)*powz(b.N2,j2);P p0=timesK(powp(b.F0,e0),i-2*e0),p1=timesK(powp(b.F1,e1),i-e1),p2=timesK(powp(b.F3,e3),i-e3);assert(p0.size()==(size_t)i+1&&p1.size()==p0.size()&&p2.size()==p0.size());
 for(int j=0;j<i;j++){Z c=modz(D*(z0*p0[j]+z1*p1[j]+z2*p2[j]),M);if(2*c>M)c-=M;rows[i][j]=c*scales[j];}rows[i][i]=D*scales[i];
  // Triangular size reduction before exact LLL; unimodular operations only.
  for(int j=i-1;j>=0;j--){Z t=nearz(rows[i][j],rows[j][j]);if(t!=0)for(int k=0;k<=j;k++)rows[i][k]-=t*rows[j][k];}
 }
 return rows;}
bool height(const P&H,const Z&y,const Z&D,const Z&W,int s){Z norm=0;for(auto i=H.rbegin();i!=H.rend();i++)norm=norm*y+abs(*i);return norm*W<D*powz(y,s);}
struct Cert{P H;Plan p;Z D,W;int s;};
vector<Cert> certs(const Base&b,const Plan&p,const Z&L,const Z&U){Z scale=rootz(L*U,2);if(scale==0)scale=1;Mat rows=basis(b,p,scale);if(!fl_lll(rows,4096))return {};Z D=powz(b.Q0,p.h)*powz(b.S-1,p.m)*powz(Z(b.x-1),p.v),W=powz(b.W,max(p.u,p.v));int s=p.m+p.u+p.v;vector<Cert> out;
 for(P row:rows){Z f=1;for(auto&c:row){c=dex(c,f);f*=scale;}trim(row);if(row.empty()||!height(row,L,D,W,s)||!height(row,U,D,W,s))continue;
  member(row,b.F0,b.Q0,p.h);member(row,b.F1,b.N1,p.m);member(row,b.F2,b.N2,p.u);member(row,b.F3,b.N2,p.v);
  out.push_back({row,p,D,W,s});if(out.size()==2)break;}
 return out;}
// Optional symbolic rows are untrusted hints; every used evaluation is checked
// directly at the fixed base, just like a fresh lattice row.
struct Warm {Plan p;Mat H;};vector<Warm> warm;
void loadwarm(const char*path){ifstream f(path);if(!f)return;int n;assert(bool(f>>n)&&n>=0);for(int i=0;i<n;i++){Warm w;int d;assert(bool(f>>w.p.h>>w.p.m>>w.p.u>>w.p.v>>d)&&d>0);w.p.n=d;w.H.resize(d);for(P&r:w.H){int len;assert(bool(f>>len)&&len>0);r.resize(len);for(Z&c:r)assert(bool(f>>c));}warm.push_back(move(w));}}
int valuation(Z n,U p){assert(n>0);int e=0;while(mpz_divisible_ui_p(n.get_mpz_t(),p)){n=dex(n,Z(p));e++;}return e;}
vector<Cert> warmat(const Base&b){vector<Cert> out;int q2=valuation(Z(b.Q),2),q3=valuation(Z(b.Q),3),n2=valuation(abs(b.R12),2),n3=valuation(abs(b.R12),3);for(const Warm&w:warm){const Plan&p=w.p;P H;for(const P&r:w.H)H.push_back(eval(r,Z(b.a)));trim(H);if(H.empty())continue;Z D=powz(Z(b.Q),p.h)*powz(b.S-1,p.m)*powz(Z(b.x-1),p.v),W=powz(Z(2),min(p.h*q2,max(p.u,p.v)*n2))*powz(Z(3),min(p.h*q3,max(p.u,p.v)*n3));out.push_back({move(H),p,D,W,p.m+p.u+p.v});}return out;}
void verifywarm(const Base&b,const Cert&c){const Plan&p=c.p;Z N=abs(b.R12);P F3{-invz(Z(b.a),N),1};member(c.H,b.F0,Z(b.Q),p.h);member(c.H,b.F1,b.N1,p.m);member(c.H,b.F2,N,p.u);member(c.H,F3,N,p.v);}
vector<U> primes(U N){vector<bool>s(N+1,true);s[0]=s[1]=false;vector<U>r;for(U p=2;p<=N;p++)if(s[p]){r.push_back(p);if(p<=N/p)for(U j=p*p;j<=N;j+=p)s[j]=false;}return r;}
const vector<U> smallpr=primes(997);
// Exact root exclusion via simple roots modulo one prime followed by complete
// Hensel lifting to modulus > 2*U. If needed, remove rational repeated factors.
bool rootcheck(P H,const Base&b,const Z&L,const Z&Hi,U&roots){H=prim(H);assert(!H.empty());if(H.size()==1)return true;
 for(int pass=0;pass<2;pass++){P d=deriv(H);for(U p:smallpr){vector<pair<U,U>> rs;bool simple=true;for(U r=0;r<p;r++)if(evmod(H,r,p)==0){U z=evmod(d,r,p);if(!z){simple=false;break;}rs.push_back({r,z});}if(!simple)continue;if(rs.empty())return true; // no integer root modulo p
  Z M=p;vector<Z> R;vector<U> inv;for(auto&z:rs){R.emplace_back(z.first);inv.push_back(invz(Z(z.second),Z(p)).get_ui());}
  while(M<=2*Hi){for(size_t i=0;i<R.size();i++){Z f=eval(H,R[i]);assert(f%M==0);U z=mpz_fdiv_ui(dex(f,M).get_mpz_t(),p);U t=((p-z)*inv[i])%p;R[i]+=M*t;}M*=p;}
  for(Z r:R){assert(eval(H,r)%M==0);if(2*r>M)r-=M;if(abs(r)>=L&&abs(r)<=Hi&&eval(H,r)==0){roots++;if(b.terminal(r))return false;}}return true;
 }if(pass==0)H=squarefree(H);}
 return false; // no proof, never counted as exclusion
}
// For small fixed bases, use exact q-root progressions. q=(k-4)(k+3),
// so modulo p^e with p!=7 roots are precisely 4,-3. For p=7 lift explicitly.
vector<U> qroots(U Q){vector<U>r{0};U M=1,n=Q;for(U p=2;p<=n/p;p+=(p==2?1:2))if(n%p==0){U z=1;while(n%p==0){n/=p;z*=p;}vector<U>v;if(p!=7){v={4%z,(z-3%z)%z};if(v[0]==v[1])v.pop_back();}else{v={4};for(U m=7;m<z;m*=7){vector<U>w;for(U u:v)for(U j=0;j<7;j++){U a=u+m*j;Z f=Z(a)*a-a-12;if(mpz_divisible_ui_p(f.get_mpz_t(),m*7))w.push_back(a);}v=move(w);}}vector<U>w;U inv=invz(Z(M),Z(z)).get_ui();for(U u:r)for(U a:v){U d=(a+z-u%z)%z;U j=(__uint128_t)d*inv%z;w.push_back(u+M*j);}M*=z;r=move(w);}
 if(n>1){vector<U>w;U inv=invz(Z(M),Z(n)).get_ui();for(U u:r)for(U a:{4%n,(n-3%n)%n}){U d=(a+n-u%n)%n;w.push_back(u+M*(U)((__uint128_t)d*inv%n));}M*=n;r=move(w);}assert(M==Q);sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());return r;}
bool direct(const Base&b,const Z&L,const Z&Hi,U&count){auto rs=qroots(b.Q);for(I sg:{1L,-1L})for(U r:rs){Z M=b.Q,rr=modz(Z(sg)*r,M);if(mpz_divisible_ui_p(b.S.get_mpz_t(),13)){if(sg<0)continue;}else{Z t=modz((sg>0?0:2)*invz(b.S,13),13);rr+=M*modz((t-rr)*invz(M,13),13);M*=13;}
 Z y=L+modz(rr-L,M),B=1+b.S*sg*y,step=b.S*sg*M;for(;y<=Hi;y+=M,B+=step){count++;if(mpz_divisible_p(b.R13.get_mpz_t(),B.get_mpz_t())&&b.terminal(sg*y))return false;}}return true;}
struct Stats{U bases=0,intervals=0,direct=0,roots=0,tries=0,maxdim=0,warm=0;};
bool solve(I a,Stats&st,bool verbose=false){Base b(a);st.bases++;Z low=1,high=(abs(b.R13)+1)/b.S;Z J=Z(b.x)*b.Q*b.Q-3*Z(b.Q)-1;if(J>0){Z h=rootz(abs(b.R12)/(Z(b.x-1)*J),3);high=min(high,h);}if(high<1)return true;
 // k=4,-3 are tested separately before using nonzero quadratic numerator.
 if(b.terminal(4)||b.terminal(-3))return false;Z q=b.Q;Z lo=rootz(1+4*max(Z(0),Z(q-12)),2);low=max(Z(1),Z((lo-1)/2));while(low*low+low+12<q)low++;if(low>high)return true;
 if(b.x<=1000)return direct(b,low,high,st.direct);
 if(b.x<(1UL<<25)&&!getenv("CENSUS13_NOPREFIX")){
  // At small and medium bases, the exact q-root progressions are much cheaper
  // than the low-height lattice. Bound the direct prefix by ~80k candidates.
  auto rr=qroots(b.Q);U factor=mpz_divisible_ui_p(b.S.get_mpz_t(),13)?1:13;
  Z stop=min(high,Z(Z(b.Q)*factor*80000/(2*max(size_t(1),rr.size()))));
  if(stop>=low){if(!direct(b,low,stop,st.direct))return false;low=stop+1;if(low>high)return true;}
 }
 auto wc=warmat(b);Z l=low;while(l<=high){Z u=min(high,Z(l*4));bool found=false;
 // Check all candidates at l and proposed u, then extend the best exact
 // interval by a binary search on their union of convex sublevel sets.
 vector<int> active;for(int i=0;i<(int)wc.size();i++)if(height(wc[i].H,l,wc[i].D,wc[i].W,wc[i].s)&&height(wc[i].H,u,wc[i].D,wc[i].W,wc[i].s))active.push_back(i);
 if(!active.empty()){Z le=u,ri=high;auto test=[&](const Z&y){for(int i:active){const Cert&c=wc[i];if(height(c.H,y,c.D,c.W,c.s))return i;}return -1;};while(le<ri){Z mid=(le+ri+1)/2;if(test(mid)>=0)le=mid;else ri=mid-1;}int i=test(le);assert(i>=0);const Cert&c=wc[i];verifywarm(b,c);assert(height(c.H,l,c.D,c.W,c.s)&&height(c.H,le,c.D,c.W,c.s));if(rootcheck(c.H,b,l,le,st.roots)){st.intervals++;st.warm++;if(verbose)cout<<"WARM "<<a<<" "<<l<<" "<<le<<" row "<<i<<"\n"<<flush;l=le+1;continue;}}
for(int shrink=0;shrink<4&&!found;shrink++){if(u<l)u=l;auto pp=plans(b,l,u,16);for(Plan p:pp){st.tries++;auto cc=certs(b,p,l,u);if(cc.empty())continue;Cert c=move(cc[0]); // extend the proven interval greedily, by exact height
  Z left=u,right=high;while(left<right){Z mid=(left+right+1)/2;if(height(c.H,mid,c.D,c.W,c.s))left=mid;else right=mid-1;}
  // Extend only using original certified coefficients, not primitive content.
  u=left;assert(height(c.H,l,c.D,c.W,c.s)&&height(c.H,u,c.D,c.W,c.s));
  if(!rootcheck(c.H,b,l,u,st.roots))continue;
  found=true;st.intervals++;st.maxdim=max(st.maxdim,(U)p.n);if(verbose)cout<<"INTERVAL "<<a<<" "<<l<<" "<<u<<" dim "<<p.n<<" hs "<<p.h<<","<<p.m<<","<<p.u<<","<<p.v<<"\n"<<flush;l=u+1;break;
 }if(!found){u=(l+u)/2;}}
 if(!found){ // exact fallback only for small candidate count; otherwise fail explicitly.
  if((high-l)/b.Q<1000000){return direct(b,l,high,st.direct);}cerr<<"UNCERTIFIED "<<a<<" "<<l<<" "<<high<<"\n";return false;}
 }
 return true;}
int main(int argc,char**argv){if(const char*f=getenv("WARM13"))loadwarm(f);Stats st;int mode=argc>1?atoi(argv[1]):0; if(mode==0){assert(argc==3);I a=stol(argv[2]);assert(abs(a)>=2);assert(solve(a,st,true));}else{assert(argc>=4);U lo=stoul(argv[2]),hi=stoul(argv[3]);U X=1UL<<29;int minexp=mode;for(U p:primes(hi))if(p>=lo){Z a=powz(Z(p),minexp);for(;a<X;a*=p){assert(a.fits_slong_p());I aa=a.get_si();for(I v:{aa,-aa})if(!solve(v,st)){cerr<<"FAILED BASE "<<v<<"\n";return 1;}}}}
 cout<<"VERIFIED bases "<<st.bases<<" intervals "<<st.intervals<<" direct "<<st.direct<<" integer roots "<<st.roots<<" tries "<<st.tries<<" maxdim "<<st.maxdim<<" warm "<<st.warm<<"\n";}
