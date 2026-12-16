#include "rare_pivot_maximal_antichain.hpp"
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using P=std::vector<std::uint32_t>;using M=std::uint64_t;
M mask(const P&p){M m=0;for(auto x:p)if(x)m|=M(1)<<(x-1);return m;}
bool sub(M a,M b){return(a&~b)==0;}
bool refInsert(std::set<M>&f,M p){for(auto q:f)if(sub(p,q))return false;for(auto i=f.begin();i!=f.end();)if(sub(*i,p))i=f.erase(i);else ++i;f.insert(p);return true;}
std::set<M> actual(const std::vector<P>&ps){std::set<M>r;for(auto&p:ps)r.insert(mask(p));return r;}
int main(){std::mt19937_64 g(20261212);sniper_math::RarePivotMaximalAntichain x(64);std::set<M>r;
for(int k=0;k<5000;++k){P p{0};int n=1+int(g()%9);for(int j=0;j<n;++j)p.push_back(1+std::uint32_t(g()%63));std::sort(p.begin(),p.end());p.erase(std::unique(p.begin(),p.end()),p.end());bool e=refInsert(r,mask(p));assert(x.insert(p)==e);assert(actual(x.liveProfiles())==r);}
sniper_math::RarePivotMaximalAntichain e(16);assert(e.insert({0,2,5}));assert(e.insert({0,3}));assert(!e.insert({0,2}));assert(e.insert({0,2,5,7}));assert(e.liveProfiles()==(std::vector<P>{{0,2,5,7},{0,3}}));assert(!e.insert({0}));
sniper_math::RarePivotMaximalAntichain z(16);assert(z.insert({0}));assert(z.insert({0,2}));assert(!z.insert({0}));assert(z.liveProfiles()==(std::vector<P>{{0,2}}));std::cout<<"PASS: 5,000 seeded maximal-antichain differential insertions and edge cases\n";}
