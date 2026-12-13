// Exact critical-root terminal search. Adapted from A18 plrs_terminal_excess18.cpp.
// Same exhaustive early/forced-late branch; heap/event storage and grouped
// coefficients remove allocation overhead. Optional stronger gates below.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using I=int64_t; using U=uint64_t;
struct Result{I F,value,mass;std::vector<std::pair<I,I>> positive;};
struct Events {
    std::vector<I> val, heap;
    std::vector<uint32_t> stamp;
    uint32_t epoch=0;
    void start(I cap) {
        if(cap<0||cap>20000000)throw std::runtime_error("event capacity");
        if((I)val.size()<=cap){val.resize(cap+1);stamp.resize(cap+1);}
        if(++epoch==0){std::fill(stamp.begin(),stamp.end(),0);epoch=1;}
        heap.clear();
    }
    void add(I n,I x) {
        if(n<0||n>=(I)val.size())throw std::runtime_error("event index");
        if(stamp[n]!=epoch){stamp[n]=epoch;val[n]=x;heap.push_back(n);std::push_heap(heap.begin(),heap.end(),std::greater<I>());}
        else val[n]+=x;
    }
    std::pair<I,I> pop(){std::pop_heap(heap.begin(),heap.end(),std::greater<I>());I n=heap.back();heap.pop_back();return {n,val[n]};}
};
Events ev;
Result sweep(const std::vector<I>&v,I L=0,I stop=std::numeric_limits<I>::max()){
    I cap=L?stop+std::max(L,v.back()+1):(I(v.size())+3)*(v.back()+1);
    ev.start(cap);std::vector<std::pair<I,I>> coeff;coeff.reserve(v.size());
    for(I a:v){if(!coeff.empty()&&coeff.back().first==a)++coeff.back().second;else coeff.push_back({a,1});}
    for(auto [a,x]:coeff)ev.add(a,x);
    I mass=0;std::vector<std::pair<I,I>> pos;pos.reserve(v.size()*(L?2:1));
    while(!ev.heap.empty()){
        auto [n,x]=ev.pop();if(n>stop)break;if(x<0)return{n,x,mass,std::move(pos)};if(!x)continue;
        pos.emplace_back(n,x);mass+=x;if(mass>(L?2:1)*(I)v.size())throw std::runtime_error("mass");
        for(auto [a,y]:coeff){ev.add(n+a,-x*y);ev.add(n+a+1,x*y);}if(L)ev.add(n+L,x);
    }
    if(!L)throw std::runtime_error("unwrapped terminates");return{-1,0,mass,std::move(pos)};
}
void add(std::vector<I>&v,I a,I mult=1){v.insert(std::upper_bound(v.begin(),v.end(),a),mult,a);}
struct Stats{U absent=0,present=0,leaves=0,tests=0,passed=0,early=0,pruned=0;};
struct Search{
    I e,t,E,w,k,d,maxm,K;std::vector<I> tail;Stats st;
    Search(I e_,I t_,I k_):e(e_),t(t_),E(e+2*t),k(k_){
        for(I x=t;x;x/=2)tail.push_back(x);std::reverse(tail.begin(),tail.end());d=tail.size()-1;
        I sum=0;for(I x:tail)sum+=x;w=E-sum;maxm=E*(k+E*E)-1;K=E/(t+1);
    }
    bool feasible(const std::vector<I>&v,I cursor,I rem,I tailMin,bool inserted){
        if(v.size()>1&&v[1]==k)return false;
        I need=0,prevIndex=-2,prevMult=0;
        for(size_t i=0;i<v.size();){
            size_t j=i+1;while(j<v.size()&&v[j]==v[i])++j;
            I prev=prevIndex==v[i]-1?prevMult:0,missing=I(j-i)/2-prev;
            if(missing>0){if(v[i]-1<cursor)return false;if(inserted||v[i]-1<tailMin)need+=missing;}
            prevIndex=v[i];prevMult=j-i;i=j;
        }
        return need<=rem;
    }
    bool prefixGate(const Result& r,I cursor,I m=-1,const std::vector<I>* v=nullptr,I rem=0){
        I cutoff=m<0?cursor:std::min(cursor,m+1),mass=0;
        size_t np=0;while(np<r.positive.size()&&r.positive[np].first<cutoff){I x=r.positive[np++].second;if(x>K)return false;mass+=x;}
        if(mass>E-t)return false;
        const auto &p=r.positive;
        for(size_t i=0;i<np;++i){I val=0;for(size_t j=i;j<np;++j){I gap=p[j].first-p[i].first;val+=(1+(gap<=d?tail[d-gap]:0))*p[j].second;}if(val>E)return false;}
        auto upper=[&](I n)->I{
            if(n<k)return 0;if(n==k)return 1;if(n>=cutoff)return K;
            auto it=std::lower_bound(p.begin(),p.begin()+np,n,[](const auto& a,I b){return a.first<b;});return it!=p.begin()+np&&it->first==n?it->second:0;
        };
        if(m<0){I q=K*w;for(I j=0;j<=d;++j)q+=tail[d-j]*upper(j);return q>=t;}
        for(I a=0;a<k;++a){I q=K*rem;for(I i:*v)q+=upper(m+a-i);if(q<t)return false;}
        return true;
    }
    void fixed(const std::vector<I>&v,I cursor,I rem,I m){
        ++st.present;if(m>maxm||v.back()!=m||!feasible(v,cursor,rem,0,true)){++st.pruned;return;}
        auto res=sweep(v);I F=res.F;
        if(F<cursor||!prefixGate(res,rem?cursor:m+1,m,&v,rem)){++st.pruned;return;}
        if(!rem){++st.leaves;if(F<m+k+1)return;++st.tests;
            if(sweep(v,m+1,2*m).F<0){++st.passed;std::cout<<"PASS e="<<e<<" t="<<t<<" L="<<m+1<<" V=";for(I a:v)std::cout<<a<<",";std::cout<<std::endl;}
            else ++st.early;return;
        }
        if(cursor>m-1||F<cursor){++st.pruned;return;}
        for(I a=cursor;a<=std::min(m-1,F-k-1);++a){auto z=v;add(z,a);fixed(z,a,rem-1,m);}
        I s=std::max(cursor,F-k),need=-res.value;
        if(s<=m-1&&F<=m-1&&need<=rem){auto z=v;add(z,F,need);fixed(z,s,rem-need,m);}
    }
    void insertTail(const std::vector<I>&extra,I a,I cursor,I rem,I forceAt=-1,I forceCount=0){
        I m=a+d;if(m>maxm||(!extra.empty()&&extra.back()>=m)||forceCount>rem||(forceCount&&(forceAt>=m||forceAt<cursor)))return;
        auto z=extra;for(I j=0;j<=d;++j)add(z,a+j,tail[j]);if(forceCount)add(z,forceAt,forceCount);fixed(z,cursor,rem-forceCount,m);
    }
    void absent(const std::vector<I>&v,I cursor,I rem,I tailMin){
        ++st.absent;if(v.back()>maxm-1||tailMin+d>maxm||!feasible(v,cursor,rem,tailMin,false)){++st.pruned;return;}
        auto res=sweep(v);I F=res.F;if(F<cursor||!prefixGate(res,cursor)){++st.pruned;return;}
        for(I a=tailMin;a<=std::min(F-k-1,maxm-d);++a)insertTail(v,a,a,rem);
        if(rem)for(I a=cursor;a<=std::min(F-k-1,maxm-1);++a){auto z=v;add(z,a);absent(z,a,rem-1,std::max(tailMin,a+1));}
        I s=std::max(cursor,F-k),a0=std::max(tailMin,F-k),need=-res.value;
        for(I a=std::max(a0,F-d);a<=std::min(F,maxm-d);++a){I contributes=tail[F-a];I extraNeed=std::max<I>(0,need-contributes);insertTail(v,a,s,rem,F,extraNeed);}
        if(need<=rem&&F<=maxm-1){auto z=v;add(z,F,need);absent(z,s,rem-need,std::max(a0,F+1));}
    }
    void run(){insertTail({},k,k+1,w);if(w>=1)absent({k},k+1,w-1,k+1);}
};
void merge(Stats& a,const Stats& b){a.absent+=b.absent;a.present+=b.present;a.leaves+=b.leaves;a.tests+=b.tests;a.passed+=b.passed;a.early+=b.early;a.pruned+=b.pruned;}
int main(int argc,char**argv){
    I e=argc>1?std::stoll(argv[1]):2;if(e<2||e>11)throw std::runtime_error("e");
    I lo=argc>2?std::stoll(argv[2]):1,hi=argc>3?std::stoll(argv[3]):std::min<I>(1+2*((e+4)/2),std::max<I>((3*e-8)/2,1+2*((e+3)/2)));
    I kl=argc>4?std::stoll(argv[4]):2,kh=argc>5?std::stoll(argv[5]):std::numeric_limits<I>::max();Stats total;
    for(I t=lo;t<=std::min(hi,8*e+7);++t){I E=e+2*t,K=E/(t+1),w=e+__builtin_popcountll(t),d=0;for(I x=t;x>1;x/=2)++d;
        I kmax=std::min({E*(E-1)-1,E*(E-t)/t-1,d+w*(E-t)/t});Stats sum;
        for(I k=std::max<I>(2,kl);k<=std::min(kmax,kh);++k){I qmax=(k<=d?t/(I(1)<<k):0)+K*w;for(I j=k+1;j<=d;++j)qmax+=K*(t/(I(1)<<j));if(qmax<t)continue;
            Search s(e,t,k);s.run();merge(sum,s.st);
            std::cerr<<"K t="<<t<<" k="<<k<<" absent="<<s.st.absent<<" fixed="<<s.st.present<<" tests="<<s.st.tests<<" passed="<<s.st.passed<<std::endl;
        }
        std::cerr<<"t="<<t<<" E="<<E<<" w="<<w<<" kmax="<<kmax<<" absent="<<sum.absent<<" present="<<sum.present<<" leaves="<<sum.leaves<<" tests="<<sum.tests<<" passed="<<sum.passed<<std::endl;merge(total,sum);
    }
    std::cout<<"SUMMARY e="<<e<<" absent="<<total.absent<<" present="<<total.present<<" leaves="<<total.leaves<<" tests="<<total.tests<<" passed="<<total.passed<<" early="<<total.early<<" pruned="<<total.pruned<<std::endl;
}
