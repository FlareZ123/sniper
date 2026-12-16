#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
using namespace std;
using u64=uint64_t;using u32=uint32_t;
struct Row {u32 remaining,xors;};
u32 prefixxor(int64_t n){if(n<0)return 0;switch(n%4){case 0:return n;case 1:return 1;case 2:return n+1;default:return 0;}}
int main(int argc,char**argv){
 u32 p=argc>1?stoul(argv[1]):65537;assert(p%2 && p<=65537);u64 N=u64(p)*p;
 vector<u32> c(p),s(p);vector<Row> rows(p);
 for(u64 x=0;x<p;++x){c[x]=(x*x+1)%p;s[x]=(c[x]+(c[x]&1)*p)/2;
  int64_t k=c[x];rows[x]={(p-1)/2,prefixxor((k-1)/2-(k==0))^prefixxor((k+p-1)/2)^prefixxor(k)};
 }
 // S pairs in row x: y from [0,floor((c-1)/2)] or [c+1,floor((c+p-1)/2)].
 // For c=0 the first interval is empty (C++ truncates -1/2 toward zero).
 auto subS=[&](u32 x,u32 y){u32 z=c[x]+p-y;if(z>=p)z-=p;return z;};
 auto removeS=[&](u32 x,u32 y,u32 z){assert(y!=z&&rows[x].remaining);--rows[x].remaining;rows[x].xors^=min(y,z);};
 vector<uint8_t> er(p),es(p);map<u64,u64> hist;u64 total=0,best=0,num=0;u32 ma=0,mb=0;
 auto walk=[&](u32 x,u32 y,bool fixedR){
  const u32 a=x,b=y;bool moveR=!fixedR;u64 len=1;
  if(fixedR){assert(!er[x] && x==y);er[x]=1;}else{assert(!es[x] && y==s[x]);es[x]=1;}
  for(;;){
   if(moveR){if(x==y){assert(!er[x]);er[x]=1;break;}swap(x,y);}
   else{if(y==s[x]){assert(!es[x]);es[x]=1;break;}u32 z=subS(x,y);removeS(x,y,z);y=z;}
   ++len;moveR=!moveR;assert(len<=N);
  }
  ++hist[len];total+=len;++num;
  if(len>best){best=len;ma=a;mb=b;cerr<<"new max "<<len<<" representative "<<a<<","<<b<<" endpoint "<<x<<","<<y<<"\n";}
 };
 for(u32 x=0;x<p;++x)if(!er[x])walk(x,x,true);
 for(u32 x=0;x<p;++x)if(!es[x])walk(x,s[x],false);
 for(u32 x=0;x<p;++x)assert(er[x]&&es[x]);assert(num==p);
 u64 left=0;for(auto r:rows)left+=r.remaining;assert(2*left==N-total);
 cerr<<"symmetric cycles "<<num<<" covered "<<total<<" remainder "<<2*left<<" max "<<best<<" multiplicity "<<hist[best]<<"\n";
 set<u64> residual;bool changed=true;
 while(changed){changed=false;
  for(u32 a=0;a<p;++a)if(rows[a].remaining==1){
   u32 b=rows[a].xors;assert(b<p);u32 x=a,y=b;u64 len=0;
   do{assert(x!=y && y!=s[x]);u32 z=subS(x,y);assert(z!=x);
      assert(residual.insert(u64(x)*p+y).second);assert(residual.insert(u64(x)*p+z).second);
      removeS(x,y,z);y=x;x=z;++len;assert(len<=left);
   }while(x!=a||y!=b);
   cerr<<"residual component two cycles of "<<len<<" reps "<<a<<","<<b<<" and "<<a<<","<<subS(a,b)<<"\n";
   hist[len]+=2;num+=2;total+=2*len;changed=true;
   if(len>best){best=len;ma=a;mb=b;}
  }
 }
 assert(total==N);assert(residual.size()==2*left);for(auto r:rows)assert(r.remaining==0 && r.xors==0);
 u64 cnt=0,sum=0;for(auto [l,m]:hist){cout<<l<<":"<<m<<"\n";cnt+=m;sum+=l*m;}assert(sum==N && cnt==num);
 cerr<<"COMPLETE cycles "<<num<<" covered "<<total<<" max "<<best<<" multiplicity "<<hist[best]<<" representative "<<ma<<","<<mb<<"\n";
}
