#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int K=8,N=7,E=21;
using Mask=uint32_t;
int edge[N][N];
bool obstruction(Mask code){
    int sig[K][K]{},bit=0;
    for(int i=1;i<K;i++)for(int j=i+1;j<K;j++){sig[i][j]=sig[j][i]=(code>>bit)&1U;bit++;}
    for(unsigned sw=0;sw<(1U<<K);sw+=2){
        unsigned unseen=(1U<<K)-1;int comp=0;
        while(unseen){if(++comp>=3)return true;unsigned front=unseen&-unseen;unseen^=front;
            while(front){int i=__builtin_ctz(front);front&=front-1;for(int j=0;j<K;j++)if((unseen>>j&1U)&&(sig[i][j]^((sw>>i^sw>>j)&1U))){unseen^=1U<<j;front|=1U<<j;}}
        }
    }
    return false;
}
int main(){
    int e=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)edge[i][j]=edge[j][i]=e++;
    array<int,N> p;for(int i=0;i<N;i++)p[i]=i;
    vector<array<Mask,E>> perms;
    do{array<Mask,E> a{};int q=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)a[q++]=1U<<edge[p[i]][p[j]];perms.push_back(a);}while(next_permutation(p.begin(),p.end()));
    vector<bool> seen(1U<<E);int reps=0,good=0,bad=0;
    for(Mask code=0;code<(1U<<E);code++)if(!seen[code]){
        ++reps;for(auto&a:perms){Mask t=0,bits=code;while(bits){t|=a[__builtin_ctz(bits)];bits&=bits-1;}seen[t]=true;}
        if(obstruction(code))++bad;else{++good;cout<<code<<'\n';}
    }
    cerr<<"reps="<<reps<<" good="<<good<<" bad="<<bad<<" perms="<<perms.size()<<"\n";
    if(reps!=1044||good!=454||bad!=590)return 1;
}
