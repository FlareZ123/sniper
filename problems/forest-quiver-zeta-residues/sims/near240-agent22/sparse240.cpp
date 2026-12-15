#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <algorithm>
using U=uint64_t;
U mod;int A;std::vector<U> targets,logs;std::vector<int> ss;
struct Half{U k;uint32_t code;};
std::vector<Half> H;
U add(U a,U b){U s=a+b;return s>=mod?s-mod:s;}
U sub(U a,U b){return a>=b?a-b:mod-(b-a);}
void generate(int next,int rem,U key,uint32_t code){
 if(!rem){H.push_back({key,code});return;}
 for(int i=next;i+(rem-1)<(int)ss.size();++i)generate(i+1,rem-1,add(key,logs[ss[i]]),(code<<8)|ss[i]);
}
std::vector<int> unpack(uint32_t x){std::vector<int>s;while(x){s.push_back(x&255);x>>=8;}std::reverse(s.begin(),s.end());return s;}
int main(){
 int T;std::cin>>mod>>T>>A;assert(mod==4266187969066276661ULL&&A==240);targets.resize(T);logs.resize(A);
 for(U&t:targets)std::cin>>t;
 for(int s=1;s<A;++s){std::cin>>logs[s];assert(logs[s]<mod);if(s%11)ss.push_back(s);else assert(!logs[s]);}
 assert(std::cin&&ss.size()==218);
 for(int k=0;k<=3;++k)generate(0,k,0,0);
 size_t expected=1+218+218*217/2+218*217*216/6;assert(H.size()==expected);
 std::unordered_multimap<U,uint32_t> tab;tab.max_load_factor(0.7);tab.reserve(H.size());for(auto h:H)tab.emplace(h.k,h.code);
 uint64_t raw=0,hits=0;
 for(U t:targets){for(auto b:H){auto r=tab.equal_range(sub(t,b.k));for(auto p=r.first;p!=r.second;++p){++raw;auto left=unpack(p->second),right=unpack(b.code);if(!right.empty()&&(left.size()!=3||left.back()>=right.front()))continue; ++hits;std::cout<<t;for(int s:left)std::cout<<' '<<s;for(int s:right)std::cout<<' '<<s;std::cout<<'\n';}}}
 std::cerr<<"halves="<<H.size()<<" targets="<<targets.size()<<" queries="<<H.size()*targets.size()<<" raw="<<raw<<" canonical hits="<<hits<<'\n';
}
