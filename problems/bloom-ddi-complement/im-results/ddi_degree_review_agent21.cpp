// Independent degree-sorted labelled enumeration, not the fixed-P4 search.
// All connected candidates of order >=2 have degrees in [1,n-2].
// Simultaneous DDI implies each degree occurs at most twice, by the structural lemma.
// For each such sorted even-sum graphical sequence enumerate ALL labelled realizations
// with those vertex degrees, by independent row recursion, and test actual BFS layers.
#include <array>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <cstdlib>
#include <functional>
using U=uint32_t;
int n; U all, adj[12]; int deg[12],rem[12];
uint64_t sequences, graphs, accepted, calls;
inline int pc(U x){return __builtin_popcount(x);}
// Exact breadth-first positive-distance sequence, packed in 4-bit entries.
// Reachability failure returns sentinel 0; a connected graph of order >=2
// has a positive first layer. There are at most 9 layers, hence 36 bits.
uint64_t layers(int v,bool comp){
    U seen=1u<<v,front=seen;
    uint64_t ans=0;int shift=0;
    while(seen!=all){
        U next=0;
        for(U f=front;f;f&=f-1){int w=__builtin_ctz(f);next|=comp?(all ^ adj[w] ^ (1u<<w)):adj[w];}
        next&=all^seen;
        if(!next)return 0;
        ans|=uint64_t(pc(next))<<shift;shift+=4;
        seen|=next;front=next;
    }
    return ans;
}
void check(){
    ++graphs;
    // Distinct degrees already distinguish both profiles. Independently test
    // repeated pairs using full breadth-first sequences in both graphs;
    // check connectivity for every vertex, if no pair already rejects.
    for(int i=1;i<n;i++)if(deg[i]==deg[i-1]){
        uint64_t a=layers(i-1,false),b=layers(i,false);
        if(!a||!b||a==b)return;
        a=layers(i-1,true);b=layers(i,true);
        if(!a||!b||a==b)return;
    }
    for(int v=0;v<n;v++)if(!layers(v,false)||!layers(v,true))return;
    ++accepted;
    printf("WITNESS n=%d deg",n);for(int v=0;v<n;v++)printf(" %d",deg[v]);puts("");
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i]>>j&1)printf(" %d-%d",i,j);
    puts("");
}
// Erdos--Gallai necessary inequalities for the residual degree sequence.
// They can only prune a branch with no graph realization.
bool graphical(int first){
    int k=n-first,s[12],sum=0;for(int j=0;j<k;j++){s[j]=rem[first+j];if(s[j]<0||s[j]>=k)return false;sum+=s[j];}
    if(sum&1)return false;
    std::sort(s,s+k,std::greater<int>());
    int t=0;for(int i=1;i<=k;i++){t+=s[i-1];int rhs=i*(i-1);for(int j=i;j<k;j++)rhs+=std::min(i,s[j]);if(t>rhs)return false;}
    return true;
}
void recurse(int i){
    ++calls;
    if(i==n){check();return;}
    if(!graphical(i))return;
    U avail=0, forced=0;
    for(int j=i+1;j<n;j++){
        if(rem[j]>0)avail|=1u<<j;
        if(rem[j]==n-i-1)forced|=1u<<j;
    }
    int d=rem[i],rest=d-pc(forced);if(rest<0)return;
    U opt=avail^forced;if(rest>pc(opt))return;
    // enumerate every submask of remaining eligible neighbors of required size.
    for(U sub=opt;;sub=(sub-1)&opt){
        if(pc(sub)==rest){
            U mask=sub|forced;
            adj[i]|=mask;
            for(U f=mask;f;f&=f-1){int j=__builtin_ctz(f);--rem[j];adj[j]|=1u<<i;}
            recurse(i+1);
            for(U f=mask;f;f&=f-1){int j=__builtin_ctz(f);++rem[j];adj[j]^=1u<<i;}
            adj[i]^=mask;
        }
        if(!sub)break;
    }
}
void degree_sequences(int i,int maxd,int sum){
    if(i==n){if(sum&1)return;std::copy(deg,deg+n,rem);if(!graphical(0))return;++sequences;recurse(0);return;}
    for(int d=maxd;d>=1;--d){if(i>=2&&deg[i-1]==d&&deg[i-2]==d)continue;deg[i]=d;degree_sequences(i+1,d,sum+d);}
}
int main(int argc,char**argv){
    n=argc>1?std::atoi(argv[1]):10; if(n<2||n>10)return 2;
    all=(1u<<n)-1;
    degree_sequences(0,n-2,0);
    printf("n=%d degree_sequences=%llu graphs=%llu recursive_calls=%llu accepted=%llu\n",n,(unsigned long long)sequences,(unsigned long long)graphs,(unsigned long long)calls,(unsigned long long)accepted);
}
