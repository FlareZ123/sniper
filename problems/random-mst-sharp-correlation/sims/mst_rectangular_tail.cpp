// Rigorous fixed-point dyadic interval certificate. All decisions use integers.
#ifdef NDEBUG
#error Compile without NDEBUG: assertions are proof obligations.
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using I=__int128_t;
constexpr I S=I(1)<<48;
I mulc(I a,I b){I r;assert(!__builtin_mul_overflow(a,b,&r));return r;}
I addc(I a,I b){I r;assert(!__builtin_add_overflow(a,b,&r));return r;}
I fl(I a,I b){assert(b>0);I q=a/b,r=a%b;return q-(r<0);}
I ce(I a,I b){assert(b>0);I q=a/b,r=a%b;return q+(r>0);}
struct IV {I l,h;IV():l(0),h(0){} IV(I a,I b):l(a),h(b){assert(a<=b);} };
IV exact(I x){return {x,x};} IV num(I n){return exact(mulc(n,S));}
IV operator+(IV a,IV b){return {addc(a.l,b.l),addc(a.h,b.h)};}
IV operator-(IV a,IV b){return {addc(a.l,-b.h),addc(a.h,-b.l)};}
IV operator-(IV a){return {-a.h,-a.l};}
IV operator*(IV a,IV b){std::array<I,4> v={mulc(a.l,b.l),mulc(a.l,b.h),mulc(a.h,b.l),mulc(a.h,b.h)};return {fl(*std::min_element(v.begin(),v.end()),S),ce(*std::max_element(v.begin(),v.end()),S)};}
IV scale(IV a,I n){if(n>=0)return {mulc(a.l,n),mulc(a.h,n)};return {mulc(a.h,n),mulc(a.l,n)};}
IV operator/(IV a,IV b){assert(b.l>0);std::array<I,4> lo={fl(mulc(a.l,S),b.l),fl(mulc(a.l,S),b.h),fl(mulc(a.h,S),b.l),fl(mulc(a.h,S),b.h)};std::array<I,4> hi={ce(mulc(a.l,S),b.l),ce(mulc(a.l,S),b.h),ce(mulc(a.h,S),b.l),ce(mulc(a.h,S),b.h)};return {*std::min_element(lo.begin(),lo.end()),*std::max_element(hi.begin(),hi.end())};}
IV powi(IV a,int n){IV r=num(1);while(n){if(n&1)r=r*a;n>>=1;if(n)a=a*a;}return r;}
I isqrt(I v){assert(v>=0); if(v==0)return 0; // approximate proposal, exactly checked
 I r=(I)std::sqrt((long double)v);while(r>v/r)--r;while(r+1<=v/(r+1))++r;assert(r<=v/r&&(r+1)>v/(r+1));return r;}
IV sqrtiv(IV a){assert(a.l>=0);I l=mulc(a.l,S),h=mulc(a.h,S);I r=isqrt(l),t=isqrt(h);return {r,t+(mulc(t,t)!=h)};}
IV hull(IV a,IV b){return {std::min(a.l,b.l),std::max(a.h,b.h)};}
I maxabs(IV a){return std::max(-a.l,a.h);}
using Poly=std::vector<IV>;
IV eval(const Poly &p,IV z){IV r;for(auto it=p.rbegin();it!=p.rend();++it)r=r*z+*it;return r;}
long double evalf(const Poly&p,long double z){long double r=0;for(auto it=p.rbegin();it!=p.rend();++it)r=r*z+(long double)it->l/(long double)S;return r;}
Poly deriv(Poly p){if(p.size()<=1)return {num(0)};for(size_t i=1;i<p.size();i++)p[i-1]=scale(p[i],i);p.pop_back();return p;}
I parseI(std::string s){bool neg=s[0]=='-';I x=0;for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=addc(mulc(x,10),s[i]-'0');}return neg?-x:x;}
Poly readpoly(int sc=0){int n;std::cin>>n;assert(n>0&&sc>=0&&sc<100);Poly p;for(int i=0;i<n;i++){std::string t;std::cin>>t;I x=parseI(t);
 if(sc<=48)p.push_back(exact(mulc(x,I(1)<<(48-sc))));else {I d=I(1)<<(sc-48);p.push_back({fl(x,d),ce(x,d)});}}
 return p;}
struct Rat{Poly a,d;IV at(IV z)const{return eval(a,z)/eval(d,z);}};
Rat readrat(){int sc;std::cin>>sc;return {readpoly(sc),readpoly(sc)};}
struct Group {int64_t nu;Poly D,Dp,Dpp,E,Ep,Epp;Rat q1,q2,q3;
 IV sAt(I z)const{IV x=exact(z);return (num(1)-x)*sqrtiv(eval(D,x));}
 IV inverse(I s)const{if(s==0)return exact(S);assert(s>0&&s<S);long double target=(long double)s/S,lo=0,hi=1;for(int j=0;j<52;j++){long double m=(lo+hi)/2;long double v=(1-m)*std::sqrt(evalf(D,m));if(v>target)lo=m;else hi=m;}
 I mid=(I)(((lo+hi)/2)*S);I rad=32;for(int k=0;k<32;k++){I a=std::max(I(0),mid-rad),b=std::min(S,mid+rad);IV va=sAt(a),vb=sAt(b);if(va.l>=s&&vb.h<=s)return {a,b};rad*=2;}assert(false);return {};}
 IV g(IV z)const{return scale(sqrtiv(eval(D,z)),2)/eval(E,z);}
 IV h(IV z)const{return g(z)*q1.at(z);}
 IV L(IV z)const{return eval(Dp,z)/scale(eval(D,z),2)-eval(Ep,z)/eval(E,z);}
 IV hs(IV z)const{IV G=g(z);return -(G*G*(q2.at(z)+L(z)*q1.at(z)));}
 IV hss(IV z)const{IV DD=eval(D,z),EE=eval(E,z),d=eval(Dp,z),e=eval(Ep,z);IV dD=d/DD,eE=e/EE,ell=dD/num(2)-eE;
 IV lp=eval(Dpp,z)/scale(DD,2)-dD*dD/num(2)-eval(Epp,z)/EE+eE*eE;
 IV G=g(z);return G*G*G*(q3.at(z)+scale(ell*q2.at(z),3)+(lp+scale(ell*ell,2))*q1.at(z));}
};
I certify(const std::vector<Group>&gs,int n0,int steps){assert(steps>0&&(S*3/4)%steps==0);I dx=S*3/4/steps;assert(dx%2==0);std::vector<IV> left(gs.size(),exact(S));I sum=0;for(int i=0;i<steps;i++){
 I a=I(i)*dx,b=a+dx,mid=(a+b)/2;IV H,H1,H2;
 for(size_t j=0;j<gs.size();j++){
  const Group& G=gs[j];IV zm=G.inverse(mid),zr=G.inverse(b),span=hull(left[j],zr);left[j]=zr;
  H=H+scale(G.h(zm),G.nu);H1=H1+scale(G.hs(zm),G.nu);H2=H2+scale(G.hss(span),G.nu);
 }
 IV rad=exact(dx/2);IV mag=exact(maxabs(H))+rad*exact(maxabs(H1))+(rad*rad*exact(maxabs(H2)))/num(2);
 IV aa=exact(a);IV w=powi(num(1)-aa*aa,n0);assert(w.h>=0);
 sum=addc(sum,(mag*exact(dx)*w).h);
 }
 return sum;}
int main(int argc,char**argv){int steps=argc>1?std::stoi(argv[1]):1024;int m,n0,N;long long cap,tail;while(std::cin>>m>>n0>>N>>cap>>tail){assert(m>=2&&n0>(m-1)*(m-1)&&N>0&&cap>0&&tail>=0);std::vector<Group>gs;for(int i=0;i<N;i++){Group G;std::cin>>G.nu;G.D=readpoly();G.E=readpoly();G.Dp=deriv(G.D);G.Dpp=deriv(G.Dp);G.Ep=deriv(G.E);G.Epp=deriv(G.Ep);G.q1=readrat();G.q2=readrat();G.q3=readrat();gs.push_back(G);}assert(std::cin);I sum=certify(gs,n0,steps);I bound=addc(sum,ce(mulc(tail,S),1000000000));I threshold=fl(mulc(cap,S),1000000000);std::cout<<m<<" n0="<<n0<<" steps="<<steps<<" upper milliths="<<(long long)ce(mulc(bound,1000),S)<<" cap lower milliths="<<(long long)fl(mulc(threshold,1000),S)<<" "<<(bound<threshold?"PASS":"FAIL")<<std::endl;if(bound>=threshold)return 1;} }
