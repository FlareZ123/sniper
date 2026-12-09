// Exact Q7 parity-pair enumeration. Compile with assertions enabled.
// g++ -O3 -std=c++17 q7-exact-agent14.cpp -o /tmp/q7
// /tmp/q7 11 12 5 1 ; /tmp/q7 11 12 5 3
// /tmp/q7 10 13 7 1 ; /tmp/q7 10 13 7 3
// /tmp/q7 12 12 0 1   (constructs the 24-word witness)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <vector>
using U=uint64_t;
U N[64];long long bn=0,leaves=0,an=0;
int pc(U x){return __builtin_popcountll(x);}
int bit(U x){return __builtin_ctzll(x);}
U cover(U c){U b=0;for(U x=c;x;x&=x-1)b|=N[bit(x)];return b;}
bool adfs(std::vector<U> const& req,U C,U avail,int k,U &out){
 ++an;std::array<U,512> rem{};int nr=0,best=65;U split=0;
 for(U r:req){if(r&C)continue;U s=r&avail;int p=pc(s);if(!p)return false;if(p<best){best=p;split=s;}rem[nr++]=s;}
 if(!nr){out=C;return true;}if(!k)return false;
 std::sort(rem.begin(),rem.begin()+nr,[](U a,U b){return pc(a)<pc(b);});
 U used=0;int lb=0;
 for(int i=0;i<nr;i++)if(!(used&rem[i])){used|=rem[i];if(++lb>k)return false;}
 int cov[64]={},mx=0;
 for(int i=0;i<nr;i++)for(U x=rem[i];x;x&=x-1)mx=std::max(mx,++cov[bit(x)]);
 if(nr>k*mx)return false;
 while(split){
   int j=-1;
   for(U x=split;x;x&=x-1){int z=bit(x);if(j<0||cov[z]>cov[j])j=z;}
   U b=1ULL<<j;split^=b;avail^=b;
   if(adfs(req,C|b,avail,k-1,out))return true;
 }
 return false;
}
int targetA,fixedPair;bool independentB;
bool check(U B){
 ++leaves;U H=~cover(B);int h=pc(H);if(h>targetA)return false;
 // Translation by the second fixed word preserves the normalized pair.
 U translated=0;for(U y=B;y;y&=y-1)translated|=1ULL<<(bit(y)^fixedPair);
 if(translated<B)return false;
 std::vector<U> req;req.reserve(512);
 // q vertices outside B must be dominated by A.
 for(int q=0;q<64;q++)if(!(B&(1ULL<<q)))req.push_back(N[q]);
 // Each edge not already separated by B must be separated by A.
 for(int p=0;p<64;p++){
   U b=B&N[p];if(pc(b)>1)continue;
   U qs=b?b:N[p];
   for(U x=qs;x;x&=x-1)req.push_back(N[bit(x)]&~(1ULL<<p));
 }
 U A=0;
 if(adfs(req,H,~H,targetA-h,A)){
   for(int p=0;p<64;p++){
     assert((A&(1ULL<<p))||(B&N[p]));
     for(U x=N[p];x;x&=x-1){
       int q=bit(x);
       assert(((B&N[p])&~(1ULL<<q))||((A&N[q])&~(1ULL<<p)));
     }
   }
   for(int q=0;q<64;q++)assert((B&(1ULL<<q))||(A&N[q]));
   printf("FOUND A=%016llx B=%016llx counts=%d,%d\n",(unsigned long long)A,(unsigned long long)B,pc(A),pc(B));
   return true;
 }
 return false;
}
bool choose(U B,U avail,int k){
 if(!k)return check(B);
 while(pc(avail)>=k){
   U x=avail&-avail;avail^=x;
   if(choose(B|x,independentB?avail&~N[bit(x)]:avail,k-1))return true;
 }
 return false;
}
bool bdfs(U B,U unc,U avail,int k,int h){
 ++bn;int m=pc(unc);
 if(!k)return m<=h&&check(B);
 if(pc(avail)<k)return false;
 if(m<=h)return choose(B,avail,k);
 U r=0;int best=65;
 for(U x=unc;x;x&=x-1){
   int j=bit(x);U s=N[j]&avail;int p=pc(s);
   if(!p){if(!h)return false;return bdfs(B,unc^(1ULL<<j),avail,k,h-1);}
   if(p<best){best=p;r=1ULL<<j;}
 }
 int cnt[8]={};for(U x=avail;x;x&=x-1)cnt[pc(N[bit(x)]&unc)]++;
 int sum=0,budget=k;
 for(int i=7;i>0;i--){int t=std::min(budget,cnt[i]);sum+=t*i;budget-=t;}
 if(sum+h<m)return false;
 U split=N[bit(r)]&avail;
 while(split){
   int j=-1;
   for(U x=split;x;x&=x-1){int z=bit(x);if(j<0||pc(N[z]&unc)>pc(N[j]&unc))j=z;}
   U b=1ULL<<j;split^=b;avail^=b;
   if(bdfs(B|b,unc&~N[j],independentB?avail&~N[j]:avail,k-1,h))return true;
 }
 return h&&bdfs(B,unc^r,avail,k,h-1);
}
int main(int argc,char**argv){
 assert(argc==5);
 for(int j=0;j<64;j++){N[j]=1ULL<<j;for(int i=0;i<6;i++)N[j]|=1ULL<<(j^(1<<i));}
 int b=atoi(argv[1]);targetA=atoi(argv[2]);int h=atoi(argv[3]);fixedPair=atoi(argv[4]);
 assert(fixedPair==1||fixedPair==3);
 independentB=fixedPair==3;
 U B=1ULL|(1ULL<<fixedPair);U avail=~B;
 if(independentB)avail&=~cover(B);
 bool ok=bdfs(B,~cover(B),avail,b-2,h);
 printf("A=%d B=%d H<=%d pair=%d: %s bn=%lld leaves=%lld an=%lld\n",targetA,b,h,fixedPair,ok?"YES":"NO",bn,leaves,an);
}
