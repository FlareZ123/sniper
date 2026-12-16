// Exact bounded certificate for stretched star/clique rings, threshold five.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
U bit(int i){return U(1)<<i;}
int first(U x){return __builtin_ctzll(x);}
int main(){
    long long total=0,atoms=0;
    for(int n=7;n<=20;++n){
        int N=3*n; assert(N<64);
        U all=bit(N)-1, W=bit(n)-1;
        U Q=bit(2)|bit(7)|bit(11)|bit(14)|bit(18);
        std::vector<U> adj(N,0);
        auto edge=[&](int a,int b){adj[a]|=bit(b);adj[b]|=bit(a);};
        for(int i=0;i<n;++i){
            int c=3*i,l=c+1,r=c+2,d=3*((i+1)%n);
            edge(c,l);edge(c,r);edge(c,d);edge(r,d+1);
            if(i>=6)edge(l,r);
        }
        std::vector<U> minlive;
        for(int i=0;i<5;++i)minlive.push_back(7ULL<<i);
        minlive.push_back(bit(n-1)|3);
        minlive.push_back((W^31ULL)|1);
        std::vector<U> T,Sbar;
        for(int i=7;i<n;++i){
            U S=7|(W&~(bit(i+1)-1));
            T.push_back(S|bit(i)); Sbar.push_back(W^S);
        }
        long long cnt=0;
        for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)
          for(int c=b+1;c<N;++c)for(int d=c+1;d<N;++d){
            U rem=all^(bit(a)|bit(b)|bit(c)|bit(d));
            std::vector<U> live;
            while(rem){
                U C=rem&-rem,front=C;
                while(front){int v=first(front);front^=bit(v);
                    U z=adj[v]&rem&~C;C|=z;front|=z;}
                rem^=C;
                if(!(C&Q))continue;
                U p=0;for(U x=C;x;x&=x-1)p|=bit(first(x)/3);
                for(U q:minlive)if((p&q)==q){live.push_back(p);break;}
            }
            assert(!live.empty());
            for(U q:minlive){bool ok=false;for(U p:live)if(p&q)ok=true;assert(ok);}
            for(size_t i=0;i<T.size();++i){bool ok=false;for(U p:live)if((p&T[i])&&(p&Sbar[i]))ok=true;assert(ok);++atoms;}
            ++cnt;
          }
        total+=cnt;
        std::cout<<n<<" "<<cnt<<" deletions; "<<T.size()<<" atom positions each PASS\n";
    }
    std::cout<<"TOTAL "<<total<<" deletions; "<<atoms<<" atom-deletion pairs PASS\n";
}
