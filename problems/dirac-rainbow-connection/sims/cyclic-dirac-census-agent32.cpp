#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using U=uint64_t;
U rev(U x){x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x>>4)&0x0F0F0F0F0F0F0F0FULL);return __builtin_bswap64(x);}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Test {
 int n,m; U all,classes; uint64_t tests=0,fallback=0,checks=0;
 Test(int N):n(N),m(N/2),all(N==64?~0ULL:(1ULL<<N)-1),classes((1ULL<<m)-1){}
 U expand(U s)const{return (s<<1)|(rev(s)>>(64-n));}
 int degree(U s)const{return __builtin_popcountll(expand(s));}
 U rot(U x,int i)const{return ((x<<i)|(x>>(n-i)))&all;}
 bool works(U S,U B,U R){++checks;U a=expand(R),b=S^a;if(__builtin_popcountll(a)>__builtin_popcountll(b))std::swap(a,b);while(a){int i=__builtin_ctzll(a);B&=~rot(b,i);if(!B)return true;a&=a-1;}return !B;}
 bool good(U s){++tests;U S=expand(s),B=all&~(S|1ULL);if(!B)return true;U x=mix(s^U(n)*0x9e3779b97f4a7c15ULL);for(int i=0;i<16;++i){U red=s&x;if(works(S,B,red))return true;x=mix(x+0x9e3779b97f4a7c15ULL);}++fallback;U fixed=s&(-s),rest=s^fixed;for(U u=rest;;u=(u-1)&rest){if(works(S,B,u|fixed))return true;if(!u)break;}return false;}
 void list(U mask)const{std::cout<<"[";bool first=true;for(int i=1;i<=m;++i)if((mask>>(i-1))&1){if(!first)std::cout<<",";std::cout<<i;first=false;}std::cout<<"]";}
 template<class F> void choose(int len,int k,F f){if(k<0||k>len)return;if(!k){f(0);return;}U x=(1ULL<<k)-1,lim=1ULL<<len;while(x<lim){f(x);U a=x&(-x),b=x+a;x=(((x^b)>>2)/a)|b;}}
 void run(){int lim=(n+1)/2;std::set<U> bad;int pairclasses=(n-1)/2;for(int invol=0;invol<=int(n%2==0);++invol){int k=(lim-invol+1)/2;int d=2*k+invol;if(invol && d-1>=lim)continue;U self=invol?(1ULL<<(m-1)):0;choose(pairclasses,k,[&](U s){s|=self;if(!good(s))bad.insert(s);});}
 std::cout<<"n="<<n<<" minimal_tests="<<tests<<" minimal_bad="<<bad.size()<<" fallback="<<fallback<<" checks="<<checks<<"\n";
 std::unordered_set<U> seen(bad.begin(),bad.end());std::vector<U> queue(bad.begin(),bad.end());int maxbad=-1;std::vector<U> maxsets;for(size_t i=0;i<queue.size();++i){U s=queue[i];int d=degree(s);if(d>maxbad){maxbad=d;maxsets.clear();}if(d==maxbad)maxsets.push_back(s);U absent=classes^s;while(absent){U bit=absent&-absent;absent^=bit;U t=s|bit;if(seen.insert(t).second&&!good(t))queue.push_back(t);}}
 std::cout<<"n="<<n<<" total_tests="<<tests<<" bad_upward="<<queue.size()<<" max_bad_degree="<<maxbad<<" fallback="<<fallback<<" checks="<<checks<<" maximal_count="<<maxsets.size();if(maxbad>=0){std::cout<<" example=";list(maxsets.front());}std::cout<<"\n"<<std::flush;
 }
};
int main(int argc,char**argv){int a=argc>1?std::atoi(argv[1]):3,b=argc>2?std::atoi(argv[2]):a,step=argc>3?std::atoi(argv[3]):1;assert(2<=a&&b<=64&&step>0);for(int n=a;n<=b;n+=step){Test t(n);t.run();}}
