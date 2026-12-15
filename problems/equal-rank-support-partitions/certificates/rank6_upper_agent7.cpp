// Exact all-order rank-six structural certificate. No floating-point ranks.
// Every 0/1 minor of order <=6 has absolute determinant <=14, so F_17 ranks
// coincide with real ranks for sets of six-dimensional binary vectors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Vec=array<int,6>;
int inv[17];
int rk(Mask m){
    int B[6][6]{}; int r=0;
    while(m){
        int x=__builtin_ctzll(m)+1; m&=m-1;
        int v[6]; for(int j=0;j<6;j++)v[j]=x>>j&1;
        for(int j=0;j<6;j++)if(v[j]){
            if(!B[j][j]){
                int z=inv[v[j]];
                for(int k=j;k<6;k++)B[j][k]=v[k]*z%17;
                if(++r==6)return 6;
                break;
            }
            int z=v[j];
            for(int k=j;k<6;k++)v[k]=(v[k]-z*B[j][k]+272)%17;
        }
    }
    return r;
}
void sums(Vec a,array<Mask,169>& S){
    S.fill(0); int p[64]{};
    for(int x=1;x<64;x++){
        p[x]=p[x&(x-1)]+a[__builtin_ctz((unsigned)x)];
        S[p[x]+84]|=Mask(1)<<(x-1);
    }
}
vector<Mask> hs;
unordered_map<Mask,bool> cover_cache;
struct Form{Vec a;int q;Mask mask;};
vector<Form> forms;
unordered_set<Mask> visited;
long long noncover_nodes=0;
bool cover(Mask m){
    if(__builtin_popcountll(m)<=10)return true;
    auto it=cover_cache.find(m);
    if(it!=cover_cache.end())return it->second;
    bool ans=false;
    for(Mask h:hs){
        Mask c=m&~h;
        if(__builtin_popcountll(c)<=5||rk(c)<6){ans=true;break;}
    }
    cover_cache.emplace(m,ans);
    return ans;
}
bool counterexample(Mask m){
    if(!visited.insert(m).second)return false;
    if(__builtin_popcountll(m)<11||cover(m))return false;
    noncover_nodes++;
    vector<int> ids;
    for(int i=0;i<(int)forms.size();i++)
        if((m&~forms[i].mask)==0)ids.push_back(i);
    if(ids.size()>=11){
        vector<int> basis;Mask bm=0;
        for(int j=0;j<63&&basis.size()<6;j++)if(m>>j&1)
            if(rk(bm|(Mask(1)<<j))>(int)basis.size()){
                bm|=Mask(1)<<j;basis.push_back(j+1);
            }
        assert(basis.size()==6);Mask cols=0;
        for(int i:ids){
            auto f=forms[i];int y=0;
            for(int j=0;j<6;j++){
                int t=0;
                for(int k=0;k<6;k++)if(basis[j]>>k&1)t+=f.a[k];
                assert(t==0||t==f.q);
                if(t)y|=1<<j;
            }
            assert(y);cols|=Mask(1)<<(y-1);
        }
        assert(__builtin_popcountll(cols)==(int)ids.size());
        if(!cover(cols)){
            cerr<<"BOTH NONCOVERABLE rows="<<__builtin_popcountll(m)
                <<" cols="<<ids.size()<<" mask="<<m<<"\n";
            return true;
        }
    }
    unordered_set<Mask> next;
    for(auto f:forms){
        Mask k=m&f.mask;
        if(k!=m&&__builtin_popcountll(k)>=11)next.insert(k);
    }
    vector<Mask> cand(next.begin(),next.end());
    sort(cand.begin(),cand.end(),[](Mask a,Mask b){
        int x=__builtin_popcountll(a),y=__builtin_popcountll(b);
        return x!=y?x>y:a<b;
    });
    for(Mask k:cand)if(counterexample(k))return true;
    return false;
}
int main(){
    for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
    unordered_set<Mask> H;array<Mask,169> S;
    for(int a=-6;a<=6;a++)for(int b=a;b<=6;b++)
    for(int c=b;c<=6;c++)for(int d=c;d<=6;d++)
    for(int e=d;e<=6;e++)for(int f=e;f<=6;f++){
        Vec v{a,b,c,d,e,f};int g=0;for(int z:v)g=gcd(g,z);
        if(g!=1)continue;
        sums(v,S);if(rk(S[84])!=5)continue;
        do{sums(v,S);H.insert(S[84]);}while(next_permutation(v.begin(),v.end()));
    }
    hs.assign(H.begin(),H.end());
    sort(hs.begin(),hs.end(),[](Mask a,Mask b){
        int x=__builtin_popcountll(a),y=__builtin_popcountll(b);
        return x!=y?x>y:a<b;
    });
    assert(hs.size()==28875);cout<<"hyperplanes="<<hs.size()<<"\n";
    vector<pair<Vec,int>> ex;long long candidates=0;
    for(int a=-14;a<=14;a++)for(int b=a;b<=14;b++)
    for(int c=b;c<=14;c++)for(int d=c;d<=14;d++)
    for(int e=d;e<=14;e++)for(int f=e;f<=14;f++){
        Vec v{a,b,c,d,e,f};int g=0;for(int z:v)g=gcd(g,z);
        sums(v,S);
        for(int q=1;q<=14;q++)if(gcd(g,q)==1){
            Mask m=S[84]|S[q+84];
            if(__builtin_popcountll(m)<11)continue;
            candidates++;if(!cover(m))ex.push_back({v,q});
        }
    }
    assert(candidates==235169&&cover_cache.size()==5931&&ex.size()==41);
    cout<<"primitive candidates="<<candidates<<" masks="<<cover_cache.size()
        <<" exceptions="<<ex.size()<<"\n";
    for(auto [v,q]:ex){
        if(v==Vec{})continue;
        do{sums(v,S);forms.push_back({v,q,S[84]|S[84+q]});}
        while(next_permutation(v.begin(),v.end()));
    }
    assert(forms.size()==1882);
    cout<<"expanded forms="<<forms.size()<<"\n";
    for(auto [v,q]:ex){
        if(count(v.begin(),v.end(),0)>=5)continue;
        sums(v,S);
        if(counterexample(S[84]|S[q+84]))return 1;
    }
    assert(noncover_nodes==855&&visited.size()==429173);
    cout<<"PASS nodes="<<noncover_nodes<<" visited="<<visited.size()
        <<" cache="<<cover_cache.size()<<"\n";
}
