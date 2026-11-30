// Search length 76 QLP with exactly one imaginary symbol, at A[0]=i.
// A real part is symmetric; A[38]=-1, 19 of 37 opposite pairs positive.
// B is balanced binary. All moves preserve these necessary DC constraints.
#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <random>
#include <string>
using namespace std;
using U=__uint128_t;
constexpr int N=76,H=38;
constexpr U MASK=(U(1)<<N)-1;
using Vec=array<int,38>;
inline int pop(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
inline U rotate(U x,int s){return ((x>>s)|(x<<(N-s)))&MASK;}
inline int bit(U x,int j){return (x>>j)&1;}
inline int symbol(U x,int j){return 2*bit(x,j)-1;}
// P_Areal/4 has half-integer part; encode (P_Areal+2)/4 instead.
Vec corrA(U a){Vec v;for(int s=1;s<=H;s++)v[s-1]=(N-2*pop(a^rotate(a,s))-2*symbol(a,s)+2)/4;return v;}
Vec corrB(U b){Vec v;for(int s=1;s<=H;s++)v[s-1]=(N-2*pop(b^rotate(b,s)))/4;return v;}
int energy(const Vec&a,const Vec&b){int e=0;for(int s=0;s<H;s++){int z=a[s]+b[s];e+=z*z;}return e;}
void verify(U a,U b){if(pop(a)!=39||pop(b)!=38||!bit(a,0)||bit(a,38))abort();for(int j=1;j<38;j++)if(bit(a,j)!=bit(a,76-j))abort();auto p=corrA(a),q=corrB(b);for(int s=1;s<=38;s++){int x=0,y=0;for(int j=0;j<76;j++){int k=(j+s)%76;if(j&&k)x+=symbol(a,j)*symbol(a,k);y+=symbol(b,j)*symbol(b,k);}if(x+2!=4*p[s-1]||y!=4*q[s-1])abort();}}
void show(U a,U b){cout<<'i';for(int j=1;j<76;j++)cout<<(bit(a,j)?'+':'-');cout<<'\n';for(int j=0;j<76;j++)cout<<(bit(b,j)?'+':'-');cout<<'\n';cout.flush();}
struct RNG{mt19937_64 g;RNG(uint64_t s):g(s){}int get(int n){return g()%n;}double real(){return (g()>>11)*0x1p-53;}};
U initA(RNG&r){array<int,37> a;for(int j=0;j<37;j++)a[j]=j+1;shuffle(a.begin(),a.end(),r.g);U x=1;for(int i=0;i<19;i++)x|=(U(1)<<a[i])|(U(1)<<(76-a[i]));return x;}
U initB(RNG&r){array<int,76>a;for(int j=0;j<76;j++)a[j]=j;shuffle(a.begin(),a.end(),r.g);U x=0;for(int i=0;i<38;i++)x|=U(1)<<a[i];return x;}
U moveA(U a,RNG&r){int j=1+r.get(37),k;do{k=1+r.get(37);}while(bit(a,j)==bit(a,k));return a^((U(1)<<j)|(U(1)<<(76-j))|(U(1)<<k)|(U(1)<<(76-k)));}
U moveB(U b,RNG&r){int j=r.get(76),k;do{k=r.get(76);}while(bit(b,j)==bit(b,k));return b^((U(1)<<j)|(U(1)<<k));}
int main(int argc,char**argv){if(argc<4)return 1;RNG r(stoull(argv[1]));int restarts=stoi(argv[2]),steps=stoi(argv[3]);double T0=argc>4?stod(argv[4]):18.0;double T1=argc>5?stod(argv[5]):0.25;int best=1000000;U besta=0,bestb=0;auto start=chrono::steady_clock::now();
 for(int tr=0;tr<20;tr++)verify(initA(r),initB(r));
 for(int rep=0;rep<restarts;rep++){
  U a=initA(r),b=initB(r);auto pa=corrA(a),pb=corrB(b);int E=energy(pa,pb);double T=T0,dec=pow(T1/T0,1.0/steps);
  for(int it=0;it<steps;it++,T*=dec){bool A=r.get(3)==0;U u=A?moveA(a,r):moveB(b,r);auto p=A?corrA(u):corrB(u);int e=A?energy(p,pb):energy(pa,p);
   if(e<=E||r.real()<exp(double(E-e)/T)){if(A){a=u;pa=p;}else{b=u;pb=p;}E=e;}
   if(E<best){best=E;besta=a;bestb=b;cout<<"best "<<best<<" restart "<<rep<<" step "<<it<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';show(a,b);if(!best){verify(a,b);return 0;}}
  }
 }
 cout<<"final "<<best<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';show(besta,bestb);
}
