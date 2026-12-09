#define main sparse_witness_main
#include "period_prime_half_agent48.cpp"
#undef main
#include <string>

struct Pair {uint32_t a,b;};
struct Bound {U cover,pairs;};
U pred(int r){U c=1,sum=1;for(int j=1;j<=r/2;++j){c=c*(r-j+1)/j;sum+=c;}return sum;}
Bound cover(const V&p,int K){
 assert(p.size()%2==0&&p.size()<64&&K>=6&&K<=31&&K<=(int)p.size());
 int r=p.size(),m=r/2,f=mod(r),q=3;for(int i=K;i<r;++i)q*=3;U all=(1ULL<<r)-1;uint32_t low=uint32_t((1ULL<<K)-1);std::vector<U> p1(r),p2(r);for(int i=0;i<r;++i)for(int j=0;j<r;++j){int a=p[(i+j)%r];if(a==1)p1[i]|=1ULL<<j;if(a==2)p2[i]|=1ULL<<j;}
 std::vector<std::vector<Pair>> bins(q);std::vector<U> up(1ULL<<(K-6));U pairs=0;
 auto enumerate=[&](int off,bool first){U d1=0,d2=0,g=0;int sum=0;for(U t=0;t<(1ULL<<m);++t){if(t){int i=__builtin_ctzll(t);U bit=1ULL<<i,a=p1[off+i],b=p2[off+i];if(g&bit){std::swap(a,b);--sum;}else ++sum;g^=bit;U c=all^(a|b),d0=all^(d1|d2);U x=(d0&a)|(d1&c)|(d2&b),y=(d0&b)|(d1&a)|(d2&c);d1=x;d2=y;}
   int key=first?mod(sum):mod(f-sum);U a=d1>>K,b=d2>>K;for(int j=K;j<r;++j){key=3*key+(first?((a&1)?1:(b&1)?2:0):((a&1)?2:(b&1)?1:0));a>>=1;b>>=1;}
   uint32_t x=uint32_t(d1)&low,y=uint32_t(d2)&low;if(first){bins[key].push_back({x,y});}else{uint32_t zero=~(x|y);for(auto z:bins[key]){uint32_t mask=low&~((zero&~(z.a|z.b))|(x&z.b)|(y&z.a));assert(mask);up[mask>>6]|=1ULL<<(mask&63);}pairs+=bins[key].size();}
 }};enumerate(0,true);enumerate(m,false);
 const U masks[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
 for(int i=0;i<6;++i)for(auto &x:up)x|=(x&masks[i])<<(1<<i);
 for(int i=6;i<K;++i){U s=1ULL<<(i-6);for(U b=0;b<up.size();b+=2*s)for(U j=0;j<s;++j)up[b+s+j]|=up[b+j];}
 U count=0;for(U x:up)count+=__builtin_popcountll(x);return {count,pairs};
}
// Exact full representative census; optional disjoint [start,stop) shards.
void count_test(int m,int start,int stop){
 assert(m==17||m==19);
 int K=m==17?27:29;
 Field F(m);auto g=F.primitive();U s=1;for(int i=0;i<(m-1)/2;++i)s*=3;
 U fiber=s+1;assert(fiber%m==0);int L=fiber/m;
 assert(0<=start&&start<stop&&stop<=L);
 auto u=F.power(g,(s-1)/2+(s-1)*U(start)),step=F.power(g,s-1);
 U threshold=(1ULL<<(2*m))-pred(2*m),worst=1ULL<<(2*m);
 U target=m==17?8765351168ULL:125133467648ULL;
 for(int k=start;k<stop;++k){
   for(int ell:{0,2}){
     auto p=F.periods(u,ell);auto c=cover(p,K);U bound=c.cover<<(2*m-K);
     assert(bound>=target&&bound>threshold);
     worst=std::min(worst,bound);
     std::cout<<"m="<<m<<" K="<<K<<" k="<<k<<" ell="<<ell<<" pairs="<<c.pairs<<" cover="<<c.cover<<" lift="<<bound<<" threshold="<<threshold<<" pass=1\n";
   }
   u=F.mul(u,step);
 }
 if(start==0&&stop==L)assert(worst==target);
 std::cout<<"SUMMARY "<<m<<" "<<K<<" "<<start<<" "<<stop<<" worst="<<worst<<" fails=0\n";
}
int main(int argc,char**argv){
 if(argc==1){count_test(17,0,386);count_test(19,0,1036);}
 else {assert(argc==4);count_test(std::stoi(argv[1]),std::stoi(argv[2]),std::stoi(argv[3]));}
}
