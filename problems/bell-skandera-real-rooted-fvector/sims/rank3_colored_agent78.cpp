// Exact rank-three colored KK exclusions for degrees 9..99.
// All decisions integer/GMP; long doubles only propose a grid upper root bracket,
// checked exactly (and binary search fallback if not certified).
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cmath>
#include <cassert>
#include <algorithm>
#include <chrono>
using namespace std;
using I=long; using Z=mpz_class;
const I Q=1L<<30;
I C(I n,int k){if(n<k||k<0)return 0; I v=1;for(int j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
I powi(I a,int k){I r=1;while(k--)r*=a;return r;}
I T(I n,int k,int d){if(n<k||k>d)return 0;I q=n/d,s=n%d,v=0;for(int j=max<I>(0,k-(d-s));j<=min<I>(s,k);j++)v+=C(s,j)*C(d-s,k-j)*powi(q+1,j)*powi(q,k-j);return v;}
Z power(Z a,int k){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),k);return r;}
I floorz(const Z &a,const Z &b){Z q;mpz_fdiv_q(q.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());assert(q.fits_slong_p());return q.get_si();}
struct R{Z n,d;R(I a):n(a),d(1){}R(Z a,Z b):n(a),d(b){assert(b>0);} }; // positive den
struct Slope{I n,d;};
bool le(Slope a,Slope b){return (__int128)a.n*b.d<=(__int128)b.n*a.d;}
Slope sigma(int j,int r,I v){I m=v-v/r;if(j==1)return {m,1};assert(m>0);return {T(m,2,r-1),m};}
I digit(int j,int r,I M,Slope l){I lo=j-1,hi=M+1;while(hi-lo>1){I m=(hi+lo)/2;if(le(sigma(j,r,m-1),l))lo=m;else hi=m;}return lo;}
struct Line{I a,b;Slope t; R eval(I x)const{return R(Z(b+1)*t.d+Z(t.n)*(x-a),Z(t.d));}};
Line support(int d,I n,I L,I K,I x){I M2=n-n/d-1,M1=M2-M2/(d-1)-1;
 I lo=1,hi=M2+1;while(hi-lo>1){I m=(hi+lo)/2;if(T(m,2,d-1)<=x-L)lo=m;else hi=m;}
 Slope l=sigma(2,d-1,lo);I v2=digit(2,d-1,M2,l),v1=digit(1,d-2,M1,l);
 return {L+T(v2,2,d-1)+v1,K+T(v2,3,d-1)+T(v1,2,d-2),l};}
I exactK(int d,I n,I L,I K,I a){I t=a-L;if(!t)return K;I lo=2,hi=n-n/d; if(t<T(2,2,d-1))return K;while(hi-lo>1){I m=(hi+lo)/2;if(T(m,2,d-1)<=t)lo=m;else hi=m;}return K+T(lo,3,d-1)+T(t-T(lo,2,d-1),2,d-2);}
// U_3(a, S), via u=mu*x. Exact bracket x in [0,1] solves x^2(3-2x)=A_3/mu^3.
bool trace_exclude(int d,I S,I a,const R &b){
 I B=C(d,3),D=C(d,4);Z an=Z(a)*power(Z(d),3),ad=Z(B)*power(Z(S),3);if(an>ad)return false;
 Z target=an*power(Z(Q),3);
 auto upper=[&](I x){return Z(x)*x*(3*Q-2*x)*ad>=target;};
 long double targetf=(long double)a/B*pow((long double)d/S,3);long double l=0,h=1;
 for(int j=0;j<35;j++){long double m=(l+h)/2;if(m*m*(3-2*m)>=targetf)h=m;else l=m;}
 I x=min<I>(Q,(I)ceill(h*Q)+2);
 if(!upper(x)){I lo=0,hi=Q;assert(upper(hi));while(hi-lo>1){I m=(lo+hi)/2;if(upper(m))hi=m;else lo=m;}x=hi;}
 // U=D*(S/d)^4*(4-3x/Q)*(x/Q)^3
 return b.n*power(Z(d)*Q,4)>b.d*D*power(Z(S),4)*(4*Q-3*x)*power(Z(x),3);
}
// min-root envelope A*w^3+F*w^2=a, b<=E*w^4+A*w^3.
bool minroot_exclude(int d,I a,const R &b){I A=C(d-1,3),F=C(d-1,2),E=C(d-1,4);Z target=Z(a)*power(Z(Q),3);
 auto upper=[&](I x){return Z(x)*x*(Z(A)*x+Z(F)*Q)>=target;};
 long double l=1,h=max<long double>(2,cbrtl((long double)a/A)+1);for(int j=0;j<45;j++){auto m=(l+h)/2;if(m*m*(A*m+F)>=a)h=m;else l=m;}
 I x=(I)ceill(h*Q)+2;
 if(!upper(x)){I lo=Q,hi=max<I>(2*Q,x);while(!upper(hi))hi*=2;while(hi-lo>1){I m=(hi+lo)/2;if(upper(m))hi=m;else lo=m;}x=hi;}
 return b.n*power(Z(Q),4)>b.d*power(Z(x),3)*(Z(E)*x+Z(A)*Q);
}
// cap e3 at actual trace S via min root and variance. For d>=9 the shifted square trace >= floor(1.7719*d)+1.
I cap3(int d,I S){I A=C(d-1,3),F=C(d-1,2);I N=S-1,r=d-1;I cap=floorz(Z(A)*power(Z(N),3)+Z(F)*power(Z(N),2)*r,power(Z(r),3));
 I q=(2*S+d)/(2*d),tr=17719*d/10000+1;
 // V=(tr*d-(S-dq)^2)/d; delta^2=V/(d*(d-1))
 Z vn=Z(tr)*d-Z(S-d*q)*(S-d*q);if(vn<=0)return cap;
 Z dn=vn*Q*Q,dd=Z(d)*d*(d-1),g=dn/dd;mpz_sqrt(g.get_mpz_t(),g.get_mpz_t());I x=g.get_si();
 Z u=Z(S)*Q-Z(x)*d,v=Z(S)*Q+2*Z(x)*d;if(u<0)return -1;
 return min(cap,floorz(Z(C(d,3))*u*u*v,power(Z(d)*Q,3)));
}
struct Stats{long leading=0,case1=0,case2=0,nodes=0,single=0;};
bool check_interval(int d,I n,I L,I K,I S,I lo,I hi,Stats &st){
 if(lo>hi)return true;
 // Cheap constant-line exclusions at upper endpoint.
 if(minroot_exclude(d,hi,R(K+1))||trace_exclude(d,S,hi,R(K+1)))return true;
 vector<pair<I,I>> todo{{lo,hi}};
 while(!todo.empty()){
  auto [l,r]=todo.back();todo.pop_back();st.nodes++;
  Line line=support(d,n,L,K,(l+r)/2);R b1=line.eval(l),b2=line.eval(r);
  if(b1.n<=0||b2.n<=0){b1=R(K+1);b2=R(K+1);}
  if(trace_exclude(d,S,l,b1)&&trace_exclude(d,S,r,b2))continue;
  if(minroot_exclude(d,l,b1)&&minroot_exclude(d,r,b2))continue;
  if(l==r){st.single++;R b(exactK(d,n,L,K,l)+1);if(trace_exclude(d,S,l,b)||minroot_exclude(d,l,b))continue;cerr<<"SURVIVOR "<<d<<" "<<n<<" "<<S<<" "<<l<<" "<<b.n<<"\n";return false;}
  I m=(l+r)/2;todo.push_back({m+1,r});todo.push_back({l,m});
 }
 return true;
}
int main(int argc,char **argv){int first=atoi(argv[1]),last=argc>2?atoi(argv[2]):first;assert(first>=9&&last<=99);for(int d=first;d<=last;d++){
 Stats st;I tr=17719*d/10000+1;I amin=(C(d,3)*tr+d-1)/d;
 for(I n=d;n<3L*d*d;n++){
  I L=T(n,3,d),U=T(n+1,3,d)-1,K=T(n,4,d);if(max(L,amin)>U)continue;st.leading++;
  // S = n+1 or S >= max(n+2,tr). All roots nonintegral so S>n.
  if(n+1>=tr){I u=min(U,cap3(d,n+1));if(u>=max(L,amin)){st.case1++;if(!check_interval(d,n,L,K,n+1,max(L,amin),u,st))return 1;}}
  st.case2++;if(!check_interval(d,n,L,K,max(n+2,tr),max(L,amin),U,st))return 1;
 }
 cout<<"PASS "<<d<<" "<<st.leading<<" "<<st.case1<<" "<<st.case2<<" "<<st.nodes<<" "<<st.single<<endl;
 }}
