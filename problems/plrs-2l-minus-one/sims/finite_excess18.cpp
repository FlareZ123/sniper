#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using I=long long; using U=unsigned long long;
constexpr int MAXE=12;
struct Result {I first_negative, value, mass;};
// Compute coefficients in increasing order; each nonzero coefficient emits
// the exact signed shifted events of the sparse recurrence.
Result sweep(const std::vector<I>& v,I L=0,I stop=std::numeric_limits<I>::max()) {
    std::map<I,I> events;
    for(auto a:v) ++events[a];
    I mass=0;
    while(!events.empty()){
        auto it=events.begin();I n=it->first,x=it->second;events.erase(it);
        if(n>stop) break;
        if(x<0) return {n,x,mass};
        if(!x) continue;
        mass+=x;
        if(!L && mass>(I)v.size())throw std::runtime_error("mass bound violated");
        if(L && mass>2*(I)v.size())throw std::runtime_error("wrapped prefix mass bound violated");
        for(auto a:v){events[n+a]-=x;events[n+a+1]+=x;}
        if(L) events[n+L]+=x;
    }
    if(!L) throw std::runtime_error("unwrapped rational series unexpectedly terminates");
    return {-1,0,mass};
}
struct Stats {std::array<U,MAXE+1> nodes{};U lengths=0,passed=0,neg=0,pruned=0,forced=0,early=0;I max_f=0,max_m=0;};
// v is a sorted multiset of already-required exponents, not necessarily a prefix.
// All still-unknown exponents must be >=cursor. The smallest exponent k occurs once.
bool feasible(const std::vector<I>& v,I cursor,int rem){
    if(v.size()>1&&v[1]==v[0])return false;
    I need=0;
    for(size_t i=0;i<v.size();){
        size_t j=i+1;while(j<v.size()&&v[j]==v[i])++j;
        I cnt=j-i, prev=std::count(v.begin(),v.end(),v[i]-1);
        I missing=(cnt/2)-prev;
        if(missing>0){if(v[i]-1<cursor)return false;need+=missing;}
        i=j;
    }
    return need<=rem;
}
void rec(const std::vector<I>& v,I cursor,int e,Stats& st){
    int j=v.size(),rem=e-j;++st.nodes[j];
    if(!feasible(v,cursor,rem)){++st.pruned;return;}
    auto res=sweep(v);I F=res.first_negative,m=v.back(),k=v.front();
    st.max_f=std::max(st.max_f,F);st.max_m=std::max(st.max_m,m);
    if(!rem){
        for(I L=m+1;L<=F-k;++L){
            ++st.lengths;
            if(sweep(v,L,2*L-2).first_negative<0){++st.passed;std::cout<<"PASS e="<<e<<" L="<<L<<" V=";for(auto a:v)std::cout<<a<<",";std::cout<<std::endl;}
            else ++st.neg;
        }
        return;
    }
    if(F<cursor){++st.pruned;return;}
    // Branch 1: the smallest unknown exponent a is early enough that a
    // shifted contribution could conceivably increase coefficient F.
    for(I a=cursor;a<=F-k-1;++a){
        std::vector<I> w=v;w.insert(std::upper_bound(w.begin(),w.end(),a),a);
        ++st.early;rec(w,a,e,st);
    }
    // Branch 2: all unknown exponents are >= F-k (and >= cursor).
    // Only direct added copies at F can increase coefficient F; at F-k
    // the first interaction is negative, so at least -res.value copies
    // at F are mandatory. The final max exponent is >= F-k, so F is tested.
    I need=-res.value;
    if(need<=rem){
        std::vector<I> w=v;w.insert(std::upper_bound(w.begin(),w.end(),F),(size_t)need,F);
        ++st.forced;rec(w,std::max(cursor,F-k),e,st);
    }else ++st.pruned;
}
int main(int argc,char**argv){
    int e=argc>1?std::stoi(argv[1]):5;
    if(e<1||e>MAXE)throw std::runtime_error("invalid e");
    I K=I(e)*(e-1)-1,lo=argc>2?std::stoll(argv[2]):2,hi=argc>3?std::stoll(argv[3]):K;
    if(lo<2)throw std::runtime_error("invalid lower k");
    Stats total;
    for(I k=lo;k<=std::min(K,hi);++k){
        Stats st;rec({k},k+1,e,st);
        for(int j=1;j<=e;++j)total.nodes[j]+=st.nodes[j];
        total.lengths+=st.lengths;total.passed+=st.passed;total.neg+=st.neg;total.pruned+=st.pruned;total.forced+=st.forced;total.early+=st.early;
        total.max_f=std::max(total.max_f,st.max_f);total.max_m=std::max(total.max_m,st.max_m);
        std::cerr<<"k="<<k<<" leaves="<<st.nodes[e]<<" lengths="<<st.lengths<<" passed="<<st.passed<<" maxF="<<st.max_f<<std::endl;
    }
    std::cout<<"SUMMARY e="<<e<<" nodes=";for(int j=1;j<=e;++j)std::cout<<total.nodes[j]<<",";
    std::cout<<" lengths="<<total.lengths<<" passed="<<total.passed<<" negative="<<total.neg<<" pruned="<<total.pruned<<" forced="<<total.forced<<" early="<<total.early<<" maxF="<<total.max_f<<" maxm="<<total.max_m<<std::endl;
}
