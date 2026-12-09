// Independent finite checks for the boundary proof. No tree-message library.
// Enumerates every labeled simple graph through the supplied order (<=7).
// All polynomial, probability, and comparison arithmetic is exact integer.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

using i64=std::int64_t;
struct Stats {uint64_t total=0,connected=0,nonuniversal=0;std::array<i64,3>minimum;uint64_t witness=0;};

int main(int argc,char**argv) {
    int bound=argc>1?std::atoi(argv[1]):7;
    if(bound<1||bound>7)return 2;
    i64 power[11][9]{};
    for(int a=0;a<=10;a++){power[a][0]=1;for(int k=1;k<=8;k++)power[a][k]=power[a][k-1]*a;}
    for(int n=1;n<=bound;n++) {
        const unsigned all=(1u<<n)-1;
        std::vector<std::pair<int,int>>edges;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)edges.push_back({i,j});
        Stats stats;stats.minimum.fill(std::numeric_limits<i64>::max());
        for(uint64_t mask=0;mask<(uint64_t(1)<<edges.size());mask++) {
            stats.total++;
            std::array<unsigned,7>adj{};
            for(size_t j=0;j<edges.size();j++)if(mask>>j&1) {
                auto[u,v]=edges[j];adj[u]|=1u<<v;adj[v]|=1u<<u;
            }
            unsigned reach=1,old=0;
            while(reach!=old){old=reach;for(int v=0;v<n;v++)if(reach>>v&1)reach|=adj[v];}
            if(reach!=all)continue;
            stats.connected++;
            bool universal=false;
            for(int v=0;v<n;v++)universal|=((adj[v]|(1u<<v))==all);
            if(!universal)stats.nonuniversal++;
            std::array<unsigned,128>cover{};
            std::array<i64,8>d{};
            i64 probability=0,b0=0,b1=0;
            for(unsigned s=0;s<=all;s++) {
                if(s){unsigned bit=s&-s;int v=__builtin_ctz(bit);cover[s]=cover[s^bit]|adj[v]|bit;}
                int count=__builtin_popcount(s),boundary=__builtin_popcount(cover[s]&~s);
                if(cover[s]==all)d[count]++;
                i64 weight=power[3][count]*power[7][n-count];
                if(boundary==0)b0+=weight;
                if(boundary==1)b1+=weight;
                probability+=(boundary%2?-1:1)*power[3][count+boundary]*power[7][n-count-boundary];
            }
            if(b0!=power[3][n]+power[7][n]) {std::cerr<<"B0 mismatch\n";return 3;}
            for(int a=1;a<=3;a++) {
                i64 value=0;
                for(int j=0;j<=n;j++)value+=((n+j)%2?-1:1)*d[j]*power[10][j]*power[a][n-j];
                i64 star=10*power[10-a][n-1]-a*power[10][n-1];
                if(a==3&&value!=probability){std::cerr<<"probability identity mismatch\n";return 4;}
                i64 gap=value-star;
                if(gap<0){std::cerr<<"star bound violation n="<<n<<" mask="<<mask<<" p="<<a<<"/10\n";return 5;}
                if(!universal&&n>=5&&gap*34300000LL<118431LL*power[10][n]&&a==3) {
                    std::cerr<<"uniform bound violation\n";return 6;
                }
                if(!universal&&gap<stats.minimum[a-1]) {stats.minimum[a-1]=gap;if(a==3)stats.witness=mask;}
            }
            if(!universal) {
                i64 sumProducts=0;
                for(int v=0;v<n;v++) {
                    unsigned left=all^(1u<<v);
                    i64 product=1;
                    while(left) {
                        unsigned component=left&-left,previous=0;
                        while(component!=previous) {
                            previous=component;
                            for(int w=0;w<n;w++)if(component>>w&1)component|=adj[w]&left;
                        }
                        int size=__builtin_popcount(component);
                        product*=power[3][size]+power[7][size];left&=~component;
                    }
                    sumProducts+=product;
                }
                if(b1!=7*(sumProducts-n*power[7][n-1])){std::cerr<<"B1 mismatch\n";return 7;}
                if(n>=3) {
                    i64 upper=(power[3][2]+power[7][2])*power[10][n-3]
                        +10*(power[3][n-2]+power[7][n-2])
                        +(n-2)*(power[3][n-1]+power[7][n-1]);
                    if(sumProducts>upper){std::cerr<<"component-product bound mismatch\n";return 8;}
                }
            }
        }
        std::cout<<"n="<<n<<" labeled="<<stats.total<<" connected="<<stats.connected
            <<" connected_no_universal="<<stats.nonuniversal;
        if(stats.nonuniversal) {
            std::cout<<" minimum_gap_numerators="<<stats.minimum[0]<<","<<stats.minimum[1]<<","<<stats.minimum[2]
                <<" denominator="<<power[10][n]<<" minimizer_at_p03_edge_mask="<<stats.witness;
        }
        std::cout<<std::endl;
    }
    std::cout<<"PASS: independent domination-subset and Bernoulli-boundary enumeration, exact B0/B1 identities, component-product bound, star comparison at p=1/10,2/10,3/10, and uniform p=3/10 gap.\n";
}
