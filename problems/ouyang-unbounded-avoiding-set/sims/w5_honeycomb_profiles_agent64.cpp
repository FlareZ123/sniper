// Exact connected-translation-class census for the rank-two simplex.
// Extends A28's size-seven check, in particular looking for positive
// sets whose every left point has exactly one private right.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using P=std::pair<int,int>;
const std::array<P,3> labels={P{0,0},P{1,0},P{0,1}};
const std::array<P,6> adj={P{1,0},P{-1,0},P{0,1},P{0,-1},P{1,-1},P{-1,1}};
P plus(P a,P b){return {a.first+b.first,a.second+b.second};}
P minus(P a,P b){return {a.first-b.first,a.second-b.second};}
std::string normalize(std::vector<P> u){
    std::sort(u.begin(),u.end());
    const P origin=u.front();
    std::string s; s.reserve(2*u.size());
    for(P p:u){
        p=minus(p,origin);
        assert(p.first>=0 && p.first<32 && p.second>=-31 && p.second<32);
        s.push_back(char(p.first+32)); s.push_back(char(p.second+32));
    }
    return s;
}
std::vector<P> decode(const std::string& s){
    std::vector<P> u; u.reserve(s.size()/2);
    for(size_t i=0;i<s.size();i+=2)
        u.emplace_back(int((unsigned char)s[i])-32,int((unsigned char)s[i+1])-32);
    return u;
}
struct Profile {int score,priv,e2,e3; bool exactlyOne;};
Profile profile(const std::vector<P>& u){
    std::map<P,int> d;
    for(P p:u) for(P s:labels) ++d[minus(p,s)];
    int priv=0,e2=0,e3=0; bool one=true;
    for(const auto& kv:d){e2+=kv.second==2;e3+=kv.second==3;}
    for(P p:u){
        int count=0; for(P s:labels) count+=d.at(minus(p,s))==1;
        priv+=count>0; one&=count==1;
    }
    return {int(u.size())+priv-int(d.size()),priv,e2,e3,one};
}
void dump(const std::vector<P>& u){
    for(auto p:u)std::cout<<" ("<<p.first<<","<<p.second<<")";
}
int main(int argc,char**argv){
    int maxn=argc==2?std::stoi(argv[1]):11;
    assert(maxn>=7 && maxn<=12);
    const uint64_t expected[7]={1,3,11,44,186,814,3652};
    std::unordered_set<std::string> cur{normalize({{0,0}})};
    int first=0;
    for(int n=1;n<=maxn;++n){
        uint64_t positive=0,allprivate=0,degree3two=0;
        std::string witness; Profile wp{};
        for(const auto& s:cur){
            auto u=decode(s); auto p=profile(u);
            if(p.score>0){
                ++positive;
                if(p.e3==2 && p.exactlyOne) ++degree3two;
                if(p.exactlyOne){++allprivate;if(witness.empty()||s<witness){witness=s;wp=p;}}
            }
        }
        if(n<=7){
            assert(cur.size()==expected[n-1]);
            assert(positive==uint64_t(n==7));
            assert(allprivate==0);
        }
        std::cout<<"n="<<n<<" classes="<<cur.size()<<" positive="<<positive
                 <<" all_private_positive="<<allprivate
                 <<" all_private_positive_e3_2="<<degree3two<<std::endl;
        if(allprivate && first==0){
            first=n;
            std::cout<<"FIRST_ALL_PRIVATE_POSITIVE n="<<n<<" score="<<wp.score
                     <<" e2="<<wp.e2<<" e3="<<wp.e3;
            dump(decode(witness));std::cout<<std::endl;
        }
        if(n==maxn || first)break;
        std::unordered_set<std::string> next;
        next.reserve(cur.size()*6);
        for(const auto& s:cur){
            auto u=decode(s);
            std::set<P> boundary;
            for(P p:u)for(P e:adj){
                P q=plus(p,e);
                if(!std::binary_search(u.begin(),u.end(),q))boundary.insert(q);
            }
            for(P q:boundary){
                u.push_back(q);
                next.insert(normalize(u));
                u.pop_back();
            }
        }
        cur.swap(next);
    }
    if(!first)std::cout<<"NO_ALL_PRIVATE_POSITIVE_THROUGH "<<maxn<<std::endl;
    std::cout<<"PASS exhaustive translation-class profile census"<<std::endl;
}
