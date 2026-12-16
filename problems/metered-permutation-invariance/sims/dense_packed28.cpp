// In-place cyclic-coordinate transfer with 24-bit relative mantissas.
// g++ -O3 -march=native -fopenmp -std=c++17 dense_packed28.cpp -o dense_packed28
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <string>
#include <limits>
#include <omp.h>
using U=uint32_t;using W=uint64_t;using D=__uint128_t;
constexpr int MB=18;constexpr U MM=(1u<<MB)-1;constexpr W CAP=(1ULL<<50)-1,START=1ULL<<49;
std::string str(D x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
struct Packed {
 std::vector<uint8_t> a;
 Packed(W N):a(3*N){}
 static U code(W z){assert(z>0&&z<=CAP);int bits=64-__builtin_clzll(z),d=std::max(0,bits-MB);U m=U(z>>d);assert(m>0&&m<=MM&&d<64);return (U(d)<<MB)|m;}
 static W decode(U v){return W(v&MM)<<(v>>MB);}
 W get(W i)const{const auto*p=&a[3*i];return decode(U(p[0])|(U(p[1])<<8)|(U(p[2])<<16));}
 void set(W i,U v){auto*p=&a[3*i];p[0]=uint8_t(v);p[1]=uint8_t(v>>8);p[2]=uint8_t(v>>16);}
};
struct Stats{U mn=UINT32_MAX;W mx=0,loN=0,loD=0,hiN=0,hiD=0,ws=0,states=0;D dot=0;};
W fall(int n,int k){W z=1;for(int j=0;j<k;j++){assert(z<=UINT64_MAX/W(n-j));z*=n-j;}return z;}
struct Pass {
 int n,t,p,shift;bool ratio;U full;W N;const W* F;Packed& f;int r[15]{};Stats st;
 // Rank of a full physical tuple with missing slot p filled by each x in C.
 void indices(const int* v,int hole,U pre,U C,W base,const int* holes,int b,W* ids){
   for(int i=0;i<b;i++){
     int x=holes[i];W idx=base+W(__builtin_popcount(pre&((1u<<x)-1)))*F[hole];
     for(int j=hole+1;j<t;j++)if(v[j]>x)idx-=F[j];
     assert(idx<N);ids[i]=idx;
   }
 }
 void leaf(U C,U pre,W base){
   int holes[15],gap[15],b=0,prev=-1;U bits=C;
   while(bits){int x=__builtin_ctz(bits);bits&=bits-1;holes[b]=x;gap[b]=x-prev;prev=x;++b;}
   assert(b==n-t+1);W ids[15],v[16]{},sums[15];indices(r,p,pre,C,base,holes,b,ids);
   W total=0;for(int i=0;i<b;i++){v[i]=f.get(ids[i]);assert(v[i]>0);total+=W(gap[i])*v[i];}
   for(int i=0;i<b;i++){sums[i]=total-W(gap[i])*v[i]+W(gap[i])*v[i+1];assert(sums[i]>0);}
   if(ratio){
     // Same chronological q in the previous layout: right-rotate physical slots.
     int h=(p+1)%t,rr[15]{};U avail=full,pre2=0;W base2=0;
     for(int j=0;j<t;j++){
       if(j==h){pre2=avail;continue;}
       int y=r[(j+t-1)%t];rr[j]=y;U bit=1u<<y;
       base2+=W(__builtin_popcount(avail&(bit-1)))*F[j];avail^=bit;
     }
     assert(avail==C);W ids2[15];indices(rr,h,pre2,C,base2,holes,b,ids2);
     for(int i=0;i<b;i++){
       W q=f.get(ids2[i]),s=sums[i];assert(q>0);
       if(!st.loD||D(s)*st.loD<D(st.loN)*q){st.loN=s;st.loD=q;}
       if(!st.hiD||D(s)*st.hiD>D(st.hiN)*q){st.hiN=s;st.hiD=q;}
     }
   }else{
     // Compute all classical prefix weights for q=(x,r), chronological r
     // starting after physical p. In the empty-tail construction only the
     // gap whose previous vacancy equals x changes when x is preoccupied.
     W num[15],den[15];for(int i=0;i<b;i++)num[i]=den[i]=1;
     W w0=1;U free=full;
     for(int j=1;j<t;j++){
       int y=r[(p+j)%t];U bit=1u<<y,below=free&(bit-1);
       int a=below?31-__builtin_clz(below):-1;W g=y-a;w0*=g;
       if(a>=0&&(C&(1u<<a))){
         int i=__builtin_popcount(C&((1u<<a)-1));U bb=below^(1u<<a);
         int a2=bb?31-__builtin_clz(bb):-1;num[i]*=W(y-a2);den[i]*=g;
       }
       free^=bit;
     }
     assert(free==C);
     for(int i=0;i<b;i++){
       W z=sums[i]>>shift;U c=Packed::code(z);W zz=Packed::decode(c);
       f.set(ids[i],c);st.mn=std::min(st.mn,c&MM);st.mx=std::max(st.mx,zz);
       W top=w0*num[i];assert(top%den[i]==0);W w=top/den[i];
       st.dot+=D(w)*zz;st.ws+=w;
     }
   }
   st.states+=b;
 }
 void walk(int j,U avail,U pre,W base){
   if(j==t){leaf(avail,pre,base);return;}
   if(j==p){walk(j+1,avail,avail,base);return;}
   U bits=avail;
   while(bits){int y=__builtin_ctz(bits);U bit=1u<<y;bits&=bits-1;r[j]=y;
     walk(j+1,avail^bit,pre,base+W(__builtin_popcount(avail&(bit-1)))*F[j]);
   }
 }
};
Stats pass(int n,int t,int p,int sh,bool ratio,W N,const W* F,Packed& f){
 U full=(1u<<n)-1;std::vector<Stats> out(n);
 #pragma omp parallel for schedule(static)
 for(int y=0;y<n;y++){
   Pass q{n,t,p,sh,ratio,full,N,F,f};int j=p==0?1:0;q.r[j]=y;
   q.walk(j+1,full^(1u<<y),p==0?full:0,W(y)*F[j]);out[y]=q.st;
 }
 Stats z;
 for(const auto&a:out){z.states+=a.states;z.mn=std::min(z.mn,a.mn);z.mx=std::max(z.mx,a.mx);z.dot+=a.dot;z.ws+=a.ws;
   if(a.loD&&(!z.loD||D(a.loN)*z.loD<D(z.loN)*a.loD)){z.loN=a.loN;z.loD=a.loD;}
   if(a.hiD&&(!z.hiD||D(a.hiN)*z.hiD>D(z.hiN)*a.hiD)){z.hiN=a.hiN;z.hiD=a.hiD;}}
 assert(z.states==N);return z;
}
int main(int argc,char**argv){assert(argc==6);int n=atoi(argv[1]),t=atoi(argv[2]),H=atoi(argv[3]),first=atoi(argv[4]),stride=atoi(argv[5]);
 assert(3<=n&&n<=15&&2<=t&&t<=12&&t<n&&H>0&&first>=1&&stride>=1);
 W N=fall(n,t),F[15];assert(N<=UINT64_MAX/3);for(int j=0;j<t;j++)F[j]=fall(n-j-1,t-j-1);
 W C=n+1-t;for(int i=1;i<t;i++){assert(C<=UINT64_MAX/W(n+1));C*=n+1;}
 W fact=fall(t,t);assert(D(fact)*fact<=UINT64_MAX);assert(D(n)*CAP<=UINT64_MAX);
 Packed f(N);U initial=Packed::code(START);
 #pragma omp parallel for schedule(static)
 for(W i=0;i<N;i++)f.set(i,initial);
 W mx=START;long long e=-49;int oldest=0;
 std::cout<<"# packed 18-bit mantissa, 6-bit exponent\n"<<n<<" "<<t<<" "<<N<<" "<<C<<"\n# k e minMant maxDecoded loNum loDen hiNum hiDen dot\n";
 std::cout<<0<<" "<<e<<" "<<(initial&MM)<<" "<<START<<" 0 1 0 1 "<<str(D(C)*START)<<"\n"<<std::flush;
 for(int k=1;k<=H;k++){
   int p=(oldest+t-1)%t,sh=0;while((W(n)*mx>>sh)>CAP)++sh;
   Stats bounds;if(k>=first&&(k-first)%stride==0)bounds=pass(n,t,p,sh,true,N,F,f);
   Stats z=pass(n,t,p,sh,false,N,F,f);assert(z.ws==C&&z.mn>0&&z.mx<=CAP);
   e+=sh;mx=z.mx;oldest=p;
   std::cout<<k<<" "<<e<<" "<<z.mn<<" "<<z.mx<<" "<<bounds.loN<<" "<<(bounds.loD?bounds.loD:1)<<" "<<bounds.hiN<<" "<<(bounds.hiD?bounds.hiD:1)<<" "<<str(z.dot)<<"\n"<<std::flush;
 }
}
