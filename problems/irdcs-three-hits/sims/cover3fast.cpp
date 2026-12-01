#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=__uint128_t;
using W=uint64_t;
constexpr int MAXW=33;
using B=std::array<W,MAXW>;
struct R{U bits; int m,a,len; B conflict{};};
int n,p,words; U all; std::vector<R> rows; std::vector<B> by; std::vector<std::vector<B>> lengthmask; W nodes=0; std::vector<int> chosen; std::chrono::steady_clock::time_point deadline; bool timeout=false;
int bit(U x){W l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(W(x>>64));}
int pop(U x){return __builtin_popcountll(W(x))+__builtin_popcountll(W(x>>64));}
void set(B& b,int i){b[i/64]|=W(1)<<(i%64);}
bool overlaps(const B&a,const B&b){for(int w=0;w<words;++w)if(a[w]&b[w])return true;return false;}
B exclude(const B&a,const B&b){B out{};for(int w=0;w<words;++w)out[w]=a[w]&~b[w];return out;}
bool dfs(U free,const B &avail){
 if(!free)return true;
 if((++nodes&4095)==0 && std::chrono::steady_clock::now()>deadline){timeout=true;return false;}
 int best=INT32_MAX, which=-1;
 for(U x=free;x;x&=x-1){int i=bit(x),count=0;for(int w=0;w<words;++w){count+=__builtin_popcountll(by[i][w]&avail[w]);if(count>=best)break;}
   if(!count)return false;if(count<best){best=count;which=i;if(best==1)break;}}
 if(best>1){
 int cap=0;for(int m=p+1;m<=(n-1)/2;++m){auto &v=lengthmask[m]; for(int k=v.size()-1;k>=3;--k)if(overlaps(v[k],avail)){cap+=k;break;}}
 if(cap<pop(free))return false;
 }
 for(int w=0;w<words;++w)for(W a=by[which][w]&avail[w];a;a&=a-1){int j=w*64+__builtin_ctzll(a);auto&r=rows[j];chosen.push_back(j);if(dfs(free^r.bits,exclude(avail,r.conflict)))return true;chosen.pop_back();if(timeout)return false;}
 return false;
}
int main(int argc,char**argv){if(argc!=5)return 2;n=atoi(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]),seconds=atoi(argv[4]);if(n<4||n>127||lo<2||hi>(n-1)/2||hi<lo||seconds<0)return 2;all=(U(1)<<n)-1;
 for(p=hi;p>=lo;--p){rows.clear();by.assign(n,{});lengthmask.assign((n-1)/2+1,{});nodes=0;timeout=false;deadline=std::chrono::steady_clock::now()+std::chrono::seconds(seconds?seconds:10000000);
   for(int m=p;m<=(n-1)/2;++m){lengthmask[m].resize((n+m-1)/m+1);for(int a=0;a<m;++a){U bits=0;for(int i=a;i<n;i+=m)bits|=U(1)<<i;int len=pop(bits);if(len<3)continue;int j=rows.size();if(j>=64*MAXW)return 3;rows.push_back({bits,m,a,len,{}});if(m>p){set(lengthmask[m][len],j);for(U x=bits;x;x&=x-1)set(by[bit(x)],j);}}}
   words=(rows.size()+63)/64;B root{};for(int i=0;i<(int)rows.size();++i){if(rows[i].m>p)set(root,i);for(int j=0;j<(int)rows.size();++j)if(rows[i].m==rows[j].m||(rows[i].bits&rows[j].bits))set(rows[i].conflict,j);}
   bool sat=false;int reps=0;for(int j=0;j<(int)rows.size()&&rows[j].m==p;++j){auto&r=rows[j];int reflected=(n-1-r.a)%p;if(r.a>reflected)continue;++reps;chosen={j};if(dfs(all^r.bits,exclude(root,r.conflict))){sat=true;break;}if(timeout)break;}
   std::cout<<n<<" min="<<p<<" "<<(sat?"SAT":timeout?"TIMEOUT":"UNSAT")<<" nodes="<<nodes<<" reps="<<reps<<std::endl;if(sat){for(int j:chosen)std::cout<<rows[j].m<<":"<<rows[j].a+1<<" ";std::cout<<std::endl;return 0;}
 }
}
