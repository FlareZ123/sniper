// Paired odd-circle four-class lemma, exhaustive parity patterns.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;
using W=uint64_t;
struct Part { array<U,4> m; };
int N,K; U FULL;
vector<U> patterns; vector<W> valid;
vector<Part> parts;
bool good(U mask,U gap) {
    // All internal paired edges have gap parity 1. Gap after odd index is gap bit.
    int first=-1,last=-1,par=0; int firstp=0,lastp=0;
    for(int i=0;i<N;i++){
        if(mask>>i&1){
            if(first<0){first=i;firstp=par;}
            else if(par==lastp) return false;
            last=i;lastp=par;
        }
        par^=(i%2==0?1:((gap>>(i/2))&1));
    }
    return first>=0 && (1^firstp^lastp)==1;
}
void gen(U rem,int depth,Part &p,W bit) {
    if(depth==3){
        if(rem&&(valid[rem]&bit)){p.m[depth]=rem;parts.push_back(p);}
        return;
    }
    U lo=rem&-rem;
    for(U sub=rem;sub;sub=(sub-1)&rem){
        if(!(sub&lo)||!(valid[sub]&bit))continue;
        if(__builtin_popcount(rem^sub)<3-depth)continue;
        p.m[depth]=sub;
        gen(rem^sub,depth+1,p,bit);
    }
}
U rot(U p,int s) { return ((p<<s)|(p>>(K-s)))&((1u<<K)-1); }
U rev(U p) { U r=0;for(int i=0;i<K;i++)if(p>>i&1)r|=1u<<(K-1-i);return r; }
int main(int argc,char**argv){
    K=argc>1?atoi(argv[1]):5; N=2*K;assert(K>=2&&K<=6);
    FULL=(1u<<N)-1;
    for(U p=0;p<(1u<<K);p++) if((K+__builtin_popcount(p))%2==1)patterns.push_back(p);
    valid.resize(FULL+1);
    for(U m=1;m<=FULL;m++)if(__builtin_popcount(m)%2)
        for(unsigned j=0;j<patterns.size();j++)if(good(m,patterns[j]))valid[m]|=W(1)<<j;
    W all=(W(1)<<patterns.size())-1;
    uint64_t total=0, failed=0, tested=0;
    vector<int> perm(N); vector<U> mapped(FULL+1);
    for(unsigned i=0;i<patterns.size();i++){
        U pat=patterns[i],small=pat;
        for(int s=0;s<K;s++)small=min({small,rot(pat,s),rot(rev(pat),s)});
        if(small!=pat)continue;
        parts.clear();Part p;gen(FULL,0,p,W(1)<<i);
        // Prefer larger blocks and singleton parts (fewer constraints) first.
        sort(parts.begin(),parts.end(),[](auto a,auto b){
            auto score=[](auto p){int s=0;for(auto m:p.m){int k=__builtin_popcount(m);s+=k*k;}return s;};
            return score(a)>score(b);
        });
        iota(perm.begin(),perm.end(),0);
        uint64_t orders=0,bad=0;
        do{
            // perm maps labels to positions; equivalent to enumerating blue orders.
            for(U m=1;m<=FULL;m++){
                U lo=m&-m; mapped[m]=mapped[m^lo]|(1u<<perm[__builtin_ctz(lo)]);
            }
            W covered=0;
            for(auto &q:parts){
                covered|=valid[mapped[q.m[0]]]&valid[mapped[q.m[1]]]&valid[mapped[q.m[2]]]&valid[mapped[q.m[3]]];
                tested++;
                if(covered==all)break;
            }
            orders++;
            if(covered!=all){
                bad+=__builtin_popcountll(all^covered);
                vector<int> inv(N);for(int k=0;k<N;k++)inv[perm[k]]=k;
                vector<int> comps;U seen=0;for(int u=0;u<N;u++)if(!(seen>>u&1)){
                    vector<int> q{u};seen|=1u<<u;
                    for(unsigned h=0;h<q.size();h++)for(int v:{q[h]^1,inv[perm[q[h]]^1]})if(!(seen>>v&1)){seen|=1u<<v;q.push_back(v);}
                    comps.push_back(q.size());
                }
                sort(comps.begin(),comps.end());
                for(unsigned j=0;j<patterns.size();j++)if(!((covered>>j)&1)){
                    cout<<"TYPE red="<<pat<<" blue="<<patterns[j]<<" comps=";
                    for(auto v:comps)cout<<v<<",";cout<<" perm=";for(auto v:perm)cout<<v<<",";cout<<"\n";
                }
            }
        }while(next_permutation(perm.begin()+1,perm.end()));
        total+=orders*patterns.size();failed+=bad;
        cout<<"red="<<pat<<" partitions="<<parts.size()<<" blue_orders="<<orders<<" cases="<<orders*patterns.size()<<" failed="<<bad<<endl;
    }
    cout<<"TOTAL "<<total<<" FAILED "<<failed<<" partitions_examined "<<tested<<endl;
}
