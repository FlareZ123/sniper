#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <vector>
using U=uint64_t;
using D=uint32_t;
using Wide=__uint128_t;

// Exact enumeration; base-b digits packed into blocks b^k <= 65536.
// A normalized core represents its unique reachable integer modulo multiplication by b.
struct Node { std::vector<D> a; U s; };
struct Search {
    U b, chunk=1, k=0;
    std::vector<uint16_t> ds;
    std::vector<Node> frontier{{{1},1}}, next;
    std::vector<D> work, addend;
    U total=1, tests=0, leaves=0, maxfront=1, maxs=1, maxdigits=1, depth=0;
    explicit Search(U base):b(base){
        if(b<2 || b>10000) throw std::invalid_argument("base outside 2..10000");
        while(chunk<=65536/b){chunk*=b; ++k;}
        ds.resize(chunk);
        for(U i=1;i<chunk;i++) ds[i]=ds[i/b]+i%b;
    }
    U digits(const Node& x)const{
        U d=(x.a.size()-1)*k, t=x.a.back();
        do {++d;t/=b;} while(t);
        return d;
    }
    U upper(U d)const{
        // If s has e digits, s <= (b-1)(d+e) and b^(e-1) <= s.
        // b^(e-1)/(d+e) strictly increases for e>=1, so first failure ends scan.
        U p=1,e=1;
        while(Wide(p)<=Wide(b-1)*(d+e)){
            if(p>std::numeric_limits<U>::max()/b) throw std::overflow_error("power bound");
            p*=b; ++e;
        }
        Wide limit=Wide(b-1)*(d+e-1);
        if(limit>=std::numeric_limits<U>::max()/chunk) throw std::overflow_error("multiplier bound");
        return U(limit);
    }
    U multiply_sum(const std::vector<D>& x,U u){
        work.resize(x.size()); U carry=0, s=0;
        for(size_t i=0;i<x.size();++i){
            U v=U(x[i])*u+carry;
            U q=v/chunk, r=v-q*chunk;
            work[i]=D(r);s+=ds[r];carry=q;
        }
        while(carry){U r=carry%chunk;work.push_back(D(r));s+=ds[r];carry/=chunk;}
        return s;
    }
    void init_addition(const std::vector<D>& x,U step){
        multiply_sum(x,step);
        addend=work;
        work.assign(addend.size(),0);
    }
    U advance(){
        U carry=0,s=0;
        size_t i=0;
        for(;i<addend.size();++i){
            U v=U(work[i])+addend[i]+carry;
            carry=(v>=chunk);
            v-=carry*chunk;
            work[i]=D(v);s+=ds[v];
        }
        for(;i<work.size();++i){
            U v=U(work[i])+carry;
            carry=(v>=chunk);
            v-=carry*chunk;work[i]=D(v);s+=ds[v];
        }
        if(carry){work.push_back(D(carry));s+=carry;}
        return s;
    }
    std::vector<D> normalized() const{
        size_t start=0;
        while(work[start]==0)++start;
        std::vector<D> z(work.begin()+start,work.end());
        U div=1,t=z[0]; while(t%b==0){div*=b;t/=b;}
        if(div>1){
            // div divides chunk exactly. Top-down division with remainder.
            U carry=0;
            for(size_t i=z.size();i-- >0;){
                U v=carry*chunk+z[i];z[i]=D(v/div);carry=v%div;
            }
            if(carry)throw std::logic_error("nonexact normalization");
            while(z.back()==0)z.pop_back();
        }
        if(z.empty()||z[0]%b==0||z.back()==0)throw std::logic_error("bad normalization");
        return z;
    }
    bool is_power(U n)const{
        if(n==0)return false;
        while(n%b==0)n/=b;
        return n==1;
    }
    void run(U cap,U maxdepth){
        for(;!frontier.empty()&&total<cap&&depth<maxdepth;){
            next.clear();
            for(const auto& x:frontier){
                U d=digits(x);maxdigits=std::max(maxdigits,d);
                U limit=upper(d),step=(b-1)/std::gcd(b-1,(x.s%(b-1)+b-2)%(b-1));
                auto size0=next.size();
                init_addition(x.a,step);
                for(U u=step;u<=limit;u+=step){
                    U t=advance();
                    if(u%b==0)continue;
                    ++tests;
                    if(t>1&&t%u==0&&is_power(t/u)){
                        maxs=std::max(maxs,t);
                        next.push_back({normalized(),t});
                    }
                }
                if(next.size()==size0)++leaves;
            }
            if(next.empty()){frontier.clear();break;}
            ++depth;total+=next.size();maxfront=std::max(maxfront,U(next.size()));
            frontier.swap(next);
        }
        std::cout<<b<<" "<<(frontier.empty()?"TERMINATES":"UNRESOLVED")
                 <<" depth="<<depth<<" states="<<total<<" leaves="<<leaves
                 <<" frontier="<<frontier.size()<<" peak="<<maxfront
                 <<" max_multiplier="<<maxs<<" max_core_digits="<<maxdigits
                 <<" tested="<<tests<<std::endl;
    }
};
int main(int argc,char** argv){
    if(argc<2){std::cerr<<"usage: harshad_add BASE [MAX_STATES] [MAX_DEPTH]\n";return 2;}
    U b=std::stoull(argv[1]);
    U cap=argc>2?std::stoull(argv[2]):10000000ULL;
    U maxdepth=argc>3?std::stoull(argv[3]):100000UL;
    Search(b).run(cap,maxdepth);
}
