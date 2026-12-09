// Independent exact top-down quotient certificate; no author's factor code.
// C++17 + Boost multiprecision.  n=13..17, r<=n-5.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=int64_t; using A=array<I,8>; using V=vector<int>;
int bin(int n,int k){if(k<0||k>n||n<0)return 0;int x=1;for(int j=1;j<=k;j++)x=x*(n-j+1)/j;return x;}
cpp_int power(I a,int b){cpp_int x=1;while(b--)x*=a;return x;}
I floorq(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I ceilq(I a,I b){return -floorq(-a,b);}
constexpr I INF=1LL<<50;
bool narrow(I&l,I&u,I a,I b,I L,I U){ // L <= a*t+b <= U
 if(a<0)return narrow(l,u,-a,-b,-U,-L);
 if(!a)return L<=b&&b<=U&&l<=u;
 l=max(l,ceilq(L-b,a));u=min(u,floorq(U-b,a));return l<=u;
}
struct Caps{
 int n,r,m; V L,U;vector<V>T,S,inv,inv2;
 Caps(int N,int R):n(N),r(R),m(n-r),L(r+1),U(r+1),T(r+1),S(r+1),inv(r+1),inv2(r+1){
  U[0]=1;for(int j=0;j<r;j++){int z=n/r+(j<n%r);for(int k=j+1;k>0;k--)U[k]+=z*U[k-1];}
  for(int j=0;j<=r;j++)L[j]=bin(r,j);L[1]=U[1]=n;U[2]=min(U[2],bin(n,2)-(n-1));
  vector<V> masks(r+1),rank(r+1,V(1<<n));
  for(unsigned b=1;b<(1u<<n);b++){unsigned seen=0;bool ok=true;for(unsigned c=b;c;c&=c-1){unsigned v=1u<<(__builtin_ctz(c)%r);if(seen&v){ok=false;break;}seen|=v;}if(ok){int j=__builtin_popcount(b);masks[j].push_back(b);rank[j][b]=masks[j].size();}}
  for(int j=1;j<r;j++){
   T[j].resize(U[j]+1);int f=0,b=0;auto C=power(bin(r,j),j+1),D=power(bin(r,j+1),j);
   for(int a=0;a<=U[j];a++){
    while(f<(int)masks[j+1].size()&&rank[j][masks[j+1][f]&(masks[j+1][f]-1)]<=a)f++;
    while(b<min(f,U[j+1])&&I(j+1)*(b+1)<=I(n-j)*a&&power(b+1,j)*C<=power(a,j+1)*D)b++;
    T[j][a]=b;
   }
   inv[j].resize(U[j+1]+1);for(int b=0;b<=U[j+1];b++)inv[j][b]=lower_bound(T[j].begin(),T[j].end(),b)-T[j].begin();
  }
  for(int j=1;j+2<=r;j++){
   S[j].resize(U[j]+1);for(int a=0;a<=U[j];a++)S[j][a]=T[j+1][T[j][a]];
   inv2[j].resize(U[j+2]+1);for(int b=0;b<=U[j+2];b++)inv2[j][b]=lower_bound(S[j].begin(),S[j].end(),b)-S[j].begin();
  }
 }
 int core(int k,int e)const{int s=max(0,e-bin(r,2)-bin(m,2)),a=s/m,b=s%m;return bin(r,k)+(m-b)*bin(a,k-1)+b*bin(a+1,k-1);}
 bool goodman(int e,int t)const{int a=2*e/n,b=2*e%n;return 3*t>=(n-b)*a*a+b*(a+1)*(a+1)-n*e+n-2;}
};
struct Search{
 const Caps&B;int n,r,d,e,o,Q,P; A f{},O{},q{};set<A> hits;I oddcalls=0,evenchecks=0;
 Search(const Caps&b,int D):B(b),n(b.n),r(b.r),d(D),e(r/2),o((r-1)/2),Q(e-d),P(o-d){f[0]=1;O[0]=n;q[0]=1;}
 int L(int j)const{return B.L[2*j+1];}int U(int j)const{return B.U[2*j+1];}
 bool oddok()const{for(int j=1;j<=o;j++)if(O[j]<L(j)||O[j]>U(j)||O[j]>B.S[2*j-1][O[j-1]])return false;return true;}
 I ec(int j)const{I t=0;for(int k=max(0,j-d);k<=min(Q,j);k++)t+=q[k]*f[j-k];return t;}
 bool fillq(int k,const A&lo,const A&hi){
  if(k<=1){for(int j=1;j<=e;j++){I t=ec(j);if(t<lo[j]||t>hi[j])return false;}return true;}
  // Descend from the leading end.  For the last unknown, intersect every
  // coefficient interval, rather than enumerating its values.
  q[k]=0;I a=-INF,b=INF;
  if(!narrow(a,b,f[d],ec(d+k),lo[d+k],hi[d+k]))return false;
  if(k==2){for(int j=1;j<=e;j++){I c=j>=2&&j-2<=d?f[j-2]:0;if(!narrow(a,b,c,ec(j),lo[j],hi[j]))return false;}return true;}
  for(I x=a;x<=b;x++){q[k]=x;for(int h=2;h<k;h++)q[h]=0;if(fillq(k-1,lo,hi))return true;}q[k]=0;return false;
 }
 bool evenfeasible(){
  ++evenchecks;A lo{},hi{};
  for(int j=1;j<=e;j++){int k=2*j;lo[j]=B.L[k];hi[j]=B.T[k-1][O[j-1]];if(j<=o)lo[j]=max<I>(lo[j],B.inv[k][O[j]]);if(lo[j]>hi[j])return false;}
  for(int E=lo[1];E<=hi[1];E++){
   if(!B.goodman(E,O[1]))continue;bool ok=true;for(int j=1;j<=o;j++)if(O[j]<B.core(2*j+1,E)){ok=false;break;}if(!ok)continue;
   A l=lo;for(int j=2;j<=e;j++){l[j]=max<I>(l[j],B.core(2*j,E));if(l[j]>hi[j]){ok=false;break;}}if(!ok)continue;
   q.fill(0);q[0]=1;q[1]=E-f[1];
   if(Q==1){if(q[1]>0&&fillq(1,l,hi))return true;continue;}
   for(I z=max<I>(1,ceilq(l[e],f[d]));z<=floorq(hi[e],f[d]);z++){
    q[Q]=z;for(int j=2;j<Q;j++)q[j]=0;if(fillq(Q-1,l,hi))return true;
   }
  }return false;
 }
 void accept(){++oddcalls;if(hits.count(f)||!oddok())return;if(evenfeasible()){hits.insert(f);cout<<"FACTOR "<<n<<" "<<r<<" "<<d;for(int j=1;j<=d;j++)cout<<" "<<f[j];cout<<endl;}}
 bool quadraticok(I a,I b){if(a<=0||b<=0||a*a<=4*b)return false;I D=a*a-4*b,l=0,u=a;while(l<u){I z=(l+u+1)/2;if(z*z<=D)l=z;else u=z-1;}return l*l!=D;}
 // Degree exactly o: analytic contradiction, no factor enumeration.
 void maximal(){assert(P==0&&Q==1&&r%2==0);I qmin=ceilq(I(2*n+2)*bin(r,2),3*n);assert(power(qmin*r,r)>power(n,r)*B.U[r]);}
 // Odd quotient n+p*y: enumerate backwards from the leading coefficient.
 void one(){
  for(I F=1;F<=min(B.U[2*e],U(o));F++)for(I p=max<I>(1,ceilq(L(o),F));p*F<=U(o);p++){
   f[d]=F;O[o]=F*p;
   // Independent forward interval enclosure from the fixed constant term.
   A fl{},fu{};fl[0]=fu[0]=1;bool ok=true;
   for(int j=1;j<=d;j++){
    fl[j]=ceilq(L(j)-p*fu[j-1],n);fu[j]=floorq(U(j)-p*fl[j-1],n);
    if(fl[j]>fu[j]){ok=false;break;}
   }
   if(!ok||F<fl[d]||F>fu[d])continue;
   function<void(int)> rec=[&](int j){ // f[j] known, choose f[j-1]
    if(j==1){O[1]=n*f[1]+p;if(d!=2||quadraticok(f[1],f[2]))accept();return;}
    I lo=max(L(j),B.inv2[2*j+1][O[j+1]]),hi=U(j);
    // O[j] = n*f[j] + p*f[j-1].
    for(I a=max(fl[j-1],ceilq(lo-n*f[j],p));a<=min(fu[j-1],floorq(hi-n*f[j],p));a++){
     if(d==2&&a<=0)continue;f[j-1]=a;O[j]=n*f[j]+p*a;rec(j-1);
    }
   };rec(d);
  }
 }
 // Quadratic factor; select the high quotient coefficients first.
 void quad(){
  assert(d==2&&(P==2||P==3));
  for(I b=1;b<=min(B.U[2*e],U(o));b++)for(I s=max<I>(1,ceilq(L(o),b));b*s<=U(o);s++){
   f[2]=b;O[o]=b*s;
   // If P=2, the middle quotient p is unknown and high term s fixed.
   // If P=3, u is bounded above by (U(o-1)-a*s)/b <= U(o-1)/b.
   I maxu=P==2?s:U(o-1)/b;
   for(I a=1;;a++){
    if(2*n*a>U(1)&&n*b+a*(U(1)-n*a)+maxu<L(2))break;
    if(!quadraticok(a,b))continue;f[1]=a;if(hits.count(f))continue;
    I ul=P==2?s:ceilq(max(L(o-1),B.inv2[2*o-1][O[o]])-a*s,b),uu=P==2?s:floorq(U(o-1)-a*s,b);
    for(I u=ul;u<=uu;u++){
     if(P==3)O[4]=b*u+a*s;
     // O1=n*a+p, O2=n*b+a*p+u, O3=b*p+a*u+s (P=3)
     // or O3=b*p+a*s (P=2).
     I pl=L(1)-n*a,ph=U(1)-n*a;
     I c3=a*u+(P==3?s:0);
     I ol=max(L(3),B.inv2[7][O[4]]); // O[4] is top if P=2
     if(!narrow(pl,ph,a,n*b+u,L(2),U(2))||!narrow(pl,ph,b,c3,ol,U(3)))continue;
     for(I p=pl;p<=ph;p++){
      O[1]=n*a+p;O[2]=n*b+a*p+u;O[3]=b*p+c3;
      if(O[2]>B.S[3][O[1]]||O[3]>B.S[5][O[2]])continue;
      accept();if(hits.count(f))break;
     }if(hits.count(f))break;
    }
   }
  }
 }
 // Cubic factor, odd quotient degree two: eliminate a,b in favor of p,
 // O1 and O4. The resulting concave bound on p is valid for both signs.
 void cubic(){
  assert(d==3&&P==2&&o==5);
  for(I c=1;c<=min(B.U[2*e],U(o));c++)for(I s=max<I>(1,ceilq(L(o),c));c*s<=U(o);s++){
   f[3]=c;O[5]=c*s;
   // s*p^2 + (n^2*c-s*O1)*p <= n^2*U4+n*s^2-n*s*L2.
   // Obtain a safe integer radius using |B| and |C| (if |p|>R,
   // s*p^2 > |B||p|+|C|). Then find the allowed interval by exact binary search.
   I C=I(n)*n*U(4)+I(n)*s*s-I(n)*s*L(2);
   for(int sign:{-1,1}){
    I Bc=sign*(I(n)*n*c-s*(sign>0?U(1):L(1)));
    auto F=[&](I t){return -s*t*t-Bc*t+C;};
    I R=2+(abs(Bc)+abs(C))/s,mid=max<I>(0,floorq(-Bc,2*s));if(F(mid)<F(mid+1))mid++;
    if(F(mid)<0)continue;I l=0,h=mid;while(l<h){I z=(l+h)/2;if(F(z)>=0)h=z;else l=z+1;}I a0=l;l=mid;h=R;while(l<h){I z=(l+h+1)/2;if(F(z)>=0)l=z;else h=z-1;}I a1=l;
    for(I t=max<I>(a0,sign<0?1:0);t<=a1;t++){
     I p=sign*t;
     for(I a=ceilq(L(1)-p,n);a<=floorq(U(1)-p,n);a++){
      f[1]=a;O[1]=n*a+p;I bl=-INF,bh=INF;
      I low4=max(L(4),B.inv2[9][O[5]]);
      if(!narrow(bl,bh,s,c*p,low4,U(4))||!narrow(bl,bh,n,a*p+s,L(2),B.S[3][O[1]])||!narrow(bl,bh,p,n*c+a*s,L(3),U(3)))continue;
      for(I b=bl;b<=bh;b++){
       f[2]=b;O[2]=n*b+a*p+s;O[3]=n*c+b*p+a*s;O[4]=c*p+s*b;accept();
      }
     }
    }
   }
  }
 }
 void run(){if(P==0)maximal();else if(P==1)one();else if(d==2)quad();else if(d==3)cubic();else assert(false);cerr<<"DONE "<<n<<" "<<r<<" "<<d<<" factors="<<hits.size()<<" odd="<<oddcalls<<" even="<<evenchecks<<endl;}
};
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):17,R=argc>2?atoi(argv[2]):0,D=argc>3?atoi(argv[3]):0;assert(13<=N&&N<=17);for(int r=6;r<=N-5;r++){if(R&&R!=r)continue;Caps B(N,r);for(int d=2;d<=(r-2)/2;d++){if(D&&D!=d)continue;Search s(B,d);s.run();}}}
