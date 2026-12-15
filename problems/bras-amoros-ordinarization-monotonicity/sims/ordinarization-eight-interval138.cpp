#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using U=__uint128_t; using W=uint64_t;
constexpr int R=8;
uint64_t choose[128][R+1];
uint64_t cap3[101][101][101];
U bit(int x){return U(1)<<x;}
U lowmask(int x){return (bit(x+1)-1)&~U(1);}
int pc(U x){return __builtin_popcountll(W(x))+__builtin_popcountll(W(x>>64));}
int pop(W x){return __builtin_popcountll(x);}
W mask(int x){return ((W(1)<<(x+1))-1)&~W(1);}
uint64_t C(int n,int k){return n>=k&&k>=0&&n>=0?choose[n][k]:0;}
std::string dec(U x){if(!x)return "0";std::string s;while(x){s+=char('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
struct Result{U lo=0,hi=0;uint64_t sets=0;void add(U l,U h){assert(l<=h);lo+=l;hi+=h;++sets;}};
Result gen,non; int a[R],g; bool exact_mode=false, audit_mode=false;
U exact_upper(const int *b,U F){
 U principal[128]{},minima=0,upper=0,pp[128]; int sz=0;
 for(int z=1;z<g;++z){
  if(F&bit(z))continue; U force=bit(z);bool ok=true;
  for(int j=0;j<R&&b[j]<z;++j){if(!principal[z-b[j]]){ok=false;break;}force|=principal[z-b[j]];}
  if(!ok||pc(force)>R)continue; principal[z]=force;
  if(z<=b[0])minima|=bit(z);else{upper|=bit(z);pp[sz++]=force;}
 }
 int M=pc(minima); U ans=C(M,R);
 auto rec=[&](auto&&self,int first,U forced,int selected)->void{
  for(int i=first;i<sz;++i){U next=forced|pp[i];int size=pc(next);
   if(size>R||pc(next&upper)!=selected+1)continue;
   ans+=C(M-pc(next&minima),R-size);
   if(size<R)self(self,i+1,next,selected+1);
  }
 };rec(rec,0,0,0);return ans;
}
uint64_t triple_cumulative(const int*n,int L){
 int A=0;for(int j=1;j<=L-2;++j)A+=n[j];int B=n[L-1],D=n[L];
 return C(A,3)+C(A,2)*(B+D)+U(A)*(C(B,2)+U(B)*D);
}
uint64_t quad_upper(const int*n){
 uint64_t ans=0;
 for(int p=1;p<=4;++p)for(int q=0;q<=4-p;++q)for(int r=0;r<=4-p-q;++r){
  int s=4-p-q-r;if(p+q<2||p+q+r<3)continue;
  ans+=C(n[1],p)*C(n[2],q)*C(n[3],r)*C(n[4],s);
 }return ans;
}
void generic_leaf(U F){
 if(exact_mode){U x=exact_upper(a,F);gen.add(x,x);return;}
 int m=a[0],h=g-m,M=m-pc(F&lowmask(m));
 W E[R]{},allowed=mask(h-1)&~W(F>>m);
 int d[R];for(int i=0;i<R;++i){d[i]=a[i]-m;allowed&=~(W(F)<<d[i]);}
 int n[R]{};W prev=0;
 for(int j=1;j<R;++j){W upto=mask(d[j]);E[j]=allowed&upto&~prev;prev=upto;n[j]=pop(E[j]);}
 uint64_t lo=C(M,R),hi=lo;
 for(int j=1;j<R;++j){uint64_t x=uint64_t(n[j])*C(M-j,R-1-j);lo+=x;hi+=x;}
 for(int j=1;j<=R-2;++j)for(int l=j;l<=R-2;++l){
  uint64_t pairs=j==l?C(n[j],2):uint64_t(n[j])*n[l];
  lo+=pairs*C(M-j-l,R-2-j-l);hi+=pairs*C(M-l-(j==l),R-2-l-(j==l));
 }
 int h1=d[1],h2=d[2];
 uint64_t q112=uint64_t(pop(E[1]&(E[2]>>h1)))*(n[1]?n[1]-1:0);
 uint64_t q122=2*h1<64?pop(E[1]&(E[2]>>h1)&(E[2]>>(2*h1))):0;
 uint64_t q113=pop(E[3]&(E[1]<<h1)&(E[1]<<h2));
 uint64_t q123=h2==2*h1?pop(E[1]&(E[2]>>h1)&(E[3]>>h2)):0;
 uint64_t Q=C(n[1],3)+q112+q122+q113+q123;
 uint64_t L4=triple_cumulative(n,4),L5=triple_cumulative(n,5);
 assert(Q<=L4&&L4<=L5);
 uint64_t common=Q*C(M-3,2);
 lo+=common+(C(n[1],2)*n[2]-q112)*C(M-4,1)+(C(n[1],2)*n[3]+uint64_t(n[1])*C(n[2],2)-q113-q122)*C(M-5,0);
 hi+=common+(L4-Q)*C(M-4,1)+(L5-L4)*C(M-5,0);
 if(M>=4){lo+=C(n[1],4);hi+=quad_upper(n);}
 if(audit_mode){U x=exact_upper(a,F);if(!(lo<=x&&x<=hi)){std::cerr<<"generic fail "<<g<<" "<<dec(lo)<<" "<<dec(x)<<" "<<dec(hi)<<"\n";abort();}}
 gen.add(lo,hi);
}
void gen_rec(int first,int k,U A,U F){
 if(k==R){generic_leaf(F);return;}
 for(int x=first;x<=g-(R-k)+1;++x){a[k]=x;gen_rec(x+1,k+1,A|bit(x),F|(A>>(g-x))|bit(2*x-g));}
}
void non_leaf(){
 int b[R];std::copy(a,a+R,b);std::sort(b,b+R);U A=0,F=0;
 for(int x:b)A|=bit(x);
 for(int i=0;i<R;++i)for(int j=i;j<R;++j){int z=b[i]+b[j];if(z<=g){if(!(A&bit(z)))return;}else F|=bit(z-g);}
 if(exact_mode){U x=exact_upper(b,F);non.add(x,x);return;}
 int m=b[0],M=m-pc(F&lowmask(m));U lo=C(M,R);
 int hist[10]{},last=M;U e=lowmask(m)&~F;
 for(int j=1;j<=R&&last;++j){int end=std::min(m,g-1-j*m);if(end<=0){hist[j]=last;break;}
  e&=lowmask(end)&~(F>>(j*m));int next=pc(e);hist[j]=last-next;last=next;
  if(j==R)hist[j]+=last;
 }
 U hi=0;
 if(g/m<=2){hi=cap3[hist[1]][hist[2]][hist[3]];}
 else{U p[R+1]={1};for(int c=1;c<=R;++c)for(int z=0;z<hist[c];++z)
   for(int k=R;k>=1;--k)for(int j=1;j<=std::min(k,c);++j)p[k]+=p[k-j];hi=p[R];}
 if(audit_mode){U x=exact_upper(b,F);if(!(lo<=x&&x<=hi)){std::cerr<<"non fail "<<g<<" "<<dec(lo)<<" "<<dec(x)<<" "<<dec(hi)<<"\n";abort();}}
 non.add(lo,hi);
}
void chains(int a0,int next,int rem){if(!rem){non_leaf();return;}for(int z=next;z<=g;++z){if(z%a0==0)continue;int mx=std::min(rem,(z-a0-1)/a0+1);for(int len=1;len<=mx;++len){for(int j=0;j<len;++j)a[R-rem+j]=z-j*a0;chains(a0,z+1,rem-len);}}}
void enumerate(int gg,int minlo,int minhi){g=gg;gen={};non={};
 for(int x=std::max(g/2+1,minlo);x<=std::min(g-R+1,minhi);++x){a[0]=x;gen_rec(x+1,1,bit(x),bit(2*x-g));}
 for(int a0=std::max(g/(R+1)+1,minlo);a0<=std::min(g/2,minhi);++a0){int t=g/a0;for(int j=0;j<t;++j)a[j]=(j+1)*a0;chains(a0,g-a0+1,R-t);}
 U expected=0;for(int x=std::max(g/2+1,minlo);x<=std::min(g-R+1,minhi);++x)expected+=C(g-x,R-1);
 assert(gen.sets==expected);
}
uint64_t tree_counts[27]{};
void tree(W gaps,int F,int genus){
 if(pop(mask(genus)&~gaps)==R)++tree_counts[genus];
 if(genus==26)return;
 int mult=1;while(gaps&(W(1)<<mult))++mult;
 for(int x=F+1;x<=std::min(F+mult,2*genus+1);++x){
  bool minimal=true;
  for(int y=1;2*y<=x;++y)if(!(gaps&(W(1)<<y))&&!(gaps&(W(1)<<(x-y)))){minimal=false;break;}
  if(minimal)tree(gaps|(W(1)<<x),x,genus+1);
 }
}
void audit_tree(){
 tree(0,0,0);
 const uint64_t expected[27]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,2,2,7,7,23,24,96,157,553};
 for(int g=0;g<=26;++g)assert(tree_counts[g]==expected[g]);
 std::cout<<"PASS independent numerical semigroup tree through genus 26\n";
}
int main(int argc,char**argv){
 if(argc==2&&std::string(argv[1])=="tree"){audit_tree();return 0;}
 for(int n=0;n<128;++n){choose[n][0]=1;for(int k=1;k<=R&&k<=n;++k)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}
 for(int x=0;x<=100;++x)for(int y=0;y<=100-x;++y)for(int z=0;z<=100-x-y;++z){
  int M=x+y+z;if(!M)continue;int64_t val=0;
  for(int i=0;i<=std::min(x,4);++i)for(int j=0;j<=std::min(y,(R-2*i)/3);++j)for(int k=0;k<=std::min(z,(R-2*i-3*j)/4);++k){
   int t=R-2*i-3*j-4*k;int64_t w=C(x,i)*C(y,j)*C(z,k)*C(M+t-1,t);val+=((i+j+k)&1)?-w:w;
  }assert(val>=0);cap3[x][y][z]=val;
 }
 assert(argc>=3);int lo=atoi(argv[1]),hi=atoi(argv[2]);assert(1<=lo&&lo<=hi&&hi<=100);
 if(argc>3){exact_mode=std::string(argv[3])=="exact";audit_mode=std::string(argv[3])=="audit";}
 int minlo=argc>4?atoi(argv[4]):1,minhi=argc>5?atoi(argv[5]):100;
 for(int gg=lo;gg<=hi;++gg){enumerate(gg,minlo,minhi);std::cout<<gg<<" "<<dec(gen.lo+non.lo)<<" "<<dec(gen.hi+non.hi)<<" "<<gen.sets<<" "<<non.sets<<" "<<minlo<<" "<<minhi<<"\n"<<std::flush;}
}
