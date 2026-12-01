// Independent exhaustive checker, canonical powerful number a^2 b^3.
// g++ -O3 -std=c++17 minimum-order-independent-agent36.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using U=unsigned __int128;
using I=uint64_t;
std::string str(U n){if(n==0)return "0";std::string s;while(n){s+=char('0'+n%10);n/=10;}std::reverse(s.begin(),s.end());return s;}
I isqrt(I n){I lo=0,hi=(1ull<<32);while(hi-lo>1){I mid=(lo+hi)/2;if(U(mid)*mid<=n)lo=mid;else hi=mid;}return lo;}
std::map<std::pair<int,int>,std::vector<U>> cache;
const std::vector<U>& local(int p,int e){
    auto key=std::make_pair(p,e);auto it=cache.find(key);if(it!=cache.end())return it->second;
    std::vector<U> pow(e+1,1);for(int j=1;j<=e;++j)pow[j]=pow[j-1]*p;
    std::vector<U> out;
    auto rec=[&](auto&& self,int rem,int maxheight,U count,U order,U sum)->void{
        if(!rem){out.push_back(sum);return;}
        for(int h=1;h<=std::min(rem,maxheight);++h){
            U next=count*pow[h],ord=order*p;
            self(self,rem-h,h,next,ord,sum+ord*(next-count));
        }
    };
    rec(rec,e,e,1,1,1);std::sort(out.begin(),out.end());assert(std::adjacent_find(out.begin(),out.end())==out.end());
    return cache.emplace(key,std::move(out)).first->second;
}
struct Record{I orders=0,groups=0,duplicates=0,collidingOrders=0;};
int main(int argc,char**argv){
    I bound=argc>1?std::stoull(argv[1]):21069103104ull;
    I lim=isqrt(bound);assert(lim<=100000000);
    std::vector<int> spf(lim+1);for(I p=2;p<=lim;++p)if(!spf[p])for(I m=p;m<=lim;m+=p)if(!spf[m])spf[m]=p;
    std::vector<Record> counts(32);I smallest=0;
    for(I b=1;U(b)*b*b<=bound;++b){
        bool squarefree=true;I x=b;std::map<int,int> bf;
        while(x>1){int p=spf[x];x/=p;if(x%p==0){squarefree=false;break;}bf[p]=3;}
        if(!squarefree)continue;
        I cube=b*b*b;
        for(I a=1;a<=isqrt(bound/cube);++a){
            if(a==1&&b==1)continue;
            auto factors=bf;x=a;
            while(x>1){int p=spf[x];x/=p;factors[p]+=2;}
            I n=a*a*cube;auto &r=counts[factors.size()];++r.orders;
            std::vector<U> products{1};
            for(auto [p,e]:factors){std::vector<U> next;auto &v=local(p,e);next.reserve(products.size()*v.size());
                for(U t:products)for(U s:v)next.push_back(t*s);products.swap(next);}
            r.groups+=products.size();std::sort(products.begin(),products.end());I dup=0;
            for(size_t j=1;j<products.size();++j)if(products[j]==products[j-1]){
                ++dup; if(!smallest||n<smallest){smallest=n;std::cout<<"new minimum "<<n<<" psi "<<str(products[j])<<'\n';}}
            r.duplicates+=dup;r.collidingOrders+=dup>0;
        }
    }
    for(size_t k=1;k<counts.size();++k)if(counts[k].orders){auto r=counts[k];std::cout<<k<<' '<<r.orders<<' '<<r.groups<<' '<<r.duplicates<<' '<<r.collidingOrders<<'\n';}
    std::cout<<"minimum "<<smallest<<'\n';
}
