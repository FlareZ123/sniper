// Compact exact modular private-factor certificate through component order 20.
// Depends on modular_factor15.cpp for the exact F_p factorization routine.
#define main original_modular_factor_main
#include "modular_factor15.cpp"
#undef main
#include <limits>

namespace compact {
constexpr U P=65537;
using F=Field<P>;
struct KeyPos {W key; U pos, owner;};
static_assert(sizeof(KeyPos)==16,"Unexpected incidence record size");
W mix(W x){
    x^=x>>30; x*=0xbf58476d1ce4e5b9ULL;
    x^=x>>27; x*=0x94d049bb133111ebULL;
    return x^(x>>31);
}
W bucket(const Poly& f){
    W h=mix(0x9e3779b97f4a7c15ULL+f.size());
    for(U x:f)h=mix(h^mix(W(x)+0x9e3779b97f4a7c15ULL));
    return h;
}
struct RankCensus {
    int bound;
    std::array<U,MAX_N+2> start{}, count{};
    std::array<std::array<W,MAX_N+1>,MAX_N+2> higher{};
    std::array<U,MAX_N+1> fac{},invfac{};
    std::vector<uint8_t> sizes;
    std::array<std::vector<U>,MAX_N+1> prunes,polys;
    std::vector<KeyPos> edges;
    std::vector<U> offsets{0};
    std::vector<std::array<U,MAX_N>> batch;
    U next_id=0,batch_start=0;
    int batch_n=0;
    static constexpr size_t BATCH=65536;

    explicit RankCensus(int n):bound(n){
        std::array<W,MAX_N+1> generating{};generating[0]=1;
        for(int d=1;d<=bound;++d){
            W t=generating[d-1];
            if(!t||t>std::numeric_limits<U>::max()-start[d])throw std::runtime_error("too many trees");
            count[d]=U(t);start[d+1]=start[d]+count[d];
            auto old=generating;
            for(int rem=0;rem<=bound-1;++rem){
                W choose=1,z=old[rem];
                for(int j=1;j*d<=rem;++j){choose=choose*(t+j-1)/j;z+=choose*old[rem-j*d];}
                generating[rem]=z;
            }
        }
        sizes.resize(start[bound+1]);
        for(int d=1;d<=bound;++d)std::fill(sizes.begin()+start[d],sizes.begin()+start[d+1],uint8_t(d));
        higher[bound+1][0]=1;
        for(int d=bound;d>=1;--d)for(int rem=0;rem<=bound-1;++rem){
            W choose=1,z=higher[d+1][rem];
            for(int j=1;j*d<=rem;++j){choose=choose*(W(count[d])+j-1)/j;z+=choose*higher[d+1][rem-j*d];}
            higher[d][rem]=z;
        }
        for(int n=1;n<=bound;++n)if(higher[1][n-1]!=count[n])throw std::runtime_error("Euler-transform count mismatch");
        fac[0]=invfac[0]=1;
        for(int d=1;d<=bound;++d)fac[d]=F::mul(fac[d-1],U(d));
        invfac[bound]=F::inv(fac[bound]);
        for(int d=bound;d>0;--d)invfac[d-1]=F::mul(invfac[d],U(d));
        // Pre-reservation is not part of correctness. Abort rather than reallocating
        // a giant buffer if the incidence density exceeds this capacity.
        edges.reserve(size_t(start[bound+1])*7);
        offsets.reserve(size_t(start[bound+1])+1);
        batch.reserve(BATCH);
        std::cout<<"compact target "<<bound<<" total "<<sizes.size()<<std::endl;
    }
    W forests_count(int rem,U low) const {
        if(rem==0)return 1;
        if(low>=sizes.size())return 0;
        int d=sizes[low];if(d>rem)return 0;
        if(low==start[d])return higher[d][rem];
        W c=start[d+1]-low,choose=1,z=higher[d+1][rem];
        for(int j=1;j*d<=rem;++j){choose=choose*(c+j-1)/j;z+=choose*higher[d+1][rem-j*d];}
        return z;
    }
    U rank(int n,const U* cs,int k) const {
        W r=0;int rem=n-1;U low=0;
        for(int i=0;i<k;++i){
            U child=cs[i];
            if(child<low||sizes[child]>rem)throw std::runtime_error("bad sorted child multiset");
            W a=forests_count(rem,low),b=forests_count(rem,child);
            if(a<b)throw std::runtime_error("nonmonotone forest count");
            r+=a-b; rem-=sizes[child];low=child;
        }
        if(rem!=0||r>=count[n])throw std::runtime_error("invalid forest rank");
        return start[n]+U(r);
    }
    void flush(){
        if(batch.empty())return;
        const int n=batch_n;U first=batch_start;
        std::vector<std::vector<W>> keys(batch.size());
        #pragma omp parallel for schedule(dynamic,128)
        for(long long i=0;i<(long long)batch.size();++i){
            Node t;t.n=n;
            for(int j=1;j<=n;++j)t.a[j]=batch[i][j-1];
            auto factors=F::factor(t,first+U(i));
            auto& out=keys[i];out.reserve(factors.size());
            for(auto& f:factors)out.push_back(bucket(f));
            // Coalescing factors within or across trees is conservative:
            // a bucket private to one tree implies every constituent factor is private.
            std::sort(out.begin(),out.end());out.erase(std::unique(out.begin(),out.end()),out.end());
        }
        if(offsets.size()!=size_t(first)+1)throw std::runtime_error("batch incidence order mismatch");
        for(size_t i=0;i<batch.size();++i){
            if(keys[i].empty())throw std::runtime_error("empty factor list");
            for(W h:keys[i]){
                if(edges.size()>=edges.capacity()||edges.size()>=std::numeric_limits<U>::max())throw std::runtime_error("incidence capacity exceeded");
                edges.push_back({h,U(edges.size()),first+U(i)});
            }
            offsets.push_back(U(edges.size()));
        }
        batch.clear();
    }
    void add(int n,const std::array<U,MAX_N>& cs,int k){
        U id=next_id++;
        if(rank(n,cs.data(),k)!=id)throw std::runtime_error("rank vs enumeration mismatch");
        std::array<U,MAX_N> rems{};rems[0]=EMPTY;int nr=1;
        std::array<W,MAX_N> coeff{};coeff[0]=fac[n-1];
        for(int i=0;i<k;++i){
            U child=cs[i];int cn=sizes[child];
            const U* cpr=prunes[cn].data()+size_t(child-start[cn])*cn;
            for(int q=0;q<cn;++q){
                U replacement=cpr[q];
                std::array<U,MAX_N> ys{};int m=0;
                for(int j=0;j<k;++j)if(j!=i)ys[m++]=cs[j];
                int rn=n-cn;
                if(replacement!=EMPTY){
                    rn+=sizes[replacement];
                    int j=m;while(j>0&&ys[j-1]>replacement){ys[j]=ys[j-1];--j;}
                    ys[j]=replacement;++m;
                }
                U remid=rank(rn,ys.data(),m);
                if(remid>=start[n])throw std::runtime_error("prune not earlier tree");
                rems[nr++]=remid;
                U f=F::mul(fac[n-1],invfac[rn]);
                const U* a=polys[rn].data()+size_t(remid-start[rn])*rn;
                for(int j=0;j<rn;++j)coeff[j+1]+=W(f)*a[j];
            }
        }
        if(nr!=n)throw std::runtime_error("wrong peel count");
        std::array<U,MAX_N> a{};U sum=0;
        for(int j=0;j<n;++j){a[j]=U(coeff[j]%P);sum=F::add(sum,a[j]);}
        if(sum!=fac[n]||!a[n-1])throw std::runtime_error("bad modular polynomial");
        if(n<bound){
            prunes[n].insert(prunes[n].end(),rems.begin(),rems.begin()+n);
            polys[n].insert(polys[n].end(),a.begin(),a.begin()+n);
        }
        if(batch.empty()){batch_start=id;batch_n=n;}
        if(batch_n!=n)throw std::runtime_error("mixed batch orders");
        batch.push_back(a);if(batch.size()==BATCH)flush();
    }
    void forests(int n,int rem,U low,std::array<U,MAX_N>& cs,int k){
        if(!rem){add(n,cs,k);return;}
        for(U i=low;i<start[n];++i){int d=sizes[i];if(d>rem)break;cs[k]=i;forests(n,rem-d,i,cs,k+1);}
    }
    bool certify(int n){
        U total=start[n+1];
        if(offsets.size()!=size_t(total)+1||offsets.back()!=edges.size())throw std::runtime_error("invalid incidence offsets");
        std::cout<<"sorting "<<edges.size()<<" incidences for order "<<n<<std::endl;
        std::sort(edges.begin(),edges.end(),[](const KeyPos& a,const KeyPos& b){return a.key<b.key;});
        std::vector<U> row(edges.size());
        std::vector<Incidence> inc;
        // Typical bucket count is below three per tree. A conservative reserve avoids
        // reallocations without assuming that bound for correctness.
        inc.reserve(size_t(total)*3);
        for(size_t i=0;i<edges.size();){
            size_t j=i;Incidence val{};U num=U(inc.size());
            while(j<edges.size()&&edges[j].key==edges[i].key){
                const auto& e=edges[j++];
                if(e.owner>=total||e.pos<offsets[e.owner]||e.pos>=offsets[e.owner+1])throw std::runtime_error("bad incidence position");
                row[e.pos]=num;++val.count;val.xor_id^=e.owner;
            }
            inc.push_back(val);i=j;
        }
        std::vector<U> todo;todo.reserve(inc.size());
        for(U i=0;i<inc.size();++i)if(inc[i].count==1)todo.push_back(i);
        std::vector<uint8_t> alive(total,1);U remain=total;
        while(!todo.empty()){
            U q=todo.back();todo.pop_back();if(inc[q].count!=1)continue;
            U owner=inc[q].xor_id;if(owner>=total||!alive[owner])throw std::runtime_error("bad owner state");
            alive[owner]=0;--remain;
            for(U j=offsets[owner];j<offsets[owner+1];++j){
                auto& a=inc[row[j]];if(!a.count)throw std::runtime_error("negative incidence");
                --a.count;a.xor_id^=owner;if(a.count==1)todo.push_back(row[j]);
            }
        }
        std::cout<<"prime "<<P<<" input "<<total<<" factor buckets "<<inc.size()<<" core "<<remain<<std::endl;
        if(remain){
            for(U i=0,shown=0;i<total&&shown<100;++i)if(alive[i]){std::cout<<"UNRESOLVED ID "<<i<<" order "<<int(sizes[i])<<'\n';++shown;}
            std::cout<<"INCONCLUSIVE conservative bucket core "<<remain<<std::endl;return false;
        }
        std::cout<<"CERTIFIED multiplicative independence through component order "<<n<<std::endl;
        return true;
    }
    void run(int checkpoint){
        for(U q=2;W(q)*q<=P;++q)if(P%q==0)throw std::runtime_error("modulus not prime");
        for(int n=1;n<=bound;++n){
            auto begin=std::chrono::steady_clock::now();
            if(n<bound){prunes[n].reserve(size_t(count[n])*n);polys[n].reserve(size_t(count[n])*n);}
            std::array<U,MAX_N> cs{};forests(n,n-1,0,cs,0);flush();
            if(next_id!=start[n+1])throw std::runtime_error("wrong order count");
            if(n<bound&&(prunes[n].size()!=size_t(count[n])*n||polys[n].size()!=size_t(count[n])*n))throw std::runtime_error("wrong packed row count");
            std::cout<<"order "<<n<<" trees "<<count[n]<<" cumulative "<<next_id<<" incidences "<<edges.size()<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<std::endl;
            if(n==checkpoint&&n<bound&&!certify(n))throw std::runtime_error("checkpoint inconclusive");
        }
        for(auto& v:polys)std::vector<U>().swap(v);
        for(auto& v:prunes)std::vector<U>().swap(v);
        if(!certify(bound))throw std::runtime_error("final core inconclusive");
    }
};
}
int main(int argc,char** argv){
    int bound=argc>1?std::stoi(argv[1]):19;
    int checkpoint=argc>2?std::stoi(argv[2]):bound-1;
    if(bound<1||bound>MAX_N)return 2;
    compact::RankCensus c(bound);c.run(checkpoint);
}
