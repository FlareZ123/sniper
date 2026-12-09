// Independent C(12,4) certificate, Agent 10. C++17, GCC/Clang.
// g++ -std=c++17 -O3 c12_review_agent10.cpp -o c12_review && ./c12_review
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
#include <algorithm>
using M=__uint128_t;
using Q=std::array<int,3>;
struct Hash { size_t operator()(M a) const { uint64_t x=uint64_t(a), y=uint64_t(a>>64); x^=y+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2); x^=x>>33; x*=0xff51afd7ed558ccdULL; x^=x>>33; return x; } };
using Set=std::unordered_set<M,Hash>;
std::vector<Q> triples;
std::vector<M> conflicts;
M bit(int i){return M(1)<<i;}
int count(M x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int pop(M &x){assert(x); int i=uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));x^=bit(i);return i;}
// Six-element circuits: opposite alternating triples are incompatible.
void init(){
 for(int a=0;a<12;++a)for(int b=a+1;b<12;++b)for(int c=b+1;c<12;++c)
  if(b-a>1&&c-b>1&&12+a-c>1)triples.push_back({a,b,c});
 assert(triples.size()==112);conflicts.resize(triples.size());
 auto index=[](Q q){auto it=std::lower_bound(triples.begin(),triples.end(),q);assert(it!=triples.end()&&*it==q);return int(it-triples.begin());};
 for(int a=0;a<12;++a)for(int b=a+1;b<12;++b)for(int c=b+1;c<12;++c)
 for(int d=c+1;d<12;++d)for(int e=d+1;e<12;++e)for(int f=e+1;f<12;++f){int i=index({a,c,e}),j=index({b,d,f});conflicts[i]|=bit(j);conflicts[j]|=bit(i);}
}
M mask(std::initializer_list<Q> qs){M out=0;for(Q q:qs){auto it=std::lower_bound(triples.begin(),triples.end(),q);assert(it!=triples.end()&&*it==q);out|=bit(int(it-triples.begin()));}assert(count(out)==28);for(M s=out;s;){int i=pop(s);assert(!(conflicts[i]&out));}return out;}
// Deletion-first traversal: every flip exchanges conflicting triples
// by Williams Theorem 2.21; retain exactly the compatible replacements.
template<class F> void neighbors(M t,F visit){for(M s=t;s;){int i=pop(s);M core=t^bit(i);for(M candidates=conflicts[i];candidates;){int j=pop(candidates);if(!(conflicts[j]&core))visit(core|bit(j));}}}
struct Ball{Set seen;std::vector<M> frontier;int depth=0;Ball(M root){seen.insert(root);frontier.push_back(root);}void step(){std::vector<M> next;for(M t:frontier)neighbors(t,[&](M u){if(seen.insert(u).second)next.push_back(u);});frontier.swap(next);++depth;}};
int main(){init();M fan=0;for(int i=0;i<int(triples.size());++i)if(triples[i][0]==0)fan|=bit(i);assert(count(fan)==28);
 {Ball f(fan);f.seen.reserve(2800212);uint64_t directed=0;while(!f.frontier.empty()){for(M t:f.frontier){assert(count(t)==28);assert(f.depth==28-count(t&fan));neighbors(t,[&](M){++directed;});}std::cout<<"fan layer "<<f.depth<<" "<<f.frontier.size()<<"\n";f.step();}assert(f.seen.size()==2800212&&directed==28657944);std::cout<<"fan total "<<f.seen.size()<<" edges "<<directed/2<<"\n";}
 M a=mask({{0,2,4},{0,5,10},{0,6,10},{0,7,9},{0,7,10},{0,8,10},{1,4,11},{1,5,9},{1,5,10},{1,5,11},{1,6,8},{1,6,9},{1,6,10},{1,7,9},{1,7,10},{2,4,9},{2,4,10},{2,4,11},{2,5,9},{2,5,10},{2,5,11},{2,6,8},{2,6,9},{3,5,8},{3,5,9},{3,6,8},{3,6,9},{4,6,8}});
 M b=mask({{0,2,7},{0,2,8},{0,2,9},{0,3,6},{0,3,7},{0,3,8},{0,4,6},{0,4,7},{1,3,5},{1,3,6},{1,3,7},{1,4,6},{1,9,11},{2,8,11},{2,9,11},{3,7,11},{3,8,10},{3,8,11},{3,9,11},{4,6,11},{4,7,10},{4,7,11},{4,8,10},{4,8,11},{5,7,9},{5,7,10},{5,7,11},{5,8,10}});
 Ball x(a),y(b);while(x.depth<21)x.step();while(y.depth<20)y.step();size_t overlap=0;for(M t:y.seen)overlap+=x.seen.count(t);assert(overlap==0);std::cout<<"ball A radius 21 "<<x.seen.size()<<" ball B radius 20 "<<y.seen.size()<<" overlap "<<overlap<<"\n";y.step();for(M t:y.frontier)overlap+=x.seen.count(t);assert(overlap>0);std::cout<<"ball B radius 21 "<<y.seen.size()<<" overlap "<<overlap<<" distance 42\n";
}
