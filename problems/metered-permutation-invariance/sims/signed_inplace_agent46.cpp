// Signed exact lower-envelope transfer; one cyclic-coordinate array.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <vector>
#include <string>
#include <omp.h>
#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>
using U=uint32_t;using W=uint64_t;using Z=__int128_t;using D=__uint128_t;
#if defined(MID)
using S=uint16_t;
#else
using S=uint8_t;
#endif
using I=int64_t;
static constexpr I CAP=std::numeric_limits<S>::max()-1;
std::string str(Z x){if(!x)return "0";bool neg=x<0;D z=neg?D(-x):D(x);std::string s;while(z){s.push_back('0'+z%10);z/=10;}if(neg)s.push_back('-');std::reverse(s.begin(),s.end());return s;}
W fall(int n,int k){W z=1;for(int j=0;j<k;j++){assert(z<=UINT64_MAX/W(n-j));z*=n-j;}return z;}
inline I floor_div(I x,I d){return x/d-(x<0&&x%d!=0);}
// floor(x * scale / denominator), exact reciprocal for small integer widths.
struct Divider{I mult,den;W inv;Divider(I m,I d):mult(m),den(d),inv((W(1)<<48)/d){assert(m>0&&d>0);}
 I operator()(I x)const{
#ifdef MID
   return floor_div(x*mult,den);
#else
   I a=x*mult;W z=a<0?W(-a)+den-1:W(a),q=(z*inv)>>48;if(z-q*den>=W(den))++q;return a<0?-I(q):I(q);
#endif
 }
};
struct Stats{I mn=std::numeric_limits<I>::max(),mx=std::numeric_limits<I>::min();W ws=0,states=0;Z dot=0;};
struct Pass{
 int n,t,p;bool dot;U full;W N;const W* F;S* f;I oldoff,newoff;Divider div;int r[17]{};Stats st;
 // Rank of a tuple with missing physical slot p filled by each member of C.
 void indices(U pre,U C,W base,const int* holes,int b,W* ids){
   W adj[18]{};W total=0;for(int j=p+1;j<t;j++){int k=__builtin_popcount(C&((1u<<r[j])-1));adj[k]+=F[j];total+=F[j];}
   for(int i=0;i<b;i++){total-=adj[i];int x=holes[i];W idx=base+W(__builtin_popcount(pre&((1u<<x)-1)))*F[p]-total;assert(idx<N);ids[i]=idx;}
 }
 void leaf(U C,U pre,W base){
   int holes[25],gap[25],b=0,prev=-1;for(U bits=C;bits;bits&=bits-1){int x=__builtin_ctz(bits);holes[b]=x;gap[b]=x-prev;prev=x;++b;}assert(b==n-t+1);
   W ids[25];I v[26]{},sums[25];indices(pre,C,base,holes,b,ids);I total=0;for(int i=0;i<b;i++){v[i]=oldoff+f[ids[i]];total+=I(gap[i])*v[i];}
   for(int i=0;i<b;i++){I s=total-I(gap[i])*v[i]+I(gap[i])*v[i+1];I z=div(s);I code=z-newoff;assert(code>=0&&code<=std::numeric_limits<S>::max());sums[i]=z;f[ids[i]]=S(code);st.mn=std::min(st.mn,z);st.mx=std::max(st.mx,z);}
   if(dot){W num[25],den[25];for(int i=0;i<b;i++)num[i]=den[i]=1;W w0=1;U free=full;
     for(int j=1;j<t;j++){int y=r[(p+j)%t];U bit=1u<<y,below=free&(bit-1);int x=below?31-__builtin_clz(below):-1;W g=y-x;w0*=g;
       if(x>=0&&(C&(1u<<x))){int i=__builtin_popcount(C&((1u<<x)-1));U bb=below^(1u<<x);int x2=bb?31-__builtin_clz(bb):-1;num[i]*=W(y-x2);den[i]*=g;}
       free^=bit;}
     assert(free==C);for(int i=0;i<b;i++){W top=w0*num[i];assert(top%den[i]==0);W w=top/den[i];st.dot+=Z(w)*sums[i];st.ws+=w;}}
   st.states+=b;
 }
 void walk(int j,U avail,U pre,W base){if(j==t){leaf(avail,pre,base);return;}if(j==p){walk(j+1,avail,avail,base);return;}for(U bits=avail;bits;bits&=bits-1){int y=__builtin_ctz(bits);U bit=1u<<y;r[j]=y;walk(j+1,avail^bit,pre,base+W(__builtin_popcount(avail&(bit-1)))*F[j]);}}
};
Stats pass(int n,int t,int p,bool dot,W N,const W* F,S* f,I oldoff,I newoff,Divider div){U full=(1u<<n)-1;std::vector<Stats> out(n);
 #pragma omp parallel for schedule(static)
 for(int y=0;y<n;y++){Pass q{n,t,p,dot,full,N,F,f,oldoff,newoff,div};int j=p==0?1:0;q.r[j]=y;q.walk(j+1,full^(1u<<y),p==0?full:0,W(y)*F[j]);out[y]=q.st;}
 Stats st;for(auto& x:out){st.states+=x.states;st.ws+=x.ws;st.dot+=x.dot;st.mn=std::min(st.mn,x.mn);st.mx=std::max(st.mx,x.mx);}assert(st.states==N);return st;}
void initialize(int n,int t,int j,U avail,W base,const W* F,S* f,I off,I a,I b,int sign,I mult,I den){if(j==t){int R=n-1-(31-__builtin_clz(avail));I z=floor_div(sign*(a-b*R)*mult,den);I code=z-off;assert(code>=0&&code<=std::numeric_limits<S>::max());f[base]=S(code);return;}for(U bits=avail;bits;bits&=bits-1){int y=__builtin_ctz(bits);U bit=1u<<y;initialize(n,t,j+1,avail^bit,base+W(__builtin_popcount(avail&(bit-1)))*F[j],F,f,off,a,b,sign,mult,den);}}
int main(int argc,char**argv){ // n t H sign a b minprefix
 assert(argc==8);int n=atoi(argv[1]),t=atoi(argv[2]),H=atoi(argv[3]),sign=atoi(argv[4]),a=atoi(argv[5]),b=atoi(argv[6]),first=atoi(argv[7]);assert(n>t&&n<=24&&t>=2&&t<=16&&H>0&&a>0&&a<=100000&&b>0&&b<=100000&&(sign==1||sign==-1));W N=fall(n,t),F[17];for(int j=0;j<t;j++)F[j]=fall(n-j-1,t-j-1);W C=n+1-t;for(int i=1;i<t;i++){assert(C<=UINT64_MAX/W(n+1));C*=n+1;}assert(D(fall(t,t))*fall(t,t)<=UINT64_MAX);
 I L=std::min<I>(sign*a,sign*(a-b*t)),R=std::max<I>(sign*a,sign*(a-b*t));I m=CAP,den=R-L;I mn=floor_div(L*m,den),mx=floor_div(R*m,den),off=mn;assert(mx-mn<=std::numeric_limits<S>::max());
 std::cerr<<"n="<<n<<" t="<<t<<" states="<<N<<" bytes="<<N*sizeof(S)<<" init="<<mn<<","<<mx<<" scale="<<m<<"/"<<den<<" prefixmass="<<C<<"\n";
 std::unique_ptr<S[]> own;S* f=nullptr;int fd=-1;const char* path=std::getenv("MAPFILE");if(path){fd=open(path,O_RDWR|O_CREAT|O_TRUNC,0600);assert(fd>=0&&ftruncate(fd,N*sizeof(S))==0);void* addr=mmap(nullptr,N*sizeof(S),PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);assert(addr!=MAP_FAILED);f=(S*)addr;}else{own.reset(new S[N]);f=own.get();}U full=(1u<<n)-1;
 #pragma omp parallel for schedule(static)
 for(int y=0;y<n;y++)initialize(n,t,1,full^(1u<<y),W(y)*F[0],F,f,off,a,b,sign,m,den);
 int oldest=0;std::cout<<"# h min max mult den offset prefixdot\n";for(int h=1;h<=H;++h){int p=(oldest+t-1)%t;L=mn<0?I(n)*mn:I(n-t)*mn;R=mx>0?I(n)*mx:I(n-t)*mx;den=std::max<I>(1,R-L);m=CAP;I nextoff=floor_div(L*m,den);assert(floor_div(R*m,den)-nextoff<=std::numeric_limits<S>::max());Divider div(m,den);
   bool do_dot=h+t>=first;Stats st=pass(n,t,p,do_dot,N,F,f,off,nextoff,div);if(do_dot)assert(st.ws==C);mn=st.mn;mx=st.mx;off=nextoff;oldest=p;std::cout<<h<<' '<<mn<<' '<<mx<<' '<<m<<' '<<den<<' '<<off<<' '<<(do_dot?str(st.dot):"-")<<'\n'<<std::flush;if(mn>0)break;
 }
 if(fd>=0){munmap(f,N*sizeof(S));close(fd);unlink(path);}
}
