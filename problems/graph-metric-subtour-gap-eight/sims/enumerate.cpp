// Generate one representative of every connected simple n-vertex graph.
#include <algorithm>
#include <array>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using U = uint64_t;
int edge(int a,int b){if(a>b)std::swap(a,b);return b*(b-1)/2+a;}
U canonical(U g,int n){
    std::array<int,9> deg{},p{};
    for(int j=1;j<n;++j)for(int i=0;i<j;++i)if((g>>edge(i,j))&1){++deg[i];++deg[j];}
    for(int i=0;i<n;++i)p[i]=i;
    std::sort(p.begin(),p.begin()+n,[&](int a,int b){return deg[a]==deg[b]?a<b:deg[a]<deg[b];});
    std::vector<std::pair<int,int>> blocks;
    for(int i=0;i<n;){int j=i+1;while(j<n&&deg[p[j]]==deg[p[i]])++j;blocks.push_back({i,j});i=j;}
    U best=~U(0);
    std::function<void(size_t)> rec=[&](size_t k){
        if(k==blocks.size()){
            U v=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if((g>>edge(p[i],p[j]))&1)v|=U(1)<<edge(i,j);
            best=std::min(best,v);return;
        }
        auto [a,b]=blocks[k];do{rec(k+1);}while(std::next_permutation(p.begin()+a,p.begin()+b));
    };
    rec(0);return best;
}
int main(int argc,char**argv){int maxn=argc>1?std::stoi(argv[1]):8;if(maxn<1||maxn>9)return 1;std::set<U> cur{0};std::cerr<<"1 "<<cur.size()<<"\n";for(int n=2;n<=maxn;++n){std::set<U> next;for(U g:cur)for(U nbr=1;nbr<(U(1)<<(n-1));++nbr)next.insert(canonical(g|(nbr<<((n-1)*(n-2)/2)),n));cur.swap(next);std::cerr<<n<<" "<<cur.size()<<"\n";}for(U g:cur)std::cout<<g<<'\n';}
