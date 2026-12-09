// Exact strong coloring widths for graph atlas graphs (n <= 7).
// Compile g++ -std=c++17 -O3 strong-subset-search-agent3.cpp -o search
// Feed lines: name n m then 2*m edge endpoints. With Python/networkx:
// for g in nx.graph_atlas_g():
//     if len(g) and nx.is_connected(g):
//         print(g.name,len(g),g.number_of_edges(),*(f'{u} {v}' for u,v in g.edges()))
// ./search 15 3 6 < atlas.txt     # 141 connected graphs
// ./search 12 7 7 < atlas.txt     # 614 connected graphs
// The three parameters are max +, max union, and attainable + width bitset.
// All orientations modulo global reversal are covered, using + and - for +.
// Empty stdout means no counterexample in the enumerated domain.
#include <bits/stdc++.h>
using namespace std;
using U=unsigned;
int n,N; U full;
U out[8],in[8];
U cost(U S,int v,int mode,int k){
    U rem=full^S,reach=1u<<v,seen=reach,target=0;
    for(int j=0;j<k;j++){
        U next=0;
        for(U x=reach;x;x&=x-1){
            int z=__builtin_ctz(x);
            next|=(mode==0?out[z]:in[z]);
        }
        target|=next&S;
        reach=next&rem&~seen;
        if(!reach)break;
        seen|=reach;
    }
    return target;
}
array<int,3> widths(int k){
    int d[3][256];
    for(int i=0;i<3;i++){d[i][0]=1;for(int S=1;S<N;S++)d[i][S]=n+1;}
    for(int S=0;S<N-1;S++)for(U vv=full^S;vv;vv&=vv-1){
        int v=__builtin_ctz(vv);
        U a=cost(S,v,0,k),b=cost(S,v,1,k);
        int T=S|(1<<v);
        d[0][T]=min(d[0][T],max(d[0][S],1+__builtin_popcount(a)));
        d[1][T]=min(d[1][T],max(d[1][S],1+__builtin_popcount(b)));
        d[2][T]=min(d[2][T],max(d[2][S],1+__builtin_popcount(a|b)));
    }
    return {d[0][N-1],d[1][N-1],d[2][N-1]};
}
int main(int argc,char**argv){
    int maxm=argc>1?atoi(argv[1]):14,minN=argc>2?atoi(argv[2]):1,maxN=argc>3?atoi(argv[3]):7;
    int ngraphs=0; string name; int m;
    while(cin>>name>>n>>m){
        vector<pair<int,int>>E(m); for(auto &[u,v]:E)cin>>u>>v;
        if(n<minN||n>maxN||n>7||m>maxm||m==0)continue;
        N=1<<n;full=N-1;ngraphs++;
        int plus[8]={},two[8]={};unsigned attainable[8]={};
        for(U s=0;s<(1u<<(m-1));s++){
            fill(out,out+n,0);fill(in,in+n,0);
            for(int i=0;i<m;i++){
                auto [u,v]=E[i];if(s>>i&1)swap(u,v);out[u]|=1<<v;in[v]|=1<<u;
            }
            for(int k=2;k<n;k++){
                auto [a,rev,b]=widths(k);
                plus[k]=max({plus[k],a,rev});two[k]=max(two[k],b);
                attainable[k]|=(1u<<a)|(1u<<rev);
            }
        }
        for(int k=2;k<n;k++)if(two[k]>2*plus[k]||!(attainable[k]>>((two[k]+1)/2)&1))
            cout<<"COUNTER "<<name<<" n="<<n<<" m="<<m<<" k="<<k<<" plus="<<plus[k]<<" two="<<two[k]<<" attain="<<attainable[k]<<endl;
        if(ngraphs%20==0)cerr<<ngraphs<<" "<<name<<endl;
    }
    cerr<<"DONE "<<ngraphs<<endl;
}
