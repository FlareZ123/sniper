#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t;
using Triple=std::array<U,3>;
struct Seed {int a,b,c;};
int r,n,t; U full;
std::array<uint16_t,65536> rev16{};
std::vector<int> order;
U reflect(U a){return ((U(rev16[a&65535])<<16)|rev16[a>>16])>>(32-n);}
U negsum(U a,U b){
 if(std::popcount(a)>std::popcount(b)) std::swap(a,b);
 U rev=reflect(b), out=0;
 while(a){int i=std::countr_zero(a);a&=a-1;int k=r-i;out|=k>=0?rev<<k:rev>>(-k);}
 return out&full;
}
bool closed(Triple k,const Triple &ret){
 for(;;){Triple prev=k;
  for(int p=0;p<3;p++){
   if(k[p]==ret[p]) continue;
   if(k[(p+1)%3]==ret[(p+1)%3] && k[(p+2)%3]==ret[(p+2)%3]) return true;
   k[p]|=negsum(k[(p+1)%3],k[(p+2)%3])&ret[p];
  }
  if(k==ret)return true;
  if(k==prev)return false;
 }
}
std::vector<Seed> seeds_for(U a,U b){
 a&=a>>1;b&=b>>1;std::vector<Seed> out;
 U seen=0;
 for(int i:order)if(a>>i&1)for(int j:order)if(b>>j&1)for(int q:{1,2}){
  int k=3*r-q-i-j;
  if(k>=0 && k<n-1 && !(seen>>k&1)) {out.push_back({i,j,k});seen|=U(1)<<k;}
 }
 return out;
}
bool bootstrap(const Triple &ret,const std::vector<Seed>& pref){
 U c=ret[2]&(ret[2]>>1);bool found=false;
 for(auto s:pref)if(c>>s.c&1){found=true;if(closed({U(3)<<s.a,U(3)<<s.b,U(3)<<s.c},ret))return true;break;}
 if(!found)return false;
 U a=ret[0]&(ret[0]>>1),b=ret[1]&(ret[1]>>1);
 for(int i:order)if(a>>i&1)for(int j:order)if(b>>j&1)for(int q:{1,2}){int k=3*r-q-i-j;
  if(k>=0 && k<n-1 && (c>>k&1) && closed({U(3)<<i,U(3)<<j,U(3)<<k},ret))return true;
 }
 return false;
}
void generate(int next,int k,int sum,U mask,std::vector<U>& out,bool individual){
 if(!k){if(!individual || sum==0)out.push_back(mask);return;}
 for(int i=next;i<=n-k;i++)generate(i+1,k-1,sum+i-r,mask|(U(1)<<i),out,individual);
}
int labelsum(U h){int s=0;while(h){int i=std::countr_zero(h);h&=h-1;s+=i-r;}return s;}
void print(U h){std::cerr<<"{";while(h){int i=std::countr_zero(h);h&=h-1;std::cerr<<i-r<<(h?",":"");}std::cerr<<"}";}
int main(int argc,char**argv){
 if(argc<3){std::cerr<<"usage r t [individual|total] [start] [end]\n";return 2;}
 r=atoi(argv[1]);t=atoi(argv[2]);n=2*r+1;if(n>31 || r+1<=2*t || t<0)return 2;full=(U(1)<<n)-1;
 bool individual=argc<4||std::string(argv[3])=="individual";
 for(U x=1;x<65536;x++)rev16[x]=(rev16[x>>1]>>1)|((x&1)<<15);
 for(int i=0;i<n-1;i++)order.push_back(i);
 std::sort(order.begin(),order.end(),[](int a,int b){int x=std::abs(2*a+1-2*r),y=std::abs(2*b+1-2*r);return x==y?a<b:x<y;});
 std::vector<U> h;
 if(individual)for(int k=0;k<=t;k++)generate(0,k,0,0,h,true);
 else generate(0,t,0,0,h,false);
 std::sort(h.begin(),h.end());int m=h.size();std::vector<U> refl(m),ret(m);std::vector<int> sums(m);
 for(int i=0;i<m;i++){refl[i]=reflect(h[i]);ret[i]=full^h[i];sums[i]=labelsum(h[i]);}
 std::vector<std::vector<int>> bysum(2*t*r+1);
 for(int i=0;i<m;i++)bysum[sums[i]+t*r].push_back(i);
 int start=argc>4?atoi(argv[4]):0,end=argc>5?std::min(m,atoi(argv[5])):m;
 uint64_t checked=0,bad=0; auto begin=std::chrono::steady_clock::now();
 for(int i=start;i<end;i++){
  if(refl[i]<h[i])continue;
  for(int j=i;j<m;j++){
   if(refl[j]<h[i])continue;
   int target=-sums[i]-sums[j];if(std::abs(target)>t*r)continue;
   const auto& group=bysum[target+t*r];auto it=std::lower_bound(group.begin(),group.end(),j);
   if(it==group.end())continue;
   auto pref=seeds_for(ret[i],ret[j]);
   for(;it!=group.end();++it){int k=*it;if(refl[k]<h[i])continue;
    if(refl[i]==h[i]||refl[j]==h[i]||refl[k]==h[i]){Triple rh={refl[i],refl[j],refl[k]};std::sort(rh.begin(),rh.end());if(rh<Triple{h[i],h[j],h[k]})continue;}
    checked++;
    if(!bootstrap({ret[i],ret[j],ret[k]},pref)){bad++;std::cerr<<"FAIL ";print(h[i]);print(h[j]);print(h[k]);std::cerr<<"\n";if(bad>=1000)return 1;}
   }
  }
  if(i%100==0)std::cerr<<"i="<<i<<" checked="<<checked<<" bad="<<bad<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 std::cout<<"r="<<r<<" t="<<t<<" mode="<<(individual?"individual":"total")<<" masks="<<m<<" range="<<start<<":"<<end<<" checked="<<checked<<" bootstrap_failures="<<bad<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 return bad?1:0;
}
