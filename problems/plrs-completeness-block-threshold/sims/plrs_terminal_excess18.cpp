#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using I=long long;using U=unsigned long long;
struct Result{I F,value,mass;std::vector<std::pair<I,I>> positive;};
Result sweep(const std::vector<I>&v,I L=0,I stop=std::numeric_limits<I>::max()){
    std::map<I,I> events;for(I a:v)++events[a];I mass=0;std::vector<std::pair<I,I>> pos;
    while(!events.empty()){
        auto it=events.begin();I n=it->first,x=it->second;events.erase(it);
        if(n>stop)break;if(x<0)return{n,x,mass,std::move(pos)};if(!x)continue;
        pos.emplace_back(n,x);mass+=x;if(mass>(L?2:1)*(I)v.size())throw std::runtime_error("mass");
        for(I a:v){events[n+a]-=x;events[n+a+1]+=x;}if(L)events[n+L]+=x;
    }
    if(!L)throw std::runtime_error("unwrapped terminates");return{-1,0,mass,std::move(pos)};
}
void add(std::vector<I>&v,I a,I mult=1){v.insert(std::upper_bound(v.begin(),v.end(),a),mult,a);}
struct Stats{U absent=0,present=0,leaves=0,tests=0,passed=0,early=0,pruned=0;};
struct Search{
    I e,t,E,w,k,d,maxm,K;std::vector<I> tail;Stats st;
    Search(I e_,I t_,I k_):e(e_),t(t_),E(e+2*t),k(k_){
        for(I x=t;x;x/=2)tail.push_back(x);std::reverse(tail.begin(),tail.end());d=tail.size()-1;
        I sum=0;for(I x:tail)sum+=x;w=E-sum;
        maxm=E*(k+E*E)-1;K=E/(t+1);
    }
    // Known v includes tail iff inserted. Unknown extra entries >=cursor;
    // if tail is absent its start >=tailMin. Only an inserted tail fixes m.
    bool feasible(const std::vector<I>&v,I cursor,I rem,I tailMin,bool inserted){
        if(v.size()>1&&v[1]==k)return false;
        I need=0;
        for(size_t i=0;i<v.size();){
            size_t j=i+1;while(j<v.size()&&v[j]==v[i])++j;
            I prev=std::count(v.begin(),v.end(),v[i]-1),missing=I(j-i)/2-prev;
            if(missing>0){
                if(v[i]-1<cursor)return false;
                if(inserted||v[i]-1<tailMin)need+=missing;
            }
            i=j;
        }
        return need<=rem;
    }
    // Every fixed initial coefficient satisfies r_m*b_j <= E. For each
    // j the last-m window includes the mandatory reversed terminal tail.
    bool prefixGate(const Result& r,I cursor,I m=-1,const std::vector<I>* v=nullptr,I rem=0){
        I cutoff=m<0?cursor:std::min(cursor,m+1);
        std::vector<std::pair<I,I>> p;
        I mass=0;
        for(auto [n,x]:r.positive){
            if(n>=cutoff)break;
            if(x>K)return false;
            p.emplace_back(n,x);mass+=x;
        }
        if(mass>E-t)return false;
        for(size_t i=0;i<p.size();++i){
            I val=0;
            for(size_t j=i;j<p.size();++j){
                I gap=p[j].first-p[i].first;
                val+=(1+(gap<=d?tail[d-gap]:0))*p[j].second;
            }
            if(val>E)return false;
        }
        auto upper=[&](I n)->I{
            if(n<k)return 0;
            if(n==k)return 1;
            if(n>=cutoff)return K;
            for(auto [j,x]:p){if(j==n)return x;if(j>n)break;}
            return 0;
        };
        if(m<0){
            I q=K*w;for(I j=0;j<=d;++j)q+=tail[d-j]*upper(j);
            return q>=t;
        }
        // At n=m+a, 0<=a<=k, VU uses only indices <=m. It is at
        // least t throughout. Unknown copies each contribute at most K.
        for(I a=0;a<k;++a){
            I q=K*rem;
            for(I i:*v)q+=upper(m+a-i);
            if(q<t)return false;
        }
        return true;
    }
    void fixed(const std::vector<I>&v,I cursor,I rem,I m){
        ++st.present;
        if(m>maxm||v.back()!=m||!feasible(v,cursor,rem,0,true)){++st.pruned;return;}
        auto res=sweep(v);I F=res.F;
        if(F<cursor||!prefixGate(res,rem?cursor:m+1,m,&v,rem)){++st.pruned;return;}
        if(!rem){
            ++st.leaves;
            if(F<m+k+1)return;
            ++st.tests;
            if(sweep(v,m+1,2*m).F<0){++st.passed;std::cout<<"PASS e="<<e<<" t="<<t<<" L="<<m+1<<" V=";for(I a:v)std::cout<<a<<",";std::cout<<std::endl;}
            else ++st.early;
            return;
        }
        if(cursor>m-1||F<cursor){++st.pruned;return;}
        // Same early / forced-late partition as the all-mass search.
        for(I a=cursor;a<=std::min(m-1,F-k-1);++a){auto z=v;add(z,a);fixed(z,a,rem-1,m);}
        I s=std::max(cursor,F-k),need=-res.value;
        if(s<=m-1&&F<=m-1&&need<=rem){auto z=v;add(z,F,need);fixed(z,s,rem-need,m);}
    }
    void insertTail(const std::vector<I>&extra,I a,I cursor,I rem,I forceAt=-1,I forceCount=0){
        I m=a+d;
        if(m>maxm||(!extra.empty()&&extra.back()>=m)||forceCount>rem||
            (forceCount&&(forceAt>=m||forceAt<cursor)))return;
        auto z=extra;for(I j=0;j<=d;++j)add(z,a+j,tail[j]);
        if(forceCount)add(z,forceAt,forceCount);
        fixed(z,cursor,rem-forceCount,m);
    }
    void absent(const std::vector<I>&v,I cursor,I rem,I tailMin){
        ++st.absent;
        if(v.back()>maxm-1||tailMin+d>maxm||!feasible(v,cursor,rem,tailMin,false)){++st.pruned;return;}
        auto res=sweep(v);I F=res.F;
        if(F<cursor||!prefixGate(res,cursor)){++st.pruned;return;}
        // An early smallest unknown exponent a: tail wins ties, or the next
        // extra entry is at a and the tail must start strictly later.
        for(I a=tailMin;a<=std::min(F-k-1,maxm-d);++a)insertTail(v,a,a,rem);
        if(rem)for(I a=cursor;a<=std::min(F-k-1,maxm-1);++a){auto z=v;add(z,a);absent(z,a,rem-1,std::max(tailMin,a+1));}
        // Late: need >= -u_F(W) new copies at F. If the tail starts <=F,
        // it must extend to F (or the final max exponent is too small to
        // contain the forced copies). Insert that tail, then force extras.
        I s=std::max(cursor,F-k),a0=std::max(tailMin,F-k),need=-res.value;
        for(I a=std::max(a0,F-d);a<=std::min(F,maxm-d);++a){
            I contributes=tail[F-a];I extraNeed=std::max<I>(0,need-contributes);
            insertTail(v,a,s,rem,F,extraNeed);
        }
        // Tail starts after F, so all required copies at F are extras.
        if(need<=rem&&F<=maxm-1){auto z=v;add(z,F,need);absent(z,s,rem-need,std::max(a0,F+1));}
    }
    void run(){
        // k is the earliest nonzero exponent. Mandatory tail begins there
        // or later; v_k=1 precludes any extra entry at k when tail begins there.
        insertTail({},k,k+1,w);
        if(w>=1)absent({k},k+1,w-1,k+1);
    }
};
int main(int argc,char**argv){
    I e=argc>1?std::stoll(argv[1]):2;if(e<2||e>11)throw std::runtime_error("e");
    I lo=argc>2?std::stoll(argv[2]):1,hi=argc>3?std::stoll(argv[3]):8*e+7;
    Stats total;
    for(I t=lo;t<=std::min(hi,8*e+7);++t){
        I E=e+2*t,K=E/(t+1),w=e+__builtin_popcountll(t),d=0;
        for(I x=t;x>1;x/=2)++d;
        I kmax=std::min({E*(E-1)-1,E*(E-t)/t-1,d+w*(E-t)/t});Stats sum;
        for(I k=2;k<=kmax;++k){
            // Q_m >=t; use mandatory reversed tail contributions and extra
            // mass, b_j=0 for j<k, b_k=1, b_j<=K for all initial indices.
            I qmax=(k<=d?t/(I(1)<<k):0)+K*w;
            for(I j=k+1;j<=d;++j)qmax+=K*(t/(I(1)<<j));
            if(qmax<t)continue;
            Search s(e,t,k);s.run();auto z=s.st;
            sum.absent+=z.absent;sum.present+=z.present;sum.leaves+=z.leaves;sum.tests+=z.tests;sum.passed+=z.passed;sum.early+=z.early;sum.pruned+=z.pruned;
        }
        std::cerr<<"t="<<t<<" E="<<E<<" w="<<w<<" kmax="<<kmax<<" absent="<<sum.absent<<" present="<<sum.present<<" leaves="<<sum.leaves<<" tests="<<sum.tests<<" passed="<<sum.passed<<std::endl;
        total.absent+=sum.absent;total.present+=sum.present;total.leaves+=sum.leaves;total.tests+=sum.tests;total.passed+=sum.passed;total.early+=sum.early;total.pruned+=sum.pruned;
    }
    std::cout<<"SUMMARY e="<<e<<" absent="<<total.absent<<" present="<<total.present<<" leaves="<<total.leaves<<" tests="<<total.tests<<" passed="<<total.passed<<" early="<<total.early<<" pruned="<<total.pruned<<std::endl;
}
