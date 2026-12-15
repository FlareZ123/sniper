// Exact translation-normalized MSTD subset census and ordered-complement joins.
// Compile: g++ -O3 -march=native -std=c++20 -Wall -Wextra -Werror mstd_partition_agent116.cpp -o mstd_partition116
// R(4): ./mstd_partition116 4 39 32
// R(5) frontier: ./mstd_partition116 5 47 40
#include <array>
#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t; using V=__uint128_t;
static int pop(U x){return __builtin_popcountll(x);}
static int pop128(V x){return pop(U(x))+pop(U(x>>64));}
static int excess(U a,bool prune=false){
    if(!a)return 0;
    int k=pop(a);
    U d=0;
    for(U t=a;t;t&=t-1){
        d|=a>>__builtin_ctzll(t);
        // d is an increasing subset of the nonnegative difference set.
        // If twice its size minus one already reaches the maximum possible
        // sum count, the exact excess cannot be positive.
        if(prune && 2*pop(d)-1>=k*(k+1)/2)return -100;
    }
    V s=0;
    for(U t=a;t;t&=t-1)s|=V(a)<<__builtin_ctzll(t);
    return pop128(s)-2*pop(d)+1;
}
static U choose(int n,int k){
    if(k<0||k>n)return 0;
    U a=1;for(int i=1;i<=k;i++)a=a*(n+1-i)/i;return a;
}
static std::vector<U> generate(int n,int k){
    std::vector<U> ans;U seen=0,normalized=0;
    U limit=U(1)<<(n-1),a=(U(1)<<(k-1))-1;
    // Enumerate all (k-1)-subsets of positions 1,...,n-1 in increasing
    // mask order, adjoining 0. Gosper's successor advances to the least
    // larger mask of the same population. Translation then generates all
    // possible minima uniquely.
    for(;;){
        U m=(a<<1)|1;seen++;
        if(excess(m,true)>0){
            normalized++;int hi=63-__builtin_clzll(m);
            for(int t=0;t+hi<n;t++)ans.push_back(m<<t);
        }
        U lo=a&-a;if(!lo)break;U nx=a+lo;if(nx>=limit)break;
        a=nx|(((nx^a)>>2)/lo);
    }
    if(seen!=choose(n-1,k-1)){std::cerr<<"enumeration mismatch\n";std::abort();}
    std::sort(ans.begin(),ans.end());
    if(std::adjacent_find(ans.begin(),ans.end())!=ans.end())std::abort();
    std::cerr<<"generate n="<<n<<" k="<<k<<" normalized checked="<<seen
             <<" accepted="<<normalized<<" all="<<ans.size()<<"\n";
    return ans;
}
static void print(U a){
    std::cout<<"{";bool first=true;
    for(;a;a&=a-1){if(!first)std::cout<<",";first=false;std::cout<<__builtin_ctzll(a);}
    std::cout<<"}";
}
int main(int argc,char**argv){
    int kcolors=argc>1?atoi(argv[1]):4;
    int nmax=argc>2?atoi(argv[2]):39;
    int nmin=argc>3?atoi(argv[3]):8*kcolors;
    if(nmax>50||kcolors<2||kcolors>5||nmin>nmax||nmin<8*kcolors)return 2;
    // All k-1 nonlargest classes need size at most
    // floor((nmax-8*(kcolors-2))/2). The zero-through-seven exclusion
    // is proved by this same finite normalized census.
    int kmax=(nmax-8*(kcolors-2))/2;
    std::vector<std::vector<U>> pool(kmax+1);
    for(int k=1;k<=kmax;k++){
        pool[k]=generate(nmax,k);
        if(k<8&&!pool[k].empty())std::abort();
    }
    for(int n=nmin;n<=nmax;n++){
        std::vector<std::vector<U>> cand(kmax+1);
        U full=(U(1)<<n)-1;
        for(int k=8;k<=kmax;k++)for(U a:pool[k])if(a<=full)cand[k].push_back(a);
        std::vector<U> selected,nodes(kcolors,0),tests(kcolors,0);
        auto dfs=[&](auto&& self,U left,int q,int prevk,U prev)->bool{
            nodes[q]++;int size=pop(left),remain=kcolors-q;
            if(remain==1){
                if(size<prevk||(size==prevk&&left<=prev))return false;
                tests[q]++;if(excess(left,true)<=0)return false;
                selected.push_back(left);return true;
            }
            for(int k=prevk;k<=size/remain&&k<=kmax;k++){
                auto& v=cand[k];
                auto it=k==prevk?std::upper_bound(v.begin(),v.end(),prev):v.begin();
                for(;it!=v.end();++it){
                    U a=*it;tests[q]++;
                    if((a&left)!=a)continue;
                    selected.push_back(a);
                    if(self(self,left^a,q+1,k,a))return true;
                    selected.pop_back();
                }
            }
            return false;
        };
        bool yes=dfs(dfs,full,0,8,0);
        std::cout<<"n="<<n<<" k="<<kcolors<<" "<<(yes?"YES":"NO")<<" nodes";
        for(U x:nodes)std::cout<<" "<<x;
        std::cout<<" tests";for(U x:tests)std::cout<<" "<<x;std::cout<<"\n";
        if(yes){
            U check=0;
            for(U a:selected){
                if(check&a||excess(a)<=0)std::abort();
                check|=a;print(a);std::cout<<" E="<<excess(a)<<"\n";
            }
            if(check!=full||int(selected.size())!=kcolors)std::abort();
        }
        std::cout.flush();
    }
}
